(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (inlining-limit 200))
  (define gxc#::optimize-annotated::t
    (let ((__tmp429577 (list gxc#::basic-xform::t))
          (__tmp429576 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::optimize-annotated::t
       '::optimize-annotated
       __tmp429577
       '()
       __tmp429576
       '#f)))
  (define gxc#::optimize-annotated?
    (let () (##fast-call __make-class-predicate gxc#::optimize-annotated::t)))
  (define gxc#make-::optimize-annotated
    (lambda _%$args426455%_
      (##apply make-instance gxc#::optimize-annotated::t _%$args426455%_)))
  (define gxc#::optimize-annotated-bind-methods!
    (let ((__tmp429578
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
      (##fast-call make-atomic-promise __tmp429578)))
  (define gxc#apply-optimize-annotated
    (lambda (_%stx426445%_)
      (force gxc#::optimize-annotated-bind-methods!)
      (let* ((_%self426448%_
              (let ((__obj429568 (##structure gxc#::optimize-annotated::t)))
                __obj429568))
             (__tmp429579
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self426448%_
                   _%stx426445%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp429579
         gxc#current-compile-method
         _%self426448%_))))
  (define gxc#::generate-runtime-repr::t
    (let ((__tmp429581 (list gxc#::generate-runtime::t))
          (__tmp429580 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::generate-runtime-repr::t
       '::generate-runtime-repr
       __tmp429581
       '()
       __tmp429580
       '#f)))
  (define gxc#::generate-runtime-repr?
    (let ()
      (##fast-call __make-class-predicate gxc#::generate-runtime-repr::t)))
  (define gxc#make-::generate-runtime-repr
    (lambda _%$args426442%_
      (##apply make-instance gxc#::generate-runtime-repr::t _%$args426442%_)))
  (define gxc#::generate-runtime-repr-bind-methods!
    (let ((__tmp429582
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
      (##fast-call make-atomic-promise __tmp429582)))
  (define gxc#apply-generate-runtime-repr
    (lambda (_%stx426432%_)
      (force gxc#::generate-runtime-repr-bind-methods!)
      (let* ((_%self426435%_
              (let ((__obj429570 (##structure gxc#::generate-runtime-repr::t)))
                __obj429570))
             (__tmp429583
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self426435%_
                   _%stx426432%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp429583
         gxc#current-compile-method
         _%self426435%_))))
  (define gxc#::push-match-vars::t
    (let ((__tmp429585 (list)) (__tmp429584 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::push-match-vars::t
       '::push-match-vars
       __tmp429585
       '(vars K)
       __tmp429584
       '#f)))
  (define gxc#::push-match-vars?
    (let () (##fast-call __make-class-predicate gxc#::push-match-vars::t)))
  (define gxc#make-::push-match-vars
    (lambda _%$args426429%_
      (##apply make-instance gxc#::push-match-vars::t _%$args426429%_)))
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
    (let ((__tmp429586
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
      (##fast-call make-atomic-promise __tmp429586)))
  (define gxc#apply-push-match-vars__%
    (lambda (_%@@keywords426397%_
             _%$%vars426393426398%_
             _%$%K426394426399%_
             _%stx426400%_)
      (let* ((_%vars426403%_
              (if (eq? _%$%vars426393426398%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'vars:))
                  _%$%vars426393426398%_))
             (_%K426405%_
              (if (eq? _%$%K426394426399%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'K:))
                  _%$%K426394426399%_)))
        (force gxc#::push-match-vars-bind-methods!)
        (let* ((_%self426407%_
                (let ((__obj429572
                       (##structure gxc#::push-match-vars::t '#f '#f)))
                  (##unchecked-structure-set!
                   __obj429572
                   _%vars426403%_
                   '1
                   '#f
                   '#f)
                  (##unchecked-structure-set!
                   __obj429572
                   _%K426405%_
                   '2
                   '#f
                   '#f)
                  __obj429572))
               (__tmp429587
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self426407%_
                     _%stx426400%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp429587
           gxc#current-compile-method
           _%self426407%_)))))
  (define gxc#apply-push-match-vars__@
    (letrec ((_g429590_
              (lambda (_g429591_
                       #!optional
                       (_g429593_ '#!missing-argument)
                       #!rest
                       _g429592_)
                (if (##vector? _g429591_)
                    (let _g429594_ ((_g429596_ _g429593_) (_g429597_ #f))
                      (cond ((##not (##pair? _g429596_))
                             (##apply gxc#apply-push-match-vars__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g429593_))
                            ((##keyword? (##car _g429596_))
                             (let _g429595_ ((_g429596_ _g429596_)
                                             (_g429588_ absent-value)
                                             (_g429589_ absent-value))
                               (if (##pair? _g429596_)
                                   (let ((_g429598_ (##car _g429596_))
                                         (_g429599_ (##cdr _g429596_)))
                                     (cond ((##not (##pair? _g429599_))
                                            (##apply keyword-dispatch
                                                     _g429591_
                                                     _g429590_
                                                     _g429593_))
                                           ((and (##eq? _g429598_ 'vars:)
                                                 (##eq? _g429588_
                                                        absent-value))
                                            (_g429595_
                                             (##cdr _g429599_)
                                             (##car _g429599_)
                                             _g429589_))
                                           ((and (##eq? _g429598_ 'K:)
                                                 (##eq? _g429589_
                                                        absent-value))
                                            (_g429595_
                                             (##cdr _g429599_)
                                             _g429588_
                                             (##car _g429599_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g429591_
                                                     _g429590_
                                                     _g429593_))))
                                   (if _g429597_
                                       (begin
                                         (##set-cdr! _g429597_ '())
                                         (##apply gxc#apply-push-match-vars__%
                                                  #f
                                                  _g429588_
                                                  _g429589_
                                                  _g429593_))
                                       (gxc#apply-push-match-vars__%
                                        #f
                                        _g429588_
                                        _g429589_)))))
                            ((or (##eq? (##car _g429596_) '#!key)
                                 (##eq? (##car _g429596_) '#!rest))
                             (##apply keyword-dispatch
                                      _g429591_
                                      _g429590_
                                      _g429593_))
                            (else (_g429594_ (##cdr _g429596_) _g429596_))))
                    (##apply gxc#apply-push-match-vars__%
                             _g429591_
                             (symbolic-table-ref _g429591_ 'vars: absent-value)
                             (symbolic-table-ref _g429591_ 'K: absent-value)
                             (if (##eq? _g429593_ '#!missing-argument)
                                 _g429592_
                                 (##cons _g429593_ _g429592_)))))))
      _g429590_))
  (define gxc#apply-push-match-vars
    (lambda _%$%args426395426425%_
      (gxc#apply-push-match-vars__@ '#(K: vars:) _%$%args426395426425%_)))
  (define gxc#current-annotation-optimizer (make-parameter '()))
  (define gxc#optimize-annotation%
    (lambda (_%self426305%_ _%stx426306%_)
      (let* ((_%__stx426478426479%_ _%stx426306%_)
             (_%$%g426309426326%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx426478426479%_)))))
        (let ((_%__kont426480426481%_
               (lambda (_%$%g426311426362%_ _%$%g426312426363%_)
                 (let ((_%ann426379%_
                        (let () (##fast-call gx#stx-e _%$%g426312426363%_))))
                   (let ((__tmp429601
                          (lambda ()
                            (let ((_%$e426382%_ _%ann426379%_))
                              (if (eq? '@match _%$e426382%_)
                                  (if (memq '@no-optimize-match
                                            (let ()
                                              (declare (not safe))
                                              (gxc#current-annotation-optimizer)))
                                      (let ()
                                        (##fast-call
                                         gxc#compile-e__0
                                         _%$%g426311426362%_))
                                      (let ()
                                        (let ()
                                          (declare (not safe))
                                          (gxc#verbose
                                           '"Optimizing match expansion"))
                                        (gxc#optimize-match
                                         _%$%g426311426362%_)))
                                  (if (eq? '@syntax-case _%$e426382%_)
                                      (if (memq '@no-optimize-syntax-case
                                                (let ()
                                                  (declare (not safe))
                                                  (gxc#current-annotation-optimizer)))
                                          (let ()
                                            (##fast-call
                                             gxc#compile-e__0
                                             _%$%g426311426362%_))
                                          (let ()
                                            (let ()
                                              (declare (not safe))
                                              (gxc#verbose
                                               '"Optimizing syntax-case expansion"))
                                            (gxc#optimize-syntax-case
                                             _%$%g426311426362%_)))
                                      (let ()
                                        (##fast-call
                                         gxc#compile-e__0
                                         _%$%g426311426362%_)))))))
                         (__tmp429600
                          (cons _%ann426379%_
                                (let ()
                                  (declare (not safe))
                                  (gxc#current-annotation-optimizer)))))
                     (##fast-call
                      call-with-parameters__1
                      __tmp429601
                      gxc#current-annotation-optimizer
                      __tmp429600)))))
              (_%__kont426482426483%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#xform-begin-annotation%
                    _%self426305%_
                    _%stx426306%_)))))
          (let ((_%__match426503426504%_
                 (lambda (_%$%e426313426338%_
                          _%$%hd426314426341%_
                          _%$%tl426315426343%_
                          _%$%e426316426346%_
                          _%$%hd426317426349%_
                          _%$%tl426318426351%_
                          _%$%e426319426354%_
                          _%$%hd426320426357%_
                          _%$%tl426321426359%_)
                   (let ((_%$%g426311426362%_ _%$%hd426320426357%_)
                         (_%$%g426312426363%_ _%$%hd426317426349%_))
                     (if (let ()
                           (##fast-call gx#identifier? _%$%g426312426363%_))
                         (_%__kont426480426481%_
                          _%$%g426311426362%_
                          _%$%g426312426363%_)
                         (_%__kont426482426483%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx426478426479%_))
                (let ((_%$%e426313426338%_
                       (let () (##fast-call gx#stx-e _%__stx426478426479%_))))
                  (let ((_%$%tl426315426343%_ (##cdr _%$%e426313426338%_))
                        (_%$%hd426314426341%_ (##car _%$%e426313426338%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl426315426343%_))
                        (let ((_%$%e426316426346%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl426315426343%_))))
                          (let ((_%$%tl426318426351%_
                                 (##cdr _%$%e426316426346%_))
                                (_%$%hd426317426349%_
                                 (##car _%$%e426316426346%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl426318426351%_))
                                (let ((_%$%e426319426354%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl426318426351%_))))
                                  (let ((_%$%tl426321426359%_
                                         (##cdr _%$%e426319426354%_))
                                        (_%$%hd426320426357%_
                                         (##car _%$%e426319426354%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl426321426359%_))
                                        (_%__match426503426504%_
                                         _%$%e426313426338%_
                                         _%$%hd426314426341%_
                                         _%$%tl426315426343%_
                                         _%$%e426316426346%_
                                         _%$%hd426317426349%_
                                         _%$%tl426318426351%_
                                         _%$%e426319426354%_
                                         _%$%hd426320426357%_
                                         _%$%tl426321426359%_)
                                        (_%__kont426482426483%_))))
                                (_%__kont426482426483%_))))
                        (_%__kont426482426483%_))))
                (_%__kont426482426483%_)))))))
  (define gxc#optimize-match
    (lambda (_%stx425606%_)
      (let* ((_%$%g425608425638%_
              (lambda (_%$%g425609425635%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g425609425635%_))))
             (_%$%g425607426302%_
              (lambda (_%$%g425609425641%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g425609425641%_))
                    (let ((_%$%e425613425643%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g425609425641%_))))
                      (let ((_%$%hd425614425646%_ (##car _%$%e425613425643%_))
                            (_%$%tl425615425648%_ (##cdr _%$%e425613425643%_)))
                        (if (let ()
                              (##fast-call
                               gx#identifier?
                               _%$%hd425614425646%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-eq?
                                   '%#let-values
                                   _%$%hd425614425646%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl425615425648%_))
                                    (let ((_%$%e425616425651%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl425615425648%_))))
                                      (let ((_%$%hd425617425654%_
                                             (##car _%$%e425616425651%_))
                                            (_%$%tl425618425656%_
                                             (##cdr _%$%e425616425651%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd425617425654%_))
                                            (let ((_%$%e425619425659%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd425617425654%_))))
                                              (let ((_%$%hd425620425662%_
                                                     (##car _%$%e425619425659%_))
                                                    (_%$%tl425621425664%_
                                                     (##cdr _%$%e425619425659%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd425620425662%_))
                                                    (let ((_%$%e425622425667%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd425620425662%_))))
                                                      (let ((_%$%hd425623425670%_
                                                             (##car _%$%e425622425667%_))
                                                            (_%$%tl425624425672%_
                                                             (##cdr _%$%e425622425667%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%hd425623425670%_))
                                                            (let ((_%$%e425625425675%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%hd425623425670%_))))
                      (let ((_%$%hd425626425678%_ (##car _%$%e425625425675%_))
                            (_%$%tl425627425680%_ (##cdr _%$%e425625425675%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl425627425680%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl425624425672%_))
                                (let ((_%$%e425628425683%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl425624425672%_))))
                                  (let ((_%$%hd425629425686%_
                                         (##car _%$%e425628425683%_))
                                        (_%$%tl425630425688%_
                                         (##cdr _%$%e425628425683%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl425630425688%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl425621425664%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl425618425656%_))
                                                (let ((_%$%e425631425691%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl425618425656%_))))
                                                  (let ((_%$%hd425632425694%_
                                                         (##car _%$%e425631425691%_))
                                                        (_%$%tl425633425696%_
                                                         (##cdr _%$%e425631425691%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl425633425696%_))
                                                        (let _%lp425725%_ ((_%body425727%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    _%$%hd425632425694%_)
                                   (_%negation425728%_
                                    (cons _%$%hd425626425678%_
                                          _%$%hd425629425686%_))
                                   (_%clauses425729%_ '())
                                   (_%konts425730%_ '()))
                  (let* ((_%__stx426686426687%_ _%body425727%_)
                         (_%$%g425733425773%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx426686426687%_)))))
                    (let ((_%__kont426688426689%_
                           (lambda (_%$%g425735426103%_)
                             (let* ((_%__stx426622426623%_ _%$%g425735426103%_)
                                    (_%$%g426117426147%_
                                     (lambda ()
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%__stx426622426623%_)))))
                               (let ((_%__kont426624426625%_
                                      (lambda (_%$%g426119426242%_
                                               _%$%g426120426243%_
                                               _%$%g426121426244%_)
                                        (if (null? _%clauses425729%_)
                                            (let* ((_%$%negation426268426275%_
                                                    _%negation425728%_)
                                                   (_%$%E426270426278%_
                                                    (lambda ()
                                                      (let ()
                                                        (declare (not safe))
                                                        (error '"No clause matching"
                                                               _%$%negation426268426275%_
                                                               '([E
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          .
                          negate])))
              '#!void))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%$%K426271426284%_
                                                    (lambda (_%negate426281%_
                                                             _%E426282%_)
                                                      (let ((__tmp429602
                                                             (cons '%#let-values
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons (cons (cons (cons _%E426282%_ '())
                                             (cons _%negate426281%_ '()))
                                       '())
                                 (cons (cons '%#let-values
                                             (cons (cons (cons (cons _%$%g426121426244%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '())
                       (cons (let ()
                               (##fast-call
                                gxc#compile-e__0
                                _%$%g426120426243%_))
                             '()))
                 '())
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (cons _%$%g426119426242%_
                                                         '())))
                                       '())))))
                (##fast-call
                 gxc#xform-wrap-source
                 __tmp429602
                 _%stx425606%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (if (pair? _%$%negation426268426275%_)
                                                  (let ((_%$%hd426272426287%_
                                                         (##car _%$%negation426268426275%_))
                                                        (_%$%tl426273426289%_
                                                         (##cdr _%$%negation426268426275%_)))
                                                    (let* ((_%E426292%_
                                                            _%$%hd426272426287%_)
                                                           (_%negate426294%_
                                                            _%$%tl426273426289%_))
                                                      (declare (not safe))
                                                      (_%$%K426271426284%_
                                                       _%negate426294%_
                                                       _%E426292%_)))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%E426270426278%_))))
                                            (gxc#optimize-match-body
                                             _%stx425606%_
                                             _%negation425728%_
                                             (cons (cons '#f
                                                         (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#datum->syntax__0 '#f '%#lambda))
                       (cons '() (cons _%$%g426119426242%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   _%clauses425729%_)
                                             (cons (cons _%$%g426121426244%_
                                                         (let ()
                                                           (##fast-call
                                                            gxc#compile-e__0
                                                            _%$%g426120426243%_)))
                                                   _%konts425730%_)))))
                                     (_%__kont426626426627%_
                                      (lambda ()
                                        (let* ((_%$%negation426153426160%_
                                                _%negation425728%_)
                                               (_%$%E426155426163%_
                                                (lambda ()
                                                  (let ()
                                                    (declare (not safe))
                                                    (error '"No clause matching"
                                                           _%$%negation426153426160%_
                                                           '([E . negate])))
                                                  '#!void))
                                               (_%$%K426156426169%_
                                                (lambda (_%negate426166%_
                                                         _%E426167%_)
                                                  (let ((__tmp429603
                                                         (cons '%#let-values
                                                               (cons (cons (cons (cons _%E426167%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                               '())
                                         (cons _%negate426166%_ '()))
                                   '())
                             (cons _%$%g425735426103%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     gxc#xform-wrap-source
                                                     __tmp429603
                                                     _%stx425606%_)))))
                                          (if (pair? _%$%negation426153426160%_)
                                              (let ((_%$%hd426157426172%_
                                                     (##car _%$%negation426153426160%_))
                                                    (_%$%tl426158426174%_
                                                     (##cdr _%$%negation426153426160%_)))
                                                (let* ((_%E426177%_
                                                        _%$%hd426157426172%_)
                                                       (_%negate426179%_
                                                        _%$%tl426158426174%_))
                                                  (declare (not safe))
                                                  (_%$%K426156426169%_
                                                   _%negate426179%_
                                                   _%E426177%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%E426155426163%_)))))))
                                 (let ((_%$%g426116426181%_
                                        (lambda ()
                                          (if (null? _%clauses425729%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%__kont426626426627%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g426117426147%_))))))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%__stx426622426623%_))
                                       (let ((_%$%e426122426186%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%__stx426622426623%_))))
                                         (let ((_%$%tl426124426191%_
                                                (##cdr _%$%e426122426186%_))
                                               (_%$%hd426123426189%_
                                                (##car _%$%e426122426186%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#identifier?
                                                  _%$%hd426123426189%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-eq?
                                                      '%#let-values
                                                      _%$%hd426123426189%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl426124426191%_))
                                                       (let ((_%$%e426125426194%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl426124426191%_))))
                 (let ((_%$%tl426127426199%_ (##cdr _%$%e426125426194%_))
                       (_%$%hd426126426197%_ (##car _%$%e426125426194%_)))
                   (if (let () (##fast-call gx#stx-pair? _%$%hd426126426197%_))
                       (let ((_%$%e426128426202%_
                              (let ()
                                (##fast-call gx#stx-e _%$%hd426126426197%_))))
                         (let ((_%$%tl426130426207%_
                                (##cdr _%$%e426128426202%_))
                               (_%$%hd426129426205%_
                                (##car _%$%e426128426202%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%hd426129426205%_))
                               (let ((_%$%e426131426210%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%hd426129426205%_))))
                                 (let ((_%$%tl426133426215%_
                                        (##cdr _%$%e426131426210%_))
                                       (_%$%hd426132426213%_
                                        (##car _%$%e426131426210%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd426132426213%_))
                                       (let ((_%$%e426134426218%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd426132426213%_))))
                                         (let ((_%$%tl426136426223%_
                                                (##cdr _%$%e426134426218%_))
                                               (_%$%hd426135426221%_
                                                (##car _%$%e426134426218%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-null?
                                                  _%$%tl426136426223%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl426133426215%_))
                                                   (let ((_%$%e426137426226%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl426133426215%_))))
                                                     (let ((_%$%tl426139426231%_
                                                            (##cdr _%$%e426137426226%_))
                                                           (_%$%hd426138426229%_
                                                            (##car _%$%e426137426226%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl426139426231%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-null? _%$%tl426130426207%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl426127426199%_))
                           (let ((_%$%e426140426234%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl426127426199%_))))
                             (let ((_%$%tl426142426239%_
                                    (##cdr _%$%e426140426234%_))
                                   (_%$%hd426141426237%_
                                    (##car _%$%e426140426234%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl426142426239%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%__kont426624426625%_
                                      _%$%hd426141426237%_
                                      _%$%hd426138426229%_
                                      _%$%hd426135426221%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g426116426181%_)))))
                           (let () (declare (not safe)) (_%$%g426116426181%_)))
                       (let () (declare (not safe)) (_%$%g426116426181%_)))
                   (let () (declare (not safe)) (_%$%g426116426181%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g426116426181%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g426116426181%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g426116426181%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g426116426181%_)))))
                       (let () (declare (not safe)) (_%$%g426116426181%_)))))
               (let () (declare (not safe)) (_%$%g426116426181%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g426116426181%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g426116426181%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g426116426181%_))))))))
                          (_%__kont426690426691%_
                           (lambda (_%$%g425745425834%_
                                    _%$%g425746425835%_
                                    _%$%g425747425836%_)
                             (let* ((_%__stx426506426507%_ _%$%g425746425835%_)
                                    (_%$%g425863425912%_
                                     (lambda ()
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%__stx426506426507%_)))))
                               (let ((_%__kont426508426509%_
                                      (lambda (_%$%g425865426040%_
                                               _%$%g425866426041%_
                                               _%$%g425867426042%_)
                                        (let ((__tmp429605
                                               (cons (cons _%$%g425747425836%_
                                                           (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#datum->syntax__0 '#f '%#lambda))
                         (cons '() (cons _%$%g425865426040%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%clauses425729%_))
                                              (__tmp429604
                                               (cons (cons _%$%g425867426042%_
                                                           (let ()
                                                             (##fast-call
                                                              gxc#compile-e__0
                                                              _%$%g425866426041%_)))
                                                     _%konts425730%_)))
                                          (declare (not safe))
                                          (_%lp425725%_
                                           _%$%g425745425834%_
                                           _%negation425728%_
                                           __tmp429605
                                           __tmp429604))))
                                     (_%__kont426510426511%_
                                      (lambda (_%$%g425898425941%_)
                                        (let ((__tmp429606
                                               (cons _%$%g425747425836%_
                                                     (let ()
                                                       (##fast-call
                                                        gxc#compile-e__0
                                                        _%$%g425898425941%_)))))
                                          (declare (not safe))
                                          (_%lp425725%_
                                           _%$%g425745425834%_
                                           __tmp429606
                                           _%clauses425729%_
                                           _%konts425730%_)))))
                                 (let ((_%__match426599426600%_
                                        (lambda (_%$%e425899425917%_
                                                 _%$%hd425900425920%_
                                                 _%$%tl425901425922%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#begin-annotation
                                                 _%$%hd425900425920%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl425901425922%_))
                                                  (let ((_%$%e425902425925%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl425901425922%_))))
                                                    (let ((_%$%tl425904425930%_
                                                           (##cdr _%$%e425902425925%_))
                                                          (_%$%hd425903425928%_
                                                           (##car _%$%e425902425925%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#identifier?
                                                             _%$%hd425903425928%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-eq?
                         '@match-else
                         _%$%hd425903425928%_))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl425904425930%_))
                          (let ((_%$%e425905425933%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl425904425930%_))))
                            (let ((_%$%tl425907425938%_
                                   (##cdr _%$%e425905425933%_))
                                  (_%$%hd425906425936%_
                                   (##car _%$%e425905425933%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl425907425938%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%__kont426510426511%_
                                     _%$%hd425906425936%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g425863425912%_)))))
                          (let () (declare (not safe)) (_%$%g425863425912%_)))
                      (let () (declare (not safe)) (_%$%g425863425912%_)))
                  (let () (declare (not safe)) (_%$%g425863425912%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g425863425912%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g425863425912%_))))))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%__stx426506426507%_))
                                       (let ((_%$%e425868425960%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%__stx426506426507%_))))
                                         (let ((_%$%tl425870425965%_
                                                (##cdr _%$%e425868425960%_))
                                               (_%$%hd425869425963%_
                                                (##car _%$%e425868425960%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#identifier?
                                                  _%$%hd425869425963%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-eq?
                                                      '%#lambda
                                                      _%$%hd425869425963%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl425870425965%_))
                                                       (let ((_%$%e425871425968%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl425870425965%_))))
                 (let ((_%$%tl425873425973%_ (##cdr _%$%e425871425968%_))
                       (_%$%hd425872425971%_ (##car _%$%e425871425968%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%hd425872425971%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl425873425973%_))
                           (let ((_%$%e425874425976%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl425873425973%_))))
                             (let ((_%$%tl425876425981%_
                                    (##cdr _%$%e425874425976%_))
                                   (_%$%hd425875425979%_
                                    (##car _%$%e425874425976%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd425875425979%_))
                                   (let ((_%$%e425877425984%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd425875425979%_))))
                                     (let ((_%$%tl425879425989%_
                                            (##cdr _%$%e425877425984%_))
                                           (_%$%hd425878425987%_
                                            (##car _%$%e425877425984%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#identifier?
                                              _%$%hd425878425987%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-eq?
                                                  '%#let-values
                                                  _%$%hd425878425987%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl425879425989%_))
                                                   (let ((_%$%e425880425992%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl425879425989%_))))
                                                     (let ((_%$%tl425882425997%_
                                                            (##cdr _%$%e425880425992%_))
                                                           (_%$%hd425881425995%_
                                                            (##car _%$%e425880425992%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%hd425881425995%_))
                                                           (let ((_%$%e425883426000%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%hd425881425995%_))))
                     (let ((_%$%tl425885426005%_ (##cdr _%$%e425883426000%_))
                           (_%$%hd425884426003%_ (##car _%$%e425883426000%_)))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%hd425884426003%_))
                           (let ((_%$%e425886426008%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%hd425884426003%_))))
                             (let ((_%$%tl425888426013%_
                                    (##cdr _%$%e425886426008%_))
                                   (_%$%hd425887426011%_
                                    (##car _%$%e425886426008%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd425887426011%_))
                                   (let ((_%$%e425889426016%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd425887426011%_))))
                                     (let ((_%$%tl425891426021%_
                                            (##cdr _%$%e425889426016%_))
                                           (_%$%hd425890426019%_
                                            (##car _%$%e425889426016%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-null?
                                              _%$%tl425891426021%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%tl425888426013%_))
                                               (let ((_%$%e425892426024%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%tl425888426013%_))))
                                                 (let ((_%$%tl425894426029%_
                                                        (##cdr _%$%e425892426024%_))
                                                       (_%$%hd425893426027%_
                                                        (##car _%$%e425892426024%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-null?
                                                          _%$%tl425894426029%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl425885426005%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%tl425882425997%_))
                       (let ((_%$%e425895426032%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl425882425997%_))))
                         (let ((_%$%tl425897426037%_
                                (##cdr _%$%e425895426032%_))
                               (_%$%hd425896426035%_
                                (##car _%$%e425895426032%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl425897426037%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl425876425981%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%__kont426508426509%_
                                      _%$%hd425896426035%_
                                      _%$%hd425893426027%_
                                      _%$%hd425890426019%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g425863425912%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g425863425912%_)))))
                       (let () (declare (not safe)) (_%$%g425863425912%_)))
                   (let () (declare (not safe)) (_%$%g425863425912%_)))
               (let () (declare (not safe)) (_%$%g425863425912%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g425863425912%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g425863425912%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g425863425912%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%g425863425912%_)))))
                   (let () (declare (not safe)) (_%$%g425863425912%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g425863425912%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g425863425912%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g425863425912%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g425863425912%_)))))
                           (let () (declare (not safe)) (_%$%g425863425912%_)))
                       (let () (declare (not safe)) (_%$%g425863425912%_)))))
               (let () (declare (not safe)) (_%$%g425863425912%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%__match426599426600%_
                                                      _%$%e425868425960%_
                                                      _%$%hd425869425963%_
                                                      _%$%tl425870425965%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g425863425912%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g425863425912%_)))))))))
                      (let ((_%__match426727426728%_
                             (lambda (_%$%e425748425778%_
                                      _%$%hd425749425781%_
                                      _%$%tl425750425783%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-eq?
                                      '%#let-values
                                      _%$%hd425749425781%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%tl425750425783%_))
                                       (let ((_%$%e425751425786%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%tl425750425783%_))))
                                         (let ((_%$%tl425753425791%_
                                                (##cdr _%$%e425751425786%_))
                                               (_%$%hd425752425789%_
                                                (##car _%$%e425751425786%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%hd425752425789%_))
                                               (let ((_%$%e425754425794%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%hd425752425789%_))))
                                                 (let ((_%$%tl425756425799%_
                                                        (##cdr _%$%e425754425794%_))
                                                       (_%$%hd425755425797%_
                                                        (##car _%$%e425754425794%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%hd425755425797%_))
                                                       (let ((_%$%e425757425802%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%hd425755425797%_))))
                 (let ((_%$%tl425759425807%_ (##cdr _%$%e425757425802%_))
                       (_%$%hd425758425805%_ (##car _%$%e425757425802%_)))
                   (if (let () (##fast-call gx#stx-pair? _%$%hd425758425805%_))
                       (let ((_%$%e425760425810%_
                              (let ()
                                (##fast-call gx#stx-e _%$%hd425758425805%_))))
                         (let ((_%$%tl425762425815%_
                                (##cdr _%$%e425760425810%_))
                               (_%$%hd425761425813%_
                                (##car _%$%e425760425810%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl425762425815%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%tl425759425807%_))
                                   (let ((_%$%e425763425818%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%tl425759425807%_))))
                                     (let ((_%$%tl425765425823%_
                                            (##cdr _%$%e425763425818%_))
                                           (_%$%hd425764425821%_
                                            (##car _%$%e425763425818%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-null?
                                              _%$%tl425765425823%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-null?
                                                  _%$%tl425756425799%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl425753425791%_))
                                                   (let ((_%$%e425766425826%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl425753425791%_))))
                                                     (let ((_%$%tl425768425831%_
                                                            (##cdr _%$%e425766425826%_))
                                                           (_%$%hd425767425829%_
                                                            (##car _%$%e425766425826%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl425768425831%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%__kont426690426691%_
                                                              _%$%hd425767425829%_
                                                              _%$%hd425764425821%_
                                                              _%$%hd425761425813%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%g425733425773%_)))))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g425733425773%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g425733425773%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g425733425773%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g425733425773%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g425733425773%_)))))
                       (let () (declare (not safe)) (_%$%g425733425773%_)))))
               (let () (declare (not safe)) (_%$%g425733425773%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g425733425773%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g425733425773%_)))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g425733425773%_))))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx426686426687%_))
                            (let ((_%$%e425736426079%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx426686426687%_))))
                              (let ((_%$%tl425738426084%_
                                     (##cdr _%$%e425736426079%_))
                                    (_%$%hd425737426082%_
                                     (##car _%$%e425736426079%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd425737426082%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#begin-annotation
                                           _%$%hd425737426082%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl425738426084%_))
                                            (let ((_%$%e425739426087%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl425738426084%_))))
                                              (let ((_%$%tl425741426092%_
                                                     (##cdr _%$%e425739426087%_))
                                                    (_%$%hd425740426090%_
                                                     (##car _%$%e425739426087%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd425740426090%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '@match-body
                                                           _%$%hd425740426090%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl425741426092%_))
                                                            (let ((_%$%e425742426095%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl425741426092%_))))
                      (let ((_%$%tl425744426100%_ (##cdr _%$%e425742426095%_))
                            (_%$%hd425743426098%_ (##car _%$%e425742426095%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl425744426100%_))
                            (let ()
                              (declare (not safe))
                              (_%__kont426688426689%_ _%$%hd425743426098%_))
                            (let ()
                              (declare (not safe))
                              (_%$%g425733425773%_)))))
                    (let () (declare (not safe)) (_%$%g425733425773%_)))
                (let () (declare (not safe)) (_%$%g425733425773%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g425733425773%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g425733425773%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%__match426727426728%_
                                           _%$%e425736426079%_
                                           _%$%hd425737426082%_
                                           _%$%tl425738426084%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g425733425773%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g425733425773%_)))))))
                (let ()
                  (declare (not safe))
                  (_%$%g425608425638%_ _%$%g425609425641%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g425608425638%_
                                                   _%$%g425609425641%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g425608425638%_
                                               _%$%g425609425641%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g425608425638%_
                                           _%$%g425609425641%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g425608425638%_ _%$%g425609425641%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g425608425638%_ _%$%g425609425641%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g425608425638%_ _%$%g425609425641%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g425608425638%_
                                                       _%$%g425609425641%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g425608425638%_
                                               _%$%g425609425641%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g425608425638%_
                                       _%$%g425609425641%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g425608425638%_ _%$%g425609425641%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g425608425638%_ _%$%g425609425641%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g425608425638%_ _%$%g425609425641%_))))))
        (declare (not safe))
        (_%$%g425607426302%_ _%stx425606%_))))
  (define gxc#optimize-match-body
    (lambda (_%stx425317%_
             _%negation425318%_
             _%clauses425319%_
             _%konts425320%_)
      (letrec ((_%push-variables425322%_
                (lambda (_%clause425566%_ _%kont425567%_)
                  (let ((_%$%clause425568425578%_ _%clause425566%_)
                        (_%$%kont425569425579%_ _%kont425567%_))
                    (let* ((_%$%E425571425582%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (error '"No clause matching"
                                       _%$%clause425568425578%_
                                       _%$%kont425569425579%_
                                       '([clause-name . clause-lambda]
                                         [K . _])))
                              '#!void))
                           (_%$%K425572425589%_
                            (lambda (_%clause-lambda425585%_
                                     _%clause-name425586%_
                                     _%K425587%_)
                              (cons _%clause-name425586%_
                                    (gxc#apply-push-match-vars__%
                                     '#f
                                     '()
                                     _%K425587%_
                                     _%clause-lambda425585%_)))))
                      (if (pair? _%$%clause425568425578%_)
                          (let ((_%$%hd425575425592%_
                                 (##car _%$%clause425568425578%_))
                                (_%$%tl425576425594%_
                                 (##cdr _%$%clause425568425578%_)))
                            (let* ((_%clause-name425597%_ _%$%hd425575425592%_)
                                   (_%clause-lambda425599%_
                                    _%$%tl425576425594%_))
                              (if (pair? _%$%kont425569425579%_)
                                  (let* ((_%$%hd425573425601%_
                                          (##car _%$%kont425569425579%_))
                                         (_%K425604%_ _%$%hd425573425601%_))
                                    (declare (not safe))
                                    (_%$%K425572425589%_
                                     _%clause-lambda425599%_
                                     _%clause-name425597%_
                                     _%K425604%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E425571425582%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%E425571425582%_)))))))
               (_%start-match425323%_
                (lambda (_%kont425500%_)
                  (let* ((_%$%g425502425518%_
                          (lambda (_%$%g425503425515%_)
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g425503425515%_))))
                         (_%$%g425501425563%_
                          (lambda (_%$%g425503425521%_)
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%g425503425521%_))
                                (let ((_%$%e425505425523%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g425503425521%_))))
                                  (let ((_%$%hd425506425526%_
                                         (##car _%$%e425505425523%_))
                                        (_%$%tl425507425528%_
                                         (##cdr _%$%e425505425523%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd425506425526%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#lambda
                                               _%$%hd425506425526%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl425507425528%_))
                                                (let ((_%$%e425508425531%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl425507425528%_))))
                                                  (let ((_%$%hd425509425534%_
                                                         (##car _%$%e425508425531%_))
                                                        (_%$%tl425510425536%_
                                                         (##cdr _%$%e425508425531%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%hd425509425534%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl425510425536%_))
                                                            (let ((_%$%e425511425539%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl425510425536%_))))
                      (let ((_%$%hd425512425542%_ (##car _%$%e425511425539%_))
                            (_%$%tl425513425544%_ (##cdr _%$%e425511425539%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl425513425544%_))
                            _%$%hd425512425542%_
                            (let ()
                              (declare (not safe))
                              (_%$%g425502425518%_ _%$%g425503425521%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g425502425518%_ _%$%g425503425521%_)))
                (let ()
                  (declare (not safe))
                  (_%$%g425502425518%_ _%$%g425503425521%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g425502425518%_
                                                   _%$%g425503425521%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g425502425518%_
                                               _%$%g425503425521%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g425502425518%_
                                           _%$%g425503425521%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g425502425518%_
                                   _%$%g425503425521%_))))))
                    (declare (not safe))
                    (_%$%g425501425563%_ _%kont425500%_))))
               (_%match-body425324%_
                (lambda (_%blocks425399%_)
                  (let* ((_%$%blocks425400425409%_ _%blocks425399%_)
                         (_%$%E425402425412%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (error '"No clause matching"
                                     _%$%blocks425400425409%_
                                     '([[#f . start] . rest])))
                            '#!void))
                         (_%$%K425403425483%_
                          (lambda (_%rest425415%_ _%start425416%_)
                            (let _%lp425418%_ ((_%rest425420%_ _%rest425415%_)
                                               (_%body425421%_
                                                (let ()
                                                  (declare (not safe))
                                                  (_%start-match425323%_
                                                   _%start425416%_))))
                              (let* ((_%$%rest425422425430%_ _%rest425420%_)
                                     (_%$%else425424425438%_
                                      (lambda () _%body425421%_))
                                     (_%$%K425426425471%_
                                      (lambda (_%rest425441%_ _%block425442%_)
                                        (let* ((_%$%block425443425450%_
                                                _%block425442%_)
                                               (_%$%E425445425453%_
                                                (lambda ()
                                                  (let ()
                                                    (declare (not safe))
                                                    (error '"No clause matching"
                                                           _%$%block425443425450%_
                                                           '([K . kont])))
                                                  '#!void))
                                               (_%$%K425446425459%_
                                                (lambda (_%kont425456%_
                                                         _%K425457%_)
                                                  (let ((__tmp429607
                                                         (cons '%#let-values
                                                               (cons (cons (cons (cons _%K425457%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                               '())
                                         (cons _%kont425456%_ '()))
                                   '())
                             (cons _%body425421%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%lp425418%_
                                                     _%rest425441%_
                                                     __tmp429607)))))
                                          (if (pair? _%$%block425443425450%_)
                                              (let ((_%$%hd425447425462%_
                                                     (##car _%$%block425443425450%_))
                                                    (_%$%tl425448425464%_
                                                     (##cdr _%$%block425443425450%_)))
                                                (let* ((_%K425467%_
                                                        _%$%hd425447425462%_)
                                                       (_%kont425469%_
                                                        _%$%tl425448425464%_))
                                                  (declare (not safe))
                                                  (_%$%K425446425459%_
                                                   _%kont425469%_
                                                   _%K425467%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%E425445425453%_)))))))
                                (if (pair? _%$%rest425422425430%_)
                                    (let ((_%$%hd425427425474%_
                                           (##car _%$%rest425422425430%_))
                                          (_%$%tl425428425476%_
                                           (##cdr _%$%rest425422425430%_)))
                                      (let* ((_%block425479%_
                                              _%$%hd425427425474%_)
                                             (_%rest425481%_
                                              _%$%tl425428425476%_))
                                        (declare (not safe))
                                        (_%$%K425426425471%_
                                         _%rest425481%_
                                         _%block425479%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else425424425438%_))))))))
                    (if (pair? _%$%blocks425400425409%_)
                        (let ((_%$%hd425404425486%_
                               (##car _%$%blocks425400425409%_))
                              (_%$%tl425405425488%_
                               (##cdr _%$%blocks425400425409%_)))
                          (if (pair? _%$%hd425404425486%_)
                              (let ((_%$%hd425406425491%_
                                     (##car _%$%hd425404425486%_))
                                    (_%$%tl425407425493%_
                                     (##cdr _%$%hd425404425486%_)))
                                (if (##eq? _%$%hd425406425491%_ '#f)
                                    (let* ((_%start425496%_
                                            _%$%tl425407425493%_)
                                           (_%rest425498%_
                                            _%$%tl425405425488%_))
                                      (declare (not safe))
                                      (_%$%K425403425483%_
                                       _%rest425498%_
                                       _%start425496%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%E425402425412%_))))
                              (let ()
                                (declare (not safe))
                                (_%$%E425402425412%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%E425402425412%_)))))))
        (let ((__tmp429609
               (lambda ()
                 (let* ((_%clauses425327%_
                         (map _%push-variables425322%_
                              _%clauses425319%_
                              _%konts425320%_))
                        (_%blocks425329%_
                         (gxc#optimize-match-basic-blocks _%clauses425327%_))
                        (_%blocks425331%_
                         (gxc#optimize-match-fold-basic-blocks
                          _%blocks425329%_))
                        (_%body425333%_
                         (let ()
                           (declare (not safe))
                           (_%match-body425324%_ _%blocks425331%_)))
                        (_%bind425367%_
                         (map (lambda (_%$%e425334425336%_)
                                (let* ((_%$%$%e425334425338425345%_
                                        _%$%e425334425336%_)
                                       (_%$%E425340425349%_
                                        (lambda ()
                                          (let ()
                                            (declare (not safe))
                                            (error '"No clause matching"
                                                   _%$%$%e425334425338425345%_
                                                   '([K . kont])))
                                          '#!void))
                                       (_%$%K425341425355%_
                                        (lambda (_%kont425352%_ _%K425353%_)
                                          (cons (cons _%K425353%_ '())
                                                (cons _%kont425352%_ '())))))
                                  (if (pair? _%$%$%e425334425338425345%_)
                                      (let ((_%$%hd425342425358%_
                                             (##car _%$%$%e425334425338425345%_))
                                            (_%$%tl425343425360%_
                                             (##cdr _%$%$%e425334425338425345%_)))
                                        (let* ((_%K425363%_
                                                _%$%hd425342425358%_)
                                               (_%kont425365%_
                                                _%$%tl425343425360%_))
                                          (declare (not safe))
                                          (_%$%K425341425355%_
                                           _%kont425365%_
                                           _%K425363%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%E425340425349%_)))))
                              _%konts425320%_))
                        (_%negate425396%_
                         (let* ((_%$%negation425368425375%_ _%negation425318%_)
                                (_%$%E425370425378%_
                                 (lambda ()
                                   (let ()
                                     (declare (not safe))
                                     (error '"No clause matching"
                                            _%$%negation425368425375%_
                                            '([K . kont])))
                                   '#!void))
                                (_%$%K425371425384%_
                                 (lambda (_%kont425381%_ _%K425382%_)
                                   (cons (cons _%K425382%_ '())
                                         (cons _%kont425381%_ '())))))
                           (if (pair? _%$%negation425368425375%_)
                               (let ((_%$%hd425372425387%_
                                      (##car _%$%negation425368425375%_))
                                     (_%$%tl425373425389%_
                                      (##cdr _%$%negation425368425375%_)))
                                 (let* ((_%K425392%_ _%$%hd425372425387%_)
                                        (_%kont425394%_ _%$%tl425373425389%_))
                                   (declare (not safe))
                                   (_%$%K425371425384%_
                                    _%kont425394%_
                                    _%K425392%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%E425370425378%_)))))
                        (__tmp429610
                         (cons '%#let-values
                               (cons (cons _%negate425396%_ '())
                                     (cons (cons '%#let-values
                                                 (cons _%bind425367%_
                                                       (cons _%body425333%_
                                                             '())))
                                           '())))))
                   (##fast-call
                    gxc#xform-wrap-source
                    __tmp429610
                    _%stx425317%_))))
              (__tmp429608
               (let ((__obj429573
                      (##structure gx#local-context::t '#f '#f '#f '#f '#f)))
                 (let () (##fast-call gx#local-context:::init!__0 __obj429573))
                 __obj429573)))
          (##fast-call
           call-with-parameters__1
           __tmp429609
           gx#current-expander-context
           __tmp429608)))))
  (define gxc#optimize-match-basic-blocks
    (lambda (_%clauses425277%_)
      (let _%lp425279%_ ((_%rest425281%_ _%clauses425277%_)
                         (_%blocks425282%_ '()))
        (let* ((_%$%rest425283425291%_ _%rest425281%_)
               (_%$%else425285425299%_ (lambda () (reverse _%blocks425282%_)))
               (_%$%K425287425305%_
                (lambda (_%rest425302%_ _%clause425303%_)
                  (let ((__tmp429611
                         (gxc#optimize-match-lift-basic-blocks
                          _%clause425303%_
                          _%blocks425282%_)))
                    (declare (not safe))
                    (_%lp425279%_ _%rest425302%_ __tmp429611)))))
          (if (pair? _%$%rest425283425291%_)
              (let ((_%$%hd425288425308%_ (##car _%$%rest425283425291%_))
                    (_%$%tl425289425310%_ (##cdr _%$%rest425283425291%_)))
                (let* ((_%clause425313%_ _%$%hd425288425308%_)
                       (_%rest425315%_ _%$%tl425289425310%_))
                  (declare (not safe))
                  (_%$%K425287425305%_ _%rest425315%_ _%clause425313%_)))
              (let () (declare (not safe)) (_%$%else425285425299%_)))))))
  (define gxc#optimize-match-lift-basic-blocks
    (lambda (_%clause424625%_ _%blocks424626%_)
      (letrec ((_%bind->args424628%_
                (lambda (_%bind425272%_)
                  (let ((__tmp429612
                         (lambda (_%b425274%_ _%r425275%_)
                           (cons (cons '%#ref (cons (car _%b425274%_) '()))
                                 _%r425275%_))))
                    (##fast-call foldl__0 __tmp429612 '() _%bind425272%_))))
               (_%create-block424629%_
                (lambda (_%body425220%_
                         _%let-bind425221%_
                         _%bind425222%_
                         _%assert425223%_)
                  (let* ((_%id425225%_
                          (let ((__tmp429613 (##gensym '__match)))
                            (##fast-call make-symbol__0 __tmp429613)))
                         (_%id425227%_
                          (let ()
                            (##fast-call
                             gx#core-quote-syntax__0
                             _%id425225%_)))
                         (_%_425229%_
                          (let ()
                            (##fast-call
                             gxc#compile-bind-runtime!
                             _%id425227%_)))
                         (_%block425231%_
                          (cons _%id425227%_
                                (cons _%body425220%_
                                      (cons _%bind425222%_
                                            (cons _%assert425223%_ '())))))
                         (_%continue425233%_
                          (cons '%#call
                                (cons (cons '%#ref (cons _%id425227%_ '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%bind->args424628%_
                                         _%bind425222%_)))))
                         (_%continue425269%_
                          (if (null? _%let-bind425221%_)
                              _%continue425233%_
                              (let ((_%locals425267%_
                                     (map (lambda (_%$%e425234425236%_)
                                            (let* ((_%$%$%e425234425238425245%_
                                                    _%$%e425234425236%_)
                                                   (_%$%E425240425249%_
                                                    (lambda ()
                                                      (let ()
                                                        (declare (not safe))
                                                        (error '"No clause matching"
                                                               _%$%$%e425234425238425245%_
                                                               '([id . expr])))
                                                      '#!void))
                                                   (_%$%K425241425255%_
                                                    (lambda (_%expr425252%_
                                                             _%id425253%_)
                                                      (cons (cons _%id425253%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '())
                    (cons _%expr425252%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (if (pair? _%$%$%e425234425238425245%_)
                                                  (let ((_%$%hd425242425258%_
                                                         (##car _%$%$%e425234425238425245%_))
                                                        (_%$%tl425243425260%_
                                                         (##cdr _%$%$%e425234425238425245%_)))
                                                    (let* ((_%id425263%_
                                                            _%$%hd425242425258%_)
                                                           (_%expr425265%_
                                                            _%$%tl425243425260%_))
                                                      (declare (not safe))
                                                      (_%$%K425241425255%_
                                                       _%expr425265%_
                                                       _%id425263%_)))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%E425240425249%_)))))
                                          _%let-bind425221%_)))
                                (cons '%#let-values
                                      (cons _%locals425267%_
                                            (cons _%continue425233%_ '())))))))
                    (values _%continue425269%_ _%block425231%_))))
               (_%basic-block424630%_
                (lambda (_%body424810%_ _%bind424811%_ _%assert424812%_)
                  (let* ((_%__stx426794426795%_ _%body424810%_)
                         (_%$%g424817424901%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx426794426795%_)))))
                    (let ((_%__kont426796426797%_
                           (lambda (_%$%g424819425156%_
                                    _%$%g424820425157%_
                                    _%$%g424821425158%_)
                             (let ((_g429614_
                                    (let ((__tmp429615
                                           (cons (cons _%$%g424821425158%_ '#t)
                                                 _%assert424812%_)))
                                      (declare (not safe))
                                      (_%create-block424629%_
                                       _%$%g424820425157%_
                                       '()
                                       _%bind424811%_
                                       __tmp429615))))
                               (begin
                                 #!void
                                 (let ((_%k-continue425176%_
                                        (##values-ref _g429614_ 0))
                                       (_%k-block425177%_
                                        (##values-ref _g429614_ 1)))
                                   (let* ((_%__stx426776426777%_
                                           _%$%g424819425156%_)
                                          (_%$%g425180425189%_
                                           (lambda ()
                                             (let ()
                                               (declare (not safe))
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%__stx426776426777%_)))))
                                     (let ((_%__kont426778426779%_
                                            (lambda ()
                                              (values (cons '%#if
                                                            (cons _%$%g424821425158%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%k-continue425176%_
                                (cons _%$%g424819425156%_ '()))))
              (cons _%k-block425177%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (_%__kont426780426781%_
                                            (lambda ()
                                              (let ((_g429616_
                                                     (let ((__tmp429617
                                                            (cons (cons _%$%g424821425158%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '#f)
                          _%assert424812%_)))
               (declare (not safe))
               (_%create-block424629%_
                _%$%g424819425156%_
                '()
                _%bind424811%_
                __tmp429617))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (begin
                                                  #!void
                                                  (let ((_%e-continue425196%_
                                                         (##values-ref
                                                          _g429616_
                                                          0))
                                                        (_%e-block425197%_
                                                         (##values-ref
                                                          _g429616_
                                                          1)))
                                                    (values (cons '%#if
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%g424821425158%_
                                (cons _%k-continue425176%_
                                      (cons _%e-continue425196%_ '()))))
                    (cons _%k-block425177%_
                          (cons _%e-block425197%_ '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%__stx426776426777%_))
                                           (let ((_%$%e425182425204%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%__stx426776426777%_))))
                                             (let ((_%$%tl425184425209%_
                                                    (##cdr _%$%e425182425204%_))
                                                   (_%$%hd425183425207%_
                                                    (##car _%$%e425182425204%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#identifier?
                                                      _%$%hd425183425207%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-eq?
                                                          '%#call
                                                          _%$%hd425183425207%_))
                                                       (_%__kont426778426779%_)
                                                       (_%__kont426780426781%_))
                                                   (_%__kont426780426781%_))))
                                           (_%__kont426780426781%_)))))))))
                          (_%__kont426798426799%_
                           (lambda () (values _%body424810%_ '())))
                          (_%__kont426802426803%_
                           (lambda (_%$%g424865424985%_
                                    _%$%g424866424986%_
                                    _%$%g424867424987%_)
                             (let* ((_%let-bind425022%_
                                     (map cons
                                          (let ((__tmp429618
                                                 (lambda (_%$%g425007425010%_
                                                          _%$%g425008425012%_)
                                                   (cons _%$%g425007425010%_
                                                         _%$%g425008425012%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp429618
                                             '()
                                             _%$%g424867424987%_))
                                          (let ((__tmp429619
                                                 (lambda (_%$%g425014425017%_
                                                          _%$%g425015425019%_)
                                                   (cons _%$%g425014425017%_
                                                         _%$%g425015425019%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp429619
                                             '()
                                             _%$%g424866424986%_))))
                                    (_g429620_
                                     (let ((__tmp429621
                                            (let ()
                                              (##fast-call
                                               foldl__0
                                               cons
                                               _%bind424811%_
                                               _%let-bind425022%_))))
                                       (declare (not safe))
                                       (_%create-block424629%_
                                        _%$%g424865424985%_
                                        _%let-bind425022%_
                                        __tmp429621
                                        _%assert424812%_))))
                               (begin
                                 #!void
                                 (let ((_%continue425024%_
                                        (##values-ref _g429620_ 0))
                                       (_%block425025%_
                                        (##values-ref _g429620_ 1)))
                                   (values _%continue425024%_
                                           (cons _%block425025%_ '())))))))
                          (_%__kont426806426807%_
                           (lambda () (values _%body424810%_ '()))))
                      (let* ((_%__match426885426886%_
                              (lambda (_%$%e424868424913%_
                                       _%$%hd424869424916%_
                                       _%$%tl424870424918%_
                                       _%$%e424871424921%_
                                       _%$%hd424872424924%_
                                       _%$%tl424873424926%_
                                       _%__splice426804426805%_
                                       _%$%target424874424929%_
                                       _%$%tl424876424931%_)
                                (letrec ((_%$%loop424877424934%_
                                          (lambda (_%$%hd424875424937%_
                                                   _%$%expr424881424939%_
                                                   _%$%id424882424940%_)
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd424875424937%_))
                                                (let ((_%$%e424878424942%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd424875424937%_))))
                                                  (let ((_%$%lp-tl424880424947%_
                                                         (##cdr _%$%e424878424942%_))
                                                        (_%$%lp-hd424879424945%_
                                                         (##car _%$%e424878424942%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%lp-hd424879424945%_))
                                                        (let ((_%$%e424885424950%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%lp-hd424879424945%_))))
                  (let ((_%$%tl424887424955%_ (##cdr _%$%e424885424950%_))
                        (_%$%hd424886424953%_ (##car _%$%e424885424950%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd424886424953%_))
                        (let ((_%$%e424888424958%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd424886424953%_))))
                          (let ((_%$%tl424890424963%_
                                 (##cdr _%$%e424888424958%_))
                                (_%$%hd424889424961%_
                                 (##car _%$%e424888424958%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl424890424963%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl424887424955%_))
                                    (let ((_%$%e424891424966%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl424887424955%_))))
                                      (let ((_%$%tl424893424971%_
                                             (##cdr _%$%e424891424966%_))
                                            (_%$%hd424892424969%_
                                             (##car _%$%e424891424966%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl424893424971%_))
                                            (let ((__tmp429623
                                                   (cons _%$%hd424892424969%_
                                                         _%$%expr424881424939%_))
                                                  (__tmp429622
                                                   (cons _%$%hd424889424961%_
                                                         _%$%id424882424940%_)))
                                              (declare (not safe))
                                              (_%$%loop424877424934%_
                                               _%$%lp-tl424880424947%_
                                               __tmp429623
                                               __tmp429622))
                                            (_%__kont426806426807%_))))
                                    (_%__kont426806426807%_))
                                (_%__kont426806426807%_))))
                        (_%__kont426806426807%_))))
                (_%__kont426806426807%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%id424884424975%_
                                                       (reverse _%$%id424882424940%_))
                                                      (_%$%expr424883424974%_
                                                       (reverse _%$%expr424881424939%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl424873424926%_))
                                                      (let ((_%$%e424894424977%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl424873424926%_))))
                                                        (let ((_%$%tl424896424982%_
                                                               (##cdr _%$%e424894424977%_))
                                                              (_%$%hd424895424980%_
                                                               (##car _%$%e424894424977%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl424896424982%_))
                      (_%__kont426802426803%_
                       _%$%hd424895424980%_
                       _%$%expr424883424974%_
                       _%$%id424884424975%_)
                      (_%__kont426806426807%_))))
              (_%__kont426806426807%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop424877424934%_
                                     _%$%target424874424929%_
                                     '()
                                     '())))))
                             (_%__match426861426862%_
                              (lambda (_%$%e424834425033%_
                                       _%$%hd424835425036%_
                                       _%$%tl424836425038%_
                                       _%$%e424837425041%_
                                       _%$%hd424838425044%_
                                       _%$%tl424839425046%_
                                       _%__splice426800426801%_
                                       _%$%target424840425049%_
                                       _%$%tl424842425051%_)
                                (letrec ((_%$%loop424843425054%_
                                          (lambda (_%$%hd424841425057%_)
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd424841425057%_))
                                                (let ((_%$%e424844425060%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd424841425057%_))))
                                                  (let ((_%$%lp-tl424846425065%_
                                                         (##cdr _%$%e424844425060%_))
                                                        (_%$%lp-hd424845425063%_
                                                         (##car _%$%e424844425060%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%lp-hd424845425063%_))
                                                        (let ((_%$%e424847425068%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%lp-hd424845425063%_))))
                  (let ((_%$%tl424849425073%_ (##cdr _%$%e424847425068%_))
                        (_%$%hd424848425071%_ (##car _%$%e424847425068%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd424848425071%_))
                        (let ((_%$%e424850425076%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd424848425071%_))))
                          (let ((_%$%tl424852425081%_
                                 (##cdr _%$%e424850425076%_))
                                (_%$%hd424851425079%_
                                 (##car _%$%e424850425076%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl424852425081%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl424849425073%_))
                                    (let ((_%$%e424853425084%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl424849425073%_))))
                                      (let ((_%$%tl424855425089%_
                                             (##cdr _%$%e424853425084%_))
                                            (_%$%hd424854425087%_
                                             (##car _%$%e424853425084%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd424854425087%_))
                                            (let ((_%$%e424856425092%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd424854425087%_))))
                                              (let ((_%$%tl424858425097%_
                                                     (##cdr _%$%e424856425092%_))
                                                    (_%$%hd424857425095%_
                                                     (##car _%$%e424856425092%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd424857425095%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '%#ref
                                                           _%$%hd424857425095%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl424858425097%_))
                                                            (let ((_%$%e424859425100%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl424858425097%_))))
                      (let ((_%$%tl424861425105%_ (##cdr _%$%e424859425100%_))
                            (_%$%hd424860425103%_ (##car _%$%e424859425100%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl424861425105%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl424855425089%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%loop424843425054%_
                                   _%$%lp-tl424846425065%_))
                                (_%__match426885426886%_
                                 _%$%e424834425033%_
                                 _%$%hd424835425036%_
                                 _%$%tl424836425038%_
                                 _%$%e424837425041%_
                                 _%$%hd424838425044%_
                                 _%$%tl424839425046%_
                                 _%__splice426800426801%_
                                 _%$%target424840425049%_
                                 _%$%tl424842425051%_))
                            (_%__match426885426886%_
                             _%$%e424834425033%_
                             _%$%hd424835425036%_
                             _%$%tl424836425038%_
                             _%$%e424837425041%_
                             _%$%hd424838425044%_
                             _%$%tl424839425046%_
                             _%__splice426800426801%_
                             _%$%target424840425049%_
                             _%$%tl424842425051%_))))
                    (_%__match426885426886%_
                     _%$%e424834425033%_
                     _%$%hd424835425036%_
                     _%$%tl424836425038%_
                     _%$%e424837425041%_
                     _%$%hd424838425044%_
                     _%$%tl424839425046%_
                     _%__splice426800426801%_
                     _%$%target424840425049%_
                     _%$%tl424842425051%_))
                (_%__match426885426886%_
                 _%$%e424834425033%_
                 _%$%hd424835425036%_
                 _%$%tl424836425038%_
                 _%$%e424837425041%_
                 _%$%hd424838425044%_
                 _%$%tl424839425046%_
                 _%__splice426800426801%_
                 _%$%target424840425049%_
                 _%$%tl424842425051%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match426885426886%_
                                                     _%$%e424834425033%_
                                                     _%$%hd424835425036%_
                                                     _%$%tl424836425038%_
                                                     _%$%e424837425041%_
                                                     _%$%hd424838425044%_
                                                     _%$%tl424839425046%_
                                                     _%__splice426800426801%_
                                                     _%$%target424840425049%_
                                                     _%$%tl424842425051%_))))
                                            (_%__match426885426886%_
                                             _%$%e424834425033%_
                                             _%$%hd424835425036%_
                                             _%$%tl424836425038%_
                                             _%$%e424837425041%_
                                             _%$%hd424838425044%_
                                             _%$%tl424839425046%_
                                             _%__splice426800426801%_
                                             _%$%target424840425049%_
                                             _%$%tl424842425051%_))))
                                    (_%__match426885426886%_
                                     _%$%e424834425033%_
                                     _%$%hd424835425036%_
                                     _%$%tl424836425038%_
                                     _%$%e424837425041%_
                                     _%$%hd424838425044%_
                                     _%$%tl424839425046%_
                                     _%__splice426800426801%_
                                     _%$%target424840425049%_
                                     _%$%tl424842425051%_))
                                (_%__match426885426886%_
                                 _%$%e424834425033%_
                                 _%$%hd424835425036%_
                                 _%$%tl424836425038%_
                                 _%$%e424837425041%_
                                 _%$%hd424838425044%_
                                 _%$%tl424839425046%_
                                 _%__splice426800426801%_
                                 _%$%target424840425049%_
                                 _%$%tl424842425051%_))))
                        (_%__match426885426886%_
                         _%$%e424834425033%_
                         _%$%hd424835425036%_
                         _%$%tl424836425038%_
                         _%$%e424837425041%_
                         _%$%hd424838425044%_
                         _%$%tl424839425046%_
                         _%__splice426800426801%_
                         _%$%target424840425049%_
                         _%$%tl424842425051%_))))
                (_%__match426885426886%_
                 _%$%e424834425033%_
                 _%$%hd424835425036%_
                 _%$%tl424836425038%_
                 _%$%e424837425041%_
                 _%$%hd424838425044%_
                 _%$%tl424839425046%_
                 _%__splice426800426801%_
                 _%$%target424840425049%_
                 _%$%tl424842425051%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl424839425046%_))
                                                    (let ((_%$%e424862425109%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl424839425046%_))))
                                                      (let ((_%$%tl424864425114%_
                                                             (##cdr _%$%e424862425109%_))
                                                            (_%$%hd424863425112%_
                                                             (##car _%$%e424862425109%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl424864425114%_))
                                                            (_%__kont426798426799%_)
                                                            (_%__match426885426886%_
                                                             _%$%e424834425033%_
                                                             _%$%hd424835425036%_
                                                             _%$%tl424836425038%_
                                                             _%$%e424837425041%_
                                                             _%$%hd424838425044%_
                                                             _%$%tl424839425046%_
                                                             _%__splice426800426801%_
                                                             _%$%target424840425049%_
                                                             _%$%tl424842425051%_))))
                                                    (_%__match426885426886%_
                                                     _%$%e424834425033%_
                                                     _%$%hd424835425036%_
                                                     _%$%tl424836425038%_
                                                     _%$%e424837425041%_
                                                     _%$%hd424838425044%_
                                                     _%$%tl424839425046%_
                                                     _%__splice426800426801%_
                                                     _%$%target424840425049%_
                                                     _%$%tl424842425051%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop424843425054%_
                                     _%$%target424840425049%_)))))
                             (_%__match426845426846%_
                              (lambda (_%$%e424834425033%_
                                       _%$%hd424835425036%_
                                       _%$%tl424836425038%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#let-values
                                       _%$%hd424835425036%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl424836425038%_))
                                        (let ((_%$%e424837425041%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl424836425038%_))))
                                          (let ((_%$%tl424839425046%_
                                                 (##cdr _%$%e424837425041%_))
                                                (_%$%hd424838425044%_
                                                 (##car _%$%e424837425041%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair/null?
                                                   _%$%hd424838425044%_))
                                                (let ((_%__splice426800426801%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#syntax-split-splice->vector
                                                          _%$%hd424838425044%_
                                                          '0))))
                                                  (let ((_%$%tl424842425051%_
                                                         (##vector-ref
                                                          _%__splice426800426801%_
                                                          '1))
                                                        (_%$%target424840425049%_
                                                         (##vector-ref
                                                          _%__splice426800426801%_
                                                          '0)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl424842425051%_))
                                                        (_%__match426861426862%_
                                                         _%$%e424834425033%_
                                                         _%$%hd424835425036%_
                                                         _%$%tl424836425038%_
                                                         _%$%e424837425041%_
                                                         _%$%hd424838425044%_
                                                         _%$%tl424839425046%_
                                                         _%__splice426800426801%_
                                                         _%$%target424840425049%_
                                                         _%$%tl424842425051%_)
                                                        (_%__kont426806426807%_))))
                                                (_%__kont426806426807%_))))
                                        (_%__kont426806426807%_))
                                    (_%__kont426806426807%_)))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx426794426795%_))
                            (let ((_%$%e424822425124%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx426794426795%_))))
                              (let ((_%$%tl424824425129%_
                                     (##cdr _%$%e424822425124%_))
                                    (_%$%hd424823425127%_
                                     (##car _%$%e424822425124%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd424823425127%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#if
                                           _%$%hd424823425127%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl424824425129%_))
                                            (let ((_%$%e424825425132%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl424824425129%_))))
                                              (let ((_%$%tl424827425137%_
                                                     (##cdr _%$%e424825425132%_))
                                                    (_%$%hd424826425135%_
                                                     (##car _%$%e424825425132%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl424827425137%_))
                                                    (let ((_%$%e424828425140%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl424827425137%_))))
                                                      (let ((_%$%tl424830425145%_
                                                             (##cdr _%$%e424828425140%_))
                                                            (_%$%hd424829425143%_
                                                             (##car _%$%e424828425140%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl424830425145%_))
                                                            (let ((_%$%e424831425148%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl424830425145%_))))
                      (let ((_%$%tl424833425153%_ (##cdr _%$%e424831425148%_))
                            (_%$%hd424832425151%_ (##car _%$%e424831425148%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl424833425153%_))
                            (_%__kont426796426797%_
                             _%$%hd424832425151%_
                             _%$%hd424829425143%_
                             _%$%hd424826425135%_)
                            (_%__kont426806426807%_))))
                    (_%__kont426806426807%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont426806426807%_))))
                                            (_%__kont426806426807%_))
                                        (_%__match426845426846%_
                                         _%$%e424822425124%_
                                         _%$%hd424823425127%_
                                         _%$%tl424824425129%_))
                                    (_%__kont426806426807%_))))
                            (_%__kont426806426807%_)))))))
               (_%fold-blocks424631%_
                (lambda (_%rest424729%_ _%blocks424730%_)
                  (let* ((_%$%rest424731424748%_ _%rest424729%_)
                         (_%$%E424734424752%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (error '"No clause matching"
                                     _%$%rest424731424748%_
                                     '([[name body bind assert] . rest])
                                     '([])))
                            '#!void)))
                    (let ((_%$%K424736424772%_
                           (lambda (_%rest424763%_
                                    _%assert424764%_
                                    _%bind424765%_
                                    _%body424766%_
                                    _%name424767%_)
                             (let ((_g429624_
                                    (let ()
                                      (declare (not safe))
                                      (_%basic-block424630%_
                                       _%body424766%_
                                       _%bind424765%_
                                       _%assert424764%_))))
                               (begin
                                 #!void
                                 (let ((_%body424769%_
                                        (##values-ref _g429624_ 0))
                                       (_%body-blocks424770%_
                                        (##values-ref _g429624_ 1)))
                                   (let ((__tmp429626
                                          (let ()
                                            (##fast-call
                                             foldl__0
                                             cons
                                             _%rest424763%_
                                             _%body-blocks424770%_)))
                                         (__tmp429625
                                          (cons (cons _%name424767%_
                                                      (cons 'continue:
                                                            (cons (cons '%#lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (cons (reverse (map car _%bind424765%_))
                                      (cons _%body424769%_ '())))
                          (cons _%assert424764%_ (cons _%bind424765%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                _%blocks424730%_)))
                                     (declare (not safe))
                                     (_%fold-blocks424631%_
                                      __tmp429626
                                      __tmp429625)))))))
                          (_%$%K424735424757%_ (lambda () _%blocks424730%_)))
                      (let ((_%$%try-match424733424760%_
                             (lambda ()
                               (if (null? _%$%rest424731424748%_)
                                   (let ()
                                     (declare (not safe))
                                     (_%$%K424735424757%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E424734424752%_))))))
                        (if (pair? _%$%rest424731424748%_)
                            (let ((_%$%tl424738424777%_
                                   (##cdr _%$%rest424731424748%_))
                                  (_%$%hd424737424775%_
                                   (##car _%$%rest424731424748%_)))
                              (if (pair? _%$%hd424737424775%_)
                                  (let ((_%$%tl424740424782%_
                                         (##cdr _%$%hd424737424775%_))
                                        (_%$%hd424739424780%_
                                         (##car _%$%hd424737424775%_)))
                                    (if (pair? _%$%tl424740424782%_)
                                        (let ((_%$%tl424742424789%_
                                               (##cdr _%$%tl424740424782%_))
                                              (_%$%hd424741424787%_
                                               (##car _%$%tl424740424782%_)))
                                          (if (pair? _%$%tl424742424789%_)
                                              (let ((_%$%tl424744424796%_
                                                     (##cdr _%$%tl424742424789%_))
                                                    (_%$%hd424743424794%_
                                                     (##car _%$%tl424742424789%_)))
                                                (if (pair? _%$%tl424744424796%_)
                                                    (let ((_%$%tl424746424803%_
                                                           (##cdr _%$%tl424744424796%_))
                                                          (_%$%hd424745424801%_
                                                           (##car _%$%tl424744424796%_)))
                                                      (if (null? _%$%tl424746424803%_)
                                                          (let ((_%name424785%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd424739424780%_)
                        (_%body424792%_ _%$%hd424741424787%_)
                        (_%bind424799%_ _%$%hd424743424794%_)
                        (_%assert424806%_ _%$%hd424745424801%_)
                        (_%rest424808%_ _%$%tl424738424777%_))
                    (let ()
                      (declare (not safe))
                      (_%$%K424736424772%_
                       _%rest424808%_
                       _%assert424806%_
                       _%bind424799%_
                       _%body424792%_
                       _%name424785%_)))
                  (let () (declare (not safe)) (_%$%E424734424752%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%E424734424752%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%E424734424752%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%E424734424752%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E424734424752%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%try-match424733424760%_)))))))))
        (let* ((_%$%clause424632424639%_ _%clause424625%_)
               (_%$%E424634424642%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"No clause matching"
                           _%$%clause424632424639%_
                           '([name . body])))
                  '#!void))
               (_%$%K424635424717%_
                (lambda (_%body424645%_ _%name424646%_)
                  (let* ((_%$%g424648424664%_
                          (lambda (_%$%g424649424661%_)
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g424649424661%_))))
                         (_%$%g424647424714%_
                          (lambda (_%$%g424649424667%_)
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%g424649424667%_))
                                (let ((_%$%e424651424669%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g424649424667%_))))
                                  (let ((_%$%hd424652424672%_
                                         (##car _%$%e424651424669%_))
                                        (_%$%tl424653424674%_
                                         (##cdr _%$%e424651424669%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd424652424672%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#lambda
                                               _%$%hd424652424672%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl424653424674%_))
                                                (let ((_%$%e424654424677%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl424653424674%_))))
                                                  (let ((_%$%hd424655424680%_
                                                         (##car _%$%e424654424677%_))
                                                        (_%$%tl424656424682%_
                                                         (##cdr _%$%e424654424677%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%hd424655424680%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl424656424682%_))
                                                            (let ((_%$%e424657424685%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl424656424682%_))))
                      (let ((_%$%hd424658424688%_ (##car _%$%e424657424685%_))
                            (_%$%tl424659424690%_ (##cdr _%$%e424657424685%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl424659424690%_))
                            (let ((_g429627_
                                   (let ()
                                     (declare (not safe))
                                     (_%basic-block424630%_
                                      _%$%hd424658424688%_
                                      '()
                                      '()))))
                              (begin
                                #!void
                                (let ((_%body424711%_
                                       (##values-ref _g429627_ 0))
                                      (_%body-blocks424712%_
                                       (##values-ref _g429627_ 1)))
                                  (let ((__tmp429628
                                         (cons (cons _%name424646%_
                                                     (cons 'restart:
                                                           (cons (cons '%#lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (cons '() (cons _%body424711%_ '())))
                         (cons '() '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               _%blocks424626%_)))
                                    (declare (not safe))
                                    (_%fold-blocks424631%_
                                     _%body-blocks424712%_
                                     __tmp429628)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g424648424664%_ _%$%g424649424667%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g424648424664%_ _%$%g424649424667%_)))
                (let ()
                  (declare (not safe))
                  (_%$%g424648424664%_ _%$%g424649424667%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g424648424664%_
                                                   _%$%g424649424667%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g424648424664%_
                                               _%$%g424649424667%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g424648424664%_
                                           _%$%g424649424667%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g424648424664%_
                                   _%$%g424649424667%_))))))
                    (declare (not safe))
                    (_%$%g424647424714%_ _%body424645%_)))))
          (if (pair? _%$%clause424632424639%_)
              (let ((_%$%hd424636424720%_ (##car _%$%clause424632424639%_))
                    (_%$%tl424637424722%_ (##cdr _%$%clause424632424639%_)))
                (let* ((_%name424725%_ _%$%hd424636424720%_)
                       (_%body424727%_ _%$%tl424637424722%_))
                  (declare (not safe))
                  (_%$%K424635424717%_ _%body424727%_ _%name424725%_)))
              (let () (declare (not safe)) (_%$%E424634424642%_)))))))
  (define gxc#optimize-match-fold-basic-blocks
    (lambda (_%blocks424234%_)
      (let _%lp424236%_ ((_%rest424238%_ _%blocks424234%_)
                         (_%blocks424239%_ '()))
        (let* ((_%$%rest424240424248%_ _%rest424238%_)
               (_%$%else424242424296%_
                (lambda ()
                  (let ((__tmp429629
                         (lambda (_%block424256%_ _%r424257%_)
                           (let* ((_%$%block424258424269%_ _%block424256%_)
                                  (_%$%E424260424272%_
                                   (lambda ()
                                     (let ()
                                       (declare (not safe))
                                       (error '"No clause matching"
                                              _%$%block424258424269%_
                                              '([name _ kont . _])))
                                     '#!void))
                                  (_%$%K424261424278%_
                                   (lambda (_%kont424275%_ _%name424276%_)
                                     (cons (cons _%name424276%_ _%kont424275%_)
                                           _%r424257%_))))
                             (if (pair? _%$%block424258424269%_)
                                 (let ((_%$%hd424262424281%_
                                        (##car _%$%block424258424269%_))
                                       (_%$%tl424263424283%_
                                        (##cdr _%$%block424258424269%_)))
                                   (let ((_%name424286%_ _%$%hd424262424281%_))
                                     (if (pair? _%$%tl424263424283%_)
                                         (let ((_%$%tl424265424288%_
                                                (##cdr _%$%tl424263424283%_)))
                                           (if (pair? _%$%tl424265424288%_)
                                               (let* ((_%$%hd424266424291%_
                                                       (##car _%$%tl424265424288%_))
                                                      (_%kont424294%_
                                                       _%$%hd424266424291%_))
                                                 (declare (not safe))
                                                 (_%$%K424261424278%_
                                                  _%kont424294%_
                                                  _%name424286%_))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%E424260424272%_))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%E424260424272%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%E424260424272%_)))))))
                    (##fast-call foldl__0 __tmp429629 '() _%blocks424239%_))))
               (_%$%K424244424613%_
                (lambda (_%rest424299%_ _%block424300%_)
                  (let* ((_%$%block424301424326%_ _%block424300%_)
                         (_%$%E424304424330%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (error '"No clause matching"
                                     _%$%block424301424326%_
                                     '([name restart: kont assert])
                                     '([name continue: kont assert bind])))
                            '#!void)))
                    (let ((_%$%K424316424584%_
                           (lambda (_%assert424506%_
                                    _%kont424507%_
                                    _%name424508%_)
                             (let* ((_%$%g424510424526%_
                                     (lambda (_%$%g424511424523%_)
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g424511424523%_))))
                                    (_%$%g424509424581%_
                                     (lambda (_%$%g424511424529%_)
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%g424511424529%_))
                                           (let ((_%$%e424513424531%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%g424511424529%_))))
                                             (let ((_%$%hd424514424534%_
                                                    (##car _%$%e424513424531%_))
                                                   (_%$%tl424515424536%_
                                                    (##cdr _%$%e424513424531%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#identifier?
                                                      _%$%hd424514424534%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-eq?
                                                          '%#lambda
                                                          _%$%hd424514424534%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%tl424515424536%_))
                                                           (let ((_%$%e424516424539%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%tl424515424536%_))))
                     (let ((_%$%hd424517424542%_ (##car _%$%e424516424539%_))
                           (_%$%tl424518424544%_ (##cdr _%$%e424516424539%_)))
                       (if (let ()
                             (##fast-call gx#stx-null? _%$%hd424517424542%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%tl424518424544%_))
                               (let ((_%$%e424519424547%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%tl424518424544%_))))
                                 (let ((_%$%hd424520424550%_
                                        (##car _%$%e424519424547%_))
                                       (_%$%tl424521424552%_
                                        (##cdr _%$%e424519424547%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-null?
                                          _%$%tl424521424552%_))
                                       (let* ((_%body424570%_
                                               (gxc#optimize-match-block
                                                _%$%hd424520424550%_
                                                _%assert424506%_
                                                '()
                                                _%rest424299%_))
                                              (_%block424572%_
                                               (cons _%name424508%_
                                                     (cons 'restart:
                                                           (cons (cons '%#lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (cons '() (cons _%body424570%_ '())))
                         (cons _%assert424506%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%blocks424574%_
                                               (cons _%block424572%_
                                                     _%blocks424239%_))
                                              (_%rest424576%_
                                               (gxc#optimize-match-prune-blocks
                                                _%rest424299%_
                                                _%blocks424574%_))
                                              (_%rest424578%_
                                               (gxc#optimize-match-fuse-restart-blocks
                                                _%rest424576%_
                                                _%blocks424574%_)))
                                         (declare (not safe))
                                         (_%lp424236%_
                                          _%rest424578%_
                                          _%blocks424574%_))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g424510424526%_
                                          _%$%g424511424529%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g424510424526%_ _%$%g424511424529%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%g424510424526%_ _%$%g424511424529%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g424510424526%_ _%$%g424511424529%_)))
               (let ()
                 (declare (not safe))
                 (_%$%g424510424526%_ _%$%g424511424529%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g424510424526%_
                                                      _%$%g424511424529%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g424510424526%_
                                              _%$%g424511424529%_))))))
                               (declare (not safe))
                               (_%$%g424509424581%_ _%kont424507%_))))
                          (_%$%K424305424467%_
                           (lambda (_%bind424334%_
                                    _%assert424335%_
                                    _%kont424336%_
                                    _%name424337%_)
                             (let* ((_%$%g424339424365%_
                                     (lambda (_%$%g424340424362%_)
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g424340424362%_))))
                                    (_%$%g424338424464%_
                                     (lambda (_%$%g424340424368%_)
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%g424340424368%_))
                                           (let ((_%$%e424343424370%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%g424340424368%_))))
                                             (let ((_%$%hd424344424373%_
                                                    (##car _%$%e424343424370%_))
                                                   (_%$%tl424345424375%_
                                                    (##cdr _%$%e424343424370%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#identifier?
                                                      _%$%hd424344424373%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-eq?
                                                          '%#lambda
                                                          _%$%hd424344424373%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%tl424345424375%_))
                                                           (let ((_%$%e424346424378%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%tl424345424375%_))))
                     (let ((_%$%hd424347424381%_ (##car _%$%e424346424378%_))
                           (_%$%tl424348424383%_ (##cdr _%$%e424346424378%_)))
                       (if (let ()
                             (##fast-call
                              gx#stx-pair/null?
                              _%$%hd424347424381%_))
                           (let ((_g429630_
                                  (let ()
                                    (##fast-call
                                     gx#syntax-split-splice
                                     _%$%hd424347424381%_
                                     '0))))
                             (begin
                               #!void
                               (let ((_%$%target424349424386%_
                                      (##values-ref _g429630_ 0))
                                     (_%$%tl424351424388%_
                                      (##values-ref _g429630_ 1)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl424351424388%_))
                                     (letrec ((_%$%loop424352424391%_
                                               (lambda (_%$%hd424350424394%_
                                                        _%$%id424356424396%_)
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%hd424350424394%_))
                                                     (let ((_%$%e424353424398%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%hd424350424394%_))))
                                                       (let ((_%$%lp-hd424354424401%_
                                                              (##car _%$%e424353424398%_))
                                                             (_%$%lp-tl424355424403%_
                                                              (##cdr _%$%e424353424398%_)))
                                                         (let ((__tmp429631
                                                                (cons _%$%lp-hd424354424401%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%id424356424396%_)))
                   (declare (not safe))
                   (_%$%loop424352424391%_
                    _%$%lp-tl424355424403%_
                    __tmp429631))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ((_%$%id424357424406%_
                                                            (reverse _%$%id424356424396%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%tl424348424383%_))
                                                           (let ((_%$%e424358424408%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%tl424348424383%_))))
                     (let ((_%$%hd424359424411%_ (##car _%$%e424358424408%_))
                           (_%$%tl424360424413%_ (##cdr _%$%e424358424408%_)))
                       (if (let ()
                             (##fast-call gx#stx-null? _%$%tl424360424413%_))
                           (let* ((_%body424446%_
                                   (gxc#optimize-match-block
                                    _%$%hd424359424411%_
                                    _%assert424335%_
                                    _%bind424334%_
                                    _%rest424299%_))
                                  (_%block424455%_
                                   (cons _%name424337%_
                                         (cons 'continue:
                                               (cons (cons '%#lambda
                                                           (cons (let ((__tmp429632
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (lambda (_%$%g424447424450%_
                                         _%$%g424448424452%_)
                                  (cons _%$%g424447424450%_
                                        _%$%g424448424452%_))))
                           (##fast-call
                            foldr__0
                            __tmp429632
                            '()
                            _%$%id424357424406%_))
                         (cons _%body424446%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%assert424335%_
                                                           (cons _%bind424334%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (_%blocks424457%_
                                   (cons _%block424455%_ _%blocks424239%_))
                                  (_%rest424459%_
                                   (gxc#optimize-match-prune-blocks
                                    _%rest424299%_
                                    _%blocks424457%_))
                                  (_%rest424461%_
                                   (gxc#optimize-match-fuse-restart-blocks
                                    _%rest424459%_
                                    _%blocks424457%_)))
                             (declare (not safe))
                             (_%lp424236%_ _%rest424461%_ _%blocks424457%_))
                           (let ()
                             (declare (not safe))
                             (_%$%g424339424365%_ _%$%g424340424368%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g424339424365%_ _%$%g424340424368%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       (let ()
                                         (declare (not safe))
                                         (_%$%loop424352424391%_
                                          _%$%target424349424386%_
                                          '())))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g424339424365%_
                                        _%$%g424340424368%_))))))
                           (let ()
                             (declare (not safe))
                             (_%$%g424339424365%_ _%$%g424340424368%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g424339424365%_ _%$%g424340424368%_)))
               (let ()
                 (declare (not safe))
                 (_%$%g424339424365%_ _%$%g424340424368%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g424339424365%_
                                                      _%$%g424340424368%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g424339424365%_
                                              _%$%g424340424368%_))))))
                               (declare (not safe))
                               (_%$%g424338424464%_ _%kont424336%_)))))
                      (let* ((_%__match426971426972%_
                              (lambda (_%$%hd424306424470%_
                                       _%$%tl424307424472%_
                                       _%$%hd424308424477%_
                                       _%$%tl424309424479%_
                                       _%$%hd424310424482%_
                                       _%$%tl424311424484%_
                                       _%$%hd424312424489%_
                                       _%$%tl424313424491%_
                                       _%$%hd424314424496%_
                                       _%$%tl424315424498%_)
                                (let ((_%name424475%_ _%$%hd424306424470%_)
                                      (_%kont424487%_ _%$%hd424310424482%_)
                                      (_%assert424494%_ _%$%hd424312424489%_)
                                      (_%bind424501%_ _%$%hd424314424496%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E424304424330%_)))))
                             (_%__match426965426966%_
                              (lambda (_%$%hd424306424470%_
                                       _%$%tl424307424472%_
                                       _%$%hd424308424477%_
                                       _%$%tl424309424479%_
                                       _%$%hd424310424482%_
                                       _%$%tl424311424484%_
                                       _%$%hd424312424489%_
                                       _%$%tl424313424491%_)
                                (let ((_%name424475%_ _%$%hd424306424470%_)
                                      (_%kont424487%_ _%$%hd424310424482%_)
                                      (_%assert424494%_ _%$%hd424312424489%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E424304424330%_)))))
                             (_%__match426959426960%_
                              (lambda (_%$%hd424306424470%_
                                       _%$%tl424307424472%_
                                       _%$%hd424308424477%_
                                       _%$%tl424309424479%_
                                       _%$%hd424310424482%_
                                       _%$%tl424311424484%_)
                                (let ((_%name424475%_ _%$%hd424306424470%_)
                                      (_%kont424487%_ _%$%hd424310424482%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E424304424330%_)))))
                             (_%__match426953426954%_
                              (lambda (_%$%hd424306424470%_
                                       _%$%tl424307424472%_
                                       _%$%hd424308424477%_
                                       _%$%tl424309424479%_)
                                (let ((_%name424475%_ _%$%hd424306424470%_))
                                  (declare (not safe))
                                  (_%$%E424304424330%_))))
                             (_%__match426949426950%_
                              (lambda (_%$%hd424306424470%_
                                       _%$%tl424307424472%_
                                       _%$%hd424308424477%_
                                       _%$%tl424309424479%_)
                                (let ((_%name424475%_ _%$%hd424306424470%_))
                                  (declare (not safe))
                                  (_%$%E424304424330%_))))
                             (_%__match426943426944%_
                              (lambda (_%$%hd424306424470%_
                                       _%$%tl424307424472%_)
                                (let ((_%name424475%_ _%$%hd424306424470%_))
                                  (declare (not safe))
                                  (_%$%E424304424330%_)))))
                        (if (pair? _%$%block424301424326%_)
                            (let ((_%$%tl424318424589%_
                                   (##cdr _%$%block424301424326%_))
                                  (_%$%hd424317424587%_
                                   (##car _%$%block424301424326%_)))
                              (if (pair? _%$%tl424318424589%_)
                                  (let ((_%$%tl424320424596%_
                                         (##cdr _%$%tl424318424589%_))
                                        (_%$%hd424319424594%_
                                         (##car _%$%tl424318424589%_)))
                                    (if (##eq? _%$%hd424319424594%_ 'restart:)
                                        (if (pair? _%$%tl424320424596%_)
                                            (let ((_%$%tl424322424601%_
                                                   (##cdr _%$%tl424320424596%_))
                                                  (_%$%hd424321424599%_
                                                   (##car _%$%tl424320424596%_)))
                                              (if (pair? _%$%tl424322424601%_)
                                                  (let ((_%$%tl424324424608%_
                                                         (##cdr _%$%tl424322424601%_))
                                                        (_%$%hd424323424606%_
                                                         (##car _%$%tl424322424601%_)))
                                                    (if (null? _%$%tl424324424608%_)
                                                        (let ((_%name424592%_
                                                               _%$%hd424317424587%_)
                                                              (_%kont424604%_
                                                               _%$%hd424321424599%_)
                                                              (_%assert424611%_
                                                               _%$%hd424323424606%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%K424316424584%_
                                                             _%assert424611%_
                                                             _%kont424604%_
                                                             _%name424592%_)))
                                                        (_%__match426949426950%_
                                                         _%$%hd424317424587%_
                                                         _%$%tl424318424589%_
                                                         _%$%hd424319424594%_
                                                         _%$%tl424320424596%_)))
                                                  (_%__match426949426950%_
                                                   _%$%hd424317424587%_
                                                   _%$%tl424318424589%_
                                                   _%$%hd424319424594%_
                                                   _%$%tl424320424596%_)))
                                            (_%__match426949426950%_
                                             _%$%hd424317424587%_
                                             _%$%tl424318424589%_
                                             _%$%hd424319424594%_
                                             _%$%tl424320424596%_))
                                        (if (##eq? _%$%hd424319424594%_
                                                   'continue:)
                                            (if (pair? _%$%tl424320424596%_)
                                                (let ((_%$%tl424311424484%_
                                                       (##cdr _%$%tl424320424596%_))
                                                      (_%$%hd424310424482%_
                                                       (##car _%$%tl424320424596%_)))
                                                  (if (pair? _%$%tl424311424484%_)
                                                      (let ((_%$%tl424313424491%_
                                                             (##cdr _%$%tl424311424484%_))
                                                            (_%$%hd424312424489%_
                                                             (##car _%$%tl424311424484%_)))
                                                        (if (pair? _%$%tl424313424491%_)
                                                            (let ((_%$%tl424315424498%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##cdr _%$%tl424313424491%_))
                          (_%$%hd424314424496%_ (##car _%$%tl424313424491%_)))
                      (if (null? _%$%tl424315424498%_)
                          (let ((_%name424475%_ _%$%hd424317424587%_)
                                (_%kont424487%_ _%$%hd424310424482%_)
                                (_%assert424494%_ _%$%hd424312424489%_)
                                (_%bind424501%_ _%$%hd424314424496%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K424305424467%_
                               _%bind424501%_
                               _%assert424494%_
                               _%kont424487%_
                               _%name424475%_)))
                          (_%__match426971426972%_
                           _%$%hd424317424587%_
                           _%$%tl424318424589%_
                           _%$%hd424319424594%_
                           _%$%tl424320424596%_
                           _%$%hd424310424482%_
                           _%$%tl424311424484%_
                           _%$%hd424312424489%_
                           _%$%tl424313424491%_
                           _%$%hd424314424496%_
                           _%$%tl424315424498%_)))
                    (_%__match426965426966%_
                     _%$%hd424317424587%_
                     _%$%tl424318424589%_
                     _%$%hd424319424594%_
                     _%$%tl424320424596%_
                     _%$%hd424310424482%_
                     _%$%tl424311424484%_
                     _%$%hd424312424489%_
                     _%$%tl424313424491%_)))
              (_%__match426959426960%_
               _%$%hd424317424587%_
               _%$%tl424318424589%_
               _%$%hd424319424594%_
               _%$%tl424320424596%_
               _%$%hd424310424482%_
               _%$%tl424311424484%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match426953426954%_
                                                 _%$%hd424317424587%_
                                                 _%$%tl424318424589%_
                                                 _%$%hd424319424594%_
                                                 _%$%tl424320424596%_))
                                            (_%__match426949426950%_
                                             _%$%hd424317424587%_
                                             _%$%tl424318424589%_
                                             _%$%hd424319424594%_
                                             _%$%tl424320424596%_))))
                                  (_%__match426943426944%_
                                   _%$%hd424317424587%_
                                   _%$%tl424318424589%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%E424304424330%_)))))))))
          (if (pair? _%$%rest424240424248%_)
              (let ((_%$%hd424245424616%_ (##car _%$%rest424240424248%_))
                    (_%$%tl424246424618%_ (##cdr _%$%rest424240424248%_)))
                (let* ((_%block424621%_ _%$%hd424245424616%_)
                       (_%rest424623%_ _%$%tl424246424618%_))
                  (declare (not safe))
                  (_%$%K424244424613%_ _%rest424623%_ _%block424621%_)))
              (let () (declare (not safe)) (_%$%else424242424296%_)))))))
  (define gxc#optimize-match-block
    (lambda (_%body418793%_ _%assert418794%_ _%bind418795%_ _%blocks418796%_)
      (letrec* ((_%env-assert419031%_ '())
                (_%env-type419032%_ '())
                (_%env-bind419033%_ '())
                (_%prefix-only?419034%_
                 (let ((_%context424229%_
                        (let ()
                          (declare (not safe))
                          (gxc#current-annotation-optimizer))))
                   (if (pair? _%context424229%_)
                       (let ((_%$e424231%_
                              (eq? (##car _%context424229%_) '@syntax-case)))
                         (if _%$e424231%_
                             _%$e424231%_
                             (memq '@match:prefix _%context424229%_)))
                       '#f)))
                (_%block-index419035%_
                 (map (lambda (_%block424227%_)
                        (cons (let ((__tmp429633 (car _%block424227%_)))
                                (##fast-call
                                 gxc#identifier-symbol
                                 __tmp429633))
                              _%block424227%_))
                      _%blocks418796%_))
                (_%inline-cache419036%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%do-assert419037%_
                 (lambda (_%assert424151%_ _%K424152%_)
                   (if (pair? _%assert424151%_)
                       (let _%lp424154%_ ((_%rest424156%_ _%assert424151%_)
                                          (_%env-assert424157%_
                                           _%env-assert419031%_)
                                          (_%env-type424158%_
                                           _%env-type419032%_))
                         (let* ((_%$%rest424159424167%_ _%rest424156%_)
                                (_%$%else424161424175%_
                                 (lambda ()
                                   (let ()
                                     (declare (not safe))
                                     (_%do-assert!419043%_
                                      _%env-assert424157%_
                                      _%env-type424158%_
                                      _%K424152%_))))
                                (_%$%K424163424215%_
                                 (lambda (_%rest424178%_ _%assert424179%_)
                                   (let* ((_%$%assert424180424187%_
                                           _%assert424179%_)
                                          (_%$%E424182424190%_
                                           (lambda ()
                                             (let ()
                                               (declare (not safe))
                                               (error '"No clause matching"
                                                      _%$%assert424180424187%_
                                                      '([expr . val])))
                                             '#!void))
                                          (_%$%K424183424203%_
                                           (lambda (_%val424193%_
                                                    _%expr424194%_)
                                             (let* ((_%sexpr424196%_
                                                     (gxc#apply-generate-runtime-repr
                                                      _%expr424194%_))
                                                    (_%env-assert424198%_
                                                     (cons (cons _%sexpr424196%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%val424193%_)
                   _%env-assert424157%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%env-type424200%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%fold-assert-type419039%_
                                                        _%expr424194%_
                                                        _%val424193%_
                                                        _%env-type424158%_))))
                                               (declare (not safe))
                                               (_%lp424154%_
                                                _%rest424178%_
                                                _%env-assert424198%_
                                                _%env-type424200%_)))))
                                     (if (pair? _%$%assert424180424187%_)
                                         (let ((_%$%hd424184424206%_
                                                (##car _%$%assert424180424187%_))
                                               (_%$%tl424185424208%_
                                                (##cdr _%$%assert424180424187%_)))
                                           (let* ((_%expr424211%_
                                                   _%$%hd424184424206%_)
                                                  (_%val424213%_
                                                   _%$%tl424185424208%_))
                                             (declare (not safe))
                                             (_%$%K424183424203%_
                                              _%val424213%_
                                              _%expr424211%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%E424182424190%_)))))))
                           (if (pair? _%$%rest424159424167%_)
                               (let ((_%$%hd424164424218%_
                                      (##car _%$%rest424159424167%_))
                                     (_%$%tl424165424220%_
                                      (##cdr _%$%rest424159424167%_)))
                                 (let* ((_%assert424223%_ _%$%hd424164424218%_)
                                        (_%rest424225%_ _%$%tl424165424220%_))
                                   (declare (not safe))
                                   (_%$%K424163424215%_
                                    _%rest424225%_
                                    _%assert424223%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%else424161424175%_)))))
                       (_%K424152%_))))
                (_%predicate-type419038%_
                 (lambda (_%id424096%_)
                   (let* ((_%sym424098%_
                           (let ()
                             (##fast-call gxc#identifier-symbol _%id424096%_)))
                          (_%$e424100%_ _%sym424098%_))
                     (let ((_%$%default424102424133%_
                            (lambda ()
                              (let* ((_%$%g424105424112%_
                                      (let ()
                                        (##fast-call
                                         gxc#optimizer-resolve-type
                                         _%sym424098%_)))
                                     (_%$%else424107424120%_ (lambda () '#f))
                                     (_%$%K424109424125%_
                                      (lambda (_%t424123%_)
                                        (let ((__tmp429634
                                               (list 'predicate-type
                                                     _%id424096%_)))
                                          (##fast-call
                                           gxc#optimizer-resolve-class
                                           __tmp429634
                                           _%t424123%_)))))
                                (if (##structure-instance-of?
                                     _%$%g424105424112%_
                                     'gxc#!predicate::t)
                                    (let* ((_%$%e424110424128%_
                                            (##unchecked-structure-ref
                                             _%$%g424105424112%_
                                             '1
                                             '#f
                                             '#f))
                                           (_%t424131%_ _%$%e424110424128%_))
                                      (declare (not safe))
                                      (_%$%K424109424125%_ _%t424131%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else424107424120%_))))))
                           (_%$%table424103424135%_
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
                       (if (symbol? _%$e424100%_)
                           (let* ((_%h424138%_ (##symbol-hash _%$e424100%_))
                                  (_%ix424141%_ (##fxmodulo _%h424138%_ '63))
                                  (_%q424144%_
                                   (##vector-ref
                                    _%$%table424103424135%_
                                    _%ix424141%_)))
                             (if _%q424144%_
                                 (if (eq? (##car _%q424144%_) _%$e424100%_)
                                     (let ((_%x424148%_ (##cdr _%q424144%_)))
                                       (if (##fx< _%x424148%_ '5)
                                           (if (##fx< _%x424148%_ '2)
                                               (if (##fx= _%x424148%_ '0)
                                                   'pair
                                                   'null)
                                               (if (##fx= _%x424148%_ '2)
                                                   'vector
                                                   (if (##fx= _%x424148%_ '3)
                                                       'box
                                                       'identifier)))
                                           (if (##fx< _%x424148%_ '7)
                                               (if (##fx= _%x424148%_ '5)
                                                   'stx-pair
                                                   'stx-null)
                                               (if (##fx= _%x424148%_ '7)
                                                   'stx-vector
                                                   (if (##fx= _%x424148%_ '8)
                                                       'stx-box
                                                       'stx-datum)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%default424102424133%_)))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%default424102424133%_))))
                           (let ()
                             (declare (not safe))
                             (_%$%default424102424133%_)))))))
                (_%fold-assert-type419039%_
                 (lambda (_%expr423042%_ _%val423043%_ _%env423044%_)
                   (let* ((_%__stx427068427069%_ _%expr423042%_)
                          (_%$%g423052423231%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx427068427069%_)))))
                     (let ((_%__kont427070427071%_
                            (lambda (_%$%g423054424064%_ _%$%g423055424065%_)
                              (let ((_%$e424087%_
                                     (let ()
                                       (declare (not safe))
                                       (_%predicate-type419038%_
                                        _%$%g423055424065%_))))
                                (if _%$e424087%_
                                    (let ((_%t424090%_ _%$e424087%_))
                                      (cons (cons _%$%g423054424064%_
                                                  (cons _%t424090%_
                                                        (cons _%val423043%_
                                                              '())))
                                            _%env423044%_))
                                    _%env423044%_))))
                           (_%__kont427072427073%_
                            (lambda (_%$%g423077423753%_
                                     _%$%g423078423754%_
                                     _%$%g423079423755%_)
                              (let ((_%$e423780%_
                                     (let ()
                                       (##fast-call
                                        gxc#identifier-symbol
                                        _%$%g423079423755%_))))
                                (if (or (eq? '##fx= _%$e423780%_)
                                        (eq? 'fx= _%$e423780%_))
                                    (let* ((_%__stx426974426975%_
                                            _%$%g423078423754%_)
                                           (_%$%g423787423816%_
                                            (lambda ()
                                              (let ()
                                                (declare (not safe))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%__stx426974426975%_)))))
                                      (let ((_%__kont426976426977%_
                                             (lambda (_%$%g423789423884%_
                                                      _%$%g423790423885%_)
                                               (let ((_%$e423910%_
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%countf-symbol419040%_
                                                         _%$%g423790423885%_))))
                                                 (if _%$e423910%_
                                                     (let ((_%sym423913%_
                                                            _%$e423910%_))
                                                       (cons (cons _%$%g423789423884%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%sym423913%_
                                 (cons (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g423077423753%_))
                                       (cons _%val423043%_ '()))))
                     _%env423044%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%env423044%_))))
                                            (_%__kont426978426979%_
                                             (lambda () _%env423044%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%__stx426974426975%_))
                                            (let ((_%$%e423791423828%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%__stx426974426975%_))))
                                              (let ((_%$%tl423793423833%_
                                                     (##cdr _%$%e423791423828%_))
                                                    (_%$%hd423792423831%_
                                                     (##car _%$%e423791423828%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd423792423831%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '%#call
                                                           _%$%hd423792423831%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl423793423833%_))
                                                            (let ((_%$%e423794423836%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl423793423833%_))))
                      (let ((_%$%tl423796423841%_ (##cdr _%$%e423794423836%_))
                            (_%$%hd423795423839%_ (##car _%$%e423794423836%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd423795423839%_))
                            (let ((_%$%e423797423844%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd423795423839%_))))
                              (let ((_%$%tl423799423849%_
                                     (##cdr _%$%e423797423844%_))
                                    (_%$%hd423798423847%_
                                     (##car _%$%e423797423844%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd423798423847%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#ref
                                           _%$%hd423798423847%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl423799423849%_))
                                            (let ((_%$%e423800423852%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl423799423849%_))))
                                              (let ((_%$%tl423802423857%_
                                                     (##cdr _%$%e423800423852%_))
                                                    (_%$%hd423801423855%_
                                                     (##car _%$%e423800423852%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl423802423857%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl423796423841%_))
                                                        (let ((_%$%e423803423860%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl423796423841%_))))
                  (let ((_%$%tl423805423865%_ (##cdr _%$%e423803423860%_))
                        (_%$%hd423804423863%_ (##car _%$%e423803423860%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd423804423863%_))
                        (let ((_%$%e423806423868%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd423804423863%_))))
                          (let ((_%$%tl423808423873%_
                                 (##cdr _%$%e423806423868%_))
                                (_%$%hd423807423871%_
                                 (##car _%$%e423806423868%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#identifier?
                                   _%$%hd423807423871%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#ref
                                       _%$%hd423807423871%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl423808423873%_))
                                        (let ((_%$%e423809423876%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl423808423873%_))))
                                          (let ((_%$%tl423811423881%_
                                                 (##cdr _%$%e423809423876%_))
                                                (_%$%hd423810423879%_
                                                 (##car _%$%e423809423876%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl423811423881%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl423805423865%_))
                                                    (_%__kont426976426977%_
                                                     _%$%hd423810423879%_
                                                     _%$%hd423801423855%_)
                                                    (_%__kont426978426979%_))
                                                (_%__kont426978426979%_))))
                                        (_%__kont426978426979%_))
                                    (_%__kont426978426979%_))
                                (_%__kont426978426979%_))))
                        (_%__kont426978426979%_))))
                (_%__kont426978426979%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont426978426979%_))))
                                            (_%__kont426978426979%_))
                                        (_%__kont426978426979%_))
                                    (_%__kont426978426979%_))))
                            (_%__kont426978426979%_))))
                    (_%__kont426978426979%_))
                (_%__kont426978426979%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont426978426979%_))))
                                            (_%__kont426978426979%_))))
                                    (if (or (eq? '##eq? _%$e423780%_)
                                            (eq? 'eq? _%$e423780%_)
                                            (eq? '##eqv? _%$e423780%_)
                                            (eq? 'eqv? _%$e423780%_)
                                            (eq? '##equal? _%$e423780%_)
                                            (eq? 'equal? _%$e423780%_)
                                            (eq? 'gx#free-identifier=?
                                                 _%$e423780%_)
                                            (eq? 'gx#stx-eq? _%$e423780%_))
                                        (let* ((_%sym423942%_
                                                (let ()
                                                  (declare (not safe))
                                                  (_%eqf-symbol419041%_
                                                   _%$e423780%_)))
                                               (_%__stx427042427043%_
                                                _%$%g423078423754%_)
                                               (_%$%g423945423958%_
                                                (lambda ()
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%__stx427042427043%_)))))
                                          (let ((_%__kont427044427045%_
                                                 (lambda (_%$%g423947423986%_)
                                                   (cons (cons _%$%g423947423986%_
                                                               (cons _%sym423942%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%g423077423753%_))
                                   (cons _%val423043%_ '()))))
                 _%env423044%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont427046427047%_
                                                 (lambda () _%env423044%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%__stx427042427043%_))
                                                (let ((_%$%e423948423970%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%__stx427042427043%_))))
                                                  (let ((_%$%tl423950423975%_
                                                         (##cdr _%$%e423948423970%_))
                                                        (_%$%hd423949423973%_
                                                         (##car _%$%e423948423970%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd423949423973%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#ref
                                                               _%$%hd423949423973%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl423950423975%_))
                        (let ((_%$%e423951423978%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl423950423975%_))))
                          (let ((_%$%tl423953423983%_
                                 (##cdr _%$%e423951423978%_))
                                (_%$%hd423952423981%_
                                 (##car _%$%e423951423978%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl423953423983%_))
                                (let ()
                                  (declare (not safe))
                                  (_%__kont427044427045%_
                                   _%$%hd423952423981%_))
                                (let ()
                                  (declare (not safe))
                                  (_%__kont427046427047%_)))))
                        (let () (declare (not safe)) (_%__kont427046427047%_)))
                    (let () (declare (not safe)) (_%__kont427046427047%_)))
                (let () (declare (not safe)) (_%__kont427046427047%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%__kont427046427047%_)))))
                                        _%env423044%_)))))
                           (_%__kont427074427075%_
                            (lambda (_%$%g423104423657%_
                                     _%$%g423105423658%_
                                     _%$%g423106423659%_)
                              (let ((__tmp429635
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
                                                       (cons _%$%g423106423659%_
                                                             '()))
                                                 (cons _%$%g423104423657%_
                                                       (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##fast-call gx#datum->syntax__0 '#f '%#quote))
                           (cons _%$%g423105423658%_ '()))
                     '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                (declare (not safe))
                                (_%fold-assert-type419039%_
                                 __tmp429635
                                 _%val423043%_
                                 _%env423044%_))))
                           (_%__kont427076427077%_
                            (lambda (_%$%g423131423547%_
                                     _%$%g423132423548%_
                                     _%$%g423133423549%_)
                              (let ((_%$e423578%_
                                     (let ()
                                       (##fast-call
                                        gxc#identifier-symbol
                                        _%$%g423133423549%_))))
                                (if (or (eq? 'gx#free-identifier=?
                                             _%$e423578%_)
                                        (eq? 'gx#stx-eq? _%$e423578%_))
                                    (let ((_%sym423586%_
                                           (let ()
                                             (declare (not safe))
                                             (_%eqf-symbol419041%_
                                              _%$e423578%_))))
                                      (cons (cons _%$%g423132423548%_
                                                  (cons _%sym423586%_
                                                        (cons _%$%g423131423547%_
                                                              (cons _%val423043%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            _%env423044%_))
                                    _%env423044%_))))
                           (_%__kont427078427079%_
                            (lambda (_%$%g423164423431%_
                                     _%$%g423165423432%_
                                     _%$%g423166423433%_)
                              (let ((__tmp429636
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
                                                       (cons _%$%g423166423433%_
                                                             '()))
                                                 (cons (cons (let ()
                                                               (##fast-call
                                                                gx#datum->syntax__0
                                                                '#f
                                                                '%#ref))
                                                             (cons _%$%g423164423431%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               (cons (cons (let ()
                             (##fast-call
                              gx#datum->syntax__0
                              '#f
                              '%#quote-syntax))
                           (cons _%$%g423165423432%_ '()))
                     '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                (declare (not safe))
                                (_%fold-assert-type419039%_
                                 __tmp429636
                                 _%val423043%_
                                 _%env423044%_))))
                           (_%__kont427080427081%_
                            (lambda (_%$%g423197423315%_
                                     _%$%g423198423316%_
                                     _%$%g423199423317%_)
                              (let ((__tmp429637
                                     (let ()
                                       (##fast-call
                                        gxc#apply-expression-subst__%
                                        '#f
                                        _%$%g423199423317%_
                                        _%$%g423197423315%_
                                        _%$%g423198423316%_))))
                                (declare (not safe))
                                (_%fold-assert-type419039%_
                                 __tmp429637
                                 _%val423043%_
                                 _%env423044%_))))
                           (_%__kont427082427083%_ (lambda () _%env423044%_)))
                       (let* ((_%__match427467427468%_
                               (lambda (_%$%e423200423243%_
                                        _%$%hd423201423246%_
                                        _%$%tl423202423248%_
                                        _%$%e423203423251%_
                                        _%$%hd423204423254%_
                                        _%$%tl423205423256%_
                                        _%$%e423206423259%_
                                        _%$%hd423207423262%_
                                        _%$%tl423208423264%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#lambda
                                        _%$%hd423207423262%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl423208423264%_))
                                         (let ((_%$%e423209423267%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl423208423264%_))))
                                           (let ((_%$%tl423211423272%_
                                                  (##cdr _%$%e423209423267%_))
                                                 (_%$%hd423210423270%_
                                                  (##car _%$%e423209423267%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd423210423270%_))
                                                 (let ((_%$%e423212423275%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd423210423270%_))))
                                                   (let ((_%$%tl423214423280%_
                                                          (##cdr _%$%e423212423275%_))
                                                         (_%$%hd423213423278%_
                                                          (##car _%$%e423212423275%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl423214423280%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl423211423272%_))
                                                             (let ((_%$%e423215423283%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl423211423272%_))))
                       (let ((_%$%tl423217423288%_ (##cdr _%$%e423215423283%_))
                             (_%$%hd423216423286%_
                              (##car _%$%e423215423283%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl423217423288%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl423205423256%_))
                                 (let ((_%$%e423218423291%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl423205423256%_))))
                                   (let ((_%$%tl423220423296%_
                                          (##cdr _%$%e423218423291%_))
                                         (_%$%hd423219423294%_
                                          (##car _%$%e423218423291%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%hd423219423294%_))
                                         (let ((_%$%e423221423299%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%hd423219423294%_))))
                                           (let ((_%$%tl423223423304%_
                                                  (##cdr _%$%e423221423299%_))
                                                 (_%$%hd423222423302%_
                                                  (##car _%$%e423221423299%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#identifier?
                                                    _%$%hd423222423302%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-eq?
                                                        '%#ref
                                                        _%$%hd423222423302%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%tl423223423304%_))
                                                         (let ((_%$%e423224423307%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%tl423223423304%_))))
                   (let ((_%$%tl423226423312%_ (##cdr _%$%e423224423307%_))
                         (_%$%hd423225423310%_ (##car _%$%e423224423307%_)))
                     (if (let ()
                           (##fast-call gx#stx-null? _%$%tl423226423312%_))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl423220423296%_))
                             (_%__kont427080427081%_
                              _%$%hd423225423310%_
                              _%$%hd423216423286%_
                              _%$%hd423213423278%_)
                             (_%__kont427082427083%_))
                         (_%__kont427082427083%_))))
                 (_%__kont427082427083%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont427082427083%_))
                                                 (_%__kont427082427083%_))))
                                         (_%__kont427082427083%_))))
                                 (_%__kont427082427083%_))
                             (_%__kont427082427083%_))))
                     (_%__kont427082427083%_))
                 (_%__kont427082427083%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont427082427083%_))))
                                         (_%__kont427082427083%_))
                                     (_%__kont427082427083%_))))
                              (_%__match427407427408%_
                               (lambda (_%$%e423167423351%_
                                        _%$%hd423168423354%_
                                        _%$%tl423169423356%_
                                        _%$%e423170423359%_
                                        _%$%hd423171423362%_
                                        _%$%tl423172423364%_
                                        _%$%e423173423367%_
                                        _%$%hd423174423370%_
                                        _%$%tl423175423372%_
                                        _%$%e423176423375%_
                                        _%$%hd423177423378%_
                                        _%$%tl423178423380%_
                                        _%$%e423179423383%_
                                        _%$%hd423180423386%_
                                        _%$%tl423181423388%_
                                        _%$%e423182423391%_
                                        _%$%hd423183423394%_
                                        _%$%tl423184423396%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#quote-syntax
                                        _%$%hd423183423394%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl423184423396%_))
                                         (let ((_%$%e423185423399%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl423184423396%_))))
                                           (let ((_%$%tl423187423404%_
                                                  (##cdr _%$%e423185423399%_))
                                                 (_%$%hd423186423402%_
                                                  (##car _%$%e423185423399%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl423187423404%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl423181423388%_))
                                                     (let ((_%$%e423188423407%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl423181423388%_))))
                                                       (let ((_%$%tl423190423412%_
                                                              (##cdr _%$%e423188423407%_))
                                                             (_%$%hd423189423410%_
                                                              (##car _%$%e423188423407%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%hd423189423410%_))
                                                             (let ((_%$%e423191423415%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%hd423189423410%_))))
                       (let ((_%$%tl423193423420%_ (##cdr _%$%e423191423415%_))
                             (_%$%hd423192423418%_
                              (##car _%$%e423191423415%_)))
                         (if (let ()
                               (##fast-call
                                gx#identifier?
                                _%$%hd423192423418%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-eq?
                                    '%#ref
                                    _%$%hd423192423418%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl423193423420%_))
                                     (let ((_%$%e423194423423%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl423193423420%_))))
                                       (let ((_%$%tl423196423428%_
                                              (##cdr _%$%e423194423423%_))
                                             (_%$%hd423195423426%_
                                              (##car _%$%e423194423423%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl423196423428%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl423190423412%_))
                                                 (_%__kont427078427079%_
                                                  _%$%hd423195423426%_
                                                  _%$%hd423186423402%_
                                                  _%$%hd423177423378%_)
                                                 (_%__kont427082427083%_))
                                             (_%__kont427082427083%_))))
                                     (_%__kont427082427083%_))
                                 (_%__kont427082427083%_))
                             (_%__kont427082427083%_))))
                     (_%__kont427082427083%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont427082427083%_))
                                                 (_%__kont427082427083%_))))
                                         (_%__kont427082427083%_))
                                     (_%__kont427082427083%_))))
                              (_%__match427323427324%_
                               (lambda (_%$%e423134423467%_
                                        _%$%hd423135423470%_
                                        _%$%tl423136423472%_
                                        _%$%e423137423475%_
                                        _%$%hd423138423478%_
                                        _%$%tl423139423480%_
                                        _%$%e423140423483%_
                                        _%$%hd423141423486%_
                                        _%$%tl423142423488%_
                                        _%$%e423143423491%_
                                        _%$%hd423144423494%_
                                        _%$%tl423145423496%_
                                        _%$%e423146423499%_
                                        _%$%hd423147423502%_
                                        _%$%tl423148423504%_
                                        _%$%e423149423507%_
                                        _%$%hd423150423510%_
                                        _%$%tl423151423512%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#ref
                                        _%$%hd423150423510%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl423151423512%_))
                                         (let ((_%$%e423152423515%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl423151423512%_))))
                                           (let ((_%$%tl423154423520%_
                                                  (##cdr _%$%e423152423515%_))
                                                 (_%$%hd423153423518%_
                                                  (##car _%$%e423152423515%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl423154423520%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl423148423504%_))
                                                     (let ((_%$%e423155423523%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl423148423504%_))))
                                                       (let ((_%$%tl423157423528%_
                                                              (##cdr _%$%e423155423523%_))
                                                             (_%$%hd423156423526%_
                                                              (##car _%$%e423155423523%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%hd423156423526%_))
                                                             (let ((_%$%e423158423531%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%hd423156423526%_))))
                       (let ((_%$%tl423160423536%_ (##cdr _%$%e423158423531%_))
                             (_%$%hd423159423534%_
                              (##car _%$%e423158423531%_)))
                         (if (let ()
                               (##fast-call
                                gx#identifier?
                                _%$%hd423159423534%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-eq?
                                    '%#quote-syntax
                                    _%$%hd423159423534%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl423160423536%_))
                                     (let ((_%$%e423161423539%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl423160423536%_))))
                                       (let ((_%$%tl423163423544%_
                                              (##cdr _%$%e423161423539%_))
                                             (_%$%hd423162423542%_
                                              (##car _%$%e423161423539%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl423163423544%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl423157423528%_))
                                                 (_%__kont427076427077%_
                                                  _%$%hd423162423542%_
                                                  _%$%hd423153423518%_
                                                  _%$%hd423144423494%_)
                                                 (_%__kont427082427083%_))
                                             (_%__kont427082427083%_))))
                                     (_%__kont427082427083%_))
                                 (_%__kont427082427083%_))
                             (_%__kont427082427083%_))))
                     (_%__kont427082427083%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont427082427083%_))
                                                 (_%__kont427082427083%_))))
                                         (_%__kont427082427083%_))
                                     (_%__match427407427408%_
                                      _%$%e423134423467%_
                                      _%$%hd423135423470%_
                                      _%$%tl423136423472%_
                                      _%$%e423137423475%_
                                      _%$%hd423138423478%_
                                      _%$%tl423139423480%_
                                      _%$%e423140423483%_
                                      _%$%hd423141423486%_
                                      _%$%tl423142423488%_
                                      _%$%e423143423491%_
                                      _%$%hd423144423494%_
                                      _%$%tl423145423496%_
                                      _%$%e423146423499%_
                                      _%$%hd423147423502%_
                                      _%$%tl423148423504%_
                                      _%$%e423149423507%_
                                      _%$%hd423150423510%_
                                      _%$%tl423151423512%_))))
                              (_%__match427249427250%_
                               (lambda (_%$%e423107423593%_
                                        _%$%hd423108423596%_
                                        _%$%tl423109423598%_
                                        _%$%e423110423601%_
                                        _%$%hd423111423604%_
                                        _%$%tl423112423606%_
                                        _%$%e423113423609%_
                                        _%$%hd423114423612%_
                                        _%$%tl423115423614%_
                                        _%$%e423116423617%_
                                        _%$%hd423117423620%_
                                        _%$%tl423118423622%_
                                        _%$%e423119423625%_
                                        _%$%hd423120423628%_
                                        _%$%tl423121423630%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%hd423120423628%_))
                                     (let ((_%$%e423122423633%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%hd423120423628%_))))
                                       (let ((_%$%tl423124423638%_
                                              (##cdr _%$%e423122423633%_))
                                             (_%$%hd423123423636%_
                                              (##car _%$%e423122423633%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#identifier?
                                                _%$%hd423123423636%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-eq?
                                                    '%#quote
                                                    _%$%hd423123423636%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl423124423638%_))
                                                     (let ((_%$%e423125423641%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl423124423638%_))))
                                                       (let ((_%$%tl423127423646%_
                                                              (##cdr _%$%e423125423641%_))
                                                             (_%$%hd423126423644%_
                                                              (##car _%$%e423125423641%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl423127423646%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl423121423630%_))
                         (let ((_%$%e423128423649%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl423121423630%_))))
                           (let ((_%$%tl423130423654%_
                                  (##cdr _%$%e423128423649%_))
                                 (_%$%hd423129423652%_
                                  (##car _%$%e423128423649%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl423130423654%_))
                                 (_%__kont427074427075%_
                                  _%$%hd423129423652%_
                                  _%$%hd423126423644%_
                                  _%$%hd423117423620%_)
                                 (_%__kont427082427083%_))))
                         (_%__kont427082427083%_))
                     (_%__kont427082427083%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont427082427083%_))
                                                 (_%__match427323427324%_
                                                  _%$%e423107423593%_
                                                  _%$%hd423108423596%_
                                                  _%$%tl423109423598%_
                                                  _%$%e423110423601%_
                                                  _%$%hd423111423604%_
                                                  _%$%tl423112423606%_
                                                  _%$%e423113423609%_
                                                  _%$%hd423114423612%_
                                                  _%$%tl423115423614%_
                                                  _%$%e423116423617%_
                                                  _%$%hd423117423620%_
                                                  _%$%tl423118423622%_
                                                  _%$%e423119423625%_
                                                  _%$%hd423120423628%_
                                                  _%$%tl423121423630%_
                                                  _%$%e423122423633%_
                                                  _%$%hd423123423636%_
                                                  _%$%tl423124423638%_))
                                             (_%__kont427082427083%_))))
                                     (_%__kont427082427083%_))))
                              (_%__match427183427184%_
                               (lambda (_%$%e423080423689%_
                                        _%$%hd423081423692%_
                                        _%$%tl423082423694%_
                                        _%$%e423083423697%_
                                        _%$%hd423084423700%_
                                        _%$%tl423085423702%_
                                        _%$%e423086423705%_
                                        _%$%hd423087423708%_
                                        _%$%tl423088423710%_
                                        _%$%e423089423713%_
                                        _%$%hd423090423716%_
                                        _%$%tl423091423718%_
                                        _%$%e423092423721%_
                                        _%$%hd423093423724%_
                                        _%$%tl423094423726%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl423094423726%_))
                                     (let ((_%$%e423095423729%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl423094423726%_))))
                                       (let ((_%$%tl423097423734%_
                                              (##cdr _%$%e423095423729%_))
                                             (_%$%hd423096423732%_
                                              (##car _%$%e423095423729%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd423096423732%_))
                                             (let ((_%$%e423098423737%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd423096423732%_))))
                                               (let ((_%$%tl423100423742%_
                                                      (##cdr _%$%e423098423737%_))
                                                     (_%$%hd423099423740%_
                                                      (##car _%$%e423098423737%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#identifier?
                                                        _%$%hd423099423740%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-eq?
                                                            '%#quote
                                                            _%$%hd423099423740%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl423100423742%_))
                                                             (let ((_%$%e423101423745%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl423100423742%_))))
                       (let ((_%$%tl423103423750%_ (##cdr _%$%e423101423745%_))
                             (_%$%hd423102423748%_
                              (##car _%$%e423101423745%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl423103423750%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl423097423734%_))
                                 (_%__kont427072427073%_
                                  _%$%hd423102423748%_
                                  _%$%hd423093423724%_
                                  _%$%hd423090423716%_)
                                 (_%__match427249427250%_
                                  _%$%e423080423689%_
                                  _%$%hd423081423692%_
                                  _%$%tl423082423694%_
                                  _%$%e423083423697%_
                                  _%$%hd423084423700%_
                                  _%$%tl423085423702%_
                                  _%$%e423086423705%_
                                  _%$%hd423087423708%_
                                  _%$%tl423088423710%_
                                  _%$%e423089423713%_
                                  _%$%hd423090423716%_
                                  _%$%tl423091423718%_
                                  _%$%e423092423721%_
                                  _%$%hd423093423724%_
                                  _%$%tl423094423726%_))
                             (_%__match427249427250%_
                              _%$%e423080423689%_
                              _%$%hd423081423692%_
                              _%$%tl423082423694%_
                              _%$%e423083423697%_
                              _%$%hd423084423700%_
                              _%$%tl423085423702%_
                              _%$%e423086423705%_
                              _%$%hd423087423708%_
                              _%$%tl423088423710%_
                              _%$%e423089423713%_
                              _%$%hd423090423716%_
                              _%$%tl423091423718%_
                              _%$%e423092423721%_
                              _%$%hd423093423724%_
                              _%$%tl423094423726%_))))
                     (_%__match427249427250%_
                      _%$%e423080423689%_
                      _%$%hd423081423692%_
                      _%$%tl423082423694%_
                      _%$%e423083423697%_
                      _%$%hd423084423700%_
                      _%$%tl423085423702%_
                      _%$%e423086423705%_
                      _%$%hd423087423708%_
                      _%$%tl423088423710%_
                      _%$%e423089423713%_
                      _%$%hd423090423716%_
                      _%$%tl423091423718%_
                      _%$%e423092423721%_
                      _%$%hd423093423724%_
                      _%$%tl423094423726%_))
                 (_%__match427249427250%_
                  _%$%e423080423689%_
                  _%$%hd423081423692%_
                  _%$%tl423082423694%_
                  _%$%e423083423697%_
                  _%$%hd423084423700%_
                  _%$%tl423085423702%_
                  _%$%e423086423705%_
                  _%$%hd423087423708%_
                  _%$%tl423088423710%_
                  _%$%e423089423713%_
                  _%$%hd423090423716%_
                  _%$%tl423091423718%_
                  _%$%e423092423721%_
                  _%$%hd423093423724%_
                  _%$%tl423094423726%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match427249427250%_
                                                      _%$%e423080423689%_
                                                      _%$%hd423081423692%_
                                                      _%$%tl423082423694%_
                                                      _%$%e423083423697%_
                                                      _%$%hd423084423700%_
                                                      _%$%tl423085423702%_
                                                      _%$%e423086423705%_
                                                      _%$%hd423087423708%_
                                                      _%$%tl423088423710%_
                                                      _%$%e423089423713%_
                                                      _%$%hd423090423716%_
                                                      _%$%tl423091423718%_
                                                      _%$%e423092423721%_
                                                      _%$%hd423093423724%_
                                                      _%$%tl423094423726%_))))
                                             (_%__match427249427250%_
                                              _%$%e423080423689%_
                                              _%$%hd423081423692%_
                                              _%$%tl423082423694%_
                                              _%$%e423083423697%_
                                              _%$%hd423084423700%_
                                              _%$%tl423085423702%_
                                              _%$%e423086423705%_
                                              _%$%hd423087423708%_
                                              _%$%tl423088423710%_
                                              _%$%e423089423713%_
                                              _%$%hd423090423716%_
                                              _%$%tl423091423718%_
                                              _%$%e423092423721%_
                                              _%$%hd423093423724%_
                                              _%$%tl423094423726%_))))
                                     (_%__match427249427250%_
                                      _%$%e423080423689%_
                                      _%$%hd423081423692%_
                                      _%$%tl423082423694%_
                                      _%$%e423083423697%_
                                      _%$%hd423084423700%_
                                      _%$%tl423085423702%_
                                      _%$%e423086423705%_
                                      _%$%hd423087423708%_
                                      _%$%tl423088423710%_
                                      _%$%e423089423713%_
                                      _%$%hd423090423716%_
                                      _%$%tl423091423718%_
                                      _%$%e423092423721%_
                                      _%$%hd423093423724%_
                                      _%$%tl423094423726%_)))))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair?
                                _%__stx427068427069%_))
                             (let ((_%$%e423056424008%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%__stx427068427069%_))))
                               (let ((_%$%tl423058424013%_
                                      (##cdr _%$%e423056424008%_))
                                     (_%$%hd423057424011%_
                                      (##car _%$%e423056424008%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd423057424011%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#call
                                            _%$%hd423057424011%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl423058424013%_))
                                             (let ((_%$%e423059424016%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl423058424013%_))))
                                               (let ((_%$%tl423061424021%_
                                                      (##cdr _%$%e423059424016%_))
                                                     (_%$%hd423060424019%_
                                                      (##car _%$%e423059424016%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%hd423060424019%_))
                                                     (let ((_%$%e423062424024%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%hd423060424019%_))))
                                                       (let ((_%$%tl423064424029%_
                                                              (##cdr _%$%e423062424024%_))
                                                             (_%$%hd423063424027%_
                                                              (##car _%$%e423062424024%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#identifier?
                                                                _%$%hd423063424027%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gx#stx-eq?
                            '%#ref
                            _%$%hd423063424027%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl423064424029%_))
                             (let ((_%$%e423065424032%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl423064424029%_))))
                               (let ((_%$%tl423067424037%_
                                      (##cdr _%$%e423065424032%_))
                                     (_%$%hd423066424035%_
                                      (##car _%$%e423065424032%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl423067424037%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl423061424021%_))
                                         (let ((_%$%e423068424040%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl423061424021%_))))
                                           (let ((_%$%tl423070424045%_
                                                  (##cdr _%$%e423068424040%_))
                                                 (_%$%hd423069424043%_
                                                  (##car _%$%e423068424040%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd423069424043%_))
                                                 (let ((_%$%e423071424048%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd423069424043%_))))
                                                   (let ((_%$%tl423073424053%_
                                                          (##cdr _%$%e423071424048%_))
                                                         (_%$%hd423072424051%_
                                                          (##car _%$%e423071424048%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#identifier?
                                                            _%$%hd423072424051%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-eq?
                                                                '%#ref
                                                                _%$%hd423072424051%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl423073424053%_))
                         (let ((_%$%e423074424056%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl423073424053%_))))
                           (let ((_%$%tl423076424061%_
                                  (##cdr _%$%e423074424056%_))
                                 (_%$%hd423075424059%_
                                  (##car _%$%e423074424056%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl423076424061%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl423070424045%_))
                                     (_%__kont427070427071%_
                                      _%$%hd423075424059%_
                                      _%$%hd423066424035%_)
                                     (_%__match427183427184%_
                                      _%$%e423056424008%_
                                      _%$%hd423057424011%_
                                      _%$%tl423058424013%_
                                      _%$%e423059424016%_
                                      _%$%hd423060424019%_
                                      _%$%tl423061424021%_
                                      _%$%e423062424024%_
                                      _%$%hd423063424027%_
                                      _%$%tl423064424029%_
                                      _%$%e423065424032%_
                                      _%$%hd423066424035%_
                                      _%$%tl423067424037%_
                                      _%$%e423068424040%_
                                      _%$%hd423069424043%_
                                      _%$%tl423070424045%_))
                                 (_%__match427183427184%_
                                  _%$%e423056424008%_
                                  _%$%hd423057424011%_
                                  _%$%tl423058424013%_
                                  _%$%e423059424016%_
                                  _%$%hd423060424019%_
                                  _%$%tl423061424021%_
                                  _%$%e423062424024%_
                                  _%$%hd423063424027%_
                                  _%$%tl423064424029%_
                                  _%$%e423065424032%_
                                  _%$%hd423066424035%_
                                  _%$%tl423067424037%_
                                  _%$%e423068424040%_
                                  _%$%hd423069424043%_
                                  _%$%tl423070424045%_))))
                         (_%__match427183427184%_
                          _%$%e423056424008%_
                          _%$%hd423057424011%_
                          _%$%tl423058424013%_
                          _%$%e423059424016%_
                          _%$%hd423060424019%_
                          _%$%tl423061424021%_
                          _%$%e423062424024%_
                          _%$%hd423063424027%_
                          _%$%tl423064424029%_
                          _%$%e423065424032%_
                          _%$%hd423066424035%_
                          _%$%tl423067424037%_
                          _%$%e423068424040%_
                          _%$%hd423069424043%_
                          _%$%tl423070424045%_))
                     (_%__match427183427184%_
                      _%$%e423056424008%_
                      _%$%hd423057424011%_
                      _%$%tl423058424013%_
                      _%$%e423059424016%_
                      _%$%hd423060424019%_
                      _%$%tl423061424021%_
                      _%$%e423062424024%_
                      _%$%hd423063424027%_
                      _%$%tl423064424029%_
                      _%$%e423065424032%_
                      _%$%hd423066424035%_
                      _%$%tl423067424037%_
                      _%$%e423068424040%_
                      _%$%hd423069424043%_
                      _%$%tl423070424045%_))
                 (_%__match427183427184%_
                  _%$%e423056424008%_
                  _%$%hd423057424011%_
                  _%$%tl423058424013%_
                  _%$%e423059424016%_
                  _%$%hd423060424019%_
                  _%$%tl423061424021%_
                  _%$%e423062424024%_
                  _%$%hd423063424027%_
                  _%$%tl423064424029%_
                  _%$%e423065424032%_
                  _%$%hd423066424035%_
                  _%$%tl423067424037%_
                  _%$%e423068424040%_
                  _%$%hd423069424043%_
                  _%$%tl423070424045%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__match427183427184%_
                                                  _%$%e423056424008%_
                                                  _%$%hd423057424011%_
                                                  _%$%tl423058424013%_
                                                  _%$%e423059424016%_
                                                  _%$%hd423060424019%_
                                                  _%$%tl423061424021%_
                                                  _%$%e423062424024%_
                                                  _%$%hd423063424027%_
                                                  _%$%tl423064424029%_
                                                  _%$%e423065424032%_
                                                  _%$%hd423066424035%_
                                                  _%$%tl423067424037%_
                                                  _%$%e423068424040%_
                                                  _%$%hd423069424043%_
                                                  _%$%tl423070424045%_))))
                                         (_%__kont427082427083%_))
                                     (_%__kont427082427083%_))))
                             (_%__kont427082427083%_))
                         (_%__match427467427468%_
                          _%$%e423056424008%_
                          _%$%hd423057424011%_
                          _%$%tl423058424013%_
                          _%$%e423059424016%_
                          _%$%hd423060424019%_
                          _%$%tl423061424021%_
                          _%$%e423062424024%_
                          _%$%hd423063424027%_
                          _%$%tl423064424029%_))
                     (_%__kont427082427083%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont427082427083%_))))
                                             (_%__kont427082427083%_))
                                         (_%__kont427082427083%_))
                                     (_%__kont427082427083%_))))
                             (_%__kont427082427083%_)))))))
                (_%countf-symbol419040%_
                 (lambda (_%id423034%_)
                   (let ((_%$e423036%_
                          (let ()
                            (##fast-call gxc#identifier-symbol _%id423034%_))))
                     (if (or (eq? '##vector-length _%$e423036%_)
                             (eq? 'vector-length _%$e423036%_))
                         'vector-length
                         (if (eq? 'values-count _%$e423036%_)
                             'values-count
                             '#f)))))
                (_%eqf-symbol419041%_
                 (lambda (_%sym423020%_)
                   (let ((_%$e423022%_ _%sym423020%_))
                     (if (or (eq? '##eq? _%$e423022%_) (eq? 'eq? _%$e423022%_))
                         'eq?
                         (if (or (eq? '##eqv? _%$e423022%_)
                                 (eq? 'eqv? _%$e423022%_))
                             'eqv?
                             (if (or (eq? '##equal? _%$e423022%_)
                                     (eq? 'equal? _%$e423022%_))
                                 'equal?
                                 (if (eq? 'gx#free-identifier=? _%$e423022%_)
                                     'free-identifier=?
                                     (if (eq? 'gx#stx-eq? _%$e423022%_)
                                         'stx-eq?
                                         '#f))))))))
                (_%eqf-symbol?419042%_
                 (lambda (_%sym423003%_)
                   (let ((_%$e423005%_ _%sym423003%_))
                     (if (or (eq? 'eq? _%$e423005%_)
                             (eq? 'eqv? _%$e423005%_)
                             (eq? 'equal? _%$e423005%_)
                             (eq? 'free-identifier=? _%$e423005%_)
                             (eq? 'stx-eq? _%$e423005%_))
                         '#t
                         '#f))))
                (_%do-assert!419043%_
                 (lambda (_%assert422994%_ _%type422995%_ _%K422996%_)
                   (let ((_%unwind-assert422998%_ _%env-assert419031%_)
                         (_%unwind-type422999%_ _%env-type419032%_))
                     (set! _%env-assert419031%_ _%assert422994%_)
                     (set! _%env-type419032%_ _%type422995%_)
                     (let ((_%val423001%_ (_%K422996%_)))
                       (set! _%env-assert419031%_ _%unwind-assert422998%_)
                       (set! _%env-type419032%_ _%unwind-type422999%_)
                       _%val423001%_))))
                (_%do-bind419044%_
                 (lambda (_%bind422991%_ _%K422992%_)
                   (if (pair? _%bind422991%_)
                       (let ((__tmp429638
                              (let ()
                                (declare (not safe))
                                (_%fold-bind-env419045%_
                                 _%bind422991%_
                                 _%env-bind419033%_))))
                         (declare (not safe))
                         (_%do-bind!419046%_ __tmp429638 _%K422992%_))
                       (_%K422992%_))))
                (_%fold-bind-env419045%_
                 (lambda (_%bind422921%_ _%env422922%_)
                   (let _%lp422924%_ ((_%rest422926%_ _%bind422921%_)
                                      (_%env422927%_ _%env422922%_))
                     (let* ((_%$%rest422928422936%_ _%rest422926%_)
                            (_%$%else422930422944%_ (lambda () _%env422927%_))
                            (_%$%K422932422979%_
                             (lambda (_%rest422947%_ _%bind422948%_)
                               (let* ((_%$%bind422949422956%_ _%bind422948%_)
                                      (_%$%E422951422959%_
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (error '"No clause matching"
                                                  _%$%bind422949422956%_
                                                  '([id . expr])))
                                         '#!void))
                                      (_%$%K422952422967%_
                                       (lambda (_%expr422962%_ _%id422963%_)
                                         (let* ((_%sexpr422965%_
                                                 (gxc#apply-generate-runtime-repr
                                                  _%expr422962%_))
                                                (__tmp429639
                                                 (cons (cons _%sexpr422965%_
                                                             _%id422963%_)
                                                       _%env422927%_)))
                                           (declare (not safe))
                                           (_%lp422924%_
                                            _%rest422947%_
                                            __tmp429639)))))
                                 (if (pair? _%$%bind422949422956%_)
                                     (let ((_%$%hd422953422970%_
                                            (##car _%$%bind422949422956%_))
                                           (_%$%tl422954422972%_
                                            (##cdr _%$%bind422949422956%_)))
                                       (let* ((_%id422975%_
                                               _%$%hd422953422970%_)
                                              (_%expr422977%_
                                               _%$%tl422954422972%_))
                                         (declare (not safe))
                                         (_%$%K422952422967%_
                                          _%expr422977%_
                                          _%id422975%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E422951422959%_)))))))
                       (if (pair? _%$%rest422928422936%_)
                           (let ((_%$%hd422933422982%_
                                  (##car _%$%rest422928422936%_))
                                 (_%$%tl422934422984%_
                                  (##cdr _%$%rest422928422936%_)))
                             (let* ((_%bind422987%_ _%$%hd422933422982%_)
                                    (_%rest422989%_ _%$%tl422934422984%_))
                               (declare (not safe))
                               (_%$%K422932422979%_
                                _%rest422989%_
                                _%bind422987%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%else422930422944%_)))))))
                (_%do-bind!419046%_
                 (lambda (_%env422914%_ _%K422915%_)
                   (let ((_%unwind422917%_ _%env-bind419033%_))
                     (set! _%env-bind419033%_ _%env422914%_)
                     (let ((_%val422919%_ (_%K422915%_)))
                       (set! _%env-bind419033%_ _%unwind422917%_)
                       _%val422919%_))))
                (_%do-splice!419047%_
                 (lambda (_%K422908%_)
                   (let ((_%unwind422910%_ _%prefix-only?419034%_))
                     (set! _%prefix-only?419034%_ '#t)
                     (let ((_%val422912%_ (_%K422908%_)))
                       (set! _%prefix-only?419034%_ _%unwind422910%_)
                       _%val422912%_))))
                (_%optimize-e419048%_
                 (lambda (_%expr422118%_)
                   (let* ((_%__stx427520427521%_ _%expr422118%_)
                          (_%$%g422125422298%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx427520427521%_)))))
                     (let ((_%__kont427522427523%_
                            (lambda (_%$%g422127422880%_
                                     _%$%g422128422881%_
                                     _%$%g422129422882%_)
                              (let ((_%$e422899%_
                                     (let ()
                                       (declare (not safe))
                                       (_%assert-e419051%_
                                        _%$%g422129422882%_))))
                                (if (eq? '#t _%$e422899%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%optimize-e419048%_
                                       _%$%g422128422881%_))
                                    (if (eq? '#f _%$e422899%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%optimize-e419048%_
                                           _%$%g422127422880%_))
                                        (let ((_%K422902%_
                                               (let ()
                                                 (declare (not safe))
                                                 (_%optimize-t__0__426467426468%_
                                                  _%$%g422128422881%_
                                                  _%$%g422129422882%_)))
                                              (_%E422903%_
                                               (let ()
                                                 (declare (not safe))
                                                 (_%optimize-f__426469426470%_
                                                  _%$%g422127422880%_
                                                  _%$%g422129422882%_))))
                                          (if (equal? (gxc#apply-generate-runtime-repr
                                                       _%K422902%_)
                                                      (gxc#apply-generate-runtime-repr
                                                       _%E422903%_))
                                              _%K422902%_
                                              (cons '%#if
                                                    (cons _%$%g422129422882%_
                                                          (cons _%K422902%_
                                                                (cons _%E422903%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '())))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                           (_%__kont427524427525%_
                            (lambda (_%$%g422142422809%_ _%$%g422143422810%_)
                              (let ((_%$e422830%_
                                     (let ()
                                       (declare (not safe))
                                       (_%lookup-block419056%_
                                        _%$%g422143422810%_))))
                                (if _%$e422830%_
                                    (let ((_%block422833%_ _%$e422830%_))
                                      (if (let ()
                                            (declare (not safe))
                                            (_%nonlinear-block?419058%_
                                             _%block422833%_))
                                          _%expr422118%_
                                          (let ((__tmp429640
                                                 (let ((__tmp429641
                                                        (let ((__tmp429642
                                                               (lambda (_%$%g422834422837%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%$%g422835422839%_)
                         (cons _%$%g422834422837%_ _%$%g422835422839%_))))
                  (##fast-call foldr__0 __tmp429642 '() _%$%g422142422809%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%inline-block419057%_
                                                    _%block422833%_
                                                    __tmp429641))))
                                            (declare (not safe))
                                            (_%optimize-e419048%_
                                             __tmp429640))))
                                    _%expr422118%_))))
                           (_%__kont427528427529%_
                            (lambda (_%$%g422171422701%_
                                     _%$%g422172422702%_
                                     _%$%g422173422703%_)
                              (let ((_%body422722%_
                                     (let ()
                                       (declare (not safe))
                                       (_%optimize-e419048%_
                                        _%$%g422171422701%_))))
                                (cons '%#let-values
                                      (cons (begin
                                              (let ()
                                                (declare (not safe))
                                                (gx#syntax-check-splice-targets
                                                 _%$%g422172422702%_
                                                 _%$%g422173422703%_))
                                              (let ((__tmp429643
                                                     (lambda (_%$%g422723422727%_
                                                              _%$%g422724422729%_
                                                              _%$%g422725422731%_)
                                                       (cons (cons (cons _%$%g422724422729%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '())
                           (cons (cons (let ()
                                         (##fast-call
                                          gx#datum->syntax__0
                                          '#f
                                          '%#ref))
                                       (cons _%$%g422723422727%_ '()))
                                 '()))
                     _%$%g422725422731%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (##fast-call
                                                 foldr__1
                                                 __tmp429643
                                                 '()
                                                 _%$%g422172422702%_
                                                 _%$%g422173422703%_)))
                                            (cons _%body422722%_ '()))))))
                           (_%__kont427532427533%_
                            (lambda (_%$%g422209422573%_
                                     _%$%g422210422574%_
                                     _%$%g422211422575%_)
                              (let ((__tmp429644
                                     (map cons
                                          (let ((__tmp429645
                                                 (lambda (_%$%g422593422596%_
                                                          _%$%g422594422598%_)
                                                   (cons _%$%g422593422596%_
                                                         _%$%g422594422598%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp429645
                                             '()
                                             _%$%g422211422575%_))
                                          (let ((__tmp429646
                                                 (lambda (_%$%g422600422603%_
                                                          _%$%g422601422605%_)
                                                   (cons _%$%g422600422603%_
                                                         _%$%g422601422605%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp429646
                                             '()
                                             _%$%g422210422574%_)))))
                                (declare (not safe))
                                (_%bind-e__0__426475426476%_
                                 __tmp429644
                                 _%$%g422209422573%_))))
                           (_%__kont427536427537%_
                            (lambda (_%$%g422241422434%_
                                     _%$%g422242422435%_
                                     _%$%g422243422436%_
                                     _%$%g422244422437%_
                                     _%$%g422245422438%_)
                              (let ((__tmp429647
                                     (lambda ()
                                       (let ((_%expr422480%_
                                              (let ()
                                                (declare (not safe))
                                                (_%optimize-e419048%_
                                                 _%$%g422243422436%_))))
                                         (cons '%#letrec-values
                                               (cons (cons (cons (cons _%$%g422245422438%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '())
                         (cons (cons '%#lambda
                                     (cons (let ((__tmp429648
                                                  (lambda (_%$%g422481422484%_
                                                           _%$%g422482422486%_)
                                                    (cons _%$%g422481422484%_
                                                          _%$%g422482422486%_))))
                                             (##fast-call
                                              foldr__0
                                              __tmp429648
                                              '()
                                              _%$%g422244422437%_))
                                           (cons _%expr422480%_ '())))
                               '()))
                   (let ((__tmp429649
                          (lambda (_%$%g422488422491%_ _%$%g422489422493%_)
                            (cons _%$%g422488422491%_ _%$%g422489422493%_))))
                     (##fast-call
                      foldr__0
                      __tmp429649
                      '()
                      _%$%g422242422435%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%$%g422241422434%_
                                                           '())))))))
                                (declare (not safe))
                                (_%do-splice!419047%_ __tmp429647))))
                           (_%__kont427542427543%_ (lambda () _%expr422118%_)))
                       (let* ((_%__match427729427730%_
                               (lambda (_%$%e422246422310%_
                                        _%$%hd422247422313%_
                                        _%$%tl422248422315%_
                                        _%$%e422249422318%_
                                        _%$%hd422250422321%_
                                        _%$%tl422251422323%_
                                        _%$%e422252422326%_
                                        _%$%hd422253422329%_
                                        _%$%tl422254422331%_
                                        _%$%e422255422334%_
                                        _%$%hd422256422337%_
                                        _%$%tl422257422339%_
                                        _%$%e422258422342%_
                                        _%$%hd422259422345%_
                                        _%$%tl422260422347%_
                                        _%$%e422261422350%_
                                        _%$%hd422262422353%_
                                        _%$%tl422263422355%_
                                        _%$%e422264422358%_
                                        _%$%hd422265422361%_
                                        _%$%tl422266422363%_
                                        _%$%e422267422366%_
                                        _%$%hd422268422369%_
                                        _%$%tl422269422371%_
                                        _%__splice427538427539%_
                                        _%$%target422270422374%_
                                        _%$%tl422272422376%_)
                                 (letrec ((_%$%loop422273422379%_
                                           (lambda (_%$%hd422271422382%_
                                                    _%$%id422277422384%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd422271422382%_))
                                                 (let ((_%$%e422274422386%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd422271422382%_))))
                                                   (let ((_%$%lp-tl422276422391%_
                                                          (##cdr _%$%e422274422386%_))
                                                         (_%$%lp-hd422275422389%_
                                                          (##car _%$%e422274422386%_)))
                                                     (let ((__tmp429650
                                                            (cons _%$%lp-hd422275422389%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%id422277422384%_)))
               (declare (not safe))
               (_%$%loop422273422379%_ _%$%lp-tl422276422391%_ __tmp429650))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%id422278422394%_
                                                        (reverse _%$%id422277422384%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl422269422371%_))
                                                       (let ((_%$%e422279422396%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl422269422371%_))))
                 (let ((_%$%tl422281422401%_ (##cdr _%$%e422279422396%_))
                       (_%$%hd422280422399%_ (##car _%$%e422279422396%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl422281422401%_))
                       (if (let ()
                             (##fast-call gx#stx-null? _%$%tl422263422355%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair/null?
                                  _%$%tl422254422331%_))
                               (let ((_%__splice427540427541%_
                                      (let ()
                                        (##fast-call
                                         gx#syntax-split-splice->vector
                                         _%$%tl422254422331%_
                                         '0))))
                                 (let ((_%$%tl422284422406%_
                                        (##vector-ref
                                         _%__splice427540427541%_
                                         '1))
                                       (_%$%target422282422404%_
                                        (##vector-ref
                                         _%__splice427540427541%_
                                         '0)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-null?
                                          _%$%tl422284422406%_))
                                       (letrec ((_%$%loop422285422409%_
                                                 (lambda (_%$%hd422283422412%_
                                                          _%$%bind422289422414%_)
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%hd422283422412%_))
                                                       (let ((_%$%e422286422416%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%hd422283422412%_))))
                 (let ((_%$%lp-tl422288422421%_ (##cdr _%$%e422286422416%_))
                       (_%$%lp-hd422287422419%_ (##car _%$%e422286422416%_)))
                   (let ((__tmp429651
                          (cons _%$%lp-hd422287422419%_
                                _%$%bind422289422414%_)))
                     (declare (not safe))
                     (_%$%loop422285422409%_
                      _%$%lp-tl422288422421%_
                      __tmp429651))))
               (let ((_%$%bind422290422424%_ (reverse _%$%bind422289422414%_)))
                 (if (let () (##fast-call gx#stx-pair? _%$%tl422251422323%_))
                     (let ((_%$%e422291422426%_
                            (let ()
                              (##fast-call gx#stx-e _%$%tl422251422323%_))))
                       (let ((_%$%tl422293422431%_ (##cdr _%$%e422291422426%_))
                             (_%$%hd422292422429%_
                              (##car _%$%e422291422426%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl422293422431%_))
                             (_%__kont427536427537%_
                              _%$%hd422292422429%_
                              _%$%bind422290422424%_
                              _%$%hd422280422399%_
                              _%$%id422278422394%_
                              _%$%hd422259422345%_)
                             (_%__kont427542427543%_))))
                     (_%__kont427542427543%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (let ()
                                           (declare (not safe))
                                           (_%$%loop422285422409%_
                                            _%$%target422282422404%_
                                            '())))
                                       (_%__kont427542427543%_))))
                               (_%__kont427542427543%_))
                           (_%__kont427542427543%_))
                       (_%__kont427542427543%_))))
               (_%__kont427542427543%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop422273422379%_
                                      _%$%target422270422374%_
                                      '())))))
                              (_%__match427671427672%_
                               (lambda (_%$%e422246422310%_
                                        _%$%hd422247422313%_
                                        _%$%tl422248422315%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#letrec-values
                                        _%$%hd422247422313%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl422248422315%_))
                                         (let ((_%$%e422249422318%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl422248422315%_))))
                                           (let ((_%$%tl422251422323%_
                                                  (##cdr _%$%e422249422318%_))
                                                 (_%$%hd422250422321%_
                                                  (##car _%$%e422249422318%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd422250422321%_))
                                                 (let ((_%$%e422252422326%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd422250422321%_))))
                                                   (let ((_%$%tl422254422331%_
                                                          (##cdr _%$%e422252422326%_))
                                                         (_%$%hd422253422329%_
                                                          (##car _%$%e422252422326%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd422253422329%_))
                                                         (let ((_%$%e422255422334%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd422253422329%_))))
                   (let ((_%$%tl422257422339%_ (##cdr _%$%e422255422334%_))
                         (_%$%hd422256422337%_ (##car _%$%e422255422334%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%hd422256422337%_))
                         (let ((_%$%e422258422342%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%hd422256422337%_))))
                           (let ((_%$%tl422260422347%_
                                  (##cdr _%$%e422258422342%_))
                                 (_%$%hd422259422345%_
                                  (##car _%$%e422258422342%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl422260422347%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl422257422339%_))
                                     (let ((_%$%e422261422350%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl422257422339%_))))
                                       (let ((_%$%tl422263422355%_
                                              (##cdr _%$%e422261422350%_))
                                             (_%$%hd422262422353%_
                                              (##car _%$%e422261422350%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd422262422353%_))
                                             (let ((_%$%e422264422358%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd422262422353%_))))
                                               (let ((_%$%tl422266422363%_
                                                      (##cdr _%$%e422264422358%_))
                                                     (_%$%hd422265422361%_
                                                      (##car _%$%e422264422358%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#identifier?
                                                        _%$%hd422265422361%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-eq?
                                                            '%#lambda
                                                            _%$%hd422265422361%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl422266422363%_))
                                                             (let ((_%$%e422267422366%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl422266422363%_))))
                       (let ((_%$%tl422269422371%_ (##cdr _%$%e422267422366%_))
                             (_%$%hd422268422369%_
                              (##car _%$%e422267422366%_)))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair/null?
                                _%$%hd422268422369%_))
                             (let ((_%__splice427538427539%_
                                    (let ()
                                      (##fast-call
                                       gx#syntax-split-splice->vector
                                       _%$%hd422268422369%_
                                       '0))))
                               (let ((_%$%tl422272422376%_
                                      (##vector-ref
                                       _%__splice427538427539%_
                                       '1))
                                     (_%$%target422270422374%_
                                      (##vector-ref
                                       _%__splice427538427539%_
                                       '0)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl422272422376%_))
                                     (_%__match427729427730%_
                                      _%$%e422246422310%_
                                      _%$%hd422247422313%_
                                      _%$%tl422248422315%_
                                      _%$%e422249422318%_
                                      _%$%hd422250422321%_
                                      _%$%tl422251422323%_
                                      _%$%e422252422326%_
                                      _%$%hd422253422329%_
                                      _%$%tl422254422331%_
                                      _%$%e422255422334%_
                                      _%$%hd422256422337%_
                                      _%$%tl422257422339%_
                                      _%$%e422258422342%_
                                      _%$%hd422259422345%_
                                      _%$%tl422260422347%_
                                      _%$%e422261422350%_
                                      _%$%hd422262422353%_
                                      _%$%tl422263422355%_
                                      _%$%e422264422358%_
                                      _%$%hd422265422361%_
                                      _%$%tl422266422363%_
                                      _%$%e422267422366%_
                                      _%$%hd422268422369%_
                                      _%$%tl422269422371%_
                                      _%__splice427538427539%_
                                      _%$%target422270422374%_
                                      _%$%tl422272422376%_)
                                     (_%__kont427542427543%_))))
                             (_%__kont427542427543%_))))
                     (_%__kont427542427543%_))
                 (_%__kont427542427543%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont427542427543%_))))
                                             (_%__kont427542427543%_))))
                                     (_%__kont427542427543%_))
                                 (_%__kont427542427543%_))))
                         (_%__kont427542427543%_))))
                 (_%__kont427542427543%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont427542427543%_))))
                                         (_%__kont427542427543%_))
                                     (_%__kont427542427543%_))))
                              (_%__match427663427664%_
                               (lambda (_%$%e422212422501%_
                                        _%$%hd422213422504%_
                                        _%$%tl422214422506%_
                                        _%$%e422215422509%_
                                        _%$%hd422216422512%_
                                        _%$%tl422217422514%_
                                        _%__splice427534427535%_
                                        _%$%target422218422517%_
                                        _%$%tl422220422519%_)
                                 (letrec ((_%$%loop422221422522%_
                                           (lambda (_%$%hd422219422525%_
                                                    _%$%expr422225422527%_
                                                    _%$%id422226422528%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd422219422525%_))
                                                 (let ((_%$%e422222422530%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd422219422525%_))))
                                                   (let ((_%$%lp-tl422224422535%_
                                                          (##cdr _%$%e422222422530%_))
                                                         (_%$%lp-hd422223422533%_
                                                          (##car _%$%e422222422530%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%lp-hd422223422533%_))
                                                         (let ((_%$%e422229422538%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%lp-hd422223422533%_))))
                   (let ((_%$%tl422231422543%_ (##cdr _%$%e422229422538%_))
                         (_%$%hd422230422541%_ (##car _%$%e422229422538%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%hd422230422541%_))
                         (let ((_%$%e422232422546%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%hd422230422541%_))))
                           (let ((_%$%tl422234422551%_
                                  (##cdr _%$%e422232422546%_))
                                 (_%$%hd422233422549%_
                                  (##car _%$%e422232422546%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl422234422551%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl422231422543%_))
                                     (let ((_%$%e422235422554%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl422231422543%_))))
                                       (let ((_%$%tl422237422559%_
                                              (##cdr _%$%e422235422554%_))
                                             (_%$%hd422236422557%_
                                              (##car _%$%e422235422554%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl422237422559%_))
                                             (let ((__tmp429653
                                                    (cons _%$%hd422236422557%_
                                                          _%$%expr422225422527%_))
                                                   (__tmp429652
                                                    (cons _%$%hd422233422549%_
                                                          _%$%id422226422528%_)))
                                               (declare (not safe))
                                               (_%$%loop422221422522%_
                                                _%$%lp-tl422224422535%_
                                                __tmp429653
                                                __tmp429652))
                                             (_%__kont427542427543%_))))
                                     (_%__kont427542427543%_))
                                 (_%__kont427542427543%_))))
                         (_%__kont427542427543%_))))
                 (_%__kont427542427543%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%id422228422563%_
                                                        (reverse _%$%id422226422528%_))
                                                       (_%$%expr422227422562%_
                                                        (reverse _%$%expr422225422527%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl422217422514%_))
                                                       (let ((_%$%e422238422565%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl422217422514%_))))
                 (let ((_%$%tl422240422570%_ (##cdr _%$%e422238422565%_))
                       (_%$%hd422239422568%_ (##car _%$%e422238422565%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl422240422570%_))
                       (_%__kont427532427533%_
                        _%$%hd422239422568%_
                        _%$%expr422227422562%_
                        _%$%id422228422563%_)
                       (_%__kont427542427543%_))))
               (_%__kont427542427543%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop422221422522%_
                                      _%$%target422218422517%_
                                      '()
                                      '())))))
                              (_%__match427639427640%_
                               (lambda (_%$%e422174422613%_
                                        _%$%hd422175422616%_
                                        _%$%tl422176422618%_
                                        _%$%e422177422621%_
                                        _%$%hd422178422624%_
                                        _%$%tl422179422626%_
                                        _%__splice427530427531%_
                                        _%$%target422180422629%_
                                        _%$%tl422182422631%_)
                                 (letrec ((_%$%loop422183422634%_
                                           (lambda (_%$%hd422181422637%_
                                                    _%$%xid422187422639%_
                                                    _%$%id422188422640%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd422181422637%_))
                                                 (let ((_%$%e422184422642%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd422181422637%_))))
                                                   (let ((_%$%lp-tl422186422647%_
                                                          (##cdr _%$%e422184422642%_))
                                                         (_%$%lp-hd422185422645%_
                                                          (##car _%$%e422184422642%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%lp-hd422185422645%_))
                                                         (let ((_%$%e422191422650%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%lp-hd422185422645%_))))
                   (let ((_%$%tl422193422655%_ (##cdr _%$%e422191422650%_))
                         (_%$%hd422192422653%_ (##car _%$%e422191422650%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%hd422192422653%_))
                         (let ((_%$%e422194422658%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%hd422192422653%_))))
                           (let ((_%$%tl422196422663%_
                                  (##cdr _%$%e422194422658%_))
                                 (_%$%hd422195422661%_
                                  (##car _%$%e422194422658%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl422196422663%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl422193422655%_))
                                     (let ((_%$%e422197422666%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl422193422655%_))))
                                       (let ((_%$%tl422199422671%_
                                              (##cdr _%$%e422197422666%_))
                                             (_%$%hd422198422669%_
                                              (##car _%$%e422197422666%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd422198422669%_))
                                             (let ((_%$%e422200422674%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd422198422669%_))))
                                               (let ((_%$%tl422202422679%_
                                                      (##cdr _%$%e422200422674%_))
                                                     (_%$%hd422201422677%_
                                                      (##car _%$%e422200422674%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#identifier?
                                                        _%$%hd422201422677%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-eq?
                                                            '%#ref
                                                            _%$%hd422201422677%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl422202422679%_))
                                                             (let ((_%$%e422203422682%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl422202422679%_))))
                       (let ((_%$%tl422205422687%_ (##cdr _%$%e422203422682%_))
                             (_%$%hd422204422685%_
                              (##car _%$%e422203422682%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl422205422687%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl422199422671%_))
                                 (let ((__tmp429655
                                        (cons _%$%hd422204422685%_
                                              _%$%xid422187422639%_))
                                       (__tmp429654
                                        (cons _%$%hd422195422661%_
                                              _%$%id422188422640%_)))
                                   (declare (not safe))
                                   (_%$%loop422183422634%_
                                    _%$%lp-tl422186422647%_
                                    __tmp429655
                                    __tmp429654))
                                 (_%__match427663427664%_
                                  _%$%e422174422613%_
                                  _%$%hd422175422616%_
                                  _%$%tl422176422618%_
                                  _%$%e422177422621%_
                                  _%$%hd422178422624%_
                                  _%$%tl422179422626%_
                                  _%__splice427530427531%_
                                  _%$%target422180422629%_
                                  _%$%tl422182422631%_))
                             (_%__match427663427664%_
                              _%$%e422174422613%_
                              _%$%hd422175422616%_
                              _%$%tl422176422618%_
                              _%$%e422177422621%_
                              _%$%hd422178422624%_
                              _%$%tl422179422626%_
                              _%__splice427530427531%_
                              _%$%target422180422629%_
                              _%$%tl422182422631%_))))
                     (_%__match427663427664%_
                      _%$%e422174422613%_
                      _%$%hd422175422616%_
                      _%$%tl422176422618%_
                      _%$%e422177422621%_
                      _%$%hd422178422624%_
                      _%$%tl422179422626%_
                      _%__splice427530427531%_
                      _%$%target422180422629%_
                      _%$%tl422182422631%_))
                 (_%__match427663427664%_
                  _%$%e422174422613%_
                  _%$%hd422175422616%_
                  _%$%tl422176422618%_
                  _%$%e422177422621%_
                  _%$%hd422178422624%_
                  _%$%tl422179422626%_
                  _%__splice427530427531%_
                  _%$%target422180422629%_
                  _%$%tl422182422631%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match427663427664%_
                                                      _%$%e422174422613%_
                                                      _%$%hd422175422616%_
                                                      _%$%tl422176422618%_
                                                      _%$%e422177422621%_
                                                      _%$%hd422178422624%_
                                                      _%$%tl422179422626%_
                                                      _%__splice427530427531%_
                                                      _%$%target422180422629%_
                                                      _%$%tl422182422631%_))))
                                             (_%__match427663427664%_
                                              _%$%e422174422613%_
                                              _%$%hd422175422616%_
                                              _%$%tl422176422618%_
                                              _%$%e422177422621%_
                                              _%$%hd422178422624%_
                                              _%$%tl422179422626%_
                                              _%__splice427530427531%_
                                              _%$%target422180422629%_
                                              _%$%tl422182422631%_))))
                                     (_%__match427663427664%_
                                      _%$%e422174422613%_
                                      _%$%hd422175422616%_
                                      _%$%tl422176422618%_
                                      _%$%e422177422621%_
                                      _%$%hd422178422624%_
                                      _%$%tl422179422626%_
                                      _%__splice427530427531%_
                                      _%$%target422180422629%_
                                      _%$%tl422182422631%_))
                                 (_%__match427663427664%_
                                  _%$%e422174422613%_
                                  _%$%hd422175422616%_
                                  _%$%tl422176422618%_
                                  _%$%e422177422621%_
                                  _%$%hd422178422624%_
                                  _%$%tl422179422626%_
                                  _%__splice427530427531%_
                                  _%$%target422180422629%_
                                  _%$%tl422182422631%_))))
                         (_%__match427663427664%_
                          _%$%e422174422613%_
                          _%$%hd422175422616%_
                          _%$%tl422176422618%_
                          _%$%e422177422621%_
                          _%$%hd422178422624%_
                          _%$%tl422179422626%_
                          _%__splice427530427531%_
                          _%$%target422180422629%_
                          _%$%tl422182422631%_))))
                 (_%__match427663427664%_
                  _%$%e422174422613%_
                  _%$%hd422175422616%_
                  _%$%tl422176422618%_
                  _%$%e422177422621%_
                  _%$%hd422178422624%_
                  _%$%tl422179422626%_
                  _%__splice427530427531%_
                  _%$%target422180422629%_
                  _%$%tl422182422631%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%id422190422691%_
                                                        (reverse _%$%id422188422640%_))
                                                       (_%$%xid422189422690%_
                                                        (reverse _%$%xid422187422639%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl422179422626%_))
                                                       (let ((_%$%e422206422693%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl422179422626%_))))
                 (let ((_%$%tl422208422698%_ (##cdr _%$%e422206422693%_))
                       (_%$%hd422207422696%_ (##car _%$%e422206422693%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl422208422698%_))
                       (_%__kont427528427529%_
                        _%$%hd422207422696%_
                        _%$%xid422189422690%_
                        _%$%id422190422691%_)
                       (_%__match427663427664%_
                        _%$%e422174422613%_
                        _%$%hd422175422616%_
                        _%$%tl422176422618%_
                        _%$%e422177422621%_
                        _%$%hd422178422624%_
                        _%$%tl422179422626%_
                        _%__splice427530427531%_
                        _%$%target422180422629%_
                        _%$%tl422182422631%_))))
               (_%__match427663427664%_
                _%$%e422174422613%_
                _%$%hd422175422616%_
                _%$%tl422176422618%_
                _%$%e422177422621%_
                _%$%hd422178422624%_
                _%$%tl422179422626%_
                _%__splice427530427531%_
                _%$%target422180422629%_
                _%$%tl422182422631%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop422183422634%_
                                      _%$%target422180422629%_
                                      '()
                                      '())))))
                              (_%__match427623427624%_
                               (lambda (_%$%e422174422613%_
                                        _%$%hd422175422616%_
                                        _%$%tl422176422618%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#let-values
                                        _%$%hd422175422616%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl422176422618%_))
                                         (let ((_%$%e422177422621%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl422176422618%_))))
                                           (let ((_%$%tl422179422626%_
                                                  (##cdr _%$%e422177422621%_))
                                                 (_%$%hd422178422624%_
                                                  (##car _%$%e422177422621%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair/null?
                                                    _%$%hd422178422624%_))
                                                 (let ((_%__splice427530427531%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#syntax-split-splice->vector
                                                           _%$%hd422178422624%_
                                                           '0))))
                                                   (let ((_%$%tl422182422631%_
                                                          (##vector-ref
                                                           _%__splice427530427531%_
                                                           '1))
                                                         (_%$%target422180422629%_
                                                          (##vector-ref
                                                           _%__splice427530427531%_
                                                           '0)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl422182422631%_))
                                                         (_%__match427639427640%_
                                                          _%$%e422174422613%_
                                                          _%$%hd422175422616%_
                                                          _%$%tl422176422618%_
                                                          _%$%e422177422621%_
                                                          _%$%hd422178422624%_
                                                          _%$%tl422179422626%_
                                                          _%__splice427530427531%_
                                                          _%$%target422180422629%_
                                                          _%$%tl422182422631%_)
                                                         (_%__kont427542427543%_))))
                                                 (_%__kont427542427543%_))))
                                         (_%__kont427542427543%_))
                                     (_%__match427671427672%_
                                      _%$%e422174422613%_
                                      _%$%hd422175422616%_
                                      _%$%tl422176422618%_))))
                              (_%__match427615427616%_
                               (lambda (_%$%e422144422739%_
                                        _%$%hd422145422742%_
                                        _%$%tl422146422744%_
                                        _%$%e422147422747%_
                                        _%$%hd422148422750%_
                                        _%$%tl422149422752%_
                                        _%$%e422150422755%_
                                        _%$%hd422151422758%_
                                        _%$%tl422152422760%_
                                        _%$%e422153422763%_
                                        _%$%hd422154422766%_
                                        _%$%tl422155422768%_
                                        _%__splice427526427527%_
                                        _%$%target422156422771%_
                                        _%$%tl422158422773%_)
                                 (letrec ((_%$%loop422159422776%_
                                           (lambda (_%$%hd422157422779%_
                                                    _%$%id422163422781%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd422157422779%_))
                                                 (let ((_%$%e422160422783%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd422157422779%_))))
                                                   (let ((_%$%lp-tl422162422788%_
                                                          (##cdr _%$%e422160422783%_))
                                                         (_%$%lp-hd422161422786%_
                                                          (##car _%$%e422160422783%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%lp-hd422161422786%_))
                                                         (let ((_%$%e422165422791%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%lp-hd422161422786%_))))
                   (let ((_%$%tl422167422796%_ (##cdr _%$%e422165422791%_))
                         (_%$%hd422166422794%_ (##car _%$%e422165422791%_)))
                     (if (let ()
                           (##fast-call gx#identifier? _%$%hd422166422794%_))
                         (if (let ()
                               (##fast-call
                                gx#stx-eq?
                                '%#ref
                                _%$%hd422166422794%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl422167422796%_))
                                 (let ((_%$%e422168422799%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl422167422796%_))))
                                   (let ((_%$%tl422170422804%_
                                          (##cdr _%$%e422168422799%_))
                                         (_%$%hd422169422802%_
                                          (##car _%$%e422168422799%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl422170422804%_))
                                         (let ((__tmp429656
                                                (cons _%$%hd422169422802%_
                                                      _%$%id422163422781%_)))
                                           (declare (not safe))
                                           (_%$%loop422159422776%_
                                            _%$%lp-tl422162422788%_
                                            __tmp429656))
                                         (_%__kont427542427543%_))))
                                 (_%__kont427542427543%_))
                             (_%__kont427542427543%_))
                         (_%__kont427542427543%_))))
                 (_%__kont427542427543%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%id422164422807%_
                                                        (reverse _%$%id422163422781%_)))
                                                   (_%__kont427524427525%_
                                                    _%$%id422164422807%_
                                                    _%$%hd422154422766%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop422159422776%_
                                      _%$%target422156422771%_
                                      '())))))
                              (_%__match427581427582%_
                               (lambda (_%$%e422144422739%_
                                        _%$%hd422145422742%_
                                        _%$%tl422146422744%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#call
                                        _%$%hd422145422742%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl422146422744%_))
                                         (let ((_%$%e422147422747%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl422146422744%_))))
                                           (let ((_%$%tl422149422752%_
                                                  (##cdr _%$%e422147422747%_))
                                                 (_%$%hd422148422750%_
                                                  (##car _%$%e422147422747%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd422148422750%_))
                                                 (let ((_%$%e422150422755%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd422148422750%_))))
                                                   (let ((_%$%tl422152422760%_
                                                          (##cdr _%$%e422150422755%_))
                                                         (_%$%hd422151422758%_
                                                          (##car _%$%e422150422755%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#identifier?
                                                            _%$%hd422151422758%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-eq?
                                                                '%#ref
                                                                _%$%hd422151422758%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl422152422760%_))
                         (let ((_%$%e422153422763%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl422152422760%_))))
                           (let ((_%$%tl422155422768%_
                                  (##cdr _%$%e422153422763%_))
                                 (_%$%hd422154422766%_
                                  (##car _%$%e422153422763%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl422155422768%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair/null?
                                        _%$%tl422149422752%_))
                                     (let ((_%__splice427526427527%_
                                            (let ()
                                              (##fast-call
                                               gx#syntax-split-splice->vector
                                               _%$%tl422149422752%_
                                               '0))))
                                       (let ((_%$%tl422158422773%_
                                              (##vector-ref
                                               _%__splice427526427527%_
                                               '1))
                                             (_%$%target422156422771%_
                                              (##vector-ref
                                               _%__splice427526427527%_
                                               '0)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl422158422773%_))
                                             (_%__match427615427616%_
                                              _%$%e422144422739%_
                                              _%$%hd422145422742%_
                                              _%$%tl422146422744%_
                                              _%$%e422147422747%_
                                              _%$%hd422148422750%_
                                              _%$%tl422149422752%_
                                              _%$%e422150422755%_
                                              _%$%hd422151422758%_
                                              _%$%tl422152422760%_
                                              _%$%e422153422763%_
                                              _%$%hd422154422766%_
                                              _%$%tl422155422768%_
                                              _%__splice427526427527%_
                                              _%$%target422156422771%_
                                              _%$%tl422158422773%_)
                                             (_%__kont427542427543%_))))
                                     (_%__kont427542427543%_))
                                 (_%__kont427542427543%_))))
                         (_%__kont427542427543%_))
                     (_%__kont427542427543%_))
                 (_%__kont427542427543%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont427542427543%_))))
                                         (_%__kont427542427543%_))
                                     (_%__match427623427624%_
                                      _%$%e422144422739%_
                                      _%$%hd422145422742%_
                                      _%$%tl422146422744%_)))))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair?
                                _%__stx427520427521%_))
                             (let ((_%$%e422130422848%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%__stx427520427521%_))))
                               (let ((_%$%tl422132422853%_
                                      (##cdr _%$%e422130422848%_))
                                     (_%$%hd422131422851%_
                                      (##car _%$%e422130422848%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd422131422851%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#if
                                            _%$%hd422131422851%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl422132422853%_))
                                             (let ((_%$%e422133422856%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl422132422853%_))))
                                               (let ((_%$%tl422135422861%_
                                                      (##cdr _%$%e422133422856%_))
                                                     (_%$%hd422134422859%_
                                                      (##car _%$%e422133422856%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl422135422861%_))
                                                     (let ((_%$%e422136422864%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl422135422861%_))))
                                                       (let ((_%$%tl422138422869%_
                                                              (##cdr _%$%e422136422864%_))
                                                             (_%$%hd422137422867%_
                                                              (##car _%$%e422136422864%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl422138422869%_))
                                                             (let ((_%$%e422139422872%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl422138422869%_))))
                       (let ((_%$%tl422141422877%_ (##cdr _%$%e422139422872%_))
                             (_%$%hd422140422875%_
                              (##car _%$%e422139422872%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl422141422877%_))
                             (_%__kont427522427523%_
                              _%$%hd422140422875%_
                              _%$%hd422137422867%_
                              _%$%hd422134422859%_)
                             (_%__kont427542427543%_))))
                     (_%__kont427542427543%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont427542427543%_))))
                                             (_%__kont427542427543%_))
                                         (_%__match427581427582%_
                                          _%$%e422130422848%_
                                          _%$%hd422131422851%_
                                          _%$%tl422132422853%_))
                                     (_%__kont427542427543%_))))
                             (_%__kont427542427543%_)))))))
                (_%optimize-t__426465426466%_
                 (lambda (_%expr422101%_ _%test422102%_ _%continue422103%_)
                   (let ((__tmp429658 (cons (cons _%test422102%_ '#t) '()))
                         (__tmp429657
                          (lambda () (_%continue422103%_ _%expr422101%_))))
                     (declare (not safe))
                     (_%do-assert419037%_ __tmp429658 __tmp429657))))
                (_%optimize-t__0__426467426468%_
                 (lambda (_%expr422109%_ _%test422110%_)
                   (let ((_%continue422112%_ _%optimize-e419048%_))
                     (declare (not safe))
                     (_%optimize-t__426465426466%_
                      _%expr422109%_
                      _%test422110%_
                      _%continue422112%_))))
                (_%optimize-t419049%_
                 (lambda (_g429659_
                          _g429660_
                          #!optional
                          (_g429661_ '#!missing-argument))
                   (cond ((##eq? _g429661_ '#!missing-argument)
                          ((lambda (_%expr422109%_ _%test422110%_)
                             (let ()
                               (declare (not safe))
                               (_%optimize-t__0__426467426468%_
                                _%expr422109%_
                                _%test422110%_)))
                           _g429659_
                           _g429660_))
                         (else
                          ((lambda (_%expr422114%_
                                    _%test422115%_
                                    _%continue422116%_)
                             (let ()
                               (declare (not safe))
                               (_%optimize-t__426465426466%_
                                _%expr422114%_
                                _%test422115%_
                                _%continue422116%_)))
                           _g429659_
                           _g429660_
                           _g429661_)))))
                (_%optimize-f__426469426470%_
                 (lambda (_%expr421199%_ _%test421200%_)
                   (let ((__tmp429679
                          (if _%test421200%_
                              (cons (cons _%test421200%_ '#f) '())
                              '()))
                         (__tmp429662
                          (lambda ()
                            (let* ((_%__stx427770427771%_ _%expr421199%_)
                                   (_%$%g421208421381%_
                                    (lambda ()
                                      (let ()
                                        (declare (not safe))
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%__stx427770427771%_)))))
                              (let ((_%__kont427772427773%_
                                     (lambda (_%$%g421210421955%_
                                              _%$%g421211421956%_)
                                       (let ((_%$e421976%_
                                              (let ()
                                                (declare (not safe))
                                                (_%lookup-block419056%_
                                                 _%$%g421211421956%_))))
                                         (if _%$e421976%_
                                             (let ((_%block421979%_
                                                    _%$e421976%_))
                                               (if (let ()
                                                     (declare (not safe))
                                                     (_%nonlinear-block?419058%_
                                                      _%block421979%_))
                                                   _%expr421199%_
                                                   (let* ((_%inline421988%_
                                                           (let ((__tmp429663
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ((__tmp429664
                                 (lambda (_%$%g421980421983%_
                                          _%$%g421981421985%_)
                                   (cons _%$%g421980421983%_
                                         _%$%g421981421985%_))))
                            (##fast-call
                             foldr__0
                             __tmp429664
                             '()
                             _%$%g421210421955%_))))
                     (declare (not safe))
                     (_%inline-block419057%_ _%block421979%_ __tmp429663)))
                  (_%__stx427732427733%_ _%inline421988%_)
                  (_%$%g421991422012%_
                   (lambda ()
                     (let ()
                       (declare (not safe))
                       (gx#raise-syntax-error
                        '#f
                        '"Bad syntax; invalid match target"
                        _%__stx427732427733%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ((_%__kont427734427735%_
                                                            (lambda (_%$%g421993422056%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g421994422057%_
                             _%$%g421995422058%_)
                      (let ((_%$e422080%_
                             (let ()
                               (declare (not safe))
                               (_%assert-e419051%_ _%$%g421995422058%_))))
                        (if (eq? '#t _%$e422080%_)
                            (if _%prefix-only?419034%_
                                (let ()
                                  (declare (not safe))
                                  (_%optimize-f__0__426471426472%_
                                   _%$%g421994422057%_))
                                (let ()
                                  (declare (not safe))
                                  (_%optimize-e419048%_ _%$%g421994422057%_)))
                            (if (eq? '#f _%$e422080%_)
                                (let ()
                                  (declare (not safe))
                                  (_%optimize-f__0__426471426472%_
                                   _%$%g421993422056%_))
                                _%expr421199%_)))))
                   (_%__kont427736427737%_
                    (lambda ()
                      (let ()
                        (declare (not safe))
                        (_%optimize-f__0__426471426472%_ _%inline421988%_)))))
               (if (let () (##fast-call gx#stx-pair? _%__stx427732427733%_))
                   (let ((_%$%e421996422024%_
                          (let ()
                            (##fast-call gx#stx-e _%__stx427732427733%_))))
                     (let ((_%$%tl421998422029%_ (##cdr _%$%e421996422024%_))
                           (_%$%hd421997422027%_ (##car _%$%e421996422024%_)))
                       (if (let ()
                             (##fast-call gx#identifier? _%$%hd421997422027%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-eq?
                                  '%#if
                                  _%$%hd421997422027%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%tl421998422029%_))
                                   (let ((_%$%e421999422032%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%tl421998422029%_))))
                                     (let ((_%$%tl422001422037%_
                                            (##cdr _%$%e421999422032%_))
                                           (_%$%hd422000422035%_
                                            (##car _%$%e421999422032%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%tl422001422037%_))
                                           (let ((_%$%e422002422040%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%tl422001422037%_))))
                                             (let ((_%$%tl422004422045%_
                                                    (##cdr _%$%e422002422040%_))
                                                   (_%$%hd422003422043%_
                                                    (##car _%$%e422002422040%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl422004422045%_))
                                                   (let ((_%$%e422005422048%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl422004422045%_))))
                                                     (let ((_%$%tl422007422053%_
                                                            (##cdr _%$%e422005422048%_))
                                                           (_%$%hd422006422051%_
                                                            (##car _%$%e422005422048%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl422007422053%_))
                                                           (_%__kont427734427735%_
                                                            _%$%hd422006422051%_
                                                            _%$%hd422003422043%_
                                                            _%$%hd422000422035%_)
                                                           (_%__kont427736427737%_))))
                                                   (_%__kont427736427737%_))))
                                           (_%__kont427736427737%_))))
                                   (_%__kont427736427737%_))
                               (_%__kont427736427737%_))
                           (_%__kont427736427737%_))))
                   (_%__kont427736427737%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             _%expr421199%_))))
                                    (_%__kont427776427777%_
                                     (lambda (_%$%g421239421855%_
                                              _%$%g421240421856%_
                                              _%$%g421241421857%_)
                                       (let ((_%$e421874%_
                                              (let ()
                                                (declare (not safe))
                                                (_%assert-e419051%_
                                                 _%$%g421241421857%_))))
                                         (if (eq? '#t _%$e421874%_)
                                             (if _%prefix-only?419034%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%optimize-f__0__426471426472%_
                                                    _%$%g421240421856%_))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%optimize-e419048%_
                                                    _%$%g421240421856%_)))
                                             (if (eq? '#f _%$e421874%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%optimize-f__0__426471426472%_
                                                    _%$%g421239421855%_))
                                                 (let ((_%K421877%_
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%optimize-t__426465426466%_
                                                           _%$%g421240421856%_
                                                           _%$%g421241421857%_
                                                           _%optimize-f419050%_)))
                                                       (_%E421878%_
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%optimize-f__426469426470%_
                                                           _%$%g421239421855%_
                                                           _%$%g421241421857%_))))
                                                   (if (equal? (gxc#apply-generate-runtime-repr
                                                                _%K421877%_)
                                                               (gxc#apply-generate-runtime-repr
                                                                _%E421878%_))
                                                       _%K421877%_
                                                       (cons '%#if
                                                             (cons _%$%g421241421857%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%K421877%_ (cons _%E421878%_ '())))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (_%__kont427778427779%_
                                     (lambda (_%$%g421254421785%_
                                              _%$%g421255421786%_
                                              _%$%g421256421787%_)
                                       (let ((_%body421806%_
                                              (let ()
                                                (declare (not safe))
                                                (_%optimize-f__0__426471426472%_
                                                 _%$%g421254421785%_))))
                                         (cons '%#let-values
                                               (cons (begin
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#syntax-check-splice-targets
                                                          _%$%g421255421786%_
                                                          _%$%g421256421787%_))
                                                       (let ((__tmp429665
                                                              (lambda (_%$%g421807421811%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g421808421813%_
                               _%$%g421809421815%_)
                        (cons (cons (cons _%$%g421808421813%_ '())
                                    (cons (cons (let ()
                                                  (##fast-call
                                                   gx#datum->syntax__0
                                                   '#f
                                                   '%#ref))
                                                (cons _%$%g421807421811%_ '()))
                                          '()))
                              _%$%g421809421815%_))))
                 (##fast-call
                  foldr__1
                  __tmp429665
                  '()
                  _%$%g421255421786%_
                  _%$%g421256421787%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%body421806%_
                                                           '()))))))
                                    (_%__kont427782427783%_
                                     (lambda (_%$%g421292421657%_
                                              _%$%g421293421658%_
                                              _%$%g421294421659%_)
                                       (let ((__tmp429666
                                              (map cons
                                                   (let ((__tmp429667
                                                          (lambda (_%$%g421677421680%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g421678421682%_)
                    (cons _%$%g421677421680%_ _%$%g421678421682%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      foldr__0
                                                      __tmp429667
                                                      '()
                                                      _%$%g421294421659%_))
                                                   (let ((__tmp429668
                                                          (lambda (_%$%g421684421687%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g421685421689%_)
                    (cons _%$%g421684421687%_ _%$%g421685421689%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      foldr__0
                                                      __tmp429668
                                                      '()
                                                      _%$%g421293421658%_)))))
                                         (declare (not safe))
                                         (_%bind-e__426473426474%_
                                          __tmp429666
                                          _%$%g421292421657%_
                                          _%optimize-f419050%_))))
                                    (_%__kont427786427787%_
                                     (lambda (_%$%g421324421517%_
                                              _%$%g421325421518%_
                                              _%$%g421326421519%_
                                              _%$%g421327421520%_
                                              _%$%g421328421521%_)
                                       (let ((__tmp429669
                                              (lambda ()
                                                (let ((_%expr421564%_
                                                       (let ()
                                                         (declare (not safe))
                                                         (_%optimize-f__0__426471426472%_
                                                          _%$%g421326421519%_))))
                                                  (cons '%#letrec-values
                                                        (cons (cons (cons (cons _%$%g421328421521%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                        '())
                                  (cons (cons '%#lambda
                                              (cons (let ((__tmp429670
                                                           (lambda (_%$%g421565421568%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%g421566421570%_)
                     (cons _%$%g421565421568%_ _%$%g421566421570%_))))
              (##fast-call foldr__0 __tmp429670 '() _%$%g421327421520%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons _%expr421564%_ '())))
                                        '()))
                            (let ((__tmp429671
                                   (lambda (_%$%g421572421575%_
                                            _%$%g421573421577%_)
                                     (cons _%$%g421572421575%_
                                           _%$%g421573421577%_))))
                              (##fast-call
                               foldr__0
                               __tmp429671
                               '()
                               _%$%g421325421518%_)))
                      (cons _%$%g421324421517%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (declare (not safe))
                                         (_%do-splice!419047%_ __tmp429669))))
                                    (_%__kont427792427793%_
                                     (lambda () _%expr421199%_)))
                                (let* ((_%__match427979427980%_
                                        (lambda (_%$%e421329421393%_
                                                 _%$%hd421330421396%_
                                                 _%$%tl421331421398%_
                                                 _%$%e421332421401%_
                                                 _%$%hd421333421404%_
                                                 _%$%tl421334421406%_
                                                 _%$%e421335421409%_
                                                 _%$%hd421336421412%_
                                                 _%$%tl421337421414%_
                                                 _%$%e421338421417%_
                                                 _%$%hd421339421420%_
                                                 _%$%tl421340421422%_
                                                 _%$%e421341421425%_
                                                 _%$%hd421342421428%_
                                                 _%$%tl421343421430%_
                                                 _%$%e421344421433%_
                                                 _%$%hd421345421436%_
                                                 _%$%tl421346421438%_
                                                 _%$%e421347421441%_
                                                 _%$%hd421348421444%_
                                                 _%$%tl421349421446%_
                                                 _%$%e421350421449%_
                                                 _%$%hd421351421452%_
                                                 _%$%tl421352421454%_
                                                 _%__splice427788427789%_
                                                 _%$%target421353421457%_
                                                 _%$%tl421355421459%_)
                                          (letrec ((_%$%loop421356421462%_
                                                    (lambda (_%$%hd421354421465%_
                                                             _%$%id421360421467%_)
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd421354421465%_))
                                                          (let ((_%$%e421357421469%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd421354421465%_))))
                    (let ((_%$%lp-tl421359421474%_ (##cdr _%$%e421357421469%_))
                          (_%$%lp-hd421358421472%_
                           (##car _%$%e421357421469%_)))
                      (let ((__tmp429672
                             (cons _%$%lp-hd421358421472%_
                                   _%$%id421360421467%_)))
                        (declare (not safe))
                        (_%$%loop421356421462%_
                         _%$%lp-tl421359421474%_
                         __tmp429672))))
                  (let ((_%$%id421361421477%_ (reverse _%$%id421360421467%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl421352421454%_))
                        (let ((_%$%e421362421479%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl421352421454%_))))
                          (let ((_%$%tl421364421484%_
                                 (##cdr _%$%e421362421479%_))
                                (_%$%hd421363421482%_
                                 (##car _%$%e421362421479%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl421364421484%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl421346421438%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair/null?
                                           _%$%tl421337421414%_))
                                        (let ((_%__splice427790427791%_
                                               (let ()
                                                 (##fast-call
                                                  gx#syntax-split-splice->vector
                                                  _%$%tl421337421414%_
                                                  '0))))
                                          (let ((_%$%tl421367421489%_
                                                 (##vector-ref
                                                  _%__splice427790427791%_
                                                  '1))
                                                (_%$%target421365421487%_
                                                 (##vector-ref
                                                  _%__splice427790427791%_
                                                  '0)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl421367421489%_))
                                                (letrec ((_%$%loop421368421492%_
                                                          (lambda (_%$%hd421366421495%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%bind421372421497%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd421366421495%_))
                        (let ((_%$%e421369421499%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd421366421495%_))))
                          (let ((_%$%lp-tl421371421504%_
                                 (##cdr _%$%e421369421499%_))
                                (_%$%lp-hd421370421502%_
                                 (##car _%$%e421369421499%_)))
                            (let ((__tmp429673
                                   (cons _%$%lp-hd421370421502%_
                                         _%$%bind421372421497%_)))
                              (declare (not safe))
                              (_%$%loop421368421492%_
                               _%$%lp-tl421371421504%_
                               __tmp429673))))
                        (let ((_%$%bind421373421507%_
                               (reverse _%$%bind421372421497%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl421334421406%_))
                              (let ((_%$%e421374421509%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl421334421406%_))))
                                (let ((_%$%tl421376421514%_
                                       (##cdr _%$%e421374421509%_))
                                      (_%$%hd421375421512%_
                                       (##car _%$%e421374421509%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl421376421514%_))
                                      (_%__kont427786427787%_
                                       _%$%hd421375421512%_
                                       _%$%bind421373421507%_
                                       _%$%hd421363421482%_
                                       _%$%id421361421477%_
                                       _%$%hd421342421428%_)
                                      (_%__kont427792427793%_))))
                              (_%__kont427792427793%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop421368421492%_
                                                     _%$%target421365421487%_
                                                     '())))
                                                (_%__kont427792427793%_))))
                                        (_%__kont427792427793%_))
                                    (_%__kont427792427793%_))
                                (_%__kont427792427793%_))))
                        (_%__kont427792427793%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%loop421356421462%_
                                               _%$%target421353421457%_
                                               '())))))
                                       (_%__match427921427922%_
                                        (lambda (_%$%e421329421393%_
                                                 _%$%hd421330421396%_
                                                 _%$%tl421331421398%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#letrec-values
                                                 _%$%hd421330421396%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl421331421398%_))
                                                  (let ((_%$%e421332421401%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl421331421398%_))))
                                                    (let ((_%$%tl421334421406%_
                                                           (##cdr _%$%e421332421401%_))
                                                          (_%$%hd421333421404%_
                                                           (##car _%$%e421332421401%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd421333421404%_))
                                                          (let ((_%$%e421335421409%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd421333421404%_))))
                    (let ((_%$%tl421337421414%_ (##cdr _%$%e421335421409%_))
                          (_%$%hd421336421412%_ (##car _%$%e421335421409%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%hd421336421412%_))
                          (let ((_%$%e421338421417%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%hd421336421412%_))))
                            (let ((_%$%tl421340421422%_
                                   (##cdr _%$%e421338421417%_))
                                  (_%$%hd421339421420%_
                                   (##car _%$%e421338421417%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd421339421420%_))
                                  (let ((_%$%e421341421425%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd421339421420%_))))
                                    (let ((_%$%tl421343421430%_
                                           (##cdr _%$%e421341421425%_))
                                          (_%$%hd421342421428%_
                                           (##car _%$%e421341421425%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-null?
                                             _%$%tl421343421430%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl421340421422%_))
                                              (let ((_%$%e421344421433%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl421340421422%_))))
                                                (let ((_%$%tl421346421438%_
                                                       (##cdr _%$%e421344421433%_))
                                                      (_%$%hd421345421436%_
                                                       (##car _%$%e421344421433%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd421345421436%_))
                                                      (let ((_%$%e421347421441%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd421345421436%_))))
                                                        (let ((_%$%tl421349421446%_
                                                               (##cdr _%$%e421347421441%_))
                                                              (_%$%hd421348421444%_
                                                               (##car _%$%e421347421441%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#identifier?
                         _%$%hd421348421444%_))
                      (if (let ()
                            (##fast-call
                             gx#stx-eq?
                             '%#lambda
                             _%$%hd421348421444%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl421349421446%_))
                              (let ((_%$%e421350421449%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl421349421446%_))))
                                (let ((_%$%tl421352421454%_
                                       (##cdr _%$%e421350421449%_))
                                      (_%$%hd421351421452%_
                                       (##car _%$%e421350421449%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair/null?
                                         _%$%hd421351421452%_))
                                      (let ((_%__splice427788427789%_
                                             (let ()
                                               (##fast-call
                                                gx#syntax-split-splice->vector
                                                _%$%hd421351421452%_
                                                '0))))
                                        (let ((_%$%tl421355421459%_
                                               (##vector-ref
                                                _%__splice427788427789%_
                                                '1))
                                              (_%$%target421353421457%_
                                               (##vector-ref
                                                _%__splice427788427789%_
                                                '0)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl421355421459%_))
                                              (_%__match427979427980%_
                                               _%$%e421329421393%_
                                               _%$%hd421330421396%_
                                               _%$%tl421331421398%_
                                               _%$%e421332421401%_
                                               _%$%hd421333421404%_
                                               _%$%tl421334421406%_
                                               _%$%e421335421409%_
                                               _%$%hd421336421412%_
                                               _%$%tl421337421414%_
                                               _%$%e421338421417%_
                                               _%$%hd421339421420%_
                                               _%$%tl421340421422%_
                                               _%$%e421341421425%_
                                               _%$%hd421342421428%_
                                               _%$%tl421343421430%_
                                               _%$%e421344421433%_
                                               _%$%hd421345421436%_
                                               _%$%tl421346421438%_
                                               _%$%e421347421441%_
                                               _%$%hd421348421444%_
                                               _%$%tl421349421446%_
                                               _%$%e421350421449%_
                                               _%$%hd421351421452%_
                                               _%$%tl421352421454%_
                                               _%__splice427788427789%_
                                               _%$%target421353421457%_
                                               _%$%tl421355421459%_)
                                              (_%__kont427792427793%_))))
                                      (_%__kont427792427793%_))))
                              (_%__kont427792427793%_))
                          (_%__kont427792427793%_))
                      (_%__kont427792427793%_))))
              (_%__kont427792427793%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont427792427793%_))
                                          (_%__kont427792427793%_))))
                                  (_%__kont427792427793%_))))
                          (_%__kont427792427793%_))))
                  (_%__kont427792427793%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont427792427793%_))
                                              (_%__kont427792427793%_))))
                                       (_%__match427913427914%_
                                        (lambda (_%$%e421295421585%_
                                                 _%$%hd421296421588%_
                                                 _%$%tl421297421590%_
                                                 _%$%e421298421593%_
                                                 _%$%hd421299421596%_
                                                 _%$%tl421300421598%_
                                                 _%__splice427784427785%_
                                                 _%$%target421301421601%_
                                                 _%$%tl421303421603%_)
                                          (letrec ((_%$%loop421304421606%_
                                                    (lambda (_%$%hd421302421609%_
                                                             _%$%expr421308421611%_
                                                             _%$%id421309421612%_)
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd421302421609%_))
                                                          (let ((_%$%e421305421614%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd421302421609%_))))
                    (let ((_%$%lp-tl421307421619%_ (##cdr _%$%e421305421614%_))
                          (_%$%lp-hd421306421617%_
                           (##car _%$%e421305421614%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%lp-hd421306421617%_))
                          (let ((_%$%e421312421622%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%lp-hd421306421617%_))))
                            (let ((_%$%tl421314421627%_
                                   (##cdr _%$%e421312421622%_))
                                  (_%$%hd421313421625%_
                                   (##car _%$%e421312421622%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd421313421625%_))
                                  (let ((_%$%e421315421630%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd421313421625%_))))
                                    (let ((_%$%tl421317421635%_
                                           (##cdr _%$%e421315421630%_))
                                          (_%$%hd421316421633%_
                                           (##car _%$%e421315421630%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-null?
                                             _%$%tl421317421635%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl421314421627%_))
                                              (let ((_%$%e421318421638%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl421314421627%_))))
                                                (let ((_%$%tl421320421643%_
                                                       (##cdr _%$%e421318421638%_))
                                                      (_%$%hd421319421641%_
                                                       (##car _%$%e421318421638%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl421320421643%_))
                                                      (let ((__tmp429675
                                                             (cons _%$%hd421319421641%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%expr421308421611%_))
                    (__tmp429674
                     (cons _%$%hd421316421633%_ _%$%id421309421612%_)))
                (declare (not safe))
                (_%$%loop421304421606%_
                 _%$%lp-tl421307421619%_
                 __tmp429675
                 __tmp429674))
              (_%__kont427792427793%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont427792427793%_))
                                          (_%__kont427792427793%_))))
                                  (_%__kont427792427793%_))))
                          (_%__kont427792427793%_))))
                  (let ((_%$%id421311421647%_ (reverse _%$%id421309421612%_))
                        (_%$%expr421310421646%_
                         (reverse _%$%expr421308421611%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl421300421598%_))
                        (let ((_%$%e421321421649%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl421300421598%_))))
                          (let ((_%$%tl421323421654%_
                                 (##cdr _%$%e421321421649%_))
                                (_%$%hd421322421652%_
                                 (##car _%$%e421321421649%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl421323421654%_))
                                (_%__kont427782427783%_
                                 _%$%hd421322421652%_
                                 _%$%expr421310421646%_
                                 _%$%id421311421647%_)
                                (_%__kont427792427793%_))))
                        (_%__kont427792427793%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%loop421304421606%_
                                               _%$%target421301421601%_
                                               '()
                                               '())))))
                                       (_%__match427889427890%_
                                        (lambda (_%$%e421257421697%_
                                                 _%$%hd421258421700%_
                                                 _%$%tl421259421702%_
                                                 _%$%e421260421705%_
                                                 _%$%hd421261421708%_
                                                 _%$%tl421262421710%_
                                                 _%__splice427780427781%_
                                                 _%$%target421263421713%_
                                                 _%$%tl421265421715%_)
                                          (letrec ((_%$%loop421266421718%_
                                                    (lambda (_%$%hd421264421721%_
                                                             _%$%xid421270421723%_
                                                             _%$%id421271421724%_)
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd421264421721%_))
                                                          (let ((_%$%e421267421726%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd421264421721%_))))
                    (let ((_%$%lp-tl421269421731%_ (##cdr _%$%e421267421726%_))
                          (_%$%lp-hd421268421729%_
                           (##car _%$%e421267421726%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%lp-hd421268421729%_))
                          (let ((_%$%e421274421734%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%lp-hd421268421729%_))))
                            (let ((_%$%tl421276421739%_
                                   (##cdr _%$%e421274421734%_))
                                  (_%$%hd421275421737%_
                                   (##car _%$%e421274421734%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd421275421737%_))
                                  (let ((_%$%e421277421742%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd421275421737%_))))
                                    (let ((_%$%tl421279421747%_
                                           (##cdr _%$%e421277421742%_))
                                          (_%$%hd421278421745%_
                                           (##car _%$%e421277421742%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-null?
                                             _%$%tl421279421747%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl421276421739%_))
                                              (let ((_%$%e421280421750%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl421276421739%_))))
                                                (let ((_%$%tl421282421755%_
                                                       (##cdr _%$%e421280421750%_))
                                                      (_%$%hd421281421753%_
                                                       (##car _%$%e421280421750%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd421281421753%_))
                                                      (let ((_%$%e421283421758%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd421281421753%_))))
                                                        (let ((_%$%tl421285421763%_
                                                               (##cdr _%$%e421283421758%_))
                                                              (_%$%hd421284421761%_
                                                               (##car _%$%e421283421758%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#identifier?
                         _%$%hd421284421761%_))
                      (if (let ()
                            (##fast-call
                             gx#stx-eq?
                             '%#ref
                             _%$%hd421284421761%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl421285421763%_))
                              (let ((_%$%e421286421766%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl421285421763%_))))
                                (let ((_%$%tl421288421771%_
                                       (##cdr _%$%e421286421766%_))
                                      (_%$%hd421287421769%_
                                       (##car _%$%e421286421766%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl421288421771%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-null?
                                             _%$%tl421282421755%_))
                                          (let ((__tmp429677
                                                 (cons _%$%hd421287421769%_
                                                       _%$%xid421270421723%_))
                                                (__tmp429676
                                                 (cons _%$%hd421278421745%_
                                                       _%$%id421271421724%_)))
                                            (declare (not safe))
                                            (_%$%loop421266421718%_
                                             _%$%lp-tl421269421731%_
                                             __tmp429677
                                             __tmp429676))
                                          (_%__match427913427914%_
                                           _%$%e421257421697%_
                                           _%$%hd421258421700%_
                                           _%$%tl421259421702%_
                                           _%$%e421260421705%_
                                           _%$%hd421261421708%_
                                           _%$%tl421262421710%_
                                           _%__splice427780427781%_
                                           _%$%target421263421713%_
                                           _%$%tl421265421715%_))
                                      (_%__match427913427914%_
                                       _%$%e421257421697%_
                                       _%$%hd421258421700%_
                                       _%$%tl421259421702%_
                                       _%$%e421260421705%_
                                       _%$%hd421261421708%_
                                       _%$%tl421262421710%_
                                       _%__splice427780427781%_
                                       _%$%target421263421713%_
                                       _%$%tl421265421715%_))))
                              (_%__match427913427914%_
                               _%$%e421257421697%_
                               _%$%hd421258421700%_
                               _%$%tl421259421702%_
                               _%$%e421260421705%_
                               _%$%hd421261421708%_
                               _%$%tl421262421710%_
                               _%__splice427780427781%_
                               _%$%target421263421713%_
                               _%$%tl421265421715%_))
                          (_%__match427913427914%_
                           _%$%e421257421697%_
                           _%$%hd421258421700%_
                           _%$%tl421259421702%_
                           _%$%e421260421705%_
                           _%$%hd421261421708%_
                           _%$%tl421262421710%_
                           _%__splice427780427781%_
                           _%$%target421263421713%_
                           _%$%tl421265421715%_))
                      (_%__match427913427914%_
                       _%$%e421257421697%_
                       _%$%hd421258421700%_
                       _%$%tl421259421702%_
                       _%$%e421260421705%_
                       _%$%hd421261421708%_
                       _%$%tl421262421710%_
                       _%__splice427780427781%_
                       _%$%target421263421713%_
                       _%$%tl421265421715%_))))
              (_%__match427913427914%_
               _%$%e421257421697%_
               _%$%hd421258421700%_
               _%$%tl421259421702%_
               _%$%e421260421705%_
               _%$%hd421261421708%_
               _%$%tl421262421710%_
               _%__splice427780427781%_
               _%$%target421263421713%_
               _%$%tl421265421715%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__match427913427914%_
                                               _%$%e421257421697%_
                                               _%$%hd421258421700%_
                                               _%$%tl421259421702%_
                                               _%$%e421260421705%_
                                               _%$%hd421261421708%_
                                               _%$%tl421262421710%_
                                               _%__splice427780427781%_
                                               _%$%target421263421713%_
                                               _%$%tl421265421715%_))
                                          (_%__match427913427914%_
                                           _%$%e421257421697%_
                                           _%$%hd421258421700%_
                                           _%$%tl421259421702%_
                                           _%$%e421260421705%_
                                           _%$%hd421261421708%_
                                           _%$%tl421262421710%_
                                           _%__splice427780427781%_
                                           _%$%target421263421713%_
                                           _%$%tl421265421715%_))))
                                  (_%__match427913427914%_
                                   _%$%e421257421697%_
                                   _%$%hd421258421700%_
                                   _%$%tl421259421702%_
                                   _%$%e421260421705%_
                                   _%$%hd421261421708%_
                                   _%$%tl421262421710%_
                                   _%__splice427780427781%_
                                   _%$%target421263421713%_
                                   _%$%tl421265421715%_))))
                          (_%__match427913427914%_
                           _%$%e421257421697%_
                           _%$%hd421258421700%_
                           _%$%tl421259421702%_
                           _%$%e421260421705%_
                           _%$%hd421261421708%_
                           _%$%tl421262421710%_
                           _%__splice427780427781%_
                           _%$%target421263421713%_
                           _%$%tl421265421715%_))))
                  (let ((_%$%id421273421775%_ (reverse _%$%id421271421724%_))
                        (_%$%xid421272421774%_
                         (reverse _%$%xid421270421723%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl421262421710%_))
                        (let ((_%$%e421289421777%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl421262421710%_))))
                          (let ((_%$%tl421291421782%_
                                 (##cdr _%$%e421289421777%_))
                                (_%$%hd421290421780%_
                                 (##car _%$%e421289421777%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl421291421782%_))
                                (_%__kont427778427779%_
                                 _%$%hd421290421780%_
                                 _%$%xid421272421774%_
                                 _%$%id421273421775%_)
                                (_%__match427913427914%_
                                 _%$%e421257421697%_
                                 _%$%hd421258421700%_
                                 _%$%tl421259421702%_
                                 _%$%e421260421705%_
                                 _%$%hd421261421708%_
                                 _%$%tl421262421710%_
                                 _%__splice427780427781%_
                                 _%$%target421263421713%_
                                 _%$%tl421265421715%_))))
                        (_%__match427913427914%_
                         _%$%e421257421697%_
                         _%$%hd421258421700%_
                         _%$%tl421259421702%_
                         _%$%e421260421705%_
                         _%$%hd421261421708%_
                         _%$%tl421262421710%_
                         _%__splice427780427781%_
                         _%$%target421263421713%_
                         _%$%tl421265421715%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%loop421266421718%_
                                               _%$%target421263421713%_
                                               '()
                                               '())))))
                                       (_%__match427873427874%_
                                        (lambda (_%$%e421257421697%_
                                                 _%$%hd421258421700%_
                                                 _%$%tl421259421702%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#let-values
                                                 _%$%hd421258421700%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl421259421702%_))
                                                  (let ((_%$%e421260421705%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl421259421702%_))))
                                                    (let ((_%$%tl421262421710%_
                                                           (##cdr _%$%e421260421705%_))
                                                          (_%$%hd421261421708%_
                                                           (##car _%$%e421260421705%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair/null?
                                                             _%$%hd421261421708%_))
                                                          (let ((_%__splice427780427781%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (##fast-call
                            gx#syntax-split-splice->vector
                            _%$%hd421261421708%_
                            '0))))
                    (let ((_%$%tl421265421715%_
                           (##vector-ref _%__splice427780427781%_ '1))
                          (_%$%target421263421713%_
                           (##vector-ref _%__splice427780427781%_ '0)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl421265421715%_))
                          (_%__match427889427890%_
                           _%$%e421257421697%_
                           _%$%hd421258421700%_
                           _%$%tl421259421702%_
                           _%$%e421260421705%_
                           _%$%hd421261421708%_
                           _%$%tl421262421710%_
                           _%__splice427780427781%_
                           _%$%target421263421713%_
                           _%$%tl421265421715%_)
                          (_%__kont427792427793%_))))
                  (_%__kont427792427793%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont427792427793%_))
                                              (_%__match427921427922%_
                                               _%$%e421257421697%_
                                               _%$%hd421258421700%_
                                               _%$%tl421259421702%_))))
                                       (_%__match427843427844%_
                                        (lambda (_%$%e421242421823%_
                                                 _%$%hd421243421826%_
                                                 _%$%tl421244421828%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#if
                                                 _%$%hd421243421826%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl421244421828%_))
                                                  (let ((_%$%e421245421831%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl421244421828%_))))
                                                    (let ((_%$%tl421247421836%_
                                                           (##cdr _%$%e421245421831%_))
                                                          (_%$%hd421246421834%_
                                                           (##car _%$%e421245421831%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl421247421836%_))
                                                          (let ((_%$%e421248421839%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl421247421836%_))))
                    (let ((_%$%tl421250421844%_ (##cdr _%$%e421248421839%_))
                          (_%$%hd421249421842%_ (##car _%$%e421248421839%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl421250421844%_))
                          (let ((_%$%e421251421847%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl421250421844%_))))
                            (let ((_%$%tl421253421852%_
                                   (##cdr _%$%e421251421847%_))
                                  (_%$%hd421252421850%_
                                   (##car _%$%e421251421847%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl421253421852%_))
                                  (_%__kont427776427777%_
                                   _%$%hd421252421850%_
                                   _%$%hd421249421842%_
                                   _%$%hd421246421834%_)
                                  (_%__kont427792427793%_))))
                          (_%__kont427792427793%_))))
                  (_%__kont427792427793%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont427792427793%_))
                                              (_%__match427873427874%_
                                               _%$%e421242421823%_
                                               _%$%hd421243421826%_
                                               _%$%tl421244421828%_))))
                                       (_%__match427835427836%_
                                        (lambda (_%$%e421212421885%_
                                                 _%$%hd421213421888%_
                                                 _%$%tl421214421890%_
                                                 _%$%e421215421893%_
                                                 _%$%hd421216421896%_
                                                 _%$%tl421217421898%_
                                                 _%$%e421218421901%_
                                                 _%$%hd421219421904%_
                                                 _%$%tl421220421906%_
                                                 _%$%e421221421909%_
                                                 _%$%hd421222421912%_
                                                 _%$%tl421223421914%_
                                                 _%__splice427774427775%_
                                                 _%$%target421224421917%_
                                                 _%$%tl421226421919%_)
                                          (letrec ((_%$%loop421227421922%_
                                                    (lambda (_%$%hd421225421925%_
                                                             _%$%id421231421927%_)
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd421225421925%_))
                                                          (let ((_%$%e421228421929%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd421225421925%_))))
                    (let ((_%$%lp-tl421230421934%_ (##cdr _%$%e421228421929%_))
                          (_%$%lp-hd421229421932%_
                           (##car _%$%e421228421929%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%lp-hd421229421932%_))
                          (let ((_%$%e421233421937%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%lp-hd421229421932%_))))
                            (let ((_%$%tl421235421942%_
                                   (##cdr _%$%e421233421937%_))
                                  (_%$%hd421234421940%_
                                   (##car _%$%e421233421937%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd421234421940%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#ref
                                         _%$%hd421234421940%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl421235421942%_))
                                          (let ((_%$%e421236421945%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl421235421942%_))))
                                            (let ((_%$%tl421238421950%_
                                                   (##cdr _%$%e421236421945%_))
                                                  (_%$%hd421237421948%_
                                                   (##car _%$%e421236421945%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl421238421950%_))
                                                  (let ((__tmp429678
                                                         (cons _%$%hd421237421948%_
                                                               _%$%id421231421927%_)))
                                                    (declare (not safe))
                                                    (_%$%loop421227421922%_
                                                     _%$%lp-tl421230421934%_
                                                     __tmp429678))
                                                  (_%__kont427792427793%_))))
                                          (_%__kont427792427793%_))
                                      (_%__kont427792427793%_))
                                  (_%__kont427792427793%_))))
                          (_%__kont427792427793%_))))
                  (let ((_%$%id421232421953%_ (reverse _%$%id421231421927%_)))
                    (_%__kont427772427773%_
                     _%$%id421232421953%_
                     _%$%hd421222421912%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%loop421227421922%_
                                               _%$%target421224421917%_
                                               '()))))))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%__stx427770427771%_))
                                      (let ((_%$%e421212421885%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%__stx427770427771%_))))
                                        (let ((_%$%tl421214421890%_
                                               (##cdr _%$%e421212421885%_))
                                              (_%$%hd421213421888%_
                                               (##car _%$%e421212421885%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#identifier?
                                                 _%$%hd421213421888%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-eq?
                                                     '%#call
                                                     _%$%hd421213421888%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl421214421890%_))
                                                      (let ((_%$%e421215421893%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl421214421890%_))))
                                                        (let ((_%$%tl421217421898%_
                                                               (##cdr _%$%e421215421893%_))
                                                              (_%$%hd421216421896%_
                                                               (##car _%$%e421215421893%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%hd421216421896%_))
                      (let ((_%$%e421218421901%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd421216421896%_))))
                        (let ((_%$%tl421220421906%_
                               (##cdr _%$%e421218421901%_))
                              (_%$%hd421219421904%_
                               (##car _%$%e421218421901%_)))
                          (if (let ()
                                (##fast-call
                                 gx#identifier?
                                 _%$%hd421219421904%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-eq?
                                     '%#ref
                                     _%$%hd421219421904%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl421220421906%_))
                                      (let ((_%$%e421221421909%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl421220421906%_))))
                                        (let ((_%$%tl421223421914%_
                                               (##cdr _%$%e421221421909%_))
                                              (_%$%hd421222421912%_
                                               (##car _%$%e421221421909%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl421223421914%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair/null?
                                                     _%$%tl421217421898%_))
                                                  (let ((_%__splice427774427775%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#syntax-split-splice->vector
                                                            _%$%tl421217421898%_
                                                            '0))))
                                                    (let ((_%$%tl421226421919%_
                                                           (##vector-ref
                                                            _%__splice427774427775%_
                                                            '1))
                                                          (_%$%target421224421917%_
                                                           (##vector-ref
                                                            _%__splice427774427775%_
                                                            '0)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl421226421919%_))
                                                          (_%__match427835427836%_
                                                           _%$%e421212421885%_
                                                           _%$%hd421213421888%_
                                                           _%$%tl421214421890%_
                                                           _%$%e421215421893%_
                                                           _%$%hd421216421896%_
                                                           _%$%tl421217421898%_
                                                           _%$%e421218421901%_
                                                           _%$%hd421219421904%_
                                                           _%$%tl421220421906%_
                                                           _%$%e421221421909%_
                                                           _%$%hd421222421912%_
                                                           _%$%tl421223421914%_
                                                           _%__splice427774427775%_
                                                           _%$%target421224421917%_
                                                           _%$%tl421226421919%_)
                                                          (_%__kont427792427793%_))))
                                                  (_%__kont427792427793%_))
                                              (_%__kont427792427793%_))))
                                      (_%__kont427792427793%_))
                                  (_%__kont427792427793%_))
                              (_%__kont427792427793%_))))
                      (_%__kont427792427793%_))))
              (_%__kont427792427793%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__match427843427844%_
                                                   _%$%e421212421885%_
                                                   _%$%hd421213421888%_
                                                   _%$%tl421214421890%_))
                                              (_%__kont427792427793%_))))
                                      (_%__kont427792427793%_))))))))
                     (declare (not safe))
                     (_%do-assert419037%_ __tmp429679 __tmp429662))))
                (_%optimize-f__0__426471426472%_
                 (lambda (_%expr422093%_)
                   (let ((_%test422095%_ '#f))
                     (declare (not safe))
                     (_%optimize-f__426469426470%_
                      _%expr422093%_
                      _%test422095%_))))
                (_%optimize-f419050%_
                 (lambda (_g429680_ #!optional (_g429681_ '#!missing-argument))
                   (cond ((##eq? _g429681_ '#!missing-argument)
                          ((lambda (_%expr422093%_)
                             (let ()
                               (declare (not safe))
                               (_%optimize-f__0__426471426472%_
                                _%expr422093%_)))
                           _g429680_))
                         (else
                          ((lambda (_%expr422097%_ _%test422098%_)
                             (let ()
                               (declare (not safe))
                               (_%optimize-f__426469426470%_
                                _%expr422097%_
                                _%test422098%_)))
                           _g429680_
                           _g429681_)))))
                (_%assert-e419051%_
                 (lambda (_%expr420136%_)
                   (let* ((_%sexpr420138%_
                           (gxc#apply-generate-runtime-repr _%expr420136%_))
                          (_%$e420140%_
                           (assoc _%sexpr420138%_ _%env-assert419031%_)))
                     (if _%$e420140%_
                         (##cdr _%$e420140%_)
                         (let _%assert420144%_ ((_%expr420146%_
                                                 _%expr420136%_))
                           (let* ((_%__stx428076428077%_ _%expr420146%_)
                                  (_%$%g420154420333%_
                                   (lambda ()
                                     (let ()
                                       (declare (not safe))
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%__stx428076428077%_)))))
                             (let ((_%__kont428078428079%_
                                    (lambda (_%$%g420156421166%_
                                             _%$%g420157421167%_)
                                      (let ((_%$e421189%_
                                             (let ()
                                               (declare (not safe))
                                               (_%predicate-type419038%_
                                                _%$%g420157421167%_))))
                                        (if _%$e421189%_
                                            (let ((_%t421192%_ _%$e421189%_))
                                              (declare (not safe))
                                              (_%assert-type419052%_
                                               _%$%g420156421166%_
                                               _%t421192%_))
                                            '#!void))))
                                   (_%__kont428080428081%_
                                    (lambda (_%$%g420179420858%_
                                             _%$%g420180420859%_
                                             _%$%g420181420860%_)
                                      (let ((_%$e420885%_
                                             (let ()
                                               (##fast-call
                                                gxc#identifier-symbol
                                                _%$%g420181420860%_))))
                                        (if (or (eq? '##fx= _%$e420885%_)
                                                (eq? 'fx= _%$e420885%_))
                                            (let* ((_%__stx427982427983%_
                                                    _%$%g420180420859%_)
                                                   (_%$%g420892420921%_
                                                    (lambda ()
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%__stx427982427983%_)))))
                                              (let ((_%__kont427984427985%_
                                                     (lambda (_%$%g420894420989%_
                                                              _%$%g420895420990%_)
                                                       (let ((_%$e421015%_
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (_%countf-symbol419040%_ _%$%g420895420990%_))))
                 (if _%$e421015%_
                     (let* ((_%sym421018%_ _%$e421015%_)
                            (__tmp429682
                             (let ()
                               (##fast-call gx#stx-e _%$%g420179420858%_))))
                       (declare (not safe))
                       (_%assert-count419053%_
                        _%$%g420894420989%_
                        _%sym421018%_
                        __tmp429682))
                     '#!void))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont427986427987%_
                                                     (lambda () '#!void)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%__stx427982427983%_))
                                                    (let ((_%$%e420896420933%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%__stx427982427983%_))))
                                                      (let ((_%$%tl420898420938%_
                                                             (##cdr _%$%e420896420933%_))
                                                            (_%$%hd420897420936%_
                                                             (##car _%$%e420896420933%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd420897420936%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#stx-eq?
                           '%#call
                           _%$%hd420897420936%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl420898420938%_))
                            (let ((_%$%e420899420941%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl420898420938%_))))
                              (let ((_%$%tl420901420946%_
                                     (##cdr _%$%e420899420941%_))
                                    (_%$%hd420900420944%_
                                     (##car _%$%e420899420941%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd420900420944%_))
                                    (let ((_%$%e420902420949%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd420900420944%_))))
                                      (let ((_%$%tl420904420954%_
                                             (##cdr _%$%e420902420949%_))
                                            (_%$%hd420903420952%_
                                             (##car _%$%e420902420949%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd420903420952%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#ref
                                                   _%$%hd420903420952%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl420904420954%_))
                                                    (let ((_%$%e420905420957%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl420904420954%_))))
                                                      (let ((_%$%tl420907420962%_
                                                             (##cdr _%$%e420905420957%_))
                                                            (_%$%hd420906420960%_
                                                             (##car _%$%e420905420957%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl420907420962%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl420901420946%_))
                        (let ((_%$%e420908420965%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl420901420946%_))))
                          (let ((_%$%tl420910420970%_
                                 (##cdr _%$%e420908420965%_))
                                (_%$%hd420909420968%_
                                 (##car _%$%e420908420965%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd420909420968%_))
                                (let ((_%$%e420911420973%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd420909420968%_))))
                                  (let ((_%$%tl420913420978%_
                                         (##cdr _%$%e420911420973%_))
                                        (_%$%hd420912420976%_
                                         (##car _%$%e420911420973%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd420912420976%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#ref
                                               _%$%hd420912420976%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl420913420978%_))
                                                (let ((_%$%e420914420981%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl420913420978%_))))
                                                  (let ((_%$%tl420916420986%_
                                                         (##cdr _%$%e420914420981%_))
                                                        (_%$%hd420915420984%_
                                                         (##car _%$%e420914420981%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl420916420986%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl420910420970%_))
                                                            (_%__kont427984427985%_
                                                             _%$%hd420915420984%_
                                                             _%$%hd420906420960%_)
                                                            (_%__kont427986427987%_))
                                                        (_%__kont427986427987%_))))
                                                (_%__kont427986427987%_))
                                            (_%__kont427986427987%_))
                                        (_%__kont427986427987%_))))
                                (_%__kont427986427987%_))))
                        (_%__kont427986427987%_))
                    (_%__kont427986427987%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont427986427987%_))
                                                (_%__kont427986427987%_))
                                            (_%__kont427986427987%_))))
                                    (_%__kont427986427987%_))))
                            (_%__kont427986427987%_))
                        (_%__kont427986427987%_))
                    (_%__kont427986427987%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont427986427987%_))))
                                            (if (or (eq? '##eq? _%$e420885%_)
                                                    (eq? 'eq? _%$e420885%_)
                                                    (eq? '##eqv? _%$e420885%_)
                                                    (eq? 'eqv? _%$e420885%_)
                                                    (eq? '##equal?
                                                         _%$e420885%_)
                                                    (eq? 'equal? _%$e420885%_)
                                                    (eq? 'gx#free-identifier=?
                                                         _%$e420885%_)
                                                    (eq? 'gx#stx-eq?
                                                         _%$e420885%_))
                                                (let* ((_%__stx428050428051%_
                                                        _%$%g420180420859%_)
                                                       (_%$%g421048421061%_
                                                        (lambda ()
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#raise-syntax-error
                                                             '#f
                                                             '"Bad syntax; invalid match target"
                                                             _%__stx428050428051%_)))))
                                                  (let ((_%__kont428052428053%_
                                                         (lambda (_%$%g421050421089%_)
                                                           (let ((__tmp429684
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (declare (not safe))
                            (_%eqf-symbol419041%_ _%$e420885%_)))
                         (__tmp429683
                          (let () (##fast-call gx#stx-e _%$%g420179420858%_))))
                     (declare (not safe))
                     (_%assert-eqf419054%_
                      _%$%g421050421089%_
                      __tmp429684
                      __tmp429683))))
                (_%__kont428054428055%_ (lambda () '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%__stx428050428051%_))
                                                        (let ((_%$%e421051421073%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%__stx428050428051%_))))
                  (let ((_%$%tl421053421078%_ (##cdr _%$%e421051421073%_))
                        (_%$%hd421052421076%_ (##car _%$%e421051421073%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd421052421076%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#ref
                               _%$%hd421052421076%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl421053421078%_))
                                (let ((_%$%e421054421081%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl421053421078%_))))
                                  (let ((_%$%tl421056421086%_
                                         (##cdr _%$%e421054421081%_))
                                        (_%$%hd421055421084%_
                                         (##car _%$%e421054421081%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl421056421086%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont428052428053%_
                                           _%$%hd421055421084%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont428054428055%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%__kont428054428055%_)))
                            (let ()
                              (declare (not safe))
                              (_%__kont428054428055%_)))
                        (let ()
                          (declare (not safe))
                          (_%__kont428054428055%_)))))
                (let () (declare (not safe)) (_%__kont428054428055%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '#!void)))))
                                   (_%__kont428082428083%_
                                    (lambda (_%$%g420206420762%_
                                             _%$%g420207420763%_
                                             _%$%g420208420764%_)
                                      (let ((__tmp429685
                                             (cons (let ()
                                                     (##fast-call
                                                      gx#datum->syntax__0
                                                      '#f
                                                      '%#call))
                                                   (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#datum->syntax__0 '#f '%#ref))
                       (cons _%$%g420208420764%_ '()))
                 (cons _%$%g420206420762%_
                       (cons (cons (let ()
                                     (##fast-call
                                      gx#datum->syntax__0
                                      '#f
                                      '%#quote))
                                   (cons _%$%g420207420763%_ '()))
                             '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (declare (not safe))
                                        (_%assert420144%_ __tmp429685))))
                                   (_%__kont428084428085%_
                                    (lambda (_%$%g420233420654%_
                                             _%$%g420234420655%_
                                             _%$%g420235420656%_)
                                      (let ((_%$e420685%_
                                             (let ()
                                               (##fast-call
                                                gxc#identifier-symbol
                                                _%$%g420235420656%_))))
                                        (if (or (eq? 'gx#free-identifier=?
                                                     _%$e420685%_)
                                                (eq? 'gx#stx-eq? _%$e420685%_))
                                            (let ((__tmp429686
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%eqf-symbol419041%_
                                                      _%$e420685%_))))
                                              (declare (not safe))
                                              (_%assert-eqf419054%_
                                               _%$%g420234420655%_
                                               __tmp429686
                                               _%$%g420233420654%_))
                                            '#!void))))
                                   (_%__kont428086428087%_
                                    (lambda (_%$%g420266420538%_
                                             _%$%g420267420539%_
                                             _%$%g420268420540%_)
                                      (let ((__tmp429687
                                             (cons (let ()
                                                     (##fast-call
                                                      gx#datum->syntax__0
                                                      '#f
                                                      '%#call))
                                                   (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#datum->syntax__0 '#f '%#ref))
                       (cons _%$%g420268420540%_ '()))
                 (cons (cons (let ()
                               (##fast-call gx#datum->syntax__0 '#f '%#ref))
                             (cons _%$%g420266420538%_ '()))
                       (cons (cons (let ()
                                     (##fast-call
                                      gx#datum->syntax__0
                                      '#f
                                      '%#quote-syntax))
                                   (cons _%$%g420267420539%_ '()))
                             '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (declare (not safe))
                                        (_%assert420144%_ __tmp429687))))
                                   (_%__kont428088428089%_
                                    (lambda (_%$%g420299420417%_
                                             _%$%g420300420418%_
                                             _%$%g420301420419%_)
                                      (let ((__tmp429688
                                             (let ()
                                               (##fast-call
                                                gxc#apply-expression-subst__%
                                                '#f
                                                _%$%g420301420419%_
                                                _%$%g420299420417%_
                                                _%$%g420300420418%_))))
                                        (declare (not safe))
                                        (_%assert420144%_ __tmp429688))))
                                   (_%__kont428090428091%_
                                    (lambda () '#!void)))
                               (let* ((_%__match428475428476%_
                                       (lambda (_%$%e420302420345%_
                                                _%$%hd420303420348%_
                                                _%$%tl420304420350%_
                                                _%$%e420305420353%_
                                                _%$%hd420306420356%_
                                                _%$%tl420307420358%_
                                                _%$%e420308420361%_
                                                _%$%hd420309420364%_
                                                _%$%tl420310420366%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-eq?
                                                '%#lambda
                                                _%$%hd420309420364%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl420310420366%_))
                                                 (let ((_%$%e420311420369%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl420310420366%_))))
                                                   (let ((_%$%tl420313420374%_
                                                          (##cdr _%$%e420311420369%_))
                                                         (_%$%hd420312420372%_
                                                          (##car _%$%e420311420369%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd420312420372%_))
                                                         (let ((_%$%e420314420377%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd420312420372%_))))
                   (let ((_%$%tl420316420382%_ (##cdr _%$%e420314420377%_))
                         (_%$%hd420315420380%_ (##car _%$%e420314420377%_)))
                     (if (let ()
                           (##fast-call gx#stx-null? _%$%tl420316420382%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl420313420374%_))
                             (let ((_%$%e420317420385%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl420313420374%_))))
                               (let ((_%$%tl420319420390%_
                                      (##cdr _%$%e420317420385%_))
                                     (_%$%hd420318420388%_
                                      (##car _%$%e420317420385%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl420319420390%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl420307420358%_))
                                         (let ((_%$%e420320420393%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl420307420358%_))))
                                           (let ((_%$%tl420322420398%_
                                                  (##cdr _%$%e420320420393%_))
                                                 (_%$%hd420321420396%_
                                                  (##car _%$%e420320420393%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd420321420396%_))
                                                 (let ((_%$%e420323420401%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd420321420396%_))))
                                                   (let ((_%$%tl420325420406%_
                                                          (##cdr _%$%e420323420401%_))
                                                         (_%$%hd420324420404%_
                                                          (##car _%$%e420323420401%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#identifier?
                                                            _%$%hd420324420404%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-eq?
                                                                '%#ref
                                                                _%$%hd420324420404%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl420325420406%_))
                         (let ((_%$%e420326420409%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl420325420406%_))))
                           (let ((_%$%tl420328420414%_
                                  (##cdr _%$%e420326420409%_))
                                 (_%$%hd420327420412%_
                                  (##car _%$%e420326420409%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl420328420414%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl420322420398%_))
                                     (_%__kont428088428089%_
                                      _%$%hd420327420412%_
                                      _%$%hd420318420388%_
                                      _%$%hd420315420380%_)
                                     (_%__kont428090428091%_))
                                 (_%__kont428090428091%_))))
                         (_%__kont428090428091%_))
                     (_%__kont428090428091%_))
                 (_%__kont428090428091%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont428090428091%_))))
                                         (_%__kont428090428091%_))
                                     (_%__kont428090428091%_))))
                             (_%__kont428090428091%_))
                         (_%__kont428090428091%_))))
                 (_%__kont428090428091%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont428090428091%_))
                                             (_%__kont428090428091%_))))
                                      (_%__match428415428416%_
                                       (lambda (_%$%e420269420458%_
                                                _%$%hd420270420461%_
                                                _%$%tl420271420463%_
                                                _%$%e420272420466%_
                                                _%$%hd420273420469%_
                                                _%$%tl420274420471%_
                                                _%$%e420275420474%_
                                                _%$%hd420276420477%_
                                                _%$%tl420277420479%_
                                                _%$%e420278420482%_
                                                _%$%hd420279420485%_
                                                _%$%tl420280420487%_
                                                _%$%e420281420490%_
                                                _%$%hd420282420493%_
                                                _%$%tl420283420495%_
                                                _%$%e420284420498%_
                                                _%$%hd420285420501%_
                                                _%$%tl420286420503%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-eq?
                                                '%#quote-syntax
                                                _%$%hd420285420501%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl420286420503%_))
                                                 (let ((_%$%e420287420506%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl420286420503%_))))
                                                   (let ((_%$%tl420289420511%_
                                                          (##cdr _%$%e420287420506%_))
                                                         (_%$%hd420288420509%_
                                                          (##car _%$%e420287420506%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl420289420511%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl420283420495%_))
                                                             (let ((_%$%e420290420514%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl420283420495%_))))
                       (let ((_%$%tl420292420519%_ (##cdr _%$%e420290420514%_))
                             (_%$%hd420291420517%_
                              (##car _%$%e420290420514%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%hd420291420517%_))
                             (let ((_%$%e420293420522%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%hd420291420517%_))))
                               (let ((_%$%tl420295420527%_
                                      (##cdr _%$%e420293420522%_))
                                     (_%$%hd420294420525%_
                                      (##car _%$%e420293420522%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd420294420525%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#ref
                                            _%$%hd420294420525%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl420295420527%_))
                                             (let ((_%$%e420296420530%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl420295420527%_))))
                                               (let ((_%$%tl420298420535%_
                                                      (##cdr _%$%e420296420530%_))
                                                     (_%$%hd420297420533%_
                                                      (##car _%$%e420296420530%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl420298420535%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl420292420519%_))
                                                         (_%__kont428086428087%_
                                                          _%$%hd420297420533%_
                                                          _%$%hd420288420509%_
                                                          _%$%hd420279420485%_)
                                                         (_%__kont428090428091%_))
                                                     (_%__kont428090428091%_))))
                                             (_%__kont428090428091%_))
                                         (_%__kont428090428091%_))
                                     (_%__kont428090428091%_))))
                             (_%__kont428090428091%_))))
                     (_%__kont428090428091%_))
                 (_%__kont428090428091%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont428090428091%_))
                                             (_%__kont428090428091%_))))
                                      (_%__match428331428332%_
                                       (lambda (_%$%e420236420574%_
                                                _%$%hd420237420577%_
                                                _%$%tl420238420579%_
                                                _%$%e420239420582%_
                                                _%$%hd420240420585%_
                                                _%$%tl420241420587%_
                                                _%$%e420242420590%_
                                                _%$%hd420243420593%_
                                                _%$%tl420244420595%_
                                                _%$%e420245420598%_
                                                _%$%hd420246420601%_
                                                _%$%tl420247420603%_
                                                _%$%e420248420606%_
                                                _%$%hd420249420609%_
                                                _%$%tl420250420611%_
                                                _%$%e420251420614%_
                                                _%$%hd420252420617%_
                                                _%$%tl420253420619%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-eq?
                                                '%#ref
                                                _%$%hd420252420617%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl420253420619%_))
                                                 (let ((_%$%e420254420622%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl420253420619%_))))
                                                   (let ((_%$%tl420256420627%_
                                                          (##cdr _%$%e420254420622%_))
                                                         (_%$%hd420255420625%_
                                                          (##car _%$%e420254420622%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl420256420627%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl420250420611%_))
                                                             (let ((_%$%e420257420630%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl420250420611%_))))
                       (let ((_%$%tl420259420635%_ (##cdr _%$%e420257420630%_))
                             (_%$%hd420258420633%_
                              (##car _%$%e420257420630%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%hd420258420633%_))
                             (let ((_%$%e420260420638%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%hd420258420633%_))))
                               (let ((_%$%tl420262420643%_
                                      (##cdr _%$%e420260420638%_))
                                     (_%$%hd420261420641%_
                                      (##car _%$%e420260420638%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd420261420641%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#quote-syntax
                                            _%$%hd420261420641%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl420262420643%_))
                                             (let ((_%$%e420263420646%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl420262420643%_))))
                                               (let ((_%$%tl420265420651%_
                                                      (##cdr _%$%e420263420646%_))
                                                     (_%$%hd420264420649%_
                                                      (##car _%$%e420263420646%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl420265420651%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl420259420635%_))
                                                         (_%__kont428084428085%_
                                                          _%$%hd420264420649%_
                                                          _%$%hd420255420625%_
                                                          _%$%hd420246420601%_)
                                                         (_%__kont428090428091%_))
                                                     (_%__kont428090428091%_))))
                                             (_%__kont428090428091%_))
                                         (_%__kont428090428091%_))
                                     (_%__kont428090428091%_))))
                             (_%__kont428090428091%_))))
                     (_%__kont428090428091%_))
                 (_%__kont428090428091%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont428090428091%_))
                                             (_%__match428415428416%_
                                              _%$%e420236420574%_
                                              _%$%hd420237420577%_
                                              _%$%tl420238420579%_
                                              _%$%e420239420582%_
                                              _%$%hd420240420585%_
                                              _%$%tl420241420587%_
                                              _%$%e420242420590%_
                                              _%$%hd420243420593%_
                                              _%$%tl420244420595%_
                                              _%$%e420245420598%_
                                              _%$%hd420246420601%_
                                              _%$%tl420247420603%_
                                              _%$%e420248420606%_
                                              _%$%hd420249420609%_
                                              _%$%tl420250420611%_
                                              _%$%e420251420614%_
                                              _%$%hd420252420617%_
                                              _%$%tl420253420619%_))))
                                      (_%__match428257428258%_
                                       (lambda (_%$%e420209420698%_
                                                _%$%hd420210420701%_
                                                _%$%tl420211420703%_
                                                _%$%e420212420706%_
                                                _%$%hd420213420709%_
                                                _%$%tl420214420711%_
                                                _%$%e420215420714%_
                                                _%$%hd420216420717%_
                                                _%$%tl420217420719%_
                                                _%$%e420218420722%_
                                                _%$%hd420219420725%_
                                                _%$%tl420220420727%_
                                                _%$%e420221420730%_
                                                _%$%hd420222420733%_
                                                _%$%tl420223420735%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd420222420733%_))
                                             (let ((_%$%e420224420738%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd420222420733%_))))
                                               (let ((_%$%tl420226420743%_
                                                      (##cdr _%$%e420224420738%_))
                                                     (_%$%hd420225420741%_
                                                      (##car _%$%e420224420738%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#identifier?
                                                        _%$%hd420225420741%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-eq?
                                                            '%#quote
                                                            _%$%hd420225420741%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl420226420743%_))
                                                             (let ((_%$%e420227420746%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl420226420743%_))))
                       (let ((_%$%tl420229420751%_ (##cdr _%$%e420227420746%_))
                             (_%$%hd420228420749%_
                              (##car _%$%e420227420746%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl420229420751%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl420223420735%_))
                                 (let ((_%$%e420230420754%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl420223420735%_))))
                                   (let ((_%$%tl420232420759%_
                                          (##cdr _%$%e420230420754%_))
                                         (_%$%hd420231420757%_
                                          (##car _%$%e420230420754%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl420232420759%_))
                                         (_%__kont428082428083%_
                                          _%$%hd420231420757%_
                                          _%$%hd420228420749%_
                                          _%$%hd420219420725%_)
                                         (_%__kont428090428091%_))))
                                 (_%__kont428090428091%_))
                             (_%__kont428090428091%_))))
                     (_%__kont428090428091%_))
                 (_%__match428331428332%_
                  _%$%e420209420698%_
                  _%$%hd420210420701%_
                  _%$%tl420211420703%_
                  _%$%e420212420706%_
                  _%$%hd420213420709%_
                  _%$%tl420214420711%_
                  _%$%e420215420714%_
                  _%$%hd420216420717%_
                  _%$%tl420217420719%_
                  _%$%e420218420722%_
                  _%$%hd420219420725%_
                  _%$%tl420220420727%_
                  _%$%e420221420730%_
                  _%$%hd420222420733%_
                  _%$%tl420223420735%_
                  _%$%e420224420738%_
                  _%$%hd420225420741%_
                  _%$%tl420226420743%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont428090428091%_))))
                                             (_%__kont428090428091%_))))
                                      (_%__match428191428192%_
                                       (lambda (_%$%e420182420794%_
                                                _%$%hd420183420797%_
                                                _%$%tl420184420799%_
                                                _%$%e420185420802%_
                                                _%$%hd420186420805%_
                                                _%$%tl420187420807%_
                                                _%$%e420188420810%_
                                                _%$%hd420189420813%_
                                                _%$%tl420190420815%_
                                                _%$%e420191420818%_
                                                _%$%hd420192420821%_
                                                _%$%tl420193420823%_
                                                _%$%e420194420826%_
                                                _%$%hd420195420829%_
                                                _%$%tl420196420831%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl420196420831%_))
                                             (let ((_%$%e420197420834%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl420196420831%_))))
                                               (let ((_%$%tl420199420839%_
                                                      (##cdr _%$%e420197420834%_))
                                                     (_%$%hd420198420837%_
                                                      (##car _%$%e420197420834%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%hd420198420837%_))
                                                     (let ((_%$%e420200420842%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%hd420198420837%_))))
                                                       (let ((_%$%tl420202420847%_
                                                              (##cdr _%$%e420200420842%_))
                                                             (_%$%hd420201420845%_
                                                              (##car _%$%e420200420842%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#identifier?
                                                                _%$%hd420201420845%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gx#stx-eq?
                            '%#quote
                            _%$%hd420201420845%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl420202420847%_))
                             (let ((_%$%e420203420850%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl420202420847%_))))
                               (let ((_%$%tl420205420855%_
                                      (##cdr _%$%e420203420850%_))
                                     (_%$%hd420204420853%_
                                      (##car _%$%e420203420850%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl420205420855%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl420199420839%_))
                                         (_%__kont428080428081%_
                                          _%$%hd420204420853%_
                                          _%$%hd420195420829%_
                                          _%$%hd420192420821%_)
                                         (_%__match428257428258%_
                                          _%$%e420182420794%_
                                          _%$%hd420183420797%_
                                          _%$%tl420184420799%_
                                          _%$%e420185420802%_
                                          _%$%hd420186420805%_
                                          _%$%tl420187420807%_
                                          _%$%e420188420810%_
                                          _%$%hd420189420813%_
                                          _%$%tl420190420815%_
                                          _%$%e420191420818%_
                                          _%$%hd420192420821%_
                                          _%$%tl420193420823%_
                                          _%$%e420194420826%_
                                          _%$%hd420195420829%_
                                          _%$%tl420196420831%_))
                                     (_%__match428257428258%_
                                      _%$%e420182420794%_
                                      _%$%hd420183420797%_
                                      _%$%tl420184420799%_
                                      _%$%e420185420802%_
                                      _%$%hd420186420805%_
                                      _%$%tl420187420807%_
                                      _%$%e420188420810%_
                                      _%$%hd420189420813%_
                                      _%$%tl420190420815%_
                                      _%$%e420191420818%_
                                      _%$%hd420192420821%_
                                      _%$%tl420193420823%_
                                      _%$%e420194420826%_
                                      _%$%hd420195420829%_
                                      _%$%tl420196420831%_))))
                             (_%__match428257428258%_
                              _%$%e420182420794%_
                              _%$%hd420183420797%_
                              _%$%tl420184420799%_
                              _%$%e420185420802%_
                              _%$%hd420186420805%_
                              _%$%tl420187420807%_
                              _%$%e420188420810%_
                              _%$%hd420189420813%_
                              _%$%tl420190420815%_
                              _%$%e420191420818%_
                              _%$%hd420192420821%_
                              _%$%tl420193420823%_
                              _%$%e420194420826%_
                              _%$%hd420195420829%_
                              _%$%tl420196420831%_))
                         (_%__match428257428258%_
                          _%$%e420182420794%_
                          _%$%hd420183420797%_
                          _%$%tl420184420799%_
                          _%$%e420185420802%_
                          _%$%hd420186420805%_
                          _%$%tl420187420807%_
                          _%$%e420188420810%_
                          _%$%hd420189420813%_
                          _%$%tl420190420815%_
                          _%$%e420191420818%_
                          _%$%hd420192420821%_
                          _%$%tl420193420823%_
                          _%$%e420194420826%_
                          _%$%hd420195420829%_
                          _%$%tl420196420831%_))
                     (_%__match428257428258%_
                      _%$%e420182420794%_
                      _%$%hd420183420797%_
                      _%$%tl420184420799%_
                      _%$%e420185420802%_
                      _%$%hd420186420805%_
                      _%$%tl420187420807%_
                      _%$%e420188420810%_
                      _%$%hd420189420813%_
                      _%$%tl420190420815%_
                      _%$%e420191420818%_
                      _%$%hd420192420821%_
                      _%$%tl420193420823%_
                      _%$%e420194420826%_
                      _%$%hd420195420829%_
                      _%$%tl420196420831%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match428257428258%_
                                                      _%$%e420182420794%_
                                                      _%$%hd420183420797%_
                                                      _%$%tl420184420799%_
                                                      _%$%e420185420802%_
                                                      _%$%hd420186420805%_
                                                      _%$%tl420187420807%_
                                                      _%$%e420188420810%_
                                                      _%$%hd420189420813%_
                                                      _%$%tl420190420815%_
                                                      _%$%e420191420818%_
                                                      _%$%hd420192420821%_
                                                      _%$%tl420193420823%_
                                                      _%$%e420194420826%_
                                                      _%$%hd420195420829%_
                                                      _%$%tl420196420831%_))))
                                             (_%__match428257428258%_
                                              _%$%e420182420794%_
                                              _%$%hd420183420797%_
                                              _%$%tl420184420799%_
                                              _%$%e420185420802%_
                                              _%$%hd420186420805%_
                                              _%$%tl420187420807%_
                                              _%$%e420188420810%_
                                              _%$%hd420189420813%_
                                              _%$%tl420190420815%_
                                              _%$%e420191420818%_
                                              _%$%hd420192420821%_
                                              _%$%tl420193420823%_
                                              _%$%e420194420826%_
                                              _%$%hd420195420829%_
                                              _%$%tl420196420831%_)))))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%__stx428076428077%_))
                                     (let ((_%$%e420158421110%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%__stx428076428077%_))))
                                       (let ((_%$%tl420160421115%_
                                              (##cdr _%$%e420158421110%_))
                                             (_%$%hd420159421113%_
                                              (##car _%$%e420158421110%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#identifier?
                                                _%$%hd420159421113%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-eq?
                                                    '%#call
                                                    _%$%hd420159421113%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl420160421115%_))
                                                     (let ((_%$%e420161421118%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl420160421115%_))))
                                                       (let ((_%$%tl420163421123%_
                                                              (##cdr _%$%e420161421118%_))
                                                             (_%$%hd420162421121%_
                                                              (##car _%$%e420161421118%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%hd420162421121%_))
                                                             (let ((_%$%e420164421126%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%hd420162421121%_))))
                       (let ((_%$%tl420166421131%_ (##cdr _%$%e420164421126%_))
                             (_%$%hd420165421129%_
                              (##car _%$%e420164421126%_)))
                         (if (let ()
                               (##fast-call
                                gx#identifier?
                                _%$%hd420165421129%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-eq?
                                    '%#ref
                                    _%$%hd420165421129%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl420166421131%_))
                                     (let ((_%$%e420167421134%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl420166421131%_))))
                                       (let ((_%$%tl420169421139%_
                                              (##cdr _%$%e420167421134%_))
                                             (_%$%hd420168421137%_
                                              (##car _%$%e420167421134%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl420169421139%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl420163421123%_))
                                                 (let ((_%$%e420170421142%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl420163421123%_))))
                                                   (let ((_%$%tl420172421147%_
                                                          (##cdr _%$%e420170421142%_))
                                                         (_%$%hd420171421145%_
                                                          (##car _%$%e420170421142%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd420171421145%_))
                                                         (let ((_%$%e420173421150%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd420171421145%_))))
                   (let ((_%$%tl420175421155%_ (##cdr _%$%e420173421150%_))
                         (_%$%hd420174421153%_ (##car _%$%e420173421150%_)))
                     (if (let ()
                           (##fast-call gx#identifier? _%$%hd420174421153%_))
                         (if (let ()
                               (##fast-call
                                gx#stx-eq?
                                '%#ref
                                _%$%hd420174421153%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl420175421155%_))
                                 (let ((_%$%e420176421158%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl420175421155%_))))
                                   (let ((_%$%tl420178421163%_
                                          (##cdr _%$%e420176421158%_))
                                         (_%$%hd420177421161%_
                                          (##car _%$%e420176421158%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl420178421163%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl420172421147%_))
                                             (_%__kont428078428079%_
                                              _%$%hd420177421161%_
                                              _%$%hd420168421137%_)
                                             (_%__match428191428192%_
                                              _%$%e420158421110%_
                                              _%$%hd420159421113%_
                                              _%$%tl420160421115%_
                                              _%$%e420161421118%_
                                              _%$%hd420162421121%_
                                              _%$%tl420163421123%_
                                              _%$%e420164421126%_
                                              _%$%hd420165421129%_
                                              _%$%tl420166421131%_
                                              _%$%e420167421134%_
                                              _%$%hd420168421137%_
                                              _%$%tl420169421139%_
                                              _%$%e420170421142%_
                                              _%$%hd420171421145%_
                                              _%$%tl420172421147%_))
                                         (_%__match428191428192%_
                                          _%$%e420158421110%_
                                          _%$%hd420159421113%_
                                          _%$%tl420160421115%_
                                          _%$%e420161421118%_
                                          _%$%hd420162421121%_
                                          _%$%tl420163421123%_
                                          _%$%e420164421126%_
                                          _%$%hd420165421129%_
                                          _%$%tl420166421131%_
                                          _%$%e420167421134%_
                                          _%$%hd420168421137%_
                                          _%$%tl420169421139%_
                                          _%$%e420170421142%_
                                          _%$%hd420171421145%_
                                          _%$%tl420172421147%_))))
                                 (_%__match428191428192%_
                                  _%$%e420158421110%_
                                  _%$%hd420159421113%_
                                  _%$%tl420160421115%_
                                  _%$%e420161421118%_
                                  _%$%hd420162421121%_
                                  _%$%tl420163421123%_
                                  _%$%e420164421126%_
                                  _%$%hd420165421129%_
                                  _%$%tl420166421131%_
                                  _%$%e420167421134%_
                                  _%$%hd420168421137%_
                                  _%$%tl420169421139%_
                                  _%$%e420170421142%_
                                  _%$%hd420171421145%_
                                  _%$%tl420172421147%_))
                             (_%__match428191428192%_
                              _%$%e420158421110%_
                              _%$%hd420159421113%_
                              _%$%tl420160421115%_
                              _%$%e420161421118%_
                              _%$%hd420162421121%_
                              _%$%tl420163421123%_
                              _%$%e420164421126%_
                              _%$%hd420165421129%_
                              _%$%tl420166421131%_
                              _%$%e420167421134%_
                              _%$%hd420168421137%_
                              _%$%tl420169421139%_
                              _%$%e420170421142%_
                              _%$%hd420171421145%_
                              _%$%tl420172421147%_))
                         (_%__match428191428192%_
                          _%$%e420158421110%_
                          _%$%hd420159421113%_
                          _%$%tl420160421115%_
                          _%$%e420161421118%_
                          _%$%hd420162421121%_
                          _%$%tl420163421123%_
                          _%$%e420164421126%_
                          _%$%hd420165421129%_
                          _%$%tl420166421131%_
                          _%$%e420167421134%_
                          _%$%hd420168421137%_
                          _%$%tl420169421139%_
                          _%$%e420170421142%_
                          _%$%hd420171421145%_
                          _%$%tl420172421147%_))))
                 (_%__match428191428192%_
                  _%$%e420158421110%_
                  _%$%hd420159421113%_
                  _%$%tl420160421115%_
                  _%$%e420161421118%_
                  _%$%hd420162421121%_
                  _%$%tl420163421123%_
                  _%$%e420164421126%_
                  _%$%hd420165421129%_
                  _%$%tl420166421131%_
                  _%$%e420167421134%_
                  _%$%hd420168421137%_
                  _%$%tl420169421139%_
                  _%$%e420170421142%_
                  _%$%hd420171421145%_
                  _%$%tl420172421147%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont428090428091%_))
                                             (_%__kont428090428091%_))))
                                     (_%__kont428090428091%_))
                                 (_%__match428475428476%_
                                  _%$%e420158421110%_
                                  _%$%hd420159421113%_
                                  _%$%tl420160421115%_
                                  _%$%e420161421118%_
                                  _%$%hd420162421121%_
                                  _%$%tl420163421123%_
                                  _%$%e420164421126%_
                                  _%$%hd420165421129%_
                                  _%$%tl420166421131%_))
                             (_%__kont428090428091%_))))
                     (_%__kont428090428091%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont428090428091%_))
                                                 (_%__kont428090428091%_))
                                             (_%__kont428090428091%_))))
                                     (_%__kont428090428091%_))))))))))
                (_%assert-type419052%_
                 (lambda (_%id420036%_ _%t420037%_)
                   (let _%lp420039%_ ((_%rest420041%_ _%env-type419032%_))
                     (let* ((_%$%rest420042420050%_ _%rest420041%_)
                            (_%$%else420044420058%_ (lambda () '#!void))
                            (_%$%K420046420124%_
                             (lambda (_%rest420061%_ _%type-info420062%_)
                               (let* ((_%$%type-info420063420075%_
                                       _%type-info420062%_)
                                      (_%$%else420065420083%_
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (_%lp420039%_ _%rest420061%_))))
                                      (_%$%K420067420100%_
                                       (lambda (_%val420086%_
                                                _%xt420087%_
                                                _%xid420088%_)
                                         (if (let ()
                                               (##fast-call
                                                gxc#compile-free-identifier=?
                                                _%id420036%_
                                                _%xid420088%_))
                                             (if (eq? _%t420037%_ _%xt420087%_)
                                                 _%val420086%_
                                                 (if _%val420086%_
                                                     (if (and (##structure-instance-of?
                                                               _%t420037%_
                                                               'gxc#!class::t)
                                                              (##structure-instance-of?
                                                               _%xt420087%_
                                                               'gxc#!class::t))
                                                         (if (let ()
                                                               (##fast-call
                                                                gxc#!class-subclass?
                                                                _%xt420087%_
                                                                _%t420037%_))
                                                             '#t
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gxc#!type-disjoint?
                            _%xt420087%_
                            _%t420037%_))
                         '#f
                         (let ()
                           (declare (not safe))
                           (_%lp420039%_ _%rest420061%_))))
                 (if (and (memq _%t420037%_ '(pair null vector box))
                          (memq _%xt420087%_ '(pair null vector box)))
                     '#f
                     (if (and (memq _%t420037%_
                                    '(identifier
                                      stx-pair
                                      stx-null
                                      stx-vector
                                      stx-box))
                              (memq _%xt420087%_
                                    '(identifier
                                      stx-pair
                                      stx-null
                                      stx-vector
                                      stx-box)))
                         '#f
                         (let ()
                           (declare (not safe))
                           (_%lp420039%_ _%rest420061%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (and (##structure-instance-of?
                                                               _%t420037%_
                                                               'gxc#!class::t)
                                                              (##structure-instance-of?
                                                               _%xt420087%_
                                                               'gxc#!class::t)
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gxc#!class-subclass?
                         _%t420037%_
                         _%xt420087%_)))
                 '#f
                 (let () (declare (not safe)) (_%lp420039%_ _%rest420061%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (let ()
                                               (declare (not safe))
                                               (_%lp420039%_
                                                _%rest420061%_))))))
                                 (if (pair? _%$%type-info420063420075%_)
                                     (let ((_%$%hd420068420103%_
                                            (##car _%$%type-info420063420075%_))
                                           (_%$%tl420069420105%_
                                            (##cdr _%$%type-info420063420075%_)))
                                       (let ((_%xid420108%_
                                              _%$%hd420068420103%_))
                                         (if (pair? _%$%tl420069420105%_)
                                             (let ((_%$%hd420070420110%_
                                                    (##car _%$%tl420069420105%_))
                                                   (_%$%tl420071420112%_
                                                    (##cdr _%$%tl420069420105%_)))
                                               (let ((_%xt420115%_
                                                      _%$%hd420070420110%_))
                                                 (if (pair? _%$%tl420071420112%_)
                                                     (let ((_%$%hd420072420117%_
                                                            (##car _%$%tl420071420112%_))
                                                           (_%$%tl420073420119%_
                                                            (##cdr _%$%tl420071420112%_)))
                                                       (let ((_%val420122%_
                                                              _%$%hd420072420117%_))
                                                         (if (null? _%$%tl420073420119%_)
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (_%$%K420067420100%_
                        _%val420122%_
                        _%xt420115%_
                        _%xid420108%_))
                     (let () (declare (not safe)) (_%$%else420065420083%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%else420065420083%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else420065420083%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%else420065420083%_)))))))
                       (if (pair? _%$%rest420042420050%_)
                           (let ((_%$%hd420047420127%_
                                  (##car _%$%rest420042420050%_))
                                 (_%$%tl420048420129%_
                                  (##cdr _%$%rest420042420050%_)))
                             (let* ((_%type-info420132%_ _%$%hd420047420127%_)
                                    (_%rest420134%_ _%$%tl420048420129%_))
                               (declare (not safe))
                               (_%$%K420046420124%_
                                _%rest420134%_
                                _%type-info420132%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%else420044420058%_)))))))
                (_%assert-count419053%_
                 (lambda (_%id419932%_ _%sym419933%_ _%count419934%_)
                   (let _%lp419936%_ ((_%rest419938%_ _%env-type419032%_))
                     (let* ((_%$%rest419939419947%_ _%rest419938%_)
                            (_%$%else419941419955%_ (lambda () '#!void))
                            (_%$%K419943420024%_
                             (lambda (_%rest419958%_ _%type-info419959%_)
                               (let* ((_%$%type-info419960419974%_
                                       _%type-info419959%_)
                                      (_%$%else419962419982%_
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (_%lp419936%_ _%rest419958%_))))
                                      (_%$%K419964419993%_
                                       (lambda (_%val419985%_
                                                _%xcount419986%_
                                                _%xsym419987%_
                                                _%xid419988%_)
                                         (if (and (eq? _%sym419933%_
                                                       _%xsym419987%_)
                                                  (let ()
                                                    (##fast-call
                                                     gxc#compile-free-identifier=?
                                                     _%id419932%_
                                                     _%xid419988%_)))
                                             (if _%val419985%_
                                                 (fx= _%count419934%_
                                                      _%xcount419986%_)
                                                 (if (fx= _%count419934%_
                                                          _%xcount419986%_)
                                                     '#f
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%lp419936%_
                                                        _%rest419958%_))))
                                             (let ()
                                               (declare (not safe))
                                               (_%lp419936%_
                                                _%rest419958%_))))))
                                 (if (pair? _%$%type-info419960419974%_)
                                     (let ((_%$%hd419965419996%_
                                            (##car _%$%type-info419960419974%_))
                                           (_%$%tl419966419998%_
                                            (##cdr _%$%type-info419960419974%_)))
                                       (let ((_%xid420001%_
                                              _%$%hd419965419996%_))
                                         (if (pair? _%$%tl419966419998%_)
                                             (let ((_%$%hd419967420003%_
                                                    (##car _%$%tl419966419998%_))
                                                   (_%$%tl419968420005%_
                                                    (##cdr _%$%tl419966419998%_)))
                                               (let ((_%xsym420008%_
                                                      _%$%hd419967420003%_))
                                                 (if (pair? _%$%tl419968420005%_)
                                                     (let ((_%$%hd419969420010%_
                                                            (##car _%$%tl419968420005%_))
                                                           (_%$%tl419970420012%_
                                                            (##cdr _%$%tl419968420005%_)))
                                                       (let ((_%xcount420015%_
                                                              _%$%hd419969420010%_))
                                                         (if (pair? _%$%tl419970420012%_)
                                                             (let ((_%$%hd419971420017%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##car _%$%tl419970420012%_))
                           (_%$%tl419972420019%_ (##cdr _%$%tl419970420012%_)))
                       (let ((_%val420022%_ _%$%hd419971420017%_))
                         (if (null? _%$%tl419972420019%_)
                             (let ()
                               (declare (not safe))
                               (_%$%K419964419993%_
                                _%val420022%_
                                _%xcount420015%_
                                _%xsym420008%_
                                _%xid420001%_))
                             (let ()
                               (declare (not safe))
                               (_%$%else419962419982%_)))))
                     (let () (declare (not safe)) (_%$%else419962419982%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%else419962419982%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else419962419982%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%else419962419982%_)))))))
                       (if (pair? _%$%rest419939419947%_)
                           (let ((_%$%hd419944420027%_
                                  (##car _%$%rest419939419947%_))
                                 (_%$%tl419945420029%_
                                  (##cdr _%$%rest419939419947%_)))
                             (let* ((_%type-info420032%_ _%$%hd419944420027%_)
                                    (_%rest420034%_ _%$%tl419945420029%_))
                               (declare (not safe))
                               (_%$%K419943420024%_
                                _%rest420034%_
                                _%type-info420032%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%else419941419955%_)))))))
                (_%assert-eqf419054%_
                 (lambda (_%id419819%_ _%sym419820%_ _%datum419821%_)
                   (letrec ((_%eqf419823%_
                             (lambda (_%sym419927%_)
                               (let ((_%$e419929%_ _%sym419927%_))
                                 (if (eq? 'eq? _%$e419929%_)
                                     eq?
                                     (if (eq? 'eqv? _%$e419929%_)
                                         eqv?
                                         (if (eq? 'equal? _%$e419929%_)
                                             equal?
                                             (if (eq? 'free-identifier=?
                                                      _%$e419929%_)
                                                 gxc#compile-free-identifier=?
                                                 (if (eq? 'stx-eq?
                                                          _%$e419929%_)
                                                     gx#stx-eq?
                                                     (let ()
                                                       (declare (not safe))
                                                       (gxc#raise-compile-error
                                                        '"Unexpected eqf symbol"
                                                        _%body418793%_
                                                        _%sym419927%_)))))))))))
                     (let _%lp419825%_ ((_%rest419827%_ _%env-type419032%_))
                       (let* ((_%$%rest419828419836%_ _%rest419827%_)
                              (_%$%else419830419844%_ (lambda () '#!void))
                              (_%$%K419832419915%_
                               (lambda (_%rest419847%_ _%type-info419848%_)
                                 (let* ((_%$%type-info419849419863%_
                                         _%type-info419848%_)
                                        (_%$%else419851419871%_
                                         (lambda ()
                                           (let ()
                                             (declare (not safe))
                                             (_%lp419825%_ _%rest419847%_))))
                                        (_%$%K419853419884%_
                                         (lambda (_%val419874%_
                                                  _%xdatum419875%_
                                                  _%xsym419876%_
                                                  _%xid419877%_)
                                           (if (and (eq? _%sym419820%_
                                                         _%xsym419876%_)
                                                    (let ()
                                                      (##fast-call
                                                       gxc#compile-free-identifier=?
                                                       _%id419819%_
                                                       _%xid419877%_)))
                                               (let ((_%=?419879%_
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%eqf419823%_
                                                         _%sym419820%_))))
                                                 (if _%val419874%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%=?419879%_
                                                        _%datum419821%_
                                                        _%xdatum419875%_))
                                                     (if (let ()
                                                           (declare (not safe))
                                                           (_%=?419879%_
                                                            _%datum419821%_
                                                            _%xdatum419875%_))
                                                         '#f
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%lp419825%_
                                                            _%rest419847%_)))))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%lp419825%_
                                                  _%rest419847%_))))))
                                   (if (pair? _%$%type-info419849419863%_)
                                       (let ((_%$%hd419854419887%_
                                              (##car _%$%type-info419849419863%_))
                                             (_%$%tl419855419889%_
                                              (##cdr _%$%type-info419849419863%_)))
                                         (let ((_%xid419892%_
                                                _%$%hd419854419887%_))
                                           (if (pair? _%$%tl419855419889%_)
                                               (let ((_%$%hd419856419894%_
                                                      (##car _%$%tl419855419889%_))
                                                     (_%$%tl419857419896%_
                                                      (##cdr _%$%tl419855419889%_)))
                                                 (let ((_%xsym419899%_
                                                        _%$%hd419856419894%_))
                                                   (if (pair? _%$%tl419857419896%_)
                                                       (let ((_%$%hd419858419901%_
                                                              (##car _%$%tl419857419896%_))
                                                             (_%$%tl419859419903%_
                                                              (##cdr _%$%tl419857419896%_)))
                                                         (let ((_%xdatum419906%_
                                                                _%$%hd419858419901%_))
                                                           (if (pair? _%$%tl419859419903%_)
                                                               (let ((_%$%hd419860419908%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##car _%$%tl419859419903%_))
                             (_%$%tl419861419910%_
                              (##cdr _%$%tl419859419903%_)))
                         (let ((_%val419913%_ _%$%hd419860419908%_))
                           (if (null? _%$%tl419861419910%_)
                               (let ()
                                 (declare (not safe))
                                 (_%$%K419853419884%_
                                  _%val419913%_
                                  _%xdatum419906%_
                                  _%xsym419899%_
                                  _%xid419892%_))
                               (let ()
                                 (declare (not safe))
                                 (_%$%else419851419871%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%else419851419871%_)))))
               (let () (declare (not safe)) (_%$%else419851419871%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%else419851419871%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%else419851419871%_)))))))
                         (if (pair? _%$%rest419828419836%_)
                             (let ((_%$%hd419833419918%_
                                    (##car _%$%rest419828419836%_))
                                   (_%$%tl419834419920%_
                                    (##cdr _%$%rest419828419836%_)))
                               (let* ((_%type-info419923%_
                                       _%$%hd419833419918%_)
                                      (_%rest419925%_ _%$%tl419834419920%_))
                                 (declare (not safe))
                                 (_%$%K419832419915%_
                                  _%rest419925%_
                                  _%type-info419923%_)))
                             (let ()
                               (declare (not safe))
                               (_%$%else419830419844%_))))))))
                (_%bind-e__426473426474%_
                 (lambda (_%bind419722%_ _%body419723%_ _%continue419724%_)
                   (let _%lp419726%_ ((_%rest419728%_ _%bind419722%_)
                                      (_%subst419729%_ '())
                                      (_%locals419730%_ '())
                                      (_%env419731%_ _%env-bind419033%_))
                     (let* ((_%$%rest419732419740%_ _%rest419728%_)
                            (_%$%else419734419754%_
                             (lambda ()
                               (let* ((_%body419748%_
                                       (if (null? _%subst419729%_)
                                           _%body419723%_
                                           (let ()
                                             (##fast-call
                                              gxc#apply-expression-subst*__%
                                              '#f
                                              _%subst419729%_
                                              _%body419723%_))))
                                      (_%body419751%_
                                       (let ((__tmp429689
                                              (lambda ()
                                                (_%continue419724%_
                                                 _%body419748%_))))
                                         (declare (not safe))
                                         (_%do-bind!419046%_
                                          _%env419731%_
                                          __tmp429689))))
                                 (if (null? _%locals419730%_)
                                     _%body419751%_
                                     (cons '%#let-values
                                           (cons _%locals419730%_
                                                 (cons _%body419751%_
                                                       '())))))))
                            (_%$%K419736419795%_
                             (lambda (_%rest419757%_ _%bind419758%_)
                               (let* ((_%$%bind419759419766%_ _%bind419758%_)
                                      (_%$%E419761419769%_
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (error '"No clause matching"
                                                  _%$%bind419759419766%_
                                                  '([id . expr])))
                                         '#!void))
                                      (_%$%K419762419783%_
                                       (lambda (_%expr419772%_ _%id419773%_)
                                         (let* ((_%sexpr419775%_
                                                 (gxc#apply-generate-runtime-repr
                                                  _%expr419772%_))
                                                (_%$e419777%_
                                                 (let ()
                                                   (##fast-call
                                                    aget__0
                                                    _%sexpr419775%_
                                                    _%env-bind419033%_))))
                                           (if _%$e419777%_
                                               (let* ((_%xid419780%_
                                                       _%$e419777%_)
                                                      (__tmp429690
                                                       (cons (cons _%id419773%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%xid419780%_)
                     _%subst419729%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%lp419726%_
                                                  _%rest419757%_
                                                  __tmp429690
                                                  _%locals419730%_
                                                  _%env419731%_))
                                               (let ((__tmp429692
                                                      (cons (cons (cons _%id419773%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '())
                          (cons _%expr419772%_ '()))
                    _%locals419730%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (__tmp429691
                                                      (cons (cons _%sexpr419775%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%id419773%_)
                    _%env419731%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%lp419726%_
                                                  _%rest419757%_
                                                  _%subst419729%_
                                                  __tmp429692
                                                  __tmp429691)))))))
                                 (if (pair? _%$%bind419759419766%_)
                                     (let ((_%$%hd419763419786%_
                                            (##car _%$%bind419759419766%_))
                                           (_%$%tl419764419788%_
                                            (##cdr _%$%bind419759419766%_)))
                                       (let* ((_%id419791%_
                                               _%$%hd419763419786%_)
                                              (_%expr419793%_
                                               _%$%tl419764419788%_))
                                         (declare (not safe))
                                         (_%$%K419762419783%_
                                          _%expr419793%_
                                          _%id419791%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E419761419769%_)))))))
                       (if (pair? _%$%rest419732419740%_)
                           (let ((_%$%hd419737419798%_
                                  (##car _%$%rest419732419740%_))
                                 (_%$%tl419738419800%_
                                  (##cdr _%$%rest419732419740%_)))
                             (let* ((_%bind419803%_ _%$%hd419737419798%_)
                                    (_%rest419805%_ _%$%tl419738419800%_))
                               (declare (not safe))
                               (_%$%K419736419795%_
                                _%rest419805%_
                                _%bind419803%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%else419734419754%_)))))))
                (_%bind-e__0__426475426476%_
                 (lambda (_%bind419810%_ _%body419811%_)
                   (let ((_%continue419813%_ _%optimize-e419048%_))
                     (declare (not safe))
                     (_%bind-e__426473426474%_
                      _%bind419810%_
                      _%body419811%_
                      _%continue419813%_))))
                (_%bind-e419055%_
                 (lambda (_g429693_
                          _g429694_
                          #!optional
                          (_g429695_ '#!missing-argument))
                   (cond ((##eq? _g429695_ '#!missing-argument)
                          ((lambda (_%bind419810%_ _%body419811%_)
                             (let ()
                               (declare (not safe))
                               (_%bind-e__0__426475426476%_
                                _%bind419810%_
                                _%body419811%_)))
                           _g429693_
                           _g429694_))
                         (else
                          ((lambda (_%bind419815%_
                                    _%body419816%_
                                    _%continue419817%_)
                             (let ()
                               (declare (not safe))
                               (_%bind-e__426473426474%_
                                _%bind419815%_
                                _%body419816%_
                                _%continue419817%_)))
                           _g429693_
                           _g429694_
                           _g429695_)))))
                (_%lookup-block419056%_
                 (lambda (_%id419719%_)
                   (if (pair? _%block-index419035%_)
                       (let ((__tmp429696
                              (let ()
                                (##fast-call
                                 gxc#identifier-symbol
                                 _%id419719%_))))
                         (##fast-call
                          agetq__0
                          __tmp429696
                          _%block-index419035%_))
                       '#f)))
                (_%inline-block419057%_
                 (lambda (_%block419511%_ _%args419512%_)
                   (let* ((_%kont419514%_ (caddr _%block419511%_))
                          (_%$%g419516419542%_
                           (lambda (_%$%g419517419539%_)
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g419517419539%_))))
                          (_%$%g419515419716%_
                           (lambda (_%$%g419517419545%_)
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%g419517419545%_))
                                 (let ((_%$%e419520419547%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%g419517419545%_))))
                                   (let ((_%$%hd419521419550%_
                                          (##car _%$%e419520419547%_))
                                         (_%$%tl419522419552%_
                                          (##cdr _%$%e419520419547%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#identifier?
                                            _%$%hd419521419550%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-eq?
                                                '%#lambda
                                                _%$%hd419521419550%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl419522419552%_))
                                                 (let ((_%$%e419523419555%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl419522419552%_))))
                                                   (let ((_%$%hd419524419558%_
                                                          (##car _%$%e419523419555%_))
                                                         (_%$%tl419525419560%_
                                                          (##cdr _%$%e419523419555%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair/null?
                                                            _%$%hd419524419558%_))
                                                         (let ((_g429697_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#syntax-split-splice
                           _%$%hd419524419558%_
                           '0))))
                   (begin
                     #!void
                     (let ((_%$%target419526419563%_
                            (##values-ref _g429697_ 0))
                           (_%$%tl419528419565%_ (##values-ref _g429697_ 1)))
                       (if (let ()
                             (##fast-call gx#stx-null? _%$%tl419528419565%_))
                           (letrec ((_%$%loop419529419568%_
                                     (lambda (_%$%hd419527419571%_
                                              _%$%id419533419573%_)
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%hd419527419571%_))
                                           (let ((_%$%e419530419575%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%hd419527419571%_))))
                                             (let ((_%$%lp-hd419531419578%_
                                                    (##car _%$%e419530419575%_))
                                                   (_%$%lp-tl419532419580%_
                                                    (##cdr _%$%e419530419575%_)))
                                               (let ((__tmp429698
                                                      (cons _%$%lp-hd419531419578%_
                                                            _%$%id419533419573%_)))
                                                 (declare (not safe))
                                                 (_%$%loop419529419568%_
                                                  _%$%lp-tl419532419580%_
                                                  __tmp429698))))
                                           (let ((_%$%id419534419583%_
                                                  (reverse _%$%id419533419573%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl419525419560%_))
                                                 (let ((_%$%e419535419585%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl419525419560%_))))
                                                   (let ((_%$%hd419536419588%_
                                                          (##car _%$%e419535419585%_))
                                                         (_%$%tl419537419590%_
                                                          (##cdr _%$%e419535419585%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl419537419590%_))
                                                         (if (null? (let ((__tmp429699
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   (lambda (_%$%g419613419616%_
                                            _%$%g419614419618%_)
                                     (cons _%$%g419613419616%_
                                           _%$%g419614419618%_))))
                              (##fast-call
                               foldr__0
                               __tmp429699
                               '()
                               _%$%id419534419583%_)))
                     _%$%hd419536419588%_
                     (let ((_%cached419653%_
                            (let* ((_%h419627%_ _%inline-cache419036%_)
                                   (_%key419630%_ _%block419511%_)
                                   (_%key419651%_
                                    (let ((_%owner419643%_ _%h419627%_)
                                          (_%candidate419645%_ _%key419630%_))
                                      _%candidate419645%_)))
                              (##fast-call
                               __hash-get
                               _%h419627%_
                               _%key419651%_))))
                       (if (and _%cached419653%_
                                (let ((__tmp429700 (car _%cached419653%_)))
                                  (##fast-call
                                   andmap__1
                                   eq?
                                   __tmp429700
                                   _%args419512%_)))
                           (cdr _%cached419653%_)
                           (let* ((_%subst419662%_
                                   (map cons
                                        (let ((__tmp429701
                                               (lambda (_%$%g419654419657%_
                                                        _%$%g419655419659%_)
                                                 (cons _%$%g419654419657%_
                                                       _%$%g419655419659%_))))
                                          (##fast-call
                                           foldr__0
                                           __tmp429701
                                           '()
                                           _%$%id419534419583%_))
                                        _%args419512%_))
                                  (_%body419664%_
                                   (let ()
                                     (##fast-call
                                      gxc#apply-expression-subst*__%
                                      '#f
                                      _%subst419662%_
                                      _%$%hd419536419588%_))))
                             (let* ((_%h419676%_ _%inline-cache419036%_)
                                    (_%key419679%_ _%block419511%_)
                                    (_%value419682%_
                                     (cons _%args419512%_ _%body419664%_))
                                    (_%key419704%_
                                     (let ((_%owner419696%_ _%h419676%_)
                                           (_%candidate419698%_ _%key419679%_))
                                       _%candidate419698%_))
                                    (_%value419714%_
                                     (let ((_%owner419706%_ _%h419676%_)
                                           (_%candidate419708%_
                                            _%value419682%_))
                                       _%candidate419708%_)))
                               (##fast-call
                                __hash-put!
                                _%h419676%_
                                _%key419704%_
                                _%value419714%_))
                             _%body419664%_))))
                 (let ()
                   (declare (not safe))
                   (_%$%g419516419542%_ _%$%g419517419545%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g419516419542%_
                                                    _%$%g419517419545%_))))))))
                             (let ()
                               (declare (not safe))
                               (_%$%loop419529419568%_
                                _%$%target419526419563%_
                                '())))
                           (let ()
                             (declare (not safe))
                             (_%$%g419516419542%_ _%$%g419517419545%_))))))
                 (let ()
                   (declare (not safe))
                   (_%$%g419516419542%_ _%$%g419517419545%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g419516419542%_
                                                    _%$%g419517419545%_)))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g419516419542%_
                                                _%$%g419517419545%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g419516419542%_
                                            _%$%g419517419545%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g419516419542%_
                                    _%$%g419517419545%_))))))
                     (declare (not safe))
                     (_%$%g419515419716%_ _%kont419514%_))))
                (_%nonlinear-block?419058%_
                 (lambda (_%block419062%_)
                   (letrec ((_%nonlinear-expr?419064%_
                             (lambda (_%expr419170%_)
                               (let* ((_%__stx428546428547%_ _%expr419170%_)
                                      (_%$%g419176419242%_
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx428546428547%_)))))
                                 (let ((_%__kont428548428549%_ (lambda () '#t))
                                       (_%__kont428550428551%_
                                        (lambda (_%$%g419181419441%_)
                                          (let* ((_%__stx428528428529%_
                                                  _%$%g419181419441%_)
                                                 (_%$%g419459419468%_
                                                  (lambda ()
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%__stx428528428529%_)))))
                                            (let ((_%__kont428530428531%_
                                                   (lambda () '#f))
                                                  (_%__kont428532428533%_
                                                   (lambda () '#t)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%__stx428528428529%_))
                                                  (let ((_%$%e419461419480%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%__stx428528428529%_))))
                                                    (let ((_%$%tl419463419485%_
                                                           (##cdr _%$%e419461419480%_))
                                                          (_%$%hd419462419483%_
                                                           (##car _%$%e419461419480%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#identifier?
                                                             _%$%hd419462419483%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-eq?
                         '%#call
                         _%$%hd419462419483%_))
                      (_%__kont428530428531%_)
                      (_%__kont428532428533%_))
                  (_%__kont428532428533%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont428532428533%_))))))
                                       (_%__kont428554428555%_
                                        (lambda (_%$%g419213419339%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%nonlinear-expr?419064%_
                                             _%$%g419213419339%_))))
                                       (_%__kont428556428557%_
                                        (lambda (_%$%g419223419286%_
                                                 _%$%g419224419287%_
                                                 _%$%g419225419288%_)
                                          (let ((_%$e419307%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%nonlinear-expr?419064%_
                                                    _%$%g419224419287%_))))
                                            (if _%$e419307%_
                                                _%$e419307%_
                                                (let ()
                                                  (declare (not safe))
                                                  (_%nonlinear-expr?419064%_
                                                   _%$%g419223419286%_))))))
                                       (_%__kont428558428559%_
                                        (lambda () '#f)))
                                   (let* ((_%__match428625428626%_
                                           (lambda (_%$%e419226419254%_
                                                    _%$%hd419227419257%_
                                                    _%$%tl419228419259%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-eq?
                                                    '%#if
                                                    _%$%hd419227419257%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl419228419259%_))
                                                     (let ((_%$%e419229419262%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl419228419259%_))))
                                                       (let ((_%$%tl419231419267%_
                                                              (##cdr _%$%e419229419262%_))
                                                             (_%$%hd419230419265%_
                                                              (##car _%$%e419229419262%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl419231419267%_))
                                                             (let ((_%$%e419232419270%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl419231419267%_))))
                       (let ((_%$%tl419234419275%_ (##cdr _%$%e419232419270%_))
                             (_%$%hd419233419273%_
                              (##car _%$%e419232419270%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl419234419275%_))
                             (let ((_%$%e419235419278%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl419234419275%_))))
                               (let ((_%$%tl419237419283%_
                                      (##cdr _%$%e419235419278%_))
                                     (_%$%hd419236419281%_
                                      (##car _%$%e419235419278%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl419237419283%_))
                                     (_%__kont428556428557%_
                                      _%$%hd419236419281%_
                                      _%$%hd419233419273%_
                                      _%$%hd419230419265%_)
                                     (_%__kont428558428559%_))))
                             (_%__kont428558428559%_))))
                     (_%__kont428558428559%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont428558428559%_))
                                                 (_%__kont428558428559%_))))
                                          (_%__match428609428610%_
                                           (lambda (_%$%e419214419315%_
                                                    _%$%hd419215419318%_
                                                    _%$%tl419216419320%_
                                                    _%$%e419217419323%_
                                                    _%$%hd419218419326%_
                                                    _%$%tl419219419328%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl419219419328%_))
                                                 (let ((_%$%e419220419331%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl419219419328%_))))
                                                   (let ((_%$%tl419222419336%_
                                                          (##cdr _%$%e419220419331%_))
                                                         (_%$%hd419221419334%_
                                                          (##car _%$%e419220419331%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl419222419336%_))
                                                         (_%__kont428554428555%_
                                                          _%$%hd419221419334%_)
                                                         (_%__kont428558428559%_))))
                                                 (_%__kont428558428559%_))))
                                          (_%__match428593428594%_
                                           (lambda (_%$%e419182419357%_
                                                    _%$%hd419183419360%_
                                                    _%$%tl419184419362%_
                                                    _%$%e419185419365%_
                                                    _%$%hd419186419368%_
                                                    _%$%tl419187419370%_
                                                    _%__splice428552428553%_
                                                    _%$%target419188419373%_
                                                    _%$%tl419190419375%_)
                                             (letrec ((_%$%loop419191419378%_
                                                       (lambda (_%$%hd419189419381%_)
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%hd419189419381%_))
                                                             (let ((_%$%e419192419384%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%hd419189419381%_))))
                       (let ((_%$%lp-tl419194419389%_
                              (##cdr _%$%e419192419384%_))
                             (_%$%lp-hd419193419387%_
                              (##car _%$%e419192419384%_)))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair?
                                _%$%lp-hd419193419387%_))
                             (let ((_%$%e419195419392%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%lp-hd419193419387%_))))
                               (let ((_%$%tl419197419397%_
                                      (##cdr _%$%e419195419392%_))
                                     (_%$%hd419196419395%_
                                      (##car _%$%e419195419392%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%hd419196419395%_))
                                     (let ((_%$%e419198419400%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%hd419196419395%_))))
                                       (let ((_%$%tl419200419405%_
                                              (##cdr _%$%e419198419400%_))
                                             (_%$%hd419199419403%_
                                              (##car _%$%e419198419400%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl419200419405%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl419197419397%_))
                                                 (let ((_%$%e419201419408%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl419197419397%_))))
                                                   (let ((_%$%tl419203419413%_
                                                          (##cdr _%$%e419201419408%_))
                                                         (_%$%hd419202419411%_
                                                          (##car _%$%e419201419408%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd419202419411%_))
                                                         (let ((_%$%e419204419416%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd419202419411%_))))
                   (let ((_%$%tl419206419421%_ (##cdr _%$%e419204419416%_))
                         (_%$%hd419205419419%_ (##car _%$%e419204419416%_)))
                     (if (let ()
                           (##fast-call gx#identifier? _%$%hd419205419419%_))
                         (if (let ()
                               (##fast-call
                                gx#stx-eq?
                                '%#ref
                                _%$%hd419205419419%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl419206419421%_))
                                 (let ((_%$%e419207419424%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl419206419421%_))))
                                   (let ((_%$%tl419209419429%_
                                          (##cdr _%$%e419207419424%_))
                                         (_%$%hd419208419427%_
                                          (##car _%$%e419207419424%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl419209419429%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl419203419413%_))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%loop419191419378%_
                                                _%$%lp-tl419194419389%_))
                                             (_%__match428609428610%_
                                              _%$%e419182419357%_
                                              _%$%hd419183419360%_
                                              _%$%tl419184419362%_
                                              _%$%e419185419365%_
                                              _%$%hd419186419368%_
                                              _%$%tl419187419370%_))
                                         (_%__match428609428610%_
                                          _%$%e419182419357%_
                                          _%$%hd419183419360%_
                                          _%$%tl419184419362%_
                                          _%$%e419185419365%_
                                          _%$%hd419186419368%_
                                          _%$%tl419187419370%_))))
                                 (_%__match428609428610%_
                                  _%$%e419182419357%_
                                  _%$%hd419183419360%_
                                  _%$%tl419184419362%_
                                  _%$%e419185419365%_
                                  _%$%hd419186419368%_
                                  _%$%tl419187419370%_))
                             (_%__match428609428610%_
                              _%$%e419182419357%_
                              _%$%hd419183419360%_
                              _%$%tl419184419362%_
                              _%$%e419185419365%_
                              _%$%hd419186419368%_
                              _%$%tl419187419370%_))
                         (_%__match428609428610%_
                          _%$%e419182419357%_
                          _%$%hd419183419360%_
                          _%$%tl419184419362%_
                          _%$%e419185419365%_
                          _%$%hd419186419368%_
                          _%$%tl419187419370%_))))
                 (_%__match428609428610%_
                  _%$%e419182419357%_
                  _%$%hd419183419360%_
                  _%$%tl419184419362%_
                  _%$%e419185419365%_
                  _%$%hd419186419368%_
                  _%$%tl419187419370%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__match428609428610%_
                                                  _%$%e419182419357%_
                                                  _%$%hd419183419360%_
                                                  _%$%tl419184419362%_
                                                  _%$%e419185419365%_
                                                  _%$%hd419186419368%_
                                                  _%$%tl419187419370%_))
                                             (_%__match428609428610%_
                                              _%$%e419182419357%_
                                              _%$%hd419183419360%_
                                              _%$%tl419184419362%_
                                              _%$%e419185419365%_
                                              _%$%hd419186419368%_
                                              _%$%tl419187419370%_))))
                                     (_%__match428609428610%_
                                      _%$%e419182419357%_
                                      _%$%hd419183419360%_
                                      _%$%tl419184419362%_
                                      _%$%e419185419365%_
                                      _%$%hd419186419368%_
                                      _%$%tl419187419370%_))))
                             (_%__match428609428610%_
                              _%$%e419182419357%_
                              _%$%hd419183419360%_
                              _%$%tl419184419362%_
                              _%$%e419185419365%_
                              _%$%hd419186419368%_
                              _%$%tl419187419370%_))))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%tl419187419370%_))
                         (let ((_%$%e419210419433%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl419187419370%_))))
                           (let ((_%$%tl419212419438%_
                                  (##cdr _%$%e419210419433%_))
                                 (_%$%hd419211419436%_
                                  (##car _%$%e419210419433%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl419212419438%_))
                                 (_%__kont428550428551%_ _%$%hd419211419436%_)
                                 (_%__kont428558428559%_))))
                         (_%__kont428558428559%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%loop419191419378%_
                                                  _%$%target419188419373%_)))))
                                          (_%__match428577428578%_
                                           (lambda (_%$%e419182419357%_
                                                    _%$%hd419183419360%_
                                                    _%$%tl419184419362%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-eq?
                                                    '%#let-values
                                                    _%$%hd419183419360%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl419184419362%_))
                                                     (let ((_%$%e419185419365%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl419184419362%_))))
                                                       (let ((_%$%tl419187419370%_
                                                              (##cdr _%$%e419185419365%_))
                                                             (_%$%hd419186419368%_
                                                              (##car _%$%e419185419365%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair/null?
                                                                _%$%hd419186419368%_))
                                                             (let ((_%__splice428552428553%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call
                               gx#syntax-split-splice->vector
                               _%$%hd419186419368%_
                               '0))))
                       (let ((_%$%tl419190419375%_
                              (##vector-ref _%__splice428552428553%_ '1))
                             (_%$%target419188419373%_
                              (##vector-ref _%__splice428552428553%_ '0)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl419190419375%_))
                             (_%__match428593428594%_
                              _%$%e419182419357%_
                              _%$%hd419183419360%_
                              _%$%tl419184419362%_
                              _%$%e419185419365%_
                              _%$%hd419186419368%_
                              _%$%tl419187419370%_
                              _%__splice428552428553%_
                              _%$%target419188419373%_
                              _%$%tl419190419375%_)
                             (_%__match428609428610%_
                              _%$%e419182419357%_
                              _%$%hd419183419360%_
                              _%$%tl419184419362%_
                              _%$%e419185419365%_
                              _%$%hd419186419368%_
                              _%$%tl419187419370%_))))
                     (_%__match428609428610%_
                      _%$%e419182419357%_
                      _%$%hd419183419360%_
                      _%$%tl419184419362%_
                      _%$%e419185419365%_
                      _%$%hd419186419368%_
                      _%$%tl419187419370%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont428558428559%_))
                                                 (_%__match428625428626%_
                                                  _%$%e419182419357%_
                                                  _%$%hd419183419360%_
                                                  _%$%tl419184419362%_)))))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%__stx428546428547%_))
                                         (let ((_%$%e419178419498%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%__stx428546428547%_))))
                                           (let ((_%$%tl419180419503%_
                                                  (##cdr _%$%e419178419498%_))
                                                 (_%$%hd419179419501%_
                                                  (##car _%$%e419178419498%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#identifier?
                                                    _%$%hd419179419501%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-eq?
                                                        '%#letrec-values
                                                        _%$%hd419179419501%_))
                                                     (_%__kont428548428549%_)
                                                     (_%__match428577428578%_
                                                      _%$%e419178419498%_
                                                      _%$%hd419179419501%_
                                                      _%$%tl419180419503%_))
                                                 (_%__kont428558428559%_))))
                                         (_%__kont428558428559%_))))))))
                     (let* ((_%kont419066%_ (caddr _%block419062%_))
                            (_%$%g419068419094%_
                             (lambda (_%$%g419069419091%_)
                               (let ()
                                 (declare (not safe))
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%$%g419069419091%_))))
                            (_%$%g419067419167%_
                             (lambda (_%$%g419069419097%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%g419069419097%_))
                                   (let ((_%$%e419072419099%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%g419069419097%_))))
                                     (let ((_%$%hd419073419102%_
                                            (##car _%$%e419072419099%_))
                                           (_%$%tl419074419104%_
                                            (##cdr _%$%e419072419099%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#identifier?
                                              _%$%hd419073419102%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-eq?
                                                  '%#lambda
                                                  _%$%hd419073419102%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl419074419104%_))
                                                   (let ((_%$%e419075419107%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl419074419104%_))))
                                                     (let ((_%$%hd419076419110%_
                                                            (##car _%$%e419075419107%_))
                                                           (_%$%tl419077419112%_
                                                            (##cdr _%$%e419075419107%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair/null?
                                                              _%$%hd419076419110%_))
                                                           (let ((_g429702_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call
                             gx#syntax-split-splice
                             _%$%hd419076419110%_
                             '0))))
                     (begin
                       #!void
                       (let ((_%$%target419078419115%_
                              (##values-ref _g429702_ 0))
                             (_%$%tl419080419117%_ (##values-ref _g429702_ 1)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl419080419117%_))
                             (letrec ((_%$%loop419081419120%_
                                       (lambda (_%$%hd419079419123%_
                                                _%$%id419085419125%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd419079419123%_))
                                             (let ((_%$%e419082419127%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd419079419123%_))))
                                               (let ((_%$%lp-hd419083419130%_
                                                      (##car _%$%e419082419127%_))
                                                     (_%$%lp-tl419084419132%_
                                                      (##cdr _%$%e419082419127%_)))
                                                 (let ((__tmp429703
                                                        (cons _%$%lp-hd419083419130%_
                                                              _%$%id419085419125%_)))
                                                   (declare (not safe))
                                                   (_%$%loop419081419120%_
                                                    _%$%lp-tl419084419132%_
                                                    __tmp429703))))
                                             (let ((_%$%id419086419135%_
                                                    (reverse _%$%id419085419125%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl419077419112%_))
                                                   (let ((_%$%e419087419137%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl419077419112%_))))
                                                     (let ((_%$%hd419088419140%_
                                                            (##car _%$%e419087419137%_))
                                                           (_%$%tl419089419142%_
                                                            (##cdr _%$%e419087419137%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl419089419142%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%nonlinear-expr?419064%_
                                                              _%$%hd419088419140%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%g419068419094%_
                                                              _%$%g419069419097%_)))))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g419068419094%_
                                                      _%$%g419069419097%_))))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%loop419081419120%_
                                  _%$%target419078419115%_
                                  '())))
                             (let ()
                               (declare (not safe))
                               (_%$%g419068419094%_ _%$%g419069419097%_))))))
                   (let ()
                     (declare (not safe))
                     (_%$%g419068419094%_ _%$%g419069419097%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g419068419094%_
                                                      _%$%g419069419097%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g419068419094%_
                                                  _%$%g419069419097%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g419068419094%_
                                              _%$%g419069419097%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g419068419094%_
                                      _%$%g419069419097%_))))))
                       (declare (not safe))
                       (_%$%g419067419167%_ _%kont419066%_))))))
        (let ((__tmp429704
               (lambda ()
                 (let ((__tmp429705
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (_%optimize-e419048%_ _%body418793%_)))))
                   (declare (not safe))
                   (_%do-bind419044%_ _%bind418795%_ __tmp429705)))))
          (declare (not safe))
          (_%do-assert419037%_ _%assert418794%_ __tmp429704)))))
  (define gxc#optimize-match-prune-blocks
    (lambda (_%blocks418634%_ _%konts418635%_)
      (letrec* ((_%rtab418637%_
                 (let () (declare (not safe)) (make-hash-table-eq))))
        (for-each
         (lambda (_%block418641%_)
           (let* ((_%stx418643%_ (caddr _%block418641%_))
                  (_%table418646%_ _%rtab418637%_)
                  (_%table418650%_ _%table418646%_))
             (##fast-call
              gxc#__apply-collect-runtime-refs__%
              '#f
              _%table418650%_
              _%stx418643%_)))
         _%konts418635%_)
        (let _%lp418658%_ ((_%rest418660%_ _%blocks418634%_) (_%r418661%_ '()))
          (let* ((_%$%rest418662418670%_ _%rest418660%_)
                 (_%$%else418664418678%_ (lambda () (reverse _%r418661%_)))
                 (_%$%K418666418781%_
                  (lambda (_%rest418681%_ _%block418682%_)
                    (let* ((_%$%block418683418694%_ _%block418682%_)
                           (_%$%E418685418698%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (error '"No clause matching"
                                       _%$%block418683418694%_
                                       '([name type kont . _])))
                              '#!void))
                           (_%$%K418686418759%_
                            (lambda (_%kont418701%_
                                     _%type418702%_
                                     _%name418703%_)
                              (if (let* ((_%h418719%_ _%rtab418637%_)
                                         (_%key418722%_
                                          (let ()
                                            (##fast-call
                                             gxc#identifier-symbol
                                             _%name418703%_)))
                                         (_%key418743%_
                                          (let ((_%owner418735%_ _%h418719%_)
                                                (_%candidate418737%_
                                                 _%key418722%_))
                                            _%candidate418737%_)))
                                    (##fast-call
                                     __hash-get
                                     _%h418719%_
                                     _%key418743%_))
                                  (begin
                                    (let* ((_%stx418745%_ _%kont418701%_)
                                           (_%table418748%_ _%rtab418637%_)
                                           (_%table418752%_ _%table418748%_))
                                      (##fast-call
                                       gxc#__apply-collect-runtime-refs__%
                                       '#f
                                       _%table418752%_
                                       _%stx418745%_))
                                    (let ((__tmp429706
                                           (cons _%block418682%_ _%r418661%_)))
                                      (declare (not safe))
                                      (_%lp418658%_
                                       _%rest418681%_
                                       __tmp429706)))
                                  (let ()
                                    (declare (not safe))
                                    (_%lp418658%_
                                     _%rest418681%_
                                     _%r418661%_))))))
                      (if (pair? _%$%block418683418694%_)
                          (let ((_%$%hd418687418762%_
                                 (##car _%$%block418683418694%_))
                                (_%$%tl418688418764%_
                                 (##cdr _%$%block418683418694%_)))
                            (let ((_%name418767%_ _%$%hd418687418762%_))
                              (if (pair? _%$%tl418688418764%_)
                                  (let ((_%$%hd418689418769%_
                                         (##car _%$%tl418688418764%_))
                                        (_%$%tl418690418771%_
                                         (##cdr _%$%tl418688418764%_)))
                                    (let ((_%type418774%_
                                           _%$%hd418689418769%_))
                                      (if (pair? _%$%tl418690418771%_)
                                          (let* ((_%$%hd418691418776%_
                                                  (##car _%$%tl418690418771%_))
                                                 (_%kont418779%_
                                                  _%$%hd418691418776%_))
                                            (declare (not safe))
                                            (_%$%K418686418759%_
                                             _%kont418779%_
                                             _%type418774%_
                                             _%name418767%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%E418685418698%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E418685418698%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%E418685418698%_)))))))
            (if (pair? _%$%rest418662418670%_)
                (let ((_%$%hd418667418784%_ (##car _%$%rest418662418670%_))
                      (_%$%tl418668418786%_ (##cdr _%$%rest418662418670%_)))
                  (let* ((_%block418789%_ _%$%hd418667418784%_)
                         (_%rest418791%_ _%$%tl418668418786%_))
                    (declare (not safe))
                    (_%$%K418666418781%_ _%rest418791%_ _%block418789%_)))
                (let () (declare (not safe)) (_%$%else418664418678%_))))))))
  (define gxc#optimize-match-fuse-restart-blocks
    (lambda (_%blocks418504%_ _%konts418505%_)
      (let* ((_%$%blocks418506418522%_ _%blocks418504%_)
             (_%$%else418508418530%_ (lambda () _%blocks418504%_))
             (_%$%K418510418602%_
              (lambda (_%rest418533%_ _%kont418534%_ _%name418535%_)
                (letrec* ((_%rtab418537%_
                           (let () (declare (not safe)) (make-hash-table-eq))))
                  (for-each
                   (lambda (_%block418545%_)
                     (let* ((_%stx418547%_ (caddr _%block418545%_))
                            (_%table418550%_ _%rtab418537%_)
                            (_%table418554%_ _%table418550%_))
                       (##fast-call
                        gxc#__apply-collect-runtime-refs__%
                        '#f
                        _%table418554%_
                        _%stx418547%_)))
                   _%konts418505%_)
                  (if (fx= (let* ((_%h418569%_ _%rtab418537%_)
                                  (_%key418572%_
                                   (let ()
                                     (##fast-call
                                      gxc#identifier-symbol
                                      _%name418535%_)))
                                  (_%key418593%_
                                   (let ((_%owner418585%_ _%h418569%_)
                                         (_%candidate418587%_ _%key418572%_))
                                     _%candidate418587%_)))
                             (##fast-call
                              __hash-ref__case0
                              _%h418569%_
                              _%key418593%_))
                           '1)
                      (let* ((_%rblock418597%_
                              (let ((__tmp429707
                                     (lambda (_%block418595%_)
                                       (let ((__tmp429709
                                              (cons _%name418535%_ '()))
                                             (__tmp429708
                                              (caddr _%block418595%_)))
                                         (##fast-call
                                          gxc#apply-find-var-refs__%
                                          '#f
                                          __tmp429709
                                          __tmp429708)))))
                                (##fast-call
                                 find
                                 __tmp429707
                                 _%konts418505%_)))
                             (_%assert418599%_
                              (gxc#optimize-match-assert-restart
                               _%rblock418597%_
                               _%name418535%_)))
                        (cons (cons _%name418535%_
                                    (cons 'restart:
                                          (cons _%kont418534%_
                                                (cons _%assert418599%_ '()))))
                              _%rest418533%_))
                      _%blocks418504%_)))))
        (if (pair? _%$%blocks418506418522%_)
            (let ((_%$%hd418511418605%_ (##car _%$%blocks418506418522%_))
                  (_%$%tl418512418607%_ (##cdr _%$%blocks418506418522%_)))
              (if (pair? _%$%hd418511418605%_)
                  (let ((_%$%hd418513418610%_ (##car _%$%hd418511418605%_))
                        (_%$%tl418514418612%_ (##cdr _%$%hd418511418605%_)))
                    (let ((_%name418615%_ _%$%hd418513418610%_))
                      (if (pair? _%$%tl418514418612%_)
                          (let ((_%$%hd418515418617%_
                                 (##car _%$%tl418514418612%_))
                                (_%$%tl418516418619%_
                                 (##cdr _%$%tl418514418612%_)))
                            (if (##eq? _%$%hd418515418617%_ 'restart:)
                                (if (pair? _%$%tl418516418619%_)
                                    (let ((_%$%hd418517418622%_
                                           (##car _%$%tl418516418619%_))
                                          (_%$%tl418518418624%_
                                           (##cdr _%$%tl418516418619%_)))
                                      (let ((_%kont418627%_
                                             _%$%hd418517418622%_))
                                        (if (pair? _%$%tl418518418624%_)
                                            (let ((_%$%tl418520418629%_
                                                   (##cdr _%$%tl418518418624%_)))
                                              (if (null? _%$%tl418520418629%_)
                                                  (let ((_%rest418632%_
                                                         _%$%tl418512418607%_))
                                                    (declare (not safe))
                                                    (_%$%K418510418602%_
                                                     _%rest418632%_
                                                     _%kont418627%_
                                                     _%name418615%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else418508418530%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else418508418530%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else418508418530%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else418508418530%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%else418508418530%_)))))
                  (let () (declare (not safe)) (_%$%else418508418530%_))))
            (let () (declare (not safe)) (_%$%else418508418530%_))))))
  (define gxc#optimize-match-assert-restart
    (lambda (_%block417906%_ _%name417907%_)
      (letrec ((_%assert-restart417909%_
                (lambda (_%expr418063%_ _%assert418064%_)
                  (let* ((_%__stx428650428651%_ _%expr418063%_)
                         (_%$%g418070418167%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx428650428651%_)))))
                    (let ((_%__kont428652428653%_
                           (lambda (_%$%g418072418479%_
                                    _%$%g418073418480%_
                                    _%$%g418074418481%_)
                             (let ((_%$e418498%_
                                    (let ((__tmp429710
                                           (cons (cons _%$%g418074418481%_ '#t)
                                                 _%assert418064%_)))
                                      (declare (not safe))
                                      (_%assert-restart417909%_
                                       _%$%g418073418480%_
                                       __tmp429710))))
                               (if _%$e418498%_
                                   _%$e418498%_
                                   (let ((__tmp429711
                                          (cons (cons _%$%g418074418481%_ '#f)
                                                _%assert418064%_)))
                                     (declare (not safe))
                                     (_%assert-restart417909%_
                                      _%$%g418072418479%_
                                      __tmp429711))))))
                          (_%__kont428654428655%_
                           (lambda (_%$%g418087418427%_)
                             (if (let ()
                                   (##fast-call
                                    gxc#compile-free-identifier=?
                                    _%$%g418087418427%_
                                    _%name417907%_))
                                 _%assert418064%_
                                 '#f)))
                          (_%__kont428656428657%_
                           (lambda (_%$%g418100418377%_)
                             (let ()
                               (declare (not safe))
                               (_%assert-restart417909%_
                                _%$%g418100418377%_
                                _%assert418064%_))))
                          (_%__kont428658428659%_
                           (lambda (_%$%g418110418303%_
                                    _%$%g418111418304%_
                                    _%$%g418112418305%_
                                    _%$%g418113418306%_
                                    _%$%g418114418307%_)
                             (let ()
                               (declare (not safe))
                               (_%assert-restart417909%_
                                _%$%g418112418305%_
                                _%assert418064%_))))
                          (_%__kont428664428665%_ (lambda () '#f)))
                      (let* ((_%__match428819428820%_
                              (lambda (_%$%e418115418179%_
                                       _%$%hd418116418182%_
                                       _%$%tl418117418184%_
                                       _%$%e418118418187%_
                                       _%$%hd418119418190%_
                                       _%$%tl418120418192%_
                                       _%$%e418121418195%_
                                       _%$%hd418122418198%_
                                       _%$%tl418123418200%_
                                       _%$%e418124418203%_
                                       _%$%hd418125418206%_
                                       _%$%tl418126418208%_
                                       _%$%e418127418211%_
                                       _%$%hd418128418214%_
                                       _%$%tl418129418216%_
                                       _%$%e418130418219%_
                                       _%$%hd418131418222%_
                                       _%$%tl418132418224%_
                                       _%$%e418133418227%_
                                       _%$%hd418134418230%_
                                       _%$%tl418135418232%_
                                       _%$%e418136418235%_
                                       _%$%hd418137418238%_
                                       _%$%tl418138418240%_
                                       _%__splice428660428661%_
                                       _%$%target418139418243%_
                                       _%$%tl418141418245%_)
                                (letrec ((_%$%loop418142418248%_
                                          (lambda (_%$%hd418140418251%_
                                                   _%$%id418146418253%_)
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd418140418251%_))
                                                (let ((_%$%e418143418255%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd418140418251%_))))
                                                  (let ((_%$%lp-tl418145418260%_
                                                         (##cdr _%$%e418143418255%_))
                                                        (_%$%lp-hd418144418258%_
                                                         (##car _%$%e418143418255%_)))
                                                    (let ((__tmp429712
                                                           (cons _%$%lp-hd418144418258%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%id418146418253%_)))
              (declare (not safe))
              (_%$%loop418142418248%_ _%$%lp-tl418145418260%_ __tmp429712))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%id418147418263%_
                                                       (reverse _%$%id418146418253%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl418138418240%_))
                                                      (let ((_%$%e418148418265%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl418138418240%_))))
                                                        (let ((_%$%tl418150418270%_
                                                               (##cdr _%$%e418148418265%_))
                                                              (_%$%hd418149418268%_
                                                               (##car _%$%e418148418265%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl418150418270%_))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl418132418224%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair/null?
                                 _%$%tl418123418200%_))
                              (let ((_%__splice428662428663%_
                                     (let ()
                                       (##fast-call
                                        gx#syntax-split-splice->vector
                                        _%$%tl418123418200%_
                                        '0))))
                                (let ((_%$%tl418153418275%_
                                       (##vector-ref
                                        _%__splice428662428663%_
                                        '1))
                                      (_%$%target418151418273%_
                                       (##vector-ref
                                        _%__splice428662428663%_
                                        '0)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl418153418275%_))
                                      (letrec ((_%$%loop418154418278%_
                                                (lambda (_%$%hd418152418281%_
                                                         _%$%bind418158418283%_)
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd418152418281%_))
                                                      (let ((_%$%e418155418285%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd418152418281%_))))
                                                        (let ((_%$%lp-tl418157418290%_
                                                               (##cdr _%$%e418155418285%_))
                                                              (_%$%lp-hd418156418288%_
                                                               (##car _%$%e418155418285%_)))
                                                          (let ((__tmp429713
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd418156418288%_
                               _%$%bind418158418283%_)))
                    (declare (not safe))
                    (_%$%loop418154418278%_
                     _%$%lp-tl418157418290%_
                     __tmp429713))))
              (let ((_%$%bind418159418293%_ (reverse _%$%bind418158418283%_)))
                (if (let () (##fast-call gx#stx-pair? _%$%tl418120418192%_))
                    (let ((_%$%e418160418295%_
                           (let ()
                             (##fast-call gx#stx-e _%$%tl418120418192%_))))
                      (let ((_%$%tl418162418300%_ (##cdr _%$%e418160418295%_))
                            (_%$%hd418161418298%_ (##car _%$%e418160418295%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl418162418300%_))
                            (_%__kont428658428659%_
                             _%$%hd418161418298%_
                             _%$%bind418159418293%_
                             _%$%hd418149418268%_
                             _%$%id418147418263%_
                             _%$%hd418128418214%_)
                            (_%__kont428664428665%_))))
                    (_%__kont428664428665%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop418154418278%_
                                           _%$%target418151418273%_
                                           '())))
                                      (_%__kont428664428665%_))))
                              (_%__kont428664428665%_))
                          (_%__kont428664428665%_))
                      (_%__kont428664428665%_))))
              (_%__kont428664428665%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop418142418248%_
                                     _%$%target418139418243%_
                                     '())))))
                             (_%__match428761428762%_
                              (lambda (_%$%e418115418179%_
                                       _%$%hd418116418182%_
                                       _%$%tl418117418184%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#letrec-values
                                       _%$%hd418116418182%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl418117418184%_))
                                        (let ((_%$%e418118418187%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl418117418184%_))))
                                          (let ((_%$%tl418120418192%_
                                                 (##cdr _%$%e418118418187%_))
                                                (_%$%hd418119418190%_
                                                 (##car _%$%e418118418187%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd418119418190%_))
                                                (let ((_%$%e418121418195%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd418119418190%_))))
                                                  (let ((_%$%tl418123418200%_
                                                         (##cdr _%$%e418121418195%_))
                                                        (_%$%hd418122418198%_
                                                         (##car _%$%e418121418195%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd418122418198%_))
                                                        (let ((_%$%e418124418203%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd418122418198%_))))
                  (let ((_%$%tl418126418208%_ (##cdr _%$%e418124418203%_))
                        (_%$%hd418125418206%_ (##car _%$%e418124418203%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd418125418206%_))
                        (let ((_%$%e418127418211%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd418125418206%_))))
                          (let ((_%$%tl418129418216%_
                                 (##cdr _%$%e418127418211%_))
                                (_%$%hd418128418214%_
                                 (##car _%$%e418127418211%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl418129418216%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl418126418208%_))
                                    (let ((_%$%e418130418219%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl418126418208%_))))
                                      (let ((_%$%tl418132418224%_
                                             (##cdr _%$%e418130418219%_))
                                            (_%$%hd418131418222%_
                                             (##car _%$%e418130418219%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd418131418222%_))
                                            (let ((_%$%e418133418227%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd418131418222%_))))
                                              (let ((_%$%tl418135418232%_
                                                     (##cdr _%$%e418133418227%_))
                                                    (_%$%hd418134418230%_
                                                     (##car _%$%e418133418227%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd418134418230%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '%#lambda
                                                           _%$%hd418134418230%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl418135418232%_))
                                                            (let ((_%$%e418136418235%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl418135418232%_))))
                      (let ((_%$%tl418138418240%_ (##cdr _%$%e418136418235%_))
                            (_%$%hd418137418238%_ (##car _%$%e418136418235%_)))
                        (if (let ()
                              (##fast-call
                               gx#stx-pair/null?
                               _%$%hd418137418238%_))
                            (let ((_%__splice428660428661%_
                                   (let ()
                                     (##fast-call
                                      gx#syntax-split-splice->vector
                                      _%$%hd418137418238%_
                                      '0))))
                              (let ((_%$%tl418141418245%_
                                     (##vector-ref
                                      _%__splice428660428661%_
                                      '1))
                                    (_%$%target418139418243%_
                                     (##vector-ref
                                      _%__splice428660428661%_
                                      '0)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl418141418245%_))
                                    (_%__match428819428820%_
                                     _%$%e418115418179%_
                                     _%$%hd418116418182%_
                                     _%$%tl418117418184%_
                                     _%$%e418118418187%_
                                     _%$%hd418119418190%_
                                     _%$%tl418120418192%_
                                     _%$%e418121418195%_
                                     _%$%hd418122418198%_
                                     _%$%tl418123418200%_
                                     _%$%e418124418203%_
                                     _%$%hd418125418206%_
                                     _%$%tl418126418208%_
                                     _%$%e418127418211%_
                                     _%$%hd418128418214%_
                                     _%$%tl418129418216%_
                                     _%$%e418130418219%_
                                     _%$%hd418131418222%_
                                     _%$%tl418132418224%_
                                     _%$%e418133418227%_
                                     _%$%hd418134418230%_
                                     _%$%tl418135418232%_
                                     _%$%e418136418235%_
                                     _%$%hd418137418238%_
                                     _%$%tl418138418240%_
                                     _%__splice428660428661%_
                                     _%$%target418139418243%_
                                     _%$%tl418141418245%_)
                                    (_%__kont428664428665%_))))
                            (_%__kont428664428665%_))))
                    (_%__kont428664428665%_))
                (_%__kont428664428665%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont428664428665%_))))
                                            (_%__kont428664428665%_))))
                                    (_%__kont428664428665%_))
                                (_%__kont428664428665%_))))
                        (_%__kont428664428665%_))))
                (_%__kont428664428665%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont428664428665%_))))
                                        (_%__kont428664428665%_))
                                    (_%__kont428664428665%_))))
                             (_%__match428737428738%_
                              (lambda (_%$%e418101418353%_
                                       _%$%hd418102418356%_
                                       _%$%tl418103418358%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#let-values
                                       _%$%hd418102418356%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl418103418358%_))
                                        (let ((_%$%e418104418361%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl418103418358%_))))
                                          (let ((_%$%tl418106418366%_
                                                 (##cdr _%$%e418104418361%_))
                                                (_%$%hd418105418364%_
                                                 (##car _%$%e418104418361%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl418106418366%_))
                                                (let ((_%$%e418107418369%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl418106418366%_))))
                                                  (let ((_%$%tl418109418374%_
                                                         (##cdr _%$%e418107418369%_))
                                                        (_%$%hd418108418372%_
                                                         (##car _%$%e418107418369%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl418109418374%_))
                                                        (_%__kont428656428657%_
                                                         _%$%hd418108418372%_)
                                                        (_%__kont428664428665%_))))
                                                (_%__kont428664428665%_))))
                                        (_%__kont428664428665%_))
                                    (_%__match428761428762%_
                                     _%$%e418101418353%_
                                     _%$%hd418102418356%_
                                     _%$%tl418103418358%_))))
                             (_%__match428703428704%_
                              (lambda (_%$%e418088418395%_
                                       _%$%hd418089418398%_
                                       _%$%tl418090418400%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#call
                                       _%$%hd418089418398%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl418090418400%_))
                                        (let ((_%$%e418091418403%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl418090418400%_))))
                                          (let ((_%$%tl418093418408%_
                                                 (##cdr _%$%e418091418403%_))
                                                (_%$%hd418092418406%_
                                                 (##car _%$%e418091418403%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd418092418406%_))
                                                (let ((_%$%e418094418411%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd418092418406%_))))
                                                  (let ((_%$%tl418096418416%_
                                                         (##cdr _%$%e418094418411%_))
                                                        (_%$%hd418095418414%_
                                                         (##car _%$%e418094418411%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd418095418414%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#ref
                                                               _%$%hd418095418414%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl418096418416%_))
                        (let ((_%$%e418097418419%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl418096418416%_))))
                          (let ((_%$%tl418099418424%_
                                 (##cdr _%$%e418097418419%_))
                                (_%$%hd418098418422%_
                                 (##car _%$%e418097418419%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl418099418424%_))
                                (_%__kont428654428655%_ _%$%hd418098418422%_)
                                (_%__kont428664428665%_))))
                        (_%__kont428664428665%_))
                    (_%__kont428664428665%_))
                (_%__kont428664428665%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont428664428665%_))))
                                        (_%__kont428664428665%_))
                                    (_%__match428737428738%_
                                     _%$%e418088418395%_
                                     _%$%hd418089418398%_
                                     _%$%tl418090418400%_)))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx428650428651%_))
                            (let ((_%$%e418075418447%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx428650428651%_))))
                              (let ((_%$%tl418077418452%_
                                     (##cdr _%$%e418075418447%_))
                                    (_%$%hd418076418450%_
                                     (##car _%$%e418075418447%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd418076418450%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#if
                                           _%$%hd418076418450%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl418077418452%_))
                                            (let ((_%$%e418078418455%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl418077418452%_))))
                                              (let ((_%$%tl418080418460%_
                                                     (##cdr _%$%e418078418455%_))
                                                    (_%$%hd418079418458%_
                                                     (##car _%$%e418078418455%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl418080418460%_))
                                                    (let ((_%$%e418081418463%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl418080418460%_))))
                                                      (let ((_%$%tl418083418468%_
                                                             (##cdr _%$%e418081418463%_))
                                                            (_%$%hd418082418466%_
                                                             (##car _%$%e418081418463%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl418083418468%_))
                                                            (let ((_%$%e418084418471%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl418083418468%_))))
                      (let ((_%$%tl418086418476%_ (##cdr _%$%e418084418471%_))
                            (_%$%hd418085418474%_ (##car _%$%e418084418471%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl418086418476%_))
                            (_%__kont428652428653%_
                             _%$%hd418085418474%_
                             _%$%hd418082418466%_
                             _%$%hd418079418458%_)
                            (_%__kont428664428665%_))))
                    (_%__kont428664428665%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont428664428665%_))))
                                            (_%__kont428664428665%_))
                                        (_%__match428703428704%_
                                         _%$%e418075418447%_
                                         _%$%hd418076418450%_
                                         _%$%tl418077418452%_))
                                    (_%__kont428664428665%_))))
                            (_%__kont428664428665%_))))))))
        (let* ((_%$%block417910417923%_ _%block417906%_)
               (_%$%E417912417927%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"No clause matching"
                           _%$%block417910417923%_
                           '([_ _ kont assert . maybe-bind])))
                  '#!void))
               (_%$%K417913418038%_
                (lambda (_%maybe-bind417930%_ _%assert417931%_ _%kont417932%_)
                  (let* ((_%$%g417934417960%_
                          (lambda (_%$%g417935417957%_)
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g417935417957%_))))
                         (_%$%g417933418035%_
                          (lambda (_%$%g417935417963%_)
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%g417935417963%_))
                                (let ((_%$%e417938417965%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g417935417963%_))))
                                  (let ((_%$%hd417939417968%_
                                         (##car _%$%e417938417965%_))
                                        (_%$%tl417940417970%_
                                         (##cdr _%$%e417938417965%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd417939417968%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#lambda
                                               _%$%hd417939417968%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl417940417970%_))
                                                (let ((_%$%e417941417973%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl417940417970%_))))
                                                  (let ((_%$%hd417942417976%_
                                                         (##car _%$%e417941417973%_))
                                                        (_%$%tl417943417978%_
                                                         (##cdr _%$%e417941417973%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair/null?
                                                           _%$%hd417942417976%_))
                                                        (let ((_g429714_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call
                          gx#syntax-split-splice
                          _%$%hd417942417976%_
                          '0))))
                  (begin
                    #!void
                    (let ((_%$%target417944417981%_ (##values-ref _g429714_ 0))
                          (_%$%tl417946417983%_ (##values-ref _g429714_ 1)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl417946417983%_))
                          (letrec ((_%$%loop417947417986%_
                                    (lambda (_%$%hd417945417989%_
                                             _%$%id417951417991%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%hd417945417989%_))
                                          (let ((_%$%e417948417993%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%hd417945417989%_))))
                                            (let ((_%$%lp-hd417949417996%_
                                                   (##car _%$%e417948417993%_))
                                                  (_%$%lp-tl417950417998%_
                                                   (##cdr _%$%e417948417993%_)))
                                              (let ((__tmp429715
                                                     (cons _%$%lp-hd417949417996%_
                                                           _%$%id417951417991%_)))
                                                (declare (not safe))
                                                (_%$%loop417947417986%_
                                                 _%$%lp-tl417950417998%_
                                                 __tmp429715))))
                                          (let ((_%$%id417952418001%_
                                                 (reverse _%$%id417951417991%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl417943417978%_))
                                                (let ((_%$%e417953418003%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl417943417978%_))))
                                                  (let ((_%$%hd417954418006%_
                                                         (##car _%$%e417953418003%_))
                                                        (_%$%tl417955418008%_
                                                         (##cdr _%$%e417953418003%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl417955418008%_))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%assert-restart417909%_
                                                           _%$%hd417954418006%_
                                                           _%assert417931%_))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g417934417960%_
                                                           _%$%g417935417963%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g417934417960%_
                                                   _%$%g417935417963%_))))))))
                            (let ()
                              (declare (not safe))
                              (_%$%loop417947417986%_
                               _%$%target417944417981%_
                               '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g417934417960%_ _%$%g417935417963%_))))))
                (let ()
                  (declare (not safe))
                  (_%$%g417934417960%_ _%$%g417935417963%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g417934417960%_
                                                   _%$%g417935417963%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g417934417960%_
                                               _%$%g417935417963%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g417934417960%_
                                           _%$%g417935417963%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g417934417960%_
                                   _%$%g417935417963%_))))))
                    (declare (not safe))
                    (_%$%g417933418035%_ _%kont417932%_)))))
          (if (pair? _%$%block417910417923%_)
              (let ((_%$%tl417915418041%_ (##cdr _%$%block417910417923%_)))
                (if (pair? _%$%tl417915418041%_)
                    (let ((_%$%tl417917418044%_ (##cdr _%$%tl417915418041%_)))
                      (if (pair? _%$%tl417917418044%_)
                          (let ((_%$%hd417918418047%_
                                 (##car _%$%tl417917418044%_))
                                (_%$%tl417919418049%_
                                 (##cdr _%$%tl417917418044%_)))
                            (let ((_%kont418052%_ _%$%hd417918418047%_))
                              (if (pair? _%$%tl417919418049%_)
                                  (let ((_%$%hd417920418054%_
                                         (##car _%$%tl417919418049%_))
                                        (_%$%tl417921418056%_
                                         (##cdr _%$%tl417919418049%_)))
                                    (let* ((_%assert418059%_
                                            _%$%hd417920418054%_)
                                           (_%maybe-bind418061%_
                                            _%$%tl417921418056%_))
                                      (declare (not safe))
                                      (_%$%K417913418038%_
                                       _%maybe-bind418061%_
                                       _%assert418059%_
                                       _%kont418052%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E417912417927%_)))))
                          (let () (declare (not safe)) (_%$%E417912417927%_))))
                    (let () (declare (not safe)) (_%$%E417912417927%_))))
              (let () (declare (not safe)) (_%$%E417912417927%_)))))))
  (define gxc#optimize-syntax-case
    (lambda (_%stx417538%_)
      (let* ((_%$%g417540417570%_
              (lambda (_%$%g417541417567%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g417541417567%_))))
             (_%$%g417539417903%_
              (lambda (_%$%g417541417573%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g417541417573%_))
                    (let ((_%$%e417545417575%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g417541417573%_))))
                      (let ((_%$%hd417546417578%_ (##car _%$%e417545417575%_))
                            (_%$%tl417547417580%_ (##cdr _%$%e417545417575%_)))
                        (if (let ()
                              (##fast-call
                               gx#identifier?
                               _%$%hd417546417578%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-eq?
                                   '%#let-values
                                   _%$%hd417546417578%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl417547417580%_))
                                    (let ((_%$%e417548417583%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl417547417580%_))))
                                      (let ((_%$%hd417549417586%_
                                             (##car _%$%e417548417583%_))
                                            (_%$%tl417550417588%_
                                             (##cdr _%$%e417548417583%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd417549417586%_))
                                            (let ((_%$%e417551417591%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd417549417586%_))))
                                              (let ((_%$%hd417552417594%_
                                                     (##car _%$%e417551417591%_))
                                                    (_%$%tl417553417596%_
                                                     (##cdr _%$%e417551417591%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd417552417594%_))
                                                    (let ((_%$%e417554417599%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd417552417594%_))))
                                                      (let ((_%$%hd417555417602%_
                                                             (##car _%$%e417554417599%_))
                                                            (_%$%tl417556417604%_
                                                             (##cdr _%$%e417554417599%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%hd417555417602%_))
                                                            (let ((_%$%e417557417607%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%hd417555417602%_))))
                      (let ((_%$%hd417558417610%_ (##car _%$%e417557417607%_))
                            (_%$%tl417559417612%_ (##cdr _%$%e417557417607%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl417559417612%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl417556417604%_))
                                (let ((_%$%e417560417615%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl417556417604%_))))
                                  (let ((_%$%hd417561417618%_
                                         (##car _%$%e417560417615%_))
                                        (_%$%tl417562417620%_
                                         (##cdr _%$%e417560417615%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl417562417620%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl417553417596%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl417550417588%_))
                                                (let ((_%$%e417563417623%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl417550417588%_))))
                                                  (let ((_%$%hd417564417626%_
                                                         (##car _%$%e417563417623%_))
                                                        (_%$%tl417565417628%_
                                                         (##cdr _%$%e417563417623%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl417565417628%_))
                                                        (let _%lp417657%_ ((_%body417659%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    _%$%hd417564417626%_)
                                   (_%clauses417660%_ '()))
                  (let* ((_%__stx428822428823%_ _%body417659%_)
                         (_%$%g417663417710%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx428822428823%_)))))
                    (let ((_%__kont428824428825%_
                           (lambda (_%$%g417665417875%_
                                    _%$%g417666417876%_
                                    _%$%g417667417877%_)
                             (let ((__tmp429716
                                    (cons (cons _%$%g417667417877%_
                                                (let ()
                                                  (##fast-call
                                                   gxc#compile-e__0
                                                   _%$%g417666417876%_)))
                                          _%clauses417660%_)))
                               (declare (not safe))
                               (_%lp417657%_
                                _%$%g417665417875%_
                                __tmp429716))))
                          (_%__kont428826428827%_
                           (lambda (_%$%g417689417755%_ _%$%g417690417756%_)
                             (let ((_%$e417777%_ (length _%clauses417660%_)))
                               (if (eq? '0 _%$e417777%_)
                                   (let ((__tmp429717
                                          (cons '%#let-values
                                                (cons (cons (cons (cons _%$%hd417558417610%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '())
                          (cons _%$%hd417561417618%_ '()))
                    '())
              (cons (let () (##fast-call gxc#compile-e__0 _%body417659%_))
                    '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (##fast-call
                                      gxc#xform-wrap-source
                                      __tmp429717
                                      _%stx417538%_))
                                   (if (eq? '1 _%$e417777%_)
                                       (let* ((_%$%clauses417779417788%_
                                               _%clauses417660%_)
                                              (_%$%E417781417791%_
                                               (lambda ()
                                                 (let ()
                                                   (declare (not safe))
                                                   (error '"No clause matching"
                                                          _%$%clauses417779417788%_
                                                          '([[clause
                                                              .
                                                              clause-lambda]])))
                                                 '#!void))
                                              (_%$%K417782417797%_
                                               (lambda (_%clause-lambda417794%_
                                                        _%clause417795%_)
                                                 (let ((__tmp429718
                                                        (cons '%#let-values
                                                              (cons (cons (cons (cons _%$%hd417558417610%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                              '())
                                        (cons _%$%hd417561417618%_ '()))
                                  '())
                            (cons (cons '%#let-values
                                        (cons (cons (cons (cons _%clause417795%_
                                                                '())
                                                          (cons _%clause-lambda417794%_
                                                                '()))
                                                    '())
                                              (cons (let ()
                                                      (##fast-call
                                                       gxc#compile-e__0
                                                       _%body417659%_))
                                                    '())))
                                  '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    gxc#xform-wrap-source
                                                    __tmp429718
                                                    _%stx417538%_)))))
                                         (if (pair? _%$%clauses417779417788%_)
                                             (let ((_%$%hd417783417800%_
                                                    (##car _%$%clauses417779417788%_))
                                                   (_%$%tl417784417802%_
                                                    (##cdr _%$%clauses417779417788%_)))
                                               (if (pair? _%$%hd417783417800%_)
                                                   (let ((_%$%hd417785417805%_
                                                          (##car _%$%hd417783417800%_))
                                                         (_%$%tl417786417807%_
                                                          (##cdr _%$%hd417783417800%_)))
                                                     (let* ((_%clause417810%_
                                                             _%$%hd417785417805%_)
                                                            (_%clause-lambda417812%_
                                                             _%$%tl417786417807%_))
                                                       (if (null? _%$%tl417784417802%_)
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%K417782417797%_
                                                              _%clause-lambda417812%_
                                                              _%clause417810%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%E417781417791%_)))))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%E417781417791%_))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%E417781417791%_))))
                                       (gxc#optimize-syntax-case-body
                                        _%stx417538%_
                                        (let ()
                                          (##fast-call
                                           gxc#compile-e__0
                                           _%$%g417689417755%_))
                                        (cons _%$%hd417558417610%_
                                              _%$%hd417561417618%_)
                                        _%clauses417660%_)))))))
                      (let ((_%__match428889428890%_
                             (lambda (_%$%e417691417715%_
                                      _%$%hd417692417718%_
                                      _%$%tl417693417720%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-eq?
                                      '%#call
                                      _%$%hd417692417718%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%tl417693417720%_))
                                       (let ((_%$%e417694417723%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%tl417693417720%_))))
                                         (let ((_%$%tl417696417728%_
                                                (##cdr _%$%e417694417723%_))
                                               (_%$%hd417695417726%_
                                                (##car _%$%e417694417723%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%hd417695417726%_))
                                               (let ((_%$%e417697417731%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%hd417695417726%_))))
                                                 (let ((_%$%tl417699417736%_
                                                        (##cdr _%$%e417697417731%_))
                                                       (_%$%hd417698417734%_
                                                        (##car _%$%e417697417731%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#identifier?
                                                          _%$%hd417698417734%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-eq?
                                                              '%#ref
                                                              _%$%hd417698417734%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%tl417699417736%_))
                       (let ((_%$%e417700417739%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl417699417736%_))))
                         (let ((_%$%tl417702417744%_
                                (##cdr _%$%e417700417739%_))
                               (_%$%hd417701417742%_
                                (##car _%$%e417700417739%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl417702417744%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%tl417696417728%_))
                                   (let ((_%$%e417703417747%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%tl417696417728%_))))
                                     (let ((_%$%tl417705417752%_
                                            (##cdr _%$%e417703417747%_))
                                           (_%$%hd417704417750%_
                                            (##car _%$%e417703417747%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-null?
                                              _%$%tl417705417752%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%__kont428826428827%_
                                              _%$%hd417704417750%_
                                              _%$%hd417701417742%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g417663417710%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g417663417710%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g417663417710%_)))))
                       (let () (declare (not safe)) (_%$%g417663417710%_)))
                   (let () (declare (not safe)) (_%$%g417663417710%_)))
               (let () (declare (not safe)) (_%$%g417663417710%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g417663417710%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g417663417710%_)))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g417663417710%_))))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx428822428823%_))
                            (let ((_%$%e417668417819%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx428822428823%_))))
                              (let ((_%$%tl417670417824%_
                                     (##cdr _%$%e417668417819%_))
                                    (_%$%hd417669417822%_
                                     (##car _%$%e417668417819%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd417669417822%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#let-values
                                           _%$%hd417669417822%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl417670417824%_))
                                            (let ((_%$%e417671417827%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl417670417824%_))))
                                              (let ((_%$%tl417673417832%_
                                                     (##cdr _%$%e417671417827%_))
                                                    (_%$%hd417672417830%_
                                                     (##car _%$%e417671417827%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd417672417830%_))
                                                    (let ((_%$%e417674417835%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd417672417830%_))))
                                                      (let ((_%$%tl417676417840%_
                                                             (##cdr _%$%e417674417835%_))
                                                            (_%$%hd417675417838%_
                                                             (##car _%$%e417674417835%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%hd417675417838%_))
                                                            (let ((_%$%e417677417843%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%hd417675417838%_))))
                      (let ((_%$%tl417679417848%_ (##cdr _%$%e417677417843%_))
                            (_%$%hd417678417846%_ (##car _%$%e417677417843%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd417678417846%_))
                            (let ((_%$%e417680417851%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd417678417846%_))))
                              (let ((_%$%tl417682417856%_
                                     (##cdr _%$%e417680417851%_))
                                    (_%$%hd417681417854%_
                                     (##car _%$%e417680417851%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl417682417856%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl417679417848%_))
                                        (let ((_%$%e417683417859%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl417679417848%_))))
                                          (let ((_%$%tl417685417864%_
                                                 (##cdr _%$%e417683417859%_))
                                                (_%$%hd417684417862%_
                                                 (##car _%$%e417683417859%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl417685417864%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl417676417840%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl417673417832%_))
                                                        (let ((_%$%e417686417867%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl417673417832%_))))
                  (let ((_%$%tl417688417872%_ (##cdr _%$%e417686417867%_))
                        (_%$%hd417687417870%_ (##car _%$%e417686417867%_)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl417688417872%_))
                        (let ()
                          (declare (not safe))
                          (_%__kont428824428825%_
                           _%$%hd417687417870%_
                           _%$%hd417684417862%_
                           _%$%hd417681417854%_))
                        (let () (declare (not safe)) (_%$%g417663417710%_)))))
                (let () (declare (not safe)) (_%$%g417663417710%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g417663417710%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g417663417710%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g417663417710%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g417663417710%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g417663417710%_)))))
                    (let () (declare (not safe)) (_%$%g417663417710%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g417663417710%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g417663417710%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%__match428889428890%_
                                           _%$%e417668417819%_
                                           _%$%hd417669417822%_
                                           _%$%tl417670417824%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g417663417710%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g417663417710%_)))))))
                (let ()
                  (declare (not safe))
                  (_%$%g417540417570%_ _%$%g417541417573%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g417540417570%_
                                                   _%$%g417541417573%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g417540417570%_
                                               _%$%g417541417573%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g417540417570%_
                                           _%$%g417541417573%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g417540417570%_ _%$%g417541417573%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g417540417570%_ _%$%g417541417573%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g417540417570%_ _%$%g417541417573%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g417540417570%_
                                                       _%$%g417541417573%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g417540417570%_
                                               _%$%g417541417573%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g417540417570%_
                                       _%$%g417541417573%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g417540417570%_ _%$%g417541417573%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g417540417570%_ _%$%g417541417573%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g417540417570%_ _%$%g417541417573%_))))))
        (declare (not safe))
        (_%$%g417539417903%_ _%stx417538%_))))
  (define gxc#optimize-syntax-case-body
    (lambda (_%stx417466%_ _%expr417467%_ _%negation417468%_ _%clauses417469%_)
      (letrec ((_%normalize417471%_
                (lambda (_%clauses417499%_)
                  (let* ((_%$%clauses417500417509%_ _%clauses417499%_)
                         (_%$%E417502417512%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (error '"No clause matching"
                                     _%$%clauses417500417509%_
                                     '([[id . kont] . rest])))
                            '#!void))
                         (_%$%K417503417519%_
                          (lambda (_%rest417515%_ _%kont417516%_ _%id417517%_)
                            (cons (cons '#f _%kont417516%_) _%rest417515%_))))
                    (if (pair? _%$%clauses417500417509%_)
                        (let ((_%$%hd417504417522%_
                               (##car _%$%clauses417500417509%_))
                              (_%$%tl417505417524%_
                               (##cdr _%$%clauses417500417509%_)))
                          (if (pair? _%$%hd417504417522%_)
                              (let ((_%$%hd417506417527%_
                                     (##car _%$%hd417504417522%_))
                                    (_%$%tl417507417529%_
                                     (##cdr _%$%hd417504417522%_)))
                                (let* ((_%id417532%_ _%$%hd417506417527%_)
                                       (_%kont417534%_ _%$%tl417507417529%_)
                                       (_%rest417536%_ _%$%tl417505417524%_))
                                  (declare (not safe))
                                  (_%$%K417503417519%_
                                   _%rest417536%_
                                   _%kont417534%_
                                   _%id417532%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%E417502417512%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%E417502417512%_)))))))
        (let ((__tmp429720
               (lambda ()
                 (let* ((_%id417474%_
                         (let ((__tmp429721 (##gensym '__stx)))
                           (##fast-call make-symbol__0 __tmp429721)))
                        (_%id417476%_
                         (let ()
                           (##fast-call gx#core-quote-syntax__0 _%id417474%_)))
                        (_%_417478%_
                         (let ()
                           (##fast-call
                            gxc#compile-bind-runtime!
                            _%id417476%_)))
                        (_g429722_
                         (gxc#optimize-syntax-case-clauses
                          _%clauses417469%_
                          (car _%negation417468%_))))
                   (begin
                     #!void
                     (let ((_%clauses417480%_ (##values-ref _g429722_ 0))
                           (_%konts417481%_ (##values-ref _g429722_ 1)))
                       (let* ((_%clauses417490%_
                               (map (lambda (_%$%g417482417485%_
                                             _%$%g417483417487%_)
                                      (gxc#optimize-syntax-case-closure
                                       _%$%g417482417485%_
                                       _%$%g417483417487%_
                                       _%id417476%_))
                                    _%clauses417480%_
                                    (append (map car (cdr _%clauses417480%_))
                                            (cons (car _%negation417468%_)
                                                  '()))))
                              (_%clauses417492%_
                               (let ()
                                 (declare (not safe))
                                 (_%normalize417471%_ _%clauses417490%_)))
                              (_%negation417494%_
                               (gxc#optimize-syntax-case-closure
                                _%negation417468%_
                                '#f
                                _%id417476%_))
                              (_%body417496%_
                               (gxc#optimize-match-body
                                _%stx417466%_
                                _%negation417494%_
                                _%clauses417492%_
                                _%konts417481%_))
                              (__tmp429723
                               (cons '%#let-values
                                     (cons (cons (cons (cons _%id417476%_ '())
                                                       (cons _%expr417467%_
                                                             '()))
                                                 '())
                                           (cons _%body417496%_ '())))))
                         (##fast-call
                          gxc#xform-wrap-source
                          __tmp429723
                          _%stx417466%_)))))))
              (__tmp429719
               (let ((__obj429574
                      (##structure gx#local-context::t '#f '#f '#f '#f '#f)))
                 (let () (##fast-call gx#local-context:::init!__0 __obj429574))
                 __obj429574)))
          (##fast-call
           call-with-parameters__1
           __tmp429720
           gx#current-expander-context
           __tmp429719)))))
  (define gxc#optimize-syntax-case-clauses
    (lambda (_%clauses416229%_ _%negation-id416230%_)
      (letrec ((_%xform-e416232%_
                (lambda (_%expr416614%_
                         _%kont-id416615%_
                         _%kont-box416616%_
                         _%negation-id416617%_)
                  (let* ((_%__stx429024429025%_ _%expr416614%_)
                         (_%$%g416623416756%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx429024429025%_)))))
                    (let ((_%__kont429026429027%_
                           (lambda (_%$%g416625417442%_
                                    _%$%g416626417443%_
                                    _%$%g416627417444%_)
                             (let ((_%K417461%_
                                    (let ()
                                      (declare (not safe))
                                      (_%xform-e416232%_
                                       _%$%g416626417443%_
                                       _%kont-id416615%_
                                       _%kont-box416616%_
                                       _%negation-id416617%_))))
                               (cons '%#if
                                     (cons _%$%g416627417444%_
                                           (cons _%K417461%_
                                                 (cons _%$%g416625417442%_
                                                       '())))))))
                          (_%__kont429028429029%_
                           (lambda (_%$%g416640417357%_
                                    _%$%g416641417358%_
                                    _%$%g416642417359%_
                                    _%$%g416643417360%_
                                    _%$%g416644417361%_)
                             (let* ((_%id417396%_
                                     (let ((__tmp429724 (##gensym '__splice)))
                                       (##fast-call
                                        make-symbol__0
                                        __tmp429724)))
                                    (_%id417398%_
                                     (let ()
                                       (##fast-call
                                        gx#core-quote-syntax__0
                                        _%id417396%_)))
                                    (_%_417400%_
                                     (let ()
                                       (##fast-call
                                        gxc#compile-bind-runtime!
                                        _%id417398%_)))
                                    (_%body417402%_
                                     (let ()
                                       (declare (not safe))
                                       (_%xform-e416232%_
                                        _%$%g416640417357%_
                                        _%kont-id416615%_
                                        _%kont-box416616%_
                                        _%negation-id416617%_))))
                               (cons '%#let-values
                                     (cons (cons (cons (cons _%id417398%_ '())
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
                                 _%$%g416641417358%_))
                     '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())
                                           (cons (cons '%#let-values
                                                       (cons (cons (cons (cons _%$%g416644417361%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                       '())
                                 (cons (cons '%#call
                                             (cons '(%#ref ##vector-ref)
                                                   (cons (cons '%#ref
                                                               (cons _%id417398%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '()))
                 (cons '(%#quote 0) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       '()))
                           (cons (cons (cons _%$%g416643417360%_ '())
                                       (cons (cons '%#call
                                                   (cons '(%#ref ##vector-ref)
                                                         (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons _%id417398%_ '()))
                       (cons '(%#quote 1) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             '()))
                                 '()))
                     (cons _%body417402%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '()))))))
                          (_%__kont429030429031%_
                           (lambda (_%$%g416681417239%_ _%$%g416682417240%_)
                             (let ((_%body417254%_
                                    (let ()
                                      (declare (not safe))
                                      (_%xform-e416232%_
                                       _%$%g416681417239%_
                                       _%kont-id416615%_
                                       _%kont-box416616%_
                                       _%negation-id416617%_))))
                               (cons '%#let-values
                                     (cons _%$%g416682417240%_
                                           (cons _%body417254%_ '()))))))
                          (_%__kont429032429033%_
                           (lambda (_%$%g416692417183%_
                                    _%$%g416693417184%_
                                    _%$%g416694417185%_)
                             (let ((_%lambda-expr417208%_
                                    (let ()
                                      (declare (not safe))
                                      (_%xform-loop-e416233%_
                                       _%$%g416693417184%_
                                       _%kont-id416615%_
                                       _%kont-box416616%_
                                       _%negation-id416617%_))))
                               (cons '%#letrec-values
                                     (cons (cons (cons (cons _%$%g416694417185%_
                                                             '())
                                                       (cons _%lambda-expr417208%_
                                                             '()))
                                                 '())
                                           (cons _%$%g416692417183%_ '()))))))
                          (_%__kont429034429035%_
                           (lambda (_%$%g416716416845%_
                                    _%$%g416717416846%_
                                    _%$%g416718416847%_)
                             (let* ((_%__stx428926428927%_ _%$%g416717416846%_)
                                    (_%$%g416876416919%_
                                     (lambda ()
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%__stx428926428927%_)))))
                               (let ((_%__kont428928428929%_
                                      (lambda (_%$%g416878417035%_
                                               _%$%g416879417036%_
                                               _%$%g416880417037%_
                                               _%$%g416881417038%_)
                                        (let ((_%kont417079%_
                                               (cons (let ()
                                                       (##fast-call
                                                        gx#datum->syntax__0
                                                        '#f
                                                        '%#lambda))
                                                     (cons (let ((__tmp429725
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%g417071417074%_ _%$%g417072417076%_)
                            (cons _%$%g417071417074%_ _%$%g417072417076%_))))
                     (##fast-call
                      foldr__0
                      __tmp429725
                      '()
                      _%$%g416718416847%_))
                   (cons _%$%g416880417037%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (set-box!
                                           _%kont-box416616%_
                                           _%kont417079%_)
                                          (let* ((_%kont-args417090%_
                                                  (map (lambda (_%id417081%_)
                                                         (cons '%#ref
                                                               (cons _%id417081%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '())))
               (let ((__tmp429726
                      (lambda (_%$%g417082417085%_ _%$%g417083417087%_)
                        (cons _%$%g417082417085%_ _%$%g417083417087%_))))
                 (##fast-call foldr__0 __tmp429726 '() _%$%g416718416847%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%body417092%_
                                                  (cons '%#if
                                                        (cons _%$%g416881417038%_
                                                              (cons (cons '%#call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (cons (cons '%#ref
                                              (cons _%kont-id416615%_ '()))
                                        _%kont-args417090%_))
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
                                                    (cons _%$%g416879417036%_
                                                          '()))
                                              (cons (cons (let ()
                                                            (##fast-call
                                                             gx#datum->syntax__0
                                                             '#f
                                                             '%#ref))
                                                          (cons _%$%g416878417035%_
                                                                '()))
                                                    '())))
                                  '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (if (null? (let ((__tmp429727
                                                              (lambda (_%$%g417094417097%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g417095417099%_)
                        (cons _%$%g417094417097%_ _%$%g417095417099%_))))
                 (##fast-call foldr__0 __tmp429727 '() _%$%g416718416847%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                _%body417092%_
                                                (cons '%#let-values
                                                      (cons (map (lambda (_%id417102%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  _%arg417103%_)
                           (cons (cons _%id417102%_ '())
                                 (cons _%arg417103%_ '())))
                         (let ((__tmp429728
                                (lambda (_%$%g417104417107%_
                                         _%$%g417105417109%_)
                                  (cons _%$%g417104417107%_
                                        _%$%g417105417109%_))))
                           (##fast-call
                            foldr__0
                            __tmp429728
                            '()
                            _%$%g416718416847%_))
                         (let ((__tmp429729
                                (lambda (_%$%g417111417114%_
                                         _%$%g417112417116%_)
                                  (cons _%$%g417111417114%_
                                        _%$%g417112417116%_))))
                           (##fast-call
                            foldr__0
                            __tmp429729
                            '()
                            _%$%g416716416845%_)))
                    (cons _%body417092%_ '()))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (_%__kont428930428931%_
                                      (lambda ()
                                        (let ((_%kont416933%_
                                               (cons (let ()
                                                       (##fast-call
                                                        gx#datum->syntax__0
                                                        '#f
                                                        '%#lambda))
                                                     (cons (let ((__tmp429730
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%g416925416928%_ _%$%g416926416930%_)
                            (cons _%$%g416925416928%_ _%$%g416926416930%_))))
                     (##fast-call
                      foldr__0
                      __tmp429730
                      '()
                      _%$%g416718416847%_))
                   (cons _%$%g416717416846%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (set-box!
                                           _%kont-box416616%_
                                           _%kont416933%_)
                                          (cons '%#call
                                                (cons (cons '%#ref
                                                            (cons _%kont-id416615%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              (let ((__tmp429731
                     (lambda (_%$%g416934416937%_ _%$%g416935416939%_)
                       (cons _%$%g416934416937%_ _%$%g416935416939%_))))
                (##fast-call
                 foldr__0
                 __tmp429731
                 '()
                 _%$%g416716416845%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (let ((_%__match429021429022%_
                                        (lambda (_%$%e416882416947%_
                                                 _%$%hd416883416950%_
                                                 _%$%tl416884416952%_
                                                 _%$%e416885416955%_
                                                 _%$%hd416886416958%_
                                                 _%$%tl416887416960%_
                                                 _%$%e416888416963%_
                                                 _%$%hd416889416966%_
                                                 _%$%tl416890416968%_
                                                 _%$%e416891416971%_
                                                 _%$%hd416892416974%_
                                                 _%$%tl416893416976%_
                                                 _%$%e416894416979%_
                                                 _%$%hd416895416982%_
                                                 _%$%tl416896416984%_
                                                 _%$%e416897416987%_
                                                 _%$%hd416898416990%_
                                                 _%$%tl416899416992%_
                                                 _%$%e416900416995%_
                                                 _%$%hd416901416998%_
                                                 _%$%tl416902417000%_
                                                 _%$%e416903417003%_
                                                 _%$%hd416904417006%_
                                                 _%$%tl416905417008%_
                                                 _%$%e416906417011%_
                                                 _%$%hd416907417014%_
                                                 _%$%tl416908417016%_
                                                 _%$%e416909417019%_
                                                 _%$%hd416910417022%_
                                                 _%$%tl416911417024%_
                                                 _%$%e416912417027%_
                                                 _%$%hd416913417030%_
                                                 _%$%tl416914417032%_)
                                          (let ((_%$%g416878417035%_
                                                 _%$%hd416913417030%_)
                                                (_%$%g416879417036%_
                                                 _%$%hd416904417006%_)
                                                (_%$%g416880417037%_
                                                 _%$%hd416889416966%_)
                                                (_%$%g416881417038%_
                                                 _%$%hd416886416958%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gxc#compile-free-identifier=?
                                                   _%$%g416879417036%_
                                                   _%negation-id416617%_))
                                                (_%__kont428928428929%_
                                                 _%$%g416878417035%_
                                                 _%$%g416879417036%_
                                                 _%$%g416880417037%_
                                                 _%$%g416881417038%_)
                                                (_%__kont428930428931%_))))))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%__stx428926428927%_))
                                       (let ((_%$%e416882416947%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%__stx428926428927%_))))
                                         (let ((_%$%tl416884416952%_
                                                (##cdr _%$%e416882416947%_))
                                               (_%$%hd416883416950%_
                                                (##car _%$%e416882416947%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#identifier?
                                                  _%$%hd416883416950%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-eq?
                                                      '%#if
                                                      _%$%hd416883416950%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl416884416952%_))
                                                       (let ((_%$%e416885416955%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl416884416952%_))))
                 (let ((_%$%tl416887416960%_ (##cdr _%$%e416885416955%_))
                       (_%$%hd416886416958%_ (##car _%$%e416885416955%_)))
                   (if (let () (##fast-call gx#stx-pair? _%$%tl416887416960%_))
                       (let ((_%$%e416888416963%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl416887416960%_))))
                         (let ((_%$%tl416890416968%_
                                (##cdr _%$%e416888416963%_))
                               (_%$%hd416889416966%_
                                (##car _%$%e416888416963%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%tl416890416968%_))
                               (let ((_%$%e416891416971%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%tl416890416968%_))))
                                 (let ((_%$%tl416893416976%_
                                        (##cdr _%$%e416891416971%_))
                                       (_%$%hd416892416974%_
                                        (##car _%$%e416891416971%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd416892416974%_))
                                       (let ((_%$%e416894416979%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd416892416974%_))))
                                         (let ((_%$%tl416896416984%_
                                                (##cdr _%$%e416894416979%_))
                                               (_%$%hd416895416982%_
                                                (##car _%$%e416894416979%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#identifier?
                                                  _%$%hd416895416982%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-eq?
                                                      '%#call
                                                      _%$%hd416895416982%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl416896416984%_))
                                                       (let ((_%$%e416897416987%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl416896416984%_))))
                 (let ((_%$%tl416899416992%_ (##cdr _%$%e416897416987%_))
                       (_%$%hd416898416990%_ (##car _%$%e416897416987%_)))
                   (if (let () (##fast-call gx#stx-pair? _%$%hd416898416990%_))
                       (let ((_%$%e416900416995%_
                              (let ()
                                (##fast-call gx#stx-e _%$%hd416898416990%_))))
                         (let ((_%$%tl416902417000%_
                                (##cdr _%$%e416900416995%_))
                               (_%$%hd416901416998%_
                                (##car _%$%e416900416995%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#identifier?
                                  _%$%hd416901416998%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-eq?
                                      '%#ref
                                      _%$%hd416901416998%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%tl416902417000%_))
                                       (let ((_%$%e416903417003%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%tl416902417000%_))))
                                         (let ((_%$%tl416905417008%_
                                                (##cdr _%$%e416903417003%_))
                                               (_%$%hd416904417006%_
                                                (##car _%$%e416903417003%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-null?
                                                  _%$%tl416905417008%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl416899416992%_))
                                                   (let ((_%$%e416906417011%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl416899416992%_))))
                                                     (let ((_%$%tl416908417016%_
                                                            (##cdr _%$%e416906417011%_))
                                                           (_%$%hd416907417014%_
                                                            (##car _%$%e416906417011%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%hd416907417014%_))
                                                           (let ((_%$%e416909417019%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%hd416907417014%_))))
                     (let ((_%$%tl416911417024%_ (##cdr _%$%e416909417019%_))
                           (_%$%hd416910417022%_ (##car _%$%e416909417019%_)))
                       (if (let ()
                             (##fast-call gx#identifier? _%$%hd416910417022%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-eq?
                                  '%#ref
                                  _%$%hd416910417022%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%tl416911417024%_))
                                   (let ((_%$%e416912417027%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%tl416911417024%_))))
                                     (let ((_%$%tl416914417032%_
                                            (##cdr _%$%e416912417027%_))
                                           (_%$%hd416913417030%_
                                            (##car _%$%e416912417027%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-null?
                                              _%$%tl416914417032%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-null?
                                                  _%$%tl416908417016%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-null?
                                                      _%$%tl416893416976%_))
                                                   (_%__match429021429022%_
                                                    _%$%e416882416947%_
                                                    _%$%hd416883416950%_
                                                    _%$%tl416884416952%_
                                                    _%$%e416885416955%_
                                                    _%$%hd416886416958%_
                                                    _%$%tl416887416960%_
                                                    _%$%e416888416963%_
                                                    _%$%hd416889416966%_
                                                    _%$%tl416890416968%_
                                                    _%$%e416891416971%_
                                                    _%$%hd416892416974%_
                                                    _%$%tl416893416976%_
                                                    _%$%e416894416979%_
                                                    _%$%hd416895416982%_
                                                    _%$%tl416896416984%_
                                                    _%$%e416897416987%_
                                                    _%$%hd416898416990%_
                                                    _%$%tl416899416992%_
                                                    _%$%e416900416995%_
                                                    _%$%hd416901416998%_
                                                    _%$%tl416902417000%_
                                                    _%$%e416903417003%_
                                                    _%$%hd416904417006%_
                                                    _%$%tl416905417008%_
                                                    _%$%e416906417011%_
                                                    _%$%hd416907417014%_
                                                    _%$%tl416908417016%_
                                                    _%$%e416909417019%_
                                                    _%$%hd416910417022%_
                                                    _%$%tl416911417024%_
                                                    _%$%e416912417027%_
                                                    _%$%hd416913417030%_
                                                    _%$%tl416914417032%_)
                                                   (_%__kont428930428931%_))
                                               (_%__kont428930428931%_))
                                           (_%__kont428930428931%_))))
                                   (_%__kont428930428931%_))
                               (_%__kont428930428931%_))
                           (_%__kont428930428931%_))))
                   (_%__kont428930428931%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont428930428931%_))
                                               (_%__kont428930428931%_))))
                                       (_%__kont428930428931%_))
                                   (_%__kont428930428931%_))
                               (_%__kont428930428931%_))))
                       (_%__kont428930428931%_))))
               (_%__kont428930428931%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont428930428931%_))
                                               (_%__kont428930428931%_))))
                                       (_%__kont428930428931%_))))
                               (_%__kont428930428931%_))))
                       (_%__kont428930428931%_))))
               (_%__kont428930428931%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont428930428931%_))
                                               (_%__kont428930428931%_))))
                                       (_%__kont428930428931%_))))))))
                      (let* ((_%__match429281429282%_
                              (lambda (_%$%e416719416761%_
                                       _%$%hd416720416764%_
                                       _%$%tl416721416766%_
                                       _%$%e416722416769%_
                                       _%$%hd416723416772%_
                                       _%$%tl416724416774%_
                                       _%$%e416725416777%_
                                       _%$%hd416726416780%_
                                       _%$%tl416727416782%_
                                       _%$%e416728416785%_
                                       _%$%hd416729416788%_
                                       _%$%tl416730416790%_
                                       _%__splice429036429037%_
                                       _%$%target416731416793%_
                                       _%$%tl416733416795%_)
                                (letrec ((_%$%loop416734416798%_
                                          (lambda (_%$%hd416732416801%_
                                                   _%$%id416738416803%_)
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd416732416801%_))
                                                (let ((_%$%e416735416805%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd416732416801%_))))
                                                  (let ((_%$%lp-tl416737416810%_
                                                         (##cdr _%$%e416735416805%_))
                                                        (_%$%lp-hd416736416808%_
                                                         (##car _%$%e416735416805%_)))
                                                    (let ((__tmp429732
                                                           (cons _%$%lp-hd416736416808%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%id416738416803%_)))
              (declare (not safe))
              (_%$%loop416734416798%_ _%$%lp-tl416737416810%_ __tmp429732))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%id416739416813%_
                                                       (reverse _%$%id416738416803%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl416730416790%_))
                                                      (let ((_%$%e416740416815%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl416730416790%_))))
                                                        (let ((_%$%tl416742416820%_
                                                               (##cdr _%$%e416740416815%_))
                                                              (_%$%hd416741416818%_
                                                               (##car _%$%e416740416815%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl416742416820%_))
                      (if (let ()
                            (##fast-call
                             gx#stx-pair/null?
                             _%$%tl416724416774%_))
                          (let ((_%__splice429038429039%_
                                 (let ()
                                   (##fast-call
                                    gx#syntax-split-splice->vector
                                    _%$%tl416724416774%_
                                    '0))))
                            (let ((_%$%tl416745416825%_
                                   (##vector-ref _%__splice429038429039%_ '1))
                                  (_%$%target416743416823%_
                                   (##vector-ref _%__splice429038429039%_ '0)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl416745416825%_))
                                  (letrec ((_%$%loop416746416828%_
                                            (lambda (_%$%hd416744416831%_
                                                     _%$%arg416750416833%_)
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%hd416744416831%_))
                                                  (let ((_%$%e416747416835%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%hd416744416831%_))))
                                                    (let ((_%$%lp-tl416749416840%_
                                                           (##cdr _%$%e416747416835%_))
                                                          (_%$%lp-hd416748416838%_
                                                           (##car _%$%e416747416835%_)))
                                                      (let ((__tmp429733
                                                             (cons _%$%lp-hd416748416838%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%arg416750416833%_)))
                (declare (not safe))
                (_%$%loop416746416828%_ _%$%lp-tl416749416840%_ __tmp429733))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%arg416751416843%_
                                                         (reverse _%$%arg416750416833%_)))
                                                    (_%__kont429034429035%_
                                                     _%$%arg416751416843%_
                                                     _%$%hd416741416818%_
                                                     _%$%id416739416813%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%loop416746416828%_
                                       _%$%target416743416823%_
                                       '())))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g416623416756%_)))))
                          (let () (declare (not safe)) (_%$%g416623416756%_)))
                      (let () (declare (not safe)) (_%$%g416623416756%_)))))
              (let () (declare (not safe)) (_%$%g416623416756%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop416734416798%_
                                     _%$%target416731416793%_
                                     '())))))
                             (_%__match429249429250%_
                              (lambda (_%$%e416719416761%_
                                       _%$%hd416720416764%_
                                       _%$%tl416721416766%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#call
                                       _%$%hd416720416764%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl416721416766%_))
                                        (let ((_%$%e416722416769%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl416721416766%_))))
                                          (let ((_%$%tl416724416774%_
                                                 (##cdr _%$%e416722416769%_))
                                                (_%$%hd416723416772%_
                                                 (##car _%$%e416722416769%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd416723416772%_))
                                                (let ((_%$%e416725416777%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd416723416772%_))))
                                                  (let ((_%$%tl416727416782%_
                                                         (##cdr _%$%e416725416777%_))
                                                        (_%$%hd416726416780%_
                                                         (##car _%$%e416725416777%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd416726416780%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#lambda
                                                               _%$%hd416726416780%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl416727416782%_))
                        (let ((_%$%e416728416785%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl416727416782%_))))
                          (let ((_%$%tl416730416790%_
                                 (##cdr _%$%e416728416785%_))
                                (_%$%hd416729416788%_
                                 (##car _%$%e416728416785%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair/null?
                                   _%$%hd416729416788%_))
                                (let ((_%__splice429036429037%_
                                       (let ()
                                         (##fast-call
                                          gx#syntax-split-splice->vector
                                          _%$%hd416729416788%_
                                          '0))))
                                  (let ((_%$%tl416733416795%_
                                         (##vector-ref
                                          _%__splice429036429037%_
                                          '1))
                                        (_%$%target416731416793%_
                                         (##vector-ref
                                          _%__splice429036429037%_
                                          '0)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl416733416795%_))
                                        (_%__match429281429282%_
                                         _%$%e416719416761%_
                                         _%$%hd416720416764%_
                                         _%$%tl416721416766%_
                                         _%$%e416722416769%_
                                         _%$%hd416723416772%_
                                         _%$%tl416724416774%_
                                         _%$%e416725416777%_
                                         _%$%hd416726416780%_
                                         _%$%tl416727416782%_
                                         _%$%e416728416785%_
                                         _%$%hd416729416788%_
                                         _%$%tl416730416790%_
                                         _%__splice429036429037%_
                                         _%$%target416731416793%_
                                         _%$%tl416733416795%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g416623416756%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g416623416756%_)))))
                        (let () (declare (not safe)) (_%$%g416623416756%_)))
                    (let () (declare (not safe)) (_%$%g416623416756%_)))
                (let () (declare (not safe)) (_%$%g416623416756%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g416623416756%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g416623416756%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g416623416756%_)))))
                             (_%__match429195429196%_
                              (lambda (_%$%e416695417127%_
                                       _%$%hd416696417130%_
                                       _%$%tl416697417132%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#letrec-values
                                       _%$%hd416696417130%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl416697417132%_))
                                        (let ((_%$%e416698417135%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl416697417132%_))))
                                          (let ((_%$%tl416700417140%_
                                                 (##cdr _%$%e416698417135%_))
                                                (_%$%hd416699417138%_
                                                 (##car _%$%e416698417135%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd416699417138%_))
                                                (let ((_%$%e416701417143%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd416699417138%_))))
                                                  (let ((_%$%tl416703417148%_
                                                         (##cdr _%$%e416701417143%_))
                                                        (_%$%hd416702417146%_
                                                         (##car _%$%e416701417143%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd416702417146%_))
                                                        (let ((_%$%e416704417151%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd416702417146%_))))
                  (let ((_%$%tl416706417156%_ (##cdr _%$%e416704417151%_))
                        (_%$%hd416705417154%_ (##car _%$%e416704417151%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd416705417154%_))
                        (let ((_%$%e416707417159%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd416705417154%_))))
                          (let ((_%$%tl416709417164%_
                                 (##cdr _%$%e416707417159%_))
                                (_%$%hd416708417162%_
                                 (##car _%$%e416707417159%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl416709417164%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl416706417156%_))
                                    (let ((_%$%e416710417167%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl416706417156%_))))
                                      (let ((_%$%tl416712417172%_
                                             (##cdr _%$%e416710417167%_))
                                            (_%$%hd416711417170%_
                                             (##car _%$%e416710417167%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl416712417172%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl416703417148%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl416700417140%_))
                                                    (let ((_%$%e416713417175%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl416700417140%_))))
                                                      (let ((_%$%tl416715417180%_
                                                             (##cdr _%$%e416713417175%_))
                                                            (_%$%hd416714417178%_
                                                             (##car _%$%e416713417175%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl416715417180%_))
                                                            (_%__kont429032429033%_
                                                             _%$%hd416714417178%_
                                                             _%$%hd416711417170%_
                                                             _%$%hd416708417162%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%g416623416756%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g416623416756%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g416623416756%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g416623416756%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g416623416756%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g416623416756%_)))))
                        (let () (declare (not safe)) (_%$%g416623416756%_)))))
                (let () (declare (not safe)) (_%$%g416623416756%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g416623416756%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g416623416756%_)))
                                    (_%__match429249429250%_
                                     _%$%e416695417127%_
                                     _%$%hd416696417130%_
                                     _%$%tl416697417132%_))))
                             (_%__match429179429180%_
                              (lambda (_%$%e416683417215%_
                                       _%$%hd416684417218%_
                                       _%$%tl416685417220%_
                                       _%$%e416686417223%_
                                       _%$%hd416687417226%_
                                       _%$%tl416688417228%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl416688417228%_))
                                    (let ((_%$%e416689417231%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl416688417228%_))))
                                      (let ((_%$%tl416691417236%_
                                             (##cdr _%$%e416689417231%_))
                                            (_%$%hd416690417234%_
                                             (##car _%$%e416689417231%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl416691417236%_))
                                            (_%__kont429030429031%_
                                             _%$%hd416690417234%_
                                             _%$%hd416687417226%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g416623416756%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g416623416756%_)))))
                             (_%__match429163429164%_
                              (lambda (_%$%e416645417261%_
                                       _%$%hd416646417264%_
                                       _%$%tl416647417266%_
                                       _%$%e416648417269%_
                                       _%$%hd416649417272%_
                                       _%$%tl416650417274%_
                                       _%$%e416651417277%_
                                       _%$%hd416652417280%_
                                       _%$%tl416653417282%_
                                       _%$%e416654417285%_
                                       _%$%hd416655417288%_
                                       _%$%tl416656417290%_
                                       _%$%e416657417293%_
                                       _%$%hd416658417296%_
                                       _%$%tl416659417298%_
                                       _%$%e416660417301%_
                                       _%$%hd416661417304%_
                                       _%$%tl416662417306%_
                                       _%$%e416663417309%_
                                       _%$%hd416664417312%_
                                       _%$%tl416665417314%_
                                       _%$%e416666417317%_
                                       _%$%hd416667417320%_
                                       _%$%tl416668417322%_
                                       _%$%e416669417325%_
                                       _%$%hd416670417328%_
                                       _%$%tl416671417330%_
                                       _%$%e416672417333%_
                                       _%$%hd416673417336%_
                                       _%$%tl416674417338%_
                                       _%$%e416675417341%_
                                       _%$%hd416676417344%_
                                       _%$%tl416677417346%_
                                       _%$%e416678417349%_
                                       _%$%hd416679417352%_
                                       _%$%tl416680417354%_)
                                (let ((_%$%g416640417357%_
                                       _%$%hd416679417352%_)
                                      (_%$%g416641417358%_
                                       _%$%tl416671417330%_)
                                      (_%$%g416642417359%_
                                       _%$%hd416676417344%_)
                                      (_%$%g416643417360%_
                                       _%$%hd416661417304%_)
                                      (_%$%g416644417361%_
                                       _%$%hd416658417296%_))
                                  (if (let ()
                                        (##fast-call
                                         gxc#runtime-identifier=?
                                         _%$%g416642417359%_
                                         'gx#syntax-split-splice))
                                      (_%__kont429028429029%_
                                       _%$%g416640417357%_
                                       _%$%g416641417358%_
                                       _%$%g416642417359%_
                                       _%$%g416643417360%_
                                       _%$%g416644417361%_)
                                      (_%__kont429030429031%_
                                       _%$%hd416679417352%_
                                       _%$%hd416649417272%_)))))
                             (_%__match429077429078%_
                              (lambda (_%$%e416645417261%_
                                       _%$%hd416646417264%_
                                       _%$%tl416647417266%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#let-values
                                       _%$%hd416646417264%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl416647417266%_))
                                        (let ((_%$%e416648417269%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl416647417266%_))))
                                          (let ((_%$%tl416650417274%_
                                                 (##cdr _%$%e416648417269%_))
                                                (_%$%hd416649417272%_
                                                 (##car _%$%e416648417269%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd416649417272%_))
                                                (let ((_%$%e416651417277%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd416649417272%_))))
                                                  (let ((_%$%tl416653417282%_
                                                         (##cdr _%$%e416651417277%_))
                                                        (_%$%hd416652417280%_
                                                         (##car _%$%e416651417277%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd416652417280%_))
                                                        (let ((_%$%e416654417285%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd416652417280%_))))
                  (let ((_%$%tl416656417290%_ (##cdr _%$%e416654417285%_))
                        (_%$%hd416655417288%_ (##car _%$%e416654417285%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd416655417288%_))
                        (let ((_%$%e416657417293%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd416655417288%_))))
                          (let ((_%$%tl416659417298%_
                                 (##cdr _%$%e416657417293%_))
                                (_%$%hd416658417296%_
                                 (##car _%$%e416657417293%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl416659417298%_))
                                (let ((_%$%e416660417301%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl416659417298%_))))
                                  (let ((_%$%tl416662417306%_
                                         (##cdr _%$%e416660417301%_))
                                        (_%$%hd416661417304%_
                                         (##car _%$%e416660417301%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl416662417306%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl416656417290%_))
                                            (let ((_%$%e416663417309%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl416656417290%_))))
                                              (let ((_%$%tl416665417314%_
                                                     (##cdr _%$%e416663417309%_))
                                                    (_%$%hd416664417312%_
                                                     (##car _%$%e416663417309%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd416664417312%_))
                                                    (let ((_%$%e416666417317%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd416664417312%_))))
                                                      (let ((_%$%tl416668417322%_
                                                             (##cdr _%$%e416666417317%_))
                                                            (_%$%hd416667417320%_
                                                             (##car _%$%e416666417317%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd416667417320%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#stx-eq?
                           '%#call
                           _%$%hd416667417320%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl416668417322%_))
                            (let ((_%$%e416669417325%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl416668417322%_))))
                              (let ((_%$%tl416671417330%_
                                     (##cdr _%$%e416669417325%_))
                                    (_%$%hd416670417328%_
                                     (##car _%$%e416669417325%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd416670417328%_))
                                    (let ((_%$%e416672417333%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd416670417328%_))))
                                      (let ((_%$%tl416674417338%_
                                             (##cdr _%$%e416672417333%_))
                                            (_%$%hd416673417336%_
                                             (##car _%$%e416672417333%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd416673417336%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#ref
                                                   _%$%hd416673417336%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl416674417338%_))
                                                    (let ((_%$%e416675417341%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl416674417338%_))))
                                                      (let ((_%$%tl416677417346%_
                                                             (##cdr _%$%e416675417341%_))
                                                            (_%$%hd416676417344%_
                                                             (##car _%$%e416675417341%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl416677417346%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-null? _%$%tl416665417314%_))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl416653417282%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl416650417274%_))
                                (let ((_%$%e416678417349%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl416650417274%_))))
                                  (let ((_%$%tl416680417354%_
                                         (##cdr _%$%e416678417349%_))
                                        (_%$%hd416679417352%_
                                         (##car _%$%e416678417349%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl416680417354%_))
                                        (_%__match429163429164%_
                                         _%$%e416645417261%_
                                         _%$%hd416646417264%_
                                         _%$%tl416647417266%_
                                         _%$%e416648417269%_
                                         _%$%hd416649417272%_
                                         _%$%tl416650417274%_
                                         _%$%e416651417277%_
                                         _%$%hd416652417280%_
                                         _%$%tl416653417282%_
                                         _%$%e416654417285%_
                                         _%$%hd416655417288%_
                                         _%$%tl416656417290%_
                                         _%$%e416657417293%_
                                         _%$%hd416658417296%_
                                         _%$%tl416659417298%_
                                         _%$%e416660417301%_
                                         _%$%hd416661417304%_
                                         _%$%tl416662417306%_
                                         _%$%e416663417309%_
                                         _%$%hd416664417312%_
                                         _%$%tl416665417314%_
                                         _%$%e416666417317%_
                                         _%$%hd416667417320%_
                                         _%$%tl416668417322%_
                                         _%$%e416669417325%_
                                         _%$%hd416670417328%_
                                         _%$%tl416671417330%_
                                         _%$%e416672417333%_
                                         _%$%hd416673417336%_
                                         _%$%tl416674417338%_
                                         _%$%e416675417341%_
                                         _%$%hd416676417344%_
                                         _%$%tl416677417346%_
                                         _%$%e416678417349%_
                                         _%$%hd416679417352%_
                                         _%$%tl416680417354%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g416623416756%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g416623416756%_)))
                            (_%__match429179429180%_
                             _%$%e416645417261%_
                             _%$%hd416646417264%_
                             _%$%tl416647417266%_
                             _%$%e416648417269%_
                             _%$%hd416649417272%_
                             _%$%tl416650417274%_))
                        (_%__match429179429180%_
                         _%$%e416645417261%_
                         _%$%hd416646417264%_
                         _%$%tl416647417266%_
                         _%$%e416648417269%_
                         _%$%hd416649417272%_
                         _%$%tl416650417274%_))
                    (_%__match429179429180%_
                     _%$%e416645417261%_
                     _%$%hd416646417264%_
                     _%$%tl416647417266%_
                     _%$%e416648417269%_
                     _%$%hd416649417272%_
                     _%$%tl416650417274%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match429179429180%_
                                                     _%$%e416645417261%_
                                                     _%$%hd416646417264%_
                                                     _%$%tl416647417266%_
                                                     _%$%e416648417269%_
                                                     _%$%hd416649417272%_
                                                     _%$%tl416650417274%_))
                                                (_%__match429179429180%_
                                                 _%$%e416645417261%_
                                                 _%$%hd416646417264%_
                                                 _%$%tl416647417266%_
                                                 _%$%e416648417269%_
                                                 _%$%hd416649417272%_
                                                 _%$%tl416650417274%_))
                                            (_%__match429179429180%_
                                             _%$%e416645417261%_
                                             _%$%hd416646417264%_
                                             _%$%tl416647417266%_
                                             _%$%e416648417269%_
                                             _%$%hd416649417272%_
                                             _%$%tl416650417274%_))))
                                    (_%__match429179429180%_
                                     _%$%e416645417261%_
                                     _%$%hd416646417264%_
                                     _%$%tl416647417266%_
                                     _%$%e416648417269%_
                                     _%$%hd416649417272%_
                                     _%$%tl416650417274%_))))
                            (_%__match429179429180%_
                             _%$%e416645417261%_
                             _%$%hd416646417264%_
                             _%$%tl416647417266%_
                             _%$%e416648417269%_
                             _%$%hd416649417272%_
                             _%$%tl416650417274%_))
                        (_%__match429179429180%_
                         _%$%e416645417261%_
                         _%$%hd416646417264%_
                         _%$%tl416647417266%_
                         _%$%e416648417269%_
                         _%$%hd416649417272%_
                         _%$%tl416650417274%_))
                    (_%__match429179429180%_
                     _%$%e416645417261%_
                     _%$%hd416646417264%_
                     _%$%tl416647417266%_
                     _%$%e416648417269%_
                     _%$%hd416649417272%_
                     _%$%tl416650417274%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match429179429180%_
                                                     _%$%e416645417261%_
                                                     _%$%hd416646417264%_
                                                     _%$%tl416647417266%_
                                                     _%$%e416648417269%_
                                                     _%$%hd416649417272%_
                                                     _%$%tl416650417274%_))))
                                            (_%__match429179429180%_
                                             _%$%e416645417261%_
                                             _%$%hd416646417264%_
                                             _%$%tl416647417266%_
                                             _%$%e416648417269%_
                                             _%$%hd416649417272%_
                                             _%$%tl416650417274%_))
                                        (_%__match429179429180%_
                                         _%$%e416645417261%_
                                         _%$%hd416646417264%_
                                         _%$%tl416647417266%_
                                         _%$%e416648417269%_
                                         _%$%hd416649417272%_
                                         _%$%tl416650417274%_))))
                                (_%__match429179429180%_
                                 _%$%e416645417261%_
                                 _%$%hd416646417264%_
                                 _%$%tl416647417266%_
                                 _%$%e416648417269%_
                                 _%$%hd416649417272%_
                                 _%$%tl416650417274%_))))
                        (_%__match429179429180%_
                         _%$%e416645417261%_
                         _%$%hd416646417264%_
                         _%$%tl416647417266%_
                         _%$%e416648417269%_
                         _%$%hd416649417272%_
                         _%$%tl416650417274%_))))
                (_%__match429179429180%_
                 _%$%e416645417261%_
                 _%$%hd416646417264%_
                 _%$%tl416647417266%_
                 _%$%e416648417269%_
                 _%$%hd416649417272%_
                 _%$%tl416650417274%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match429179429180%_
                                                 _%$%e416645417261%_
                                                 _%$%hd416646417264%_
                                                 _%$%tl416647417266%_
                                                 _%$%e416648417269%_
                                                 _%$%hd416649417272%_
                                                 _%$%tl416650417274%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g416623416756%_)))
                                    (_%__match429195429196%_
                                     _%$%e416645417261%_
                                     _%$%hd416646417264%_
                                     _%$%tl416647417266%_)))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx429024429025%_))
                            (let ((_%$%e416628417410%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx429024429025%_))))
                              (let ((_%$%tl416630417415%_
                                     (##cdr _%$%e416628417410%_))
                                    (_%$%hd416629417413%_
                                     (##car _%$%e416628417410%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd416629417413%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#if
                                           _%$%hd416629417413%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl416630417415%_))
                                            (let ((_%$%e416631417418%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl416630417415%_))))
                                              (let ((_%$%tl416633417423%_
                                                     (##cdr _%$%e416631417418%_))
                                                    (_%$%hd416632417421%_
                                                     (##car _%$%e416631417418%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl416633417423%_))
                                                    (let ((_%$%e416634417426%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl416633417423%_))))
                                                      (let ((_%$%tl416636417431%_
                                                             (##cdr _%$%e416634417426%_))
                                                            (_%$%hd416635417429%_
                                                             (##car _%$%e416634417426%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl416636417431%_))
                                                            (let ((_%$%e416637417434%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl416636417431%_))))
                      (let ((_%$%tl416639417439%_ (##cdr _%$%e416637417434%_))
                            (_%$%hd416638417437%_ (##car _%$%e416637417434%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl416639417439%_))
                            (_%__kont429026429027%_
                             _%$%hd416638417437%_
                             _%$%hd416635417429%_
                             _%$%hd416632417421%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g416623416756%_)))))
                    (let () (declare (not safe)) (_%$%g416623416756%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g416623416756%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g416623416756%_)))
                                        (_%__match429077429078%_
                                         _%$%e416628417410%_
                                         _%$%hd416629417413%_
                                         _%$%tl416630417415%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g416623416756%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g416623416756%_))))))))
               (_%xform-loop-e416233%_
                (lambda (_%expr416442%_
                         _%kont-id416443%_
                         _%kont-box416444%_
                         _%negation-id416445%_)
                  (let* ((_%$%g416447416487%_
                          (lambda (_%$%g416448416484%_)
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g416448416484%_))))
                         (_%$%g416446416611%_
                          (lambda (_%$%g416448416490%_)
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%g416448416490%_))
                                (let ((_%$%e416453416492%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g416448416490%_))))
                                  (let ((_%$%hd416454416495%_
                                         (##car _%$%e416453416492%_))
                                        (_%$%tl416455416497%_
                                         (##cdr _%$%e416453416492%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd416454416495%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#lambda
                                               _%$%hd416454416495%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl416455416497%_))
                                                (let ((_%$%e416456416500%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl416455416497%_))))
                                                  (let ((_%$%hd416457416503%_
                                                         (##car _%$%e416456416500%_))
                                                        (_%$%tl416458416505%_
                                                         (##cdr _%$%e416456416500%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair/null?
                                                           _%$%hd416457416503%_))
                                                        (let ((_g429734_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call
                          gx#syntax-split-splice
                          _%$%hd416457416503%_
                          '0))))
                  (begin
                    #!void
                    (let ((_%$%target416459416508%_ (##values-ref _g429734_ 0))
                          (_%$%tl416461416510%_ (##values-ref _g429734_ 1)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl416461416510%_))
                          (letrec ((_%$%loop416462416513%_
                                    (lambda (_%$%hd416460416516%_
                                             _%$%id416466416518%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%hd416460416516%_))
                                          (let ((_%$%e416463416520%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%hd416460416516%_))))
                                            (let ((_%$%lp-hd416464416523%_
                                                   (##car _%$%e416463416520%_))
                                                  (_%$%lp-tl416465416525%_
                                                   (##cdr _%$%e416463416520%_)))
                                              (let ((__tmp429735
                                                     (cons _%$%lp-hd416464416523%_
                                                           _%$%id416466416518%_)))
                                                (declare (not safe))
                                                (_%$%loop416462416513%_
                                                 _%$%lp-tl416465416525%_
                                                 __tmp429735))))
                                          (let ((_%$%id416467416528%_
                                                 (reverse _%$%id416466416518%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl416458416505%_))
                                                (let ((_%$%e416468416530%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl416458416505%_))))
                                                  (let ((_%$%hd416469416533%_
                                                         (##car _%$%e416468416530%_))
                                                        (_%$%tl416470416535%_
                                                         (##cdr _%$%e416468416530%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd416469416533%_))
                                                        (let ((_%$%e416471416538%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd416469416533%_))))
                  (let ((_%$%hd416472416541%_ (##car _%$%e416471416538%_))
                        (_%$%tl416473416543%_ (##cdr _%$%e416471416538%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd416472416541%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#if
                               _%$%hd416472416541%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl416473416543%_))
                                (let ((_%$%e416474416546%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl416473416543%_))))
                                  (let ((_%$%hd416475416549%_
                                         (##car _%$%e416474416546%_))
                                        (_%$%tl416476416551%_
                                         (##cdr _%$%e416474416546%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl416476416551%_))
                                        (let ((_%$%e416477416554%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl416476416551%_))))
                                          (let ((_%$%hd416478416557%_
                                                 (##car _%$%e416477416554%_))
                                                (_%$%tl416479416559%_
                                                 (##cdr _%$%e416477416554%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl416479416559%_))
                                                (let ((_%$%e416480416562%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl416479416559%_))))
                                                  (let ((_%$%hd416481416565%_
                                                         (##car _%$%e416480416562%_))
                                                        (_%$%tl416482416567%_
                                                         (##cdr _%$%e416480416562%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl416482416567%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl416470416535%_))
                                                            (let ((_%E416602%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (declare (not safe))
                             (_%xform-e416232%_
                              _%$%hd416481416565%_
                              _%kont-id416443%_
                              _%kont-box416444%_
                              _%negation-id416445%_))))
                      (cons '%#lambda
                            (cons (let ((__tmp429736
                                         (lambda (_%$%g416603416606%_
                                                  _%$%g416604416608%_)
                                           (cons _%$%g416603416606%_
                                                 _%$%g416604416608%_))))
                                    (##fast-call
                                     foldr__0
                                     __tmp429736
                                     '()
                                     _%$%id416467416528%_))
                                  (cons (cons '%#if
                                              (cons _%$%hd416475416549%_
                                                    (cons _%$%hd416478416557%_
                                                          (cons _%E416602%_
                                                                '()))))
                                        '()))))
                    (let ()
                      (declare (not safe))
                      (_%$%g416447416487%_ _%$%g416448416490%_)))
                (let ()
                  (declare (not safe))
                  (_%$%g416447416487%_ _%$%g416448416490%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g416447416487%_
                                                   _%$%g416448416490%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g416447416487%_
                                           _%$%g416448416490%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g416447416487%_ _%$%g416448416490%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g416447416487%_ _%$%g416448416490%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%g416447416487%_ _%$%g416448416490%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g416447416487%_ _%$%g416448416490%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g416447416487%_
                                                   _%$%g416448416490%_))))))))
                            (let ()
                              (declare (not safe))
                              (_%$%loop416462416513%_
                               _%$%target416459416508%_
                               '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g416447416487%_ _%$%g416448416490%_))))))
                (let ()
                  (declare (not safe))
                  (_%$%g416447416487%_ _%$%g416448416490%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g416447416487%_
                                                   _%$%g416448416490%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g416447416487%_
                                               _%$%g416448416490%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g416447416487%_
                                           _%$%g416448416490%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g416447416487%_
                                   _%$%g416448416490%_))))))
                    (declare (not safe))
                    (_%$%g416446416611%_ _%expr416442%_))))
               (_%clause-e416234%_
                (lambda (_%clause-lambda416312%_
                         _%kont-id416313%_
                         _%rest416314%_)
                  (letrec* ((_%kont-box416316%_ (box '#f)))
                    (let* ((_%negation-id416360%_
                            (let* ((_%$%rest416321416331%_ _%rest416314%_)
                                   (_%$%else416323416339%_
                                    (lambda () _%negation-id416230%_))
                                   (_%$%K416325416345%_
                                    (lambda (_%clause416342%_
                                             _%clause-id416343%_)
                                      _%clause-id416343%_)))
                              (if (pair? _%$%rest416321416331%_)
                                  (let ((_%$%hd416326416348%_
                                         (##car _%$%rest416321416331%_)))
                                    (if (pair? _%$%hd416326416348%_)
                                        (let ((_%$%hd416328416351%_
                                               (##car _%$%hd416326416348%_))
                                              (_%$%tl416329416353%_
                                               (##cdr _%$%hd416326416348%_)))
                                          (let* ((_%clause-id416356%_
                                                  _%$%hd416328416351%_)
                                                 (_%clause416358%_
                                                  _%$%tl416329416353%_))
                                            (declare (not safe))
                                            (_%$%K416325416345%_
                                             _%clause416358%_
                                             _%clause-id416356%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else416323416339%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else416323416339%_)))))
                           (_%$%g416362416382%_
                            (lambda (_%$%g416363416379%_)
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%$%g416363416379%_))))
                           (_%$%g416361416439%_
                            (lambda (_%$%g416363416385%_)
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%g416363416385%_))
                                  (let ((_%$%e416366416387%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%g416363416385%_))))
                                    (let ((_%$%hd416367416390%_
                                           (##car _%$%e416366416387%_))
                                          (_%$%tl416368416392%_
                                           (##cdr _%$%e416366416387%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#identifier?
                                             _%$%hd416367416390%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#lambda
                                                 _%$%hd416367416390%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl416368416392%_))
                                                  (let ((_%$%e416369416395%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl416368416392%_))))
                                                    (let ((_%$%hd416370416398%_
                                                           (##car _%$%e416369416395%_))
                                                          (_%$%tl416371416400%_
                                                           (##cdr _%$%e416369416395%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd416370416398%_))
                                                          (let ((_%$%e416372416403%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd416370416398%_))))
                    (let ((_%$%hd416373416406%_ (##car _%$%e416372416403%_))
                          (_%$%tl416374416408%_ (##cdr _%$%e416372416403%_)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl416374416408%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl416371416400%_))
                              (let ((_%$%e416375416411%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl416371416400%_))))
                                (let ((_%$%hd416376416414%_
                                       (##car _%$%e416375416411%_))
                                      (_%$%tl416377416416%_
                                       (##cdr _%$%e416375416411%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl416377416416%_))
                                      (let ((_%body416437%_
                                             (let ()
                                               (declare (not safe))
                                               (_%xform-e416232%_
                                                _%$%hd416376416414%_
                                                _%kont-id416313%_
                                                _%kont-box416316%_
                                                _%negation-id416360%_))))
                                        (values (cons '%#lambda
                                                      (cons (cons _%$%hd416373416406%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '())
                    (cons _%body416437%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (unbox _%kont-box416316%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g416362416382%_
                                         _%$%g416363416385%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g416362416382%_ _%$%g416363416385%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%g416362416382%_ _%$%g416363416385%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g416362416382%_ _%$%g416363416385%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g416362416382%_
                                                     _%$%g416363416385%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g416362416382%_
                                                 _%$%g416363416385%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g416362416382%_
                                             _%$%g416363416385%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g416362416382%_
                                     _%$%g416363416385%_))))))
                      (declare (not safe))
                      (_%$%g416361416439%_ _%clause-lambda416312%_))))))
        (let _%lp416236%_ ((_%rest416238%_ _%clauses416229%_)
                           (_%clauses416239%_ '())
                           (_%konts416240%_ '()))
          (let* ((_%$%rest416241416249%_ _%rest416238%_)
                 (_%$%else416243416257%_
                  (lambda ()
                    (values (reverse _%clauses416239%_)
                            (reverse _%konts416240%_))))
                 (_%$%K416245416300%_
                  (lambda (_%rest416260%_ _%clause416261%_)
                    (let* ((_%$%clause416262416269%_ _%clause416261%_)
                           (_%$%E416264416272%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (error '"No clause matching"
                                       _%$%clause416262416269%_
                                       '([clause-id . clause-lambda])))
                              '#!void))
                           (_%$%K416265416288%_
                            (lambda (_%clause-lambda416275%_
                                     _%clause-id416276%_)
                              (let* ((_%id416278%_
                                      (let ((__tmp429737 (##gensym '__kont)))
                                        (##fast-call
                                         make-symbol__0
                                         __tmp429737)))
                                     (_%id416280%_
                                      (let ()
                                        (##fast-call
                                         gx#core-quote-syntax__0
                                         _%id416278%_)))
                                     (_%_416282%_
                                      (let ()
                                        (##fast-call
                                         gxc#compile-bind-runtime!
                                         _%id416280%_)))
                                     (_g429738_
                                      (let ()
                                        (declare (not safe))
                                        (_%clause-e416234%_
                                         _%clause-lambda416275%_
                                         _%id416280%_
                                         _%rest416260%_))))
                                (begin
                                  #!void
                                  (let ((_%clause-lambda416284%_
                                         (##values-ref _g429738_ 0))
                                        (_%kont416285%_
                                         (##values-ref _g429738_ 1)))
                                    (let ((__tmp429740
                                           (cons (cons _%clause-id416276%_
                                                       _%clause-lambda416284%_)
                                                 _%clauses416239%_))
                                          (__tmp429739
                                           (cons (cons _%id416280%_
                                                       _%kont416285%_)
                                                 _%konts416240%_)))
                                      (declare (not safe))
                                      (_%lp416236%_
                                       _%rest416260%_
                                       __tmp429740
                                       __tmp429739))))))))
                      (if (pair? _%$%clause416262416269%_)
                          (let ((_%$%hd416266416291%_
                                 (##car _%$%clause416262416269%_))
                                (_%$%tl416267416293%_
                                 (##cdr _%$%clause416262416269%_)))
                            (let* ((_%clause-id416296%_ _%$%hd416266416291%_)
                                   (_%clause-lambda416298%_
                                    _%$%tl416267416293%_))
                              (declare (not safe))
                              (_%$%K416265416288%_
                               _%clause-lambda416298%_
                               _%clause-id416296%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%E416264416272%_)))))))
            (if (pair? _%$%rest416241416249%_)
                (let ((_%$%hd416246416303%_ (##car _%$%rest416241416249%_))
                      (_%$%tl416247416305%_ (##cdr _%$%rest416241416249%_)))
                  (let* ((_%clause416308%_ _%$%hd416246416303%_)
                         (_%rest416310%_ _%$%tl416247416305%_))
                    (declare (not safe))
                    (_%$%K416245416300%_ _%rest416310%_ _%clause416308%_)))
                (let () (declare (not safe)) (_%$%else416243416257%_))))))))
  (define gxc#optimize-syntax-case-closure
    (lambda (_%clause415578%_ _%negation415579%_ _%target415580%_)
      (letrec ((_%closure-e415582%_
                (lambda (_%expr415698%_)
                  (let* ((_%__stx429284429285%_ _%expr415698%_)
                         (_%$%g415705415820%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx429284429285%_)))))
                    (let ((_%__kont429286429287%_
                           (lambda (_%$%g415707416207%_
                                    _%$%g415708416208%_
                                    _%$%g415709416209%_)
                             (cons '%#if
                                   (cons _%$%g415709416209%_
                                         (cons (let ()
                                                 (declare (not safe))
                                                 (_%closure-e415582%_
                                                  _%$%g415708416208%_))
                                               (cons (let ()
                                                       (declare (not safe))
                                                       (_%closure-e415582%_
                                                        _%$%g415707416207%_))
                                                     '()))))))
                          (_%__kont429288429289%_
                           (lambda (_%$%g415722416155%_ _%$%g415723416156%_)
                             (cons '%#let-values
                                   (cons _%$%g415723416156%_
                                         (cons (let ()
                                                 (declare (not safe))
                                                 (_%closure-e415582%_
                                                  _%$%g415722416155%_))
                                               '())))))
                          (_%__kont429290429291%_
                           (lambda (_%$%g415733416101%_
                                    _%$%g415734416102%_
                                    _%$%g415735416103%_)
                             (cons '%#letrec-values
                                   (cons (cons (cons (cons _%$%g415735416103%_
                                                           '())
                                                     (cons (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%closure-e415582%_
                                                              _%$%g415734416102%_))
                                                           '()))
                                               '())
                                         (cons _%$%g415733416101%_ '())))))
                          (_%__kont429292429293%_
                           (lambda (_%$%g415757416014%_ _%$%g415758416015%_)
                             (cons '%#lambda
                                   (cons (let ((__tmp429741
                                                (lambda (_%$%g416032416035%_
                                                         _%$%g416033416037%_)
                                                  (cons _%$%g416032416035%_
                                                        _%$%g416033416037%_))))
                                           (##fast-call
                                            foldr__0
                                            __tmp429741
                                            '()
                                            _%$%g415758416015%_))
                                         (cons (let ()
                                                 (declare (not safe))
                                                 (_%closure-e415582%_
                                                  _%$%g415757416014%_))
                                               '())))))
                          (_%__kont429296429297%_
                           (lambda (_%$%g415777415946%_)
                             (cons '%#call
                                   (cons (cons (let ()
                                                 (##fast-call
                                                  gx#datum->syntax__0
                                                  '#f
                                                  '%#ref))
                                               (cons _%$%g415777415946%_ '()))
                                         '()))))
                          (_%__kont429298429299%_
                           (lambda (_%$%g415793415879%_ _%$%g415794415880%_)
                             _%expr415698%_)))
                      (let* ((_%__match429517429518%_
                              (lambda (_%$%e415795415825%_
                                       _%$%hd415796415828%_
                                       _%$%tl415797415830%_
                                       _%$%e415798415833%_
                                       _%$%hd415799415836%_
                                       _%$%tl415800415838%_
                                       _%$%e415801415841%_
                                       _%$%hd415802415844%_
                                       _%$%tl415803415846%_
                                       _%$%e415804415849%_
                                       _%$%hd415805415852%_
                                       _%$%tl415806415854%_
                                       _%__splice429300429301%_
                                       _%$%target415807415857%_
                                       _%$%tl415809415859%_)
                                (letrec ((_%$%loop415810415862%_
                                          (lambda (_%$%hd415808415865%_
                                                   _%$%arg415814415867%_)
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd415808415865%_))
                                                (let ((_%$%e415811415869%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd415808415865%_))))
                                                  (let ((_%$%lp-tl415813415874%_
                                                         (##cdr _%$%e415811415869%_))
                                                        (_%$%lp-hd415812415872%_
                                                         (##car _%$%e415811415869%_)))
                                                    (let ((__tmp429742
                                                           (cons _%$%lp-hd415812415872%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%arg415814415867%_)))
              (declare (not safe))
              (_%$%loop415810415862%_ _%$%lp-tl415813415874%_ __tmp429742))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%arg415815415877%_
                                                       (reverse _%$%arg415814415867%_)))
                                                  (_%__kont429298429299%_
                                                   _%$%arg415815415877%_
                                                   _%$%hd415805415852%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop415810415862%_
                                     _%$%target415807415857%_
                                     '())))))
                             (_%__match429509429510%_
                              (lambda (_%$%e415795415825%_
                                       _%$%hd415796415828%_
                                       _%$%tl415797415830%_
                                       _%$%e415798415833%_
                                       _%$%hd415799415836%_
                                       _%$%tl415800415838%_
                                       _%$%e415801415841%_
                                       _%$%hd415802415844%_
                                       _%$%tl415803415846%_
                                       _%$%e415804415849%_
                                       _%$%hd415805415852%_
                                       _%$%tl415806415854%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%tl415800415838%_))
                                    (let ((_%__splice429300429301%_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice->vector
                                              _%$%tl415800415838%_
                                              '0))))
                                      (let ((_%$%tl415809415859%_
                                             (##vector-ref
                                              _%__splice429300429301%_
                                              '1))
                                            (_%$%target415807415857%_
                                             (##vector-ref
                                              _%__splice429300429301%_
                                              '0)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl415809415859%_))
                                            (_%__match429517429518%_
                                             _%$%e415795415825%_
                                             _%$%hd415796415828%_
                                             _%$%tl415797415830%_
                                             _%$%e415798415833%_
                                             _%$%hd415799415836%_
                                             _%$%tl415800415838%_
                                             _%$%e415801415841%_
                                             _%$%hd415802415844%_
                                             _%$%tl415803415846%_
                                             _%$%e415804415849%_
                                             _%$%hd415805415852%_
                                             _%$%tl415806415854%_
                                             _%__splice429300429301%_
                                             _%$%target415807415857%_
                                             _%$%tl415809415859%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g415705415820%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g415705415820%_)))))
                             (_%__match429475429476%_
                              (lambda (_%$%e415778415906%_
                                       _%$%hd415779415909%_
                                       _%$%tl415780415911%_
                                       _%$%e415781415914%_
                                       _%$%hd415782415917%_
                                       _%$%tl415783415919%_
                                       _%$%e415784415922%_
                                       _%$%hd415785415925%_
                                       _%$%tl415786415927%_
                                       _%$%e415787415930%_
                                       _%$%hd415788415933%_
                                       _%$%tl415789415935%_
                                       _%$%e415790415938%_
                                       _%$%hd415791415941%_
                                       _%$%tl415792415943%_)
                                (let ((_%$%g415777415946%_
                                       _%$%hd415788415933%_))
                                  (if (let ()
                                        (##fast-call
                                         gxc#compile-free-identifier=?
                                         _%$%g415777415946%_
                                         _%negation415579%_))
                                      (_%__kont429296429297%_
                                       _%$%g415777415946%_)
                                      (_%__match429509429510%_
                                       _%$%e415778415906%_
                                       _%$%hd415779415909%_
                                       _%$%tl415780415911%_
                                       _%$%e415781415914%_
                                       _%$%hd415782415917%_
                                       _%$%tl415783415919%_
                                       _%$%e415784415922%_
                                       _%$%hd415785415925%_
                                       _%$%tl415786415927%_
                                       _%$%e415787415930%_
                                       _%$%hd415788415933%_
                                       _%$%tl415789415935%_)))))
                             (_%__match429441429442%_
                              (lambda (_%$%e415778415906%_
                                       _%$%hd415779415909%_
                                       _%$%tl415780415911%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#call
                                       _%$%hd415779415909%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl415780415911%_))
                                        (let ((_%$%e415781415914%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl415780415911%_))))
                                          (let ((_%$%tl415783415919%_
                                                 (##cdr _%$%e415781415914%_))
                                                (_%$%hd415782415917%_
                                                 (##car _%$%e415781415914%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd415782415917%_))
                                                (let ((_%$%e415784415922%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd415782415917%_))))
                                                  (let ((_%$%tl415786415927%_
                                                         (##cdr _%$%e415784415922%_))
                                                        (_%$%hd415785415925%_
                                                         (##car _%$%e415784415922%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd415785415925%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#ref
                                                               _%$%hd415785415925%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl415786415927%_))
                        (let ((_%$%e415787415930%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl415786415927%_))))
                          (let ((_%$%tl415789415935%_
                                 (##cdr _%$%e415787415930%_))
                                (_%$%hd415788415933%_
                                 (##car _%$%e415787415930%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl415789415935%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl415783415919%_))
                                    (let ((_%$%e415790415938%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl415783415919%_))))
                                      (let ((_%$%tl415792415943%_
                                             (##cdr _%$%e415790415938%_))
                                            (_%$%hd415791415941%_
                                             (##car _%$%e415790415938%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl415792415943%_))
                                            (_%__match429475429476%_
                                             _%$%e415778415906%_
                                             _%$%hd415779415909%_
                                             _%$%tl415780415911%_
                                             _%$%e415781415914%_
                                             _%$%hd415782415917%_
                                             _%$%tl415783415919%_
                                             _%$%e415784415922%_
                                             _%$%hd415785415925%_
                                             _%$%tl415786415927%_
                                             _%$%e415787415930%_
                                             _%$%hd415788415933%_
                                             _%$%tl415789415935%_
                                             _%$%e415790415938%_
                                             _%$%hd415791415941%_
                                             _%$%tl415792415943%_)
                                            (_%__match429509429510%_
                                             _%$%e415778415906%_
                                             _%$%hd415779415909%_
                                             _%$%tl415780415911%_
                                             _%$%e415781415914%_
                                             _%$%hd415782415917%_
                                             _%$%tl415783415919%_
                                             _%$%e415784415922%_
                                             _%$%hd415785415925%_
                                             _%$%tl415786415927%_
                                             _%$%e415787415930%_
                                             _%$%hd415788415933%_
                                             _%$%tl415789415935%_))))
                                    (_%__match429509429510%_
                                     _%$%e415778415906%_
                                     _%$%hd415779415909%_
                                     _%$%tl415780415911%_
                                     _%$%e415781415914%_
                                     _%$%hd415782415917%_
                                     _%$%tl415783415919%_
                                     _%$%e415784415922%_
                                     _%$%hd415785415925%_
                                     _%$%tl415786415927%_
                                     _%$%e415787415930%_
                                     _%$%hd415788415933%_
                                     _%$%tl415789415935%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g415705415820%_)))))
                        (let () (declare (not safe)) (_%$%g415705415820%_)))
                    (let () (declare (not safe)) (_%$%g415705415820%_)))
                (let () (declare (not safe)) (_%$%g415705415820%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g415705415820%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g415705415820%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g415705415820%_)))))
                             (_%__match429433429434%_
                              (lambda (_%$%e415759415968%_
                                       _%$%hd415760415971%_
                                       _%$%tl415761415973%_
                                       _%$%e415762415976%_
                                       _%$%hd415763415979%_
                                       _%$%tl415764415981%_
                                       _%__splice429294429295%_
                                       _%$%target415765415984%_
                                       _%$%tl415767415986%_)
                                (letrec ((_%$%loop415768415989%_
                                          (lambda (_%$%hd415766415992%_
                                                   _%$%id415772415994%_)
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd415766415992%_))
                                                (let ((_%$%e415769415996%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd415766415992%_))))
                                                  (let ((_%$%lp-tl415771416001%_
                                                         (##cdr _%$%e415769415996%_))
                                                        (_%$%lp-hd415770415999%_
                                                         (##car _%$%e415769415996%_)))
                                                    (let ((__tmp429743
                                                           (cons _%$%lp-hd415770415999%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%id415772415994%_)))
              (declare (not safe))
              (_%$%loop415768415989%_ _%$%lp-tl415771416001%_ __tmp429743))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%id415773416004%_
                                                       (reverse _%$%id415772415994%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl415764415981%_))
                                                      (let ((_%$%e415774416006%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl415764415981%_))))
                                                        (let ((_%$%tl415776416011%_
                                                               (##cdr _%$%e415774416006%_))
                                                              (_%$%hd415775416009%_
                                                               (##car _%$%e415774416006%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl415776416011%_))
                      (_%__kont429292429293%_
                       _%$%hd415775416009%_
                       _%$%id415773416004%_)
                      (let () (declare (not safe)) (_%$%g415705415820%_)))))
              (let () (declare (not safe)) (_%$%g415705415820%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop415768415989%_
                                     _%$%target415765415984%_
                                     '())))))
                             (_%__match429417429418%_
                              (lambda (_%$%e415759415968%_
                                       _%$%hd415760415971%_
                                       _%$%tl415761415973%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#lambda
                                       _%$%hd415760415971%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl415761415973%_))
                                        (let ((_%$%e415762415976%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl415761415973%_))))
                                          (let ((_%$%tl415764415981%_
                                                 (##cdr _%$%e415762415976%_))
                                                (_%$%hd415763415979%_
                                                 (##car _%$%e415762415976%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair/null?
                                                   _%$%hd415763415979%_))
                                                (let ((_%__splice429294429295%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#syntax-split-splice->vector
                                                          _%$%hd415763415979%_
                                                          '0))))
                                                  (let ((_%$%tl415767415986%_
                                                         (##vector-ref
                                                          _%__splice429294429295%_
                                                          '1))
                                                        (_%$%target415765415984%_
                                                         (##vector-ref
                                                          _%__splice429294429295%_
                                                          '0)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl415767415986%_))
                                                        (_%__match429433429434%_
                                                         _%$%e415759415968%_
                                                         _%$%hd415760415971%_
                                                         _%$%tl415761415973%_
                                                         _%$%e415762415976%_
                                                         _%$%hd415763415979%_
                                                         _%$%tl415764415981%_
                                                         _%__splice429294429295%_
                                                         _%$%target415765415984%_
                                                         _%$%tl415767415986%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g415705415820%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g415705415820%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g415705415820%_)))
                                    (_%__match429441429442%_
                                     _%$%e415759415968%_
                                     _%$%hd415760415971%_
                                     _%$%tl415761415973%_))))
                             (_%__match429363429364%_
                              (lambda (_%$%e415736416045%_
                                       _%$%hd415737416048%_
                                       _%$%tl415738416050%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#letrec-values
                                       _%$%hd415737416048%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl415738416050%_))
                                        (let ((_%$%e415739416053%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl415738416050%_))))
                                          (let ((_%$%tl415741416058%_
                                                 (##cdr _%$%e415739416053%_))
                                                (_%$%hd415740416056%_
                                                 (##car _%$%e415739416053%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd415740416056%_))
                                                (let ((_%$%e415742416061%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd415740416056%_))))
                                                  (let ((_%$%tl415744416066%_
                                                         (##cdr _%$%e415742416061%_))
                                                        (_%$%hd415743416064%_
                                                         (##car _%$%e415742416061%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd415743416064%_))
                                                        (let ((_%$%e415745416069%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd415743416064%_))))
                  (let ((_%$%tl415747416074%_ (##cdr _%$%e415745416069%_))
                        (_%$%hd415746416072%_ (##car _%$%e415745416069%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd415746416072%_))
                        (let ((_%$%e415748416077%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd415746416072%_))))
                          (let ((_%$%tl415750416082%_
                                 (##cdr _%$%e415748416077%_))
                                (_%$%hd415749416080%_
                                 (##car _%$%e415748416077%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl415750416082%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl415747416074%_))
                                    (let ((_%$%e415751416085%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl415747416074%_))))
                                      (let ((_%$%tl415753416090%_
                                             (##cdr _%$%e415751416085%_))
                                            (_%$%hd415752416088%_
                                             (##car _%$%e415751416085%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl415753416090%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl415744416066%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl415741416058%_))
                                                    (let ((_%$%e415754416093%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl415741416058%_))))
                                                      (let ((_%$%tl415756416098%_
                                                             (##cdr _%$%e415754416093%_))
                                                            (_%$%hd415755416096%_
                                                             (##car _%$%e415754416093%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl415756416098%_))
                                                            (_%__kont429290429291%_
                                                             _%$%hd415755416096%_
                                                             _%$%hd415752416088%_
                                                             _%$%hd415749416080%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%g415705415820%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g415705415820%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g415705415820%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g415705415820%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g415705415820%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g415705415820%_)))))
                        (let () (declare (not safe)) (_%$%g415705415820%_)))))
                (let () (declare (not safe)) (_%$%g415705415820%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g415705415820%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g415705415820%_)))
                                    (_%__match429417429418%_
                                     _%$%e415736416045%_
                                     _%$%hd415737416048%_
                                     _%$%tl415738416050%_))))
                             (_%__match429339429340%_
                              (lambda (_%$%e415724416131%_
                                       _%$%hd415725416134%_
                                       _%$%tl415726416136%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#let-values
                                       _%$%hd415725416134%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl415726416136%_))
                                        (let ((_%$%e415727416139%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl415726416136%_))))
                                          (let ((_%$%tl415729416144%_
                                                 (##cdr _%$%e415727416139%_))
                                                (_%$%hd415728416142%_
                                                 (##car _%$%e415727416139%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl415729416144%_))
                                                (let ((_%$%e415730416147%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl415729416144%_))))
                                                  (let ((_%$%tl415732416152%_
                                                         (##cdr _%$%e415730416147%_))
                                                        (_%$%hd415731416150%_
                                                         (##car _%$%e415730416147%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl415732416152%_))
                                                        (_%__kont429288429289%_
                                                         _%$%hd415731416150%_
                                                         _%$%hd415728416142%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g415705415820%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g415705415820%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g415705415820%_)))
                                    (_%__match429363429364%_
                                     _%$%e415724416131%_
                                     _%$%hd415725416134%_
                                     _%$%tl415726416136%_)))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx429284429285%_))
                            (let ((_%$%e415710416175%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx429284429285%_))))
                              (let ((_%$%tl415712416180%_
                                     (##cdr _%$%e415710416175%_))
                                    (_%$%hd415711416178%_
                                     (##car _%$%e415710416175%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd415711416178%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#if
                                           _%$%hd415711416178%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl415712416180%_))
                                            (let ((_%$%e415713416183%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl415712416180%_))))
                                              (let ((_%$%tl415715416188%_
                                                     (##cdr _%$%e415713416183%_))
                                                    (_%$%hd415714416186%_
                                                     (##car _%$%e415713416183%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl415715416188%_))
                                                    (let ((_%$%e415716416191%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl415715416188%_))))
                                                      (let ((_%$%tl415718416196%_
                                                             (##cdr _%$%e415716416191%_))
                                                            (_%$%hd415717416194%_
                                                             (##car _%$%e415716416191%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl415718416196%_))
                                                            (let ((_%$%e415719416199%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl415718416196%_))))
                      (let ((_%$%tl415721416204%_ (##cdr _%$%e415719416199%_))
                            (_%$%hd415720416202%_ (##car _%$%e415719416199%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl415721416204%_))
                            (_%__kont429286429287%_
                             _%$%hd415720416202%_
                             _%$%hd415717416194%_
                             _%$%hd415714416186%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g415705415820%_)))))
                    (let () (declare (not safe)) (_%$%g415705415820%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g415705415820%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g415705415820%_)))
                                        (_%__match429339429340%_
                                         _%$%e415710416175%_
                                         _%$%hd415711416178%_
                                         _%$%tl415712416180%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g415705415820%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g415705415820%_)))))))))
        (let* ((_%$%clause415583415590%_ _%clause415578%_)
               (_%$%E415585415593%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"No clause matching"
                           _%$%clause415583415590%_
                           '([id . kont])))
                  '#!void))
               (_%$%K415586415686%_
                (lambda (_%kont415596%_ _%id415597%_)
                  (let* ((_%$%g415599415619%_
                          (lambda (_%$%g415600415616%_)
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g415600415616%_))))
                         (_%$%g415598415683%_
                          (lambda (_%$%g415600415622%_)
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%g415600415622%_))
                                (let ((_%$%e415603415624%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g415600415622%_))))
                                  (let ((_%$%hd415604415627%_
                                         (##car _%$%e415603415624%_))
                                        (_%$%tl415605415629%_
                                         (##cdr _%$%e415603415624%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd415604415627%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#lambda
                                               _%$%hd415604415627%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl415605415629%_))
                                                (let ((_%$%e415606415632%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl415605415629%_))))
                                                  (let ((_%$%hd415607415635%_
                                                         (##car _%$%e415606415632%_))
                                                        (_%$%tl415608415637%_
                                                         (##cdr _%$%e415606415632%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd415607415635%_))
                                                        (let ((_%$%e415609415640%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd415607415635%_))))
                  (let ((_%$%hd415610415643%_ (##car _%$%e415609415640%_))
                        (_%$%tl415611415645%_ (##cdr _%$%e415609415640%_)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl415611415645%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl415608415637%_))
                            (let ((_%$%e415612415648%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl415608415637%_))))
                              (let ((_%$%hd415613415651%_
                                     (##car _%$%e415612415648%_))
                                    (_%$%tl415614415653%_
                                     (##cdr _%$%e415612415648%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl415614415653%_))
                                    (let* ((_%body415678%_
                                            (let ()
                                              (##fast-call
                                               gxc#apply-expression-subst__%
                                               '#f
                                               _%$%hd415610415643%_
                                               _%target415580%_
                                               _%$%hd415613415651%_)))
                                           (_%body415680%_
                                            (if _%negation415579%_
                                                (let ()
                                                  (declare (not safe))
                                                  (_%closure-e415582%_
                                                   _%body415678%_))
                                                _%body415678%_)))
                                      (let ((__tmp429745
                                             (let ()
                                               (##fast-call
                                                gxc#identifier-symbol
                                                _%id415597%_)))
                                            (__tmp429744
                                             (let ((__obj429575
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
                                                  __obj429575
                                                  '0
                                                  '#f))
                                               __obj429575)))
                                        (##fast-call
                                         gxc#optimizer-declare-type!__%
                                         __tmp429745
                                         __tmp429744
                                         '#t))
                                      (cons _%id415597%_
                                            (cons '%#lambda
                                                  (cons '()
                                                        (cons _%body415680%_
                                                              '())))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g415599415619%_
                                       _%$%g415600415622%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g415599415619%_ _%$%g415600415622%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%g415599415619%_ _%$%g415600415622%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g415599415619%_ _%$%g415600415622%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g415599415619%_
                                                   _%$%g415600415622%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g415599415619%_
                                               _%$%g415600415622%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g415599415619%_
                                           _%$%g415600415622%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g415599415619%_
                                   _%$%g415600415622%_))))))
                    (declare (not safe))
                    (_%$%g415598415683%_ _%kont415596%_)))))
          (if (pair? _%$%clause415583415590%_)
              (let ((_%$%hd415587415689%_ (##car _%$%clause415583415590%_))
                    (_%$%tl415588415691%_ (##cdr _%$%clause415583415590%_)))
                (let* ((_%id415694%_ _%$%hd415587415689%_)
                       (_%kont415696%_ _%$%tl415588415691%_))
                  (declare (not safe))
                  (_%$%K415586415686%_ _%kont415696%_ _%id415694%_)))
              (let () (declare (not safe)) (_%$%E415585415593%_)))))))
  (define gxc#__push-match-vars-let-values%
    (lambda (_%self415341%_ _%stx415342%_)
      (let* ((_%self415351%_ _%self415341%_)
             (_%$%g415363415380%_
              (lambda (_%$%g415364415377%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g415364415377%_))))
             (_%$%g415362415575%_
              (lambda (_%$%g415364415383%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g415364415383%_))
                    (let ((_%$%e415367415385%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g415364415383%_))))
                      (let ((_%$%hd415368415388%_ (##car _%$%e415367415385%_))
                            (_%$%tl415369415390%_ (##cdr _%$%e415367415385%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl415369415390%_))
                            (let ((_%$%e415370415393%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl415369415390%_))))
                              (let ((_%$%hd415371415396%_
                                     (##car _%$%e415370415393%_))
                                    (_%$%tl415372415398%_
                                     (##cdr _%$%e415370415393%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl415372415398%_))
                                    (let ((_%$%e415373415401%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl415372415398%_))))
                                      (let ((_%$%hd415374415404%_
                                             (##car _%$%e415373415401%_))
                                            (_%$%tl415375415406%_
                                             (##cdr _%$%e415373415401%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl415375415406%_))
                                            (let _%lp415425%_ ((_%rest415427%_
                                                                _%$%hd415371415396%_)
                                                               (_%rebind415428%_
                                                                '())
                                                               (_%vars415429%_
                                                                (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%self415351%_
                         '1
                         '#f
                         '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let* ((_%$%rest415430415438%_
                                                      _%rest415427%_)
                                                     (_%$%else415432415456%_
                                                      (lambda ()
                                                        (let ((_%sibling415446%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call __struct-copy _%self415351%_))))
                  (##unchecked-structure-set!
                   _%sibling415446%_
                   _%vars415429%_
                   '1
                   '#f
                   '#f)
                  (let ((__tmp429746
                         (lambda ()
                           (if (null? _%rebind415428%_)
                               (let ()
                                 (##fast-call
                                  gxc#compile-e__1
                                  _%sibling415446%_
                                  _%$%hd415374415404%_))
                               (let ((__tmp429747
                                      (cons '%#let-values
                                            (cons (reverse _%rebind415428%_)
                                                  (cons (let ()
                                                          (##fast-call
                                                           gxc#compile-e__1
                                                           _%sibling415446%_
                                                           _%$%hd415374415404%_))
                                                        '())))))
                                 (##fast-call
                                  gxc#xform-wrap-source
                                  __tmp429747
                                  _%stx415342%_))))))
                    (##fast-call
                     call-with-parameters__1
                     __tmp429746
                     gxc#current-compile-method
                     _%sibling415446%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%K415434415563%_
                                                      (lambda (_%rest415459%_
                                                               _%bind415460%_)
                                                        (let* ((_%__stx429520429521%_
                                                                _%bind415460%_)
                                                               (_%$%g415463415486%_
                                                                (lambda ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (declare (not safe))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx429520429521%_)))))
                  (let ((_%__kont429522429523%_
                         (lambda (_%$%g415465415538%_ _%$%g415466415539%_)
                           (let ((__tmp429748
                                  (cons _%bind415460%_ _%vars415429%_)))
                             (declare (not safe))
                             (_%lp415425%_
                              _%rest415459%_
                              _%rebind415428%_
                              __tmp429748))))
                        (_%__kont429524429525%_
                         (lambda ()
                           (let ((__tmp429749
                                  (cons _%bind415460%_ _%rebind415428%_)))
                             (declare (not safe))
                             (_%lp415425%_
                              _%rest415459%_
                              __tmp429749
                              _%vars415429%_)))))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%__stx429520429521%_))
                        (let ((_%$%e415467415498%_
                               (let ()
                                 (##fast-call
                                  gx#stx-e
                                  _%__stx429520429521%_))))
                          (let ((_%$%tl415469415503%_
                                 (##cdr _%$%e415467415498%_))
                                (_%$%hd415468415501%_
                                 (##car _%$%e415467415498%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd415468415501%_))
                                (let ((_%$%e415470415506%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd415468415501%_))))
                                  (let ((_%$%tl415472415511%_
                                         (##cdr _%$%e415470415506%_))
                                        (_%$%hd415471415509%_
                                         (##car _%$%e415470415506%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl415472415511%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl415469415503%_))
                                            (let ((_%$%e415473415514%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl415469415503%_))))
                                              (let ((_%$%tl415475415519%_
                                                     (##cdr _%$%e415473415514%_))
                                                    (_%$%hd415474415517%_
                                                     (##car _%$%e415473415514%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd415474415517%_))
                                                    (let ((_%$%e415476415522%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd415474415517%_))))
                                                      (let ((_%$%tl415478415527%_
                                                             (##cdr _%$%e415476415522%_))
                                                            (_%$%hd415477415525%_
                                                             (##car _%$%e415476415522%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd415477415525%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-eq? '%#ref _%$%hd415477415525%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl415478415527%_))
                            (let ((_%$%e415479415530%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl415478415527%_))))
                              (let ((_%$%tl415481415535%_
                                     (##cdr _%$%e415479415530%_))
                                    (_%$%hd415480415533%_
                                     (##car _%$%e415479415530%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl415481415535%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl415475415519%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont429522429523%_
                                           _%$%hd415480415533%_
                                           _%$%hd415471415509%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont429524429525%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%__kont429524429525%_)))))
                            (let ()
                              (declare (not safe))
                              (_%__kont429524429525%_)))
                        (let () (declare (not safe)) (_%__kont429524429525%_)))
                    (let () (declare (not safe)) (_%__kont429524429525%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%__kont429524429525%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%__kont429524429525%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont429524429525%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%__kont429524429525%_)))))
                        (let ()
                          (declare (not safe))
                          (_%__kont429524429525%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if (pair? _%$%rest415430415438%_)
                                                    (let ((_%$%hd415435415566%_
                                                           (##car _%$%rest415430415438%_))
                                                          (_%$%tl415436415568%_
                                                           (##cdr _%$%rest415430415438%_)))
                                                      (let* ((_%bind415571%_
                                                              _%$%hd415435415566%_)
                                                             (_%rest415573%_
                                                              _%$%tl415436415568%_))
                                                        (declare (not safe))
                                                        (_%$%K415434415563%_
                                                         _%rest415573%_
                                                         _%bind415571%_)))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else415432415456%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g415363415380%_
                                               _%$%g415364415383%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g415363415380%_
                                       _%$%g415364415383%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g415363415380%_ _%$%g415364415383%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g415363415380%_ _%$%g415364415383%_))))))
        (declare (not safe))
        (_%$%g415362415575%_ _%stx415342%_))))
  (define gxc#push-match-vars-let-values%
    (lambda (_%self415319%_ _%stx415320%_)
      (let ((_%self415329%_ _%self415319%_))
        (gxc#__push-match-vars-let-values% _%self415329%_ _%stx415320%_))))
  (define gxc#__push-match-vars-if%
    (lambda (_%self415201%_ _%stx415202%_)
      (let* ((_%self415211%_ _%self415201%_)
             (_%$%g415223415244%_
              (lambda (_%$%g415224415241%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g415224415241%_))))
             (_%$%g415222415316%_
              (lambda (_%$%g415224415247%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g415224415247%_))
                    (let ((_%$%e415228415249%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g415224415247%_))))
                      (let ((_%$%hd415229415252%_ (##car _%$%e415228415249%_))
                            (_%$%tl415230415254%_ (##cdr _%$%e415228415249%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl415230415254%_))
                            (let ((_%$%e415231415257%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl415230415254%_))))
                              (let ((_%$%hd415232415260%_
                                     (##car _%$%e415231415257%_))
                                    (_%$%tl415233415262%_
                                     (##cdr _%$%e415231415257%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl415233415262%_))
                                    (let ((_%$%e415234415265%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl415233415262%_))))
                                      (let ((_%$%hd415235415268%_
                                             (##car _%$%e415234415265%_))
                                            (_%$%tl415236415270%_
                                             (##cdr _%$%e415234415265%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl415236415270%_))
                                            (let ((_%$%e415237415273%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl415236415270%_))))
                                              (let ((_%$%hd415238415276%_
                                                     (##car _%$%e415237415273%_))
                                                    (_%$%tl415239415278%_
                                                     (##cdr _%$%e415237415273%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl415239415278%_))
                                                    (if (let ((__tmp429750
                                                               (map caar
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##unchecked-structure-ref
                             _%self415211%_
                             '1
                             '#f
                             '#f))))
                  (##fast-call
                   gxc#apply-find-var-refs__%
                   '#f
                   __tmp429750
                   _%$%hd415232415260%_))
                (let* ((_%self415301%_ _%self415211%_)
                       (_%stx415304%_ _%stx415202%_)
                       (_%self415308%_ _%self415301%_))
                  (gxc#__push-match-vars-stop _%self415308%_ _%stx415304%_))
                (let ((__tmp429751
                       (cons '%#if
                             (cons _%$%hd415232415260%_
                                   (cons (let ()
                                           (##fast-call
                                            gxc#compile-e__1
                                            _%self415211%_
                                            _%$%hd415235415268%_))
                                         (cons (let ()
                                                 (##fast-call
                                                  gxc#compile-e__1
                                                  _%self415211%_
                                                  _%$%hd415238415276%_))
                                               '()))))))
                  (##fast-call
                   gxc#xform-wrap-source
                   __tmp429751
                   _%stx415202%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g415223415244%_
                                                       _%$%g415224415247%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g415223415244%_
                                               _%$%g415224415247%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g415223415244%_
                                       _%$%g415224415247%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g415223415244%_ _%$%g415224415247%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g415223415244%_ _%$%g415224415247%_))))))
        (declare (not safe))
        (_%$%g415222415316%_ _%stx415202%_))))
  (define gxc#push-match-vars-if%
    (lambda (_%self415179%_ _%stx415180%_)
      (let ((_%self415189%_ _%self415179%_))
        (gxc#__push-match-vars-if% _%self415189%_ _%stx415180%_))))
  (define gxc#__push-match-vars-call%
    (lambda (_%self415082%_ _%stx415083%_)
      (let* ((_%self415092%_ _%self415082%_)
             (_%$%g415104415123%_
              (lambda (_%$%g415105415120%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g415105415120%_))))
             (_%$%g415103415176%_
              (lambda (_%$%g415105415126%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g415105415126%_))
                    (let ((_%$%e415107415128%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g415105415126%_))))
                      (let ((_%$%hd415108415131%_ (##car _%$%e415107415128%_))
                            (_%$%tl415109415133%_ (##cdr _%$%e415107415128%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl415109415133%_))
                            (let ((_%$%e415110415136%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl415109415133%_))))
                              (let ((_%$%hd415111415139%_
                                     (##car _%$%e415110415136%_))
                                    (_%$%tl415112415141%_
                                     (##cdr _%$%e415110415136%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd415111415139%_))
                                    (let ((_%$%e415113415144%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd415111415139%_))))
                                      (let ((_%$%hd415114415147%_
                                             (##car _%$%e415113415144%_))
                                            (_%$%tl415115415149%_
                                             (##cdr _%$%e415113415144%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd415114415147%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#ref
                                                   _%$%hd415114415147%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl415115415149%_))
                                                    (let ((_%$%e415116415152%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl415115415149%_))))
                                                      (let ((_%$%hd415117415155%_
                                                             (##car _%$%e415116415152%_))
                                                            (_%$%tl415118415157%_
                                                             (##cdr _%$%e415116415152%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl415118415157%_))
                                                            (if (and (let ((__tmp429752
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    (##unchecked-structure-ref
                                     _%self415092%_
                                     '2
                                     '#f
                                     '#f)))
                               (##fast-call
                                gxc#compile-free-identifier=?
                                _%$%hd415117415155%_
                                __tmp429752))
                             (pair? (##unchecked-structure-ref
                                     _%self415092%_
                                     '1
                                     '#f
                                     '#f)))
                        (let ((__tmp429753
                               (cons '%#let-values
                                     (cons (reverse (##unchecked-structure-ref
                                                     _%self415092%_
                                                     '1
                                                     '#f
                                                     '#f))
                                           (cons _%stx415083%_ '())))))
                          (##fast-call
                           gxc#xform-wrap-source
                           __tmp429753
                           _%stx415083%_))
                        _%stx415083%_)
                    (let ()
                      (declare (not safe))
                      (_%$%g415104415123%_ _%$%g415105415126%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g415104415123%_
                                                       _%$%g415105415126%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g415104415123%_
                                                   _%$%g415105415126%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g415104415123%_
                                               _%$%g415105415126%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g415104415123%_
                                       _%$%g415105415126%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g415104415123%_ _%$%g415105415126%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g415104415123%_ _%$%g415105415126%_))))))
        (declare (not safe))
        (_%$%g415103415176%_ _%stx415083%_))))
  (define gxc#push-match-vars-call%
    (lambda (_%self415060%_ _%stx415061%_)
      (let ((_%self415070%_ _%self415060%_))
        (gxc#__push-match-vars-call% _%self415070%_ _%stx415061%_))))
  (define gxc#__push-match-vars-stop
    (lambda (_%self415038%_ _%stx415039%_)
      (let ((_%self415048%_ _%self415038%_))
        (if (null? (##unchecked-structure-ref _%self415048%_ '1 '#f '#f))
            _%stx415039%_
            (let ((__tmp429754
                   (cons '%#let-values
                         (cons (reverse (##unchecked-structure-ref
                                         _%self415048%_
                                         '1
                                         '#f
                                         '#f))
                               (cons _%stx415039%_ '())))))
              (##fast-call
               gxc#xform-wrap-source
               __tmp429754
               _%stx415039%_))))))
  (define gxc#push-match-vars-stop
    (lambda (_%self415016%_ _%stx415017%_)
      (let ((_%self415026%_ _%self415016%_))
        (gxc#__push-match-vars-stop _%self415026%_ _%stx415017%_)))))
