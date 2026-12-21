(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (inlining-limit 200))
  (define gxc#::optimize-annotated::t
    (let ((__tmp430570 (list gxc#::basic-xform::t))
          (__tmp430569 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::optimize-annotated::t
       '::optimize-annotated
       __tmp430570
       '()
       __tmp430569
       '#f)))
  (define gxc#::optimize-annotated?
    (let () (##fast-call __make-class-predicate gxc#::optimize-annotated::t)))
  (define gxc#make-::optimize-annotated
    (lambda _%$args427448%_
      (##apply make-instance gxc#::optimize-annotated::t _%$args427448%_)))
  (define gxc#::optimize-annotated-bind-methods!
    (let ((__tmp430571
           (lambda ()
             (force gxc#::basic-xform-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::optimize-annotated::t
                '%#begin-annotation
                gxc#optimize-annotation%))
             (let ()
               (##fast-call __seal-class! gxc#::optimize-annotated::t)))))
      (##fast-call make-atomic-promise __tmp430571)))
  (define gxc#apply-optimize-annotated
    (lambda (_%stx427438%_)
      (force gxc#::optimize-annotated-bind-methods!)
      (let* ((_%self427441%_
              (let ((__obj430561 (##structure gxc#::optimize-annotated::t)))
                __obj430561))
             (__tmp430572
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self427441%_
                   _%stx427438%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp430572
         gxc#current-compile-method
         _%self427441%_))))
  (define gxc#::generate-runtime-repr::t
    (let ((__tmp430574 (list gxc#::generate-runtime::t))
          (__tmp430573 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::generate-runtime-repr::t
       '::generate-runtime-repr
       __tmp430574
       '()
       __tmp430573
       '#f)))
  (define gxc#::generate-runtime-repr?
    (let ()
      (##fast-call __make-class-predicate gxc#::generate-runtime-repr::t)))
  (define gxc#make-::generate-runtime-repr
    (lambda _%$args427435%_
      (##apply make-instance gxc#::generate-runtime-repr::t _%$args427435%_)))
  (define gxc#::generate-runtime-repr-bind-methods!
    (let ((__tmp430575
           (lambda ()
             (force gxc#::generate-runtime-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::generate-runtime-repr::t
                '%#quote-syntax
                gxc#identity-method))
             (let ()
               (##fast-call __seal-class! gxc#::generate-runtime-repr::t)))))
      (##fast-call make-atomic-promise __tmp430575)))
  (define gxc#apply-generate-runtime-repr
    (lambda (_%stx427425%_)
      (force gxc#::generate-runtime-repr-bind-methods!)
      (let* ((_%self427428%_
              (let ((__obj430563 (##structure gxc#::generate-runtime-repr::t)))
                __obj430563))
             (__tmp430576
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self427428%_
                   _%stx427425%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp430576
         gxc#current-compile-method
         _%self427428%_))))
  (define gxc#::push-match-vars::t
    (let ((__tmp430578 (list)) (__tmp430577 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::push-match-vars::t
       '::push-match-vars
       __tmp430578
       '(vars K)
       __tmp430577
       '#f)))
  (define gxc#::push-match-vars?
    (let () (##fast-call __make-class-predicate gxc#::push-match-vars::t)))
  (define gxc#make-::push-match-vars
    (lambda _%$args427422%_
      (##apply make-instance gxc#::push-match-vars::t _%$args427422%_)))
  (define gxc#::push-match-vars-vars
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::push-match-vars::t 'vars)))
  (define gxc#::push-match-vars-K
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::push-match-vars::t 'K)))
  (define gxc#::push-match-vars-vars-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::push-match-vars::t 'vars)))
  (define gxc#::push-match-vars-K-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::push-match-vars::t 'K)))
  (define gxc#&::push-match-vars-vars
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::push-match-vars::t
       'vars)))
  (define gxc#&::push-match-vars-K
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::push-match-vars::t
       'K)))
  (define gxc#&::push-match-vars-vars-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::push-match-vars::t
       'vars)))
  (define gxc#&::push-match-vars-K-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::push-match-vars::t
       'K)))
  (define gxc#::push-match-vars-bind-methods!
    (let ((__tmp430579
           (lambda ()
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::push-match-vars::t
                '%#lambda
                gxc#xform-lambda%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::push-match-vars::t
                '%#let-values
                gxc#push-match-vars-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::push-match-vars::t
                '%#letrec-values
                gxc#push-match-vars-stop))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::push-match-vars::t
                '%#if
                gxc#push-match-vars-if%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::push-match-vars::t
                '%#call
                gxc#push-match-vars-call%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::push-match-vars::t
                '%#begin-annotation
                gxc#push-match-vars-stop))
             (let () (##fast-call __seal-class! gxc#::push-match-vars::t)))))
      (##fast-call make-atomic-promise __tmp430579)))
  (define gxc#apply-push-match-vars__%
    (lambda (_%@@keywords427390%_
             _%$%vars427386427391%_
             _%$%K427387427392%_
             _%stx427393%_)
      (let* ((_%vars427396%_
              (if (eq? _%$%vars427386427391%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'vars:))
                  _%$%vars427386427391%_))
             (_%K427398%_
              (if (eq? _%$%K427387427392%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'K:))
                  _%$%K427387427392%_)))
        (force gxc#::push-match-vars-bind-methods!)
        (let* ((_%self427400%_
                (let ((__obj430565
                       (##structure gxc#::push-match-vars::t '#f '#f)))
                  (##unchecked-structure-set!
                   __obj430565
                   _%vars427396%_
                   '1
                   '#f
                   '#f)
                  (##unchecked-structure-set!
                   __obj430565
                   _%K427398%_
                   '2
                   '#f
                   '#f)
                  __obj430565))
               (__tmp430580
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self427400%_
                     _%stx427393%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp430580
           gxc#current-compile-method
           _%self427400%_)))))
  (define gxc#apply-push-match-vars__@
    (letrec ((_g430583_
              (lambda (_g430584_
                       #!optional
                       (_g430586_ '#!missing-argument)
                       #!rest
                       _g430585_)
                (if (##vector? _g430584_)
                    (let _g430587_ ((_g430589_ _g430586_) (_g430590_ #f))
                      (cond ((##not (##pair? _g430589_))
                             (##apply gxc#apply-push-match-vars__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g430586_))
                            ((##keyword? (##car _g430589_))
                             (let _g430588_ ((_g430589_ _g430589_)
                                             (_g430581_ absent-value)
                                             (_g430582_ absent-value))
                               (if (##pair? _g430589_)
                                   (let ((_g430591_ (##car _g430589_))
                                         (_g430592_ (##cdr _g430589_)))
                                     (cond ((##not (##pair? _g430592_))
                                            (##apply keyword-dispatch
                                                     _g430584_
                                                     _g430583_
                                                     _g430586_))
                                           ((and (##eq? _g430591_ 'vars:)
                                                 (##eq? _g430581_
                                                        absent-value))
                                            (_g430588_
                                             (##cdr _g430592_)
                                             (##car _g430592_)
                                             _g430582_))
                                           ((and (##eq? _g430591_ 'K:)
                                                 (##eq? _g430582_
                                                        absent-value))
                                            (_g430588_
                                             (##cdr _g430592_)
                                             _g430581_
                                             (##car _g430592_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g430584_
                                                     _g430583_
                                                     _g430586_))))
                                   (if _g430590_
                                       (begin
                                         (##set-cdr! _g430590_ '())
                                         (##apply gxc#apply-push-match-vars__%
                                                  #f
                                                  _g430581_
                                                  _g430582_
                                                  _g430586_))
                                       (gxc#apply-push-match-vars__%
                                        #f
                                        _g430581_
                                        _g430582_)))))
                            ((or (##eq? (##car _g430589_) '#!key)
                                 (##eq? (##car _g430589_) '#!rest))
                             (##apply keyword-dispatch
                                      _g430584_
                                      _g430583_
                                      _g430586_))
                            (else (_g430587_ (##cdr _g430589_) _g430589_))))
                    (##apply gxc#apply-push-match-vars__%
                             _g430584_
                             (symbolic-table-ref _g430584_ 'vars: absent-value)
                             (symbolic-table-ref _g430584_ 'K: absent-value)
                             (if (##eq? _g430586_ '#!missing-argument)
                                 _g430585_
                                 (##cons _g430586_ _g430585_)))))))
      _g430583_))
  (define gxc#apply-push-match-vars
    (lambda _%$%args427388427418%_
      (gxc#apply-push-match-vars__@ '#(K: vars:) _%$%args427388427418%_)))
  (define gxc#current-annotation-optimizer (make-parameter '()))
  (define gxc#optimize-annotation%
    (lambda (_%self427298%_ _%stx427299%_)
      (let* ((_%__stx427471427472%_ _%stx427299%_)
             (_%$%g427302427319%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx427471427472%_)))))
        (let ((_%__kont427473427474%_
               (lambda (_%$%g427304427355%_ _%$%g427305427356%_)
                 (let ((_%ann427372%_
                        (let () (##fast-call gx#stx-e _%$%g427305427356%_))))
                   (let ((__tmp430594
                          (lambda ()
                            (let ((_%$e427375%_ _%ann427372%_))
                              (if (eq? '@match _%$e427375%_)
                                  (if (memq '@no-optimize-match
                                            (let ()
                                              (declare (not safe))
                                              (gxc#current-annotation-optimizer)))
                                      (let ()
                                        (##fast-call
                                         gxc#compile-e__0
                                         _%$%g427304427355%_))
                                      (let ()
                                        (let ()
                                          (declare (not safe))
                                          (gxc#verbose
                                           '"Optimizing match expansion"))
                                        (gxc#optimize-match
                                         _%$%g427304427355%_)))
                                  (if (eq? '@syntax-case _%$e427375%_)
                                      (if (memq '@no-optimize-syntax-case
                                                (let ()
                                                  (declare (not safe))
                                                  (gxc#current-annotation-optimizer)))
                                          (let ()
                                            (##fast-call
                                             gxc#compile-e__0
                                             _%$%g427304427355%_))
                                          (let ()
                                            (let ()
                                              (declare (not safe))
                                              (gxc#verbose
                                               '"Optimizing syntax-case expansion"))
                                            (gxc#optimize-syntax-case
                                             _%$%g427304427355%_)))
                                      (let ()
                                        (##fast-call
                                         gxc#compile-e__0
                                         _%$%g427304427355%_)))))))
                         (__tmp430593
                          (cons _%ann427372%_
                                (let ()
                                  (declare (not safe))
                                  (gxc#current-annotation-optimizer)))))
                     (##fast-call
                      call-with-parameters__1
                      __tmp430594
                      gxc#current-annotation-optimizer
                      __tmp430593)))))
              (_%__kont427475427476%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#xform-begin-annotation%
                    _%self427298%_
                    _%stx427299%_)))))
          (let ((_%__match427496427497%_
                 (lambda (_%$%e427306427331%_
                          _%$%hd427307427334%_
                          _%$%tl427308427336%_
                          _%$%e427309427339%_
                          _%$%hd427310427342%_
                          _%$%tl427311427344%_
                          _%$%e427312427347%_
                          _%$%hd427313427350%_
                          _%$%tl427314427352%_)
                   (let ((_%$%g427304427355%_ _%$%hd427313427350%_)
                         (_%$%g427305427356%_ _%$%hd427310427342%_))
                     (if (let ()
                           (##fast-call gx#identifier? _%$%g427305427356%_))
                         (_%__kont427473427474%_
                          _%$%g427304427355%_
                          _%$%g427305427356%_)
                         (_%__kont427475427476%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx427471427472%_))
                (let ((_%$%e427306427331%_
                       (let () (##fast-call gx#stx-e _%__stx427471427472%_))))
                  (let ((_%$%tl427308427336%_ (##cdr _%$%e427306427331%_))
                        (_%$%hd427307427334%_ (##car _%$%e427306427331%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl427308427336%_))
                        (let ((_%$%e427309427339%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl427308427336%_))))
                          (let ((_%$%tl427311427344%_
                                 (##cdr _%$%e427309427339%_))
                                (_%$%hd427310427342%_
                                 (##car _%$%e427309427339%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl427311427344%_))
                                (let ((_%$%e427312427347%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl427311427344%_))))
                                  (let ((_%$%tl427314427352%_
                                         (##cdr _%$%e427312427347%_))
                                        (_%$%hd427313427350%_
                                         (##car _%$%e427312427347%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl427314427352%_))
                                        (_%__match427496427497%_
                                         _%$%e427306427331%_
                                         _%$%hd427307427334%_
                                         _%$%tl427308427336%_
                                         _%$%e427309427339%_
                                         _%$%hd427310427342%_
                                         _%$%tl427311427344%_
                                         _%$%e427312427347%_
                                         _%$%hd427313427350%_
                                         _%$%tl427314427352%_)
                                        (_%__kont427475427476%_))))
                                (_%__kont427475427476%_))))
                        (_%__kont427475427476%_))))
                (_%__kont427475427476%_)))))))
  (define gxc#optimize-match
    (lambda (_%stx426599%_)
      (let* ((_%$%g426601426631%_
              (lambda (_%$%g426602426628%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g426602426628%_))))
             (_%$%g426600427295%_
              (lambda (_%$%g426602426634%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g426602426634%_))
                    (let ((_%$%e426606426636%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g426602426634%_))))
                      (let ((_%$%hd426607426639%_ (##car _%$%e426606426636%_))
                            (_%$%tl426608426641%_ (##cdr _%$%e426606426636%_)))
                        (if (let ()
                              (##fast-call
                               gx#identifier?
                               _%$%hd426607426639%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-eq?
                                   '%#let-values
                                   _%$%hd426607426639%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl426608426641%_))
                                    (let ((_%$%e426609426644%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl426608426641%_))))
                                      (let ((_%$%hd426610426647%_
                                             (##car _%$%e426609426644%_))
                                            (_%$%tl426611426649%_
                                             (##cdr _%$%e426609426644%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd426610426647%_))
                                            (let ((_%$%e426612426652%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd426610426647%_))))
                                              (let ((_%$%hd426613426655%_
                                                     (##car _%$%e426612426652%_))
                                                    (_%$%tl426614426657%_
                                                     (##cdr _%$%e426612426652%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd426613426655%_))
                                                    (let ((_%$%e426615426660%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd426613426655%_))))
                                                      (let ((_%$%hd426616426663%_
                                                             (##car _%$%e426615426660%_))
                                                            (_%$%tl426617426665%_
                                                             (##cdr _%$%e426615426660%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%hd426616426663%_))
                                                            (let ((_%$%e426618426668%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%hd426616426663%_))))
                      (let ((_%$%hd426619426671%_ (##car _%$%e426618426668%_))
                            (_%$%tl426620426673%_ (##cdr _%$%e426618426668%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl426620426673%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl426617426665%_))
                                (let ((_%$%e426621426676%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl426617426665%_))))
                                  (let ((_%$%hd426622426679%_
                                         (##car _%$%e426621426676%_))
                                        (_%$%tl426623426681%_
                                         (##cdr _%$%e426621426676%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl426623426681%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl426614426657%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl426611426649%_))
                                                (let ((_%$%e426624426684%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl426611426649%_))))
                                                  (let ((_%$%hd426625426687%_
                                                         (##car _%$%e426624426684%_))
                                                        (_%$%tl426626426689%_
                                                         (##cdr _%$%e426624426684%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl426626426689%_))
                                                        (let _%lp426718%_ ((_%body426720%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    _%$%hd426625426687%_)
                                   (_%negation426721%_
                                    (cons _%$%hd426619426671%_
                                          _%$%hd426622426679%_))
                                   (_%clauses426722%_ '())
                                   (_%konts426723%_ '()))
                  (let* ((_%__stx427679427680%_ _%body426720%_)
                         (_%$%g426726426766%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx427679427680%_)))))
                    (let ((_%__kont427681427682%_
                           (lambda (_%$%g426728427096%_)
                             (let* ((_%__stx427615427616%_ _%$%g426728427096%_)
                                    (_%$%g427110427140%_
                                     (lambda ()
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%__stx427615427616%_)))))
                               (let ((_%__kont427617427618%_
                                      (lambda (_%$%g427112427235%_
                                               _%$%g427113427236%_
                                               _%$%g427114427237%_)
                                        (if (null? _%clauses426722%_)
                                            (let* ((_%$%negation427261427268%_
                                                    _%negation426721%_)
                                                   (_%$%E427263427271%_
                                                    (lambda ()
                                                      (let ()
                                                        (declare (not safe))
                                                        (error '"No clause matching"
                                                               _%$%negation427261427268%_
                                                               '([E
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          .
                          negate])))
              '#!void))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%$%K427264427277%_
                                                    (lambda (_%negate427274%_
                                                             _%E427275%_)
                                                      (let ((__tmp430595
                                                             (cons '%#let-values
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons (cons (cons (cons _%E427275%_ '())
                                             (cons _%negate427274%_ '()))
                                       '())
                                 (cons (cons '%#let-values
                                             (cons (cons (cons (cons _%$%g427114427237%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '())
                       (cons (let ()
                               (##fast-call
                                gxc#compile-e__0
                                _%$%g427113427236%_))
                             '()))
                 '())
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (cons _%$%g427112427235%_
                                                         '())))
                                       '())))))
                (##fast-call
                 gxc#xform-wrap-source
                 __tmp430595
                 _%stx426599%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (if (pair? _%$%negation427261427268%_)
                                                  (let ((_%$%hd427265427280%_
                                                         (##car _%$%negation427261427268%_))
                                                        (_%$%tl427266427282%_
                                                         (##cdr _%$%negation427261427268%_)))
                                                    (let* ((_%E427285%_
                                                            _%$%hd427265427280%_)
                                                           (_%negate427287%_
                                                            _%$%tl427266427282%_))
                                                      (declare (not safe))
                                                      (_%$%K427264427277%_
                                                       _%negate427287%_
                                                       _%E427285%_)))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%E427263427271%_))))
                                            (gxc#optimize-match-body
                                             _%stx426599%_
                                             _%negation426721%_
                                             (cons (cons '#f
                                                         (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#datum->syntax__0 '#f '%#lambda))
                       (cons '() (cons _%$%g427112427235%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   _%clauses426722%_)
                                             (cons (cons _%$%g427114427237%_
                                                         (let ()
                                                           (##fast-call
                                                            gxc#compile-e__0
                                                            _%$%g427113427236%_)))
                                                   _%konts426723%_)))))
                                     (_%__kont427619427620%_
                                      (lambda ()
                                        (let* ((_%$%negation427146427153%_
                                                _%negation426721%_)
                                               (_%$%E427148427156%_
                                                (lambda ()
                                                  (let ()
                                                    (declare (not safe))
                                                    (error '"No clause matching"
                                                           _%$%negation427146427153%_
                                                           '([E . negate])))
                                                  '#!void))
                                               (_%$%K427149427162%_
                                                (lambda (_%negate427159%_
                                                         _%E427160%_)
                                                  (let ((__tmp430596
                                                         (cons '%#let-values
                                                               (cons (cons (cons (cons _%E427160%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                               '())
                                         (cons _%negate427159%_ '()))
                                   '())
                             (cons _%$%g426728427096%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     gxc#xform-wrap-source
                                                     __tmp430596
                                                     _%stx426599%_)))))
                                          (if (pair? _%$%negation427146427153%_)
                                              (let ((_%$%hd427150427165%_
                                                     (##car _%$%negation427146427153%_))
                                                    (_%$%tl427151427167%_
                                                     (##cdr _%$%negation427146427153%_)))
                                                (let* ((_%E427170%_
                                                        _%$%hd427150427165%_)
                                                       (_%negate427172%_
                                                        _%$%tl427151427167%_))
                                                  (declare (not safe))
                                                  (_%$%K427149427162%_
                                                   _%negate427172%_
                                                   _%E427170%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%E427148427156%_)))))))
                                 (let ((_%$%g427109427174%_
                                        (lambda ()
                                          (if (null? _%clauses426722%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%__kont427619427620%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g427110427140%_))))))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%__stx427615427616%_))
                                       (let ((_%$%e427115427179%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%__stx427615427616%_))))
                                         (let ((_%$%tl427117427184%_
                                                (##cdr _%$%e427115427179%_))
                                               (_%$%hd427116427182%_
                                                (##car _%$%e427115427179%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#identifier?
                                                  _%$%hd427116427182%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-eq?
                                                      '%#let-values
                                                      _%$%hd427116427182%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl427117427184%_))
                                                       (let ((_%$%e427118427187%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl427117427184%_))))
                 (let ((_%$%tl427120427192%_ (##cdr _%$%e427118427187%_))
                       (_%$%hd427119427190%_ (##car _%$%e427118427187%_)))
                   (if (let () (##fast-call gx#stx-pair? _%$%hd427119427190%_))
                       (let ((_%$%e427121427195%_
                              (let ()
                                (##fast-call gx#stx-e _%$%hd427119427190%_))))
                         (let ((_%$%tl427123427200%_
                                (##cdr _%$%e427121427195%_))
                               (_%$%hd427122427198%_
                                (##car _%$%e427121427195%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%hd427122427198%_))
                               (let ((_%$%e427124427203%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%hd427122427198%_))))
                                 (let ((_%$%tl427126427208%_
                                        (##cdr _%$%e427124427203%_))
                                       (_%$%hd427125427206%_
                                        (##car _%$%e427124427203%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd427125427206%_))
                                       (let ((_%$%e427127427211%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd427125427206%_))))
                                         (let ((_%$%tl427129427216%_
                                                (##cdr _%$%e427127427211%_))
                                               (_%$%hd427128427214%_
                                                (##car _%$%e427127427211%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-null?
                                                  _%$%tl427129427216%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl427126427208%_))
                                                   (let ((_%$%e427130427219%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl427126427208%_))))
                                                     (let ((_%$%tl427132427224%_
                                                            (##cdr _%$%e427130427219%_))
                                                           (_%$%hd427131427222%_
                                                            (##car _%$%e427130427219%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl427132427224%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-null? _%$%tl427123427200%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl427120427192%_))
                           (let ((_%$%e427133427227%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl427120427192%_))))
                             (let ((_%$%tl427135427232%_
                                    (##cdr _%$%e427133427227%_))
                                   (_%$%hd427134427230%_
                                    (##car _%$%e427133427227%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl427135427232%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%__kont427617427618%_
                                      _%$%hd427134427230%_
                                      _%$%hd427131427222%_
                                      _%$%hd427128427214%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g427109427174%_)))))
                           (let () (declare (not safe)) (_%$%g427109427174%_)))
                       (let () (declare (not safe)) (_%$%g427109427174%_)))
                   (let () (declare (not safe)) (_%$%g427109427174%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g427109427174%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g427109427174%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g427109427174%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g427109427174%_)))))
                       (let () (declare (not safe)) (_%$%g427109427174%_)))))
               (let () (declare (not safe)) (_%$%g427109427174%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g427109427174%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g427109427174%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g427109427174%_))))))))
                          (_%__kont427683427684%_
                           (lambda (_%$%g426738426827%_
                                    _%$%g426739426828%_
                                    _%$%g426740426829%_)
                             (let* ((_%__stx427499427500%_ _%$%g426739426828%_)
                                    (_%$%g426856426905%_
                                     (lambda ()
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%__stx427499427500%_)))))
                               (let ((_%__kont427501427502%_
                                      (lambda (_%$%g426858427033%_
                                               _%$%g426859427034%_
                                               _%$%g426860427035%_)
                                        (let ((__tmp430598
                                               (cons (cons _%$%g426740426829%_
                                                           (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#datum->syntax__0 '#f '%#lambda))
                         (cons '() (cons _%$%g426858427033%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%clauses426722%_))
                                              (__tmp430597
                                               (cons (cons _%$%g426860427035%_
                                                           (let ()
                                                             (##fast-call
                                                              gxc#compile-e__0
                                                              _%$%g426859427034%_)))
                                                     _%konts426723%_)))
                                          (declare (not safe))
                                          (_%lp426718%_
                                           _%$%g426738426827%_
                                           _%negation426721%_
                                           __tmp430598
                                           __tmp430597))))
                                     (_%__kont427503427504%_
                                      (lambda (_%$%g426891426934%_)
                                        (let ((__tmp430599
                                               (cons _%$%g426740426829%_
                                                     (let ()
                                                       (##fast-call
                                                        gxc#compile-e__0
                                                        _%$%g426891426934%_)))))
                                          (declare (not safe))
                                          (_%lp426718%_
                                           _%$%g426738426827%_
                                           __tmp430599
                                           _%clauses426722%_
                                           _%konts426723%_)))))
                                 (let ((_%__match427592427593%_
                                        (lambda (_%$%e426892426910%_
                                                 _%$%hd426893426913%_
                                                 _%$%tl426894426915%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#begin-annotation
                                                 _%$%hd426893426913%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl426894426915%_))
                                                  (let ((_%$%e426895426918%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl426894426915%_))))
                                                    (let ((_%$%tl426897426923%_
                                                           (##cdr _%$%e426895426918%_))
                                                          (_%$%hd426896426921%_
                                                           (##car _%$%e426895426918%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#identifier?
                                                             _%$%hd426896426921%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-eq?
                         '@match-else
                         _%$%hd426896426921%_))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl426897426923%_))
                          (let ((_%$%e426898426926%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl426897426923%_))))
                            (let ((_%$%tl426900426931%_
                                   (##cdr _%$%e426898426926%_))
                                  (_%$%hd426899426929%_
                                   (##car _%$%e426898426926%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl426900426931%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%__kont427503427504%_
                                     _%$%hd426899426929%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g426856426905%_)))))
                          (let () (declare (not safe)) (_%$%g426856426905%_)))
                      (let () (declare (not safe)) (_%$%g426856426905%_)))
                  (let () (declare (not safe)) (_%$%g426856426905%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g426856426905%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g426856426905%_))))))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%__stx427499427500%_))
                                       (let ((_%$%e426861426953%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%__stx427499427500%_))))
                                         (let ((_%$%tl426863426958%_
                                                (##cdr _%$%e426861426953%_))
                                               (_%$%hd426862426956%_
                                                (##car _%$%e426861426953%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#identifier?
                                                  _%$%hd426862426956%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-eq?
                                                      '%#lambda
                                                      _%$%hd426862426956%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl426863426958%_))
                                                       (let ((_%$%e426864426961%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl426863426958%_))))
                 (let ((_%$%tl426866426966%_ (##cdr _%$%e426864426961%_))
                       (_%$%hd426865426964%_ (##car _%$%e426864426961%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%hd426865426964%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl426866426966%_))
                           (let ((_%$%e426867426969%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl426866426966%_))))
                             (let ((_%$%tl426869426974%_
                                    (##cdr _%$%e426867426969%_))
                                   (_%$%hd426868426972%_
                                    (##car _%$%e426867426969%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd426868426972%_))
                                   (let ((_%$%e426870426977%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd426868426972%_))))
                                     (let ((_%$%tl426872426982%_
                                            (##cdr _%$%e426870426977%_))
                                           (_%$%hd426871426980%_
                                            (##car _%$%e426870426977%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#identifier?
                                              _%$%hd426871426980%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-eq?
                                                  '%#let-values
                                                  _%$%hd426871426980%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl426872426982%_))
                                                   (let ((_%$%e426873426985%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl426872426982%_))))
                                                     (let ((_%$%tl426875426990%_
                                                            (##cdr _%$%e426873426985%_))
                                                           (_%$%hd426874426988%_
                                                            (##car _%$%e426873426985%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%hd426874426988%_))
                                                           (let ((_%$%e426876426993%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%hd426874426988%_))))
                     (let ((_%$%tl426878426998%_ (##cdr _%$%e426876426993%_))
                           (_%$%hd426877426996%_ (##car _%$%e426876426993%_)))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%hd426877426996%_))
                           (let ((_%$%e426879427001%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%hd426877426996%_))))
                             (let ((_%$%tl426881427006%_
                                    (##cdr _%$%e426879427001%_))
                                   (_%$%hd426880427004%_
                                    (##car _%$%e426879427001%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd426880427004%_))
                                   (let ((_%$%e426882427009%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd426880427004%_))))
                                     (let ((_%$%tl426884427014%_
                                            (##cdr _%$%e426882427009%_))
                                           (_%$%hd426883427012%_
                                            (##car _%$%e426882427009%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-null?
                                              _%$%tl426884427014%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%tl426881427006%_))
                                               (let ((_%$%e426885427017%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%tl426881427006%_))))
                                                 (let ((_%$%tl426887427022%_
                                                        (##cdr _%$%e426885427017%_))
                                                       (_%$%hd426886427020%_
                                                        (##car _%$%e426885427017%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-null?
                                                          _%$%tl426887427022%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl426878426998%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%tl426875426990%_))
                       (let ((_%$%e426888427025%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl426875426990%_))))
                         (let ((_%$%tl426890427030%_
                                (##cdr _%$%e426888427025%_))
                               (_%$%hd426889427028%_
                                (##car _%$%e426888427025%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl426890427030%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl426869426974%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%__kont427501427502%_
                                      _%$%hd426889427028%_
                                      _%$%hd426886427020%_
                                      _%$%hd426883427012%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g426856426905%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g426856426905%_)))))
                       (let () (declare (not safe)) (_%$%g426856426905%_)))
                   (let () (declare (not safe)) (_%$%g426856426905%_)))
               (let () (declare (not safe)) (_%$%g426856426905%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g426856426905%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g426856426905%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g426856426905%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%g426856426905%_)))))
                   (let () (declare (not safe)) (_%$%g426856426905%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g426856426905%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g426856426905%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g426856426905%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g426856426905%_)))))
                           (let () (declare (not safe)) (_%$%g426856426905%_)))
                       (let () (declare (not safe)) (_%$%g426856426905%_)))))
               (let () (declare (not safe)) (_%$%g426856426905%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%__match427592427593%_
                                                      _%$%e426861426953%_
                                                      _%$%hd426862426956%_
                                                      _%$%tl426863426958%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g426856426905%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g426856426905%_)))))))))
                      (let ((_%__match427720427721%_
                             (lambda (_%$%e426741426771%_
                                      _%$%hd426742426774%_
                                      _%$%tl426743426776%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-eq?
                                      '%#let-values
                                      _%$%hd426742426774%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%tl426743426776%_))
                                       (let ((_%$%e426744426779%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%tl426743426776%_))))
                                         (let ((_%$%tl426746426784%_
                                                (##cdr _%$%e426744426779%_))
                                               (_%$%hd426745426782%_
                                                (##car _%$%e426744426779%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%hd426745426782%_))
                                               (let ((_%$%e426747426787%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%hd426745426782%_))))
                                                 (let ((_%$%tl426749426792%_
                                                        (##cdr _%$%e426747426787%_))
                                                       (_%$%hd426748426790%_
                                                        (##car _%$%e426747426787%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%hd426748426790%_))
                                                       (let ((_%$%e426750426795%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%hd426748426790%_))))
                 (let ((_%$%tl426752426800%_ (##cdr _%$%e426750426795%_))
                       (_%$%hd426751426798%_ (##car _%$%e426750426795%_)))
                   (if (let () (##fast-call gx#stx-pair? _%$%hd426751426798%_))
                       (let ((_%$%e426753426803%_
                              (let ()
                                (##fast-call gx#stx-e _%$%hd426751426798%_))))
                         (let ((_%$%tl426755426808%_
                                (##cdr _%$%e426753426803%_))
                               (_%$%hd426754426806%_
                                (##car _%$%e426753426803%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl426755426808%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%tl426752426800%_))
                                   (let ((_%$%e426756426811%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%tl426752426800%_))))
                                     (let ((_%$%tl426758426816%_
                                            (##cdr _%$%e426756426811%_))
                                           (_%$%hd426757426814%_
                                            (##car _%$%e426756426811%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-null?
                                              _%$%tl426758426816%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-null?
                                                  _%$%tl426749426792%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl426746426784%_))
                                                   (let ((_%$%e426759426819%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl426746426784%_))))
                                                     (let ((_%$%tl426761426824%_
                                                            (##cdr _%$%e426759426819%_))
                                                           (_%$%hd426760426822%_
                                                            (##car _%$%e426759426819%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl426761426824%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%__kont427683427684%_
                                                              _%$%hd426760426822%_
                                                              _%$%hd426757426814%_
                                                              _%$%hd426754426806%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%g426726426766%_)))))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g426726426766%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g426726426766%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g426726426766%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g426726426766%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g426726426766%_)))))
                       (let () (declare (not safe)) (_%$%g426726426766%_)))))
               (let () (declare (not safe)) (_%$%g426726426766%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g426726426766%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g426726426766%_)))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g426726426766%_))))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx427679427680%_))
                            (let ((_%$%e426729427072%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx427679427680%_))))
                              (let ((_%$%tl426731427077%_
                                     (##cdr _%$%e426729427072%_))
                                    (_%$%hd426730427075%_
                                     (##car _%$%e426729427072%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd426730427075%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#begin-annotation
                                           _%$%hd426730427075%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl426731427077%_))
                                            (let ((_%$%e426732427080%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl426731427077%_))))
                                              (let ((_%$%tl426734427085%_
                                                     (##cdr _%$%e426732427080%_))
                                                    (_%$%hd426733427083%_
                                                     (##car _%$%e426732427080%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd426733427083%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '@match-body
                                                           _%$%hd426733427083%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl426734427085%_))
                                                            (let ((_%$%e426735427088%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl426734427085%_))))
                      (let ((_%$%tl426737427093%_ (##cdr _%$%e426735427088%_))
                            (_%$%hd426736427091%_ (##car _%$%e426735427088%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl426737427093%_))
                            (let ()
                              (declare (not safe))
                              (_%__kont427681427682%_ _%$%hd426736427091%_))
                            (let ()
                              (declare (not safe))
                              (_%$%g426726426766%_)))))
                    (let () (declare (not safe)) (_%$%g426726426766%_)))
                (let () (declare (not safe)) (_%$%g426726426766%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g426726426766%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g426726426766%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%__match427720427721%_
                                           _%$%e426729427072%_
                                           _%$%hd426730427075%_
                                           _%$%tl426731427077%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g426726426766%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g426726426766%_)))))))
                (let ()
                  (declare (not safe))
                  (_%$%g426601426631%_ _%$%g426602426634%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g426601426631%_
                                                   _%$%g426602426634%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g426601426631%_
                                               _%$%g426602426634%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g426601426631%_
                                           _%$%g426602426634%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g426601426631%_ _%$%g426602426634%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g426601426631%_ _%$%g426602426634%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g426601426631%_ _%$%g426602426634%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g426601426631%_
                                                       _%$%g426602426634%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g426601426631%_
                                               _%$%g426602426634%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g426601426631%_
                                       _%$%g426602426634%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g426601426631%_ _%$%g426602426634%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g426601426631%_ _%$%g426602426634%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g426601426631%_ _%$%g426602426634%_))))))
        (declare (not safe))
        (_%$%g426600427295%_ _%stx426599%_))))
  (define gxc#optimize-match-body
    (lambda (_%stx426310%_
             _%negation426311%_
             _%clauses426312%_
             _%konts426313%_)
      (letrec ((_%push-variables426315%_
                (lambda (_%clause426559%_ _%kont426560%_)
                  (let ((_%$%clause426561426571%_ _%clause426559%_)
                        (_%$%kont426562426572%_ _%kont426560%_))
                    (let* ((_%$%E426564426575%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (error '"No clause matching"
                                       _%$%clause426561426571%_
                                       _%$%kont426562426572%_
                                       '([clause-name . clause-lambda]
                                         [K . _])))
                              '#!void))
                           (_%$%K426565426582%_
                            (lambda (_%clause-lambda426578%_
                                     _%clause-name426579%_
                                     _%K426580%_)
                              (cons _%clause-name426579%_
                                    (gxc#apply-push-match-vars__%
                                     '#f
                                     '()
                                     _%K426580%_
                                     _%clause-lambda426578%_)))))
                      (if (pair? _%$%clause426561426571%_)
                          (let ((_%$%hd426568426585%_
                                 (##car _%$%clause426561426571%_))
                                (_%$%tl426569426587%_
                                 (##cdr _%$%clause426561426571%_)))
                            (let* ((_%clause-name426590%_ _%$%hd426568426585%_)
                                   (_%clause-lambda426592%_
                                    _%$%tl426569426587%_))
                              (if (pair? _%$%kont426562426572%_)
                                  (let* ((_%$%hd426566426594%_
                                          (##car _%$%kont426562426572%_))
                                         (_%K426597%_ _%$%hd426566426594%_))
                                    (declare (not safe))
                                    (_%$%K426565426582%_
                                     _%clause-lambda426592%_
                                     _%clause-name426590%_
                                     _%K426597%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E426564426575%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%E426564426575%_)))))))
               (_%start-match426316%_
                (lambda (_%kont426493%_)
                  (let* ((_%$%g426495426511%_
                          (lambda (_%$%g426496426508%_)
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g426496426508%_))))
                         (_%$%g426494426556%_
                          (lambda (_%$%g426496426514%_)
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%g426496426514%_))
                                (let ((_%$%e426498426516%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g426496426514%_))))
                                  (let ((_%$%hd426499426519%_
                                         (##car _%$%e426498426516%_))
                                        (_%$%tl426500426521%_
                                         (##cdr _%$%e426498426516%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd426499426519%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#lambda
                                               _%$%hd426499426519%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl426500426521%_))
                                                (let ((_%$%e426501426524%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl426500426521%_))))
                                                  (let ((_%$%hd426502426527%_
                                                         (##car _%$%e426501426524%_))
                                                        (_%$%tl426503426529%_
                                                         (##cdr _%$%e426501426524%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%hd426502426527%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl426503426529%_))
                                                            (let ((_%$%e426504426532%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl426503426529%_))))
                      (let ((_%$%hd426505426535%_ (##car _%$%e426504426532%_))
                            (_%$%tl426506426537%_ (##cdr _%$%e426504426532%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl426506426537%_))
                            _%$%hd426505426535%_
                            (let ()
                              (declare (not safe))
                              (_%$%g426495426511%_ _%$%g426496426514%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g426495426511%_ _%$%g426496426514%_)))
                (let ()
                  (declare (not safe))
                  (_%$%g426495426511%_ _%$%g426496426514%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g426495426511%_
                                                   _%$%g426496426514%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g426495426511%_
                                               _%$%g426496426514%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g426495426511%_
                                           _%$%g426496426514%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g426495426511%_
                                   _%$%g426496426514%_))))))
                    (declare (not safe))
                    (_%$%g426494426556%_ _%kont426493%_))))
               (_%match-body426317%_
                (lambda (_%blocks426392%_)
                  (let* ((_%$%blocks426393426402%_ _%blocks426392%_)
                         (_%$%E426395426405%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (error '"No clause matching"
                                     _%$%blocks426393426402%_
                                     '([[#f . start] . rest])))
                            '#!void))
                         (_%$%K426396426476%_
                          (lambda (_%rest426408%_ _%start426409%_)
                            (let _%lp426411%_ ((_%rest426413%_ _%rest426408%_)
                                               (_%body426414%_
                                                (let ()
                                                  (declare (not safe))
                                                  (_%start-match426316%_
                                                   _%start426409%_))))
                              (let* ((_%$%rest426415426423%_ _%rest426413%_)
                                     (_%$%else426417426431%_
                                      (lambda () _%body426414%_))
                                     (_%$%K426419426464%_
                                      (lambda (_%rest426434%_ _%block426435%_)
                                        (let* ((_%$%block426436426443%_
                                                _%block426435%_)
                                               (_%$%E426438426446%_
                                                (lambda ()
                                                  (let ()
                                                    (declare (not safe))
                                                    (error '"No clause matching"
                                                           _%$%block426436426443%_
                                                           '([K . kont])))
                                                  '#!void))
                                               (_%$%K426439426452%_
                                                (lambda (_%kont426449%_
                                                         _%K426450%_)
                                                  (let ((__tmp430600
                                                         (cons '%#let-values
                                                               (cons (cons (cons (cons _%K426450%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                               '())
                                         (cons _%kont426449%_ '()))
                                   '())
                             (cons _%body426414%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%lp426411%_
                                                     _%rest426434%_
                                                     __tmp430600)))))
                                          (if (pair? _%$%block426436426443%_)
                                              (let ((_%$%hd426440426455%_
                                                     (##car _%$%block426436426443%_))
                                                    (_%$%tl426441426457%_
                                                     (##cdr _%$%block426436426443%_)))
                                                (let* ((_%K426460%_
                                                        _%$%hd426440426455%_)
                                                       (_%kont426462%_
                                                        _%$%tl426441426457%_))
                                                  (declare (not safe))
                                                  (_%$%K426439426452%_
                                                   _%kont426462%_
                                                   _%K426460%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%E426438426446%_)))))))
                                (if (pair? _%$%rest426415426423%_)
                                    (let ((_%$%hd426420426467%_
                                           (##car _%$%rest426415426423%_))
                                          (_%$%tl426421426469%_
                                           (##cdr _%$%rest426415426423%_)))
                                      (let* ((_%block426472%_
                                              _%$%hd426420426467%_)
                                             (_%rest426474%_
                                              _%$%tl426421426469%_))
                                        (declare (not safe))
                                        (_%$%K426419426464%_
                                         _%rest426474%_
                                         _%block426472%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else426417426431%_))))))))
                    (if (pair? _%$%blocks426393426402%_)
                        (let ((_%$%hd426397426479%_
                               (##car _%$%blocks426393426402%_))
                              (_%$%tl426398426481%_
                               (##cdr _%$%blocks426393426402%_)))
                          (if (pair? _%$%hd426397426479%_)
                              (let ((_%$%hd426399426484%_
                                     (##car _%$%hd426397426479%_))
                                    (_%$%tl426400426486%_
                                     (##cdr _%$%hd426397426479%_)))
                                (if (##eq? _%$%hd426399426484%_ '#f)
                                    (let* ((_%start426489%_
                                            _%$%tl426400426486%_)
                                           (_%rest426491%_
                                            _%$%tl426398426481%_))
                                      (declare (not safe))
                                      (_%$%K426396426476%_
                                       _%rest426491%_
                                       _%start426489%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%E426395426405%_))))
                              (let ()
                                (declare (not safe))
                                (_%$%E426395426405%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%E426395426405%_)))))))
        (let ((__tmp430602
               (lambda ()
                 (let* ((_%clauses426320%_
                         (map _%push-variables426315%_
                              _%clauses426312%_
                              _%konts426313%_))
                        (_%blocks426322%_
                         (gxc#optimize-match-basic-blocks _%clauses426320%_))
                        (_%blocks426324%_
                         (gxc#optimize-match-fold-basic-blocks
                          _%blocks426322%_))
                        (_%body426326%_
                         (let ()
                           (declare (not safe))
                           (_%match-body426317%_ _%blocks426324%_)))
                        (_%bind426360%_
                         (map (lambda (_%$%e426327426329%_)
                                (let* ((_%$%$%e426327426331426338%_
                                        _%$%e426327426329%_)
                                       (_%$%E426333426342%_
                                        (lambda ()
                                          (let ()
                                            (declare (not safe))
                                            (error '"No clause matching"
                                                   _%$%$%e426327426331426338%_
                                                   '([K . kont])))
                                          '#!void))
                                       (_%$%K426334426348%_
                                        (lambda (_%kont426345%_ _%K426346%_)
                                          (cons (cons _%K426346%_ '())
                                                (cons _%kont426345%_ '())))))
                                  (if (pair? _%$%$%e426327426331426338%_)
                                      (let ((_%$%hd426335426351%_
                                             (##car _%$%$%e426327426331426338%_))
                                            (_%$%tl426336426353%_
                                             (##cdr _%$%$%e426327426331426338%_)))
                                        (let* ((_%K426356%_
                                                _%$%hd426335426351%_)
                                               (_%kont426358%_
                                                _%$%tl426336426353%_))
                                          (declare (not safe))
                                          (_%$%K426334426348%_
                                           _%kont426358%_
                                           _%K426356%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%E426333426342%_)))))
                              _%konts426313%_))
                        (_%negate426389%_
                         (let* ((_%$%negation426361426368%_ _%negation426311%_)
                                (_%$%E426363426371%_
                                 (lambda ()
                                   (let ()
                                     (declare (not safe))
                                     (error '"No clause matching"
                                            _%$%negation426361426368%_
                                            '([K . kont])))
                                   '#!void))
                                (_%$%K426364426377%_
                                 (lambda (_%kont426374%_ _%K426375%_)
                                   (cons (cons _%K426375%_ '())
                                         (cons _%kont426374%_ '())))))
                           (if (pair? _%$%negation426361426368%_)
                               (let ((_%$%hd426365426380%_
                                      (##car _%$%negation426361426368%_))
                                     (_%$%tl426366426382%_
                                      (##cdr _%$%negation426361426368%_)))
                                 (let* ((_%K426385%_ _%$%hd426365426380%_)
                                        (_%kont426387%_ _%$%tl426366426382%_))
                                   (declare (not safe))
                                   (_%$%K426364426377%_
                                    _%kont426387%_
                                    _%K426385%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%E426363426371%_)))))
                        (__tmp430603
                         (cons '%#let-values
                               (cons (cons _%negate426389%_ '())
                                     (cons (cons '%#let-values
                                                 (cons _%bind426360%_
                                                       (cons _%body426326%_
                                                             '())))
                                           '())))))
                   (##fast-call
                    gxc#xform-wrap-source
                    __tmp430603
                    _%stx426310%_))))
              (__tmp430601
               (let ((__obj430566
                      (##structure gx#local-context::t '#f '#f '#f '#f '#f)))
                 (let () (##fast-call gx#local-context:::init!__0 __obj430566))
                 __obj430566)))
          (##fast-call
           call-with-parameters__1
           __tmp430602
           gx#current-expander-context
           __tmp430601)))))
  (define gxc#optimize-match-basic-blocks
    (lambda (_%clauses426270%_)
      (let _%lp426272%_ ((_%rest426274%_ _%clauses426270%_)
                         (_%blocks426275%_ '()))
        (let* ((_%$%rest426276426284%_ _%rest426274%_)
               (_%$%else426278426292%_ (lambda () (reverse _%blocks426275%_)))
               (_%$%K426280426298%_
                (lambda (_%rest426295%_ _%clause426296%_)
                  (let ((__tmp430604
                         (gxc#optimize-match-lift-basic-blocks
                          _%clause426296%_
                          _%blocks426275%_)))
                    (declare (not safe))
                    (_%lp426272%_ _%rest426295%_ __tmp430604)))))
          (if (pair? _%$%rest426276426284%_)
              (let ((_%$%hd426281426301%_ (##car _%$%rest426276426284%_))
                    (_%$%tl426282426303%_ (##cdr _%$%rest426276426284%_)))
                (let* ((_%clause426306%_ _%$%hd426281426301%_)
                       (_%rest426308%_ _%$%tl426282426303%_))
                  (declare (not safe))
                  (_%$%K426280426298%_ _%rest426308%_ _%clause426306%_)))
              (let () (declare (not safe)) (_%$%else426278426292%_)))))))
  (define gxc#optimize-match-lift-basic-blocks
    (lambda (_%clause425618%_ _%blocks425619%_)
      (letrec ((_%bind->args425621%_
                (lambda (_%bind426265%_)
                  (let ((__tmp430605
                         (lambda (_%b426267%_ _%r426268%_)
                           (cons (cons '%#ref (cons (car _%b426267%_) '()))
                                 _%r426268%_))))
                    (##fast-call foldl__0 __tmp430605 '() _%bind426265%_))))
               (_%create-block425622%_
                (lambda (_%body426213%_
                         _%let-bind426214%_
                         _%bind426215%_
                         _%assert426216%_)
                  (let* ((_%id426218%_
                          (let ((__tmp430606 (##gensym '__match)))
                            (##fast-call make-symbol__0 __tmp430606)))
                         (_%id426220%_
                          (let ()
                            (##fast-call
                             gx#core-quote-syntax__0
                             _%id426218%_)))
                         (_%_426222%_
                          (let ()
                            (##fast-call
                             gxc#compile-bind-runtime!
                             _%id426220%_)))
                         (_%block426224%_
                          (cons _%id426220%_
                                (cons _%body426213%_
                                      (cons _%bind426215%_
                                            (cons _%assert426216%_ '())))))
                         (_%continue426226%_
                          (cons '%#call
                                (cons (cons '%#ref (cons _%id426220%_ '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%bind->args425621%_
                                         _%bind426215%_)))))
                         (_%continue426262%_
                          (if (null? _%let-bind426214%_)
                              _%continue426226%_
                              (let ((_%locals426260%_
                                     (map (lambda (_%$%e426227426229%_)
                                            (let* ((_%$%$%e426227426231426238%_
                                                    _%$%e426227426229%_)
                                                   (_%$%E426233426242%_
                                                    (lambda ()
                                                      (let ()
                                                        (declare (not safe))
                                                        (error '"No clause matching"
                                                               _%$%$%e426227426231426238%_
                                                               '([id . expr])))
                                                      '#!void))
                                                   (_%$%K426234426248%_
                                                    (lambda (_%expr426245%_
                                                             _%id426246%_)
                                                      (cons (cons _%id426246%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '())
                    (cons _%expr426245%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (if (pair? _%$%$%e426227426231426238%_)
                                                  (let ((_%$%hd426235426251%_
                                                         (##car _%$%$%e426227426231426238%_))
                                                        (_%$%tl426236426253%_
                                                         (##cdr _%$%$%e426227426231426238%_)))
                                                    (let* ((_%id426256%_
                                                            _%$%hd426235426251%_)
                                                           (_%expr426258%_
                                                            _%$%tl426236426253%_))
                                                      (declare (not safe))
                                                      (_%$%K426234426248%_
                                                       _%expr426258%_
                                                       _%id426256%_)))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%E426233426242%_)))))
                                          _%let-bind426214%_)))
                                (cons '%#let-values
                                      (cons _%locals426260%_
                                            (cons _%continue426226%_ '())))))))
                    (values _%continue426262%_ _%block426224%_))))
               (_%basic-block425623%_
                (lambda (_%body425803%_ _%bind425804%_ _%assert425805%_)
                  (let* ((_%__stx427787427788%_ _%body425803%_)
                         (_%$%g425810425894%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx427787427788%_)))))
                    (let ((_%__kont427789427790%_
                           (lambda (_%$%g425812426149%_
                                    _%$%g425813426150%_
                                    _%$%g425814426151%_)
                             (let ((_g430607_
                                    (let ((__tmp430608
                                           (cons (cons _%$%g425814426151%_ '#t)
                                                 _%assert425805%_)))
                                      (declare (not safe))
                                      (_%create-block425622%_
                                       _%$%g425813426150%_
                                       '()
                                       _%bind425804%_
                                       __tmp430608))))
                               (begin
                                 #!void
                                 (let ((_%k-continue426169%_
                                        (##values-ref _g430607_ 0))
                                       (_%k-block426170%_
                                        (##values-ref _g430607_ 1)))
                                   (let* ((_%__stx427769427770%_
                                           _%$%g425812426149%_)
                                          (_%$%g426173426182%_
                                           (lambda ()
                                             (let ()
                                               (declare (not safe))
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%__stx427769427770%_)))))
                                     (let ((_%__kont427771427772%_
                                            (lambda ()
                                              (values (cons '%#if
                                                            (cons _%$%g425814426151%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%k-continue426169%_
                                (cons _%$%g425812426149%_ '()))))
              (cons _%k-block426170%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (_%__kont427773427774%_
                                            (lambda ()
                                              (let ((_g430609_
                                                     (let ((__tmp430610
                                                            (cons (cons _%$%g425814426151%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '#f)
                          _%assert425805%_)))
               (declare (not safe))
               (_%create-block425622%_
                _%$%g425812426149%_
                '()
                _%bind425804%_
                __tmp430610))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (begin
                                                  #!void
                                                  (let ((_%e-continue426189%_
                                                         (##values-ref
                                                          _g430609_
                                                          0))
                                                        (_%e-block426190%_
                                                         (##values-ref
                                                          _g430609_
                                                          1)))
                                                    (values (cons '%#if
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%g425814426151%_
                                (cons _%k-continue426169%_
                                      (cons _%e-continue426189%_ '()))))
                    (cons _%k-block426170%_
                          (cons _%e-block426190%_ '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%__stx427769427770%_))
                                           (let ((_%$%e426175426197%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%__stx427769427770%_))))
                                             (let ((_%$%tl426177426202%_
                                                    (##cdr _%$%e426175426197%_))
                                                   (_%$%hd426176426200%_
                                                    (##car _%$%e426175426197%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#identifier?
                                                      _%$%hd426176426200%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-eq?
                                                          '%#call
                                                          _%$%hd426176426200%_))
                                                       (_%__kont427771427772%_)
                                                       (_%__kont427773427774%_))
                                                   (_%__kont427773427774%_))))
                                           (_%__kont427773427774%_)))))))))
                          (_%__kont427791427792%_
                           (lambda () (values _%body425803%_ '())))
                          (_%__kont427795427796%_
                           (lambda (_%$%g425858425978%_
                                    _%$%g425859425979%_
                                    _%$%g425860425980%_)
                             (let* ((_%let-bind426015%_
                                     (map cons
                                          (let ((__tmp430611
                                                 (lambda (_%$%g426000426003%_
                                                          _%$%g426001426005%_)
                                                   (cons _%$%g426000426003%_
                                                         _%$%g426001426005%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp430611
                                             '()
                                             _%$%g425860425980%_))
                                          (let ((__tmp430612
                                                 (lambda (_%$%g426007426010%_
                                                          _%$%g426008426012%_)
                                                   (cons _%$%g426007426010%_
                                                         _%$%g426008426012%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp430612
                                             '()
                                             _%$%g425859425979%_))))
                                    (_g430613_
                                     (let ((__tmp430614
                                            (let ()
                                              (##fast-call
                                               foldl__0
                                               cons
                                               _%bind425804%_
                                               _%let-bind426015%_))))
                                       (declare (not safe))
                                       (_%create-block425622%_
                                        _%$%g425858425978%_
                                        _%let-bind426015%_
                                        __tmp430614
                                        _%assert425805%_))))
                               (begin
                                 #!void
                                 (let ((_%continue426017%_
                                        (##values-ref _g430613_ 0))
                                       (_%block426018%_
                                        (##values-ref _g430613_ 1)))
                                   (values _%continue426017%_
                                           (cons _%block426018%_ '())))))))
                          (_%__kont427799427800%_
                           (lambda () (values _%body425803%_ '()))))
                      (let* ((_%__match427878427879%_
                              (lambda (_%$%e425861425906%_
                                       _%$%hd425862425909%_
                                       _%$%tl425863425911%_
                                       _%$%e425864425914%_
                                       _%$%hd425865425917%_
                                       _%$%tl425866425919%_
                                       _%__splice427797427798%_
                                       _%$%target425867425922%_
                                       _%$%tl425869425924%_)
                                (letrec ((_%$%loop425870425927%_
                                          (lambda (_%$%hd425868425930%_
                                                   _%$%expr425874425932%_
                                                   _%$%id425875425933%_)
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd425868425930%_))
                                                (let ((_%$%e425871425935%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd425868425930%_))))
                                                  (let ((_%$%lp-tl425873425940%_
                                                         (##cdr _%$%e425871425935%_))
                                                        (_%$%lp-hd425872425938%_
                                                         (##car _%$%e425871425935%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%lp-hd425872425938%_))
                                                        (let ((_%$%e425878425943%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%lp-hd425872425938%_))))
                  (let ((_%$%tl425880425948%_ (##cdr _%$%e425878425943%_))
                        (_%$%hd425879425946%_ (##car _%$%e425878425943%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd425879425946%_))
                        (let ((_%$%e425881425951%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd425879425946%_))))
                          (let ((_%$%tl425883425956%_
                                 (##cdr _%$%e425881425951%_))
                                (_%$%hd425882425954%_
                                 (##car _%$%e425881425951%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl425883425956%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl425880425948%_))
                                    (let ((_%$%e425884425959%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl425880425948%_))))
                                      (let ((_%$%tl425886425964%_
                                             (##cdr _%$%e425884425959%_))
                                            (_%$%hd425885425962%_
                                             (##car _%$%e425884425959%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl425886425964%_))
                                            (let ((__tmp430616
                                                   (cons _%$%hd425885425962%_
                                                         _%$%expr425874425932%_))
                                                  (__tmp430615
                                                   (cons _%$%hd425882425954%_
                                                         _%$%id425875425933%_)))
                                              (declare (not safe))
                                              (_%$%loop425870425927%_
                                               _%$%lp-tl425873425940%_
                                               __tmp430616
                                               __tmp430615))
                                            (_%__kont427799427800%_))))
                                    (_%__kont427799427800%_))
                                (_%__kont427799427800%_))))
                        (_%__kont427799427800%_))))
                (_%__kont427799427800%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%id425877425968%_
                                                       (reverse _%$%id425875425933%_))
                                                      (_%$%expr425876425967%_
                                                       (reverse _%$%expr425874425932%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl425866425919%_))
                                                      (let ((_%$%e425887425970%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl425866425919%_))))
                                                        (let ((_%$%tl425889425975%_
                                                               (##cdr _%$%e425887425970%_))
                                                              (_%$%hd425888425973%_
                                                               (##car _%$%e425887425970%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl425889425975%_))
                      (_%__kont427795427796%_
                       _%$%hd425888425973%_
                       _%$%expr425876425967%_
                       _%$%id425877425968%_)
                      (_%__kont427799427800%_))))
              (_%__kont427799427800%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop425870425927%_
                                     _%$%target425867425922%_
                                     '()
                                     '())))))
                             (_%__match427854427855%_
                              (lambda (_%$%e425827426026%_
                                       _%$%hd425828426029%_
                                       _%$%tl425829426031%_
                                       _%$%e425830426034%_
                                       _%$%hd425831426037%_
                                       _%$%tl425832426039%_
                                       _%__splice427793427794%_
                                       _%$%target425833426042%_
                                       _%$%tl425835426044%_)
                                (letrec ((_%$%loop425836426047%_
                                          (lambda (_%$%hd425834426050%_)
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd425834426050%_))
                                                (let ((_%$%e425837426053%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd425834426050%_))))
                                                  (let ((_%$%lp-tl425839426058%_
                                                         (##cdr _%$%e425837426053%_))
                                                        (_%$%lp-hd425838426056%_
                                                         (##car _%$%e425837426053%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%lp-hd425838426056%_))
                                                        (let ((_%$%e425840426061%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%lp-hd425838426056%_))))
                  (let ((_%$%tl425842426066%_ (##cdr _%$%e425840426061%_))
                        (_%$%hd425841426064%_ (##car _%$%e425840426061%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd425841426064%_))
                        (let ((_%$%e425843426069%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd425841426064%_))))
                          (let ((_%$%tl425845426074%_
                                 (##cdr _%$%e425843426069%_))
                                (_%$%hd425844426072%_
                                 (##car _%$%e425843426069%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl425845426074%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl425842426066%_))
                                    (let ((_%$%e425846426077%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl425842426066%_))))
                                      (let ((_%$%tl425848426082%_
                                             (##cdr _%$%e425846426077%_))
                                            (_%$%hd425847426080%_
                                             (##car _%$%e425846426077%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd425847426080%_))
                                            (let ((_%$%e425849426085%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd425847426080%_))))
                                              (let ((_%$%tl425851426090%_
                                                     (##cdr _%$%e425849426085%_))
                                                    (_%$%hd425850426088%_
                                                     (##car _%$%e425849426085%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd425850426088%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '%#ref
                                                           _%$%hd425850426088%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl425851426090%_))
                                                            (let ((_%$%e425852426093%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl425851426090%_))))
                      (let ((_%$%tl425854426098%_ (##cdr _%$%e425852426093%_))
                            (_%$%hd425853426096%_ (##car _%$%e425852426093%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl425854426098%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl425848426082%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%loop425836426047%_
                                   _%$%lp-tl425839426058%_))
                                (_%__match427878427879%_
                                 _%$%e425827426026%_
                                 _%$%hd425828426029%_
                                 _%$%tl425829426031%_
                                 _%$%e425830426034%_
                                 _%$%hd425831426037%_
                                 _%$%tl425832426039%_
                                 _%__splice427793427794%_
                                 _%$%target425833426042%_
                                 _%$%tl425835426044%_))
                            (_%__match427878427879%_
                             _%$%e425827426026%_
                             _%$%hd425828426029%_
                             _%$%tl425829426031%_
                             _%$%e425830426034%_
                             _%$%hd425831426037%_
                             _%$%tl425832426039%_
                             _%__splice427793427794%_
                             _%$%target425833426042%_
                             _%$%tl425835426044%_))))
                    (_%__match427878427879%_
                     _%$%e425827426026%_
                     _%$%hd425828426029%_
                     _%$%tl425829426031%_
                     _%$%e425830426034%_
                     _%$%hd425831426037%_
                     _%$%tl425832426039%_
                     _%__splice427793427794%_
                     _%$%target425833426042%_
                     _%$%tl425835426044%_))
                (_%__match427878427879%_
                 _%$%e425827426026%_
                 _%$%hd425828426029%_
                 _%$%tl425829426031%_
                 _%$%e425830426034%_
                 _%$%hd425831426037%_
                 _%$%tl425832426039%_
                 _%__splice427793427794%_
                 _%$%target425833426042%_
                 _%$%tl425835426044%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match427878427879%_
                                                     _%$%e425827426026%_
                                                     _%$%hd425828426029%_
                                                     _%$%tl425829426031%_
                                                     _%$%e425830426034%_
                                                     _%$%hd425831426037%_
                                                     _%$%tl425832426039%_
                                                     _%__splice427793427794%_
                                                     _%$%target425833426042%_
                                                     _%$%tl425835426044%_))))
                                            (_%__match427878427879%_
                                             _%$%e425827426026%_
                                             _%$%hd425828426029%_
                                             _%$%tl425829426031%_
                                             _%$%e425830426034%_
                                             _%$%hd425831426037%_
                                             _%$%tl425832426039%_
                                             _%__splice427793427794%_
                                             _%$%target425833426042%_
                                             _%$%tl425835426044%_))))
                                    (_%__match427878427879%_
                                     _%$%e425827426026%_
                                     _%$%hd425828426029%_
                                     _%$%tl425829426031%_
                                     _%$%e425830426034%_
                                     _%$%hd425831426037%_
                                     _%$%tl425832426039%_
                                     _%__splice427793427794%_
                                     _%$%target425833426042%_
                                     _%$%tl425835426044%_))
                                (_%__match427878427879%_
                                 _%$%e425827426026%_
                                 _%$%hd425828426029%_
                                 _%$%tl425829426031%_
                                 _%$%e425830426034%_
                                 _%$%hd425831426037%_
                                 _%$%tl425832426039%_
                                 _%__splice427793427794%_
                                 _%$%target425833426042%_
                                 _%$%tl425835426044%_))))
                        (_%__match427878427879%_
                         _%$%e425827426026%_
                         _%$%hd425828426029%_
                         _%$%tl425829426031%_
                         _%$%e425830426034%_
                         _%$%hd425831426037%_
                         _%$%tl425832426039%_
                         _%__splice427793427794%_
                         _%$%target425833426042%_
                         _%$%tl425835426044%_))))
                (_%__match427878427879%_
                 _%$%e425827426026%_
                 _%$%hd425828426029%_
                 _%$%tl425829426031%_
                 _%$%e425830426034%_
                 _%$%hd425831426037%_
                 _%$%tl425832426039%_
                 _%__splice427793427794%_
                 _%$%target425833426042%_
                 _%$%tl425835426044%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl425832426039%_))
                                                    (let ((_%$%e425855426102%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl425832426039%_))))
                                                      (let ((_%$%tl425857426107%_
                                                             (##cdr _%$%e425855426102%_))
                                                            (_%$%hd425856426105%_
                                                             (##car _%$%e425855426102%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl425857426107%_))
                                                            (_%__kont427791427792%_)
                                                            (_%__match427878427879%_
                                                             _%$%e425827426026%_
                                                             _%$%hd425828426029%_
                                                             _%$%tl425829426031%_
                                                             _%$%e425830426034%_
                                                             _%$%hd425831426037%_
                                                             _%$%tl425832426039%_
                                                             _%__splice427793427794%_
                                                             _%$%target425833426042%_
                                                             _%$%tl425835426044%_))))
                                                    (_%__match427878427879%_
                                                     _%$%e425827426026%_
                                                     _%$%hd425828426029%_
                                                     _%$%tl425829426031%_
                                                     _%$%e425830426034%_
                                                     _%$%hd425831426037%_
                                                     _%$%tl425832426039%_
                                                     _%__splice427793427794%_
                                                     _%$%target425833426042%_
                                                     _%$%tl425835426044%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop425836426047%_
                                     _%$%target425833426042%_)))))
                             (_%__match427838427839%_
                              (lambda (_%$%e425827426026%_
                                       _%$%hd425828426029%_
                                       _%$%tl425829426031%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#let-values
                                       _%$%hd425828426029%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl425829426031%_))
                                        (let ((_%$%e425830426034%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl425829426031%_))))
                                          (let ((_%$%tl425832426039%_
                                                 (##cdr _%$%e425830426034%_))
                                                (_%$%hd425831426037%_
                                                 (##car _%$%e425830426034%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair/null?
                                                   _%$%hd425831426037%_))
                                                (let ((_%__splice427793427794%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#syntax-split-splice->vector
                                                          _%$%hd425831426037%_
                                                          '0))))
                                                  (let ((_%$%tl425835426044%_
                                                         (##vector-ref
                                                          _%__splice427793427794%_
                                                          '1))
                                                        (_%$%target425833426042%_
                                                         (##vector-ref
                                                          _%__splice427793427794%_
                                                          '0)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl425835426044%_))
                                                        (_%__match427854427855%_
                                                         _%$%e425827426026%_
                                                         _%$%hd425828426029%_
                                                         _%$%tl425829426031%_
                                                         _%$%e425830426034%_
                                                         _%$%hd425831426037%_
                                                         _%$%tl425832426039%_
                                                         _%__splice427793427794%_
                                                         _%$%target425833426042%_
                                                         _%$%tl425835426044%_)
                                                        (_%__kont427799427800%_))))
                                                (_%__kont427799427800%_))))
                                        (_%__kont427799427800%_))
                                    (_%__kont427799427800%_)))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx427787427788%_))
                            (let ((_%$%e425815426117%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx427787427788%_))))
                              (let ((_%$%tl425817426122%_
                                     (##cdr _%$%e425815426117%_))
                                    (_%$%hd425816426120%_
                                     (##car _%$%e425815426117%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd425816426120%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#if
                                           _%$%hd425816426120%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl425817426122%_))
                                            (let ((_%$%e425818426125%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl425817426122%_))))
                                              (let ((_%$%tl425820426130%_
                                                     (##cdr _%$%e425818426125%_))
                                                    (_%$%hd425819426128%_
                                                     (##car _%$%e425818426125%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl425820426130%_))
                                                    (let ((_%$%e425821426133%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl425820426130%_))))
                                                      (let ((_%$%tl425823426138%_
                                                             (##cdr _%$%e425821426133%_))
                                                            (_%$%hd425822426136%_
                                                             (##car _%$%e425821426133%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl425823426138%_))
                                                            (let ((_%$%e425824426141%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl425823426138%_))))
                      (let ((_%$%tl425826426146%_ (##cdr _%$%e425824426141%_))
                            (_%$%hd425825426144%_ (##car _%$%e425824426141%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl425826426146%_))
                            (_%__kont427789427790%_
                             _%$%hd425825426144%_
                             _%$%hd425822426136%_
                             _%$%hd425819426128%_)
                            (_%__kont427799427800%_))))
                    (_%__kont427799427800%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont427799427800%_))))
                                            (_%__kont427799427800%_))
                                        (_%__match427838427839%_
                                         _%$%e425815426117%_
                                         _%$%hd425816426120%_
                                         _%$%tl425817426122%_))
                                    (_%__kont427799427800%_))))
                            (_%__kont427799427800%_)))))))
               (_%fold-blocks425624%_
                (lambda (_%rest425722%_ _%blocks425723%_)
                  (let* ((_%$%rest425724425741%_ _%rest425722%_)
                         (_%$%E425727425745%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (error '"No clause matching"
                                     _%$%rest425724425741%_
                                     '([[name body bind assert] . rest])
                                     '([])))
                            '#!void)))
                    (let ((_%$%K425729425765%_
                           (lambda (_%rest425756%_
                                    _%assert425757%_
                                    _%bind425758%_
                                    _%body425759%_
                                    _%name425760%_)
                             (let ((_g430617_
                                    (let ()
                                      (declare (not safe))
                                      (_%basic-block425623%_
                                       _%body425759%_
                                       _%bind425758%_
                                       _%assert425757%_))))
                               (begin
                                 #!void
                                 (let ((_%body425762%_
                                        (##values-ref _g430617_ 0))
                                       (_%body-blocks425763%_
                                        (##values-ref _g430617_ 1)))
                                   (let ((__tmp430619
                                          (let ()
                                            (##fast-call
                                             foldl__0
                                             cons
                                             _%rest425756%_
                                             _%body-blocks425763%_)))
                                         (__tmp430618
                                          (cons (cons _%name425760%_
                                                      (cons 'continue:
                                                            (cons (cons '%#lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (cons (reverse (map car _%bind425758%_))
                                      (cons _%body425762%_ '())))
                          (cons _%assert425757%_ (cons _%bind425758%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                _%blocks425723%_)))
                                     (declare (not safe))
                                     (_%fold-blocks425624%_
                                      __tmp430619
                                      __tmp430618)))))))
                          (_%$%K425728425750%_ (lambda () _%blocks425723%_)))
                      (let ((_%$%try-match425726425753%_
                             (lambda ()
                               (if (null? _%$%rest425724425741%_)
                                   (let ()
                                     (declare (not safe))
                                     (_%$%K425728425750%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E425727425745%_))))))
                        (if (pair? _%$%rest425724425741%_)
                            (let ((_%$%tl425731425770%_
                                   (##cdr _%$%rest425724425741%_))
                                  (_%$%hd425730425768%_
                                   (##car _%$%rest425724425741%_)))
                              (if (pair? _%$%hd425730425768%_)
                                  (let ((_%$%tl425733425775%_
                                         (##cdr _%$%hd425730425768%_))
                                        (_%$%hd425732425773%_
                                         (##car _%$%hd425730425768%_)))
                                    (if (pair? _%$%tl425733425775%_)
                                        (let ((_%$%tl425735425782%_
                                               (##cdr _%$%tl425733425775%_))
                                              (_%$%hd425734425780%_
                                               (##car _%$%tl425733425775%_)))
                                          (if (pair? _%$%tl425735425782%_)
                                              (let ((_%$%tl425737425789%_
                                                     (##cdr _%$%tl425735425782%_))
                                                    (_%$%hd425736425787%_
                                                     (##car _%$%tl425735425782%_)))
                                                (if (pair? _%$%tl425737425789%_)
                                                    (let ((_%$%tl425739425796%_
                                                           (##cdr _%$%tl425737425789%_))
                                                          (_%$%hd425738425794%_
                                                           (##car _%$%tl425737425789%_)))
                                                      (if (null? _%$%tl425739425796%_)
                                                          (let ((_%name425778%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd425732425773%_)
                        (_%body425785%_ _%$%hd425734425780%_)
                        (_%bind425792%_ _%$%hd425736425787%_)
                        (_%assert425799%_ _%$%hd425738425794%_)
                        (_%rest425801%_ _%$%tl425731425770%_))
                    (let ()
                      (declare (not safe))
                      (_%$%K425729425765%_
                       _%rest425801%_
                       _%assert425799%_
                       _%bind425792%_
                       _%body425785%_
                       _%name425778%_)))
                  (let () (declare (not safe)) (_%$%E425727425745%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%E425727425745%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%E425727425745%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%E425727425745%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E425727425745%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%try-match425726425753%_)))))))))
        (let* ((_%$%clause425625425632%_ _%clause425618%_)
               (_%$%E425627425635%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"No clause matching"
                           _%$%clause425625425632%_
                           '([name . body])))
                  '#!void))
               (_%$%K425628425710%_
                (lambda (_%body425638%_ _%name425639%_)
                  (let* ((_%$%g425641425657%_
                          (lambda (_%$%g425642425654%_)
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g425642425654%_))))
                         (_%$%g425640425707%_
                          (lambda (_%$%g425642425660%_)
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%g425642425660%_))
                                (let ((_%$%e425644425662%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g425642425660%_))))
                                  (let ((_%$%hd425645425665%_
                                         (##car _%$%e425644425662%_))
                                        (_%$%tl425646425667%_
                                         (##cdr _%$%e425644425662%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd425645425665%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#lambda
                                               _%$%hd425645425665%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl425646425667%_))
                                                (let ((_%$%e425647425670%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl425646425667%_))))
                                                  (let ((_%$%hd425648425673%_
                                                         (##car _%$%e425647425670%_))
                                                        (_%$%tl425649425675%_
                                                         (##cdr _%$%e425647425670%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%hd425648425673%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl425649425675%_))
                                                            (let ((_%$%e425650425678%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl425649425675%_))))
                      (let ((_%$%hd425651425681%_ (##car _%$%e425650425678%_))
                            (_%$%tl425652425683%_ (##cdr _%$%e425650425678%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl425652425683%_))
                            (let ((_g430620_
                                   (let ()
                                     (declare (not safe))
                                     (_%basic-block425623%_
                                      _%$%hd425651425681%_
                                      '()
                                      '()))))
                              (begin
                                #!void
                                (let ((_%body425704%_
                                       (##values-ref _g430620_ 0))
                                      (_%body-blocks425705%_
                                       (##values-ref _g430620_ 1)))
                                  (let ((__tmp430621
                                         (cons (cons _%name425639%_
                                                     (cons 'restart:
                                                           (cons (cons '%#lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (cons '() (cons _%body425704%_ '())))
                         (cons '() '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               _%blocks425619%_)))
                                    (declare (not safe))
                                    (_%fold-blocks425624%_
                                     _%body-blocks425705%_
                                     __tmp430621)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g425641425657%_ _%$%g425642425660%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g425641425657%_ _%$%g425642425660%_)))
                (let ()
                  (declare (not safe))
                  (_%$%g425641425657%_ _%$%g425642425660%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g425641425657%_
                                                   _%$%g425642425660%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g425641425657%_
                                               _%$%g425642425660%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g425641425657%_
                                           _%$%g425642425660%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g425641425657%_
                                   _%$%g425642425660%_))))))
                    (declare (not safe))
                    (_%$%g425640425707%_ _%body425638%_)))))
          (if (pair? _%$%clause425625425632%_)
              (let ((_%$%hd425629425713%_ (##car _%$%clause425625425632%_))
                    (_%$%tl425630425715%_ (##cdr _%$%clause425625425632%_)))
                (let* ((_%name425718%_ _%$%hd425629425713%_)
                       (_%body425720%_ _%$%tl425630425715%_))
                  (declare (not safe))
                  (_%$%K425628425710%_ _%body425720%_ _%name425718%_)))
              (let () (declare (not safe)) (_%$%E425627425635%_)))))))
  (define gxc#optimize-match-fold-basic-blocks
    (lambda (_%blocks425227%_)
      (let _%lp425229%_ ((_%rest425231%_ _%blocks425227%_)
                         (_%blocks425232%_ '()))
        (let* ((_%$%rest425233425241%_ _%rest425231%_)
               (_%$%else425235425289%_
                (lambda ()
                  (let ((__tmp430622
                         (lambda (_%block425249%_ _%r425250%_)
                           (let* ((_%$%block425251425262%_ _%block425249%_)
                                  (_%$%E425253425265%_
                                   (lambda ()
                                     (let ()
                                       (declare (not safe))
                                       (error '"No clause matching"
                                              _%$%block425251425262%_
                                              '([name _ kont . _])))
                                     '#!void))
                                  (_%$%K425254425271%_
                                   (lambda (_%kont425268%_ _%name425269%_)
                                     (cons (cons _%name425269%_ _%kont425268%_)
                                           _%r425250%_))))
                             (if (pair? _%$%block425251425262%_)
                                 (let ((_%$%hd425255425274%_
                                        (##car _%$%block425251425262%_))
                                       (_%$%tl425256425276%_
                                        (##cdr _%$%block425251425262%_)))
                                   (let ((_%name425279%_ _%$%hd425255425274%_))
                                     (if (pair? _%$%tl425256425276%_)
                                         (let ((_%$%tl425258425281%_
                                                (##cdr _%$%tl425256425276%_)))
                                           (if (pair? _%$%tl425258425281%_)
                                               (let* ((_%$%hd425259425284%_
                                                       (##car _%$%tl425258425281%_))
                                                      (_%kont425287%_
                                                       _%$%hd425259425284%_))
                                                 (declare (not safe))
                                                 (_%$%K425254425271%_
                                                  _%kont425287%_
                                                  _%name425279%_))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%E425253425265%_))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%E425253425265%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%E425253425265%_)))))))
                    (##fast-call foldl__0 __tmp430622 '() _%blocks425232%_))))
               (_%$%K425237425606%_
                (lambda (_%rest425292%_ _%block425293%_)
                  (let* ((_%$%block425294425319%_ _%block425293%_)
                         (_%$%E425297425323%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (error '"No clause matching"
                                     _%$%block425294425319%_
                                     '([name restart: kont assert])
                                     '([name continue: kont assert bind])))
                            '#!void)))
                    (let ((_%$%K425309425577%_
                           (lambda (_%assert425499%_
                                    _%kont425500%_
                                    _%name425501%_)
                             (let* ((_%$%g425503425519%_
                                     (lambda (_%$%g425504425516%_)
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g425504425516%_))))
                                    (_%$%g425502425574%_
                                     (lambda (_%$%g425504425522%_)
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%g425504425522%_))
                                           (let ((_%$%e425506425524%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%g425504425522%_))))
                                             (let ((_%$%hd425507425527%_
                                                    (##car _%$%e425506425524%_))
                                                   (_%$%tl425508425529%_
                                                    (##cdr _%$%e425506425524%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#identifier?
                                                      _%$%hd425507425527%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-eq?
                                                          '%#lambda
                                                          _%$%hd425507425527%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%tl425508425529%_))
                                                           (let ((_%$%e425509425532%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%tl425508425529%_))))
                     (let ((_%$%hd425510425535%_ (##car _%$%e425509425532%_))
                           (_%$%tl425511425537%_ (##cdr _%$%e425509425532%_)))
                       (if (let ()
                             (##fast-call gx#stx-null? _%$%hd425510425535%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%tl425511425537%_))
                               (let ((_%$%e425512425540%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%tl425511425537%_))))
                                 (let ((_%$%hd425513425543%_
                                        (##car _%$%e425512425540%_))
                                       (_%$%tl425514425545%_
                                        (##cdr _%$%e425512425540%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-null?
                                          _%$%tl425514425545%_))
                                       (let* ((_%body425563%_
                                               (gxc#optimize-match-block
                                                _%$%hd425513425543%_
                                                _%assert425499%_
                                                '()
                                                _%rest425292%_))
                                              (_%block425565%_
                                               (cons _%name425501%_
                                                     (cons 'restart:
                                                           (cons (cons '%#lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (cons '() (cons _%body425563%_ '())))
                         (cons _%assert425499%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%blocks425567%_
                                               (cons _%block425565%_
                                                     _%blocks425232%_))
                                              (_%rest425569%_
                                               (gxc#optimize-match-prune-blocks
                                                _%rest425292%_
                                                _%blocks425567%_))
                                              (_%rest425571%_
                                               (gxc#optimize-match-fuse-restart-blocks
                                                _%rest425569%_
                                                _%blocks425567%_)))
                                         (declare (not safe))
                                         (_%lp425229%_
                                          _%rest425571%_
                                          _%blocks425567%_))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g425503425519%_
                                          _%$%g425504425522%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g425503425519%_ _%$%g425504425522%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%g425503425519%_ _%$%g425504425522%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g425503425519%_ _%$%g425504425522%_)))
               (let ()
                 (declare (not safe))
                 (_%$%g425503425519%_ _%$%g425504425522%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g425503425519%_
                                                      _%$%g425504425522%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g425503425519%_
                                              _%$%g425504425522%_))))))
                               (declare (not safe))
                               (_%$%g425502425574%_ _%kont425500%_))))
                          (_%$%K425298425460%_
                           (lambda (_%bind425327%_
                                    _%assert425328%_
                                    _%kont425329%_
                                    _%name425330%_)
                             (let* ((_%$%g425332425358%_
                                     (lambda (_%$%g425333425355%_)
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g425333425355%_))))
                                    (_%$%g425331425457%_
                                     (lambda (_%$%g425333425361%_)
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%g425333425361%_))
                                           (let ((_%$%e425336425363%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%g425333425361%_))))
                                             (let ((_%$%hd425337425366%_
                                                    (##car _%$%e425336425363%_))
                                                   (_%$%tl425338425368%_
                                                    (##cdr _%$%e425336425363%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#identifier?
                                                      _%$%hd425337425366%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-eq?
                                                          '%#lambda
                                                          _%$%hd425337425366%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%tl425338425368%_))
                                                           (let ((_%$%e425339425371%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%tl425338425368%_))))
                     (let ((_%$%hd425340425374%_ (##car _%$%e425339425371%_))
                           (_%$%tl425341425376%_ (##cdr _%$%e425339425371%_)))
                       (if (let ()
                             (##fast-call
                              gx#stx-pair/null?
                              _%$%hd425340425374%_))
                           (let ((_g430623_
                                  (let ()
                                    (##fast-call
                                     gx#syntax-split-splice
                                     _%$%hd425340425374%_
                                     '0))))
                             (begin
                               #!void
                               (let ((_%$%target425342425379%_
                                      (##values-ref _g430623_ 0))
                                     (_%$%tl425344425381%_
                                      (##values-ref _g430623_ 1)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl425344425381%_))
                                     (letrec ((_%$%loop425345425384%_
                                               (lambda (_%$%hd425343425387%_
                                                        _%$%id425349425389%_)
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%hd425343425387%_))
                                                     (let ((_%$%e425346425391%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%hd425343425387%_))))
                                                       (let ((_%$%lp-hd425347425394%_
                                                              (##car _%$%e425346425391%_))
                                                             (_%$%lp-tl425348425396%_
                                                              (##cdr _%$%e425346425391%_)))
                                                         (let ((__tmp430624
                                                                (cons _%$%lp-hd425347425394%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%id425349425389%_)))
                   (declare (not safe))
                   (_%$%loop425345425384%_
                    _%$%lp-tl425348425396%_
                    __tmp430624))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ((_%$%id425350425399%_
                                                            (reverse _%$%id425349425389%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%tl425341425376%_))
                                                           (let ((_%$%e425351425401%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%tl425341425376%_))))
                     (let ((_%$%hd425352425404%_ (##car _%$%e425351425401%_))
                           (_%$%tl425353425406%_ (##cdr _%$%e425351425401%_)))
                       (if (let ()
                             (##fast-call gx#stx-null? _%$%tl425353425406%_))
                           (let* ((_%body425439%_
                                   (gxc#optimize-match-block
                                    _%$%hd425352425404%_
                                    _%assert425328%_
                                    _%bind425327%_
                                    _%rest425292%_))
                                  (_%block425448%_
                                   (cons _%name425330%_
                                         (cons 'continue:
                                               (cons (cons '%#lambda
                                                           (cons (let ((__tmp430625
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (lambda (_%$%g425440425443%_
                                         _%$%g425441425445%_)
                                  (cons _%$%g425440425443%_
                                        _%$%g425441425445%_))))
                           (##fast-call
                            foldr__0
                            __tmp430625
                            '()
                            _%$%id425350425399%_))
                         (cons _%body425439%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%assert425328%_
                                                           (cons _%bind425327%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (_%blocks425450%_
                                   (cons _%block425448%_ _%blocks425232%_))
                                  (_%rest425452%_
                                   (gxc#optimize-match-prune-blocks
                                    _%rest425292%_
                                    _%blocks425450%_))
                                  (_%rest425454%_
                                   (gxc#optimize-match-fuse-restart-blocks
                                    _%rest425452%_
                                    _%blocks425450%_)))
                             (declare (not safe))
                             (_%lp425229%_ _%rest425454%_ _%blocks425450%_))
                           (let ()
                             (declare (not safe))
                             (_%$%g425332425358%_ _%$%g425333425361%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g425332425358%_ _%$%g425333425361%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       (let ()
                                         (declare (not safe))
                                         (_%$%loop425345425384%_
                                          _%$%target425342425379%_
                                          '())))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g425332425358%_
                                        _%$%g425333425361%_))))))
                           (let ()
                             (declare (not safe))
                             (_%$%g425332425358%_ _%$%g425333425361%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g425332425358%_ _%$%g425333425361%_)))
               (let ()
                 (declare (not safe))
                 (_%$%g425332425358%_ _%$%g425333425361%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g425332425358%_
                                                      _%$%g425333425361%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g425332425358%_
                                              _%$%g425333425361%_))))))
                               (declare (not safe))
                               (_%$%g425331425457%_ _%kont425329%_)))))
                      (let* ((_%__match427964427965%_
                              (lambda (_%$%hd425299425463%_
                                       _%$%tl425300425465%_
                                       _%$%hd425301425470%_
                                       _%$%tl425302425472%_
                                       _%$%hd425303425475%_
                                       _%$%tl425304425477%_
                                       _%$%hd425305425482%_
                                       _%$%tl425306425484%_
                                       _%$%hd425307425489%_
                                       _%$%tl425308425491%_)
                                (let ((_%name425468%_ _%$%hd425299425463%_)
                                      (_%kont425480%_ _%$%hd425303425475%_)
                                      (_%assert425487%_ _%$%hd425305425482%_)
                                      (_%bind425494%_ _%$%hd425307425489%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E425297425323%_)))))
                             (_%__match427958427959%_
                              (lambda (_%$%hd425299425463%_
                                       _%$%tl425300425465%_
                                       _%$%hd425301425470%_
                                       _%$%tl425302425472%_
                                       _%$%hd425303425475%_
                                       _%$%tl425304425477%_
                                       _%$%hd425305425482%_
                                       _%$%tl425306425484%_)
                                (let ((_%name425468%_ _%$%hd425299425463%_)
                                      (_%kont425480%_ _%$%hd425303425475%_)
                                      (_%assert425487%_ _%$%hd425305425482%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E425297425323%_)))))
                             (_%__match427952427953%_
                              (lambda (_%$%hd425299425463%_
                                       _%$%tl425300425465%_
                                       _%$%hd425301425470%_
                                       _%$%tl425302425472%_
                                       _%$%hd425303425475%_
                                       _%$%tl425304425477%_)
                                (let ((_%name425468%_ _%$%hd425299425463%_)
                                      (_%kont425480%_ _%$%hd425303425475%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E425297425323%_)))))
                             (_%__match427946427947%_
                              (lambda (_%$%hd425299425463%_
                                       _%$%tl425300425465%_
                                       _%$%hd425301425470%_
                                       _%$%tl425302425472%_)
                                (let ((_%name425468%_ _%$%hd425299425463%_))
                                  (declare (not safe))
                                  (_%$%E425297425323%_))))
                             (_%__match427942427943%_
                              (lambda (_%$%hd425299425463%_
                                       _%$%tl425300425465%_
                                       _%$%hd425301425470%_
                                       _%$%tl425302425472%_)
                                (let ((_%name425468%_ _%$%hd425299425463%_))
                                  (declare (not safe))
                                  (_%$%E425297425323%_))))
                             (_%__match427936427937%_
                              (lambda (_%$%hd425299425463%_
                                       _%$%tl425300425465%_)
                                (let ((_%name425468%_ _%$%hd425299425463%_))
                                  (declare (not safe))
                                  (_%$%E425297425323%_)))))
                        (if (pair? _%$%block425294425319%_)
                            (let ((_%$%tl425311425582%_
                                   (##cdr _%$%block425294425319%_))
                                  (_%$%hd425310425580%_
                                   (##car _%$%block425294425319%_)))
                              (if (pair? _%$%tl425311425582%_)
                                  (let ((_%$%tl425313425589%_
                                         (##cdr _%$%tl425311425582%_))
                                        (_%$%hd425312425587%_
                                         (##car _%$%tl425311425582%_)))
                                    (if (##eq? _%$%hd425312425587%_ 'restart:)
                                        (if (pair? _%$%tl425313425589%_)
                                            (let ((_%$%tl425315425594%_
                                                   (##cdr _%$%tl425313425589%_))
                                                  (_%$%hd425314425592%_
                                                   (##car _%$%tl425313425589%_)))
                                              (if (pair? _%$%tl425315425594%_)
                                                  (let ((_%$%tl425317425601%_
                                                         (##cdr _%$%tl425315425594%_))
                                                        (_%$%hd425316425599%_
                                                         (##car _%$%tl425315425594%_)))
                                                    (if (null? _%$%tl425317425601%_)
                                                        (let ((_%name425585%_
                                                               _%$%hd425310425580%_)
                                                              (_%kont425597%_
                                                               _%$%hd425314425592%_)
                                                              (_%assert425604%_
                                                               _%$%hd425316425599%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%K425309425577%_
                                                             _%assert425604%_
                                                             _%kont425597%_
                                                             _%name425585%_)))
                                                        (_%__match427942427943%_
                                                         _%$%hd425310425580%_
                                                         _%$%tl425311425582%_
                                                         _%$%hd425312425587%_
                                                         _%$%tl425313425589%_)))
                                                  (_%__match427942427943%_
                                                   _%$%hd425310425580%_
                                                   _%$%tl425311425582%_
                                                   _%$%hd425312425587%_
                                                   _%$%tl425313425589%_)))
                                            (_%__match427942427943%_
                                             _%$%hd425310425580%_
                                             _%$%tl425311425582%_
                                             _%$%hd425312425587%_
                                             _%$%tl425313425589%_))
                                        (if (##eq? _%$%hd425312425587%_
                                                   'continue:)
                                            (if (pair? _%$%tl425313425589%_)
                                                (let ((_%$%tl425304425477%_
                                                       (##cdr _%$%tl425313425589%_))
                                                      (_%$%hd425303425475%_
                                                       (##car _%$%tl425313425589%_)))
                                                  (if (pair? _%$%tl425304425477%_)
                                                      (let ((_%$%tl425306425484%_
                                                             (##cdr _%$%tl425304425477%_))
                                                            (_%$%hd425305425482%_
                                                             (##car _%$%tl425304425477%_)))
                                                        (if (pair? _%$%tl425306425484%_)
                                                            (let ((_%$%tl425308425491%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##cdr _%$%tl425306425484%_))
                          (_%$%hd425307425489%_ (##car _%$%tl425306425484%_)))
                      (if (null? _%$%tl425308425491%_)
                          (let ((_%name425468%_ _%$%hd425310425580%_)
                                (_%kont425480%_ _%$%hd425303425475%_)
                                (_%assert425487%_ _%$%hd425305425482%_)
                                (_%bind425494%_ _%$%hd425307425489%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K425298425460%_
                               _%bind425494%_
                               _%assert425487%_
                               _%kont425480%_
                               _%name425468%_)))
                          (_%__match427964427965%_
                           _%$%hd425310425580%_
                           _%$%tl425311425582%_
                           _%$%hd425312425587%_
                           _%$%tl425313425589%_
                           _%$%hd425303425475%_
                           _%$%tl425304425477%_
                           _%$%hd425305425482%_
                           _%$%tl425306425484%_
                           _%$%hd425307425489%_
                           _%$%tl425308425491%_)))
                    (_%__match427958427959%_
                     _%$%hd425310425580%_
                     _%$%tl425311425582%_
                     _%$%hd425312425587%_
                     _%$%tl425313425589%_
                     _%$%hd425303425475%_
                     _%$%tl425304425477%_
                     _%$%hd425305425482%_
                     _%$%tl425306425484%_)))
              (_%__match427952427953%_
               _%$%hd425310425580%_
               _%$%tl425311425582%_
               _%$%hd425312425587%_
               _%$%tl425313425589%_
               _%$%hd425303425475%_
               _%$%tl425304425477%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match427946427947%_
                                                 _%$%hd425310425580%_
                                                 _%$%tl425311425582%_
                                                 _%$%hd425312425587%_
                                                 _%$%tl425313425589%_))
                                            (_%__match427942427943%_
                                             _%$%hd425310425580%_
                                             _%$%tl425311425582%_
                                             _%$%hd425312425587%_
                                             _%$%tl425313425589%_))))
                                  (_%__match427936427937%_
                                   _%$%hd425310425580%_
                                   _%$%tl425311425582%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%E425297425323%_)))))))))
          (if (pair? _%$%rest425233425241%_)
              (let ((_%$%hd425238425609%_ (##car _%$%rest425233425241%_))
                    (_%$%tl425239425611%_ (##cdr _%$%rest425233425241%_)))
                (let* ((_%block425614%_ _%$%hd425238425609%_)
                       (_%rest425616%_ _%$%tl425239425611%_))
                  (declare (not safe))
                  (_%$%K425237425606%_ _%rest425616%_ _%block425614%_)))
              (let () (declare (not safe)) (_%$%else425235425289%_)))))))
  (define gxc#optimize-match-block
    (lambda (_%body419786%_ _%assert419787%_ _%bind419788%_ _%blocks419789%_)
      (letrec* ((_%env-assert420024%_ '())
                (_%env-type420025%_ '())
                (_%env-bind420026%_ '())
                (_%prefix-only?420027%_
                 (let ((_%context425222%_
                        (let ()
                          (declare (not safe))
                          (gxc#current-annotation-optimizer))))
                   (if (pair? _%context425222%_)
                       (let ((_%$e425224%_
                              (eq? (##car _%context425222%_) '@syntax-case)))
                         (if _%$e425224%_
                             _%$e425224%_
                             (memq '@match:prefix _%context425222%_)))
                       '#f)))
                (_%block-index420028%_
                 (map (lambda (_%block425220%_)
                        (cons (let ((__tmp430626 (car _%block425220%_)))
                                (##fast-call
                                 gxc#identifier-symbol
                                 __tmp430626))
                              _%block425220%_))
                      _%blocks419789%_))
                (_%inline-cache420029%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%do-assert420030%_
                 (lambda (_%assert425144%_ _%K425145%_)
                   (if (pair? _%assert425144%_)
                       (let _%lp425147%_ ((_%rest425149%_ _%assert425144%_)
                                          (_%env-assert425150%_
                                           _%env-assert420024%_)
                                          (_%env-type425151%_
                                           _%env-type420025%_))
                         (let* ((_%$%rest425152425160%_ _%rest425149%_)
                                (_%$%else425154425168%_
                                 (lambda ()
                                   (let ()
                                     (declare (not safe))
                                     (_%do-assert!420036%_
                                      _%env-assert425150%_
                                      _%env-type425151%_
                                      _%K425145%_))))
                                (_%$%K425156425208%_
                                 (lambda (_%rest425171%_ _%assert425172%_)
                                   (let* ((_%$%assert425173425180%_
                                           _%assert425172%_)
                                          (_%$%E425175425183%_
                                           (lambda ()
                                             (let ()
                                               (declare (not safe))
                                               (error '"No clause matching"
                                                      _%$%assert425173425180%_
                                                      '([expr . val])))
                                             '#!void))
                                          (_%$%K425176425196%_
                                           (lambda (_%val425186%_
                                                    _%expr425187%_)
                                             (let* ((_%sexpr425189%_
                                                     (gxc#apply-generate-runtime-repr
                                                      _%expr425187%_))
                                                    (_%env-assert425191%_
                                                     (cons (cons _%sexpr425189%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%val425186%_)
                   _%env-assert425150%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%env-type425193%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%fold-assert-type420032%_
                                                        _%expr425187%_
                                                        _%val425186%_
                                                        _%env-type425151%_))))
                                               (declare (not safe))
                                               (_%lp425147%_
                                                _%rest425171%_
                                                _%env-assert425191%_
                                                _%env-type425193%_)))))
                                     (if (pair? _%$%assert425173425180%_)
                                         (let ((_%$%hd425177425199%_
                                                (##car _%$%assert425173425180%_))
                                               (_%$%tl425178425201%_
                                                (##cdr _%$%assert425173425180%_)))
                                           (let* ((_%expr425204%_
                                                   _%$%hd425177425199%_)
                                                  (_%val425206%_
                                                   _%$%tl425178425201%_))
                                             (declare (not safe))
                                             (_%$%K425176425196%_
                                              _%val425206%_
                                              _%expr425204%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%E425175425183%_)))))))
                           (if (pair? _%$%rest425152425160%_)
                               (let ((_%$%hd425157425211%_
                                      (##car _%$%rest425152425160%_))
                                     (_%$%tl425158425213%_
                                      (##cdr _%$%rest425152425160%_)))
                                 (let* ((_%assert425216%_ _%$%hd425157425211%_)
                                        (_%rest425218%_ _%$%tl425158425213%_))
                                   (declare (not safe))
                                   (_%$%K425156425208%_
                                    _%rest425218%_
                                    _%assert425216%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%else425154425168%_)))))
                       (_%K425145%_))))
                (_%predicate-type420031%_
                 (lambda (_%id425089%_)
                   (let* ((_%sym425091%_
                           (let ()
                             (##fast-call gxc#identifier-symbol _%id425089%_)))
                          (_%$e425093%_ _%sym425091%_))
                     (let ((_%$%default425095425126%_
                            (lambda ()
                              (let* ((_%$%g425098425105%_
                                      (let ()
                                        (##fast-call
                                         gxc#optimizer-resolve-type
                                         _%sym425091%_)))
                                     (_%$%else425100425113%_ (lambda () '#f))
                                     (_%$%K425102425118%_
                                      (lambda (_%t425116%_)
                                        (let ((__tmp430627
                                               (list 'predicate-type
                                                     _%id425089%_)))
                                          (##fast-call
                                           gxc#optimizer-resolve-class
                                           __tmp430627
                                           _%t425116%_)))))
                                (if (##structure-instance-of?
                                     _%$%g425098425105%_
                                     'gxc#!predicate::t)
                                    (let* ((_%$%e425103425121%_
                                            (##unchecked-structure-ref
                                             _%$%g425098425105%_
                                             '1
                                             '#f
                                             '#f))
                                           (_%t425124%_ _%$%e425103425121%_))
                                      (declare (not safe))
                                      (_%$%K425102425118%_ _%t425124%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else425100425113%_))))))
                           (_%$%table425096425128%_
                            '#(#f
                               (##box? . 3)
                               #f
                               (##pair? . 0)
                               #f
                               (gx#stx-vector? . 7)
                               (gx#identifier? . 4)
                               #f
                               #f
                               #f
                               (vector? . 2)
                               #f
                               #f
                               #f
                               #f
                               #f
                               (null? . 1)
                               #f
                               #f
                               #f
                               #f
                               (gx#stx-pair? . 5)
                               #f
                               (gx#stx-null? . 6)
                               #f
                               #f
                               #f
                               (##vector? . 2)
                               #f
                               (pair? . 0)
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               (gx#stx-datum? . 9)
                               (box? . 3)
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               (##null? . 1)
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               (gx#stx-box? . 8)
                               #f
                               #f
                               #f)))
                       (if (symbol? _%$e425093%_)
                           (let* ((_%h425131%_ (##symbol-hash _%$e425093%_))
                                  (_%ix425134%_ (##fxmodulo _%h425131%_ '63))
                                  (_%q425137%_
                                   (##vector-ref
                                    _%$%table425096425128%_
                                    _%ix425134%_)))
                             (if _%q425137%_
                                 (if (eq? (##car _%q425137%_) _%$e425093%_)
                                     (let ((_%x425141%_ (##cdr _%q425137%_)))
                                       (if (##fx< _%x425141%_ '5)
                                           (if (##fx< _%x425141%_ '2)
                                               (if (##fx= _%x425141%_ '0)
                                                   'pair
                                                   'null)
                                               (if (##fx= _%x425141%_ '2)
                                                   'vector
                                                   (if (##fx= _%x425141%_ '3)
                                                       'box
                                                       'identifier)))
                                           (if (##fx< _%x425141%_ '7)
                                               (if (##fx= _%x425141%_ '5)
                                                   'stx-pair
                                                   'stx-null)
                                               (if (##fx= _%x425141%_ '7)
                                                   'stx-vector
                                                   (if (##fx= _%x425141%_ '8)
                                                       'stx-box
                                                       'stx-datum)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%default425095425126%_)))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%default425095425126%_))))
                           (let ()
                             (declare (not safe))
                             (_%$%default425095425126%_)))))))
                (_%fold-assert-type420032%_
                 (lambda (_%expr424035%_ _%val424036%_ _%env424037%_)
                   (let* ((_%__stx428061428062%_ _%expr424035%_)
                          (_%$%g424045424224%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx428061428062%_)))))
                     (let ((_%__kont428063428064%_
                            (lambda (_%$%g424047425057%_ _%$%g424048425058%_)
                              (let ((_%$e425080%_
                                     (let ()
                                       (declare (not safe))
                                       (_%predicate-type420031%_
                                        _%$%g424048425058%_))))
                                (if _%$e425080%_
                                    (let ((_%t425083%_ _%$e425080%_))
                                      (cons (cons _%$%g424047425057%_
                                                  (cons _%t425083%_
                                                        (cons _%val424036%_
                                                              '())))
                                            _%env424037%_))
                                    _%env424037%_))))
                           (_%__kont428065428066%_
                            (lambda (_%$%g424070424746%_
                                     _%$%g424071424747%_
                                     _%$%g424072424748%_)
                              (let ((_%$e424773%_
                                     (let ()
                                       (##fast-call
                                        gxc#identifier-symbol
                                        _%$%g424072424748%_))))
                                (if (or (eq? '##fx= _%$e424773%_)
                                        (eq? 'fx= _%$e424773%_))
                                    (let* ((_%__stx427967427968%_
                                            _%$%g424071424747%_)
                                           (_%$%g424780424809%_
                                            (lambda ()
                                              (let ()
                                                (declare (not safe))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%__stx427967427968%_)))))
                                      (let ((_%__kont427969427970%_
                                             (lambda (_%$%g424782424877%_
                                                      _%$%g424783424878%_)
                                               (let ((_%$e424903%_
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%countf-symbol420033%_
                                                         _%$%g424783424878%_))))
                                                 (if _%$e424903%_
                                                     (let ((_%sym424906%_
                                                            _%$e424903%_))
                                                       (cons (cons _%$%g424782424877%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%sym424906%_
                                 (cons (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g424070424746%_))
                                       (cons _%val424036%_ '()))))
                     _%env424037%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%env424037%_))))
                                            (_%__kont427971427972%_
                                             (lambda () _%env424037%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%__stx427967427968%_))
                                            (let ((_%$%e424784424821%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%__stx427967427968%_))))
                                              (let ((_%$%tl424786424826%_
                                                     (##cdr _%$%e424784424821%_))
                                                    (_%$%hd424785424824%_
                                                     (##car _%$%e424784424821%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd424785424824%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '%#call
                                                           _%$%hd424785424824%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl424786424826%_))
                                                            (let ((_%$%e424787424829%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl424786424826%_))))
                      (let ((_%$%tl424789424834%_ (##cdr _%$%e424787424829%_))
                            (_%$%hd424788424832%_ (##car _%$%e424787424829%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd424788424832%_))
                            (let ((_%$%e424790424837%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd424788424832%_))))
                              (let ((_%$%tl424792424842%_
                                     (##cdr _%$%e424790424837%_))
                                    (_%$%hd424791424840%_
                                     (##car _%$%e424790424837%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd424791424840%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#ref
                                           _%$%hd424791424840%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl424792424842%_))
                                            (let ((_%$%e424793424845%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl424792424842%_))))
                                              (let ((_%$%tl424795424850%_
                                                     (##cdr _%$%e424793424845%_))
                                                    (_%$%hd424794424848%_
                                                     (##car _%$%e424793424845%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl424795424850%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl424789424834%_))
                                                        (let ((_%$%e424796424853%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl424789424834%_))))
                  (let ((_%$%tl424798424858%_ (##cdr _%$%e424796424853%_))
                        (_%$%hd424797424856%_ (##car _%$%e424796424853%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd424797424856%_))
                        (let ((_%$%e424799424861%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd424797424856%_))))
                          (let ((_%$%tl424801424866%_
                                 (##cdr _%$%e424799424861%_))
                                (_%$%hd424800424864%_
                                 (##car _%$%e424799424861%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#identifier?
                                   _%$%hd424800424864%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#ref
                                       _%$%hd424800424864%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl424801424866%_))
                                        (let ((_%$%e424802424869%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl424801424866%_))))
                                          (let ((_%$%tl424804424874%_
                                                 (##cdr _%$%e424802424869%_))
                                                (_%$%hd424803424872%_
                                                 (##car _%$%e424802424869%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl424804424874%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl424798424858%_))
                                                    (_%__kont427969427970%_
                                                     _%$%hd424803424872%_
                                                     _%$%hd424794424848%_)
                                                    (_%__kont427971427972%_))
                                                (_%__kont427971427972%_))))
                                        (_%__kont427971427972%_))
                                    (_%__kont427971427972%_))
                                (_%__kont427971427972%_))))
                        (_%__kont427971427972%_))))
                (_%__kont427971427972%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont427971427972%_))))
                                            (_%__kont427971427972%_))
                                        (_%__kont427971427972%_))
                                    (_%__kont427971427972%_))))
                            (_%__kont427971427972%_))))
                    (_%__kont427971427972%_))
                (_%__kont427971427972%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont427971427972%_))))
                                            (_%__kont427971427972%_))))
                                    (if (or (eq? '##eq? _%$e424773%_)
                                            (eq? 'eq? _%$e424773%_)
                                            (eq? '##eqv? _%$e424773%_)
                                            (eq? 'eqv? _%$e424773%_)
                                            (eq? '##equal? _%$e424773%_)
                                            (eq? 'equal? _%$e424773%_)
                                            (eq? 'gx#free-identifier=?
                                                 _%$e424773%_)
                                            (eq? 'gx#stx-eq? _%$e424773%_))
                                        (let* ((_%sym424935%_
                                                (let ()
                                                  (declare (not safe))
                                                  (_%eqf-symbol420034%_
                                                   _%$e424773%_)))
                                               (_%__stx428035428036%_
                                                _%$%g424071424747%_)
                                               (_%$%g424938424951%_
                                                (lambda ()
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%__stx428035428036%_)))))
                                          (let ((_%__kont428037428038%_
                                                 (lambda (_%$%g424940424979%_)
                                                   (cons (cons _%$%g424940424979%_
                                                               (cons _%sym424935%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%g424070424746%_))
                                   (cons _%val424036%_ '()))))
                 _%env424037%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont428039428040%_
                                                 (lambda () _%env424037%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%__stx428035428036%_))
                                                (let ((_%$%e424941424963%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%__stx428035428036%_))))
                                                  (let ((_%$%tl424943424968%_
                                                         (##cdr _%$%e424941424963%_))
                                                        (_%$%hd424942424966%_
                                                         (##car _%$%e424941424963%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd424942424966%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#ref
                                                               _%$%hd424942424966%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl424943424968%_))
                        (let ((_%$%e424944424971%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl424943424968%_))))
                          (let ((_%$%tl424946424976%_
                                 (##cdr _%$%e424944424971%_))
                                (_%$%hd424945424974%_
                                 (##car _%$%e424944424971%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl424946424976%_))
                                (let ()
                                  (declare (not safe))
                                  (_%__kont428037428038%_
                                   _%$%hd424945424974%_))
                                (let ()
                                  (declare (not safe))
                                  (_%__kont428039428040%_)))))
                        (let () (declare (not safe)) (_%__kont428039428040%_)))
                    (let () (declare (not safe)) (_%__kont428039428040%_)))
                (let () (declare (not safe)) (_%__kont428039428040%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%__kont428039428040%_)))))
                                        _%env424037%_)))))
                           (_%__kont428067428068%_
                            (lambda (_%$%g424097424650%_
                                     _%$%g424098424651%_
                                     _%$%g424099424652%_)
                              (let ((__tmp430628
                                     (cons (let ()
                                             (##fast-call
                                              gx#datum->syntax__0
                                              '#f
                                              '%#call))
                                           (cons (cons (let ()
                                                         (##fast-call
                                                          gx#datum->syntax__0
                                                          '#f
                                                          '%#ref))
                                                       (cons _%$%g424099424652%_
                                                             '()))
                                                 (cons _%$%g424097424650%_
                                                       (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##fast-call gx#datum->syntax__0 '#f '%#quote))
                           (cons _%$%g424098424651%_ '()))
                     '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                (declare (not safe))
                                (_%fold-assert-type420032%_
                                 __tmp430628
                                 _%val424036%_
                                 _%env424037%_))))
                           (_%__kont428069428070%_
                            (lambda (_%$%g424124424540%_
                                     _%$%g424125424541%_
                                     _%$%g424126424542%_)
                              (let ((_%$e424571%_
                                     (let ()
                                       (##fast-call
                                        gxc#identifier-symbol
                                        _%$%g424126424542%_))))
                                (if (or (eq? 'gx#free-identifier=?
                                             _%$e424571%_)
                                        (eq? 'gx#stx-eq? _%$e424571%_))
                                    (let ((_%sym424579%_
                                           (let ()
                                             (declare (not safe))
                                             (_%eqf-symbol420034%_
                                              _%$e424571%_))))
                                      (cons (cons _%$%g424125424541%_
                                                  (cons _%sym424579%_
                                                        (cons _%$%g424124424540%_
                                                              (cons _%val424036%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            _%env424037%_))
                                    _%env424037%_))))
                           (_%__kont428071428072%_
                            (lambda (_%$%g424157424424%_
                                     _%$%g424158424425%_
                                     _%$%g424159424426%_)
                              (let ((__tmp430629
                                     (cons (let ()
                                             (##fast-call
                                              gx#datum->syntax__0
                                              '#f
                                              '%#call))
                                           (cons (cons (let ()
                                                         (##fast-call
                                                          gx#datum->syntax__0
                                                          '#f
                                                          '%#ref))
                                                       (cons _%$%g424159424426%_
                                                             '()))
                                                 (cons (cons (let ()
                                                               (##fast-call
                                                                gx#datum->syntax__0
                                                                '#f
                                                                '%#ref))
                                                             (cons _%$%g424157424424%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               (cons (cons (let ()
                             (##fast-call
                              gx#datum->syntax__0
                              '#f
                              '%#quote-syntax))
                           (cons _%$%g424158424425%_ '()))
                     '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                (declare (not safe))
                                (_%fold-assert-type420032%_
                                 __tmp430629
                                 _%val424036%_
                                 _%env424037%_))))
                           (_%__kont428073428074%_
                            (lambda (_%$%g424190424308%_
                                     _%$%g424191424309%_
                                     _%$%g424192424310%_)
                              (let ((__tmp430630
                                     (let ()
                                       (##fast-call
                                        gxc#apply-expression-subst__%
                                        '#f
                                        _%$%g424192424310%_
                                        _%$%g424190424308%_
                                        _%$%g424191424309%_))))
                                (declare (not safe))
                                (_%fold-assert-type420032%_
                                 __tmp430630
                                 _%val424036%_
                                 _%env424037%_))))
                           (_%__kont428075428076%_ (lambda () _%env424037%_)))
                       (let* ((_%__match428460428461%_
                               (lambda (_%$%e424193424236%_
                                        _%$%hd424194424239%_
                                        _%$%tl424195424241%_
                                        _%$%e424196424244%_
                                        _%$%hd424197424247%_
                                        _%$%tl424198424249%_
                                        _%$%e424199424252%_
                                        _%$%hd424200424255%_
                                        _%$%tl424201424257%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#lambda
                                        _%$%hd424200424255%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl424201424257%_))
                                         (let ((_%$%e424202424260%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl424201424257%_))))
                                           (let ((_%$%tl424204424265%_
                                                  (##cdr _%$%e424202424260%_))
                                                 (_%$%hd424203424263%_
                                                  (##car _%$%e424202424260%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd424203424263%_))
                                                 (let ((_%$%e424205424268%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd424203424263%_))))
                                                   (let ((_%$%tl424207424273%_
                                                          (##cdr _%$%e424205424268%_))
                                                         (_%$%hd424206424271%_
                                                          (##car _%$%e424205424268%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl424207424273%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl424204424265%_))
                                                             (let ((_%$%e424208424276%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl424204424265%_))))
                       (let ((_%$%tl424210424281%_ (##cdr _%$%e424208424276%_))
                             (_%$%hd424209424279%_
                              (##car _%$%e424208424276%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl424210424281%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl424198424249%_))
                                 (let ((_%$%e424211424284%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl424198424249%_))))
                                   (let ((_%$%tl424213424289%_
                                          (##cdr _%$%e424211424284%_))
                                         (_%$%hd424212424287%_
                                          (##car _%$%e424211424284%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%hd424212424287%_))
                                         (let ((_%$%e424214424292%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%hd424212424287%_))))
                                           (let ((_%$%tl424216424297%_
                                                  (##cdr _%$%e424214424292%_))
                                                 (_%$%hd424215424295%_
                                                  (##car _%$%e424214424292%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#identifier?
                                                    _%$%hd424215424295%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-eq?
                                                        '%#ref
                                                        _%$%hd424215424295%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%tl424216424297%_))
                                                         (let ((_%$%e424217424300%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%tl424216424297%_))))
                   (let ((_%$%tl424219424305%_ (##cdr _%$%e424217424300%_))
                         (_%$%hd424218424303%_ (##car _%$%e424217424300%_)))
                     (if (let ()
                           (##fast-call gx#stx-null? _%$%tl424219424305%_))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl424213424289%_))
                             (_%__kont428073428074%_
                              _%$%hd424218424303%_
                              _%$%hd424209424279%_
                              _%$%hd424206424271%_)
                             (_%__kont428075428076%_))
                         (_%__kont428075428076%_))))
                 (_%__kont428075428076%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont428075428076%_))
                                                 (_%__kont428075428076%_))))
                                         (_%__kont428075428076%_))))
                                 (_%__kont428075428076%_))
                             (_%__kont428075428076%_))))
                     (_%__kont428075428076%_))
                 (_%__kont428075428076%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont428075428076%_))))
                                         (_%__kont428075428076%_))
                                     (_%__kont428075428076%_))))
                              (_%__match428400428401%_
                               (lambda (_%$%e424160424344%_
                                        _%$%hd424161424347%_
                                        _%$%tl424162424349%_
                                        _%$%e424163424352%_
                                        _%$%hd424164424355%_
                                        _%$%tl424165424357%_
                                        _%$%e424166424360%_
                                        _%$%hd424167424363%_
                                        _%$%tl424168424365%_
                                        _%$%e424169424368%_
                                        _%$%hd424170424371%_
                                        _%$%tl424171424373%_
                                        _%$%e424172424376%_
                                        _%$%hd424173424379%_
                                        _%$%tl424174424381%_
                                        _%$%e424175424384%_
                                        _%$%hd424176424387%_
                                        _%$%tl424177424389%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#quote-syntax
                                        _%$%hd424176424387%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl424177424389%_))
                                         (let ((_%$%e424178424392%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl424177424389%_))))
                                           (let ((_%$%tl424180424397%_
                                                  (##cdr _%$%e424178424392%_))
                                                 (_%$%hd424179424395%_
                                                  (##car _%$%e424178424392%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl424180424397%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl424174424381%_))
                                                     (let ((_%$%e424181424400%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl424174424381%_))))
                                                       (let ((_%$%tl424183424405%_
                                                              (##cdr _%$%e424181424400%_))
                                                             (_%$%hd424182424403%_
                                                              (##car _%$%e424181424400%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%hd424182424403%_))
                                                             (let ((_%$%e424184424408%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%hd424182424403%_))))
                       (let ((_%$%tl424186424413%_ (##cdr _%$%e424184424408%_))
                             (_%$%hd424185424411%_
                              (##car _%$%e424184424408%_)))
                         (if (let ()
                               (##fast-call
                                gx#identifier?
                                _%$%hd424185424411%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-eq?
                                    '%#ref
                                    _%$%hd424185424411%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl424186424413%_))
                                     (let ((_%$%e424187424416%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl424186424413%_))))
                                       (let ((_%$%tl424189424421%_
                                              (##cdr _%$%e424187424416%_))
                                             (_%$%hd424188424419%_
                                              (##car _%$%e424187424416%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl424189424421%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl424183424405%_))
                                                 (_%__kont428071428072%_
                                                  _%$%hd424188424419%_
                                                  _%$%hd424179424395%_
                                                  _%$%hd424170424371%_)
                                                 (_%__kont428075428076%_))
                                             (_%__kont428075428076%_))))
                                     (_%__kont428075428076%_))
                                 (_%__kont428075428076%_))
                             (_%__kont428075428076%_))))
                     (_%__kont428075428076%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont428075428076%_))
                                                 (_%__kont428075428076%_))))
                                         (_%__kont428075428076%_))
                                     (_%__kont428075428076%_))))
                              (_%__match428316428317%_
                               (lambda (_%$%e424127424460%_
                                        _%$%hd424128424463%_
                                        _%$%tl424129424465%_
                                        _%$%e424130424468%_
                                        _%$%hd424131424471%_
                                        _%$%tl424132424473%_
                                        _%$%e424133424476%_
                                        _%$%hd424134424479%_
                                        _%$%tl424135424481%_
                                        _%$%e424136424484%_
                                        _%$%hd424137424487%_
                                        _%$%tl424138424489%_
                                        _%$%e424139424492%_
                                        _%$%hd424140424495%_
                                        _%$%tl424141424497%_
                                        _%$%e424142424500%_
                                        _%$%hd424143424503%_
                                        _%$%tl424144424505%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#ref
                                        _%$%hd424143424503%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl424144424505%_))
                                         (let ((_%$%e424145424508%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl424144424505%_))))
                                           (let ((_%$%tl424147424513%_
                                                  (##cdr _%$%e424145424508%_))
                                                 (_%$%hd424146424511%_
                                                  (##car _%$%e424145424508%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl424147424513%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl424141424497%_))
                                                     (let ((_%$%e424148424516%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl424141424497%_))))
                                                       (let ((_%$%tl424150424521%_
                                                              (##cdr _%$%e424148424516%_))
                                                             (_%$%hd424149424519%_
                                                              (##car _%$%e424148424516%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%hd424149424519%_))
                                                             (let ((_%$%e424151424524%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%hd424149424519%_))))
                       (let ((_%$%tl424153424529%_ (##cdr _%$%e424151424524%_))
                             (_%$%hd424152424527%_
                              (##car _%$%e424151424524%_)))
                         (if (let ()
                               (##fast-call
                                gx#identifier?
                                _%$%hd424152424527%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-eq?
                                    '%#quote-syntax
                                    _%$%hd424152424527%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl424153424529%_))
                                     (let ((_%$%e424154424532%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl424153424529%_))))
                                       (let ((_%$%tl424156424537%_
                                              (##cdr _%$%e424154424532%_))
                                             (_%$%hd424155424535%_
                                              (##car _%$%e424154424532%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl424156424537%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl424150424521%_))
                                                 (_%__kont428069428070%_
                                                  _%$%hd424155424535%_
                                                  _%$%hd424146424511%_
                                                  _%$%hd424137424487%_)
                                                 (_%__kont428075428076%_))
                                             (_%__kont428075428076%_))))
                                     (_%__kont428075428076%_))
                                 (_%__kont428075428076%_))
                             (_%__kont428075428076%_))))
                     (_%__kont428075428076%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont428075428076%_))
                                                 (_%__kont428075428076%_))))
                                         (_%__kont428075428076%_))
                                     (_%__match428400428401%_
                                      _%$%e424127424460%_
                                      _%$%hd424128424463%_
                                      _%$%tl424129424465%_
                                      _%$%e424130424468%_
                                      _%$%hd424131424471%_
                                      _%$%tl424132424473%_
                                      _%$%e424133424476%_
                                      _%$%hd424134424479%_
                                      _%$%tl424135424481%_
                                      _%$%e424136424484%_
                                      _%$%hd424137424487%_
                                      _%$%tl424138424489%_
                                      _%$%e424139424492%_
                                      _%$%hd424140424495%_
                                      _%$%tl424141424497%_
                                      _%$%e424142424500%_
                                      _%$%hd424143424503%_
                                      _%$%tl424144424505%_))))
                              (_%__match428242428243%_
                               (lambda (_%$%e424100424586%_
                                        _%$%hd424101424589%_
                                        _%$%tl424102424591%_
                                        _%$%e424103424594%_
                                        _%$%hd424104424597%_
                                        _%$%tl424105424599%_
                                        _%$%e424106424602%_
                                        _%$%hd424107424605%_
                                        _%$%tl424108424607%_
                                        _%$%e424109424610%_
                                        _%$%hd424110424613%_
                                        _%$%tl424111424615%_
                                        _%$%e424112424618%_
                                        _%$%hd424113424621%_
                                        _%$%tl424114424623%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%hd424113424621%_))
                                     (let ((_%$%e424115424626%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%hd424113424621%_))))
                                       (let ((_%$%tl424117424631%_
                                              (##cdr _%$%e424115424626%_))
                                             (_%$%hd424116424629%_
                                              (##car _%$%e424115424626%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#identifier?
                                                _%$%hd424116424629%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-eq?
                                                    '%#quote
                                                    _%$%hd424116424629%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl424117424631%_))
                                                     (let ((_%$%e424118424634%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl424117424631%_))))
                                                       (let ((_%$%tl424120424639%_
                                                              (##cdr _%$%e424118424634%_))
                                                             (_%$%hd424119424637%_
                                                              (##car _%$%e424118424634%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl424120424639%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl424114424623%_))
                         (let ((_%$%e424121424642%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl424114424623%_))))
                           (let ((_%$%tl424123424647%_
                                  (##cdr _%$%e424121424642%_))
                                 (_%$%hd424122424645%_
                                  (##car _%$%e424121424642%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl424123424647%_))
                                 (_%__kont428067428068%_
                                  _%$%hd424122424645%_
                                  _%$%hd424119424637%_
                                  _%$%hd424110424613%_)
                                 (_%__kont428075428076%_))))
                         (_%__kont428075428076%_))
                     (_%__kont428075428076%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont428075428076%_))
                                                 (_%__match428316428317%_
                                                  _%$%e424100424586%_
                                                  _%$%hd424101424589%_
                                                  _%$%tl424102424591%_
                                                  _%$%e424103424594%_
                                                  _%$%hd424104424597%_
                                                  _%$%tl424105424599%_
                                                  _%$%e424106424602%_
                                                  _%$%hd424107424605%_
                                                  _%$%tl424108424607%_
                                                  _%$%e424109424610%_
                                                  _%$%hd424110424613%_
                                                  _%$%tl424111424615%_
                                                  _%$%e424112424618%_
                                                  _%$%hd424113424621%_
                                                  _%$%tl424114424623%_
                                                  _%$%e424115424626%_
                                                  _%$%hd424116424629%_
                                                  _%$%tl424117424631%_))
                                             (_%__kont428075428076%_))))
                                     (_%__kont428075428076%_))))
                              (_%__match428176428177%_
                               (lambda (_%$%e424073424682%_
                                        _%$%hd424074424685%_
                                        _%$%tl424075424687%_
                                        _%$%e424076424690%_
                                        _%$%hd424077424693%_
                                        _%$%tl424078424695%_
                                        _%$%e424079424698%_
                                        _%$%hd424080424701%_
                                        _%$%tl424081424703%_
                                        _%$%e424082424706%_
                                        _%$%hd424083424709%_
                                        _%$%tl424084424711%_
                                        _%$%e424085424714%_
                                        _%$%hd424086424717%_
                                        _%$%tl424087424719%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl424087424719%_))
                                     (let ((_%$%e424088424722%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl424087424719%_))))
                                       (let ((_%$%tl424090424727%_
                                              (##cdr _%$%e424088424722%_))
                                             (_%$%hd424089424725%_
                                              (##car _%$%e424088424722%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd424089424725%_))
                                             (let ((_%$%e424091424730%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd424089424725%_))))
                                               (let ((_%$%tl424093424735%_
                                                      (##cdr _%$%e424091424730%_))
                                                     (_%$%hd424092424733%_
                                                      (##car _%$%e424091424730%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#identifier?
                                                        _%$%hd424092424733%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-eq?
                                                            '%#quote
                                                            _%$%hd424092424733%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl424093424735%_))
                                                             (let ((_%$%e424094424738%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl424093424735%_))))
                       (let ((_%$%tl424096424743%_ (##cdr _%$%e424094424738%_))
                             (_%$%hd424095424741%_
                              (##car _%$%e424094424738%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl424096424743%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl424090424727%_))
                                 (_%__kont428065428066%_
                                  _%$%hd424095424741%_
                                  _%$%hd424086424717%_
                                  _%$%hd424083424709%_)
                                 (_%__match428242428243%_
                                  _%$%e424073424682%_
                                  _%$%hd424074424685%_
                                  _%$%tl424075424687%_
                                  _%$%e424076424690%_
                                  _%$%hd424077424693%_
                                  _%$%tl424078424695%_
                                  _%$%e424079424698%_
                                  _%$%hd424080424701%_
                                  _%$%tl424081424703%_
                                  _%$%e424082424706%_
                                  _%$%hd424083424709%_
                                  _%$%tl424084424711%_
                                  _%$%e424085424714%_
                                  _%$%hd424086424717%_
                                  _%$%tl424087424719%_))
                             (_%__match428242428243%_
                              _%$%e424073424682%_
                              _%$%hd424074424685%_
                              _%$%tl424075424687%_
                              _%$%e424076424690%_
                              _%$%hd424077424693%_
                              _%$%tl424078424695%_
                              _%$%e424079424698%_
                              _%$%hd424080424701%_
                              _%$%tl424081424703%_
                              _%$%e424082424706%_
                              _%$%hd424083424709%_
                              _%$%tl424084424711%_
                              _%$%e424085424714%_
                              _%$%hd424086424717%_
                              _%$%tl424087424719%_))))
                     (_%__match428242428243%_
                      _%$%e424073424682%_
                      _%$%hd424074424685%_
                      _%$%tl424075424687%_
                      _%$%e424076424690%_
                      _%$%hd424077424693%_
                      _%$%tl424078424695%_
                      _%$%e424079424698%_
                      _%$%hd424080424701%_
                      _%$%tl424081424703%_
                      _%$%e424082424706%_
                      _%$%hd424083424709%_
                      _%$%tl424084424711%_
                      _%$%e424085424714%_
                      _%$%hd424086424717%_
                      _%$%tl424087424719%_))
                 (_%__match428242428243%_
                  _%$%e424073424682%_
                  _%$%hd424074424685%_
                  _%$%tl424075424687%_
                  _%$%e424076424690%_
                  _%$%hd424077424693%_
                  _%$%tl424078424695%_
                  _%$%e424079424698%_
                  _%$%hd424080424701%_
                  _%$%tl424081424703%_
                  _%$%e424082424706%_
                  _%$%hd424083424709%_
                  _%$%tl424084424711%_
                  _%$%e424085424714%_
                  _%$%hd424086424717%_
                  _%$%tl424087424719%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match428242428243%_
                                                      _%$%e424073424682%_
                                                      _%$%hd424074424685%_
                                                      _%$%tl424075424687%_
                                                      _%$%e424076424690%_
                                                      _%$%hd424077424693%_
                                                      _%$%tl424078424695%_
                                                      _%$%e424079424698%_
                                                      _%$%hd424080424701%_
                                                      _%$%tl424081424703%_
                                                      _%$%e424082424706%_
                                                      _%$%hd424083424709%_
                                                      _%$%tl424084424711%_
                                                      _%$%e424085424714%_
                                                      _%$%hd424086424717%_
                                                      _%$%tl424087424719%_))))
                                             (_%__match428242428243%_
                                              _%$%e424073424682%_
                                              _%$%hd424074424685%_
                                              _%$%tl424075424687%_
                                              _%$%e424076424690%_
                                              _%$%hd424077424693%_
                                              _%$%tl424078424695%_
                                              _%$%e424079424698%_
                                              _%$%hd424080424701%_
                                              _%$%tl424081424703%_
                                              _%$%e424082424706%_
                                              _%$%hd424083424709%_
                                              _%$%tl424084424711%_
                                              _%$%e424085424714%_
                                              _%$%hd424086424717%_
                                              _%$%tl424087424719%_))))
                                     (_%__match428242428243%_
                                      _%$%e424073424682%_
                                      _%$%hd424074424685%_
                                      _%$%tl424075424687%_
                                      _%$%e424076424690%_
                                      _%$%hd424077424693%_
                                      _%$%tl424078424695%_
                                      _%$%e424079424698%_
                                      _%$%hd424080424701%_
                                      _%$%tl424081424703%_
                                      _%$%e424082424706%_
                                      _%$%hd424083424709%_
                                      _%$%tl424084424711%_
                                      _%$%e424085424714%_
                                      _%$%hd424086424717%_
                                      _%$%tl424087424719%_)))))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair?
                                _%__stx428061428062%_))
                             (let ((_%$%e424049425001%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%__stx428061428062%_))))
                               (let ((_%$%tl424051425006%_
                                      (##cdr _%$%e424049425001%_))
                                     (_%$%hd424050425004%_
                                      (##car _%$%e424049425001%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd424050425004%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#call
                                            _%$%hd424050425004%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl424051425006%_))
                                             (let ((_%$%e424052425009%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl424051425006%_))))
                                               (let ((_%$%tl424054425014%_
                                                      (##cdr _%$%e424052425009%_))
                                                     (_%$%hd424053425012%_
                                                      (##car _%$%e424052425009%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%hd424053425012%_))
                                                     (let ((_%$%e424055425017%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%hd424053425012%_))))
                                                       (let ((_%$%tl424057425022%_
                                                              (##cdr _%$%e424055425017%_))
                                                             (_%$%hd424056425020%_
                                                              (##car _%$%e424055425017%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#identifier?
                                                                _%$%hd424056425020%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gx#stx-eq?
                            '%#ref
                            _%$%hd424056425020%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl424057425022%_))
                             (let ((_%$%e424058425025%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl424057425022%_))))
                               (let ((_%$%tl424060425030%_
                                      (##cdr _%$%e424058425025%_))
                                     (_%$%hd424059425028%_
                                      (##car _%$%e424058425025%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl424060425030%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl424054425014%_))
                                         (let ((_%$%e424061425033%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl424054425014%_))))
                                           (let ((_%$%tl424063425038%_
                                                  (##cdr _%$%e424061425033%_))
                                                 (_%$%hd424062425036%_
                                                  (##car _%$%e424061425033%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd424062425036%_))
                                                 (let ((_%$%e424064425041%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd424062425036%_))))
                                                   (let ((_%$%tl424066425046%_
                                                          (##cdr _%$%e424064425041%_))
                                                         (_%$%hd424065425044%_
                                                          (##car _%$%e424064425041%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#identifier?
                                                            _%$%hd424065425044%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-eq?
                                                                '%#ref
                                                                _%$%hd424065425044%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl424066425046%_))
                         (let ((_%$%e424067425049%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl424066425046%_))))
                           (let ((_%$%tl424069425054%_
                                  (##cdr _%$%e424067425049%_))
                                 (_%$%hd424068425052%_
                                  (##car _%$%e424067425049%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl424069425054%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl424063425038%_))
                                     (_%__kont428063428064%_
                                      _%$%hd424068425052%_
                                      _%$%hd424059425028%_)
                                     (_%__match428176428177%_
                                      _%$%e424049425001%_
                                      _%$%hd424050425004%_
                                      _%$%tl424051425006%_
                                      _%$%e424052425009%_
                                      _%$%hd424053425012%_
                                      _%$%tl424054425014%_
                                      _%$%e424055425017%_
                                      _%$%hd424056425020%_
                                      _%$%tl424057425022%_
                                      _%$%e424058425025%_
                                      _%$%hd424059425028%_
                                      _%$%tl424060425030%_
                                      _%$%e424061425033%_
                                      _%$%hd424062425036%_
                                      _%$%tl424063425038%_))
                                 (_%__match428176428177%_
                                  _%$%e424049425001%_
                                  _%$%hd424050425004%_
                                  _%$%tl424051425006%_
                                  _%$%e424052425009%_
                                  _%$%hd424053425012%_
                                  _%$%tl424054425014%_
                                  _%$%e424055425017%_
                                  _%$%hd424056425020%_
                                  _%$%tl424057425022%_
                                  _%$%e424058425025%_
                                  _%$%hd424059425028%_
                                  _%$%tl424060425030%_
                                  _%$%e424061425033%_
                                  _%$%hd424062425036%_
                                  _%$%tl424063425038%_))))
                         (_%__match428176428177%_
                          _%$%e424049425001%_
                          _%$%hd424050425004%_
                          _%$%tl424051425006%_
                          _%$%e424052425009%_
                          _%$%hd424053425012%_
                          _%$%tl424054425014%_
                          _%$%e424055425017%_
                          _%$%hd424056425020%_
                          _%$%tl424057425022%_
                          _%$%e424058425025%_
                          _%$%hd424059425028%_
                          _%$%tl424060425030%_
                          _%$%e424061425033%_
                          _%$%hd424062425036%_
                          _%$%tl424063425038%_))
                     (_%__match428176428177%_
                      _%$%e424049425001%_
                      _%$%hd424050425004%_
                      _%$%tl424051425006%_
                      _%$%e424052425009%_
                      _%$%hd424053425012%_
                      _%$%tl424054425014%_
                      _%$%e424055425017%_
                      _%$%hd424056425020%_
                      _%$%tl424057425022%_
                      _%$%e424058425025%_
                      _%$%hd424059425028%_
                      _%$%tl424060425030%_
                      _%$%e424061425033%_
                      _%$%hd424062425036%_
                      _%$%tl424063425038%_))
                 (_%__match428176428177%_
                  _%$%e424049425001%_
                  _%$%hd424050425004%_
                  _%$%tl424051425006%_
                  _%$%e424052425009%_
                  _%$%hd424053425012%_
                  _%$%tl424054425014%_
                  _%$%e424055425017%_
                  _%$%hd424056425020%_
                  _%$%tl424057425022%_
                  _%$%e424058425025%_
                  _%$%hd424059425028%_
                  _%$%tl424060425030%_
                  _%$%e424061425033%_
                  _%$%hd424062425036%_
                  _%$%tl424063425038%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__match428176428177%_
                                                  _%$%e424049425001%_
                                                  _%$%hd424050425004%_
                                                  _%$%tl424051425006%_
                                                  _%$%e424052425009%_
                                                  _%$%hd424053425012%_
                                                  _%$%tl424054425014%_
                                                  _%$%e424055425017%_
                                                  _%$%hd424056425020%_
                                                  _%$%tl424057425022%_
                                                  _%$%e424058425025%_
                                                  _%$%hd424059425028%_
                                                  _%$%tl424060425030%_
                                                  _%$%e424061425033%_
                                                  _%$%hd424062425036%_
                                                  _%$%tl424063425038%_))))
                                         (_%__kont428075428076%_))
                                     (_%__kont428075428076%_))))
                             (_%__kont428075428076%_))
                         (_%__match428460428461%_
                          _%$%e424049425001%_
                          _%$%hd424050425004%_
                          _%$%tl424051425006%_
                          _%$%e424052425009%_
                          _%$%hd424053425012%_
                          _%$%tl424054425014%_
                          _%$%e424055425017%_
                          _%$%hd424056425020%_
                          _%$%tl424057425022%_))
                     (_%__kont428075428076%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont428075428076%_))))
                                             (_%__kont428075428076%_))
                                         (_%__kont428075428076%_))
                                     (_%__kont428075428076%_))))
                             (_%__kont428075428076%_)))))))
                (_%countf-symbol420033%_
                 (lambda (_%id424027%_)
                   (let ((_%$e424029%_
                          (let ()
                            (##fast-call gxc#identifier-symbol _%id424027%_))))
                     (if (or (eq? '##vector-length _%$e424029%_)
                             (eq? 'vector-length _%$e424029%_))
                         'vector-length
                         (if (eq? 'values-count _%$e424029%_)
                             'values-count
                             '#f)))))
                (_%eqf-symbol420034%_
                 (lambda (_%sym424013%_)
                   (let ((_%$e424015%_ _%sym424013%_))
                     (if (or (eq? '##eq? _%$e424015%_) (eq? 'eq? _%$e424015%_))
                         'eq?
                         (if (or (eq? '##eqv? _%$e424015%_)
                                 (eq? 'eqv? _%$e424015%_))
                             'eqv?
                             (if (or (eq? '##equal? _%$e424015%_)
                                     (eq? 'equal? _%$e424015%_))
                                 'equal?
                                 (if (eq? 'gx#free-identifier=? _%$e424015%_)
                                     'free-identifier=?
                                     (if (eq? 'gx#stx-eq? _%$e424015%_)
                                         'stx-eq?
                                         '#f))))))))
                (_%eqf-symbol?420035%_
                 (lambda (_%sym423996%_)
                   (let ((_%$e423998%_ _%sym423996%_))
                     (if (or (eq? 'eq? _%$e423998%_)
                             (eq? 'eqv? _%$e423998%_)
                             (eq? 'equal? _%$e423998%_)
                             (eq? 'free-identifier=? _%$e423998%_)
                             (eq? 'stx-eq? _%$e423998%_))
                         '#t
                         '#f))))
                (_%do-assert!420036%_
                 (lambda (_%assert423987%_ _%type423988%_ _%K423989%_)
                   (let ((_%unwind-assert423991%_ _%env-assert420024%_)
                         (_%unwind-type423992%_ _%env-type420025%_))
                     (set! _%env-assert420024%_ _%assert423987%_)
                     (set! _%env-type420025%_ _%type423988%_)
                     (let ((_%val423994%_ (_%K423989%_)))
                       (set! _%env-assert420024%_ _%unwind-assert423991%_)
                       (set! _%env-type420025%_ _%unwind-type423992%_)
                       _%val423994%_))))
                (_%do-bind420037%_
                 (lambda (_%bind423984%_ _%K423985%_)
                   (if (pair? _%bind423984%_)
                       (let ((__tmp430631
                              (let ()
                                (declare (not safe))
                                (_%fold-bind-env420038%_
                                 _%bind423984%_
                                 _%env-bind420026%_))))
                         (declare (not safe))
                         (_%do-bind!420039%_ __tmp430631 _%K423985%_))
                       (_%K423985%_))))
                (_%fold-bind-env420038%_
                 (lambda (_%bind423914%_ _%env423915%_)
                   (let _%lp423917%_ ((_%rest423919%_ _%bind423914%_)
                                      (_%env423920%_ _%env423915%_))
                     (let* ((_%$%rest423921423929%_ _%rest423919%_)
                            (_%$%else423923423937%_ (lambda () _%env423920%_))
                            (_%$%K423925423972%_
                             (lambda (_%rest423940%_ _%bind423941%_)
                               (let* ((_%$%bind423942423949%_ _%bind423941%_)
                                      (_%$%E423944423952%_
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (error '"No clause matching"
                                                  _%$%bind423942423949%_
                                                  '([id . expr])))
                                         '#!void))
                                      (_%$%K423945423960%_
                                       (lambda (_%expr423955%_ _%id423956%_)
                                         (let* ((_%sexpr423958%_
                                                 (gxc#apply-generate-runtime-repr
                                                  _%expr423955%_))
                                                (__tmp430632
                                                 (cons (cons _%sexpr423958%_
                                                             _%id423956%_)
                                                       _%env423920%_)))
                                           (declare (not safe))
                                           (_%lp423917%_
                                            _%rest423940%_
                                            __tmp430632)))))
                                 (if (pair? _%$%bind423942423949%_)
                                     (let ((_%$%hd423946423963%_
                                            (##car _%$%bind423942423949%_))
                                           (_%$%tl423947423965%_
                                            (##cdr _%$%bind423942423949%_)))
                                       (let* ((_%id423968%_
                                               _%$%hd423946423963%_)
                                              (_%expr423970%_
                                               _%$%tl423947423965%_))
                                         (declare (not safe))
                                         (_%$%K423945423960%_
                                          _%expr423970%_
                                          _%id423968%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E423944423952%_)))))))
                       (if (pair? _%$%rest423921423929%_)
                           (let ((_%$%hd423926423975%_
                                  (##car _%$%rest423921423929%_))
                                 (_%$%tl423927423977%_
                                  (##cdr _%$%rest423921423929%_)))
                             (let* ((_%bind423980%_ _%$%hd423926423975%_)
                                    (_%rest423982%_ _%$%tl423927423977%_))
                               (declare (not safe))
                               (_%$%K423925423972%_
                                _%rest423982%_
                                _%bind423980%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%else423923423937%_)))))))
                (_%do-bind!420039%_
                 (lambda (_%env423907%_ _%K423908%_)
                   (let ((_%unwind423910%_ _%env-bind420026%_))
                     (set! _%env-bind420026%_ _%env423907%_)
                     (let ((_%val423912%_ (_%K423908%_)))
                       (set! _%env-bind420026%_ _%unwind423910%_)
                       _%val423912%_))))
                (_%do-splice!420040%_
                 (lambda (_%K423901%_)
                   (let ((_%unwind423903%_ _%prefix-only?420027%_))
                     (set! _%prefix-only?420027%_ '#t)
                     (let ((_%val423905%_ (_%K423901%_)))
                       (set! _%prefix-only?420027%_ _%unwind423903%_)
                       _%val423905%_))))
                (_%optimize-e420041%_
                 (lambda (_%expr423111%_)
                   (let* ((_%__stx428513428514%_ _%expr423111%_)
                          (_%$%g423118423291%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx428513428514%_)))))
                     (let ((_%__kont428515428516%_
                            (lambda (_%$%g423120423873%_
                                     _%$%g423121423874%_
                                     _%$%g423122423875%_)
                              (let ((_%$e423892%_
                                     (let ()
                                       (declare (not safe))
                                       (_%assert-e420044%_
                                        _%$%g423122423875%_))))
                                (if (eq? '#t _%$e423892%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%optimize-e420041%_
                                       _%$%g423121423874%_))
                                    (if (eq? '#f _%$e423892%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%optimize-e420041%_
                                           _%$%g423120423873%_))
                                        (let ((_%K423895%_
                                               (let ()
                                                 (declare (not safe))
                                                 (_%optimize-t__0__427460427461%_
                                                  _%$%g423121423874%_
                                                  _%$%g423122423875%_)))
                                              (_%E423896%_
                                               (let ()
                                                 (declare (not safe))
                                                 (_%optimize-f__427462427463%_
                                                  _%$%g423120423873%_
                                                  _%$%g423122423875%_))))
                                          (if (equal? (gxc#apply-generate-runtime-repr
                                                       _%K423895%_)
                                                      (gxc#apply-generate-runtime-repr
                                                       _%E423896%_))
                                              _%K423895%_
                                              (cons '%#if
                                                    (cons _%$%g423122423875%_
                                                          (cons _%K423895%_
                                                                (cons _%E423896%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '())))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                           (_%__kont428517428518%_
                            (lambda (_%$%g423135423802%_ _%$%g423136423803%_)
                              (let ((_%$e423823%_
                                     (let ()
                                       (declare (not safe))
                                       (_%lookup-block420049%_
                                        _%$%g423136423803%_))))
                                (if _%$e423823%_
                                    (let ((_%block423826%_ _%$e423823%_))
                                      (if (let ()
                                            (declare (not safe))
                                            (_%nonlinear-block?420051%_
                                             _%block423826%_))
                                          _%expr423111%_
                                          (let ((__tmp430633
                                                 (let ((__tmp430634
                                                        (let ((__tmp430635
                                                               (lambda (_%$%g423827423830%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%$%g423828423832%_)
                         (cons _%$%g423827423830%_ _%$%g423828423832%_))))
                  (##fast-call foldr__0 __tmp430635 '() _%$%g423135423802%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%inline-block420050%_
                                                    _%block423826%_
                                                    __tmp430634))))
                                            (declare (not safe))
                                            (_%optimize-e420041%_
                                             __tmp430633))))
                                    _%expr423111%_))))
                           (_%__kont428521428522%_
                            (lambda (_%$%g423164423694%_
                                     _%$%g423165423695%_
                                     _%$%g423166423696%_)
                              (let ((_%body423715%_
                                     (let ()
                                       (declare (not safe))
                                       (_%optimize-e420041%_
                                        _%$%g423164423694%_))))
                                (cons '%#let-values
                                      (cons (begin
                                              (let ()
                                                (declare (not safe))
                                                (gx#syntax-check-splice-targets
                                                 _%$%g423165423695%_
                                                 _%$%g423166423696%_))
                                              (let ((__tmp430636
                                                     (lambda (_%$%g423716423720%_
                                                              _%$%g423717423722%_
                                                              _%$%g423718423724%_)
                                                       (cons (cons (cons _%$%g423717423722%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '())
                           (cons (cons (let ()
                                         (##fast-call
                                          gx#datum->syntax__0
                                          '#f
                                          '%#ref))
                                       (cons _%$%g423716423720%_ '()))
                                 '()))
                     _%$%g423718423724%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (##fast-call
                                                 foldr__1
                                                 __tmp430636
                                                 '()
                                                 _%$%g423165423695%_
                                                 _%$%g423166423696%_)))
                                            (cons _%body423715%_ '()))))))
                           (_%__kont428525428526%_
                            (lambda (_%$%g423202423566%_
                                     _%$%g423203423567%_
                                     _%$%g423204423568%_)
                              (let ((__tmp430637
                                     (map cons
                                          (let ((__tmp430638
                                                 (lambda (_%$%g423586423589%_
                                                          _%$%g423587423591%_)
                                                   (cons _%$%g423586423589%_
                                                         _%$%g423587423591%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp430638
                                             '()
                                             _%$%g423204423568%_))
                                          (let ((__tmp430639
                                                 (lambda (_%$%g423593423596%_
                                                          _%$%g423594423598%_)
                                                   (cons _%$%g423593423596%_
                                                         _%$%g423594423598%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp430639
                                             '()
                                             _%$%g423203423567%_)))))
                                (declare (not safe))
                                (_%bind-e__0__427468427469%_
                                 __tmp430637
                                 _%$%g423202423566%_))))
                           (_%__kont428529428530%_
                            (lambda (_%$%g423234423427%_
                                     _%$%g423235423428%_
                                     _%$%g423236423429%_
                                     _%$%g423237423430%_
                                     _%$%g423238423431%_)
                              (let ((__tmp430640
                                     (lambda ()
                                       (let ((_%expr423473%_
                                              (let ()
                                                (declare (not safe))
                                                (_%optimize-e420041%_
                                                 _%$%g423236423429%_))))
                                         (cons '%#letrec-values
                                               (cons (cons (cons (cons _%$%g423238423431%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '())
                         (cons (cons '%#lambda
                                     (cons (let ((__tmp430641
                                                  (lambda (_%$%g423474423477%_
                                                           _%$%g423475423479%_)
                                                    (cons _%$%g423474423477%_
                                                          _%$%g423475423479%_))))
                                             (##fast-call
                                              foldr__0
                                              __tmp430641
                                              '()
                                              _%$%g423237423430%_))
                                           (cons _%expr423473%_ '())))
                               '()))
                   (let ((__tmp430642
                          (lambda (_%$%g423481423484%_ _%$%g423482423486%_)
                            (cons _%$%g423481423484%_ _%$%g423482423486%_))))
                     (##fast-call
                      foldr__0
                      __tmp430642
                      '()
                      _%$%g423235423428%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%$%g423234423427%_
                                                           '())))))))
                                (declare (not safe))
                                (_%do-splice!420040%_ __tmp430640))))
                           (_%__kont428535428536%_ (lambda () _%expr423111%_)))
                       (let* ((_%__match428722428723%_
                               (lambda (_%$%e423239423303%_
                                        _%$%hd423240423306%_
                                        _%$%tl423241423308%_
                                        _%$%e423242423311%_
                                        _%$%hd423243423314%_
                                        _%$%tl423244423316%_
                                        _%$%e423245423319%_
                                        _%$%hd423246423322%_
                                        _%$%tl423247423324%_
                                        _%$%e423248423327%_
                                        _%$%hd423249423330%_
                                        _%$%tl423250423332%_
                                        _%$%e423251423335%_
                                        _%$%hd423252423338%_
                                        _%$%tl423253423340%_
                                        _%$%e423254423343%_
                                        _%$%hd423255423346%_
                                        _%$%tl423256423348%_
                                        _%$%e423257423351%_
                                        _%$%hd423258423354%_
                                        _%$%tl423259423356%_
                                        _%$%e423260423359%_
                                        _%$%hd423261423362%_
                                        _%$%tl423262423364%_
                                        _%__splice428531428532%_
                                        _%$%target423263423367%_
                                        _%$%tl423265423369%_)
                                 (letrec ((_%$%loop423266423372%_
                                           (lambda (_%$%hd423264423375%_
                                                    _%$%id423270423377%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd423264423375%_))
                                                 (let ((_%$%e423267423379%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd423264423375%_))))
                                                   (let ((_%$%lp-tl423269423384%_
                                                          (##cdr _%$%e423267423379%_))
                                                         (_%$%lp-hd423268423382%_
                                                          (##car _%$%e423267423379%_)))
                                                     (let ((__tmp430643
                                                            (cons _%$%lp-hd423268423382%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%id423270423377%_)))
               (declare (not safe))
               (_%$%loop423266423372%_ _%$%lp-tl423269423384%_ __tmp430643))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%id423271423387%_
                                                        (reverse _%$%id423270423377%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl423262423364%_))
                                                       (let ((_%$%e423272423389%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl423262423364%_))))
                 (let ((_%$%tl423274423394%_ (##cdr _%$%e423272423389%_))
                       (_%$%hd423273423392%_ (##car _%$%e423272423389%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl423274423394%_))
                       (if (let ()
                             (##fast-call gx#stx-null? _%$%tl423256423348%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair/null?
                                  _%$%tl423247423324%_))
                               (let ((_%__splice428533428534%_
                                      (let ()
                                        (##fast-call
                                         gx#syntax-split-splice->vector
                                         _%$%tl423247423324%_
                                         '0))))
                                 (let ((_%$%tl423277423399%_
                                        (##vector-ref
                                         _%__splice428533428534%_
                                         '1))
                                       (_%$%target423275423397%_
                                        (##vector-ref
                                         _%__splice428533428534%_
                                         '0)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-null?
                                          _%$%tl423277423399%_))
                                       (letrec ((_%$%loop423278423402%_
                                                 (lambda (_%$%hd423276423405%_
                                                          _%$%bind423282423407%_)
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%hd423276423405%_))
                                                       (let ((_%$%e423279423409%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%hd423276423405%_))))
                 (let ((_%$%lp-tl423281423414%_ (##cdr _%$%e423279423409%_))
                       (_%$%lp-hd423280423412%_ (##car _%$%e423279423409%_)))
                   (let ((__tmp430644
                          (cons _%$%lp-hd423280423412%_
                                _%$%bind423282423407%_)))
                     (declare (not safe))
                     (_%$%loop423278423402%_
                      _%$%lp-tl423281423414%_
                      __tmp430644))))
               (let ((_%$%bind423283423417%_ (reverse _%$%bind423282423407%_)))
                 (if (let () (##fast-call gx#stx-pair? _%$%tl423244423316%_))
                     (let ((_%$%e423284423419%_
                            (let ()
                              (##fast-call gx#stx-e _%$%tl423244423316%_))))
                       (let ((_%$%tl423286423424%_ (##cdr _%$%e423284423419%_))
                             (_%$%hd423285423422%_
                              (##car _%$%e423284423419%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl423286423424%_))
                             (_%__kont428529428530%_
                              _%$%hd423285423422%_
                              _%$%bind423283423417%_
                              _%$%hd423273423392%_
                              _%$%id423271423387%_
                              _%$%hd423252423338%_)
                             (_%__kont428535428536%_))))
                     (_%__kont428535428536%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (let ()
                                           (declare (not safe))
                                           (_%$%loop423278423402%_
                                            _%$%target423275423397%_
                                            '())))
                                       (_%__kont428535428536%_))))
                               (_%__kont428535428536%_))
                           (_%__kont428535428536%_))
                       (_%__kont428535428536%_))))
               (_%__kont428535428536%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop423266423372%_
                                      _%$%target423263423367%_
                                      '())))))
                              (_%__match428664428665%_
                               (lambda (_%$%e423239423303%_
                                        _%$%hd423240423306%_
                                        _%$%tl423241423308%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#letrec-values
                                        _%$%hd423240423306%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl423241423308%_))
                                         (let ((_%$%e423242423311%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl423241423308%_))))
                                           (let ((_%$%tl423244423316%_
                                                  (##cdr _%$%e423242423311%_))
                                                 (_%$%hd423243423314%_
                                                  (##car _%$%e423242423311%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd423243423314%_))
                                                 (let ((_%$%e423245423319%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd423243423314%_))))
                                                   (let ((_%$%tl423247423324%_
                                                          (##cdr _%$%e423245423319%_))
                                                         (_%$%hd423246423322%_
                                                          (##car _%$%e423245423319%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd423246423322%_))
                                                         (let ((_%$%e423248423327%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd423246423322%_))))
                   (let ((_%$%tl423250423332%_ (##cdr _%$%e423248423327%_))
                         (_%$%hd423249423330%_ (##car _%$%e423248423327%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%hd423249423330%_))
                         (let ((_%$%e423251423335%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%hd423249423330%_))))
                           (let ((_%$%tl423253423340%_
                                  (##cdr _%$%e423251423335%_))
                                 (_%$%hd423252423338%_
                                  (##car _%$%e423251423335%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl423253423340%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl423250423332%_))
                                     (let ((_%$%e423254423343%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl423250423332%_))))
                                       (let ((_%$%tl423256423348%_
                                              (##cdr _%$%e423254423343%_))
                                             (_%$%hd423255423346%_
                                              (##car _%$%e423254423343%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd423255423346%_))
                                             (let ((_%$%e423257423351%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd423255423346%_))))
                                               (let ((_%$%tl423259423356%_
                                                      (##cdr _%$%e423257423351%_))
                                                     (_%$%hd423258423354%_
                                                      (##car _%$%e423257423351%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#identifier?
                                                        _%$%hd423258423354%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-eq?
                                                            '%#lambda
                                                            _%$%hd423258423354%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl423259423356%_))
                                                             (let ((_%$%e423260423359%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl423259423356%_))))
                       (let ((_%$%tl423262423364%_ (##cdr _%$%e423260423359%_))
                             (_%$%hd423261423362%_
                              (##car _%$%e423260423359%_)))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair/null?
                                _%$%hd423261423362%_))
                             (let ((_%__splice428531428532%_
                                    (let ()
                                      (##fast-call
                                       gx#syntax-split-splice->vector
                                       _%$%hd423261423362%_
                                       '0))))
                               (let ((_%$%tl423265423369%_
                                      (##vector-ref
                                       _%__splice428531428532%_
                                       '1))
                                     (_%$%target423263423367%_
                                      (##vector-ref
                                       _%__splice428531428532%_
                                       '0)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl423265423369%_))
                                     (_%__match428722428723%_
                                      _%$%e423239423303%_
                                      _%$%hd423240423306%_
                                      _%$%tl423241423308%_
                                      _%$%e423242423311%_
                                      _%$%hd423243423314%_
                                      _%$%tl423244423316%_
                                      _%$%e423245423319%_
                                      _%$%hd423246423322%_
                                      _%$%tl423247423324%_
                                      _%$%e423248423327%_
                                      _%$%hd423249423330%_
                                      _%$%tl423250423332%_
                                      _%$%e423251423335%_
                                      _%$%hd423252423338%_
                                      _%$%tl423253423340%_
                                      _%$%e423254423343%_
                                      _%$%hd423255423346%_
                                      _%$%tl423256423348%_
                                      _%$%e423257423351%_
                                      _%$%hd423258423354%_
                                      _%$%tl423259423356%_
                                      _%$%e423260423359%_
                                      _%$%hd423261423362%_
                                      _%$%tl423262423364%_
                                      _%__splice428531428532%_
                                      _%$%target423263423367%_
                                      _%$%tl423265423369%_)
                                     (_%__kont428535428536%_))))
                             (_%__kont428535428536%_))))
                     (_%__kont428535428536%_))
                 (_%__kont428535428536%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont428535428536%_))))
                                             (_%__kont428535428536%_))))
                                     (_%__kont428535428536%_))
                                 (_%__kont428535428536%_))))
                         (_%__kont428535428536%_))))
                 (_%__kont428535428536%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont428535428536%_))))
                                         (_%__kont428535428536%_))
                                     (_%__kont428535428536%_))))
                              (_%__match428656428657%_
                               (lambda (_%$%e423205423494%_
                                        _%$%hd423206423497%_
                                        _%$%tl423207423499%_
                                        _%$%e423208423502%_
                                        _%$%hd423209423505%_
                                        _%$%tl423210423507%_
                                        _%__splice428527428528%_
                                        _%$%target423211423510%_
                                        _%$%tl423213423512%_)
                                 (letrec ((_%$%loop423214423515%_
                                           (lambda (_%$%hd423212423518%_
                                                    _%$%expr423218423520%_
                                                    _%$%id423219423521%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd423212423518%_))
                                                 (let ((_%$%e423215423523%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd423212423518%_))))
                                                   (let ((_%$%lp-tl423217423528%_
                                                          (##cdr _%$%e423215423523%_))
                                                         (_%$%lp-hd423216423526%_
                                                          (##car _%$%e423215423523%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%lp-hd423216423526%_))
                                                         (let ((_%$%e423222423531%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%lp-hd423216423526%_))))
                   (let ((_%$%tl423224423536%_ (##cdr _%$%e423222423531%_))
                         (_%$%hd423223423534%_ (##car _%$%e423222423531%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%hd423223423534%_))
                         (let ((_%$%e423225423539%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%hd423223423534%_))))
                           (let ((_%$%tl423227423544%_
                                  (##cdr _%$%e423225423539%_))
                                 (_%$%hd423226423542%_
                                  (##car _%$%e423225423539%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl423227423544%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl423224423536%_))
                                     (let ((_%$%e423228423547%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl423224423536%_))))
                                       (let ((_%$%tl423230423552%_
                                              (##cdr _%$%e423228423547%_))
                                             (_%$%hd423229423550%_
                                              (##car _%$%e423228423547%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl423230423552%_))
                                             (let ((__tmp430646
                                                    (cons _%$%hd423229423550%_
                                                          _%$%expr423218423520%_))
                                                   (__tmp430645
                                                    (cons _%$%hd423226423542%_
                                                          _%$%id423219423521%_)))
                                               (declare (not safe))
                                               (_%$%loop423214423515%_
                                                _%$%lp-tl423217423528%_
                                                __tmp430646
                                                __tmp430645))
                                             (_%__kont428535428536%_))))
                                     (_%__kont428535428536%_))
                                 (_%__kont428535428536%_))))
                         (_%__kont428535428536%_))))
                 (_%__kont428535428536%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%id423221423556%_
                                                        (reverse _%$%id423219423521%_))
                                                       (_%$%expr423220423555%_
                                                        (reverse _%$%expr423218423520%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl423210423507%_))
                                                       (let ((_%$%e423231423558%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl423210423507%_))))
                 (let ((_%$%tl423233423563%_ (##cdr _%$%e423231423558%_))
                       (_%$%hd423232423561%_ (##car _%$%e423231423558%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl423233423563%_))
                       (_%__kont428525428526%_
                        _%$%hd423232423561%_
                        _%$%expr423220423555%_
                        _%$%id423221423556%_)
                       (_%__kont428535428536%_))))
               (_%__kont428535428536%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop423214423515%_
                                      _%$%target423211423510%_
                                      '()
                                      '())))))
                              (_%__match428632428633%_
                               (lambda (_%$%e423167423606%_
                                        _%$%hd423168423609%_
                                        _%$%tl423169423611%_
                                        _%$%e423170423614%_
                                        _%$%hd423171423617%_
                                        _%$%tl423172423619%_
                                        _%__splice428523428524%_
                                        _%$%target423173423622%_
                                        _%$%tl423175423624%_)
                                 (letrec ((_%$%loop423176423627%_
                                           (lambda (_%$%hd423174423630%_
                                                    _%$%xid423180423632%_
                                                    _%$%id423181423633%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd423174423630%_))
                                                 (let ((_%$%e423177423635%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd423174423630%_))))
                                                   (let ((_%$%lp-tl423179423640%_
                                                          (##cdr _%$%e423177423635%_))
                                                         (_%$%lp-hd423178423638%_
                                                          (##car _%$%e423177423635%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%lp-hd423178423638%_))
                                                         (let ((_%$%e423184423643%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%lp-hd423178423638%_))))
                   (let ((_%$%tl423186423648%_ (##cdr _%$%e423184423643%_))
                         (_%$%hd423185423646%_ (##car _%$%e423184423643%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%hd423185423646%_))
                         (let ((_%$%e423187423651%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%hd423185423646%_))))
                           (let ((_%$%tl423189423656%_
                                  (##cdr _%$%e423187423651%_))
                                 (_%$%hd423188423654%_
                                  (##car _%$%e423187423651%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl423189423656%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl423186423648%_))
                                     (let ((_%$%e423190423659%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl423186423648%_))))
                                       (let ((_%$%tl423192423664%_
                                              (##cdr _%$%e423190423659%_))
                                             (_%$%hd423191423662%_
                                              (##car _%$%e423190423659%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd423191423662%_))
                                             (let ((_%$%e423193423667%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd423191423662%_))))
                                               (let ((_%$%tl423195423672%_
                                                      (##cdr _%$%e423193423667%_))
                                                     (_%$%hd423194423670%_
                                                      (##car _%$%e423193423667%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#identifier?
                                                        _%$%hd423194423670%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-eq?
                                                            '%#ref
                                                            _%$%hd423194423670%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl423195423672%_))
                                                             (let ((_%$%e423196423675%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl423195423672%_))))
                       (let ((_%$%tl423198423680%_ (##cdr _%$%e423196423675%_))
                             (_%$%hd423197423678%_
                              (##car _%$%e423196423675%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl423198423680%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl423192423664%_))
                                 (let ((__tmp430648
                                        (cons _%$%hd423197423678%_
                                              _%$%xid423180423632%_))
                                       (__tmp430647
                                        (cons _%$%hd423188423654%_
                                              _%$%id423181423633%_)))
                                   (declare (not safe))
                                   (_%$%loop423176423627%_
                                    _%$%lp-tl423179423640%_
                                    __tmp430648
                                    __tmp430647))
                                 (_%__match428656428657%_
                                  _%$%e423167423606%_
                                  _%$%hd423168423609%_
                                  _%$%tl423169423611%_
                                  _%$%e423170423614%_
                                  _%$%hd423171423617%_
                                  _%$%tl423172423619%_
                                  _%__splice428523428524%_
                                  _%$%target423173423622%_
                                  _%$%tl423175423624%_))
                             (_%__match428656428657%_
                              _%$%e423167423606%_
                              _%$%hd423168423609%_
                              _%$%tl423169423611%_
                              _%$%e423170423614%_
                              _%$%hd423171423617%_
                              _%$%tl423172423619%_
                              _%__splice428523428524%_
                              _%$%target423173423622%_
                              _%$%tl423175423624%_))))
                     (_%__match428656428657%_
                      _%$%e423167423606%_
                      _%$%hd423168423609%_
                      _%$%tl423169423611%_
                      _%$%e423170423614%_
                      _%$%hd423171423617%_
                      _%$%tl423172423619%_
                      _%__splice428523428524%_
                      _%$%target423173423622%_
                      _%$%tl423175423624%_))
                 (_%__match428656428657%_
                  _%$%e423167423606%_
                  _%$%hd423168423609%_
                  _%$%tl423169423611%_
                  _%$%e423170423614%_
                  _%$%hd423171423617%_
                  _%$%tl423172423619%_
                  _%__splice428523428524%_
                  _%$%target423173423622%_
                  _%$%tl423175423624%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match428656428657%_
                                                      _%$%e423167423606%_
                                                      _%$%hd423168423609%_
                                                      _%$%tl423169423611%_
                                                      _%$%e423170423614%_
                                                      _%$%hd423171423617%_
                                                      _%$%tl423172423619%_
                                                      _%__splice428523428524%_
                                                      _%$%target423173423622%_
                                                      _%$%tl423175423624%_))))
                                             (_%__match428656428657%_
                                              _%$%e423167423606%_
                                              _%$%hd423168423609%_
                                              _%$%tl423169423611%_
                                              _%$%e423170423614%_
                                              _%$%hd423171423617%_
                                              _%$%tl423172423619%_
                                              _%__splice428523428524%_
                                              _%$%target423173423622%_
                                              _%$%tl423175423624%_))))
                                     (_%__match428656428657%_
                                      _%$%e423167423606%_
                                      _%$%hd423168423609%_
                                      _%$%tl423169423611%_
                                      _%$%e423170423614%_
                                      _%$%hd423171423617%_
                                      _%$%tl423172423619%_
                                      _%__splice428523428524%_
                                      _%$%target423173423622%_
                                      _%$%tl423175423624%_))
                                 (_%__match428656428657%_
                                  _%$%e423167423606%_
                                  _%$%hd423168423609%_
                                  _%$%tl423169423611%_
                                  _%$%e423170423614%_
                                  _%$%hd423171423617%_
                                  _%$%tl423172423619%_
                                  _%__splice428523428524%_
                                  _%$%target423173423622%_
                                  _%$%tl423175423624%_))))
                         (_%__match428656428657%_
                          _%$%e423167423606%_
                          _%$%hd423168423609%_
                          _%$%tl423169423611%_
                          _%$%e423170423614%_
                          _%$%hd423171423617%_
                          _%$%tl423172423619%_
                          _%__splice428523428524%_
                          _%$%target423173423622%_
                          _%$%tl423175423624%_))))
                 (_%__match428656428657%_
                  _%$%e423167423606%_
                  _%$%hd423168423609%_
                  _%$%tl423169423611%_
                  _%$%e423170423614%_
                  _%$%hd423171423617%_
                  _%$%tl423172423619%_
                  _%__splice428523428524%_
                  _%$%target423173423622%_
                  _%$%tl423175423624%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%id423183423684%_
                                                        (reverse _%$%id423181423633%_))
                                                       (_%$%xid423182423683%_
                                                        (reverse _%$%xid423180423632%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl423172423619%_))
                                                       (let ((_%$%e423199423686%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl423172423619%_))))
                 (let ((_%$%tl423201423691%_ (##cdr _%$%e423199423686%_))
                       (_%$%hd423200423689%_ (##car _%$%e423199423686%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl423201423691%_))
                       (_%__kont428521428522%_
                        _%$%hd423200423689%_
                        _%$%xid423182423683%_
                        _%$%id423183423684%_)
                       (_%__match428656428657%_
                        _%$%e423167423606%_
                        _%$%hd423168423609%_
                        _%$%tl423169423611%_
                        _%$%e423170423614%_
                        _%$%hd423171423617%_
                        _%$%tl423172423619%_
                        _%__splice428523428524%_
                        _%$%target423173423622%_
                        _%$%tl423175423624%_))))
               (_%__match428656428657%_
                _%$%e423167423606%_
                _%$%hd423168423609%_
                _%$%tl423169423611%_
                _%$%e423170423614%_
                _%$%hd423171423617%_
                _%$%tl423172423619%_
                _%__splice428523428524%_
                _%$%target423173423622%_
                _%$%tl423175423624%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop423176423627%_
                                      _%$%target423173423622%_
                                      '()
                                      '())))))
                              (_%__match428616428617%_
                               (lambda (_%$%e423167423606%_
                                        _%$%hd423168423609%_
                                        _%$%tl423169423611%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#let-values
                                        _%$%hd423168423609%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl423169423611%_))
                                         (let ((_%$%e423170423614%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl423169423611%_))))
                                           (let ((_%$%tl423172423619%_
                                                  (##cdr _%$%e423170423614%_))
                                                 (_%$%hd423171423617%_
                                                  (##car _%$%e423170423614%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair/null?
                                                    _%$%hd423171423617%_))
                                                 (let ((_%__splice428523428524%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#syntax-split-splice->vector
                                                           _%$%hd423171423617%_
                                                           '0))))
                                                   (let ((_%$%tl423175423624%_
                                                          (##vector-ref
                                                           _%__splice428523428524%_
                                                           '1))
                                                         (_%$%target423173423622%_
                                                          (##vector-ref
                                                           _%__splice428523428524%_
                                                           '0)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl423175423624%_))
                                                         (_%__match428632428633%_
                                                          _%$%e423167423606%_
                                                          _%$%hd423168423609%_
                                                          _%$%tl423169423611%_
                                                          _%$%e423170423614%_
                                                          _%$%hd423171423617%_
                                                          _%$%tl423172423619%_
                                                          _%__splice428523428524%_
                                                          _%$%target423173423622%_
                                                          _%$%tl423175423624%_)
                                                         (_%__kont428535428536%_))))
                                                 (_%__kont428535428536%_))))
                                         (_%__kont428535428536%_))
                                     (_%__match428664428665%_
                                      _%$%e423167423606%_
                                      _%$%hd423168423609%_
                                      _%$%tl423169423611%_))))
                              (_%__match428608428609%_
                               (lambda (_%$%e423137423732%_
                                        _%$%hd423138423735%_
                                        _%$%tl423139423737%_
                                        _%$%e423140423740%_
                                        _%$%hd423141423743%_
                                        _%$%tl423142423745%_
                                        _%$%e423143423748%_
                                        _%$%hd423144423751%_
                                        _%$%tl423145423753%_
                                        _%$%e423146423756%_
                                        _%$%hd423147423759%_
                                        _%$%tl423148423761%_
                                        _%__splice428519428520%_
                                        _%$%target423149423764%_
                                        _%$%tl423151423766%_)
                                 (letrec ((_%$%loop423152423769%_
                                           (lambda (_%$%hd423150423772%_
                                                    _%$%id423156423774%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd423150423772%_))
                                                 (let ((_%$%e423153423776%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd423150423772%_))))
                                                   (let ((_%$%lp-tl423155423781%_
                                                          (##cdr _%$%e423153423776%_))
                                                         (_%$%lp-hd423154423779%_
                                                          (##car _%$%e423153423776%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%lp-hd423154423779%_))
                                                         (let ((_%$%e423158423784%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%lp-hd423154423779%_))))
                   (let ((_%$%tl423160423789%_ (##cdr _%$%e423158423784%_))
                         (_%$%hd423159423787%_ (##car _%$%e423158423784%_)))
                     (if (let ()
                           (##fast-call gx#identifier? _%$%hd423159423787%_))
                         (if (let ()
                               (##fast-call
                                gx#stx-eq?
                                '%#ref
                                _%$%hd423159423787%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl423160423789%_))
                                 (let ((_%$%e423161423792%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl423160423789%_))))
                                   (let ((_%$%tl423163423797%_
                                          (##cdr _%$%e423161423792%_))
                                         (_%$%hd423162423795%_
                                          (##car _%$%e423161423792%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl423163423797%_))
                                         (let ((__tmp430649
                                                (cons _%$%hd423162423795%_
                                                      _%$%id423156423774%_)))
                                           (declare (not safe))
                                           (_%$%loop423152423769%_
                                            _%$%lp-tl423155423781%_
                                            __tmp430649))
                                         (_%__kont428535428536%_))))
                                 (_%__kont428535428536%_))
                             (_%__kont428535428536%_))
                         (_%__kont428535428536%_))))
                 (_%__kont428535428536%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%id423157423800%_
                                                        (reverse _%$%id423156423774%_)))
                                                   (_%__kont428517428518%_
                                                    _%$%id423157423800%_
                                                    _%$%hd423147423759%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop423152423769%_
                                      _%$%target423149423764%_
                                      '())))))
                              (_%__match428574428575%_
                               (lambda (_%$%e423137423732%_
                                        _%$%hd423138423735%_
                                        _%$%tl423139423737%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#call
                                        _%$%hd423138423735%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl423139423737%_))
                                         (let ((_%$%e423140423740%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl423139423737%_))))
                                           (let ((_%$%tl423142423745%_
                                                  (##cdr _%$%e423140423740%_))
                                                 (_%$%hd423141423743%_
                                                  (##car _%$%e423140423740%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd423141423743%_))
                                                 (let ((_%$%e423143423748%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd423141423743%_))))
                                                   (let ((_%$%tl423145423753%_
                                                          (##cdr _%$%e423143423748%_))
                                                         (_%$%hd423144423751%_
                                                          (##car _%$%e423143423748%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#identifier?
                                                            _%$%hd423144423751%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-eq?
                                                                '%#ref
                                                                _%$%hd423144423751%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl423145423753%_))
                         (let ((_%$%e423146423756%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl423145423753%_))))
                           (let ((_%$%tl423148423761%_
                                  (##cdr _%$%e423146423756%_))
                                 (_%$%hd423147423759%_
                                  (##car _%$%e423146423756%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl423148423761%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair/null?
                                        _%$%tl423142423745%_))
                                     (let ((_%__splice428519428520%_
                                            (let ()
                                              (##fast-call
                                               gx#syntax-split-splice->vector
                                               _%$%tl423142423745%_
                                               '0))))
                                       (let ((_%$%tl423151423766%_
                                              (##vector-ref
                                               _%__splice428519428520%_
                                               '1))
                                             (_%$%target423149423764%_
                                              (##vector-ref
                                               _%__splice428519428520%_
                                               '0)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl423151423766%_))
                                             (_%__match428608428609%_
                                              _%$%e423137423732%_
                                              _%$%hd423138423735%_
                                              _%$%tl423139423737%_
                                              _%$%e423140423740%_
                                              _%$%hd423141423743%_
                                              _%$%tl423142423745%_
                                              _%$%e423143423748%_
                                              _%$%hd423144423751%_
                                              _%$%tl423145423753%_
                                              _%$%e423146423756%_
                                              _%$%hd423147423759%_
                                              _%$%tl423148423761%_
                                              _%__splice428519428520%_
                                              _%$%target423149423764%_
                                              _%$%tl423151423766%_)
                                             (_%__kont428535428536%_))))
                                     (_%__kont428535428536%_))
                                 (_%__kont428535428536%_))))
                         (_%__kont428535428536%_))
                     (_%__kont428535428536%_))
                 (_%__kont428535428536%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont428535428536%_))))
                                         (_%__kont428535428536%_))
                                     (_%__match428616428617%_
                                      _%$%e423137423732%_
                                      _%$%hd423138423735%_
                                      _%$%tl423139423737%_)))))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair?
                                _%__stx428513428514%_))
                             (let ((_%$%e423123423841%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%__stx428513428514%_))))
                               (let ((_%$%tl423125423846%_
                                      (##cdr _%$%e423123423841%_))
                                     (_%$%hd423124423844%_
                                      (##car _%$%e423123423841%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd423124423844%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#if
                                            _%$%hd423124423844%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl423125423846%_))
                                             (let ((_%$%e423126423849%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl423125423846%_))))
                                               (let ((_%$%tl423128423854%_
                                                      (##cdr _%$%e423126423849%_))
                                                     (_%$%hd423127423852%_
                                                      (##car _%$%e423126423849%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl423128423854%_))
                                                     (let ((_%$%e423129423857%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl423128423854%_))))
                                                       (let ((_%$%tl423131423862%_
                                                              (##cdr _%$%e423129423857%_))
                                                             (_%$%hd423130423860%_
                                                              (##car _%$%e423129423857%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl423131423862%_))
                                                             (let ((_%$%e423132423865%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl423131423862%_))))
                       (let ((_%$%tl423134423870%_ (##cdr _%$%e423132423865%_))
                             (_%$%hd423133423868%_
                              (##car _%$%e423132423865%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl423134423870%_))
                             (_%__kont428515428516%_
                              _%$%hd423133423868%_
                              _%$%hd423130423860%_
                              _%$%hd423127423852%_)
                             (_%__kont428535428536%_))))
                     (_%__kont428535428536%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont428535428536%_))))
                                             (_%__kont428535428536%_))
                                         (_%__match428574428575%_
                                          _%$%e423123423841%_
                                          _%$%hd423124423844%_
                                          _%$%tl423125423846%_))
                                     (_%__kont428535428536%_))))
                             (_%__kont428535428536%_)))))))
                (_%optimize-t__427458427459%_
                 (lambda (_%expr423094%_ _%test423095%_ _%continue423096%_)
                   (let ((__tmp430651 (cons (cons _%test423095%_ '#t) '()))
                         (__tmp430650
                          (lambda () (_%continue423096%_ _%expr423094%_))))
                     (declare (not safe))
                     (_%do-assert420030%_ __tmp430651 __tmp430650))))
                (_%optimize-t__0__427460427461%_
                 (lambda (_%expr423102%_ _%test423103%_)
                   (let ((_%continue423105%_ _%optimize-e420041%_))
                     (declare (not safe))
                     (_%optimize-t__427458427459%_
                      _%expr423102%_
                      _%test423103%_
                      _%continue423105%_))))
                (_%optimize-t420042%_
                 (lambda (_g430652_
                          _g430653_
                          #!optional
                          (_g430654_ '#!missing-argument))
                   (cond ((##eq? _g430654_ '#!missing-argument)
                          ((lambda (_%expr423102%_ _%test423103%_)
                             (let ()
                               (declare (not safe))
                               (_%optimize-t__0__427460427461%_
                                _%expr423102%_
                                _%test423103%_)))
                           _g430652_
                           _g430653_))
                         (else
                          ((lambda (_%expr423107%_
                                    _%test423108%_
                                    _%continue423109%_)
                             (let ()
                               (declare (not safe))
                               (_%optimize-t__427458427459%_
                                _%expr423107%_
                                _%test423108%_
                                _%continue423109%_)))
                           _g430652_
                           _g430653_
                           _g430654_)))))
                (_%optimize-f__427462427463%_
                 (lambda (_%expr422192%_ _%test422193%_)
                   (let ((__tmp430672
                          (if _%test422193%_
                              (cons (cons _%test422193%_ '#f) '())
                              '()))
                         (__tmp430655
                          (lambda ()
                            (let* ((_%__stx428763428764%_ _%expr422192%_)
                                   (_%$%g422201422374%_
                                    (lambda ()
                                      (let ()
                                        (declare (not safe))
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%__stx428763428764%_)))))
                              (let ((_%__kont428765428766%_
                                     (lambda (_%$%g422203422948%_
                                              _%$%g422204422949%_)
                                       (let ((_%$e422969%_
                                              (let ()
                                                (declare (not safe))
                                                (_%lookup-block420049%_
                                                 _%$%g422204422949%_))))
                                         (if _%$e422969%_
                                             (let ((_%block422972%_
                                                    _%$e422969%_))
                                               (if (let ()
                                                     (declare (not safe))
                                                     (_%nonlinear-block?420051%_
                                                      _%block422972%_))
                                                   _%expr422192%_
                                                   (let* ((_%inline422981%_
                                                           (let ((__tmp430656
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ((__tmp430657
                                 (lambda (_%$%g422973422976%_
                                          _%$%g422974422978%_)
                                   (cons _%$%g422973422976%_
                                         _%$%g422974422978%_))))
                            (##fast-call
                             foldr__0
                             __tmp430657
                             '()
                             _%$%g422203422948%_))))
                     (declare (not safe))
                     (_%inline-block420050%_ _%block422972%_ __tmp430656)))
                  (_%__stx428725428726%_ _%inline422981%_)
                  (_%$%g422984423005%_
                   (lambda ()
                     (let ()
                       (declare (not safe))
                       (gx#raise-syntax-error
                        '#f
                        '"Bad syntax; invalid match target"
                        _%__stx428725428726%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ((_%__kont428727428728%_
                                                            (lambda (_%$%g422986423049%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g422987423050%_
                             _%$%g422988423051%_)
                      (let ((_%$e423073%_
                             (let ()
                               (declare (not safe))
                               (_%assert-e420044%_ _%$%g422988423051%_))))
                        (if (eq? '#t _%$e423073%_)
                            (if _%prefix-only?420027%_
                                (let ()
                                  (declare (not safe))
                                  (_%optimize-f__0__427464427465%_
                                   _%$%g422987423050%_))
                                (let ()
                                  (declare (not safe))
                                  (_%optimize-e420041%_ _%$%g422987423050%_)))
                            (if (eq? '#f _%$e423073%_)
                                (let ()
                                  (declare (not safe))
                                  (_%optimize-f__0__427464427465%_
                                   _%$%g422986423049%_))
                                _%expr422192%_)))))
                   (_%__kont428729428730%_
                    (lambda ()
                      (let ()
                        (declare (not safe))
                        (_%optimize-f__0__427464427465%_ _%inline422981%_)))))
               (if (let () (##fast-call gx#stx-pair? _%__stx428725428726%_))
                   (let ((_%$%e422989423017%_
                          (let ()
                            (##fast-call gx#stx-e _%__stx428725428726%_))))
                     (let ((_%$%tl422991423022%_ (##cdr _%$%e422989423017%_))
                           (_%$%hd422990423020%_ (##car _%$%e422989423017%_)))
                       (if (let ()
                             (##fast-call gx#identifier? _%$%hd422990423020%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-eq?
                                  '%#if
                                  _%$%hd422990423020%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%tl422991423022%_))
                                   (let ((_%$%e422992423025%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%tl422991423022%_))))
                                     (let ((_%$%tl422994423030%_
                                            (##cdr _%$%e422992423025%_))
                                           (_%$%hd422993423028%_
                                            (##car _%$%e422992423025%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%tl422994423030%_))
                                           (let ((_%$%e422995423033%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%tl422994423030%_))))
                                             (let ((_%$%tl422997423038%_
                                                    (##cdr _%$%e422995423033%_))
                                                   (_%$%hd422996423036%_
                                                    (##car _%$%e422995423033%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl422997423038%_))
                                                   (let ((_%$%e422998423041%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl422997423038%_))))
                                                     (let ((_%$%tl423000423046%_
                                                            (##cdr _%$%e422998423041%_))
                                                           (_%$%hd422999423044%_
                                                            (##car _%$%e422998423041%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl423000423046%_))
                                                           (_%__kont428727428728%_
                                                            _%$%hd422999423044%_
                                                            _%$%hd422996423036%_
                                                            _%$%hd422993423028%_)
                                                           (_%__kont428729428730%_))))
                                                   (_%__kont428729428730%_))))
                                           (_%__kont428729428730%_))))
                                   (_%__kont428729428730%_))
                               (_%__kont428729428730%_))
                           (_%__kont428729428730%_))))
                   (_%__kont428729428730%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             _%expr422192%_))))
                                    (_%__kont428769428770%_
                                     (lambda (_%$%g422232422848%_
                                              _%$%g422233422849%_
                                              _%$%g422234422850%_)
                                       (let ((_%$e422867%_
                                              (let ()
                                                (declare (not safe))
                                                (_%assert-e420044%_
                                                 _%$%g422234422850%_))))
                                         (if (eq? '#t _%$e422867%_)
                                             (if _%prefix-only?420027%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%optimize-f__0__427464427465%_
                                                    _%$%g422233422849%_))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%optimize-e420041%_
                                                    _%$%g422233422849%_)))
                                             (if (eq? '#f _%$e422867%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%optimize-f__0__427464427465%_
                                                    _%$%g422232422848%_))
                                                 (let ((_%K422870%_
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%optimize-t__427458427459%_
                                                           _%$%g422233422849%_
                                                           _%$%g422234422850%_
                                                           _%optimize-f420043%_)))
                                                       (_%E422871%_
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%optimize-f__427462427463%_
                                                           _%$%g422232422848%_
                                                           _%$%g422234422850%_))))
                                                   (if (equal? (gxc#apply-generate-runtime-repr
                                                                _%K422870%_)
                                                               (gxc#apply-generate-runtime-repr
                                                                _%E422871%_))
                                                       _%K422870%_
                                                       (cons '%#if
                                                             (cons _%$%g422234422850%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%K422870%_ (cons _%E422871%_ '())))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (_%__kont428771428772%_
                                     (lambda (_%$%g422247422778%_
                                              _%$%g422248422779%_
                                              _%$%g422249422780%_)
                                       (let ((_%body422799%_
                                              (let ()
                                                (declare (not safe))
                                                (_%optimize-f__0__427464427465%_
                                                 _%$%g422247422778%_))))
                                         (cons '%#let-values
                                               (cons (begin
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#syntax-check-splice-targets
                                                          _%$%g422248422779%_
                                                          _%$%g422249422780%_))
                                                       (let ((__tmp430658
                                                              (lambda (_%$%g422800422804%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g422801422806%_
                               _%$%g422802422808%_)
                        (cons (cons (cons _%$%g422801422806%_ '())
                                    (cons (cons (let ()
                                                  (##fast-call
                                                   gx#datum->syntax__0
                                                   '#f
                                                   '%#ref))
                                                (cons _%$%g422800422804%_ '()))
                                          '()))
                              _%$%g422802422808%_))))
                 (##fast-call
                  foldr__1
                  __tmp430658
                  '()
                  _%$%g422248422779%_
                  _%$%g422249422780%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%body422799%_
                                                           '()))))))
                                    (_%__kont428775428776%_
                                     (lambda (_%$%g422285422650%_
                                              _%$%g422286422651%_
                                              _%$%g422287422652%_)
                                       (let ((__tmp430659
                                              (map cons
                                                   (let ((__tmp430660
                                                          (lambda (_%$%g422670422673%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g422671422675%_)
                    (cons _%$%g422670422673%_ _%$%g422671422675%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      foldr__0
                                                      __tmp430660
                                                      '()
                                                      _%$%g422287422652%_))
                                                   (let ((__tmp430661
                                                          (lambda (_%$%g422677422680%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g422678422682%_)
                    (cons _%$%g422677422680%_ _%$%g422678422682%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      foldr__0
                                                      __tmp430661
                                                      '()
                                                      _%$%g422286422651%_)))))
                                         (declare (not safe))
                                         (_%bind-e__427466427467%_
                                          __tmp430659
                                          _%$%g422285422650%_
                                          _%optimize-f420043%_))))
                                    (_%__kont428779428780%_
                                     (lambda (_%$%g422317422510%_
                                              _%$%g422318422511%_
                                              _%$%g422319422512%_
                                              _%$%g422320422513%_
                                              _%$%g422321422514%_)
                                       (let ((__tmp430662
                                              (lambda ()
                                                (let ((_%expr422557%_
                                                       (let ()
                                                         (declare (not safe))
                                                         (_%optimize-f__0__427464427465%_
                                                          _%$%g422319422512%_))))
                                                  (cons '%#letrec-values
                                                        (cons (cons (cons (cons _%$%g422321422514%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                        '())
                                  (cons (cons '%#lambda
                                              (cons (let ((__tmp430663
                                                           (lambda (_%$%g422558422561%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%g422559422563%_)
                     (cons _%$%g422558422561%_ _%$%g422559422563%_))))
              (##fast-call foldr__0 __tmp430663 '() _%$%g422320422513%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons _%expr422557%_ '())))
                                        '()))
                            (let ((__tmp430664
                                   (lambda (_%$%g422565422568%_
                                            _%$%g422566422570%_)
                                     (cons _%$%g422565422568%_
                                           _%$%g422566422570%_))))
                              (##fast-call
                               foldr__0
                               __tmp430664
                               '()
                               _%$%g422318422511%_)))
                      (cons _%$%g422317422510%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (declare (not safe))
                                         (_%do-splice!420040%_ __tmp430662))))
                                    (_%__kont428785428786%_
                                     (lambda () _%expr422192%_)))
                                (let* ((_%__match428972428973%_
                                        (lambda (_%$%e422322422386%_
                                                 _%$%hd422323422389%_
                                                 _%$%tl422324422391%_
                                                 _%$%e422325422394%_
                                                 _%$%hd422326422397%_
                                                 _%$%tl422327422399%_
                                                 _%$%e422328422402%_
                                                 _%$%hd422329422405%_
                                                 _%$%tl422330422407%_
                                                 _%$%e422331422410%_
                                                 _%$%hd422332422413%_
                                                 _%$%tl422333422415%_
                                                 _%$%e422334422418%_
                                                 _%$%hd422335422421%_
                                                 _%$%tl422336422423%_
                                                 _%$%e422337422426%_
                                                 _%$%hd422338422429%_
                                                 _%$%tl422339422431%_
                                                 _%$%e422340422434%_
                                                 _%$%hd422341422437%_
                                                 _%$%tl422342422439%_
                                                 _%$%e422343422442%_
                                                 _%$%hd422344422445%_
                                                 _%$%tl422345422447%_
                                                 _%__splice428781428782%_
                                                 _%$%target422346422450%_
                                                 _%$%tl422348422452%_)
                                          (letrec ((_%$%loop422349422455%_
                                                    (lambda (_%$%hd422347422458%_
                                                             _%$%id422353422460%_)
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd422347422458%_))
                                                          (let ((_%$%e422350422462%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd422347422458%_))))
                    (let ((_%$%lp-tl422352422467%_ (##cdr _%$%e422350422462%_))
                          (_%$%lp-hd422351422465%_
                           (##car _%$%e422350422462%_)))
                      (let ((__tmp430665
                             (cons _%$%lp-hd422351422465%_
                                   _%$%id422353422460%_)))
                        (declare (not safe))
                        (_%$%loop422349422455%_
                         _%$%lp-tl422352422467%_
                         __tmp430665))))
                  (let ((_%$%id422354422470%_ (reverse _%$%id422353422460%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl422345422447%_))
                        (let ((_%$%e422355422472%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl422345422447%_))))
                          (let ((_%$%tl422357422477%_
                                 (##cdr _%$%e422355422472%_))
                                (_%$%hd422356422475%_
                                 (##car _%$%e422355422472%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl422357422477%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl422339422431%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair/null?
                                           _%$%tl422330422407%_))
                                        (let ((_%__splice428783428784%_
                                               (let ()
                                                 (##fast-call
                                                  gx#syntax-split-splice->vector
                                                  _%$%tl422330422407%_
                                                  '0))))
                                          (let ((_%$%tl422360422482%_
                                                 (##vector-ref
                                                  _%__splice428783428784%_
                                                  '1))
                                                (_%$%target422358422480%_
                                                 (##vector-ref
                                                  _%__splice428783428784%_
                                                  '0)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl422360422482%_))
                                                (letrec ((_%$%loop422361422485%_
                                                          (lambda (_%$%hd422359422488%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%bind422365422490%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd422359422488%_))
                        (let ((_%$%e422362422492%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd422359422488%_))))
                          (let ((_%$%lp-tl422364422497%_
                                 (##cdr _%$%e422362422492%_))
                                (_%$%lp-hd422363422495%_
                                 (##car _%$%e422362422492%_)))
                            (let ((__tmp430666
                                   (cons _%$%lp-hd422363422495%_
                                         _%$%bind422365422490%_)))
                              (declare (not safe))
                              (_%$%loop422361422485%_
                               _%$%lp-tl422364422497%_
                               __tmp430666))))
                        (let ((_%$%bind422366422500%_
                               (reverse _%$%bind422365422490%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl422327422399%_))
                              (let ((_%$%e422367422502%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl422327422399%_))))
                                (let ((_%$%tl422369422507%_
                                       (##cdr _%$%e422367422502%_))
                                      (_%$%hd422368422505%_
                                       (##car _%$%e422367422502%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl422369422507%_))
                                      (_%__kont428779428780%_
                                       _%$%hd422368422505%_
                                       _%$%bind422366422500%_
                                       _%$%hd422356422475%_
                                       _%$%id422354422470%_
                                       _%$%hd422335422421%_)
                                      (_%__kont428785428786%_))))
                              (_%__kont428785428786%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop422361422485%_
                                                     _%$%target422358422480%_
                                                     '())))
                                                (_%__kont428785428786%_))))
                                        (_%__kont428785428786%_))
                                    (_%__kont428785428786%_))
                                (_%__kont428785428786%_))))
                        (_%__kont428785428786%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%loop422349422455%_
                                               _%$%target422346422450%_
                                               '())))))
                                       (_%__match428914428915%_
                                        (lambda (_%$%e422322422386%_
                                                 _%$%hd422323422389%_
                                                 _%$%tl422324422391%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#letrec-values
                                                 _%$%hd422323422389%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl422324422391%_))
                                                  (let ((_%$%e422325422394%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl422324422391%_))))
                                                    (let ((_%$%tl422327422399%_
                                                           (##cdr _%$%e422325422394%_))
                                                          (_%$%hd422326422397%_
                                                           (##car _%$%e422325422394%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd422326422397%_))
                                                          (let ((_%$%e422328422402%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd422326422397%_))))
                    (let ((_%$%tl422330422407%_ (##cdr _%$%e422328422402%_))
                          (_%$%hd422329422405%_ (##car _%$%e422328422402%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%hd422329422405%_))
                          (let ((_%$%e422331422410%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%hd422329422405%_))))
                            (let ((_%$%tl422333422415%_
                                   (##cdr _%$%e422331422410%_))
                                  (_%$%hd422332422413%_
                                   (##car _%$%e422331422410%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd422332422413%_))
                                  (let ((_%$%e422334422418%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd422332422413%_))))
                                    (let ((_%$%tl422336422423%_
                                           (##cdr _%$%e422334422418%_))
                                          (_%$%hd422335422421%_
                                           (##car _%$%e422334422418%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-null?
                                             _%$%tl422336422423%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl422333422415%_))
                                              (let ((_%$%e422337422426%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl422333422415%_))))
                                                (let ((_%$%tl422339422431%_
                                                       (##cdr _%$%e422337422426%_))
                                                      (_%$%hd422338422429%_
                                                       (##car _%$%e422337422426%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd422338422429%_))
                                                      (let ((_%$%e422340422434%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd422338422429%_))))
                                                        (let ((_%$%tl422342422439%_
                                                               (##cdr _%$%e422340422434%_))
                                                              (_%$%hd422341422437%_
                                                               (##car _%$%e422340422434%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#identifier?
                         _%$%hd422341422437%_))
                      (if (let ()
                            (##fast-call
                             gx#stx-eq?
                             '%#lambda
                             _%$%hd422341422437%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl422342422439%_))
                              (let ((_%$%e422343422442%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl422342422439%_))))
                                (let ((_%$%tl422345422447%_
                                       (##cdr _%$%e422343422442%_))
                                      (_%$%hd422344422445%_
                                       (##car _%$%e422343422442%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair/null?
                                         _%$%hd422344422445%_))
                                      (let ((_%__splice428781428782%_
                                             (let ()
                                               (##fast-call
                                                gx#syntax-split-splice->vector
                                                _%$%hd422344422445%_
                                                '0))))
                                        (let ((_%$%tl422348422452%_
                                               (##vector-ref
                                                _%__splice428781428782%_
                                                '1))
                                              (_%$%target422346422450%_
                                               (##vector-ref
                                                _%__splice428781428782%_
                                                '0)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl422348422452%_))
                                              (_%__match428972428973%_
                                               _%$%e422322422386%_
                                               _%$%hd422323422389%_
                                               _%$%tl422324422391%_
                                               _%$%e422325422394%_
                                               _%$%hd422326422397%_
                                               _%$%tl422327422399%_
                                               _%$%e422328422402%_
                                               _%$%hd422329422405%_
                                               _%$%tl422330422407%_
                                               _%$%e422331422410%_
                                               _%$%hd422332422413%_
                                               _%$%tl422333422415%_
                                               _%$%e422334422418%_
                                               _%$%hd422335422421%_
                                               _%$%tl422336422423%_
                                               _%$%e422337422426%_
                                               _%$%hd422338422429%_
                                               _%$%tl422339422431%_
                                               _%$%e422340422434%_
                                               _%$%hd422341422437%_
                                               _%$%tl422342422439%_
                                               _%$%e422343422442%_
                                               _%$%hd422344422445%_
                                               _%$%tl422345422447%_
                                               _%__splice428781428782%_
                                               _%$%target422346422450%_
                                               _%$%tl422348422452%_)
                                              (_%__kont428785428786%_))))
                                      (_%__kont428785428786%_))))
                              (_%__kont428785428786%_))
                          (_%__kont428785428786%_))
                      (_%__kont428785428786%_))))
              (_%__kont428785428786%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont428785428786%_))
                                          (_%__kont428785428786%_))))
                                  (_%__kont428785428786%_))))
                          (_%__kont428785428786%_))))
                  (_%__kont428785428786%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont428785428786%_))
                                              (_%__kont428785428786%_))))
                                       (_%__match428906428907%_
                                        (lambda (_%$%e422288422578%_
                                                 _%$%hd422289422581%_
                                                 _%$%tl422290422583%_
                                                 _%$%e422291422586%_
                                                 _%$%hd422292422589%_
                                                 _%$%tl422293422591%_
                                                 _%__splice428777428778%_
                                                 _%$%target422294422594%_
                                                 _%$%tl422296422596%_)
                                          (letrec ((_%$%loop422297422599%_
                                                    (lambda (_%$%hd422295422602%_
                                                             _%$%expr422301422604%_
                                                             _%$%id422302422605%_)
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd422295422602%_))
                                                          (let ((_%$%e422298422607%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd422295422602%_))))
                    (let ((_%$%lp-tl422300422612%_ (##cdr _%$%e422298422607%_))
                          (_%$%lp-hd422299422610%_
                           (##car _%$%e422298422607%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%lp-hd422299422610%_))
                          (let ((_%$%e422305422615%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%lp-hd422299422610%_))))
                            (let ((_%$%tl422307422620%_
                                   (##cdr _%$%e422305422615%_))
                                  (_%$%hd422306422618%_
                                   (##car _%$%e422305422615%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd422306422618%_))
                                  (let ((_%$%e422308422623%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd422306422618%_))))
                                    (let ((_%$%tl422310422628%_
                                           (##cdr _%$%e422308422623%_))
                                          (_%$%hd422309422626%_
                                           (##car _%$%e422308422623%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-null?
                                             _%$%tl422310422628%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl422307422620%_))
                                              (let ((_%$%e422311422631%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl422307422620%_))))
                                                (let ((_%$%tl422313422636%_
                                                       (##cdr _%$%e422311422631%_))
                                                      (_%$%hd422312422634%_
                                                       (##car _%$%e422311422631%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl422313422636%_))
                                                      (let ((__tmp430668
                                                             (cons _%$%hd422312422634%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%expr422301422604%_))
                    (__tmp430667
                     (cons _%$%hd422309422626%_ _%$%id422302422605%_)))
                (declare (not safe))
                (_%$%loop422297422599%_
                 _%$%lp-tl422300422612%_
                 __tmp430668
                 __tmp430667))
              (_%__kont428785428786%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont428785428786%_))
                                          (_%__kont428785428786%_))))
                                  (_%__kont428785428786%_))))
                          (_%__kont428785428786%_))))
                  (let ((_%$%id422304422640%_ (reverse _%$%id422302422605%_))
                        (_%$%expr422303422639%_
                         (reverse _%$%expr422301422604%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl422293422591%_))
                        (let ((_%$%e422314422642%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl422293422591%_))))
                          (let ((_%$%tl422316422647%_
                                 (##cdr _%$%e422314422642%_))
                                (_%$%hd422315422645%_
                                 (##car _%$%e422314422642%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl422316422647%_))
                                (_%__kont428775428776%_
                                 _%$%hd422315422645%_
                                 _%$%expr422303422639%_
                                 _%$%id422304422640%_)
                                (_%__kont428785428786%_))))
                        (_%__kont428785428786%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%loop422297422599%_
                                               _%$%target422294422594%_
                                               '()
                                               '())))))
                                       (_%__match428882428883%_
                                        (lambda (_%$%e422250422690%_
                                                 _%$%hd422251422693%_
                                                 _%$%tl422252422695%_
                                                 _%$%e422253422698%_
                                                 _%$%hd422254422701%_
                                                 _%$%tl422255422703%_
                                                 _%__splice428773428774%_
                                                 _%$%target422256422706%_
                                                 _%$%tl422258422708%_)
                                          (letrec ((_%$%loop422259422711%_
                                                    (lambda (_%$%hd422257422714%_
                                                             _%$%xid422263422716%_
                                                             _%$%id422264422717%_)
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd422257422714%_))
                                                          (let ((_%$%e422260422719%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd422257422714%_))))
                    (let ((_%$%lp-tl422262422724%_ (##cdr _%$%e422260422719%_))
                          (_%$%lp-hd422261422722%_
                           (##car _%$%e422260422719%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%lp-hd422261422722%_))
                          (let ((_%$%e422267422727%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%lp-hd422261422722%_))))
                            (let ((_%$%tl422269422732%_
                                   (##cdr _%$%e422267422727%_))
                                  (_%$%hd422268422730%_
                                   (##car _%$%e422267422727%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd422268422730%_))
                                  (let ((_%$%e422270422735%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd422268422730%_))))
                                    (let ((_%$%tl422272422740%_
                                           (##cdr _%$%e422270422735%_))
                                          (_%$%hd422271422738%_
                                           (##car _%$%e422270422735%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-null?
                                             _%$%tl422272422740%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl422269422732%_))
                                              (let ((_%$%e422273422743%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl422269422732%_))))
                                                (let ((_%$%tl422275422748%_
                                                       (##cdr _%$%e422273422743%_))
                                                      (_%$%hd422274422746%_
                                                       (##car _%$%e422273422743%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd422274422746%_))
                                                      (let ((_%$%e422276422751%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd422274422746%_))))
                                                        (let ((_%$%tl422278422756%_
                                                               (##cdr _%$%e422276422751%_))
                                                              (_%$%hd422277422754%_
                                                               (##car _%$%e422276422751%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#identifier?
                         _%$%hd422277422754%_))
                      (if (let ()
                            (##fast-call
                             gx#stx-eq?
                             '%#ref
                             _%$%hd422277422754%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl422278422756%_))
                              (let ((_%$%e422279422759%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl422278422756%_))))
                                (let ((_%$%tl422281422764%_
                                       (##cdr _%$%e422279422759%_))
                                      (_%$%hd422280422762%_
                                       (##car _%$%e422279422759%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl422281422764%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-null?
                                             _%$%tl422275422748%_))
                                          (let ((__tmp430670
                                                 (cons _%$%hd422280422762%_
                                                       _%$%xid422263422716%_))
                                                (__tmp430669
                                                 (cons _%$%hd422271422738%_
                                                       _%$%id422264422717%_)))
                                            (declare (not safe))
                                            (_%$%loop422259422711%_
                                             _%$%lp-tl422262422724%_
                                             __tmp430670
                                             __tmp430669))
                                          (_%__match428906428907%_
                                           _%$%e422250422690%_
                                           _%$%hd422251422693%_
                                           _%$%tl422252422695%_
                                           _%$%e422253422698%_
                                           _%$%hd422254422701%_
                                           _%$%tl422255422703%_
                                           _%__splice428773428774%_
                                           _%$%target422256422706%_
                                           _%$%tl422258422708%_))
                                      (_%__match428906428907%_
                                       _%$%e422250422690%_
                                       _%$%hd422251422693%_
                                       _%$%tl422252422695%_
                                       _%$%e422253422698%_
                                       _%$%hd422254422701%_
                                       _%$%tl422255422703%_
                                       _%__splice428773428774%_
                                       _%$%target422256422706%_
                                       _%$%tl422258422708%_))))
                              (_%__match428906428907%_
                               _%$%e422250422690%_
                               _%$%hd422251422693%_
                               _%$%tl422252422695%_
                               _%$%e422253422698%_
                               _%$%hd422254422701%_
                               _%$%tl422255422703%_
                               _%__splice428773428774%_
                               _%$%target422256422706%_
                               _%$%tl422258422708%_))
                          (_%__match428906428907%_
                           _%$%e422250422690%_
                           _%$%hd422251422693%_
                           _%$%tl422252422695%_
                           _%$%e422253422698%_
                           _%$%hd422254422701%_
                           _%$%tl422255422703%_
                           _%__splice428773428774%_
                           _%$%target422256422706%_
                           _%$%tl422258422708%_))
                      (_%__match428906428907%_
                       _%$%e422250422690%_
                       _%$%hd422251422693%_
                       _%$%tl422252422695%_
                       _%$%e422253422698%_
                       _%$%hd422254422701%_
                       _%$%tl422255422703%_
                       _%__splice428773428774%_
                       _%$%target422256422706%_
                       _%$%tl422258422708%_))))
              (_%__match428906428907%_
               _%$%e422250422690%_
               _%$%hd422251422693%_
               _%$%tl422252422695%_
               _%$%e422253422698%_
               _%$%hd422254422701%_
               _%$%tl422255422703%_
               _%__splice428773428774%_
               _%$%target422256422706%_
               _%$%tl422258422708%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__match428906428907%_
                                               _%$%e422250422690%_
                                               _%$%hd422251422693%_
                                               _%$%tl422252422695%_
                                               _%$%e422253422698%_
                                               _%$%hd422254422701%_
                                               _%$%tl422255422703%_
                                               _%__splice428773428774%_
                                               _%$%target422256422706%_
                                               _%$%tl422258422708%_))
                                          (_%__match428906428907%_
                                           _%$%e422250422690%_
                                           _%$%hd422251422693%_
                                           _%$%tl422252422695%_
                                           _%$%e422253422698%_
                                           _%$%hd422254422701%_
                                           _%$%tl422255422703%_
                                           _%__splice428773428774%_
                                           _%$%target422256422706%_
                                           _%$%tl422258422708%_))))
                                  (_%__match428906428907%_
                                   _%$%e422250422690%_
                                   _%$%hd422251422693%_
                                   _%$%tl422252422695%_
                                   _%$%e422253422698%_
                                   _%$%hd422254422701%_
                                   _%$%tl422255422703%_
                                   _%__splice428773428774%_
                                   _%$%target422256422706%_
                                   _%$%tl422258422708%_))))
                          (_%__match428906428907%_
                           _%$%e422250422690%_
                           _%$%hd422251422693%_
                           _%$%tl422252422695%_
                           _%$%e422253422698%_
                           _%$%hd422254422701%_
                           _%$%tl422255422703%_
                           _%__splice428773428774%_
                           _%$%target422256422706%_
                           _%$%tl422258422708%_))))
                  (let ((_%$%id422266422768%_ (reverse _%$%id422264422717%_))
                        (_%$%xid422265422767%_
                         (reverse _%$%xid422263422716%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl422255422703%_))
                        (let ((_%$%e422282422770%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl422255422703%_))))
                          (let ((_%$%tl422284422775%_
                                 (##cdr _%$%e422282422770%_))
                                (_%$%hd422283422773%_
                                 (##car _%$%e422282422770%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl422284422775%_))
                                (_%__kont428771428772%_
                                 _%$%hd422283422773%_
                                 _%$%xid422265422767%_
                                 _%$%id422266422768%_)
                                (_%__match428906428907%_
                                 _%$%e422250422690%_
                                 _%$%hd422251422693%_
                                 _%$%tl422252422695%_
                                 _%$%e422253422698%_
                                 _%$%hd422254422701%_
                                 _%$%tl422255422703%_
                                 _%__splice428773428774%_
                                 _%$%target422256422706%_
                                 _%$%tl422258422708%_))))
                        (_%__match428906428907%_
                         _%$%e422250422690%_
                         _%$%hd422251422693%_
                         _%$%tl422252422695%_
                         _%$%e422253422698%_
                         _%$%hd422254422701%_
                         _%$%tl422255422703%_
                         _%__splice428773428774%_
                         _%$%target422256422706%_
                         _%$%tl422258422708%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%loop422259422711%_
                                               _%$%target422256422706%_
                                               '()
                                               '())))))
                                       (_%__match428866428867%_
                                        (lambda (_%$%e422250422690%_
                                                 _%$%hd422251422693%_
                                                 _%$%tl422252422695%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#let-values
                                                 _%$%hd422251422693%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl422252422695%_))
                                                  (let ((_%$%e422253422698%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl422252422695%_))))
                                                    (let ((_%$%tl422255422703%_
                                                           (##cdr _%$%e422253422698%_))
                                                          (_%$%hd422254422701%_
                                                           (##car _%$%e422253422698%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair/null?
                                                             _%$%hd422254422701%_))
                                                          (let ((_%__splice428773428774%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (##fast-call
                            gx#syntax-split-splice->vector
                            _%$%hd422254422701%_
                            '0))))
                    (let ((_%$%tl422258422708%_
                           (##vector-ref _%__splice428773428774%_ '1))
                          (_%$%target422256422706%_
                           (##vector-ref _%__splice428773428774%_ '0)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl422258422708%_))
                          (_%__match428882428883%_
                           _%$%e422250422690%_
                           _%$%hd422251422693%_
                           _%$%tl422252422695%_
                           _%$%e422253422698%_
                           _%$%hd422254422701%_
                           _%$%tl422255422703%_
                           _%__splice428773428774%_
                           _%$%target422256422706%_
                           _%$%tl422258422708%_)
                          (_%__kont428785428786%_))))
                  (_%__kont428785428786%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont428785428786%_))
                                              (_%__match428914428915%_
                                               _%$%e422250422690%_
                                               _%$%hd422251422693%_
                                               _%$%tl422252422695%_))))
                                       (_%__match428836428837%_
                                        (lambda (_%$%e422235422816%_
                                                 _%$%hd422236422819%_
                                                 _%$%tl422237422821%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#if
                                                 _%$%hd422236422819%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl422237422821%_))
                                                  (let ((_%$%e422238422824%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl422237422821%_))))
                                                    (let ((_%$%tl422240422829%_
                                                           (##cdr _%$%e422238422824%_))
                                                          (_%$%hd422239422827%_
                                                           (##car _%$%e422238422824%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl422240422829%_))
                                                          (let ((_%$%e422241422832%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl422240422829%_))))
                    (let ((_%$%tl422243422837%_ (##cdr _%$%e422241422832%_))
                          (_%$%hd422242422835%_ (##car _%$%e422241422832%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl422243422837%_))
                          (let ((_%$%e422244422840%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl422243422837%_))))
                            (let ((_%$%tl422246422845%_
                                   (##cdr _%$%e422244422840%_))
                                  (_%$%hd422245422843%_
                                   (##car _%$%e422244422840%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl422246422845%_))
                                  (_%__kont428769428770%_
                                   _%$%hd422245422843%_
                                   _%$%hd422242422835%_
                                   _%$%hd422239422827%_)
                                  (_%__kont428785428786%_))))
                          (_%__kont428785428786%_))))
                  (_%__kont428785428786%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont428785428786%_))
                                              (_%__match428866428867%_
                                               _%$%e422235422816%_
                                               _%$%hd422236422819%_
                                               _%$%tl422237422821%_))))
                                       (_%__match428828428829%_
                                        (lambda (_%$%e422205422878%_
                                                 _%$%hd422206422881%_
                                                 _%$%tl422207422883%_
                                                 _%$%e422208422886%_
                                                 _%$%hd422209422889%_
                                                 _%$%tl422210422891%_
                                                 _%$%e422211422894%_
                                                 _%$%hd422212422897%_
                                                 _%$%tl422213422899%_
                                                 _%$%e422214422902%_
                                                 _%$%hd422215422905%_
                                                 _%$%tl422216422907%_
                                                 _%__splice428767428768%_
                                                 _%$%target422217422910%_
                                                 _%$%tl422219422912%_)
                                          (letrec ((_%$%loop422220422915%_
                                                    (lambda (_%$%hd422218422918%_
                                                             _%$%id422224422920%_)
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd422218422918%_))
                                                          (let ((_%$%e422221422922%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd422218422918%_))))
                    (let ((_%$%lp-tl422223422927%_ (##cdr _%$%e422221422922%_))
                          (_%$%lp-hd422222422925%_
                           (##car _%$%e422221422922%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%lp-hd422222422925%_))
                          (let ((_%$%e422226422930%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%lp-hd422222422925%_))))
                            (let ((_%$%tl422228422935%_
                                   (##cdr _%$%e422226422930%_))
                                  (_%$%hd422227422933%_
                                   (##car _%$%e422226422930%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd422227422933%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#ref
                                         _%$%hd422227422933%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl422228422935%_))
                                          (let ((_%$%e422229422938%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl422228422935%_))))
                                            (let ((_%$%tl422231422943%_
                                                   (##cdr _%$%e422229422938%_))
                                                  (_%$%hd422230422941%_
                                                   (##car _%$%e422229422938%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl422231422943%_))
                                                  (let ((__tmp430671
                                                         (cons _%$%hd422230422941%_
                                                               _%$%id422224422920%_)))
                                                    (declare (not safe))
                                                    (_%$%loop422220422915%_
                                                     _%$%lp-tl422223422927%_
                                                     __tmp430671))
                                                  (_%__kont428785428786%_))))
                                          (_%__kont428785428786%_))
                                      (_%__kont428785428786%_))
                                  (_%__kont428785428786%_))))
                          (_%__kont428785428786%_))))
                  (let ((_%$%id422225422946%_ (reverse _%$%id422224422920%_)))
                    (_%__kont428765428766%_
                     _%$%id422225422946%_
                     _%$%hd422215422905%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%loop422220422915%_
                                               _%$%target422217422910%_
                                               '()))))))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%__stx428763428764%_))
                                      (let ((_%$%e422205422878%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%__stx428763428764%_))))
                                        (let ((_%$%tl422207422883%_
                                               (##cdr _%$%e422205422878%_))
                                              (_%$%hd422206422881%_
                                               (##car _%$%e422205422878%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#identifier?
                                                 _%$%hd422206422881%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-eq?
                                                     '%#call
                                                     _%$%hd422206422881%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl422207422883%_))
                                                      (let ((_%$%e422208422886%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl422207422883%_))))
                                                        (let ((_%$%tl422210422891%_
                                                               (##cdr _%$%e422208422886%_))
                                                              (_%$%hd422209422889%_
                                                               (##car _%$%e422208422886%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%hd422209422889%_))
                      (let ((_%$%e422211422894%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd422209422889%_))))
                        (let ((_%$%tl422213422899%_
                               (##cdr _%$%e422211422894%_))
                              (_%$%hd422212422897%_
                               (##car _%$%e422211422894%_)))
                          (if (let ()
                                (##fast-call
                                 gx#identifier?
                                 _%$%hd422212422897%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-eq?
                                     '%#ref
                                     _%$%hd422212422897%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl422213422899%_))
                                      (let ((_%$%e422214422902%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl422213422899%_))))
                                        (let ((_%$%tl422216422907%_
                                               (##cdr _%$%e422214422902%_))
                                              (_%$%hd422215422905%_
                                               (##car _%$%e422214422902%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl422216422907%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair/null?
                                                     _%$%tl422210422891%_))
                                                  (let ((_%__splice428767428768%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#syntax-split-splice->vector
                                                            _%$%tl422210422891%_
                                                            '0))))
                                                    (let ((_%$%tl422219422912%_
                                                           (##vector-ref
                                                            _%__splice428767428768%_
                                                            '1))
                                                          (_%$%target422217422910%_
                                                           (##vector-ref
                                                            _%__splice428767428768%_
                                                            '0)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl422219422912%_))
                                                          (_%__match428828428829%_
                                                           _%$%e422205422878%_
                                                           _%$%hd422206422881%_
                                                           _%$%tl422207422883%_
                                                           _%$%e422208422886%_
                                                           _%$%hd422209422889%_
                                                           _%$%tl422210422891%_
                                                           _%$%e422211422894%_
                                                           _%$%hd422212422897%_
                                                           _%$%tl422213422899%_
                                                           _%$%e422214422902%_
                                                           _%$%hd422215422905%_
                                                           _%$%tl422216422907%_
                                                           _%__splice428767428768%_
                                                           _%$%target422217422910%_
                                                           _%$%tl422219422912%_)
                                                          (_%__kont428785428786%_))))
                                                  (_%__kont428785428786%_))
                                              (_%__kont428785428786%_))))
                                      (_%__kont428785428786%_))
                                  (_%__kont428785428786%_))
                              (_%__kont428785428786%_))))
                      (_%__kont428785428786%_))))
              (_%__kont428785428786%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__match428836428837%_
                                                   _%$%e422205422878%_
                                                   _%$%hd422206422881%_
                                                   _%$%tl422207422883%_))
                                              (_%__kont428785428786%_))))
                                      (_%__kont428785428786%_))))))))
                     (declare (not safe))
                     (_%do-assert420030%_ __tmp430672 __tmp430655))))
                (_%optimize-f__0__427464427465%_
                 (lambda (_%expr423086%_)
                   (let ((_%test423088%_ '#f))
                     (declare (not safe))
                     (_%optimize-f__427462427463%_
                      _%expr423086%_
                      _%test423088%_))))
                (_%optimize-f420043%_
                 (lambda (_g430673_ #!optional (_g430674_ '#!missing-argument))
                   (cond ((##eq? _g430674_ '#!missing-argument)
                          ((lambda (_%expr423086%_)
                             (let ()
                               (declare (not safe))
                               (_%optimize-f__0__427464427465%_
                                _%expr423086%_)))
                           _g430673_))
                         (else
                          ((lambda (_%expr423090%_ _%test423091%_)
                             (let ()
                               (declare (not safe))
                               (_%optimize-f__427462427463%_
                                _%expr423090%_
                                _%test423091%_)))
                           _g430673_
                           _g430674_)))))
                (_%assert-e420044%_
                 (lambda (_%expr421129%_)
                   (let* ((_%sexpr421131%_
                           (gxc#apply-generate-runtime-repr _%expr421129%_))
                          (_%$e421133%_
                           (assoc _%sexpr421131%_ _%env-assert420024%_)))
                     (if _%$e421133%_
                         (##cdr _%$e421133%_)
                         (let _%assert421137%_ ((_%expr421139%_
                                                 _%expr421129%_))
                           (let* ((_%__stx429069429070%_ _%expr421139%_)
                                  (_%$%g421147421326%_
                                   (lambda ()
                                     (let ()
                                       (declare (not safe))
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%__stx429069429070%_)))))
                             (let ((_%__kont429071429072%_
                                    (lambda (_%$%g421149422159%_
                                             _%$%g421150422160%_)
                                      (let ((_%$e422182%_
                                             (let ()
                                               (declare (not safe))
                                               (_%predicate-type420031%_
                                                _%$%g421150422160%_))))
                                        (if _%$e422182%_
                                            (let ((_%t422185%_ _%$e422182%_))
                                              (declare (not safe))
                                              (_%assert-type420045%_
                                               _%$%g421149422159%_
                                               _%t422185%_))
                                            '#!void))))
                                   (_%__kont429073429074%_
                                    (lambda (_%$%g421172421851%_
                                             _%$%g421173421852%_
                                             _%$%g421174421853%_)
                                      (let ((_%$e421878%_
                                             (let ()
                                               (##fast-call
                                                gxc#identifier-symbol
                                                _%$%g421174421853%_))))
                                        (if (or (eq? '##fx= _%$e421878%_)
                                                (eq? 'fx= _%$e421878%_))
                                            (let* ((_%__stx428975428976%_
                                                    _%$%g421173421852%_)
                                                   (_%$%g421885421914%_
                                                    (lambda ()
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%__stx428975428976%_)))))
                                              (let ((_%__kont428977428978%_
                                                     (lambda (_%$%g421887421982%_
                                                              _%$%g421888421983%_)
                                                       (let ((_%$e422008%_
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (_%countf-symbol420033%_ _%$%g421888421983%_))))
                 (if _%$e422008%_
                     (let* ((_%sym422011%_ _%$e422008%_)
                            (__tmp430675
                             (let ()
                               (##fast-call gx#stx-e _%$%g421172421851%_))))
                       (declare (not safe))
                       (_%assert-count420046%_
                        _%$%g421887421982%_
                        _%sym422011%_
                        __tmp430675))
                     '#!void))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont428979428980%_
                                                     (lambda () '#!void)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%__stx428975428976%_))
                                                    (let ((_%$%e421889421926%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%__stx428975428976%_))))
                                                      (let ((_%$%tl421891421931%_
                                                             (##cdr _%$%e421889421926%_))
                                                            (_%$%hd421890421929%_
                                                             (##car _%$%e421889421926%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd421890421929%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#stx-eq?
                           '%#call
                           _%$%hd421890421929%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl421891421931%_))
                            (let ((_%$%e421892421934%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl421891421931%_))))
                              (let ((_%$%tl421894421939%_
                                     (##cdr _%$%e421892421934%_))
                                    (_%$%hd421893421937%_
                                     (##car _%$%e421892421934%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd421893421937%_))
                                    (let ((_%$%e421895421942%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd421893421937%_))))
                                      (let ((_%$%tl421897421947%_
                                             (##cdr _%$%e421895421942%_))
                                            (_%$%hd421896421945%_
                                             (##car _%$%e421895421942%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd421896421945%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#ref
                                                   _%$%hd421896421945%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl421897421947%_))
                                                    (let ((_%$%e421898421950%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl421897421947%_))))
                                                      (let ((_%$%tl421900421955%_
                                                             (##cdr _%$%e421898421950%_))
                                                            (_%$%hd421899421953%_
                                                             (##car _%$%e421898421950%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl421900421955%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl421894421939%_))
                        (let ((_%$%e421901421958%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl421894421939%_))))
                          (let ((_%$%tl421903421963%_
                                 (##cdr _%$%e421901421958%_))
                                (_%$%hd421902421961%_
                                 (##car _%$%e421901421958%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd421902421961%_))
                                (let ((_%$%e421904421966%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd421902421961%_))))
                                  (let ((_%$%tl421906421971%_
                                         (##cdr _%$%e421904421966%_))
                                        (_%$%hd421905421969%_
                                         (##car _%$%e421904421966%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd421905421969%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#ref
                                               _%$%hd421905421969%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl421906421971%_))
                                                (let ((_%$%e421907421974%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl421906421971%_))))
                                                  (let ((_%$%tl421909421979%_
                                                         (##cdr _%$%e421907421974%_))
                                                        (_%$%hd421908421977%_
                                                         (##car _%$%e421907421974%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl421909421979%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl421903421963%_))
                                                            (_%__kont428977428978%_
                                                             _%$%hd421908421977%_
                                                             _%$%hd421899421953%_)
                                                            (_%__kont428979428980%_))
                                                        (_%__kont428979428980%_))))
                                                (_%__kont428979428980%_))
                                            (_%__kont428979428980%_))
                                        (_%__kont428979428980%_))))
                                (_%__kont428979428980%_))))
                        (_%__kont428979428980%_))
                    (_%__kont428979428980%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont428979428980%_))
                                                (_%__kont428979428980%_))
                                            (_%__kont428979428980%_))))
                                    (_%__kont428979428980%_))))
                            (_%__kont428979428980%_))
                        (_%__kont428979428980%_))
                    (_%__kont428979428980%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont428979428980%_))))
                                            (if (or (eq? '##eq? _%$e421878%_)
                                                    (eq? 'eq? _%$e421878%_)
                                                    (eq? '##eqv? _%$e421878%_)
                                                    (eq? 'eqv? _%$e421878%_)
                                                    (eq? '##equal?
                                                         _%$e421878%_)
                                                    (eq? 'equal? _%$e421878%_)
                                                    (eq? 'gx#free-identifier=?
                                                         _%$e421878%_)
                                                    (eq? 'gx#stx-eq?
                                                         _%$e421878%_))
                                                (let* ((_%__stx429043429044%_
                                                        _%$%g421173421852%_)
                                                       (_%$%g422041422054%_
                                                        (lambda ()
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#raise-syntax-error
                                                             '#f
                                                             '"Bad syntax; invalid match target"
                                                             _%__stx429043429044%_)))))
                                                  (let ((_%__kont429045429046%_
                                                         (lambda (_%$%g422043422082%_)
                                                           (let ((__tmp430677
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (declare (not safe))
                            (_%eqf-symbol420034%_ _%$e421878%_)))
                         (__tmp430676
                          (let () (##fast-call gx#stx-e _%$%g421172421851%_))))
                     (declare (not safe))
                     (_%assert-eqf420047%_
                      _%$%g422043422082%_
                      __tmp430677
                      __tmp430676))))
                (_%__kont429047429048%_ (lambda () '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%__stx429043429044%_))
                                                        (let ((_%$%e422044422066%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%__stx429043429044%_))))
                  (let ((_%$%tl422046422071%_ (##cdr _%$%e422044422066%_))
                        (_%$%hd422045422069%_ (##car _%$%e422044422066%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd422045422069%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#ref
                               _%$%hd422045422069%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl422046422071%_))
                                (let ((_%$%e422047422074%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl422046422071%_))))
                                  (let ((_%$%tl422049422079%_
                                         (##cdr _%$%e422047422074%_))
                                        (_%$%hd422048422077%_
                                         (##car _%$%e422047422074%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl422049422079%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont429045429046%_
                                           _%$%hd422048422077%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont429047429048%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%__kont429047429048%_)))
                            (let ()
                              (declare (not safe))
                              (_%__kont429047429048%_)))
                        (let ()
                          (declare (not safe))
                          (_%__kont429047429048%_)))))
                (let () (declare (not safe)) (_%__kont429047429048%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '#!void)))))
                                   (_%__kont429075429076%_
                                    (lambda (_%$%g421199421755%_
                                             _%$%g421200421756%_
                                             _%$%g421201421757%_)
                                      (let ((__tmp430678
                                             (cons (let ()
                                                     (##fast-call
                                                      gx#datum->syntax__0
                                                      '#f
                                                      '%#call))
                                                   (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#datum->syntax__0 '#f '%#ref))
                       (cons _%$%g421201421757%_ '()))
                 (cons _%$%g421199421755%_
                       (cons (cons (let ()
                                     (##fast-call
                                      gx#datum->syntax__0
                                      '#f
                                      '%#quote))
                                   (cons _%$%g421200421756%_ '()))
                             '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (declare (not safe))
                                        (_%assert421137%_ __tmp430678))))
                                   (_%__kont429077429078%_
                                    (lambda (_%$%g421226421647%_
                                             _%$%g421227421648%_
                                             _%$%g421228421649%_)
                                      (let ((_%$e421678%_
                                             (let ()
                                               (##fast-call
                                                gxc#identifier-symbol
                                                _%$%g421228421649%_))))
                                        (if (or (eq? 'gx#free-identifier=?
                                                     _%$e421678%_)
                                                (eq? 'gx#stx-eq? _%$e421678%_))
                                            (let ((__tmp430679
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%eqf-symbol420034%_
                                                      _%$e421678%_))))
                                              (declare (not safe))
                                              (_%assert-eqf420047%_
                                               _%$%g421227421648%_
                                               __tmp430679
                                               _%$%g421226421647%_))
                                            '#!void))))
                                   (_%__kont429079429080%_
                                    (lambda (_%$%g421259421531%_
                                             _%$%g421260421532%_
                                             _%$%g421261421533%_)
                                      (let ((__tmp430680
                                             (cons (let ()
                                                     (##fast-call
                                                      gx#datum->syntax__0
                                                      '#f
                                                      '%#call))
                                                   (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#datum->syntax__0 '#f '%#ref))
                       (cons _%$%g421261421533%_ '()))
                 (cons (cons (let ()
                               (##fast-call gx#datum->syntax__0 '#f '%#ref))
                             (cons _%$%g421259421531%_ '()))
                       (cons (cons (let ()
                                     (##fast-call
                                      gx#datum->syntax__0
                                      '#f
                                      '%#quote-syntax))
                                   (cons _%$%g421260421532%_ '()))
                             '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (declare (not safe))
                                        (_%assert421137%_ __tmp430680))))
                                   (_%__kont429081429082%_
                                    (lambda (_%$%g421292421410%_
                                             _%$%g421293421411%_
                                             _%$%g421294421412%_)
                                      (let ((__tmp430681
                                             (let ()
                                               (##fast-call
                                                gxc#apply-expression-subst__%
                                                '#f
                                                _%$%g421294421412%_
                                                _%$%g421292421410%_
                                                _%$%g421293421411%_))))
                                        (declare (not safe))
                                        (_%assert421137%_ __tmp430681))))
                                   (_%__kont429083429084%_
                                    (lambda () '#!void)))
                               (let* ((_%__match429468429469%_
                                       (lambda (_%$%e421295421338%_
                                                _%$%hd421296421341%_
                                                _%$%tl421297421343%_
                                                _%$%e421298421346%_
                                                _%$%hd421299421349%_
                                                _%$%tl421300421351%_
                                                _%$%e421301421354%_
                                                _%$%hd421302421357%_
                                                _%$%tl421303421359%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-eq?
                                                '%#lambda
                                                _%$%hd421302421357%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl421303421359%_))
                                                 (let ((_%$%e421304421362%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl421303421359%_))))
                                                   (let ((_%$%tl421306421367%_
                                                          (##cdr _%$%e421304421362%_))
                                                         (_%$%hd421305421365%_
                                                          (##car _%$%e421304421362%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd421305421365%_))
                                                         (let ((_%$%e421307421370%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd421305421365%_))))
                   (let ((_%$%tl421309421375%_ (##cdr _%$%e421307421370%_))
                         (_%$%hd421308421373%_ (##car _%$%e421307421370%_)))
                     (if (let ()
                           (##fast-call gx#stx-null? _%$%tl421309421375%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl421306421367%_))
                             (let ((_%$%e421310421378%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl421306421367%_))))
                               (let ((_%$%tl421312421383%_
                                      (##cdr _%$%e421310421378%_))
                                     (_%$%hd421311421381%_
                                      (##car _%$%e421310421378%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl421312421383%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl421300421351%_))
                                         (let ((_%$%e421313421386%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl421300421351%_))))
                                           (let ((_%$%tl421315421391%_
                                                  (##cdr _%$%e421313421386%_))
                                                 (_%$%hd421314421389%_
                                                  (##car _%$%e421313421386%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd421314421389%_))
                                                 (let ((_%$%e421316421394%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd421314421389%_))))
                                                   (let ((_%$%tl421318421399%_
                                                          (##cdr _%$%e421316421394%_))
                                                         (_%$%hd421317421397%_
                                                          (##car _%$%e421316421394%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#identifier?
                                                            _%$%hd421317421397%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-eq?
                                                                '%#ref
                                                                _%$%hd421317421397%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl421318421399%_))
                         (let ((_%$%e421319421402%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl421318421399%_))))
                           (let ((_%$%tl421321421407%_
                                  (##cdr _%$%e421319421402%_))
                                 (_%$%hd421320421405%_
                                  (##car _%$%e421319421402%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl421321421407%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl421315421391%_))
                                     (_%__kont429081429082%_
                                      _%$%hd421320421405%_
                                      _%$%hd421311421381%_
                                      _%$%hd421308421373%_)
                                     (_%__kont429083429084%_))
                                 (_%__kont429083429084%_))))
                         (_%__kont429083429084%_))
                     (_%__kont429083429084%_))
                 (_%__kont429083429084%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont429083429084%_))))
                                         (_%__kont429083429084%_))
                                     (_%__kont429083429084%_))))
                             (_%__kont429083429084%_))
                         (_%__kont429083429084%_))))
                 (_%__kont429083429084%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont429083429084%_))
                                             (_%__kont429083429084%_))))
                                      (_%__match429408429409%_
                                       (lambda (_%$%e421262421451%_
                                                _%$%hd421263421454%_
                                                _%$%tl421264421456%_
                                                _%$%e421265421459%_
                                                _%$%hd421266421462%_
                                                _%$%tl421267421464%_
                                                _%$%e421268421467%_
                                                _%$%hd421269421470%_
                                                _%$%tl421270421472%_
                                                _%$%e421271421475%_
                                                _%$%hd421272421478%_
                                                _%$%tl421273421480%_
                                                _%$%e421274421483%_
                                                _%$%hd421275421486%_
                                                _%$%tl421276421488%_
                                                _%$%e421277421491%_
                                                _%$%hd421278421494%_
                                                _%$%tl421279421496%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-eq?
                                                '%#quote-syntax
                                                _%$%hd421278421494%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl421279421496%_))
                                                 (let ((_%$%e421280421499%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl421279421496%_))))
                                                   (let ((_%$%tl421282421504%_
                                                          (##cdr _%$%e421280421499%_))
                                                         (_%$%hd421281421502%_
                                                          (##car _%$%e421280421499%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl421282421504%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl421276421488%_))
                                                             (let ((_%$%e421283421507%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl421276421488%_))))
                       (let ((_%$%tl421285421512%_ (##cdr _%$%e421283421507%_))
                             (_%$%hd421284421510%_
                              (##car _%$%e421283421507%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%hd421284421510%_))
                             (let ((_%$%e421286421515%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%hd421284421510%_))))
                               (let ((_%$%tl421288421520%_
                                      (##cdr _%$%e421286421515%_))
                                     (_%$%hd421287421518%_
                                      (##car _%$%e421286421515%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd421287421518%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#ref
                                            _%$%hd421287421518%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl421288421520%_))
                                             (let ((_%$%e421289421523%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl421288421520%_))))
                                               (let ((_%$%tl421291421528%_
                                                      (##cdr _%$%e421289421523%_))
                                                     (_%$%hd421290421526%_
                                                      (##car _%$%e421289421523%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl421291421528%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl421285421512%_))
                                                         (_%__kont429079429080%_
                                                          _%$%hd421290421526%_
                                                          _%$%hd421281421502%_
                                                          _%$%hd421272421478%_)
                                                         (_%__kont429083429084%_))
                                                     (_%__kont429083429084%_))))
                                             (_%__kont429083429084%_))
                                         (_%__kont429083429084%_))
                                     (_%__kont429083429084%_))))
                             (_%__kont429083429084%_))))
                     (_%__kont429083429084%_))
                 (_%__kont429083429084%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont429083429084%_))
                                             (_%__kont429083429084%_))))
                                      (_%__match429324429325%_
                                       (lambda (_%$%e421229421567%_
                                                _%$%hd421230421570%_
                                                _%$%tl421231421572%_
                                                _%$%e421232421575%_
                                                _%$%hd421233421578%_
                                                _%$%tl421234421580%_
                                                _%$%e421235421583%_
                                                _%$%hd421236421586%_
                                                _%$%tl421237421588%_
                                                _%$%e421238421591%_
                                                _%$%hd421239421594%_
                                                _%$%tl421240421596%_
                                                _%$%e421241421599%_
                                                _%$%hd421242421602%_
                                                _%$%tl421243421604%_
                                                _%$%e421244421607%_
                                                _%$%hd421245421610%_
                                                _%$%tl421246421612%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-eq?
                                                '%#ref
                                                _%$%hd421245421610%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl421246421612%_))
                                                 (let ((_%$%e421247421615%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl421246421612%_))))
                                                   (let ((_%$%tl421249421620%_
                                                          (##cdr _%$%e421247421615%_))
                                                         (_%$%hd421248421618%_
                                                          (##car _%$%e421247421615%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl421249421620%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl421243421604%_))
                                                             (let ((_%$%e421250421623%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl421243421604%_))))
                       (let ((_%$%tl421252421628%_ (##cdr _%$%e421250421623%_))
                             (_%$%hd421251421626%_
                              (##car _%$%e421250421623%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%hd421251421626%_))
                             (let ((_%$%e421253421631%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%hd421251421626%_))))
                               (let ((_%$%tl421255421636%_
                                      (##cdr _%$%e421253421631%_))
                                     (_%$%hd421254421634%_
                                      (##car _%$%e421253421631%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd421254421634%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#quote-syntax
                                            _%$%hd421254421634%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl421255421636%_))
                                             (let ((_%$%e421256421639%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl421255421636%_))))
                                               (let ((_%$%tl421258421644%_
                                                      (##cdr _%$%e421256421639%_))
                                                     (_%$%hd421257421642%_
                                                      (##car _%$%e421256421639%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl421258421644%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl421252421628%_))
                                                         (_%__kont429077429078%_
                                                          _%$%hd421257421642%_
                                                          _%$%hd421248421618%_
                                                          _%$%hd421239421594%_)
                                                         (_%__kont429083429084%_))
                                                     (_%__kont429083429084%_))))
                                             (_%__kont429083429084%_))
                                         (_%__kont429083429084%_))
                                     (_%__kont429083429084%_))))
                             (_%__kont429083429084%_))))
                     (_%__kont429083429084%_))
                 (_%__kont429083429084%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont429083429084%_))
                                             (_%__match429408429409%_
                                              _%$%e421229421567%_
                                              _%$%hd421230421570%_
                                              _%$%tl421231421572%_
                                              _%$%e421232421575%_
                                              _%$%hd421233421578%_
                                              _%$%tl421234421580%_
                                              _%$%e421235421583%_
                                              _%$%hd421236421586%_
                                              _%$%tl421237421588%_
                                              _%$%e421238421591%_
                                              _%$%hd421239421594%_
                                              _%$%tl421240421596%_
                                              _%$%e421241421599%_
                                              _%$%hd421242421602%_
                                              _%$%tl421243421604%_
                                              _%$%e421244421607%_
                                              _%$%hd421245421610%_
                                              _%$%tl421246421612%_))))
                                      (_%__match429250429251%_
                                       (lambda (_%$%e421202421691%_
                                                _%$%hd421203421694%_
                                                _%$%tl421204421696%_
                                                _%$%e421205421699%_
                                                _%$%hd421206421702%_
                                                _%$%tl421207421704%_
                                                _%$%e421208421707%_
                                                _%$%hd421209421710%_
                                                _%$%tl421210421712%_
                                                _%$%e421211421715%_
                                                _%$%hd421212421718%_
                                                _%$%tl421213421720%_
                                                _%$%e421214421723%_
                                                _%$%hd421215421726%_
                                                _%$%tl421216421728%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd421215421726%_))
                                             (let ((_%$%e421217421731%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd421215421726%_))))
                                               (let ((_%$%tl421219421736%_
                                                      (##cdr _%$%e421217421731%_))
                                                     (_%$%hd421218421734%_
                                                      (##car _%$%e421217421731%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#identifier?
                                                        _%$%hd421218421734%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-eq?
                                                            '%#quote
                                                            _%$%hd421218421734%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl421219421736%_))
                                                             (let ((_%$%e421220421739%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl421219421736%_))))
                       (let ((_%$%tl421222421744%_ (##cdr _%$%e421220421739%_))
                             (_%$%hd421221421742%_
                              (##car _%$%e421220421739%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl421222421744%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl421216421728%_))
                                 (let ((_%$%e421223421747%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl421216421728%_))))
                                   (let ((_%$%tl421225421752%_
                                          (##cdr _%$%e421223421747%_))
                                         (_%$%hd421224421750%_
                                          (##car _%$%e421223421747%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl421225421752%_))
                                         (_%__kont429075429076%_
                                          _%$%hd421224421750%_
                                          _%$%hd421221421742%_
                                          _%$%hd421212421718%_)
                                         (_%__kont429083429084%_))))
                                 (_%__kont429083429084%_))
                             (_%__kont429083429084%_))))
                     (_%__kont429083429084%_))
                 (_%__match429324429325%_
                  _%$%e421202421691%_
                  _%$%hd421203421694%_
                  _%$%tl421204421696%_
                  _%$%e421205421699%_
                  _%$%hd421206421702%_
                  _%$%tl421207421704%_
                  _%$%e421208421707%_
                  _%$%hd421209421710%_
                  _%$%tl421210421712%_
                  _%$%e421211421715%_
                  _%$%hd421212421718%_
                  _%$%tl421213421720%_
                  _%$%e421214421723%_
                  _%$%hd421215421726%_
                  _%$%tl421216421728%_
                  _%$%e421217421731%_
                  _%$%hd421218421734%_
                  _%$%tl421219421736%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont429083429084%_))))
                                             (_%__kont429083429084%_))))
                                      (_%__match429184429185%_
                                       (lambda (_%$%e421175421787%_
                                                _%$%hd421176421790%_
                                                _%$%tl421177421792%_
                                                _%$%e421178421795%_
                                                _%$%hd421179421798%_
                                                _%$%tl421180421800%_
                                                _%$%e421181421803%_
                                                _%$%hd421182421806%_
                                                _%$%tl421183421808%_
                                                _%$%e421184421811%_
                                                _%$%hd421185421814%_
                                                _%$%tl421186421816%_
                                                _%$%e421187421819%_
                                                _%$%hd421188421822%_
                                                _%$%tl421189421824%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl421189421824%_))
                                             (let ((_%$%e421190421827%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl421189421824%_))))
                                               (let ((_%$%tl421192421832%_
                                                      (##cdr _%$%e421190421827%_))
                                                     (_%$%hd421191421830%_
                                                      (##car _%$%e421190421827%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%hd421191421830%_))
                                                     (let ((_%$%e421193421835%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%hd421191421830%_))))
                                                       (let ((_%$%tl421195421840%_
                                                              (##cdr _%$%e421193421835%_))
                                                             (_%$%hd421194421838%_
                                                              (##car _%$%e421193421835%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#identifier?
                                                                _%$%hd421194421838%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gx#stx-eq?
                            '%#quote
                            _%$%hd421194421838%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl421195421840%_))
                             (let ((_%$%e421196421843%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl421195421840%_))))
                               (let ((_%$%tl421198421848%_
                                      (##cdr _%$%e421196421843%_))
                                     (_%$%hd421197421846%_
                                      (##car _%$%e421196421843%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl421198421848%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl421192421832%_))
                                         (_%__kont429073429074%_
                                          _%$%hd421197421846%_
                                          _%$%hd421188421822%_
                                          _%$%hd421185421814%_)
                                         (_%__match429250429251%_
                                          _%$%e421175421787%_
                                          _%$%hd421176421790%_
                                          _%$%tl421177421792%_
                                          _%$%e421178421795%_
                                          _%$%hd421179421798%_
                                          _%$%tl421180421800%_
                                          _%$%e421181421803%_
                                          _%$%hd421182421806%_
                                          _%$%tl421183421808%_
                                          _%$%e421184421811%_
                                          _%$%hd421185421814%_
                                          _%$%tl421186421816%_
                                          _%$%e421187421819%_
                                          _%$%hd421188421822%_
                                          _%$%tl421189421824%_))
                                     (_%__match429250429251%_
                                      _%$%e421175421787%_
                                      _%$%hd421176421790%_
                                      _%$%tl421177421792%_
                                      _%$%e421178421795%_
                                      _%$%hd421179421798%_
                                      _%$%tl421180421800%_
                                      _%$%e421181421803%_
                                      _%$%hd421182421806%_
                                      _%$%tl421183421808%_
                                      _%$%e421184421811%_
                                      _%$%hd421185421814%_
                                      _%$%tl421186421816%_
                                      _%$%e421187421819%_
                                      _%$%hd421188421822%_
                                      _%$%tl421189421824%_))))
                             (_%__match429250429251%_
                              _%$%e421175421787%_
                              _%$%hd421176421790%_
                              _%$%tl421177421792%_
                              _%$%e421178421795%_
                              _%$%hd421179421798%_
                              _%$%tl421180421800%_
                              _%$%e421181421803%_
                              _%$%hd421182421806%_
                              _%$%tl421183421808%_
                              _%$%e421184421811%_
                              _%$%hd421185421814%_
                              _%$%tl421186421816%_
                              _%$%e421187421819%_
                              _%$%hd421188421822%_
                              _%$%tl421189421824%_))
                         (_%__match429250429251%_
                          _%$%e421175421787%_
                          _%$%hd421176421790%_
                          _%$%tl421177421792%_
                          _%$%e421178421795%_
                          _%$%hd421179421798%_
                          _%$%tl421180421800%_
                          _%$%e421181421803%_
                          _%$%hd421182421806%_
                          _%$%tl421183421808%_
                          _%$%e421184421811%_
                          _%$%hd421185421814%_
                          _%$%tl421186421816%_
                          _%$%e421187421819%_
                          _%$%hd421188421822%_
                          _%$%tl421189421824%_))
                     (_%__match429250429251%_
                      _%$%e421175421787%_
                      _%$%hd421176421790%_
                      _%$%tl421177421792%_
                      _%$%e421178421795%_
                      _%$%hd421179421798%_
                      _%$%tl421180421800%_
                      _%$%e421181421803%_
                      _%$%hd421182421806%_
                      _%$%tl421183421808%_
                      _%$%e421184421811%_
                      _%$%hd421185421814%_
                      _%$%tl421186421816%_
                      _%$%e421187421819%_
                      _%$%hd421188421822%_
                      _%$%tl421189421824%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match429250429251%_
                                                      _%$%e421175421787%_
                                                      _%$%hd421176421790%_
                                                      _%$%tl421177421792%_
                                                      _%$%e421178421795%_
                                                      _%$%hd421179421798%_
                                                      _%$%tl421180421800%_
                                                      _%$%e421181421803%_
                                                      _%$%hd421182421806%_
                                                      _%$%tl421183421808%_
                                                      _%$%e421184421811%_
                                                      _%$%hd421185421814%_
                                                      _%$%tl421186421816%_
                                                      _%$%e421187421819%_
                                                      _%$%hd421188421822%_
                                                      _%$%tl421189421824%_))))
                                             (_%__match429250429251%_
                                              _%$%e421175421787%_
                                              _%$%hd421176421790%_
                                              _%$%tl421177421792%_
                                              _%$%e421178421795%_
                                              _%$%hd421179421798%_
                                              _%$%tl421180421800%_
                                              _%$%e421181421803%_
                                              _%$%hd421182421806%_
                                              _%$%tl421183421808%_
                                              _%$%e421184421811%_
                                              _%$%hd421185421814%_
                                              _%$%tl421186421816%_
                                              _%$%e421187421819%_
                                              _%$%hd421188421822%_
                                              _%$%tl421189421824%_)))))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%__stx429069429070%_))
                                     (let ((_%$%e421151422103%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%__stx429069429070%_))))
                                       (let ((_%$%tl421153422108%_
                                              (##cdr _%$%e421151422103%_))
                                             (_%$%hd421152422106%_
                                              (##car _%$%e421151422103%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#identifier?
                                                _%$%hd421152422106%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-eq?
                                                    '%#call
                                                    _%$%hd421152422106%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl421153422108%_))
                                                     (let ((_%$%e421154422111%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl421153422108%_))))
                                                       (let ((_%$%tl421156422116%_
                                                              (##cdr _%$%e421154422111%_))
                                                             (_%$%hd421155422114%_
                                                              (##car _%$%e421154422111%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%hd421155422114%_))
                                                             (let ((_%$%e421157422119%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%hd421155422114%_))))
                       (let ((_%$%tl421159422124%_ (##cdr _%$%e421157422119%_))
                             (_%$%hd421158422122%_
                              (##car _%$%e421157422119%_)))
                         (if (let ()
                               (##fast-call
                                gx#identifier?
                                _%$%hd421158422122%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-eq?
                                    '%#ref
                                    _%$%hd421158422122%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl421159422124%_))
                                     (let ((_%$%e421160422127%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl421159422124%_))))
                                       (let ((_%$%tl421162422132%_
                                              (##cdr _%$%e421160422127%_))
                                             (_%$%hd421161422130%_
                                              (##car _%$%e421160422127%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl421162422132%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl421156422116%_))
                                                 (let ((_%$%e421163422135%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl421156422116%_))))
                                                   (let ((_%$%tl421165422140%_
                                                          (##cdr _%$%e421163422135%_))
                                                         (_%$%hd421164422138%_
                                                          (##car _%$%e421163422135%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd421164422138%_))
                                                         (let ((_%$%e421166422143%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd421164422138%_))))
                   (let ((_%$%tl421168422148%_ (##cdr _%$%e421166422143%_))
                         (_%$%hd421167422146%_ (##car _%$%e421166422143%_)))
                     (if (let ()
                           (##fast-call gx#identifier? _%$%hd421167422146%_))
                         (if (let ()
                               (##fast-call
                                gx#stx-eq?
                                '%#ref
                                _%$%hd421167422146%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl421168422148%_))
                                 (let ((_%$%e421169422151%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl421168422148%_))))
                                   (let ((_%$%tl421171422156%_
                                          (##cdr _%$%e421169422151%_))
                                         (_%$%hd421170422154%_
                                          (##car _%$%e421169422151%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl421171422156%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl421165422140%_))
                                             (_%__kont429071429072%_
                                              _%$%hd421170422154%_
                                              _%$%hd421161422130%_)
                                             (_%__match429184429185%_
                                              _%$%e421151422103%_
                                              _%$%hd421152422106%_
                                              _%$%tl421153422108%_
                                              _%$%e421154422111%_
                                              _%$%hd421155422114%_
                                              _%$%tl421156422116%_
                                              _%$%e421157422119%_
                                              _%$%hd421158422122%_
                                              _%$%tl421159422124%_
                                              _%$%e421160422127%_
                                              _%$%hd421161422130%_
                                              _%$%tl421162422132%_
                                              _%$%e421163422135%_
                                              _%$%hd421164422138%_
                                              _%$%tl421165422140%_))
                                         (_%__match429184429185%_
                                          _%$%e421151422103%_
                                          _%$%hd421152422106%_
                                          _%$%tl421153422108%_
                                          _%$%e421154422111%_
                                          _%$%hd421155422114%_
                                          _%$%tl421156422116%_
                                          _%$%e421157422119%_
                                          _%$%hd421158422122%_
                                          _%$%tl421159422124%_
                                          _%$%e421160422127%_
                                          _%$%hd421161422130%_
                                          _%$%tl421162422132%_
                                          _%$%e421163422135%_
                                          _%$%hd421164422138%_
                                          _%$%tl421165422140%_))))
                                 (_%__match429184429185%_
                                  _%$%e421151422103%_
                                  _%$%hd421152422106%_
                                  _%$%tl421153422108%_
                                  _%$%e421154422111%_
                                  _%$%hd421155422114%_
                                  _%$%tl421156422116%_
                                  _%$%e421157422119%_
                                  _%$%hd421158422122%_
                                  _%$%tl421159422124%_
                                  _%$%e421160422127%_
                                  _%$%hd421161422130%_
                                  _%$%tl421162422132%_
                                  _%$%e421163422135%_
                                  _%$%hd421164422138%_
                                  _%$%tl421165422140%_))
                             (_%__match429184429185%_
                              _%$%e421151422103%_
                              _%$%hd421152422106%_
                              _%$%tl421153422108%_
                              _%$%e421154422111%_
                              _%$%hd421155422114%_
                              _%$%tl421156422116%_
                              _%$%e421157422119%_
                              _%$%hd421158422122%_
                              _%$%tl421159422124%_
                              _%$%e421160422127%_
                              _%$%hd421161422130%_
                              _%$%tl421162422132%_
                              _%$%e421163422135%_
                              _%$%hd421164422138%_
                              _%$%tl421165422140%_))
                         (_%__match429184429185%_
                          _%$%e421151422103%_
                          _%$%hd421152422106%_
                          _%$%tl421153422108%_
                          _%$%e421154422111%_
                          _%$%hd421155422114%_
                          _%$%tl421156422116%_
                          _%$%e421157422119%_
                          _%$%hd421158422122%_
                          _%$%tl421159422124%_
                          _%$%e421160422127%_
                          _%$%hd421161422130%_
                          _%$%tl421162422132%_
                          _%$%e421163422135%_
                          _%$%hd421164422138%_
                          _%$%tl421165422140%_))))
                 (_%__match429184429185%_
                  _%$%e421151422103%_
                  _%$%hd421152422106%_
                  _%$%tl421153422108%_
                  _%$%e421154422111%_
                  _%$%hd421155422114%_
                  _%$%tl421156422116%_
                  _%$%e421157422119%_
                  _%$%hd421158422122%_
                  _%$%tl421159422124%_
                  _%$%e421160422127%_
                  _%$%hd421161422130%_
                  _%$%tl421162422132%_
                  _%$%e421163422135%_
                  _%$%hd421164422138%_
                  _%$%tl421165422140%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont429083429084%_))
                                             (_%__kont429083429084%_))))
                                     (_%__kont429083429084%_))
                                 (_%__match429468429469%_
                                  _%$%e421151422103%_
                                  _%$%hd421152422106%_
                                  _%$%tl421153422108%_
                                  _%$%e421154422111%_
                                  _%$%hd421155422114%_
                                  _%$%tl421156422116%_
                                  _%$%e421157422119%_
                                  _%$%hd421158422122%_
                                  _%$%tl421159422124%_))
                             (_%__kont429083429084%_))))
                     (_%__kont429083429084%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont429083429084%_))
                                                 (_%__kont429083429084%_))
                                             (_%__kont429083429084%_))))
                                     (_%__kont429083429084%_))))))))))
                (_%assert-type420045%_
                 (lambda (_%id421029%_ _%t421030%_)
                   (let _%lp421032%_ ((_%rest421034%_ _%env-type420025%_))
                     (let* ((_%$%rest421035421043%_ _%rest421034%_)
                            (_%$%else421037421051%_ (lambda () '#!void))
                            (_%$%K421039421117%_
                             (lambda (_%rest421054%_ _%type-info421055%_)
                               (let* ((_%$%type-info421056421068%_
                                       _%type-info421055%_)
                                      (_%$%else421058421076%_
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (_%lp421032%_ _%rest421054%_))))
                                      (_%$%K421060421093%_
                                       (lambda (_%val421079%_
                                                _%xt421080%_
                                                _%xid421081%_)
                                         (if (let ()
                                               (##fast-call
                                                gxc#compile-free-identifier=?
                                                _%id421029%_
                                                _%xid421081%_))
                                             (if (eq? _%t421030%_ _%xt421080%_)
                                                 _%val421079%_
                                                 (if _%val421079%_
                                                     (if (and (##structure-instance-of?
                                                               _%t421030%_
                                                               'gxc#!class::t)
                                                              (##structure-instance-of?
                                                               _%xt421080%_
                                                               'gxc#!class::t))
                                                         (if (let ()
                                                               (##fast-call
                                                                gxc#!class-subclass?
                                                                _%xt421080%_
                                                                _%t421030%_))
                                                             '#t
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gxc#!type-disjoint?
                            _%xt421080%_
                            _%t421030%_))
                         '#f
                         (let ()
                           (declare (not safe))
                           (_%lp421032%_ _%rest421054%_))))
                 (if (and (memq _%t421030%_ '(pair null vector box))
                          (memq _%xt421080%_ '(pair null vector box)))
                     '#f
                     (if (and (memq _%t421030%_
                                    '(identifier
                                      stx-pair
                                      stx-null
                                      stx-vector
                                      stx-box))
                              (memq _%xt421080%_
                                    '(identifier
                                      stx-pair
                                      stx-null
                                      stx-vector
                                      stx-box)))
                         '#f
                         (let ()
                           (declare (not safe))
                           (_%lp421032%_ _%rest421054%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (and (##structure-instance-of?
                                                               _%t421030%_
                                                               'gxc#!class::t)
                                                              (##structure-instance-of?
                                                               _%xt421080%_
                                                               'gxc#!class::t)
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gxc#!class-subclass?
                         _%t421030%_
                         _%xt421080%_)))
                 '#f
                 (let () (declare (not safe)) (_%lp421032%_ _%rest421054%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (let ()
                                               (declare (not safe))
                                               (_%lp421032%_
                                                _%rest421054%_))))))
                                 (if (pair? _%$%type-info421056421068%_)
                                     (let ((_%$%hd421061421096%_
                                            (##car _%$%type-info421056421068%_))
                                           (_%$%tl421062421098%_
                                            (##cdr _%$%type-info421056421068%_)))
                                       (let ((_%xid421101%_
                                              _%$%hd421061421096%_))
                                         (if (pair? _%$%tl421062421098%_)
                                             (let ((_%$%hd421063421103%_
                                                    (##car _%$%tl421062421098%_))
                                                   (_%$%tl421064421105%_
                                                    (##cdr _%$%tl421062421098%_)))
                                               (let ((_%xt421108%_
                                                      _%$%hd421063421103%_))
                                                 (if (pair? _%$%tl421064421105%_)
                                                     (let ((_%$%hd421065421110%_
                                                            (##car _%$%tl421064421105%_))
                                                           (_%$%tl421066421112%_
                                                            (##cdr _%$%tl421064421105%_)))
                                                       (let ((_%val421115%_
                                                              _%$%hd421065421110%_))
                                                         (if (null? _%$%tl421066421112%_)
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (_%$%K421060421093%_
                        _%val421115%_
                        _%xt421108%_
                        _%xid421101%_))
                     (let () (declare (not safe)) (_%$%else421058421076%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%else421058421076%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else421058421076%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%else421058421076%_)))))))
                       (if (pair? _%$%rest421035421043%_)
                           (let ((_%$%hd421040421120%_
                                  (##car _%$%rest421035421043%_))
                                 (_%$%tl421041421122%_
                                  (##cdr _%$%rest421035421043%_)))
                             (let* ((_%type-info421125%_ _%$%hd421040421120%_)
                                    (_%rest421127%_ _%$%tl421041421122%_))
                               (declare (not safe))
                               (_%$%K421039421117%_
                                _%rest421127%_
                                _%type-info421125%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%else421037421051%_)))))))
                (_%assert-count420046%_
                 (lambda (_%id420925%_ _%sym420926%_ _%count420927%_)
                   (let _%lp420929%_ ((_%rest420931%_ _%env-type420025%_))
                     (let* ((_%$%rest420932420940%_ _%rest420931%_)
                            (_%$%else420934420948%_ (lambda () '#!void))
                            (_%$%K420936421017%_
                             (lambda (_%rest420951%_ _%type-info420952%_)
                               (let* ((_%$%type-info420953420967%_
                                       _%type-info420952%_)
                                      (_%$%else420955420975%_
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (_%lp420929%_ _%rest420951%_))))
                                      (_%$%K420957420986%_
                                       (lambda (_%val420978%_
                                                _%xcount420979%_
                                                _%xsym420980%_
                                                _%xid420981%_)
                                         (if (and (eq? _%sym420926%_
                                                       _%xsym420980%_)
                                                  (let ()
                                                    (##fast-call
                                                     gxc#compile-free-identifier=?
                                                     _%id420925%_
                                                     _%xid420981%_)))
                                             (if _%val420978%_
                                                 (fx= _%count420927%_
                                                      _%xcount420979%_)
                                                 (if (fx= _%count420927%_
                                                          _%xcount420979%_)
                                                     '#f
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%lp420929%_
                                                        _%rest420951%_))))
                                             (let ()
                                               (declare (not safe))
                                               (_%lp420929%_
                                                _%rest420951%_))))))
                                 (if (pair? _%$%type-info420953420967%_)
                                     (let ((_%$%hd420958420989%_
                                            (##car _%$%type-info420953420967%_))
                                           (_%$%tl420959420991%_
                                            (##cdr _%$%type-info420953420967%_)))
                                       (let ((_%xid420994%_
                                              _%$%hd420958420989%_))
                                         (if (pair? _%$%tl420959420991%_)
                                             (let ((_%$%hd420960420996%_
                                                    (##car _%$%tl420959420991%_))
                                                   (_%$%tl420961420998%_
                                                    (##cdr _%$%tl420959420991%_)))
                                               (let ((_%xsym421001%_
                                                      _%$%hd420960420996%_))
                                                 (if (pair? _%$%tl420961420998%_)
                                                     (let ((_%$%hd420962421003%_
                                                            (##car _%$%tl420961420998%_))
                                                           (_%$%tl420963421005%_
                                                            (##cdr _%$%tl420961420998%_)))
                                                       (let ((_%xcount421008%_
                                                              _%$%hd420962421003%_))
                                                         (if (pair? _%$%tl420963421005%_)
                                                             (let ((_%$%hd420964421010%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##car _%$%tl420963421005%_))
                           (_%$%tl420965421012%_ (##cdr _%$%tl420963421005%_)))
                       (let ((_%val421015%_ _%$%hd420964421010%_))
                         (if (null? _%$%tl420965421012%_)
                             (let ()
                               (declare (not safe))
                               (_%$%K420957420986%_
                                _%val421015%_
                                _%xcount421008%_
                                _%xsym421001%_
                                _%xid420994%_))
                             (let ()
                               (declare (not safe))
                               (_%$%else420955420975%_)))))
                     (let () (declare (not safe)) (_%$%else420955420975%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%else420955420975%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else420955420975%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%else420955420975%_)))))))
                       (if (pair? _%$%rest420932420940%_)
                           (let ((_%$%hd420937421020%_
                                  (##car _%$%rest420932420940%_))
                                 (_%$%tl420938421022%_
                                  (##cdr _%$%rest420932420940%_)))
                             (let* ((_%type-info421025%_ _%$%hd420937421020%_)
                                    (_%rest421027%_ _%$%tl420938421022%_))
                               (declare (not safe))
                               (_%$%K420936421017%_
                                _%rest421027%_
                                _%type-info421025%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%else420934420948%_)))))))
                (_%assert-eqf420047%_
                 (lambda (_%id420812%_ _%sym420813%_ _%datum420814%_)
                   (letrec ((_%eqf420816%_
                             (lambda (_%sym420920%_)
                               (let ((_%$e420922%_ _%sym420920%_))
                                 (if (eq? 'eq? _%$e420922%_)
                                     eq?
                                     (if (eq? 'eqv? _%$e420922%_)
                                         eqv?
                                         (if (eq? 'equal? _%$e420922%_)
                                             equal?
                                             (if (eq? 'free-identifier=?
                                                      _%$e420922%_)
                                                 gxc#compile-free-identifier=?
                                                 (if (eq? 'stx-eq?
                                                          _%$e420922%_)
                                                     gx#stx-eq?
                                                     (let ()
                                                       (declare (not safe))
                                                       (gxc#raise-compile-error
                                                        '"Unexpected eqf symbol"
                                                        _%body419786%_
                                                        _%sym420920%_)))))))))))
                     (let _%lp420818%_ ((_%rest420820%_ _%env-type420025%_))
                       (let* ((_%$%rest420821420829%_ _%rest420820%_)
                              (_%$%else420823420837%_ (lambda () '#!void))
                              (_%$%K420825420908%_
                               (lambda (_%rest420840%_ _%type-info420841%_)
                                 (let* ((_%$%type-info420842420856%_
                                         _%type-info420841%_)
                                        (_%$%else420844420864%_
                                         (lambda ()
                                           (let ()
                                             (declare (not safe))
                                             (_%lp420818%_ _%rest420840%_))))
                                        (_%$%K420846420877%_
                                         (lambda (_%val420867%_
                                                  _%xdatum420868%_
                                                  _%xsym420869%_
                                                  _%xid420870%_)
                                           (if (and (eq? _%sym420813%_
                                                         _%xsym420869%_)
                                                    (let ()
                                                      (##fast-call
                                                       gxc#compile-free-identifier=?
                                                       _%id420812%_
                                                       _%xid420870%_)))
                                               (let ((_%=?420872%_
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%eqf420816%_
                                                         _%sym420813%_))))
                                                 (if _%val420867%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%=?420872%_
                                                        _%datum420814%_
                                                        _%xdatum420868%_))
                                                     (if (let ()
                                                           (declare (not safe))
                                                           (_%=?420872%_
                                                            _%datum420814%_
                                                            _%xdatum420868%_))
                                                         '#f
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%lp420818%_
                                                            _%rest420840%_)))))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%lp420818%_
                                                  _%rest420840%_))))))
                                   (if (pair? _%$%type-info420842420856%_)
                                       (let ((_%$%hd420847420880%_
                                              (##car _%$%type-info420842420856%_))
                                             (_%$%tl420848420882%_
                                              (##cdr _%$%type-info420842420856%_)))
                                         (let ((_%xid420885%_
                                                _%$%hd420847420880%_))
                                           (if (pair? _%$%tl420848420882%_)
                                               (let ((_%$%hd420849420887%_
                                                      (##car _%$%tl420848420882%_))
                                                     (_%$%tl420850420889%_
                                                      (##cdr _%$%tl420848420882%_)))
                                                 (let ((_%xsym420892%_
                                                        _%$%hd420849420887%_))
                                                   (if (pair? _%$%tl420850420889%_)
                                                       (let ((_%$%hd420851420894%_
                                                              (##car _%$%tl420850420889%_))
                                                             (_%$%tl420852420896%_
                                                              (##cdr _%$%tl420850420889%_)))
                                                         (let ((_%xdatum420899%_
                                                                _%$%hd420851420894%_))
                                                           (if (pair? _%$%tl420852420896%_)
                                                               (let ((_%$%hd420853420901%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##car _%$%tl420852420896%_))
                             (_%$%tl420854420903%_
                              (##cdr _%$%tl420852420896%_)))
                         (let ((_%val420906%_ _%$%hd420853420901%_))
                           (if (null? _%$%tl420854420903%_)
                               (let ()
                                 (declare (not safe))
                                 (_%$%K420846420877%_
                                  _%val420906%_
                                  _%xdatum420899%_
                                  _%xsym420892%_
                                  _%xid420885%_))
                               (let ()
                                 (declare (not safe))
                                 (_%$%else420844420864%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%else420844420864%_)))))
               (let () (declare (not safe)) (_%$%else420844420864%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%else420844420864%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%else420844420864%_)))))))
                         (if (pair? _%$%rest420821420829%_)
                             (let ((_%$%hd420826420911%_
                                    (##car _%$%rest420821420829%_))
                                   (_%$%tl420827420913%_
                                    (##cdr _%$%rest420821420829%_)))
                               (let* ((_%type-info420916%_
                                       _%$%hd420826420911%_)
                                      (_%rest420918%_ _%$%tl420827420913%_))
                                 (declare (not safe))
                                 (_%$%K420825420908%_
                                  _%rest420918%_
                                  _%type-info420916%_)))
                             (let ()
                               (declare (not safe))
                               (_%$%else420823420837%_))))))))
                (_%bind-e__427466427467%_
                 (lambda (_%bind420715%_ _%body420716%_ _%continue420717%_)
                   (let _%lp420719%_ ((_%rest420721%_ _%bind420715%_)
                                      (_%subst420722%_ '())
                                      (_%locals420723%_ '())
                                      (_%env420724%_ _%env-bind420026%_))
                     (let* ((_%$%rest420725420733%_ _%rest420721%_)
                            (_%$%else420727420747%_
                             (lambda ()
                               (let* ((_%body420741%_
                                       (if (null? _%subst420722%_)
                                           _%body420716%_
                                           (let ()
                                             (##fast-call
                                              gxc#apply-expression-subst*__%
                                              '#f
                                              _%subst420722%_
                                              _%body420716%_))))
                                      (_%body420744%_
                                       (let ((__tmp430682
                                              (lambda ()
                                                (_%continue420717%_
                                                 _%body420741%_))))
                                         (declare (not safe))
                                         (_%do-bind!420039%_
                                          _%env420724%_
                                          __tmp430682))))
                                 (if (null? _%locals420723%_)
                                     _%body420744%_
                                     (cons '%#let-values
                                           (cons _%locals420723%_
                                                 (cons _%body420744%_
                                                       '())))))))
                            (_%$%K420729420788%_
                             (lambda (_%rest420750%_ _%bind420751%_)
                               (let* ((_%$%bind420752420759%_ _%bind420751%_)
                                      (_%$%E420754420762%_
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (error '"No clause matching"
                                                  _%$%bind420752420759%_
                                                  '([id . expr])))
                                         '#!void))
                                      (_%$%K420755420776%_
                                       (lambda (_%expr420765%_ _%id420766%_)
                                         (let* ((_%sexpr420768%_
                                                 (gxc#apply-generate-runtime-repr
                                                  _%expr420765%_))
                                                (_%$e420770%_
                                                 (let ()
                                                   (##fast-call
                                                    aget__0
                                                    _%sexpr420768%_
                                                    _%env-bind420026%_))))
                                           (if _%$e420770%_
                                               (let* ((_%xid420773%_
                                                       _%$e420770%_)
                                                      (__tmp430683
                                                       (cons (cons _%id420766%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%xid420773%_)
                     _%subst420722%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%lp420719%_
                                                  _%rest420750%_
                                                  __tmp430683
                                                  _%locals420723%_
                                                  _%env420724%_))
                                               (let ((__tmp430685
                                                      (cons (cons (cons _%id420766%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '())
                          (cons _%expr420765%_ '()))
                    _%locals420723%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (__tmp430684
                                                      (cons (cons _%sexpr420768%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%id420766%_)
                    _%env420724%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%lp420719%_
                                                  _%rest420750%_
                                                  _%subst420722%_
                                                  __tmp430685
                                                  __tmp430684)))))))
                                 (if (pair? _%$%bind420752420759%_)
                                     (let ((_%$%hd420756420779%_
                                            (##car _%$%bind420752420759%_))
                                           (_%$%tl420757420781%_
                                            (##cdr _%$%bind420752420759%_)))
                                       (let* ((_%id420784%_
                                               _%$%hd420756420779%_)
                                              (_%expr420786%_
                                               _%$%tl420757420781%_))
                                         (declare (not safe))
                                         (_%$%K420755420776%_
                                          _%expr420786%_
                                          _%id420784%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E420754420762%_)))))))
                       (if (pair? _%$%rest420725420733%_)
                           (let ((_%$%hd420730420791%_
                                  (##car _%$%rest420725420733%_))
                                 (_%$%tl420731420793%_
                                  (##cdr _%$%rest420725420733%_)))
                             (let* ((_%bind420796%_ _%$%hd420730420791%_)
                                    (_%rest420798%_ _%$%tl420731420793%_))
                               (declare (not safe))
                               (_%$%K420729420788%_
                                _%rest420798%_
                                _%bind420796%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%else420727420747%_)))))))
                (_%bind-e__0__427468427469%_
                 (lambda (_%bind420803%_ _%body420804%_)
                   (let ((_%continue420806%_ _%optimize-e420041%_))
                     (declare (not safe))
                     (_%bind-e__427466427467%_
                      _%bind420803%_
                      _%body420804%_
                      _%continue420806%_))))
                (_%bind-e420048%_
                 (lambda (_g430686_
                          _g430687_
                          #!optional
                          (_g430688_ '#!missing-argument))
                   (cond ((##eq? _g430688_ '#!missing-argument)
                          ((lambda (_%bind420803%_ _%body420804%_)
                             (let ()
                               (declare (not safe))
                               (_%bind-e__0__427468427469%_
                                _%bind420803%_
                                _%body420804%_)))
                           _g430686_
                           _g430687_))
                         (else
                          ((lambda (_%bind420808%_
                                    _%body420809%_
                                    _%continue420810%_)
                             (let ()
                               (declare (not safe))
                               (_%bind-e__427466427467%_
                                _%bind420808%_
                                _%body420809%_
                                _%continue420810%_)))
                           _g430686_
                           _g430687_
                           _g430688_)))))
                (_%lookup-block420049%_
                 (lambda (_%id420712%_)
                   (if (pair? _%block-index420028%_)
                       (let ((__tmp430689
                              (let ()
                                (##fast-call
                                 gxc#identifier-symbol
                                 _%id420712%_))))
                         (##fast-call
                          agetq__0
                          __tmp430689
                          _%block-index420028%_))
                       '#f)))
                (_%inline-block420050%_
                 (lambda (_%block420504%_ _%args420505%_)
                   (let* ((_%kont420507%_ (caddr _%block420504%_))
                          (_%$%g420509420535%_
                           (lambda (_%$%g420510420532%_)
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g420510420532%_))))
                          (_%$%g420508420709%_
                           (lambda (_%$%g420510420538%_)
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%g420510420538%_))
                                 (let ((_%$%e420513420540%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%g420510420538%_))))
                                   (let ((_%$%hd420514420543%_
                                          (##car _%$%e420513420540%_))
                                         (_%$%tl420515420545%_
                                          (##cdr _%$%e420513420540%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#identifier?
                                            _%$%hd420514420543%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-eq?
                                                '%#lambda
                                                _%$%hd420514420543%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl420515420545%_))
                                                 (let ((_%$%e420516420548%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl420515420545%_))))
                                                   (let ((_%$%hd420517420551%_
                                                          (##car _%$%e420516420548%_))
                                                         (_%$%tl420518420553%_
                                                          (##cdr _%$%e420516420548%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair/null?
                                                            _%$%hd420517420551%_))
                                                         (let ((_g430690_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#syntax-split-splice
                           _%$%hd420517420551%_
                           '0))))
                   (begin
                     #!void
                     (let ((_%$%target420519420556%_
                            (##values-ref _g430690_ 0))
                           (_%$%tl420521420558%_ (##values-ref _g430690_ 1)))
                       (if (let ()
                             (##fast-call gx#stx-null? _%$%tl420521420558%_))
                           (letrec ((_%$%loop420522420561%_
                                     (lambda (_%$%hd420520420564%_
                                              _%$%id420526420566%_)
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%hd420520420564%_))
                                           (let ((_%$%e420523420568%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%hd420520420564%_))))
                                             (let ((_%$%lp-hd420524420571%_
                                                    (##car _%$%e420523420568%_))
                                                   (_%$%lp-tl420525420573%_
                                                    (##cdr _%$%e420523420568%_)))
                                               (let ((__tmp430691
                                                      (cons _%$%lp-hd420524420571%_
                                                            _%$%id420526420566%_)))
                                                 (declare (not safe))
                                                 (_%$%loop420522420561%_
                                                  _%$%lp-tl420525420573%_
                                                  __tmp430691))))
                                           (let ((_%$%id420527420576%_
                                                  (reverse _%$%id420526420566%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl420518420553%_))
                                                 (let ((_%$%e420528420578%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl420518420553%_))))
                                                   (let ((_%$%hd420529420581%_
                                                          (##car _%$%e420528420578%_))
                                                         (_%$%tl420530420583%_
                                                          (##cdr _%$%e420528420578%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl420530420583%_))
                                                         (if (null? (let ((__tmp430692
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   (lambda (_%$%g420606420609%_
                                            _%$%g420607420611%_)
                                     (cons _%$%g420606420609%_
                                           _%$%g420607420611%_))))
                              (##fast-call
                               foldr__0
                               __tmp430692
                               '()
                               _%$%id420527420576%_)))
                     _%$%hd420529420581%_
                     (let ((_%cached420646%_
                            (let* ((_%h420620%_ _%inline-cache420029%_)
                                   (_%key420623%_ _%block420504%_)
                                   (_%key420644%_
                                    (let ((_%owner420636%_ _%h420620%_)
                                          (_%candidate420638%_ _%key420623%_))
                                      _%candidate420638%_)))
                              (##fast-call
                               __hash-get
                               _%h420620%_
                               _%key420644%_))))
                       (if (and _%cached420646%_
                                (let ((__tmp430693 (car _%cached420646%_)))
                                  (##fast-call
                                   andmap__1
                                   eq?
                                   __tmp430693
                                   _%args420505%_)))
                           (cdr _%cached420646%_)
                           (let* ((_%subst420655%_
                                   (map cons
                                        (let ((__tmp430694
                                               (lambda (_%$%g420647420650%_
                                                        _%$%g420648420652%_)
                                                 (cons _%$%g420647420650%_
                                                       _%$%g420648420652%_))))
                                          (##fast-call
                                           foldr__0
                                           __tmp430694
                                           '()
                                           _%$%id420527420576%_))
                                        _%args420505%_))
                                  (_%body420657%_
                                   (let ()
                                     (##fast-call
                                      gxc#apply-expression-subst*__%
                                      '#f
                                      _%subst420655%_
                                      _%$%hd420529420581%_))))
                             (let* ((_%h420669%_ _%inline-cache420029%_)
                                    (_%key420672%_ _%block420504%_)
                                    (_%value420675%_
                                     (cons _%args420505%_ _%body420657%_))
                                    (_%key420697%_
                                     (let ((_%owner420689%_ _%h420669%_)
                                           (_%candidate420691%_ _%key420672%_))
                                       _%candidate420691%_))
                                    (_%value420707%_
                                     (let ((_%owner420699%_ _%h420669%_)
                                           (_%candidate420701%_
                                            _%value420675%_))
                                       _%candidate420701%_)))
                               (##fast-call
                                __hash-put!
                                _%h420669%_
                                _%key420697%_
                                _%value420707%_))
                             _%body420657%_))))
                 (let ()
                   (declare (not safe))
                   (_%$%g420509420535%_ _%$%g420510420538%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g420509420535%_
                                                    _%$%g420510420538%_))))))))
                             (let ()
                               (declare (not safe))
                               (_%$%loop420522420561%_
                                _%$%target420519420556%_
                                '())))
                           (let ()
                             (declare (not safe))
                             (_%$%g420509420535%_ _%$%g420510420538%_))))))
                 (let ()
                   (declare (not safe))
                   (_%$%g420509420535%_ _%$%g420510420538%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g420509420535%_
                                                    _%$%g420510420538%_)))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g420509420535%_
                                                _%$%g420510420538%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g420509420535%_
                                            _%$%g420510420538%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g420509420535%_
                                    _%$%g420510420538%_))))))
                     (declare (not safe))
                     (_%$%g420508420709%_ _%kont420507%_))))
                (_%nonlinear-block?420051%_
                 (lambda (_%block420055%_)
                   (letrec ((_%nonlinear-expr?420057%_
                             (lambda (_%expr420163%_)
                               (let* ((_%__stx429539429540%_ _%expr420163%_)
                                      (_%$%g420169420235%_
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx429539429540%_)))))
                                 (let ((_%__kont429541429542%_ (lambda () '#t))
                                       (_%__kont429543429544%_
                                        (lambda (_%$%g420174420434%_)
                                          (let* ((_%__stx429521429522%_
                                                  _%$%g420174420434%_)
                                                 (_%$%g420452420461%_
                                                  (lambda ()
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%__stx429521429522%_)))))
                                            (let ((_%__kont429523429524%_
                                                   (lambda () '#f))
                                                  (_%__kont429525429526%_
                                                   (lambda () '#t)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%__stx429521429522%_))
                                                  (let ((_%$%e420454420473%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%__stx429521429522%_))))
                                                    (let ((_%$%tl420456420478%_
                                                           (##cdr _%$%e420454420473%_))
                                                          (_%$%hd420455420476%_
                                                           (##car _%$%e420454420473%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#identifier?
                                                             _%$%hd420455420476%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-eq?
                         '%#call
                         _%$%hd420455420476%_))
                      (_%__kont429523429524%_)
                      (_%__kont429525429526%_))
                  (_%__kont429525429526%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont429525429526%_))))))
                                       (_%__kont429547429548%_
                                        (lambda (_%$%g420206420332%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%nonlinear-expr?420057%_
                                             _%$%g420206420332%_))))
                                       (_%__kont429549429550%_
                                        (lambda (_%$%g420216420279%_
                                                 _%$%g420217420280%_
                                                 _%$%g420218420281%_)
                                          (let ((_%$e420300%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%nonlinear-expr?420057%_
                                                    _%$%g420217420280%_))))
                                            (if _%$e420300%_
                                                _%$e420300%_
                                                (let ()
                                                  (declare (not safe))
                                                  (_%nonlinear-expr?420057%_
                                                   _%$%g420216420279%_))))))
                                       (_%__kont429551429552%_
                                        (lambda () '#f)))
                                   (let* ((_%__match429618429619%_
                                           (lambda (_%$%e420219420247%_
                                                    _%$%hd420220420250%_
                                                    _%$%tl420221420252%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-eq?
                                                    '%#if
                                                    _%$%hd420220420250%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl420221420252%_))
                                                     (let ((_%$%e420222420255%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl420221420252%_))))
                                                       (let ((_%$%tl420224420260%_
                                                              (##cdr _%$%e420222420255%_))
                                                             (_%$%hd420223420258%_
                                                              (##car _%$%e420222420255%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl420224420260%_))
                                                             (let ((_%$%e420225420263%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl420224420260%_))))
                       (let ((_%$%tl420227420268%_ (##cdr _%$%e420225420263%_))
                             (_%$%hd420226420266%_
                              (##car _%$%e420225420263%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl420227420268%_))
                             (let ((_%$%e420228420271%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl420227420268%_))))
                               (let ((_%$%tl420230420276%_
                                      (##cdr _%$%e420228420271%_))
                                     (_%$%hd420229420274%_
                                      (##car _%$%e420228420271%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl420230420276%_))
                                     (_%__kont429549429550%_
                                      _%$%hd420229420274%_
                                      _%$%hd420226420266%_
                                      _%$%hd420223420258%_)
                                     (_%__kont429551429552%_))))
                             (_%__kont429551429552%_))))
                     (_%__kont429551429552%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont429551429552%_))
                                                 (_%__kont429551429552%_))))
                                          (_%__match429602429603%_
                                           (lambda (_%$%e420207420308%_
                                                    _%$%hd420208420311%_
                                                    _%$%tl420209420313%_
                                                    _%$%e420210420316%_
                                                    _%$%hd420211420319%_
                                                    _%$%tl420212420321%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl420212420321%_))
                                                 (let ((_%$%e420213420324%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl420212420321%_))))
                                                   (let ((_%$%tl420215420329%_
                                                          (##cdr _%$%e420213420324%_))
                                                         (_%$%hd420214420327%_
                                                          (##car _%$%e420213420324%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl420215420329%_))
                                                         (_%__kont429547429548%_
                                                          _%$%hd420214420327%_)
                                                         (_%__kont429551429552%_))))
                                                 (_%__kont429551429552%_))))
                                          (_%__match429586429587%_
                                           (lambda (_%$%e420175420350%_
                                                    _%$%hd420176420353%_
                                                    _%$%tl420177420355%_
                                                    _%$%e420178420358%_
                                                    _%$%hd420179420361%_
                                                    _%$%tl420180420363%_
                                                    _%__splice429545429546%_
                                                    _%$%target420181420366%_
                                                    _%$%tl420183420368%_)
                                             (letrec ((_%$%loop420184420371%_
                                                       (lambda (_%$%hd420182420374%_)
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%hd420182420374%_))
                                                             (let ((_%$%e420185420377%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%hd420182420374%_))))
                       (let ((_%$%lp-tl420187420382%_
                              (##cdr _%$%e420185420377%_))
                             (_%$%lp-hd420186420380%_
                              (##car _%$%e420185420377%_)))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair?
                                _%$%lp-hd420186420380%_))
                             (let ((_%$%e420188420385%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%lp-hd420186420380%_))))
                               (let ((_%$%tl420190420390%_
                                      (##cdr _%$%e420188420385%_))
                                     (_%$%hd420189420388%_
                                      (##car _%$%e420188420385%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%hd420189420388%_))
                                     (let ((_%$%e420191420393%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%hd420189420388%_))))
                                       (let ((_%$%tl420193420398%_
                                              (##cdr _%$%e420191420393%_))
                                             (_%$%hd420192420396%_
                                              (##car _%$%e420191420393%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl420193420398%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl420190420390%_))
                                                 (let ((_%$%e420194420401%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl420190420390%_))))
                                                   (let ((_%$%tl420196420406%_
                                                          (##cdr _%$%e420194420401%_))
                                                         (_%$%hd420195420404%_
                                                          (##car _%$%e420194420401%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd420195420404%_))
                                                         (let ((_%$%e420197420409%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd420195420404%_))))
                   (let ((_%$%tl420199420414%_ (##cdr _%$%e420197420409%_))
                         (_%$%hd420198420412%_ (##car _%$%e420197420409%_)))
                     (if (let ()
                           (##fast-call gx#identifier? _%$%hd420198420412%_))
                         (if (let ()
                               (##fast-call
                                gx#stx-eq?
                                '%#ref
                                _%$%hd420198420412%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl420199420414%_))
                                 (let ((_%$%e420200420417%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl420199420414%_))))
                                   (let ((_%$%tl420202420422%_
                                          (##cdr _%$%e420200420417%_))
                                         (_%$%hd420201420420%_
                                          (##car _%$%e420200420417%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl420202420422%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl420196420406%_))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%loop420184420371%_
                                                _%$%lp-tl420187420382%_))
                                             (_%__match429602429603%_
                                              _%$%e420175420350%_
                                              _%$%hd420176420353%_
                                              _%$%tl420177420355%_
                                              _%$%e420178420358%_
                                              _%$%hd420179420361%_
                                              _%$%tl420180420363%_))
                                         (_%__match429602429603%_
                                          _%$%e420175420350%_
                                          _%$%hd420176420353%_
                                          _%$%tl420177420355%_
                                          _%$%e420178420358%_
                                          _%$%hd420179420361%_
                                          _%$%tl420180420363%_))))
                                 (_%__match429602429603%_
                                  _%$%e420175420350%_
                                  _%$%hd420176420353%_
                                  _%$%tl420177420355%_
                                  _%$%e420178420358%_
                                  _%$%hd420179420361%_
                                  _%$%tl420180420363%_))
                             (_%__match429602429603%_
                              _%$%e420175420350%_
                              _%$%hd420176420353%_
                              _%$%tl420177420355%_
                              _%$%e420178420358%_
                              _%$%hd420179420361%_
                              _%$%tl420180420363%_))
                         (_%__match429602429603%_
                          _%$%e420175420350%_
                          _%$%hd420176420353%_
                          _%$%tl420177420355%_
                          _%$%e420178420358%_
                          _%$%hd420179420361%_
                          _%$%tl420180420363%_))))
                 (_%__match429602429603%_
                  _%$%e420175420350%_
                  _%$%hd420176420353%_
                  _%$%tl420177420355%_
                  _%$%e420178420358%_
                  _%$%hd420179420361%_
                  _%$%tl420180420363%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__match429602429603%_
                                                  _%$%e420175420350%_
                                                  _%$%hd420176420353%_
                                                  _%$%tl420177420355%_
                                                  _%$%e420178420358%_
                                                  _%$%hd420179420361%_
                                                  _%$%tl420180420363%_))
                                             (_%__match429602429603%_
                                              _%$%e420175420350%_
                                              _%$%hd420176420353%_
                                              _%$%tl420177420355%_
                                              _%$%e420178420358%_
                                              _%$%hd420179420361%_
                                              _%$%tl420180420363%_))))
                                     (_%__match429602429603%_
                                      _%$%e420175420350%_
                                      _%$%hd420176420353%_
                                      _%$%tl420177420355%_
                                      _%$%e420178420358%_
                                      _%$%hd420179420361%_
                                      _%$%tl420180420363%_))))
                             (_%__match429602429603%_
                              _%$%e420175420350%_
                              _%$%hd420176420353%_
                              _%$%tl420177420355%_
                              _%$%e420178420358%_
                              _%$%hd420179420361%_
                              _%$%tl420180420363%_))))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%tl420180420363%_))
                         (let ((_%$%e420203420426%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl420180420363%_))))
                           (let ((_%$%tl420205420431%_
                                  (##cdr _%$%e420203420426%_))
                                 (_%$%hd420204420429%_
                                  (##car _%$%e420203420426%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl420205420431%_))
                                 (_%__kont429543429544%_ _%$%hd420204420429%_)
                                 (_%__kont429551429552%_))))
                         (_%__kont429551429552%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%loop420184420371%_
                                                  _%$%target420181420366%_)))))
                                          (_%__match429570429571%_
                                           (lambda (_%$%e420175420350%_
                                                    _%$%hd420176420353%_
                                                    _%$%tl420177420355%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-eq?
                                                    '%#let-values
                                                    _%$%hd420176420353%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl420177420355%_))
                                                     (let ((_%$%e420178420358%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl420177420355%_))))
                                                       (let ((_%$%tl420180420363%_
                                                              (##cdr _%$%e420178420358%_))
                                                             (_%$%hd420179420361%_
                                                              (##car _%$%e420178420358%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair/null?
                                                                _%$%hd420179420361%_))
                                                             (let ((_%__splice429545429546%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call
                               gx#syntax-split-splice->vector
                               _%$%hd420179420361%_
                               '0))))
                       (let ((_%$%tl420183420368%_
                              (##vector-ref _%__splice429545429546%_ '1))
                             (_%$%target420181420366%_
                              (##vector-ref _%__splice429545429546%_ '0)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl420183420368%_))
                             (_%__match429586429587%_
                              _%$%e420175420350%_
                              _%$%hd420176420353%_
                              _%$%tl420177420355%_
                              _%$%e420178420358%_
                              _%$%hd420179420361%_
                              _%$%tl420180420363%_
                              _%__splice429545429546%_
                              _%$%target420181420366%_
                              _%$%tl420183420368%_)
                             (_%__match429602429603%_
                              _%$%e420175420350%_
                              _%$%hd420176420353%_
                              _%$%tl420177420355%_
                              _%$%e420178420358%_
                              _%$%hd420179420361%_
                              _%$%tl420180420363%_))))
                     (_%__match429602429603%_
                      _%$%e420175420350%_
                      _%$%hd420176420353%_
                      _%$%tl420177420355%_
                      _%$%e420178420358%_
                      _%$%hd420179420361%_
                      _%$%tl420180420363%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont429551429552%_))
                                                 (_%__match429618429619%_
                                                  _%$%e420175420350%_
                                                  _%$%hd420176420353%_
                                                  _%$%tl420177420355%_)))))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%__stx429539429540%_))
                                         (let ((_%$%e420171420491%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%__stx429539429540%_))))
                                           (let ((_%$%tl420173420496%_
                                                  (##cdr _%$%e420171420491%_))
                                                 (_%$%hd420172420494%_
                                                  (##car _%$%e420171420491%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#identifier?
                                                    _%$%hd420172420494%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-eq?
                                                        '%#letrec-values
                                                        _%$%hd420172420494%_))
                                                     (_%__kont429541429542%_)
                                                     (_%__match429570429571%_
                                                      _%$%e420171420491%_
                                                      _%$%hd420172420494%_
                                                      _%$%tl420173420496%_))
                                                 (_%__kont429551429552%_))))
                                         (_%__kont429551429552%_))))))))
                     (let* ((_%kont420059%_ (caddr _%block420055%_))
                            (_%$%g420061420087%_
                             (lambda (_%$%g420062420084%_)
                               (let ()
                                 (declare (not safe))
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%$%g420062420084%_))))
                            (_%$%g420060420160%_
                             (lambda (_%$%g420062420090%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%g420062420090%_))
                                   (let ((_%$%e420065420092%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%g420062420090%_))))
                                     (let ((_%$%hd420066420095%_
                                            (##car _%$%e420065420092%_))
                                           (_%$%tl420067420097%_
                                            (##cdr _%$%e420065420092%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#identifier?
                                              _%$%hd420066420095%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-eq?
                                                  '%#lambda
                                                  _%$%hd420066420095%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl420067420097%_))
                                                   (let ((_%$%e420068420100%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl420067420097%_))))
                                                     (let ((_%$%hd420069420103%_
                                                            (##car _%$%e420068420100%_))
                                                           (_%$%tl420070420105%_
                                                            (##cdr _%$%e420068420100%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair/null?
                                                              _%$%hd420069420103%_))
                                                           (let ((_g430695_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call
                             gx#syntax-split-splice
                             _%$%hd420069420103%_
                             '0))))
                     (begin
                       #!void
                       (let ((_%$%target420071420108%_
                              (##values-ref _g430695_ 0))
                             (_%$%tl420073420110%_ (##values-ref _g430695_ 1)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl420073420110%_))
                             (letrec ((_%$%loop420074420113%_
                                       (lambda (_%$%hd420072420116%_
                                                _%$%id420078420118%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd420072420116%_))
                                             (let ((_%$%e420075420120%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd420072420116%_))))
                                               (let ((_%$%lp-hd420076420123%_
                                                      (##car _%$%e420075420120%_))
                                                     (_%$%lp-tl420077420125%_
                                                      (##cdr _%$%e420075420120%_)))
                                                 (let ((__tmp430696
                                                        (cons _%$%lp-hd420076420123%_
                                                              _%$%id420078420118%_)))
                                                   (declare (not safe))
                                                   (_%$%loop420074420113%_
                                                    _%$%lp-tl420077420125%_
                                                    __tmp430696))))
                                             (let ((_%$%id420079420128%_
                                                    (reverse _%$%id420078420118%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl420070420105%_))
                                                   (let ((_%$%e420080420130%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl420070420105%_))))
                                                     (let ((_%$%hd420081420133%_
                                                            (##car _%$%e420080420130%_))
                                                           (_%$%tl420082420135%_
                                                            (##cdr _%$%e420080420130%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl420082420135%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%nonlinear-expr?420057%_
                                                              _%$%hd420081420133%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%g420061420087%_
                                                              _%$%g420062420090%_)))))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g420061420087%_
                                                      _%$%g420062420090%_))))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%loop420074420113%_
                                  _%$%target420071420108%_
                                  '())))
                             (let ()
                               (declare (not safe))
                               (_%$%g420061420087%_ _%$%g420062420090%_))))))
                   (let ()
                     (declare (not safe))
                     (_%$%g420061420087%_ _%$%g420062420090%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g420061420087%_
                                                      _%$%g420062420090%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g420061420087%_
                                                  _%$%g420062420090%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g420061420087%_
                                              _%$%g420062420090%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g420061420087%_
                                      _%$%g420062420090%_))))))
                       (declare (not safe))
                       (_%$%g420060420160%_ _%kont420059%_))))))
        (let ((__tmp430697
               (lambda ()
                 (let ((__tmp430698
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (_%optimize-e420041%_ _%body419786%_)))))
                   (declare (not safe))
                   (_%do-bind420037%_ _%bind419788%_ __tmp430698)))))
          (declare (not safe))
          (_%do-assert420030%_ _%assert419787%_ __tmp430697)))))
  (define gxc#optimize-match-prune-blocks
    (lambda (_%blocks419627%_ _%konts419628%_)
      (letrec* ((_%rtab419630%_
                 (let () (declare (not safe)) (make-hash-table-eq))))
        (for-each
         (lambda (_%block419634%_)
           (let* ((_%stx419636%_ (caddr _%block419634%_))
                  (_%table419639%_ _%rtab419630%_)
                  (_%table419643%_ _%table419639%_))
             (##fast-call
              gxc#__apply-collect-runtime-refs__%
              '#f
              _%table419643%_
              _%stx419636%_)))
         _%konts419628%_)
        (let _%lp419651%_ ((_%rest419653%_ _%blocks419627%_) (_%r419654%_ '()))
          (let* ((_%$%rest419655419663%_ _%rest419653%_)
                 (_%$%else419657419671%_ (lambda () (reverse _%r419654%_)))
                 (_%$%K419659419774%_
                  (lambda (_%rest419674%_ _%block419675%_)
                    (let* ((_%$%block419676419687%_ _%block419675%_)
                           (_%$%E419678419691%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (error '"No clause matching"
                                       _%$%block419676419687%_
                                       '([name type kont . _])))
                              '#!void))
                           (_%$%K419679419752%_
                            (lambda (_%kont419694%_
                                     _%type419695%_
                                     _%name419696%_)
                              (if (let* ((_%h419712%_ _%rtab419630%_)
                                         (_%key419715%_
                                          (let ()
                                            (##fast-call
                                             gxc#identifier-symbol
                                             _%name419696%_)))
                                         (_%key419736%_
                                          (let ((_%owner419728%_ _%h419712%_)
                                                (_%candidate419730%_
                                                 _%key419715%_))
                                            _%candidate419730%_)))
                                    (##fast-call
                                     __hash-get
                                     _%h419712%_
                                     _%key419736%_))
                                  (begin
                                    (let* ((_%stx419738%_ _%kont419694%_)
                                           (_%table419741%_ _%rtab419630%_)
                                           (_%table419745%_ _%table419741%_))
                                      (##fast-call
                                       gxc#__apply-collect-runtime-refs__%
                                       '#f
                                       _%table419745%_
                                       _%stx419738%_))
                                    (let ((__tmp430699
                                           (cons _%block419675%_ _%r419654%_)))
                                      (declare (not safe))
                                      (_%lp419651%_
                                       _%rest419674%_
                                       __tmp430699)))
                                  (let ()
                                    (declare (not safe))
                                    (_%lp419651%_
                                     _%rest419674%_
                                     _%r419654%_))))))
                      (if (pair? _%$%block419676419687%_)
                          (let ((_%$%hd419680419755%_
                                 (##car _%$%block419676419687%_))
                                (_%$%tl419681419757%_
                                 (##cdr _%$%block419676419687%_)))
                            (let ((_%name419760%_ _%$%hd419680419755%_))
                              (if (pair? _%$%tl419681419757%_)
                                  (let ((_%$%hd419682419762%_
                                         (##car _%$%tl419681419757%_))
                                        (_%$%tl419683419764%_
                                         (##cdr _%$%tl419681419757%_)))
                                    (let ((_%type419767%_
                                           _%$%hd419682419762%_))
                                      (if (pair? _%$%tl419683419764%_)
                                          (let* ((_%$%hd419684419769%_
                                                  (##car _%$%tl419683419764%_))
                                                 (_%kont419772%_
                                                  _%$%hd419684419769%_))
                                            (declare (not safe))
                                            (_%$%K419679419752%_
                                             _%kont419772%_
                                             _%type419767%_
                                             _%name419760%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%E419678419691%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E419678419691%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%E419678419691%_)))))))
            (if (pair? _%$%rest419655419663%_)
                (let ((_%$%hd419660419777%_ (##car _%$%rest419655419663%_))
                      (_%$%tl419661419779%_ (##cdr _%$%rest419655419663%_)))
                  (let* ((_%block419782%_ _%$%hd419660419777%_)
                         (_%rest419784%_ _%$%tl419661419779%_))
                    (declare (not safe))
                    (_%$%K419659419774%_ _%rest419784%_ _%block419782%_)))
                (let () (declare (not safe)) (_%$%else419657419671%_))))))))
  (define gxc#optimize-match-fuse-restart-blocks
    (lambda (_%blocks419497%_ _%konts419498%_)
      (let* ((_%$%blocks419499419515%_ _%blocks419497%_)
             (_%$%else419501419523%_ (lambda () _%blocks419497%_))
             (_%$%K419503419595%_
              (lambda (_%rest419526%_ _%kont419527%_ _%name419528%_)
                (letrec* ((_%rtab419530%_
                           (let () (declare (not safe)) (make-hash-table-eq))))
                  (for-each
                   (lambda (_%block419538%_)
                     (let* ((_%stx419540%_ (caddr _%block419538%_))
                            (_%table419543%_ _%rtab419530%_)
                            (_%table419547%_ _%table419543%_))
                       (##fast-call
                        gxc#__apply-collect-runtime-refs__%
                        '#f
                        _%table419547%_
                        _%stx419540%_)))
                   _%konts419498%_)
                  (if (fx= (let* ((_%h419562%_ _%rtab419530%_)
                                  (_%key419565%_
                                   (let ()
                                     (##fast-call
                                      gxc#identifier-symbol
                                      _%name419528%_)))
                                  (_%key419586%_
                                   (let ((_%owner419578%_ _%h419562%_)
                                         (_%candidate419580%_ _%key419565%_))
                                     _%candidate419580%_)))
                             (##fast-call
                              __hash-ref__case0
                              _%h419562%_
                              _%key419586%_))
                           '1)
                      (let* ((_%rblock419590%_
                              (let ((__tmp430700
                                     (lambda (_%block419588%_)
                                       (let ((__tmp430702
                                              (cons _%name419528%_ '()))
                                             (__tmp430701
                                              (caddr _%block419588%_)))
                                         (##fast-call
                                          gxc#apply-find-var-refs__%
                                          '#f
                                          __tmp430702
                                          __tmp430701)))))
                                (##fast-call
                                 find
                                 __tmp430700
                                 _%konts419498%_)))
                             (_%assert419592%_
                              (gxc#optimize-match-assert-restart
                               _%rblock419590%_
                               _%name419528%_)))
                        (cons (cons _%name419528%_
                                    (cons 'restart:
                                          (cons _%kont419527%_
                                                (cons _%assert419592%_ '()))))
                              _%rest419526%_))
                      _%blocks419497%_)))))
        (if (pair? _%$%blocks419499419515%_)
            (let ((_%$%hd419504419598%_ (##car _%$%blocks419499419515%_))
                  (_%$%tl419505419600%_ (##cdr _%$%blocks419499419515%_)))
              (if (pair? _%$%hd419504419598%_)
                  (let ((_%$%hd419506419603%_ (##car _%$%hd419504419598%_))
                        (_%$%tl419507419605%_ (##cdr _%$%hd419504419598%_)))
                    (let ((_%name419608%_ _%$%hd419506419603%_))
                      (if (pair? _%$%tl419507419605%_)
                          (let ((_%$%hd419508419610%_
                                 (##car _%$%tl419507419605%_))
                                (_%$%tl419509419612%_
                                 (##cdr _%$%tl419507419605%_)))
                            (if (##eq? _%$%hd419508419610%_ 'restart:)
                                (if (pair? _%$%tl419509419612%_)
                                    (let ((_%$%hd419510419615%_
                                           (##car _%$%tl419509419612%_))
                                          (_%$%tl419511419617%_
                                           (##cdr _%$%tl419509419612%_)))
                                      (let ((_%kont419620%_
                                             _%$%hd419510419615%_))
                                        (if (pair? _%$%tl419511419617%_)
                                            (let ((_%$%tl419513419622%_
                                                   (##cdr _%$%tl419511419617%_)))
                                              (if (null? _%$%tl419513419622%_)
                                                  (let ((_%rest419625%_
                                                         _%$%tl419505419600%_))
                                                    (declare (not safe))
                                                    (_%$%K419503419595%_
                                                     _%rest419625%_
                                                     _%kont419620%_
                                                     _%name419608%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else419501419523%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else419501419523%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else419501419523%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else419501419523%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%else419501419523%_)))))
                  (let () (declare (not safe)) (_%$%else419501419523%_))))
            (let () (declare (not safe)) (_%$%else419501419523%_))))))
  (define gxc#optimize-match-assert-restart
    (lambda (_%block418899%_ _%name418900%_)
      (letrec ((_%assert-restart418902%_
                (lambda (_%expr419056%_ _%assert419057%_)
                  (let* ((_%__stx429643429644%_ _%expr419056%_)
                         (_%$%g419063419160%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx429643429644%_)))))
                    (let ((_%__kont429645429646%_
                           (lambda (_%$%g419065419472%_
                                    _%$%g419066419473%_
                                    _%$%g419067419474%_)
                             (let ((_%$e419491%_
                                    (let ((__tmp430703
                                           (cons (cons _%$%g419067419474%_ '#t)
                                                 _%assert419057%_)))
                                      (declare (not safe))
                                      (_%assert-restart418902%_
                                       _%$%g419066419473%_
                                       __tmp430703))))
                               (if _%$e419491%_
                                   _%$e419491%_
                                   (let ((__tmp430704
                                          (cons (cons _%$%g419067419474%_ '#f)
                                                _%assert419057%_)))
                                     (declare (not safe))
                                     (_%assert-restart418902%_
                                      _%$%g419065419472%_
                                      __tmp430704))))))
                          (_%__kont429647429648%_
                           (lambda (_%$%g419080419420%_)
                             (if (let ()
                                   (##fast-call
                                    gxc#compile-free-identifier=?
                                    _%$%g419080419420%_
                                    _%name418900%_))
                                 _%assert419057%_
                                 '#f)))
                          (_%__kont429649429650%_
                           (lambda (_%$%g419093419370%_)
                             (let ()
                               (declare (not safe))
                               (_%assert-restart418902%_
                                _%$%g419093419370%_
                                _%assert419057%_))))
                          (_%__kont429651429652%_
                           (lambda (_%$%g419103419296%_
                                    _%$%g419104419297%_
                                    _%$%g419105419298%_
                                    _%$%g419106419299%_
                                    _%$%g419107419300%_)
                             (let ()
                               (declare (not safe))
                               (_%assert-restart418902%_
                                _%$%g419105419298%_
                                _%assert419057%_))))
                          (_%__kont429657429658%_ (lambda () '#f)))
                      (let* ((_%__match429812429813%_
                              (lambda (_%$%e419108419172%_
                                       _%$%hd419109419175%_
                                       _%$%tl419110419177%_
                                       _%$%e419111419180%_
                                       _%$%hd419112419183%_
                                       _%$%tl419113419185%_
                                       _%$%e419114419188%_
                                       _%$%hd419115419191%_
                                       _%$%tl419116419193%_
                                       _%$%e419117419196%_
                                       _%$%hd419118419199%_
                                       _%$%tl419119419201%_
                                       _%$%e419120419204%_
                                       _%$%hd419121419207%_
                                       _%$%tl419122419209%_
                                       _%$%e419123419212%_
                                       _%$%hd419124419215%_
                                       _%$%tl419125419217%_
                                       _%$%e419126419220%_
                                       _%$%hd419127419223%_
                                       _%$%tl419128419225%_
                                       _%$%e419129419228%_
                                       _%$%hd419130419231%_
                                       _%$%tl419131419233%_
                                       _%__splice429653429654%_
                                       _%$%target419132419236%_
                                       _%$%tl419134419238%_)
                                (letrec ((_%$%loop419135419241%_
                                          (lambda (_%$%hd419133419244%_
                                                   _%$%id419139419246%_)
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd419133419244%_))
                                                (let ((_%$%e419136419248%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd419133419244%_))))
                                                  (let ((_%$%lp-tl419138419253%_
                                                         (##cdr _%$%e419136419248%_))
                                                        (_%$%lp-hd419137419251%_
                                                         (##car _%$%e419136419248%_)))
                                                    (let ((__tmp430705
                                                           (cons _%$%lp-hd419137419251%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%id419139419246%_)))
              (declare (not safe))
              (_%$%loop419135419241%_ _%$%lp-tl419138419253%_ __tmp430705))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%id419140419256%_
                                                       (reverse _%$%id419139419246%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl419131419233%_))
                                                      (let ((_%$%e419141419258%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl419131419233%_))))
                                                        (let ((_%$%tl419143419263%_
                                                               (##cdr _%$%e419141419258%_))
                                                              (_%$%hd419142419261%_
                                                               (##car _%$%e419141419258%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl419143419263%_))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl419125419217%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair/null?
                                 _%$%tl419116419193%_))
                              (let ((_%__splice429655429656%_
                                     (let ()
                                       (##fast-call
                                        gx#syntax-split-splice->vector
                                        _%$%tl419116419193%_
                                        '0))))
                                (let ((_%$%tl419146419268%_
                                       (##vector-ref
                                        _%__splice429655429656%_
                                        '1))
                                      (_%$%target419144419266%_
                                       (##vector-ref
                                        _%__splice429655429656%_
                                        '0)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl419146419268%_))
                                      (letrec ((_%$%loop419147419271%_
                                                (lambda (_%$%hd419145419274%_
                                                         _%$%bind419151419276%_)
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd419145419274%_))
                                                      (let ((_%$%e419148419278%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd419145419274%_))))
                                                        (let ((_%$%lp-tl419150419283%_
                                                               (##cdr _%$%e419148419278%_))
                                                              (_%$%lp-hd419149419281%_
                                                               (##car _%$%e419148419278%_)))
                                                          (let ((__tmp430706
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd419149419281%_
                               _%$%bind419151419276%_)))
                    (declare (not safe))
                    (_%$%loop419147419271%_
                     _%$%lp-tl419150419283%_
                     __tmp430706))))
              (let ((_%$%bind419152419286%_ (reverse _%$%bind419151419276%_)))
                (if (let () (##fast-call gx#stx-pair? _%$%tl419113419185%_))
                    (let ((_%$%e419153419288%_
                           (let ()
                             (##fast-call gx#stx-e _%$%tl419113419185%_))))
                      (let ((_%$%tl419155419293%_ (##cdr _%$%e419153419288%_))
                            (_%$%hd419154419291%_ (##car _%$%e419153419288%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl419155419293%_))
                            (_%__kont429651429652%_
                             _%$%hd419154419291%_
                             _%$%bind419152419286%_
                             _%$%hd419142419261%_
                             _%$%id419140419256%_
                             _%$%hd419121419207%_)
                            (_%__kont429657429658%_))))
                    (_%__kont429657429658%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop419147419271%_
                                           _%$%target419144419266%_
                                           '())))
                                      (_%__kont429657429658%_))))
                              (_%__kont429657429658%_))
                          (_%__kont429657429658%_))
                      (_%__kont429657429658%_))))
              (_%__kont429657429658%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop419135419241%_
                                     _%$%target419132419236%_
                                     '())))))
                             (_%__match429754429755%_
                              (lambda (_%$%e419108419172%_
                                       _%$%hd419109419175%_
                                       _%$%tl419110419177%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#letrec-values
                                       _%$%hd419109419175%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl419110419177%_))
                                        (let ((_%$%e419111419180%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl419110419177%_))))
                                          (let ((_%$%tl419113419185%_
                                                 (##cdr _%$%e419111419180%_))
                                                (_%$%hd419112419183%_
                                                 (##car _%$%e419111419180%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd419112419183%_))
                                                (let ((_%$%e419114419188%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd419112419183%_))))
                                                  (let ((_%$%tl419116419193%_
                                                         (##cdr _%$%e419114419188%_))
                                                        (_%$%hd419115419191%_
                                                         (##car _%$%e419114419188%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd419115419191%_))
                                                        (let ((_%$%e419117419196%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd419115419191%_))))
                  (let ((_%$%tl419119419201%_ (##cdr _%$%e419117419196%_))
                        (_%$%hd419118419199%_ (##car _%$%e419117419196%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd419118419199%_))
                        (let ((_%$%e419120419204%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd419118419199%_))))
                          (let ((_%$%tl419122419209%_
                                 (##cdr _%$%e419120419204%_))
                                (_%$%hd419121419207%_
                                 (##car _%$%e419120419204%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl419122419209%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl419119419201%_))
                                    (let ((_%$%e419123419212%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl419119419201%_))))
                                      (let ((_%$%tl419125419217%_
                                             (##cdr _%$%e419123419212%_))
                                            (_%$%hd419124419215%_
                                             (##car _%$%e419123419212%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd419124419215%_))
                                            (let ((_%$%e419126419220%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd419124419215%_))))
                                              (let ((_%$%tl419128419225%_
                                                     (##cdr _%$%e419126419220%_))
                                                    (_%$%hd419127419223%_
                                                     (##car _%$%e419126419220%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd419127419223%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '%#lambda
                                                           _%$%hd419127419223%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl419128419225%_))
                                                            (let ((_%$%e419129419228%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl419128419225%_))))
                      (let ((_%$%tl419131419233%_ (##cdr _%$%e419129419228%_))
                            (_%$%hd419130419231%_ (##car _%$%e419129419228%_)))
                        (if (let ()
                              (##fast-call
                               gx#stx-pair/null?
                               _%$%hd419130419231%_))
                            (let ((_%__splice429653429654%_
                                   (let ()
                                     (##fast-call
                                      gx#syntax-split-splice->vector
                                      _%$%hd419130419231%_
                                      '0))))
                              (let ((_%$%tl419134419238%_
                                     (##vector-ref
                                      _%__splice429653429654%_
                                      '1))
                                    (_%$%target419132419236%_
                                     (##vector-ref
                                      _%__splice429653429654%_
                                      '0)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl419134419238%_))
                                    (_%__match429812429813%_
                                     _%$%e419108419172%_
                                     _%$%hd419109419175%_
                                     _%$%tl419110419177%_
                                     _%$%e419111419180%_
                                     _%$%hd419112419183%_
                                     _%$%tl419113419185%_
                                     _%$%e419114419188%_
                                     _%$%hd419115419191%_
                                     _%$%tl419116419193%_
                                     _%$%e419117419196%_
                                     _%$%hd419118419199%_
                                     _%$%tl419119419201%_
                                     _%$%e419120419204%_
                                     _%$%hd419121419207%_
                                     _%$%tl419122419209%_
                                     _%$%e419123419212%_
                                     _%$%hd419124419215%_
                                     _%$%tl419125419217%_
                                     _%$%e419126419220%_
                                     _%$%hd419127419223%_
                                     _%$%tl419128419225%_
                                     _%$%e419129419228%_
                                     _%$%hd419130419231%_
                                     _%$%tl419131419233%_
                                     _%__splice429653429654%_
                                     _%$%target419132419236%_
                                     _%$%tl419134419238%_)
                                    (_%__kont429657429658%_))))
                            (_%__kont429657429658%_))))
                    (_%__kont429657429658%_))
                (_%__kont429657429658%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont429657429658%_))))
                                            (_%__kont429657429658%_))))
                                    (_%__kont429657429658%_))
                                (_%__kont429657429658%_))))
                        (_%__kont429657429658%_))))
                (_%__kont429657429658%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont429657429658%_))))
                                        (_%__kont429657429658%_))
                                    (_%__kont429657429658%_))))
                             (_%__match429730429731%_
                              (lambda (_%$%e419094419346%_
                                       _%$%hd419095419349%_
                                       _%$%tl419096419351%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#let-values
                                       _%$%hd419095419349%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl419096419351%_))
                                        (let ((_%$%e419097419354%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl419096419351%_))))
                                          (let ((_%$%tl419099419359%_
                                                 (##cdr _%$%e419097419354%_))
                                                (_%$%hd419098419357%_
                                                 (##car _%$%e419097419354%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl419099419359%_))
                                                (let ((_%$%e419100419362%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl419099419359%_))))
                                                  (let ((_%$%tl419102419367%_
                                                         (##cdr _%$%e419100419362%_))
                                                        (_%$%hd419101419365%_
                                                         (##car _%$%e419100419362%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl419102419367%_))
                                                        (_%__kont429649429650%_
                                                         _%$%hd419101419365%_)
                                                        (_%__kont429657429658%_))))
                                                (_%__kont429657429658%_))))
                                        (_%__kont429657429658%_))
                                    (_%__match429754429755%_
                                     _%$%e419094419346%_
                                     _%$%hd419095419349%_
                                     _%$%tl419096419351%_))))
                             (_%__match429696429697%_
                              (lambda (_%$%e419081419388%_
                                       _%$%hd419082419391%_
                                       _%$%tl419083419393%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#call
                                       _%$%hd419082419391%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl419083419393%_))
                                        (let ((_%$%e419084419396%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl419083419393%_))))
                                          (let ((_%$%tl419086419401%_
                                                 (##cdr _%$%e419084419396%_))
                                                (_%$%hd419085419399%_
                                                 (##car _%$%e419084419396%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd419085419399%_))
                                                (let ((_%$%e419087419404%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd419085419399%_))))
                                                  (let ((_%$%tl419089419409%_
                                                         (##cdr _%$%e419087419404%_))
                                                        (_%$%hd419088419407%_
                                                         (##car _%$%e419087419404%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd419088419407%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#ref
                                                               _%$%hd419088419407%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl419089419409%_))
                        (let ((_%$%e419090419412%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl419089419409%_))))
                          (let ((_%$%tl419092419417%_
                                 (##cdr _%$%e419090419412%_))
                                (_%$%hd419091419415%_
                                 (##car _%$%e419090419412%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl419092419417%_))
                                (_%__kont429647429648%_ _%$%hd419091419415%_)
                                (_%__kont429657429658%_))))
                        (_%__kont429657429658%_))
                    (_%__kont429657429658%_))
                (_%__kont429657429658%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont429657429658%_))))
                                        (_%__kont429657429658%_))
                                    (_%__match429730429731%_
                                     _%$%e419081419388%_
                                     _%$%hd419082419391%_
                                     _%$%tl419083419393%_)))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx429643429644%_))
                            (let ((_%$%e419068419440%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx429643429644%_))))
                              (let ((_%$%tl419070419445%_
                                     (##cdr _%$%e419068419440%_))
                                    (_%$%hd419069419443%_
                                     (##car _%$%e419068419440%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd419069419443%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#if
                                           _%$%hd419069419443%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl419070419445%_))
                                            (let ((_%$%e419071419448%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl419070419445%_))))
                                              (let ((_%$%tl419073419453%_
                                                     (##cdr _%$%e419071419448%_))
                                                    (_%$%hd419072419451%_
                                                     (##car _%$%e419071419448%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl419073419453%_))
                                                    (let ((_%$%e419074419456%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl419073419453%_))))
                                                      (let ((_%$%tl419076419461%_
                                                             (##cdr _%$%e419074419456%_))
                                                            (_%$%hd419075419459%_
                                                             (##car _%$%e419074419456%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl419076419461%_))
                                                            (let ((_%$%e419077419464%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl419076419461%_))))
                      (let ((_%$%tl419079419469%_ (##cdr _%$%e419077419464%_))
                            (_%$%hd419078419467%_ (##car _%$%e419077419464%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl419079419469%_))
                            (_%__kont429645429646%_
                             _%$%hd419078419467%_
                             _%$%hd419075419459%_
                             _%$%hd419072419451%_)
                            (_%__kont429657429658%_))))
                    (_%__kont429657429658%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont429657429658%_))))
                                            (_%__kont429657429658%_))
                                        (_%__match429696429697%_
                                         _%$%e419068419440%_
                                         _%$%hd419069419443%_
                                         _%$%tl419070419445%_))
                                    (_%__kont429657429658%_))))
                            (_%__kont429657429658%_))))))))
        (let* ((_%$%block418903418916%_ _%block418899%_)
               (_%$%E418905418920%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"No clause matching"
                           _%$%block418903418916%_
                           '([_ _ kont assert . maybe-bind])))
                  '#!void))
               (_%$%K418906419031%_
                (lambda (_%maybe-bind418923%_ _%assert418924%_ _%kont418925%_)
                  (let* ((_%$%g418927418953%_
                          (lambda (_%$%g418928418950%_)
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g418928418950%_))))
                         (_%$%g418926419028%_
                          (lambda (_%$%g418928418956%_)
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%g418928418956%_))
                                (let ((_%$%e418931418958%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g418928418956%_))))
                                  (let ((_%$%hd418932418961%_
                                         (##car _%$%e418931418958%_))
                                        (_%$%tl418933418963%_
                                         (##cdr _%$%e418931418958%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd418932418961%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#lambda
                                               _%$%hd418932418961%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl418933418963%_))
                                                (let ((_%$%e418934418966%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl418933418963%_))))
                                                  (let ((_%$%hd418935418969%_
                                                         (##car _%$%e418934418966%_))
                                                        (_%$%tl418936418971%_
                                                         (##cdr _%$%e418934418966%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair/null?
                                                           _%$%hd418935418969%_))
                                                        (let ((_g430707_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call
                          gx#syntax-split-splice
                          _%$%hd418935418969%_
                          '0))))
                  (begin
                    #!void
                    (let ((_%$%target418937418974%_ (##values-ref _g430707_ 0))
                          (_%$%tl418939418976%_ (##values-ref _g430707_ 1)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl418939418976%_))
                          (letrec ((_%$%loop418940418979%_
                                    (lambda (_%$%hd418938418982%_
                                             _%$%id418944418984%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%hd418938418982%_))
                                          (let ((_%$%e418941418986%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%hd418938418982%_))))
                                            (let ((_%$%lp-hd418942418989%_
                                                   (##car _%$%e418941418986%_))
                                                  (_%$%lp-tl418943418991%_
                                                   (##cdr _%$%e418941418986%_)))
                                              (let ((__tmp430708
                                                     (cons _%$%lp-hd418942418989%_
                                                           _%$%id418944418984%_)))
                                                (declare (not safe))
                                                (_%$%loop418940418979%_
                                                 _%$%lp-tl418943418991%_
                                                 __tmp430708))))
                                          (let ((_%$%id418945418994%_
                                                 (reverse _%$%id418944418984%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl418936418971%_))
                                                (let ((_%$%e418946418996%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl418936418971%_))))
                                                  (let ((_%$%hd418947418999%_
                                                         (##car _%$%e418946418996%_))
                                                        (_%$%tl418948419001%_
                                                         (##cdr _%$%e418946418996%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl418948419001%_))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%assert-restart418902%_
                                                           _%$%hd418947418999%_
                                                           _%assert418924%_))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g418927418953%_
                                                           _%$%g418928418956%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g418927418953%_
                                                   _%$%g418928418956%_))))))))
                            (let ()
                              (declare (not safe))
                              (_%$%loop418940418979%_
                               _%$%target418937418974%_
                               '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g418927418953%_ _%$%g418928418956%_))))))
                (let ()
                  (declare (not safe))
                  (_%$%g418927418953%_ _%$%g418928418956%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g418927418953%_
                                                   _%$%g418928418956%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g418927418953%_
                                               _%$%g418928418956%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g418927418953%_
                                           _%$%g418928418956%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g418927418953%_
                                   _%$%g418928418956%_))))))
                    (declare (not safe))
                    (_%$%g418926419028%_ _%kont418925%_)))))
          (if (pair? _%$%block418903418916%_)
              (let ((_%$%tl418908419034%_ (##cdr _%$%block418903418916%_)))
                (if (pair? _%$%tl418908419034%_)
                    (let ((_%$%tl418910419037%_ (##cdr _%$%tl418908419034%_)))
                      (if (pair? _%$%tl418910419037%_)
                          (let ((_%$%hd418911419040%_
                                 (##car _%$%tl418910419037%_))
                                (_%$%tl418912419042%_
                                 (##cdr _%$%tl418910419037%_)))
                            (let ((_%kont419045%_ _%$%hd418911419040%_))
                              (if (pair? _%$%tl418912419042%_)
                                  (let ((_%$%hd418913419047%_
                                         (##car _%$%tl418912419042%_))
                                        (_%$%tl418914419049%_
                                         (##cdr _%$%tl418912419042%_)))
                                    (let* ((_%assert419052%_
                                            _%$%hd418913419047%_)
                                           (_%maybe-bind419054%_
                                            _%$%tl418914419049%_))
                                      (declare (not safe))
                                      (_%$%K418906419031%_
                                       _%maybe-bind419054%_
                                       _%assert419052%_
                                       _%kont419045%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E418905418920%_)))))
                          (let () (declare (not safe)) (_%$%E418905418920%_))))
                    (let () (declare (not safe)) (_%$%E418905418920%_))))
              (let () (declare (not safe)) (_%$%E418905418920%_)))))))
  (define gxc#optimize-syntax-case
    (lambda (_%stx418531%_)
      (let* ((_%$%g418533418563%_
              (lambda (_%$%g418534418560%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g418534418560%_))))
             (_%$%g418532418896%_
              (lambda (_%$%g418534418566%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g418534418566%_))
                    (let ((_%$%e418538418568%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g418534418566%_))))
                      (let ((_%$%hd418539418571%_ (##car _%$%e418538418568%_))
                            (_%$%tl418540418573%_ (##cdr _%$%e418538418568%_)))
                        (if (let ()
                              (##fast-call
                               gx#identifier?
                               _%$%hd418539418571%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-eq?
                                   '%#let-values
                                   _%$%hd418539418571%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl418540418573%_))
                                    (let ((_%$%e418541418576%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl418540418573%_))))
                                      (let ((_%$%hd418542418579%_
                                             (##car _%$%e418541418576%_))
                                            (_%$%tl418543418581%_
                                             (##cdr _%$%e418541418576%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd418542418579%_))
                                            (let ((_%$%e418544418584%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd418542418579%_))))
                                              (let ((_%$%hd418545418587%_
                                                     (##car _%$%e418544418584%_))
                                                    (_%$%tl418546418589%_
                                                     (##cdr _%$%e418544418584%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd418545418587%_))
                                                    (let ((_%$%e418547418592%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd418545418587%_))))
                                                      (let ((_%$%hd418548418595%_
                                                             (##car _%$%e418547418592%_))
                                                            (_%$%tl418549418597%_
                                                             (##cdr _%$%e418547418592%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%hd418548418595%_))
                                                            (let ((_%$%e418550418600%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%hd418548418595%_))))
                      (let ((_%$%hd418551418603%_ (##car _%$%e418550418600%_))
                            (_%$%tl418552418605%_ (##cdr _%$%e418550418600%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl418552418605%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl418549418597%_))
                                (let ((_%$%e418553418608%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl418549418597%_))))
                                  (let ((_%$%hd418554418611%_
                                         (##car _%$%e418553418608%_))
                                        (_%$%tl418555418613%_
                                         (##cdr _%$%e418553418608%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl418555418613%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl418546418589%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl418543418581%_))
                                                (let ((_%$%e418556418616%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl418543418581%_))))
                                                  (let ((_%$%hd418557418619%_
                                                         (##car _%$%e418556418616%_))
                                                        (_%$%tl418558418621%_
                                                         (##cdr _%$%e418556418616%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl418558418621%_))
                                                        (let _%lp418650%_ ((_%body418652%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    _%$%hd418557418619%_)
                                   (_%clauses418653%_ '()))
                  (let* ((_%__stx429815429816%_ _%body418652%_)
                         (_%$%g418656418703%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx429815429816%_)))))
                    (let ((_%__kont429817429818%_
                           (lambda (_%$%g418658418868%_
                                    _%$%g418659418869%_
                                    _%$%g418660418870%_)
                             (let ((__tmp430709
                                    (cons (cons _%$%g418660418870%_
                                                (let ()
                                                  (##fast-call
                                                   gxc#compile-e__0
                                                   _%$%g418659418869%_)))
                                          _%clauses418653%_)))
                               (declare (not safe))
                               (_%lp418650%_
                                _%$%g418658418868%_
                                __tmp430709))))
                          (_%__kont429819429820%_
                           (lambda (_%$%g418682418748%_ _%$%g418683418749%_)
                             (let ((_%$e418770%_ (length _%clauses418653%_)))
                               (if (eq? '0 _%$e418770%_)
                                   (let ((__tmp430710
                                          (cons '%#let-values
                                                (cons (cons (cons (cons _%$%hd418551418603%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '())
                          (cons _%$%hd418554418611%_ '()))
                    '())
              (cons (let () (##fast-call gxc#compile-e__0 _%body418652%_))
                    '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (##fast-call
                                      gxc#xform-wrap-source
                                      __tmp430710
                                      _%stx418531%_))
                                   (if (eq? '1 _%$e418770%_)
                                       (let* ((_%$%clauses418772418781%_
                                               _%clauses418653%_)
                                              (_%$%E418774418784%_
                                               (lambda ()
                                                 (let ()
                                                   (declare (not safe))
                                                   (error '"No clause matching"
                                                          _%$%clauses418772418781%_
                                                          '([[clause
                                                              .
                                                              clause-lambda]])))
                                                 '#!void))
                                              (_%$%K418775418790%_
                                               (lambda (_%clause-lambda418787%_
                                                        _%clause418788%_)
                                                 (let ((__tmp430711
                                                        (cons '%#let-values
                                                              (cons (cons (cons (cons _%$%hd418551418603%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                              '())
                                        (cons _%$%hd418554418611%_ '()))
                                  '())
                            (cons (cons '%#let-values
                                        (cons (cons (cons (cons _%clause418788%_
                                                                '())
                                                          (cons _%clause-lambda418787%_
                                                                '()))
                                                    '())
                                              (cons (let ()
                                                      (##fast-call
                                                       gxc#compile-e__0
                                                       _%body418652%_))
                                                    '())))
                                  '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    gxc#xform-wrap-source
                                                    __tmp430711
                                                    _%stx418531%_)))))
                                         (if (pair? _%$%clauses418772418781%_)
                                             (let ((_%$%hd418776418793%_
                                                    (##car _%$%clauses418772418781%_))
                                                   (_%$%tl418777418795%_
                                                    (##cdr _%$%clauses418772418781%_)))
                                               (if (pair? _%$%hd418776418793%_)
                                                   (let ((_%$%hd418778418798%_
                                                          (##car _%$%hd418776418793%_))
                                                         (_%$%tl418779418800%_
                                                          (##cdr _%$%hd418776418793%_)))
                                                     (let* ((_%clause418803%_
                                                             _%$%hd418778418798%_)
                                                            (_%clause-lambda418805%_
                                                             _%$%tl418779418800%_))
                                                       (if (null? _%$%tl418777418795%_)
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%K418775418790%_
                                                              _%clause-lambda418805%_
                                                              _%clause418803%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%E418774418784%_)))))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%E418774418784%_))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%E418774418784%_))))
                                       (gxc#optimize-syntax-case-body
                                        _%stx418531%_
                                        (let ()
                                          (##fast-call
                                           gxc#compile-e__0
                                           _%$%g418682418748%_))
                                        (cons _%$%hd418551418603%_
                                              _%$%hd418554418611%_)
                                        _%clauses418653%_)))))))
                      (let ((_%__match429882429883%_
                             (lambda (_%$%e418684418708%_
                                      _%$%hd418685418711%_
                                      _%$%tl418686418713%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-eq?
                                      '%#call
                                      _%$%hd418685418711%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%tl418686418713%_))
                                       (let ((_%$%e418687418716%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%tl418686418713%_))))
                                         (let ((_%$%tl418689418721%_
                                                (##cdr _%$%e418687418716%_))
                                               (_%$%hd418688418719%_
                                                (##car _%$%e418687418716%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%hd418688418719%_))
                                               (let ((_%$%e418690418724%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%hd418688418719%_))))
                                                 (let ((_%$%tl418692418729%_
                                                        (##cdr _%$%e418690418724%_))
                                                       (_%$%hd418691418727%_
                                                        (##car _%$%e418690418724%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#identifier?
                                                          _%$%hd418691418727%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-eq?
                                                              '%#ref
                                                              _%$%hd418691418727%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%tl418692418729%_))
                       (let ((_%$%e418693418732%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl418692418729%_))))
                         (let ((_%$%tl418695418737%_
                                (##cdr _%$%e418693418732%_))
                               (_%$%hd418694418735%_
                                (##car _%$%e418693418732%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl418695418737%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%tl418689418721%_))
                                   (let ((_%$%e418696418740%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%tl418689418721%_))))
                                     (let ((_%$%tl418698418745%_
                                            (##cdr _%$%e418696418740%_))
                                           (_%$%hd418697418743%_
                                            (##car _%$%e418696418740%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-null?
                                              _%$%tl418698418745%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%__kont429819429820%_
                                              _%$%hd418697418743%_
                                              _%$%hd418694418735%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g418656418703%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g418656418703%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g418656418703%_)))))
                       (let () (declare (not safe)) (_%$%g418656418703%_)))
                   (let () (declare (not safe)) (_%$%g418656418703%_)))
               (let () (declare (not safe)) (_%$%g418656418703%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g418656418703%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g418656418703%_)))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g418656418703%_))))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx429815429816%_))
                            (let ((_%$%e418661418812%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx429815429816%_))))
                              (let ((_%$%tl418663418817%_
                                     (##cdr _%$%e418661418812%_))
                                    (_%$%hd418662418815%_
                                     (##car _%$%e418661418812%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd418662418815%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#let-values
                                           _%$%hd418662418815%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl418663418817%_))
                                            (let ((_%$%e418664418820%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl418663418817%_))))
                                              (let ((_%$%tl418666418825%_
                                                     (##cdr _%$%e418664418820%_))
                                                    (_%$%hd418665418823%_
                                                     (##car _%$%e418664418820%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd418665418823%_))
                                                    (let ((_%$%e418667418828%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd418665418823%_))))
                                                      (let ((_%$%tl418669418833%_
                                                             (##cdr _%$%e418667418828%_))
                                                            (_%$%hd418668418831%_
                                                             (##car _%$%e418667418828%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%hd418668418831%_))
                                                            (let ((_%$%e418670418836%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%hd418668418831%_))))
                      (let ((_%$%tl418672418841%_ (##cdr _%$%e418670418836%_))
                            (_%$%hd418671418839%_ (##car _%$%e418670418836%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd418671418839%_))
                            (let ((_%$%e418673418844%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd418671418839%_))))
                              (let ((_%$%tl418675418849%_
                                     (##cdr _%$%e418673418844%_))
                                    (_%$%hd418674418847%_
                                     (##car _%$%e418673418844%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl418675418849%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl418672418841%_))
                                        (let ((_%$%e418676418852%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl418672418841%_))))
                                          (let ((_%$%tl418678418857%_
                                                 (##cdr _%$%e418676418852%_))
                                                (_%$%hd418677418855%_
                                                 (##car _%$%e418676418852%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl418678418857%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl418669418833%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl418666418825%_))
                                                        (let ((_%$%e418679418860%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl418666418825%_))))
                  (let ((_%$%tl418681418865%_ (##cdr _%$%e418679418860%_))
                        (_%$%hd418680418863%_ (##car _%$%e418679418860%_)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl418681418865%_))
                        (let ()
                          (declare (not safe))
                          (_%__kont429817429818%_
                           _%$%hd418680418863%_
                           _%$%hd418677418855%_
                           _%$%hd418674418847%_))
                        (let () (declare (not safe)) (_%$%g418656418703%_)))))
                (let () (declare (not safe)) (_%$%g418656418703%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g418656418703%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g418656418703%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g418656418703%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g418656418703%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g418656418703%_)))))
                    (let () (declare (not safe)) (_%$%g418656418703%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g418656418703%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g418656418703%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%__match429882429883%_
                                           _%$%e418661418812%_
                                           _%$%hd418662418815%_
                                           _%$%tl418663418817%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g418656418703%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g418656418703%_)))))))
                (let ()
                  (declare (not safe))
                  (_%$%g418533418563%_ _%$%g418534418566%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g418533418563%_
                                                   _%$%g418534418566%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g418533418563%_
                                               _%$%g418534418566%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g418533418563%_
                                           _%$%g418534418566%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g418533418563%_ _%$%g418534418566%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g418533418563%_ _%$%g418534418566%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g418533418563%_ _%$%g418534418566%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g418533418563%_
                                                       _%$%g418534418566%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g418533418563%_
                                               _%$%g418534418566%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g418533418563%_
                                       _%$%g418534418566%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g418533418563%_ _%$%g418534418566%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g418533418563%_ _%$%g418534418566%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g418533418563%_ _%$%g418534418566%_))))))
        (declare (not safe))
        (_%$%g418532418896%_ _%stx418531%_))))
  (define gxc#optimize-syntax-case-body
    (lambda (_%stx418459%_ _%expr418460%_ _%negation418461%_ _%clauses418462%_)
      (letrec ((_%normalize418464%_
                (lambda (_%clauses418492%_)
                  (let* ((_%$%clauses418493418502%_ _%clauses418492%_)
                         (_%$%E418495418505%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (error '"No clause matching"
                                     _%$%clauses418493418502%_
                                     '([[id . kont] . rest])))
                            '#!void))
                         (_%$%K418496418512%_
                          (lambda (_%rest418508%_ _%kont418509%_ _%id418510%_)
                            (cons (cons '#f _%kont418509%_) _%rest418508%_))))
                    (if (pair? _%$%clauses418493418502%_)
                        (let ((_%$%hd418497418515%_
                               (##car _%$%clauses418493418502%_))
                              (_%$%tl418498418517%_
                               (##cdr _%$%clauses418493418502%_)))
                          (if (pair? _%$%hd418497418515%_)
                              (let ((_%$%hd418499418520%_
                                     (##car _%$%hd418497418515%_))
                                    (_%$%tl418500418522%_
                                     (##cdr _%$%hd418497418515%_)))
                                (let* ((_%id418525%_ _%$%hd418499418520%_)
                                       (_%kont418527%_ _%$%tl418500418522%_)
                                       (_%rest418529%_ _%$%tl418498418517%_))
                                  (declare (not safe))
                                  (_%$%K418496418512%_
                                   _%rest418529%_
                                   _%kont418527%_
                                   _%id418525%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%E418495418505%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%E418495418505%_)))))))
        (let ((__tmp430713
               (lambda ()
                 (let* ((_%id418467%_
                         (let ((__tmp430714 (##gensym '__stx)))
                           (##fast-call make-symbol__0 __tmp430714)))
                        (_%id418469%_
                         (let ()
                           (##fast-call gx#core-quote-syntax__0 _%id418467%_)))
                        (_%_418471%_
                         (let ()
                           (##fast-call
                            gxc#compile-bind-runtime!
                            _%id418469%_)))
                        (_g430715_
                         (gxc#optimize-syntax-case-clauses
                          _%clauses418462%_
                          (car _%negation418461%_))))
                   (begin
                     #!void
                     (let ((_%clauses418473%_ (##values-ref _g430715_ 0))
                           (_%konts418474%_ (##values-ref _g430715_ 1)))
                       (let* ((_%clauses418483%_
                               (map (lambda (_%$%g418475418478%_
                                             _%$%g418476418480%_)
                                      (gxc#optimize-syntax-case-closure
                                       _%$%g418475418478%_
                                       _%$%g418476418480%_
                                       _%id418469%_))
                                    _%clauses418473%_
                                    (append (map car (cdr _%clauses418473%_))
                                            (cons (car _%negation418461%_)
                                                  '()))))
                              (_%clauses418485%_
                               (let ()
                                 (declare (not safe))
                                 (_%normalize418464%_ _%clauses418483%_)))
                              (_%negation418487%_
                               (gxc#optimize-syntax-case-closure
                                _%negation418461%_
                                '#f
                                _%id418469%_))
                              (_%body418489%_
                               (gxc#optimize-match-body
                                _%stx418459%_
                                _%negation418487%_
                                _%clauses418485%_
                                _%konts418474%_))
                              (__tmp430716
                               (cons '%#let-values
                                     (cons (cons (cons (cons _%id418469%_ '())
                                                       (cons _%expr418460%_
                                                             '()))
                                                 '())
                                           (cons _%body418489%_ '())))))
                         (##fast-call
                          gxc#xform-wrap-source
                          __tmp430716
                          _%stx418459%_)))))))
              (__tmp430712
               (let ((__obj430567
                      (##structure gx#local-context::t '#f '#f '#f '#f '#f)))
                 (let () (##fast-call gx#local-context:::init!__0 __obj430567))
                 __obj430567)))
          (##fast-call
           call-with-parameters__1
           __tmp430713
           gx#current-expander-context
           __tmp430712)))))
  (define gxc#optimize-syntax-case-clauses
    (lambda (_%clauses417222%_ _%negation-id417223%_)
      (letrec ((_%xform-e417225%_
                (lambda (_%expr417607%_
                         _%kont-id417608%_
                         _%kont-box417609%_
                         _%negation-id417610%_)
                  (let* ((_%__stx430017430018%_ _%expr417607%_)
                         (_%$%g417616417749%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx430017430018%_)))))
                    (let ((_%__kont430019430020%_
                           (lambda (_%$%g417618418435%_
                                    _%$%g417619418436%_
                                    _%$%g417620418437%_)
                             (let ((_%K418454%_
                                    (let ()
                                      (declare (not safe))
                                      (_%xform-e417225%_
                                       _%$%g417619418436%_
                                       _%kont-id417608%_
                                       _%kont-box417609%_
                                       _%negation-id417610%_))))
                               (cons '%#if
                                     (cons _%$%g417620418437%_
                                           (cons _%K418454%_
                                                 (cons _%$%g417618418435%_
                                                       '())))))))
                          (_%__kont430021430022%_
                           (lambda (_%$%g417633418350%_
                                    _%$%g417634418351%_
                                    _%$%g417635418352%_
                                    _%$%g417636418353%_
                                    _%$%g417637418354%_)
                             (let* ((_%id418389%_
                                     (let ((__tmp430717 (##gensym '__splice)))
                                       (##fast-call
                                        make-symbol__0
                                        __tmp430717)))
                                    (_%id418391%_
                                     (let ()
                                       (##fast-call
                                        gx#core-quote-syntax__0
                                        _%id418389%_)))
                                    (_%_418393%_
                                     (let ()
                                       (##fast-call
                                        gxc#compile-bind-runtime!
                                        _%id418391%_)))
                                    (_%body418395%_
                                     (let ()
                                       (declare (not safe))
                                       (_%xform-e417225%_
                                        _%$%g417633418350%_
                                        _%kont-id417608%_
                                        _%kont-box417609%_
                                        _%negation-id417610%_))))
                               (cons '%#let-values
                                     (cons (cons (cons (cons _%id418391%_ '())
                                                       (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##fast-call gx#datum->syntax__0 '#f '%#call))
                           (cons (cons (let ()
                                         (##fast-call
                                          gx#datum->syntax__0
                                          '#f
                                          '%#ref))
                                       (cons (let ()
                                               (##fast-call
                                                gx#datum->syntax__0
                                                '#f
                                                'gx#syntax-split-splice->vector))
                                             '()))
                                 _%$%g417634418351%_))
                     '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())
                                           (cons (cons '%#let-values
                                                       (cons (cons (cons (cons _%$%g417637418354%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                       '())
                                 (cons (cons '%#call
                                             (cons '(%#ref ##vector-ref)
                                                   (cons (cons '%#ref
                                                               (cons _%id418391%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '()))
                 (cons '(%#quote 0) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       '()))
                           (cons (cons (cons _%$%g417636418353%_ '())
                                       (cons (cons '%#call
                                                   (cons '(%#ref ##vector-ref)
                                                         (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons _%id418391%_ '()))
                       (cons '(%#quote 1) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             '()))
                                 '()))
                     (cons _%body418395%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '()))))))
                          (_%__kont430023430024%_
                           (lambda (_%$%g417674418232%_ _%$%g417675418233%_)
                             (let ((_%body418247%_
                                    (let ()
                                      (declare (not safe))
                                      (_%xform-e417225%_
                                       _%$%g417674418232%_
                                       _%kont-id417608%_
                                       _%kont-box417609%_
                                       _%negation-id417610%_))))
                               (cons '%#let-values
                                     (cons _%$%g417675418233%_
                                           (cons _%body418247%_ '()))))))
                          (_%__kont430025430026%_
                           (lambda (_%$%g417685418176%_
                                    _%$%g417686418177%_
                                    _%$%g417687418178%_)
                             (let ((_%lambda-expr418201%_
                                    (let ()
                                      (declare (not safe))
                                      (_%xform-loop-e417226%_
                                       _%$%g417686418177%_
                                       _%kont-id417608%_
                                       _%kont-box417609%_
                                       _%negation-id417610%_))))
                               (cons '%#letrec-values
                                     (cons (cons (cons (cons _%$%g417687418178%_
                                                             '())
                                                       (cons _%lambda-expr418201%_
                                                             '()))
                                                 '())
                                           (cons _%$%g417685418176%_ '()))))))
                          (_%__kont430027430028%_
                           (lambda (_%$%g417709417838%_
                                    _%$%g417710417839%_
                                    _%$%g417711417840%_)
                             (let* ((_%__stx429919429920%_ _%$%g417710417839%_)
                                    (_%$%g417869417912%_
                                     (lambda ()
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%__stx429919429920%_)))))
                               (let ((_%__kont429921429922%_
                                      (lambda (_%$%g417871418028%_
                                               _%$%g417872418029%_
                                               _%$%g417873418030%_
                                               _%$%g417874418031%_)
                                        (let ((_%kont418072%_
                                               (cons (let ()
                                                       (##fast-call
                                                        gx#datum->syntax__0
                                                        '#f
                                                        '%#lambda))
                                                     (cons (let ((__tmp430718
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%g418064418067%_ _%$%g418065418069%_)
                            (cons _%$%g418064418067%_ _%$%g418065418069%_))))
                     (##fast-call
                      foldr__0
                      __tmp430718
                      '()
                      _%$%g417711417840%_))
                   (cons _%$%g417873418030%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (set-box!
                                           _%kont-box417609%_
                                           _%kont418072%_)
                                          (let* ((_%kont-args418083%_
                                                  (map (lambda (_%id418074%_)
                                                         (cons '%#ref
                                                               (cons _%id418074%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '())))
               (let ((__tmp430719
                      (lambda (_%$%g418075418078%_ _%$%g418076418080%_)
                        (cons _%$%g418075418078%_ _%$%g418076418080%_))))
                 (##fast-call foldr__0 __tmp430719 '() _%$%g417711417840%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%body418085%_
                                                  (cons '%#if
                                                        (cons _%$%g417874418031%_
                                                              (cons (cons '%#call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (cons (cons '%#ref
                                              (cons _%kont-id417608%_ '()))
                                        _%kont-args418083%_))
                            (cons (cons (let ()
                                          (##fast-call
                                           gx#datum->syntax__0
                                           '#f
                                           '%#call))
                                        (cons (cons (let ()
                                                      (##fast-call
                                                       gx#datum->syntax__0
                                                       '#f
                                                       '%#ref))
                                                    (cons _%$%g417872418029%_
                                                          '()))
                                              (cons (cons (let ()
                                                            (##fast-call
                                                             gx#datum->syntax__0
                                                             '#f
                                                             '%#ref))
                                                          (cons _%$%g417871418028%_
                                                                '()))
                                                    '())))
                                  '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (if (null? (let ((__tmp430720
                                                              (lambda (_%$%g418087418090%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g418088418092%_)
                        (cons _%$%g418087418090%_ _%$%g418088418092%_))))
                 (##fast-call foldr__0 __tmp430720 '() _%$%g417711417840%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                _%body418085%_
                                                (cons '%#let-values
                                                      (cons (map (lambda (_%id418095%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  _%arg418096%_)
                           (cons (cons _%id418095%_ '())
                                 (cons _%arg418096%_ '())))
                         (let ((__tmp430721
                                (lambda (_%$%g418097418100%_
                                         _%$%g418098418102%_)
                                  (cons _%$%g418097418100%_
                                        _%$%g418098418102%_))))
                           (##fast-call
                            foldr__0
                            __tmp430721
                            '()
                            _%$%g417711417840%_))
                         (let ((__tmp430722
                                (lambda (_%$%g418104418107%_
                                         _%$%g418105418109%_)
                                  (cons _%$%g418104418107%_
                                        _%$%g418105418109%_))))
                           (##fast-call
                            foldr__0
                            __tmp430722
                            '()
                            _%$%g417709417838%_)))
                    (cons _%body418085%_ '()))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (_%__kont429923429924%_
                                      (lambda ()
                                        (let ((_%kont417926%_
                                               (cons (let ()
                                                       (##fast-call
                                                        gx#datum->syntax__0
                                                        '#f
                                                        '%#lambda))
                                                     (cons (let ((__tmp430723
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%g417918417921%_ _%$%g417919417923%_)
                            (cons _%$%g417918417921%_ _%$%g417919417923%_))))
                     (##fast-call
                      foldr__0
                      __tmp430723
                      '()
                      _%$%g417711417840%_))
                   (cons _%$%g417710417839%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (set-box!
                                           _%kont-box417609%_
                                           _%kont417926%_)
                                          (cons '%#call
                                                (cons (cons '%#ref
                                                            (cons _%kont-id417608%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              (let ((__tmp430724
                     (lambda (_%$%g417927417930%_ _%$%g417928417932%_)
                       (cons _%$%g417927417930%_ _%$%g417928417932%_))))
                (##fast-call
                 foldr__0
                 __tmp430724
                 '()
                 _%$%g417709417838%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (let ((_%__match430014430015%_
                                        (lambda (_%$%e417875417940%_
                                                 _%$%hd417876417943%_
                                                 _%$%tl417877417945%_
                                                 _%$%e417878417948%_
                                                 _%$%hd417879417951%_
                                                 _%$%tl417880417953%_
                                                 _%$%e417881417956%_
                                                 _%$%hd417882417959%_
                                                 _%$%tl417883417961%_
                                                 _%$%e417884417964%_
                                                 _%$%hd417885417967%_
                                                 _%$%tl417886417969%_
                                                 _%$%e417887417972%_
                                                 _%$%hd417888417975%_
                                                 _%$%tl417889417977%_
                                                 _%$%e417890417980%_
                                                 _%$%hd417891417983%_
                                                 _%$%tl417892417985%_
                                                 _%$%e417893417988%_
                                                 _%$%hd417894417991%_
                                                 _%$%tl417895417993%_
                                                 _%$%e417896417996%_
                                                 _%$%hd417897417999%_
                                                 _%$%tl417898418001%_
                                                 _%$%e417899418004%_
                                                 _%$%hd417900418007%_
                                                 _%$%tl417901418009%_
                                                 _%$%e417902418012%_
                                                 _%$%hd417903418015%_
                                                 _%$%tl417904418017%_
                                                 _%$%e417905418020%_
                                                 _%$%hd417906418023%_
                                                 _%$%tl417907418025%_)
                                          (let ((_%$%g417871418028%_
                                                 _%$%hd417906418023%_)
                                                (_%$%g417872418029%_
                                                 _%$%hd417897417999%_)
                                                (_%$%g417873418030%_
                                                 _%$%hd417882417959%_)
                                                (_%$%g417874418031%_
                                                 _%$%hd417879417951%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gxc#compile-free-identifier=?
                                                   _%$%g417872418029%_
                                                   _%negation-id417610%_))
                                                (_%__kont429921429922%_
                                                 _%$%g417871418028%_
                                                 _%$%g417872418029%_
                                                 _%$%g417873418030%_
                                                 _%$%g417874418031%_)
                                                (_%__kont429923429924%_))))))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%__stx429919429920%_))
                                       (let ((_%$%e417875417940%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%__stx429919429920%_))))
                                         (let ((_%$%tl417877417945%_
                                                (##cdr _%$%e417875417940%_))
                                               (_%$%hd417876417943%_
                                                (##car _%$%e417875417940%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#identifier?
                                                  _%$%hd417876417943%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-eq?
                                                      '%#if
                                                      _%$%hd417876417943%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl417877417945%_))
                                                       (let ((_%$%e417878417948%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl417877417945%_))))
                 (let ((_%$%tl417880417953%_ (##cdr _%$%e417878417948%_))
                       (_%$%hd417879417951%_ (##car _%$%e417878417948%_)))
                   (if (let () (##fast-call gx#stx-pair? _%$%tl417880417953%_))
                       (let ((_%$%e417881417956%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl417880417953%_))))
                         (let ((_%$%tl417883417961%_
                                (##cdr _%$%e417881417956%_))
                               (_%$%hd417882417959%_
                                (##car _%$%e417881417956%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%tl417883417961%_))
                               (let ((_%$%e417884417964%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%tl417883417961%_))))
                                 (let ((_%$%tl417886417969%_
                                        (##cdr _%$%e417884417964%_))
                                       (_%$%hd417885417967%_
                                        (##car _%$%e417884417964%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd417885417967%_))
                                       (let ((_%$%e417887417972%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd417885417967%_))))
                                         (let ((_%$%tl417889417977%_
                                                (##cdr _%$%e417887417972%_))
                                               (_%$%hd417888417975%_
                                                (##car _%$%e417887417972%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#identifier?
                                                  _%$%hd417888417975%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-eq?
                                                      '%#call
                                                      _%$%hd417888417975%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl417889417977%_))
                                                       (let ((_%$%e417890417980%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl417889417977%_))))
                 (let ((_%$%tl417892417985%_ (##cdr _%$%e417890417980%_))
                       (_%$%hd417891417983%_ (##car _%$%e417890417980%_)))
                   (if (let () (##fast-call gx#stx-pair? _%$%hd417891417983%_))
                       (let ((_%$%e417893417988%_
                              (let ()
                                (##fast-call gx#stx-e _%$%hd417891417983%_))))
                         (let ((_%$%tl417895417993%_
                                (##cdr _%$%e417893417988%_))
                               (_%$%hd417894417991%_
                                (##car _%$%e417893417988%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#identifier?
                                  _%$%hd417894417991%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-eq?
                                      '%#ref
                                      _%$%hd417894417991%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%tl417895417993%_))
                                       (let ((_%$%e417896417996%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%tl417895417993%_))))
                                         (let ((_%$%tl417898418001%_
                                                (##cdr _%$%e417896417996%_))
                                               (_%$%hd417897417999%_
                                                (##car _%$%e417896417996%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-null?
                                                  _%$%tl417898418001%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl417892417985%_))
                                                   (let ((_%$%e417899418004%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl417892417985%_))))
                                                     (let ((_%$%tl417901418009%_
                                                            (##cdr _%$%e417899418004%_))
                                                           (_%$%hd417900418007%_
                                                            (##car _%$%e417899418004%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%hd417900418007%_))
                                                           (let ((_%$%e417902418012%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%hd417900418007%_))))
                     (let ((_%$%tl417904418017%_ (##cdr _%$%e417902418012%_))
                           (_%$%hd417903418015%_ (##car _%$%e417902418012%_)))
                       (if (let ()
                             (##fast-call gx#identifier? _%$%hd417903418015%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-eq?
                                  '%#ref
                                  _%$%hd417903418015%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%tl417904418017%_))
                                   (let ((_%$%e417905418020%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%tl417904418017%_))))
                                     (let ((_%$%tl417907418025%_
                                            (##cdr _%$%e417905418020%_))
                                           (_%$%hd417906418023%_
                                            (##car _%$%e417905418020%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-null?
                                              _%$%tl417907418025%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-null?
                                                  _%$%tl417901418009%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-null?
                                                      _%$%tl417886417969%_))
                                                   (_%__match430014430015%_
                                                    _%$%e417875417940%_
                                                    _%$%hd417876417943%_
                                                    _%$%tl417877417945%_
                                                    _%$%e417878417948%_
                                                    _%$%hd417879417951%_
                                                    _%$%tl417880417953%_
                                                    _%$%e417881417956%_
                                                    _%$%hd417882417959%_
                                                    _%$%tl417883417961%_
                                                    _%$%e417884417964%_
                                                    _%$%hd417885417967%_
                                                    _%$%tl417886417969%_
                                                    _%$%e417887417972%_
                                                    _%$%hd417888417975%_
                                                    _%$%tl417889417977%_
                                                    _%$%e417890417980%_
                                                    _%$%hd417891417983%_
                                                    _%$%tl417892417985%_
                                                    _%$%e417893417988%_
                                                    _%$%hd417894417991%_
                                                    _%$%tl417895417993%_
                                                    _%$%e417896417996%_
                                                    _%$%hd417897417999%_
                                                    _%$%tl417898418001%_
                                                    _%$%e417899418004%_
                                                    _%$%hd417900418007%_
                                                    _%$%tl417901418009%_
                                                    _%$%e417902418012%_
                                                    _%$%hd417903418015%_
                                                    _%$%tl417904418017%_
                                                    _%$%e417905418020%_
                                                    _%$%hd417906418023%_
                                                    _%$%tl417907418025%_)
                                                   (_%__kont429923429924%_))
                                               (_%__kont429923429924%_))
                                           (_%__kont429923429924%_))))
                                   (_%__kont429923429924%_))
                               (_%__kont429923429924%_))
                           (_%__kont429923429924%_))))
                   (_%__kont429923429924%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont429923429924%_))
                                               (_%__kont429923429924%_))))
                                       (_%__kont429923429924%_))
                                   (_%__kont429923429924%_))
                               (_%__kont429923429924%_))))
                       (_%__kont429923429924%_))))
               (_%__kont429923429924%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont429923429924%_))
                                               (_%__kont429923429924%_))))
                                       (_%__kont429923429924%_))))
                               (_%__kont429923429924%_))))
                       (_%__kont429923429924%_))))
               (_%__kont429923429924%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont429923429924%_))
                                               (_%__kont429923429924%_))))
                                       (_%__kont429923429924%_))))))))
                      (let* ((_%__match430274430275%_
                              (lambda (_%$%e417712417754%_
                                       _%$%hd417713417757%_
                                       _%$%tl417714417759%_
                                       _%$%e417715417762%_
                                       _%$%hd417716417765%_
                                       _%$%tl417717417767%_
                                       _%$%e417718417770%_
                                       _%$%hd417719417773%_
                                       _%$%tl417720417775%_
                                       _%$%e417721417778%_
                                       _%$%hd417722417781%_
                                       _%$%tl417723417783%_
                                       _%__splice430029430030%_
                                       _%$%target417724417786%_
                                       _%$%tl417726417788%_)
                                (letrec ((_%$%loop417727417791%_
                                          (lambda (_%$%hd417725417794%_
                                                   _%$%id417731417796%_)
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd417725417794%_))
                                                (let ((_%$%e417728417798%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd417725417794%_))))
                                                  (let ((_%$%lp-tl417730417803%_
                                                         (##cdr _%$%e417728417798%_))
                                                        (_%$%lp-hd417729417801%_
                                                         (##car _%$%e417728417798%_)))
                                                    (let ((__tmp430725
                                                           (cons _%$%lp-hd417729417801%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%id417731417796%_)))
              (declare (not safe))
              (_%$%loop417727417791%_ _%$%lp-tl417730417803%_ __tmp430725))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%id417732417806%_
                                                       (reverse _%$%id417731417796%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl417723417783%_))
                                                      (let ((_%$%e417733417808%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl417723417783%_))))
                                                        (let ((_%$%tl417735417813%_
                                                               (##cdr _%$%e417733417808%_))
                                                              (_%$%hd417734417811%_
                                                               (##car _%$%e417733417808%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl417735417813%_))
                      (if (let ()
                            (##fast-call
                             gx#stx-pair/null?
                             _%$%tl417717417767%_))
                          (let ((_%__splice430031430032%_
                                 (let ()
                                   (##fast-call
                                    gx#syntax-split-splice->vector
                                    _%$%tl417717417767%_
                                    '0))))
                            (let ((_%$%tl417738417818%_
                                   (##vector-ref _%__splice430031430032%_ '1))
                                  (_%$%target417736417816%_
                                   (##vector-ref _%__splice430031430032%_ '0)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl417738417818%_))
                                  (letrec ((_%$%loop417739417821%_
                                            (lambda (_%$%hd417737417824%_
                                                     _%$%arg417743417826%_)
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%hd417737417824%_))
                                                  (let ((_%$%e417740417828%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%hd417737417824%_))))
                                                    (let ((_%$%lp-tl417742417833%_
                                                           (##cdr _%$%e417740417828%_))
                                                          (_%$%lp-hd417741417831%_
                                                           (##car _%$%e417740417828%_)))
                                                      (let ((__tmp430726
                                                             (cons _%$%lp-hd417741417831%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%arg417743417826%_)))
                (declare (not safe))
                (_%$%loop417739417821%_ _%$%lp-tl417742417833%_ __tmp430726))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%arg417744417836%_
                                                         (reverse _%$%arg417743417826%_)))
                                                    (_%__kont430027430028%_
                                                     _%$%arg417744417836%_
                                                     _%$%hd417734417811%_
                                                     _%$%id417732417806%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%loop417739417821%_
                                       _%$%target417736417816%_
                                       '())))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g417616417749%_)))))
                          (let () (declare (not safe)) (_%$%g417616417749%_)))
                      (let () (declare (not safe)) (_%$%g417616417749%_)))))
              (let () (declare (not safe)) (_%$%g417616417749%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop417727417791%_
                                     _%$%target417724417786%_
                                     '())))))
                             (_%__match430242430243%_
                              (lambda (_%$%e417712417754%_
                                       _%$%hd417713417757%_
                                       _%$%tl417714417759%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#call
                                       _%$%hd417713417757%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl417714417759%_))
                                        (let ((_%$%e417715417762%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl417714417759%_))))
                                          (let ((_%$%tl417717417767%_
                                                 (##cdr _%$%e417715417762%_))
                                                (_%$%hd417716417765%_
                                                 (##car _%$%e417715417762%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd417716417765%_))
                                                (let ((_%$%e417718417770%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd417716417765%_))))
                                                  (let ((_%$%tl417720417775%_
                                                         (##cdr _%$%e417718417770%_))
                                                        (_%$%hd417719417773%_
                                                         (##car _%$%e417718417770%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd417719417773%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#lambda
                                                               _%$%hd417719417773%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl417720417775%_))
                        (let ((_%$%e417721417778%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl417720417775%_))))
                          (let ((_%$%tl417723417783%_
                                 (##cdr _%$%e417721417778%_))
                                (_%$%hd417722417781%_
                                 (##car _%$%e417721417778%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair/null?
                                   _%$%hd417722417781%_))
                                (let ((_%__splice430029430030%_
                                       (let ()
                                         (##fast-call
                                          gx#syntax-split-splice->vector
                                          _%$%hd417722417781%_
                                          '0))))
                                  (let ((_%$%tl417726417788%_
                                         (##vector-ref
                                          _%__splice430029430030%_
                                          '1))
                                        (_%$%target417724417786%_
                                         (##vector-ref
                                          _%__splice430029430030%_
                                          '0)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl417726417788%_))
                                        (_%__match430274430275%_
                                         _%$%e417712417754%_
                                         _%$%hd417713417757%_
                                         _%$%tl417714417759%_
                                         _%$%e417715417762%_
                                         _%$%hd417716417765%_
                                         _%$%tl417717417767%_
                                         _%$%e417718417770%_
                                         _%$%hd417719417773%_
                                         _%$%tl417720417775%_
                                         _%$%e417721417778%_
                                         _%$%hd417722417781%_
                                         _%$%tl417723417783%_
                                         _%__splice430029430030%_
                                         _%$%target417724417786%_
                                         _%$%tl417726417788%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g417616417749%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g417616417749%_)))))
                        (let () (declare (not safe)) (_%$%g417616417749%_)))
                    (let () (declare (not safe)) (_%$%g417616417749%_)))
                (let () (declare (not safe)) (_%$%g417616417749%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g417616417749%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g417616417749%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g417616417749%_)))))
                             (_%__match430188430189%_
                              (lambda (_%$%e417688418120%_
                                       _%$%hd417689418123%_
                                       _%$%tl417690418125%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#letrec-values
                                       _%$%hd417689418123%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl417690418125%_))
                                        (let ((_%$%e417691418128%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl417690418125%_))))
                                          (let ((_%$%tl417693418133%_
                                                 (##cdr _%$%e417691418128%_))
                                                (_%$%hd417692418131%_
                                                 (##car _%$%e417691418128%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd417692418131%_))
                                                (let ((_%$%e417694418136%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd417692418131%_))))
                                                  (let ((_%$%tl417696418141%_
                                                         (##cdr _%$%e417694418136%_))
                                                        (_%$%hd417695418139%_
                                                         (##car _%$%e417694418136%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd417695418139%_))
                                                        (let ((_%$%e417697418144%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd417695418139%_))))
                  (let ((_%$%tl417699418149%_ (##cdr _%$%e417697418144%_))
                        (_%$%hd417698418147%_ (##car _%$%e417697418144%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd417698418147%_))
                        (let ((_%$%e417700418152%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd417698418147%_))))
                          (let ((_%$%tl417702418157%_
                                 (##cdr _%$%e417700418152%_))
                                (_%$%hd417701418155%_
                                 (##car _%$%e417700418152%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl417702418157%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl417699418149%_))
                                    (let ((_%$%e417703418160%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl417699418149%_))))
                                      (let ((_%$%tl417705418165%_
                                             (##cdr _%$%e417703418160%_))
                                            (_%$%hd417704418163%_
                                             (##car _%$%e417703418160%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl417705418165%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl417696418141%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl417693418133%_))
                                                    (let ((_%$%e417706418168%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl417693418133%_))))
                                                      (let ((_%$%tl417708418173%_
                                                             (##cdr _%$%e417706418168%_))
                                                            (_%$%hd417707418171%_
                                                             (##car _%$%e417706418168%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl417708418173%_))
                                                            (_%__kont430025430026%_
                                                             _%$%hd417707418171%_
                                                             _%$%hd417704418163%_
                                                             _%$%hd417701418155%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%g417616417749%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g417616417749%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g417616417749%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g417616417749%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g417616417749%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g417616417749%_)))))
                        (let () (declare (not safe)) (_%$%g417616417749%_)))))
                (let () (declare (not safe)) (_%$%g417616417749%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g417616417749%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g417616417749%_)))
                                    (_%__match430242430243%_
                                     _%$%e417688418120%_
                                     _%$%hd417689418123%_
                                     _%$%tl417690418125%_))))
                             (_%__match430172430173%_
                              (lambda (_%$%e417676418208%_
                                       _%$%hd417677418211%_
                                       _%$%tl417678418213%_
                                       _%$%e417679418216%_
                                       _%$%hd417680418219%_
                                       _%$%tl417681418221%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl417681418221%_))
                                    (let ((_%$%e417682418224%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl417681418221%_))))
                                      (let ((_%$%tl417684418229%_
                                             (##cdr _%$%e417682418224%_))
                                            (_%$%hd417683418227%_
                                             (##car _%$%e417682418224%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl417684418229%_))
                                            (_%__kont430023430024%_
                                             _%$%hd417683418227%_
                                             _%$%hd417680418219%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g417616417749%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g417616417749%_)))))
                             (_%__match430156430157%_
                              (lambda (_%$%e417638418254%_
                                       _%$%hd417639418257%_
                                       _%$%tl417640418259%_
                                       _%$%e417641418262%_
                                       _%$%hd417642418265%_
                                       _%$%tl417643418267%_
                                       _%$%e417644418270%_
                                       _%$%hd417645418273%_
                                       _%$%tl417646418275%_
                                       _%$%e417647418278%_
                                       _%$%hd417648418281%_
                                       _%$%tl417649418283%_
                                       _%$%e417650418286%_
                                       _%$%hd417651418289%_
                                       _%$%tl417652418291%_
                                       _%$%e417653418294%_
                                       _%$%hd417654418297%_
                                       _%$%tl417655418299%_
                                       _%$%e417656418302%_
                                       _%$%hd417657418305%_
                                       _%$%tl417658418307%_
                                       _%$%e417659418310%_
                                       _%$%hd417660418313%_
                                       _%$%tl417661418315%_
                                       _%$%e417662418318%_
                                       _%$%hd417663418321%_
                                       _%$%tl417664418323%_
                                       _%$%e417665418326%_
                                       _%$%hd417666418329%_
                                       _%$%tl417667418331%_
                                       _%$%e417668418334%_
                                       _%$%hd417669418337%_
                                       _%$%tl417670418339%_
                                       _%$%e417671418342%_
                                       _%$%hd417672418345%_
                                       _%$%tl417673418347%_)
                                (let ((_%$%g417633418350%_
                                       _%$%hd417672418345%_)
                                      (_%$%g417634418351%_
                                       _%$%tl417664418323%_)
                                      (_%$%g417635418352%_
                                       _%$%hd417669418337%_)
                                      (_%$%g417636418353%_
                                       _%$%hd417654418297%_)
                                      (_%$%g417637418354%_
                                       _%$%hd417651418289%_))
                                  (if (let ()
                                        (##fast-call
                                         gxc#runtime-identifier=?
                                         _%$%g417635418352%_
                                         'gx#syntax-split-splice))
                                      (_%__kont430021430022%_
                                       _%$%g417633418350%_
                                       _%$%g417634418351%_
                                       _%$%g417635418352%_
                                       _%$%g417636418353%_
                                       _%$%g417637418354%_)
                                      (_%__kont430023430024%_
                                       _%$%hd417672418345%_
                                       _%$%hd417642418265%_)))))
                             (_%__match430070430071%_
                              (lambda (_%$%e417638418254%_
                                       _%$%hd417639418257%_
                                       _%$%tl417640418259%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#let-values
                                       _%$%hd417639418257%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl417640418259%_))
                                        (let ((_%$%e417641418262%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl417640418259%_))))
                                          (let ((_%$%tl417643418267%_
                                                 (##cdr _%$%e417641418262%_))
                                                (_%$%hd417642418265%_
                                                 (##car _%$%e417641418262%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd417642418265%_))
                                                (let ((_%$%e417644418270%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd417642418265%_))))
                                                  (let ((_%$%tl417646418275%_
                                                         (##cdr _%$%e417644418270%_))
                                                        (_%$%hd417645418273%_
                                                         (##car _%$%e417644418270%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd417645418273%_))
                                                        (let ((_%$%e417647418278%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd417645418273%_))))
                  (let ((_%$%tl417649418283%_ (##cdr _%$%e417647418278%_))
                        (_%$%hd417648418281%_ (##car _%$%e417647418278%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd417648418281%_))
                        (let ((_%$%e417650418286%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd417648418281%_))))
                          (let ((_%$%tl417652418291%_
                                 (##cdr _%$%e417650418286%_))
                                (_%$%hd417651418289%_
                                 (##car _%$%e417650418286%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl417652418291%_))
                                (let ((_%$%e417653418294%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl417652418291%_))))
                                  (let ((_%$%tl417655418299%_
                                         (##cdr _%$%e417653418294%_))
                                        (_%$%hd417654418297%_
                                         (##car _%$%e417653418294%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl417655418299%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl417649418283%_))
                                            (let ((_%$%e417656418302%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl417649418283%_))))
                                              (let ((_%$%tl417658418307%_
                                                     (##cdr _%$%e417656418302%_))
                                                    (_%$%hd417657418305%_
                                                     (##car _%$%e417656418302%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd417657418305%_))
                                                    (let ((_%$%e417659418310%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd417657418305%_))))
                                                      (let ((_%$%tl417661418315%_
                                                             (##cdr _%$%e417659418310%_))
                                                            (_%$%hd417660418313%_
                                                             (##car _%$%e417659418310%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd417660418313%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#stx-eq?
                           '%#call
                           _%$%hd417660418313%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl417661418315%_))
                            (let ((_%$%e417662418318%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl417661418315%_))))
                              (let ((_%$%tl417664418323%_
                                     (##cdr _%$%e417662418318%_))
                                    (_%$%hd417663418321%_
                                     (##car _%$%e417662418318%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd417663418321%_))
                                    (let ((_%$%e417665418326%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd417663418321%_))))
                                      (let ((_%$%tl417667418331%_
                                             (##cdr _%$%e417665418326%_))
                                            (_%$%hd417666418329%_
                                             (##car _%$%e417665418326%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd417666418329%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#ref
                                                   _%$%hd417666418329%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl417667418331%_))
                                                    (let ((_%$%e417668418334%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl417667418331%_))))
                                                      (let ((_%$%tl417670418339%_
                                                             (##cdr _%$%e417668418334%_))
                                                            (_%$%hd417669418337%_
                                                             (##car _%$%e417668418334%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl417670418339%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-null? _%$%tl417658418307%_))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl417646418275%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl417643418267%_))
                                (let ((_%$%e417671418342%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl417643418267%_))))
                                  (let ((_%$%tl417673418347%_
                                         (##cdr _%$%e417671418342%_))
                                        (_%$%hd417672418345%_
                                         (##car _%$%e417671418342%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl417673418347%_))
                                        (_%__match430156430157%_
                                         _%$%e417638418254%_
                                         _%$%hd417639418257%_
                                         _%$%tl417640418259%_
                                         _%$%e417641418262%_
                                         _%$%hd417642418265%_
                                         _%$%tl417643418267%_
                                         _%$%e417644418270%_
                                         _%$%hd417645418273%_
                                         _%$%tl417646418275%_
                                         _%$%e417647418278%_
                                         _%$%hd417648418281%_
                                         _%$%tl417649418283%_
                                         _%$%e417650418286%_
                                         _%$%hd417651418289%_
                                         _%$%tl417652418291%_
                                         _%$%e417653418294%_
                                         _%$%hd417654418297%_
                                         _%$%tl417655418299%_
                                         _%$%e417656418302%_
                                         _%$%hd417657418305%_
                                         _%$%tl417658418307%_
                                         _%$%e417659418310%_
                                         _%$%hd417660418313%_
                                         _%$%tl417661418315%_
                                         _%$%e417662418318%_
                                         _%$%hd417663418321%_
                                         _%$%tl417664418323%_
                                         _%$%e417665418326%_
                                         _%$%hd417666418329%_
                                         _%$%tl417667418331%_
                                         _%$%e417668418334%_
                                         _%$%hd417669418337%_
                                         _%$%tl417670418339%_
                                         _%$%e417671418342%_
                                         _%$%hd417672418345%_
                                         _%$%tl417673418347%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g417616417749%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g417616417749%_)))
                            (_%__match430172430173%_
                             _%$%e417638418254%_
                             _%$%hd417639418257%_
                             _%$%tl417640418259%_
                             _%$%e417641418262%_
                             _%$%hd417642418265%_
                             _%$%tl417643418267%_))
                        (_%__match430172430173%_
                         _%$%e417638418254%_
                         _%$%hd417639418257%_
                         _%$%tl417640418259%_
                         _%$%e417641418262%_
                         _%$%hd417642418265%_
                         _%$%tl417643418267%_))
                    (_%__match430172430173%_
                     _%$%e417638418254%_
                     _%$%hd417639418257%_
                     _%$%tl417640418259%_
                     _%$%e417641418262%_
                     _%$%hd417642418265%_
                     _%$%tl417643418267%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match430172430173%_
                                                     _%$%e417638418254%_
                                                     _%$%hd417639418257%_
                                                     _%$%tl417640418259%_
                                                     _%$%e417641418262%_
                                                     _%$%hd417642418265%_
                                                     _%$%tl417643418267%_))
                                                (_%__match430172430173%_
                                                 _%$%e417638418254%_
                                                 _%$%hd417639418257%_
                                                 _%$%tl417640418259%_
                                                 _%$%e417641418262%_
                                                 _%$%hd417642418265%_
                                                 _%$%tl417643418267%_))
                                            (_%__match430172430173%_
                                             _%$%e417638418254%_
                                             _%$%hd417639418257%_
                                             _%$%tl417640418259%_
                                             _%$%e417641418262%_
                                             _%$%hd417642418265%_
                                             _%$%tl417643418267%_))))
                                    (_%__match430172430173%_
                                     _%$%e417638418254%_
                                     _%$%hd417639418257%_
                                     _%$%tl417640418259%_
                                     _%$%e417641418262%_
                                     _%$%hd417642418265%_
                                     _%$%tl417643418267%_))))
                            (_%__match430172430173%_
                             _%$%e417638418254%_
                             _%$%hd417639418257%_
                             _%$%tl417640418259%_
                             _%$%e417641418262%_
                             _%$%hd417642418265%_
                             _%$%tl417643418267%_))
                        (_%__match430172430173%_
                         _%$%e417638418254%_
                         _%$%hd417639418257%_
                         _%$%tl417640418259%_
                         _%$%e417641418262%_
                         _%$%hd417642418265%_
                         _%$%tl417643418267%_))
                    (_%__match430172430173%_
                     _%$%e417638418254%_
                     _%$%hd417639418257%_
                     _%$%tl417640418259%_
                     _%$%e417641418262%_
                     _%$%hd417642418265%_
                     _%$%tl417643418267%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match430172430173%_
                                                     _%$%e417638418254%_
                                                     _%$%hd417639418257%_
                                                     _%$%tl417640418259%_
                                                     _%$%e417641418262%_
                                                     _%$%hd417642418265%_
                                                     _%$%tl417643418267%_))))
                                            (_%__match430172430173%_
                                             _%$%e417638418254%_
                                             _%$%hd417639418257%_
                                             _%$%tl417640418259%_
                                             _%$%e417641418262%_
                                             _%$%hd417642418265%_
                                             _%$%tl417643418267%_))
                                        (_%__match430172430173%_
                                         _%$%e417638418254%_
                                         _%$%hd417639418257%_
                                         _%$%tl417640418259%_
                                         _%$%e417641418262%_
                                         _%$%hd417642418265%_
                                         _%$%tl417643418267%_))))
                                (_%__match430172430173%_
                                 _%$%e417638418254%_
                                 _%$%hd417639418257%_
                                 _%$%tl417640418259%_
                                 _%$%e417641418262%_
                                 _%$%hd417642418265%_
                                 _%$%tl417643418267%_))))
                        (_%__match430172430173%_
                         _%$%e417638418254%_
                         _%$%hd417639418257%_
                         _%$%tl417640418259%_
                         _%$%e417641418262%_
                         _%$%hd417642418265%_
                         _%$%tl417643418267%_))))
                (_%__match430172430173%_
                 _%$%e417638418254%_
                 _%$%hd417639418257%_
                 _%$%tl417640418259%_
                 _%$%e417641418262%_
                 _%$%hd417642418265%_
                 _%$%tl417643418267%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match430172430173%_
                                                 _%$%e417638418254%_
                                                 _%$%hd417639418257%_
                                                 _%$%tl417640418259%_
                                                 _%$%e417641418262%_
                                                 _%$%hd417642418265%_
                                                 _%$%tl417643418267%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g417616417749%_)))
                                    (_%__match430188430189%_
                                     _%$%e417638418254%_
                                     _%$%hd417639418257%_
                                     _%$%tl417640418259%_)))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx430017430018%_))
                            (let ((_%$%e417621418403%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx430017430018%_))))
                              (let ((_%$%tl417623418408%_
                                     (##cdr _%$%e417621418403%_))
                                    (_%$%hd417622418406%_
                                     (##car _%$%e417621418403%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd417622418406%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#if
                                           _%$%hd417622418406%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl417623418408%_))
                                            (let ((_%$%e417624418411%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl417623418408%_))))
                                              (let ((_%$%tl417626418416%_
                                                     (##cdr _%$%e417624418411%_))
                                                    (_%$%hd417625418414%_
                                                     (##car _%$%e417624418411%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl417626418416%_))
                                                    (let ((_%$%e417627418419%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl417626418416%_))))
                                                      (let ((_%$%tl417629418424%_
                                                             (##cdr _%$%e417627418419%_))
                                                            (_%$%hd417628418422%_
                                                             (##car _%$%e417627418419%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl417629418424%_))
                                                            (let ((_%$%e417630418427%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl417629418424%_))))
                      (let ((_%$%tl417632418432%_ (##cdr _%$%e417630418427%_))
                            (_%$%hd417631418430%_ (##car _%$%e417630418427%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl417632418432%_))
                            (_%__kont430019430020%_
                             _%$%hd417631418430%_
                             _%$%hd417628418422%_
                             _%$%hd417625418414%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g417616417749%_)))))
                    (let () (declare (not safe)) (_%$%g417616417749%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g417616417749%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g417616417749%_)))
                                        (_%__match430070430071%_
                                         _%$%e417621418403%_
                                         _%$%hd417622418406%_
                                         _%$%tl417623418408%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g417616417749%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g417616417749%_))))))))
               (_%xform-loop-e417226%_
                (lambda (_%expr417435%_
                         _%kont-id417436%_
                         _%kont-box417437%_
                         _%negation-id417438%_)
                  (let* ((_%$%g417440417480%_
                          (lambda (_%$%g417441417477%_)
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g417441417477%_))))
                         (_%$%g417439417604%_
                          (lambda (_%$%g417441417483%_)
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%g417441417483%_))
                                (let ((_%$%e417446417485%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g417441417483%_))))
                                  (let ((_%$%hd417447417488%_
                                         (##car _%$%e417446417485%_))
                                        (_%$%tl417448417490%_
                                         (##cdr _%$%e417446417485%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd417447417488%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#lambda
                                               _%$%hd417447417488%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl417448417490%_))
                                                (let ((_%$%e417449417493%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl417448417490%_))))
                                                  (let ((_%$%hd417450417496%_
                                                         (##car _%$%e417449417493%_))
                                                        (_%$%tl417451417498%_
                                                         (##cdr _%$%e417449417493%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair/null?
                                                           _%$%hd417450417496%_))
                                                        (let ((_g430727_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call
                          gx#syntax-split-splice
                          _%$%hd417450417496%_
                          '0))))
                  (begin
                    #!void
                    (let ((_%$%target417452417501%_ (##values-ref _g430727_ 0))
                          (_%$%tl417454417503%_ (##values-ref _g430727_ 1)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl417454417503%_))
                          (letrec ((_%$%loop417455417506%_
                                    (lambda (_%$%hd417453417509%_
                                             _%$%id417459417511%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%hd417453417509%_))
                                          (let ((_%$%e417456417513%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%hd417453417509%_))))
                                            (let ((_%$%lp-hd417457417516%_
                                                   (##car _%$%e417456417513%_))
                                                  (_%$%lp-tl417458417518%_
                                                   (##cdr _%$%e417456417513%_)))
                                              (let ((__tmp430728
                                                     (cons _%$%lp-hd417457417516%_
                                                           _%$%id417459417511%_)))
                                                (declare (not safe))
                                                (_%$%loop417455417506%_
                                                 _%$%lp-tl417458417518%_
                                                 __tmp430728))))
                                          (let ((_%$%id417460417521%_
                                                 (reverse _%$%id417459417511%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl417451417498%_))
                                                (let ((_%$%e417461417523%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl417451417498%_))))
                                                  (let ((_%$%hd417462417526%_
                                                         (##car _%$%e417461417523%_))
                                                        (_%$%tl417463417528%_
                                                         (##cdr _%$%e417461417523%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd417462417526%_))
                                                        (let ((_%$%e417464417531%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd417462417526%_))))
                  (let ((_%$%hd417465417534%_ (##car _%$%e417464417531%_))
                        (_%$%tl417466417536%_ (##cdr _%$%e417464417531%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd417465417534%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#if
                               _%$%hd417465417534%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl417466417536%_))
                                (let ((_%$%e417467417539%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl417466417536%_))))
                                  (let ((_%$%hd417468417542%_
                                         (##car _%$%e417467417539%_))
                                        (_%$%tl417469417544%_
                                         (##cdr _%$%e417467417539%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl417469417544%_))
                                        (let ((_%$%e417470417547%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl417469417544%_))))
                                          (let ((_%$%hd417471417550%_
                                                 (##car _%$%e417470417547%_))
                                                (_%$%tl417472417552%_
                                                 (##cdr _%$%e417470417547%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl417472417552%_))
                                                (let ((_%$%e417473417555%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl417472417552%_))))
                                                  (let ((_%$%hd417474417558%_
                                                         (##car _%$%e417473417555%_))
                                                        (_%$%tl417475417560%_
                                                         (##cdr _%$%e417473417555%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl417475417560%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl417463417528%_))
                                                            (let ((_%E417595%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (declare (not safe))
                             (_%xform-e417225%_
                              _%$%hd417474417558%_
                              _%kont-id417436%_
                              _%kont-box417437%_
                              _%negation-id417438%_))))
                      (cons '%#lambda
                            (cons (let ((__tmp430729
                                         (lambda (_%$%g417596417599%_
                                                  _%$%g417597417601%_)
                                           (cons _%$%g417596417599%_
                                                 _%$%g417597417601%_))))
                                    (##fast-call
                                     foldr__0
                                     __tmp430729
                                     '()
                                     _%$%id417460417521%_))
                                  (cons (cons '%#if
                                              (cons _%$%hd417468417542%_
                                                    (cons _%$%hd417471417550%_
                                                          (cons _%E417595%_
                                                                '()))))
                                        '()))))
                    (let ()
                      (declare (not safe))
                      (_%$%g417440417480%_ _%$%g417441417483%_)))
                (let ()
                  (declare (not safe))
                  (_%$%g417440417480%_ _%$%g417441417483%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g417440417480%_
                                                   _%$%g417441417483%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g417440417480%_
                                           _%$%g417441417483%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g417440417480%_ _%$%g417441417483%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g417440417480%_ _%$%g417441417483%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%g417440417480%_ _%$%g417441417483%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g417440417480%_ _%$%g417441417483%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g417440417480%_
                                                   _%$%g417441417483%_))))))))
                            (let ()
                              (declare (not safe))
                              (_%$%loop417455417506%_
                               _%$%target417452417501%_
                               '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g417440417480%_ _%$%g417441417483%_))))))
                (let ()
                  (declare (not safe))
                  (_%$%g417440417480%_ _%$%g417441417483%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g417440417480%_
                                                   _%$%g417441417483%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g417440417480%_
                                               _%$%g417441417483%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g417440417480%_
                                           _%$%g417441417483%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g417440417480%_
                                   _%$%g417441417483%_))))))
                    (declare (not safe))
                    (_%$%g417439417604%_ _%expr417435%_))))
               (_%clause-e417227%_
                (lambda (_%clause-lambda417305%_
                         _%kont-id417306%_
                         _%rest417307%_)
                  (letrec* ((_%kont-box417309%_ (box '#f)))
                    (let* ((_%negation-id417353%_
                            (let* ((_%$%rest417314417324%_ _%rest417307%_)
                                   (_%$%else417316417332%_
                                    (lambda () _%negation-id417223%_))
                                   (_%$%K417318417338%_
                                    (lambda (_%clause417335%_
                                             _%clause-id417336%_)
                                      _%clause-id417336%_)))
                              (if (pair? _%$%rest417314417324%_)
                                  (let ((_%$%hd417319417341%_
                                         (##car _%$%rest417314417324%_)))
                                    (if (pair? _%$%hd417319417341%_)
                                        (let ((_%$%hd417321417344%_
                                               (##car _%$%hd417319417341%_))
                                              (_%$%tl417322417346%_
                                               (##cdr _%$%hd417319417341%_)))
                                          (let* ((_%clause-id417349%_
                                                  _%$%hd417321417344%_)
                                                 (_%clause417351%_
                                                  _%$%tl417322417346%_))
                                            (declare (not safe))
                                            (_%$%K417318417338%_
                                             _%clause417351%_
                                             _%clause-id417349%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else417316417332%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else417316417332%_)))))
                           (_%$%g417355417375%_
                            (lambda (_%$%g417356417372%_)
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%$%g417356417372%_))))
                           (_%$%g417354417432%_
                            (lambda (_%$%g417356417378%_)
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%g417356417378%_))
                                  (let ((_%$%e417359417380%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%g417356417378%_))))
                                    (let ((_%$%hd417360417383%_
                                           (##car _%$%e417359417380%_))
                                          (_%$%tl417361417385%_
                                           (##cdr _%$%e417359417380%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#identifier?
                                             _%$%hd417360417383%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#lambda
                                                 _%$%hd417360417383%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl417361417385%_))
                                                  (let ((_%$%e417362417388%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl417361417385%_))))
                                                    (let ((_%$%hd417363417391%_
                                                           (##car _%$%e417362417388%_))
                                                          (_%$%tl417364417393%_
                                                           (##cdr _%$%e417362417388%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd417363417391%_))
                                                          (let ((_%$%e417365417396%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd417363417391%_))))
                    (let ((_%$%hd417366417399%_ (##car _%$%e417365417396%_))
                          (_%$%tl417367417401%_ (##cdr _%$%e417365417396%_)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl417367417401%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl417364417393%_))
                              (let ((_%$%e417368417404%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl417364417393%_))))
                                (let ((_%$%hd417369417407%_
                                       (##car _%$%e417368417404%_))
                                      (_%$%tl417370417409%_
                                       (##cdr _%$%e417368417404%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl417370417409%_))
                                      (let ((_%body417430%_
                                             (let ()
                                               (declare (not safe))
                                               (_%xform-e417225%_
                                                _%$%hd417369417407%_
                                                _%kont-id417306%_
                                                _%kont-box417309%_
                                                _%negation-id417353%_))))
                                        (values (cons '%#lambda
                                                      (cons (cons _%$%hd417366417399%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '())
                    (cons _%body417430%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (unbox _%kont-box417309%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g417355417375%_
                                         _%$%g417356417378%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g417355417375%_ _%$%g417356417378%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%g417355417375%_ _%$%g417356417378%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g417355417375%_ _%$%g417356417378%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g417355417375%_
                                                     _%$%g417356417378%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g417355417375%_
                                                 _%$%g417356417378%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g417355417375%_
                                             _%$%g417356417378%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g417355417375%_
                                     _%$%g417356417378%_))))))
                      (declare (not safe))
                      (_%$%g417354417432%_ _%clause-lambda417305%_))))))
        (let _%lp417229%_ ((_%rest417231%_ _%clauses417222%_)
                           (_%clauses417232%_ '())
                           (_%konts417233%_ '()))
          (let* ((_%$%rest417234417242%_ _%rest417231%_)
                 (_%$%else417236417250%_
                  (lambda ()
                    (values (reverse _%clauses417232%_)
                            (reverse _%konts417233%_))))
                 (_%$%K417238417293%_
                  (lambda (_%rest417253%_ _%clause417254%_)
                    (let* ((_%$%clause417255417262%_ _%clause417254%_)
                           (_%$%E417257417265%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (error '"No clause matching"
                                       _%$%clause417255417262%_
                                       '([clause-id . clause-lambda])))
                              '#!void))
                           (_%$%K417258417281%_
                            (lambda (_%clause-lambda417268%_
                                     _%clause-id417269%_)
                              (let* ((_%id417271%_
                                      (let ((__tmp430730 (##gensym '__kont)))
                                        (##fast-call
                                         make-symbol__0
                                         __tmp430730)))
                                     (_%id417273%_
                                      (let ()
                                        (##fast-call
                                         gx#core-quote-syntax__0
                                         _%id417271%_)))
                                     (_%_417275%_
                                      (let ()
                                        (##fast-call
                                         gxc#compile-bind-runtime!
                                         _%id417273%_)))
                                     (_g430731_
                                      (let ()
                                        (declare (not safe))
                                        (_%clause-e417227%_
                                         _%clause-lambda417268%_
                                         _%id417273%_
                                         _%rest417253%_))))
                                (begin
                                  #!void
                                  (let ((_%clause-lambda417277%_
                                         (##values-ref _g430731_ 0))
                                        (_%kont417278%_
                                         (##values-ref _g430731_ 1)))
                                    (let ((__tmp430733
                                           (cons (cons _%clause-id417269%_
                                                       _%clause-lambda417277%_)
                                                 _%clauses417232%_))
                                          (__tmp430732
                                           (cons (cons _%id417273%_
                                                       _%kont417278%_)
                                                 _%konts417233%_)))
                                      (declare (not safe))
                                      (_%lp417229%_
                                       _%rest417253%_
                                       __tmp430733
                                       __tmp430732))))))))
                      (if (pair? _%$%clause417255417262%_)
                          (let ((_%$%hd417259417284%_
                                 (##car _%$%clause417255417262%_))
                                (_%$%tl417260417286%_
                                 (##cdr _%$%clause417255417262%_)))
                            (let* ((_%clause-id417289%_ _%$%hd417259417284%_)
                                   (_%clause-lambda417291%_
                                    _%$%tl417260417286%_))
                              (declare (not safe))
                              (_%$%K417258417281%_
                               _%clause-lambda417291%_
                               _%clause-id417289%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%E417257417265%_)))))))
            (if (pair? _%$%rest417234417242%_)
                (let ((_%$%hd417239417296%_ (##car _%$%rest417234417242%_))
                      (_%$%tl417240417298%_ (##cdr _%$%rest417234417242%_)))
                  (let* ((_%clause417301%_ _%$%hd417239417296%_)
                         (_%rest417303%_ _%$%tl417240417298%_))
                    (declare (not safe))
                    (_%$%K417238417293%_ _%rest417303%_ _%clause417301%_)))
                (let () (declare (not safe)) (_%$%else417236417250%_))))))))
  (define gxc#optimize-syntax-case-closure
    (lambda (_%clause416571%_ _%negation416572%_ _%target416573%_)
      (letrec ((_%closure-e416575%_
                (lambda (_%expr416691%_)
                  (let* ((_%__stx430277430278%_ _%expr416691%_)
                         (_%$%g416698416813%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx430277430278%_)))))
                    (let ((_%__kont430279430280%_
                           (lambda (_%$%g416700417200%_
                                    _%$%g416701417201%_
                                    _%$%g416702417202%_)
                             (cons '%#if
                                   (cons _%$%g416702417202%_
                                         (cons (let ()
                                                 (declare (not safe))
                                                 (_%closure-e416575%_
                                                  _%$%g416701417201%_))
                                               (cons (let ()
                                                       (declare (not safe))
                                                       (_%closure-e416575%_
                                                        _%$%g416700417200%_))
                                                     '()))))))
                          (_%__kont430281430282%_
                           (lambda (_%$%g416715417148%_ _%$%g416716417149%_)
                             (cons '%#let-values
                                   (cons _%$%g416716417149%_
                                         (cons (let ()
                                                 (declare (not safe))
                                                 (_%closure-e416575%_
                                                  _%$%g416715417148%_))
                                               '())))))
                          (_%__kont430283430284%_
                           (lambda (_%$%g416726417094%_
                                    _%$%g416727417095%_
                                    _%$%g416728417096%_)
                             (cons '%#letrec-values
                                   (cons (cons (cons (cons _%$%g416728417096%_
                                                           '())
                                                     (cons (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%closure-e416575%_
                                                              _%$%g416727417095%_))
                                                           '()))
                                               '())
                                         (cons _%$%g416726417094%_ '())))))
                          (_%__kont430285430286%_
                           (lambda (_%$%g416750417007%_ _%$%g416751417008%_)
                             (cons '%#lambda
                                   (cons (let ((__tmp430734
                                                (lambda (_%$%g417025417028%_
                                                         _%$%g417026417030%_)
                                                  (cons _%$%g417025417028%_
                                                        _%$%g417026417030%_))))
                                           (##fast-call
                                            foldr__0
                                            __tmp430734
                                            '()
                                            _%$%g416751417008%_))
                                         (cons (let ()
                                                 (declare (not safe))
                                                 (_%closure-e416575%_
                                                  _%$%g416750417007%_))
                                               '())))))
                          (_%__kont430289430290%_
                           (lambda (_%$%g416770416939%_)
                             (cons '%#call
                                   (cons (cons (let ()
                                                 (##fast-call
                                                  gx#datum->syntax__0
                                                  '#f
                                                  '%#ref))
                                               (cons _%$%g416770416939%_ '()))
                                         '()))))
                          (_%__kont430291430292%_
                           (lambda (_%$%g416786416872%_ _%$%g416787416873%_)
                             _%expr416691%_)))
                      (let* ((_%__match430510430511%_
                              (lambda (_%$%e416788416818%_
                                       _%$%hd416789416821%_
                                       _%$%tl416790416823%_
                                       _%$%e416791416826%_
                                       _%$%hd416792416829%_
                                       _%$%tl416793416831%_
                                       _%$%e416794416834%_
                                       _%$%hd416795416837%_
                                       _%$%tl416796416839%_
                                       _%$%e416797416842%_
                                       _%$%hd416798416845%_
                                       _%$%tl416799416847%_
                                       _%__splice430293430294%_
                                       _%$%target416800416850%_
                                       _%$%tl416802416852%_)
                                (letrec ((_%$%loop416803416855%_
                                          (lambda (_%$%hd416801416858%_
                                                   _%$%arg416807416860%_)
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd416801416858%_))
                                                (let ((_%$%e416804416862%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd416801416858%_))))
                                                  (let ((_%$%lp-tl416806416867%_
                                                         (##cdr _%$%e416804416862%_))
                                                        (_%$%lp-hd416805416865%_
                                                         (##car _%$%e416804416862%_)))
                                                    (let ((__tmp430735
                                                           (cons _%$%lp-hd416805416865%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%arg416807416860%_)))
              (declare (not safe))
              (_%$%loop416803416855%_ _%$%lp-tl416806416867%_ __tmp430735))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%arg416808416870%_
                                                       (reverse _%$%arg416807416860%_)))
                                                  (_%__kont430291430292%_
                                                   _%$%arg416808416870%_
                                                   _%$%hd416798416845%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop416803416855%_
                                     _%$%target416800416850%_
                                     '())))))
                             (_%__match430502430503%_
                              (lambda (_%$%e416788416818%_
                                       _%$%hd416789416821%_
                                       _%$%tl416790416823%_
                                       _%$%e416791416826%_
                                       _%$%hd416792416829%_
                                       _%$%tl416793416831%_
                                       _%$%e416794416834%_
                                       _%$%hd416795416837%_
                                       _%$%tl416796416839%_
                                       _%$%e416797416842%_
                                       _%$%hd416798416845%_
                                       _%$%tl416799416847%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%tl416793416831%_))
                                    (let ((_%__splice430293430294%_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice->vector
                                              _%$%tl416793416831%_
                                              '0))))
                                      (let ((_%$%tl416802416852%_
                                             (##vector-ref
                                              _%__splice430293430294%_
                                              '1))
                                            (_%$%target416800416850%_
                                             (##vector-ref
                                              _%__splice430293430294%_
                                              '0)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl416802416852%_))
                                            (_%__match430510430511%_
                                             _%$%e416788416818%_
                                             _%$%hd416789416821%_
                                             _%$%tl416790416823%_
                                             _%$%e416791416826%_
                                             _%$%hd416792416829%_
                                             _%$%tl416793416831%_
                                             _%$%e416794416834%_
                                             _%$%hd416795416837%_
                                             _%$%tl416796416839%_
                                             _%$%e416797416842%_
                                             _%$%hd416798416845%_
                                             _%$%tl416799416847%_
                                             _%__splice430293430294%_
                                             _%$%target416800416850%_
                                             _%$%tl416802416852%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g416698416813%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g416698416813%_)))))
                             (_%__match430468430469%_
                              (lambda (_%$%e416771416899%_
                                       _%$%hd416772416902%_
                                       _%$%tl416773416904%_
                                       _%$%e416774416907%_
                                       _%$%hd416775416910%_
                                       _%$%tl416776416912%_
                                       _%$%e416777416915%_
                                       _%$%hd416778416918%_
                                       _%$%tl416779416920%_
                                       _%$%e416780416923%_
                                       _%$%hd416781416926%_
                                       _%$%tl416782416928%_
                                       _%$%e416783416931%_
                                       _%$%hd416784416934%_
                                       _%$%tl416785416936%_)
                                (let ((_%$%g416770416939%_
                                       _%$%hd416781416926%_))
                                  (if (let ()
                                        (##fast-call
                                         gxc#compile-free-identifier=?
                                         _%$%g416770416939%_
                                         _%negation416572%_))
                                      (_%__kont430289430290%_
                                       _%$%g416770416939%_)
                                      (_%__match430502430503%_
                                       _%$%e416771416899%_
                                       _%$%hd416772416902%_
                                       _%$%tl416773416904%_
                                       _%$%e416774416907%_
                                       _%$%hd416775416910%_
                                       _%$%tl416776416912%_
                                       _%$%e416777416915%_
                                       _%$%hd416778416918%_
                                       _%$%tl416779416920%_
                                       _%$%e416780416923%_
                                       _%$%hd416781416926%_
                                       _%$%tl416782416928%_)))))
                             (_%__match430434430435%_
                              (lambda (_%$%e416771416899%_
                                       _%$%hd416772416902%_
                                       _%$%tl416773416904%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#call
                                       _%$%hd416772416902%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl416773416904%_))
                                        (let ((_%$%e416774416907%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl416773416904%_))))
                                          (let ((_%$%tl416776416912%_
                                                 (##cdr _%$%e416774416907%_))
                                                (_%$%hd416775416910%_
                                                 (##car _%$%e416774416907%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd416775416910%_))
                                                (let ((_%$%e416777416915%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd416775416910%_))))
                                                  (let ((_%$%tl416779416920%_
                                                         (##cdr _%$%e416777416915%_))
                                                        (_%$%hd416778416918%_
                                                         (##car _%$%e416777416915%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd416778416918%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#ref
                                                               _%$%hd416778416918%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl416779416920%_))
                        (let ((_%$%e416780416923%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl416779416920%_))))
                          (let ((_%$%tl416782416928%_
                                 (##cdr _%$%e416780416923%_))
                                (_%$%hd416781416926%_
                                 (##car _%$%e416780416923%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl416782416928%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl416776416912%_))
                                    (let ((_%$%e416783416931%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl416776416912%_))))
                                      (let ((_%$%tl416785416936%_
                                             (##cdr _%$%e416783416931%_))
                                            (_%$%hd416784416934%_
                                             (##car _%$%e416783416931%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl416785416936%_))
                                            (_%__match430468430469%_
                                             _%$%e416771416899%_
                                             _%$%hd416772416902%_
                                             _%$%tl416773416904%_
                                             _%$%e416774416907%_
                                             _%$%hd416775416910%_
                                             _%$%tl416776416912%_
                                             _%$%e416777416915%_
                                             _%$%hd416778416918%_
                                             _%$%tl416779416920%_
                                             _%$%e416780416923%_
                                             _%$%hd416781416926%_
                                             _%$%tl416782416928%_
                                             _%$%e416783416931%_
                                             _%$%hd416784416934%_
                                             _%$%tl416785416936%_)
                                            (_%__match430502430503%_
                                             _%$%e416771416899%_
                                             _%$%hd416772416902%_
                                             _%$%tl416773416904%_
                                             _%$%e416774416907%_
                                             _%$%hd416775416910%_
                                             _%$%tl416776416912%_
                                             _%$%e416777416915%_
                                             _%$%hd416778416918%_
                                             _%$%tl416779416920%_
                                             _%$%e416780416923%_
                                             _%$%hd416781416926%_
                                             _%$%tl416782416928%_))))
                                    (_%__match430502430503%_
                                     _%$%e416771416899%_
                                     _%$%hd416772416902%_
                                     _%$%tl416773416904%_
                                     _%$%e416774416907%_
                                     _%$%hd416775416910%_
                                     _%$%tl416776416912%_
                                     _%$%e416777416915%_
                                     _%$%hd416778416918%_
                                     _%$%tl416779416920%_
                                     _%$%e416780416923%_
                                     _%$%hd416781416926%_
                                     _%$%tl416782416928%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g416698416813%_)))))
                        (let () (declare (not safe)) (_%$%g416698416813%_)))
                    (let () (declare (not safe)) (_%$%g416698416813%_)))
                (let () (declare (not safe)) (_%$%g416698416813%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g416698416813%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g416698416813%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g416698416813%_)))))
                             (_%__match430426430427%_
                              (lambda (_%$%e416752416961%_
                                       _%$%hd416753416964%_
                                       _%$%tl416754416966%_
                                       _%$%e416755416969%_
                                       _%$%hd416756416972%_
                                       _%$%tl416757416974%_
                                       _%__splice430287430288%_
                                       _%$%target416758416977%_
                                       _%$%tl416760416979%_)
                                (letrec ((_%$%loop416761416982%_
                                          (lambda (_%$%hd416759416985%_
                                                   _%$%id416765416987%_)
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd416759416985%_))
                                                (let ((_%$%e416762416989%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd416759416985%_))))
                                                  (let ((_%$%lp-tl416764416994%_
                                                         (##cdr _%$%e416762416989%_))
                                                        (_%$%lp-hd416763416992%_
                                                         (##car _%$%e416762416989%_)))
                                                    (let ((__tmp430736
                                                           (cons _%$%lp-hd416763416992%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%id416765416987%_)))
              (declare (not safe))
              (_%$%loop416761416982%_ _%$%lp-tl416764416994%_ __tmp430736))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%id416766416997%_
                                                       (reverse _%$%id416765416987%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl416757416974%_))
                                                      (let ((_%$%e416767416999%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl416757416974%_))))
                                                        (let ((_%$%tl416769417004%_
                                                               (##cdr _%$%e416767416999%_))
                                                              (_%$%hd416768417002%_
                                                               (##car _%$%e416767416999%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl416769417004%_))
                      (_%__kont430285430286%_
                       _%$%hd416768417002%_
                       _%$%id416766416997%_)
                      (let () (declare (not safe)) (_%$%g416698416813%_)))))
              (let () (declare (not safe)) (_%$%g416698416813%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop416761416982%_
                                     _%$%target416758416977%_
                                     '())))))
                             (_%__match430410430411%_
                              (lambda (_%$%e416752416961%_
                                       _%$%hd416753416964%_
                                       _%$%tl416754416966%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#lambda
                                       _%$%hd416753416964%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl416754416966%_))
                                        (let ((_%$%e416755416969%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl416754416966%_))))
                                          (let ((_%$%tl416757416974%_
                                                 (##cdr _%$%e416755416969%_))
                                                (_%$%hd416756416972%_
                                                 (##car _%$%e416755416969%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair/null?
                                                   _%$%hd416756416972%_))
                                                (let ((_%__splice430287430288%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#syntax-split-splice->vector
                                                          _%$%hd416756416972%_
                                                          '0))))
                                                  (let ((_%$%tl416760416979%_
                                                         (##vector-ref
                                                          _%__splice430287430288%_
                                                          '1))
                                                        (_%$%target416758416977%_
                                                         (##vector-ref
                                                          _%__splice430287430288%_
                                                          '0)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl416760416979%_))
                                                        (_%__match430426430427%_
                                                         _%$%e416752416961%_
                                                         _%$%hd416753416964%_
                                                         _%$%tl416754416966%_
                                                         _%$%e416755416969%_
                                                         _%$%hd416756416972%_
                                                         _%$%tl416757416974%_
                                                         _%__splice430287430288%_
                                                         _%$%target416758416977%_
                                                         _%$%tl416760416979%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g416698416813%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g416698416813%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g416698416813%_)))
                                    (_%__match430434430435%_
                                     _%$%e416752416961%_
                                     _%$%hd416753416964%_
                                     _%$%tl416754416966%_))))
                             (_%__match430356430357%_
                              (lambda (_%$%e416729417038%_
                                       _%$%hd416730417041%_
                                       _%$%tl416731417043%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#letrec-values
                                       _%$%hd416730417041%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl416731417043%_))
                                        (let ((_%$%e416732417046%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl416731417043%_))))
                                          (let ((_%$%tl416734417051%_
                                                 (##cdr _%$%e416732417046%_))
                                                (_%$%hd416733417049%_
                                                 (##car _%$%e416732417046%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd416733417049%_))
                                                (let ((_%$%e416735417054%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd416733417049%_))))
                                                  (let ((_%$%tl416737417059%_
                                                         (##cdr _%$%e416735417054%_))
                                                        (_%$%hd416736417057%_
                                                         (##car _%$%e416735417054%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd416736417057%_))
                                                        (let ((_%$%e416738417062%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd416736417057%_))))
                  (let ((_%$%tl416740417067%_ (##cdr _%$%e416738417062%_))
                        (_%$%hd416739417065%_ (##car _%$%e416738417062%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd416739417065%_))
                        (let ((_%$%e416741417070%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd416739417065%_))))
                          (let ((_%$%tl416743417075%_
                                 (##cdr _%$%e416741417070%_))
                                (_%$%hd416742417073%_
                                 (##car _%$%e416741417070%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl416743417075%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl416740417067%_))
                                    (let ((_%$%e416744417078%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl416740417067%_))))
                                      (let ((_%$%tl416746417083%_
                                             (##cdr _%$%e416744417078%_))
                                            (_%$%hd416745417081%_
                                             (##car _%$%e416744417078%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl416746417083%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl416737417059%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl416734417051%_))
                                                    (let ((_%$%e416747417086%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl416734417051%_))))
                                                      (let ((_%$%tl416749417091%_
                                                             (##cdr _%$%e416747417086%_))
                                                            (_%$%hd416748417089%_
                                                             (##car _%$%e416747417086%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl416749417091%_))
                                                            (_%__kont430283430284%_
                                                             _%$%hd416748417089%_
                                                             _%$%hd416745417081%_
                                                             _%$%hd416742417073%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%g416698416813%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g416698416813%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g416698416813%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g416698416813%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g416698416813%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g416698416813%_)))))
                        (let () (declare (not safe)) (_%$%g416698416813%_)))))
                (let () (declare (not safe)) (_%$%g416698416813%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g416698416813%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g416698416813%_)))
                                    (_%__match430410430411%_
                                     _%$%e416729417038%_
                                     _%$%hd416730417041%_
                                     _%$%tl416731417043%_))))
                             (_%__match430332430333%_
                              (lambda (_%$%e416717417124%_
                                       _%$%hd416718417127%_
                                       _%$%tl416719417129%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#let-values
                                       _%$%hd416718417127%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl416719417129%_))
                                        (let ((_%$%e416720417132%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl416719417129%_))))
                                          (let ((_%$%tl416722417137%_
                                                 (##cdr _%$%e416720417132%_))
                                                (_%$%hd416721417135%_
                                                 (##car _%$%e416720417132%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl416722417137%_))
                                                (let ((_%$%e416723417140%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl416722417137%_))))
                                                  (let ((_%$%tl416725417145%_
                                                         (##cdr _%$%e416723417140%_))
                                                        (_%$%hd416724417143%_
                                                         (##car _%$%e416723417140%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl416725417145%_))
                                                        (_%__kont430281430282%_
                                                         _%$%hd416724417143%_
                                                         _%$%hd416721417135%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g416698416813%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g416698416813%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g416698416813%_)))
                                    (_%__match430356430357%_
                                     _%$%e416717417124%_
                                     _%$%hd416718417127%_
                                     _%$%tl416719417129%_)))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx430277430278%_))
                            (let ((_%$%e416703417168%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx430277430278%_))))
                              (let ((_%$%tl416705417173%_
                                     (##cdr _%$%e416703417168%_))
                                    (_%$%hd416704417171%_
                                     (##car _%$%e416703417168%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd416704417171%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#if
                                           _%$%hd416704417171%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl416705417173%_))
                                            (let ((_%$%e416706417176%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl416705417173%_))))
                                              (let ((_%$%tl416708417181%_
                                                     (##cdr _%$%e416706417176%_))
                                                    (_%$%hd416707417179%_
                                                     (##car _%$%e416706417176%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl416708417181%_))
                                                    (let ((_%$%e416709417184%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl416708417181%_))))
                                                      (let ((_%$%tl416711417189%_
                                                             (##cdr _%$%e416709417184%_))
                                                            (_%$%hd416710417187%_
                                                             (##car _%$%e416709417184%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl416711417189%_))
                                                            (let ((_%$%e416712417192%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl416711417189%_))))
                      (let ((_%$%tl416714417197%_ (##cdr _%$%e416712417192%_))
                            (_%$%hd416713417195%_ (##car _%$%e416712417192%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl416714417197%_))
                            (_%__kont430279430280%_
                             _%$%hd416713417195%_
                             _%$%hd416710417187%_
                             _%$%hd416707417179%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g416698416813%_)))))
                    (let () (declare (not safe)) (_%$%g416698416813%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g416698416813%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g416698416813%_)))
                                        (_%__match430332430333%_
                                         _%$%e416703417168%_
                                         _%$%hd416704417171%_
                                         _%$%tl416705417173%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g416698416813%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g416698416813%_)))))))))
        (let* ((_%$%clause416576416583%_ _%clause416571%_)
               (_%$%E416578416586%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"No clause matching"
                           _%$%clause416576416583%_
                           '([id . kont])))
                  '#!void))
               (_%$%K416579416679%_
                (lambda (_%kont416589%_ _%id416590%_)
                  (let* ((_%$%g416592416612%_
                          (lambda (_%$%g416593416609%_)
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g416593416609%_))))
                         (_%$%g416591416676%_
                          (lambda (_%$%g416593416615%_)
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%g416593416615%_))
                                (let ((_%$%e416596416617%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g416593416615%_))))
                                  (let ((_%$%hd416597416620%_
                                         (##car _%$%e416596416617%_))
                                        (_%$%tl416598416622%_
                                         (##cdr _%$%e416596416617%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd416597416620%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#lambda
                                               _%$%hd416597416620%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl416598416622%_))
                                                (let ((_%$%e416599416625%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl416598416622%_))))
                                                  (let ((_%$%hd416600416628%_
                                                         (##car _%$%e416599416625%_))
                                                        (_%$%tl416601416630%_
                                                         (##cdr _%$%e416599416625%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd416600416628%_))
                                                        (let ((_%$%e416602416633%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd416600416628%_))))
                  (let ((_%$%hd416603416636%_ (##car _%$%e416602416633%_))
                        (_%$%tl416604416638%_ (##cdr _%$%e416602416633%_)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl416604416638%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl416601416630%_))
                            (let ((_%$%e416605416641%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl416601416630%_))))
                              (let ((_%$%hd416606416644%_
                                     (##car _%$%e416605416641%_))
                                    (_%$%tl416607416646%_
                                     (##cdr _%$%e416605416641%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl416607416646%_))
                                    (let* ((_%body416671%_
                                            (let ()
                                              (##fast-call
                                               gxc#apply-expression-subst__%
                                               '#f
                                               _%$%hd416603416636%_
                                               _%target416573%_
                                               _%$%hd416606416644%_)))
                                           (_%body416673%_
                                            (if _%negation416572%_
                                                (let ()
                                                  (declare (not safe))
                                                  (_%closure-e416575%_
                                                   _%body416671%_))
                                                _%body416671%_)))
                                      (let ((__tmp430738
                                             (let ()
                                               (##fast-call
                                                gxc#identifier-symbol
                                                _%id416590%_)))
                                            (__tmp430737
                                             (let ((__obj430568
                                                    (##structure
                                                     gxc#!lambda::t
                                                     '#f
                                                     '#f
                                                     '#f
                                                     '#f
                                                     '#f
                                                     '#f)))
                                               (let ()
                                                 (##fast-call
                                                  gxc#!lambda:::init!__%
                                                  '#f
                                                  absent-value
                                                  __obj430568
                                                  '0
                                                  '#f))
                                               __obj430568)))
                                        (##fast-call
                                         gxc#optimizer-declare-type!__%
                                         __tmp430738
                                         __tmp430737
                                         '#t))
                                      (cons _%id416590%_
                                            (cons '%#lambda
                                                  (cons '()
                                                        (cons _%body416673%_
                                                              '())))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g416592416612%_
                                       _%$%g416593416615%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g416592416612%_ _%$%g416593416615%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%g416592416612%_ _%$%g416593416615%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g416592416612%_ _%$%g416593416615%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g416592416612%_
                                                   _%$%g416593416615%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g416592416612%_
                                               _%$%g416593416615%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g416592416612%_
                                           _%$%g416593416615%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g416592416612%_
                                   _%$%g416593416615%_))))))
                    (declare (not safe))
                    (_%$%g416591416676%_ _%kont416589%_)))))
          (if (pair? _%$%clause416576416583%_)
              (let ((_%$%hd416580416682%_ (##car _%$%clause416576416583%_))
                    (_%$%tl416581416684%_ (##cdr _%$%clause416576416583%_)))
                (let* ((_%id416687%_ _%$%hd416580416682%_)
                       (_%kont416689%_ _%$%tl416581416684%_))
                  (declare (not safe))
                  (_%$%K416579416679%_ _%kont416689%_ _%id416687%_)))
              (let () (declare (not safe)) (_%$%E416578416586%_)))))))
  (define gxc#__push-match-vars-let-values%
    (lambda (_%self416334%_ _%stx416335%_)
      (let* ((_%self416344%_ _%self416334%_)
             (_%$%g416356416373%_
              (lambda (_%$%g416357416370%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g416357416370%_))))
             (_%$%g416355416568%_
              (lambda (_%$%g416357416376%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g416357416376%_))
                    (let ((_%$%e416360416378%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g416357416376%_))))
                      (let ((_%$%hd416361416381%_ (##car _%$%e416360416378%_))
                            (_%$%tl416362416383%_ (##cdr _%$%e416360416378%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl416362416383%_))
                            (let ((_%$%e416363416386%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl416362416383%_))))
                              (let ((_%$%hd416364416389%_
                                     (##car _%$%e416363416386%_))
                                    (_%$%tl416365416391%_
                                     (##cdr _%$%e416363416386%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl416365416391%_))
                                    (let ((_%$%e416366416394%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl416365416391%_))))
                                      (let ((_%$%hd416367416397%_
                                             (##car _%$%e416366416394%_))
                                            (_%$%tl416368416399%_
                                             (##cdr _%$%e416366416394%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl416368416399%_))
                                            (let _%lp416418%_ ((_%rest416420%_
                                                                _%$%hd416364416389%_)
                                                               (_%rebind416421%_
                                                                '())
                                                               (_%vars416422%_
                                                                (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%self416344%_
                         '1
                         '#f
                         '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let* ((_%$%rest416423416431%_
                                                      _%rest416420%_)
                                                     (_%$%else416425416449%_
                                                      (lambda ()
                                                        (let ((_%sibling416439%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call __struct-copy _%self416344%_))))
                  (##unchecked-structure-set!
                   _%sibling416439%_
                   _%vars416422%_
                   '1
                   '#f
                   '#f)
                  (let ((__tmp430739
                         (lambda ()
                           (if (null? _%rebind416421%_)
                               (let ()
                                 (##fast-call
                                  gxc#compile-e__1
                                  _%sibling416439%_
                                  _%$%hd416367416397%_))
                               (let ((__tmp430740
                                      (cons '%#let-values
                                            (cons (reverse _%rebind416421%_)
                                                  (cons (let ()
                                                          (##fast-call
                                                           gxc#compile-e__1
                                                           _%sibling416439%_
                                                           _%$%hd416367416397%_))
                                                        '())))))
                                 (##fast-call
                                  gxc#xform-wrap-source
                                  __tmp430740
                                  _%stx416335%_))))))
                    (##fast-call
                     call-with-parameters__1
                     __tmp430739
                     gxc#current-compile-method
                     _%sibling416439%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%K416427416556%_
                                                      (lambda (_%rest416452%_
                                                               _%bind416453%_)
                                                        (let* ((_%__stx430513430514%_
                                                                _%bind416453%_)
                                                               (_%$%g416456416479%_
                                                                (lambda ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (declare (not safe))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx430513430514%_)))))
                  (let ((_%__kont430515430516%_
                         (lambda (_%$%g416458416531%_ _%$%g416459416532%_)
                           (let ((__tmp430741
                                  (cons _%bind416453%_ _%vars416422%_)))
                             (declare (not safe))
                             (_%lp416418%_
                              _%rest416452%_
                              _%rebind416421%_
                              __tmp430741))))
                        (_%__kont430517430518%_
                         (lambda ()
                           (let ((__tmp430742
                                  (cons _%bind416453%_ _%rebind416421%_)))
                             (declare (not safe))
                             (_%lp416418%_
                              _%rest416452%_
                              __tmp430742
                              _%vars416422%_)))))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%__stx430513430514%_))
                        (let ((_%$%e416460416491%_
                               (let ()
                                 (##fast-call
                                  gx#stx-e
                                  _%__stx430513430514%_))))
                          (let ((_%$%tl416462416496%_
                                 (##cdr _%$%e416460416491%_))
                                (_%$%hd416461416494%_
                                 (##car _%$%e416460416491%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd416461416494%_))
                                (let ((_%$%e416463416499%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd416461416494%_))))
                                  (let ((_%$%tl416465416504%_
                                         (##cdr _%$%e416463416499%_))
                                        (_%$%hd416464416502%_
                                         (##car _%$%e416463416499%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl416465416504%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl416462416496%_))
                                            (let ((_%$%e416466416507%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl416462416496%_))))
                                              (let ((_%$%tl416468416512%_
                                                     (##cdr _%$%e416466416507%_))
                                                    (_%$%hd416467416510%_
                                                     (##car _%$%e416466416507%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd416467416510%_))
                                                    (let ((_%$%e416469416515%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd416467416510%_))))
                                                      (let ((_%$%tl416471416520%_
                                                             (##cdr _%$%e416469416515%_))
                                                            (_%$%hd416470416518%_
                                                             (##car _%$%e416469416515%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd416470416518%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-eq? '%#ref _%$%hd416470416518%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl416471416520%_))
                            (let ((_%$%e416472416523%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl416471416520%_))))
                              (let ((_%$%tl416474416528%_
                                     (##cdr _%$%e416472416523%_))
                                    (_%$%hd416473416526%_
                                     (##car _%$%e416472416523%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl416474416528%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl416468416512%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont430515430516%_
                                           _%$%hd416473416526%_
                                           _%$%hd416464416502%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont430517430518%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%__kont430517430518%_)))))
                            (let ()
                              (declare (not safe))
                              (_%__kont430517430518%_)))
                        (let () (declare (not safe)) (_%__kont430517430518%_)))
                    (let () (declare (not safe)) (_%__kont430517430518%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%__kont430517430518%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%__kont430517430518%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont430517430518%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%__kont430517430518%_)))))
                        (let ()
                          (declare (not safe))
                          (_%__kont430517430518%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if (pair? _%$%rest416423416431%_)
                                                    (let ((_%$%hd416428416559%_
                                                           (##car _%$%rest416423416431%_))
                                                          (_%$%tl416429416561%_
                                                           (##cdr _%$%rest416423416431%_)))
                                                      (let* ((_%bind416564%_
                                                              _%$%hd416428416559%_)
                                                             (_%rest416566%_
                                                              _%$%tl416429416561%_))
                                                        (declare (not safe))
                                                        (_%$%K416427416556%_
                                                         _%rest416566%_
                                                         _%bind416564%_)))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else416425416449%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g416356416373%_
                                               _%$%g416357416376%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g416356416373%_
                                       _%$%g416357416376%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g416356416373%_ _%$%g416357416376%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g416356416373%_ _%$%g416357416376%_))))))
        (declare (not safe))
        (_%$%g416355416568%_ _%stx416335%_))))
  (define gxc#push-match-vars-let-values%
    (lambda (_%self416312%_ _%stx416313%_)
      (let ((_%self416322%_ _%self416312%_))
        (gxc#__push-match-vars-let-values% _%self416322%_ _%stx416313%_))))
  (define gxc#__push-match-vars-if%
    (lambda (_%self416194%_ _%stx416195%_)
      (let* ((_%self416204%_ _%self416194%_)
             (_%$%g416216416237%_
              (lambda (_%$%g416217416234%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g416217416234%_))))
             (_%$%g416215416309%_
              (lambda (_%$%g416217416240%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g416217416240%_))
                    (let ((_%$%e416221416242%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g416217416240%_))))
                      (let ((_%$%hd416222416245%_ (##car _%$%e416221416242%_))
                            (_%$%tl416223416247%_ (##cdr _%$%e416221416242%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl416223416247%_))
                            (let ((_%$%e416224416250%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl416223416247%_))))
                              (let ((_%$%hd416225416253%_
                                     (##car _%$%e416224416250%_))
                                    (_%$%tl416226416255%_
                                     (##cdr _%$%e416224416250%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl416226416255%_))
                                    (let ((_%$%e416227416258%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl416226416255%_))))
                                      (let ((_%$%hd416228416261%_
                                             (##car _%$%e416227416258%_))
                                            (_%$%tl416229416263%_
                                             (##cdr _%$%e416227416258%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl416229416263%_))
                                            (let ((_%$%e416230416266%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl416229416263%_))))
                                              (let ((_%$%hd416231416269%_
                                                     (##car _%$%e416230416266%_))
                                                    (_%$%tl416232416271%_
                                                     (##cdr _%$%e416230416266%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl416232416271%_))
                                                    (if (let ((__tmp430743
                                                               (map caar
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##unchecked-structure-ref
                             _%self416204%_
                             '1
                             '#f
                             '#f))))
                  (##fast-call
                   gxc#apply-find-var-refs__%
                   '#f
                   __tmp430743
                   _%$%hd416225416253%_))
                (let* ((_%self416294%_ _%self416204%_)
                       (_%stx416297%_ _%stx416195%_)
                       (_%self416301%_ _%self416294%_))
                  (gxc#__push-match-vars-stop _%self416301%_ _%stx416297%_))
                (let ((__tmp430744
                       (cons '%#if
                             (cons _%$%hd416225416253%_
                                   (cons (let ()
                                           (##fast-call
                                            gxc#compile-e__1
                                            _%self416204%_
                                            _%$%hd416228416261%_))
                                         (cons (let ()
                                                 (##fast-call
                                                  gxc#compile-e__1
                                                  _%self416204%_
                                                  _%$%hd416231416269%_))
                                               '()))))))
                  (##fast-call
                   gxc#xform-wrap-source
                   __tmp430744
                   _%stx416195%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g416216416237%_
                                                       _%$%g416217416240%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g416216416237%_
                                               _%$%g416217416240%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g416216416237%_
                                       _%$%g416217416240%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g416216416237%_ _%$%g416217416240%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g416216416237%_ _%$%g416217416240%_))))))
        (declare (not safe))
        (_%$%g416215416309%_ _%stx416195%_))))
  (define gxc#push-match-vars-if%
    (lambda (_%self416172%_ _%stx416173%_)
      (let ((_%self416182%_ _%self416172%_))
        (gxc#__push-match-vars-if% _%self416182%_ _%stx416173%_))))
  (define gxc#__push-match-vars-call%
    (lambda (_%self416075%_ _%stx416076%_)
      (let* ((_%self416085%_ _%self416075%_)
             (_%$%g416097416116%_
              (lambda (_%$%g416098416113%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g416098416113%_))))
             (_%$%g416096416169%_
              (lambda (_%$%g416098416119%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g416098416119%_))
                    (let ((_%$%e416100416121%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g416098416119%_))))
                      (let ((_%$%hd416101416124%_ (##car _%$%e416100416121%_))
                            (_%$%tl416102416126%_ (##cdr _%$%e416100416121%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl416102416126%_))
                            (let ((_%$%e416103416129%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl416102416126%_))))
                              (let ((_%$%hd416104416132%_
                                     (##car _%$%e416103416129%_))
                                    (_%$%tl416105416134%_
                                     (##cdr _%$%e416103416129%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd416104416132%_))
                                    (let ((_%$%e416106416137%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd416104416132%_))))
                                      (let ((_%$%hd416107416140%_
                                             (##car _%$%e416106416137%_))
                                            (_%$%tl416108416142%_
                                             (##cdr _%$%e416106416137%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd416107416140%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#ref
                                                   _%$%hd416107416140%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl416108416142%_))
                                                    (let ((_%$%e416109416145%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl416108416142%_))))
                                                      (let ((_%$%hd416110416148%_
                                                             (##car _%$%e416109416145%_))
                                                            (_%$%tl416111416150%_
                                                             (##cdr _%$%e416109416145%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl416111416150%_))
                                                            (if (and (let ((__tmp430745
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    (##unchecked-structure-ref
                                     _%self416085%_
                                     '2
                                     '#f
                                     '#f)))
                               (##fast-call
                                gxc#compile-free-identifier=?
                                _%$%hd416110416148%_
                                __tmp430745))
                             (pair? (##unchecked-structure-ref
                                     _%self416085%_
                                     '1
                                     '#f
                                     '#f)))
                        (let ((__tmp430746
                               (cons '%#let-values
                                     (cons (reverse (##unchecked-structure-ref
                                                     _%self416085%_
                                                     '1
                                                     '#f
                                                     '#f))
                                           (cons _%stx416076%_ '())))))
                          (##fast-call
                           gxc#xform-wrap-source
                           __tmp430746
                           _%stx416076%_))
                        _%stx416076%_)
                    (let ()
                      (declare (not safe))
                      (_%$%g416097416116%_ _%$%g416098416119%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g416097416116%_
                                                       _%$%g416098416119%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g416097416116%_
                                                   _%$%g416098416119%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g416097416116%_
                                               _%$%g416098416119%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g416097416116%_
                                       _%$%g416098416119%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g416097416116%_ _%$%g416098416119%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g416097416116%_ _%$%g416098416119%_))))))
        (declare (not safe))
        (_%$%g416096416169%_ _%stx416076%_))))
  (define gxc#push-match-vars-call%
    (lambda (_%self416053%_ _%stx416054%_)
      (let ((_%self416063%_ _%self416053%_))
        (gxc#__push-match-vars-call% _%self416063%_ _%stx416054%_))))
  (define gxc#__push-match-vars-stop
    (lambda (_%self416031%_ _%stx416032%_)
      (let ((_%self416041%_ _%self416031%_))
        (if (null? (##unchecked-structure-ref _%self416041%_ '1 '#f '#f))
            _%stx416032%_
            (let ((__tmp430747
                   (cons '%#let-values
                         (cons (reverse (##unchecked-structure-ref
                                         _%self416041%_
                                         '1
                                         '#f
                                         '#f))
                               (cons _%stx416032%_ '())))))
              (##fast-call
               gxc#xform-wrap-source
               __tmp430747
               _%stx416032%_))))))
  (define gxc#push-match-vars-stop
    (lambda (_%self416009%_ _%stx416010%_)
      (let ((_%self416019%_ _%self416009%_))
        (gxc#__push-match-vars-stop _%self416019%_ _%stx416010%_)))))
