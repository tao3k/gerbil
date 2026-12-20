(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (inlining-limit 200))
  (define gxc#::optimize-annotated::t
    (let ((__tmp429777 (list gxc#::basic-xform::t))
          (__tmp429776 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::optimize-annotated::t
       '::optimize-annotated
       __tmp429777
       '()
       __tmp429776
       '#f)))
  (define gxc#::optimize-annotated?
    (let () (##fast-call __make-class-predicate gxc#::optimize-annotated::t)))
  (define gxc#make-::optimize-annotated
    (lambda _%$args426655%_
      (##apply make-instance gxc#::optimize-annotated::t _%$args426655%_)))
  (define gxc#::optimize-annotated-bind-methods!
    (let ((__tmp429778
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
      (##fast-call make-atomic-promise __tmp429778)))
  (define gxc#apply-optimize-annotated
    (lambda (_%stx426645%_)
      (force gxc#::optimize-annotated-bind-methods!)
      (let* ((_%self426648%_
              (let ((__obj429768 (##structure gxc#::optimize-annotated::t)))
                __obj429768))
             (__tmp429779
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self426648%_
                   _%stx426645%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp429779
         gxc#current-compile-method
         _%self426648%_))))
  (define gxc#::generate-runtime-repr::t
    (let ((__tmp429781 (list gxc#::generate-runtime::t))
          (__tmp429780 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::generate-runtime-repr::t
       '::generate-runtime-repr
       __tmp429781
       '()
       __tmp429780
       '#f)))
  (define gxc#::generate-runtime-repr?
    (let ()
      (##fast-call __make-class-predicate gxc#::generate-runtime-repr::t)))
  (define gxc#make-::generate-runtime-repr
    (lambda _%$args426642%_
      (##apply make-instance gxc#::generate-runtime-repr::t _%$args426642%_)))
  (define gxc#::generate-runtime-repr-bind-methods!
    (let ((__tmp429782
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
      (##fast-call make-atomic-promise __tmp429782)))
  (define gxc#apply-generate-runtime-repr
    (lambda (_%stx426632%_)
      (force gxc#::generate-runtime-repr-bind-methods!)
      (let* ((_%self426635%_
              (let ((__obj429770 (##structure gxc#::generate-runtime-repr::t)))
                __obj429770))
             (__tmp429783
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self426635%_
                   _%stx426632%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp429783
         gxc#current-compile-method
         _%self426635%_))))
  (define gxc#::push-match-vars::t
    (let ((__tmp429785 (list)) (__tmp429784 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::push-match-vars::t
       '::push-match-vars
       __tmp429785
       '(vars K)
       __tmp429784
       '#f)))
  (define gxc#::push-match-vars?
    (let () (##fast-call __make-class-predicate gxc#::push-match-vars::t)))
  (define gxc#make-::push-match-vars
    (lambda _%$args426629%_
      (##apply make-instance gxc#::push-match-vars::t _%$args426629%_)))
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
    (let ((__tmp429786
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
      (##fast-call make-atomic-promise __tmp429786)))
  (define gxc#apply-push-match-vars__%
    (lambda (_%@@keywords426597%_
             _%$%vars426593426598%_
             _%$%K426594426599%_
             _%stx426600%_)
      (let* ((_%vars426603%_
              (if (eq? _%$%vars426593426598%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'vars:))
                  _%$%vars426593426598%_))
             (_%K426605%_
              (if (eq? _%$%K426594426599%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'K:))
                  _%$%K426594426599%_)))
        (force gxc#::push-match-vars-bind-methods!)
        (let* ((_%self426607%_
                (let ((__obj429772
                       (##structure gxc#::push-match-vars::t '#f '#f)))
                  (##unchecked-structure-set!
                   __obj429772
                   _%vars426603%_
                   '1
                   '#f
                   '#f)
                  (##unchecked-structure-set!
                   __obj429772
                   _%K426605%_
                   '2
                   '#f
                   '#f)
                  __obj429772))
               (__tmp429787
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self426607%_
                     _%stx426600%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp429787
           gxc#current-compile-method
           _%self426607%_)))))
  (define gxc#apply-push-match-vars__@
    (letrec ((_g429790_
              (lambda (_g429791_
                       #!optional
                       (_g429793_ '#!missing-argument)
                       #!rest
                       _g429792_)
                (if (##vector? _g429791_)
                    (let _g429794_ ((_g429796_ _g429793_) (_g429797_ #f))
                      (cond ((##not (##pair? _g429796_))
                             (##apply gxc#apply-push-match-vars__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g429793_))
                            ((##keyword? (##car _g429796_))
                             (let _g429795_ ((_g429796_ _g429796_)
                                             (_g429788_ absent-value)
                                             (_g429789_ absent-value))
                               (if (##pair? _g429796_)
                                   (let ((_g429798_ (##car _g429796_))
                                         (_g429799_ (##cdr _g429796_)))
                                     (cond ((##not (##pair? _g429799_))
                                            (##apply keyword-dispatch
                                                     _g429791_
                                                     _g429790_
                                                     _g429793_))
                                           ((and (##eq? _g429798_ 'vars:)
                                                 (##eq? _g429788_
                                                        absent-value))
                                            (_g429795_
                                             (##cdr _g429799_)
                                             (##car _g429799_)
                                             _g429789_))
                                           ((and (##eq? _g429798_ 'K:)
                                                 (##eq? _g429789_
                                                        absent-value))
                                            (_g429795_
                                             (##cdr _g429799_)
                                             _g429788_
                                             (##car _g429799_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g429791_
                                                     _g429790_
                                                     _g429793_))))
                                   (if _g429797_
                                       (begin
                                         (##set-cdr! _g429797_ '())
                                         (##apply gxc#apply-push-match-vars__%
                                                  #f
                                                  _g429788_
                                                  _g429789_
                                                  _g429793_))
                                       (gxc#apply-push-match-vars__%
                                        #f
                                        _g429788_
                                        _g429789_)))))
                            ((or (##eq? (##car _g429796_) '#!key)
                                 (##eq? (##car _g429796_) '#!rest))
                             (##apply keyword-dispatch
                                      _g429791_
                                      _g429790_
                                      _g429793_))
                            (else (_g429794_ (##cdr _g429796_) _g429796_))))
                    (##apply gxc#apply-push-match-vars__%
                             _g429791_
                             (symbolic-table-ref _g429791_ 'vars: absent-value)
                             (symbolic-table-ref _g429791_ 'K: absent-value)
                             (if (##eq? _g429793_ '#!missing-argument)
                                 _g429792_
                                 (##cons _g429793_ _g429792_)))))))
      _g429790_))
  (define gxc#apply-push-match-vars
    (lambda _%$%args426595426625%_
      (gxc#apply-push-match-vars__@ '#(K: vars:) _%$%args426595426625%_)))
  (define gxc#current-annotation-optimizer (make-parameter '()))
  (define gxc#optimize-annotation%
    (lambda (_%self426505%_ _%stx426506%_)
      (let* ((_%__stx426678426679%_ _%stx426506%_)
             (_%$%g426509426526%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx426678426679%_)))))
        (let ((_%__kont426680426681%_
               (lambda (_%$%g426511426562%_ _%$%g426512426563%_)
                 (let ((_%ann426579%_
                        (let () (##fast-call gx#stx-e _%$%g426512426563%_))))
                   (let ((__tmp429801
                          (lambda ()
                            (let ((_%$e426582%_ _%ann426579%_))
                              (if (eq? '@match _%$e426582%_)
                                  (if (memq '@no-optimize-match
                                            (let ()
                                              (declare (not safe))
                                              (gxc#current-annotation-optimizer)))
                                      (let ()
                                        (##fast-call
                                         gxc#compile-e__0
                                         _%$%g426511426562%_))
                                      (let ()
                                        (let ()
                                          (declare (not safe))
                                          (gxc#verbose
                                           '"Optimizing match expansion"))
                                        (gxc#optimize-match
                                         _%$%g426511426562%_)))
                                  (if (eq? '@syntax-case _%$e426582%_)
                                      (if (memq '@no-optimize-syntax-case
                                                (let ()
                                                  (declare (not safe))
                                                  (gxc#current-annotation-optimizer)))
                                          (let ()
                                            (##fast-call
                                             gxc#compile-e__0
                                             _%$%g426511426562%_))
                                          (let ()
                                            (let ()
                                              (declare (not safe))
                                              (gxc#verbose
                                               '"Optimizing syntax-case expansion"))
                                            (gxc#optimize-syntax-case
                                             _%$%g426511426562%_)))
                                      (let ()
                                        (##fast-call
                                         gxc#compile-e__0
                                         _%$%g426511426562%_)))))))
                         (__tmp429800
                          (cons _%ann426579%_
                                (let ()
                                  (declare (not safe))
                                  (gxc#current-annotation-optimizer)))))
                     (##fast-call
                      call-with-parameters__1
                      __tmp429801
                      gxc#current-annotation-optimizer
                      __tmp429800)))))
              (_%__kont426682426683%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#xform-begin-annotation%
                    _%self426505%_
                    _%stx426506%_)))))
          (let ((_%__match426703426704%_
                 (lambda (_%$%e426513426538%_
                          _%$%hd426514426541%_
                          _%$%tl426515426543%_
                          _%$%e426516426546%_
                          _%$%hd426517426549%_
                          _%$%tl426518426551%_
                          _%$%e426519426554%_
                          _%$%hd426520426557%_
                          _%$%tl426521426559%_)
                   (let ((_%$%g426511426562%_ _%$%hd426520426557%_)
                         (_%$%g426512426563%_ _%$%hd426517426549%_))
                     (if (let ()
                           (##fast-call gx#identifier? _%$%g426512426563%_))
                         (_%__kont426680426681%_
                          _%$%g426511426562%_
                          _%$%g426512426563%_)
                         (_%__kont426682426683%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx426678426679%_))
                (let ((_%$%e426513426538%_
                       (let () (##fast-call gx#stx-e _%__stx426678426679%_))))
                  (let ((_%$%tl426515426543%_ (##cdr _%$%e426513426538%_))
                        (_%$%hd426514426541%_ (##car _%$%e426513426538%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl426515426543%_))
                        (let ((_%$%e426516426546%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl426515426543%_))))
                          (let ((_%$%tl426518426551%_
                                 (##cdr _%$%e426516426546%_))
                                (_%$%hd426517426549%_
                                 (##car _%$%e426516426546%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl426518426551%_))
                                (let ((_%$%e426519426554%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl426518426551%_))))
                                  (let ((_%$%tl426521426559%_
                                         (##cdr _%$%e426519426554%_))
                                        (_%$%hd426520426557%_
                                         (##car _%$%e426519426554%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl426521426559%_))
                                        (_%__match426703426704%_
                                         _%$%e426513426538%_
                                         _%$%hd426514426541%_
                                         _%$%tl426515426543%_
                                         _%$%e426516426546%_
                                         _%$%hd426517426549%_
                                         _%$%tl426518426551%_
                                         _%$%e426519426554%_
                                         _%$%hd426520426557%_
                                         _%$%tl426521426559%_)
                                        (_%__kont426682426683%_))))
                                (_%__kont426682426683%_))))
                        (_%__kont426682426683%_))))
                (_%__kont426682426683%_)))))))
  (define gxc#optimize-match
    (lambda (_%stx425806%_)
      (let* ((_%$%g425808425838%_
              (lambda (_%$%g425809425835%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g425809425835%_))))
             (_%$%g425807426502%_
              (lambda (_%$%g425809425841%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g425809425841%_))
                    (let ((_%$%e425813425843%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g425809425841%_))))
                      (let ((_%$%hd425814425846%_ (##car _%$%e425813425843%_))
                            (_%$%tl425815425848%_ (##cdr _%$%e425813425843%_)))
                        (if (let ()
                              (##fast-call
                               gx#identifier?
                               _%$%hd425814425846%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-eq?
                                   '%#let-values
                                   _%$%hd425814425846%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl425815425848%_))
                                    (let ((_%$%e425816425851%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl425815425848%_))))
                                      (let ((_%$%hd425817425854%_
                                             (##car _%$%e425816425851%_))
                                            (_%$%tl425818425856%_
                                             (##cdr _%$%e425816425851%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd425817425854%_))
                                            (let ((_%$%e425819425859%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd425817425854%_))))
                                              (let ((_%$%hd425820425862%_
                                                     (##car _%$%e425819425859%_))
                                                    (_%$%tl425821425864%_
                                                     (##cdr _%$%e425819425859%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd425820425862%_))
                                                    (let ((_%$%e425822425867%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd425820425862%_))))
                                                      (let ((_%$%hd425823425870%_
                                                             (##car _%$%e425822425867%_))
                                                            (_%$%tl425824425872%_
                                                             (##cdr _%$%e425822425867%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%hd425823425870%_))
                                                            (let ((_%$%e425825425875%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%hd425823425870%_))))
                      (let ((_%$%hd425826425878%_ (##car _%$%e425825425875%_))
                            (_%$%tl425827425880%_ (##cdr _%$%e425825425875%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl425827425880%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl425824425872%_))
                                (let ((_%$%e425828425883%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl425824425872%_))))
                                  (let ((_%$%hd425829425886%_
                                         (##car _%$%e425828425883%_))
                                        (_%$%tl425830425888%_
                                         (##cdr _%$%e425828425883%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl425830425888%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl425821425864%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl425818425856%_))
                                                (let ((_%$%e425831425891%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl425818425856%_))))
                                                  (let ((_%$%hd425832425894%_
                                                         (##car _%$%e425831425891%_))
                                                        (_%$%tl425833425896%_
                                                         (##cdr _%$%e425831425891%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl425833425896%_))
                                                        (let _%lp425925%_ ((_%body425927%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    _%$%hd425832425894%_)
                                   (_%negation425928%_
                                    (cons _%$%hd425826425878%_
                                          _%$%hd425829425886%_))
                                   (_%clauses425929%_ '())
                                   (_%konts425930%_ '()))
                  (let* ((_%__stx426886426887%_ _%body425927%_)
                         (_%$%g425933425973%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx426886426887%_)))))
                    (let ((_%__kont426888426889%_
                           (lambda (_%$%g425935426303%_)
                             (let* ((_%__stx426822426823%_ _%$%g425935426303%_)
                                    (_%$%g426317426347%_
                                     (lambda ()
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%__stx426822426823%_)))))
                               (let ((_%__kont426824426825%_
                                      (lambda (_%$%g426319426442%_
                                               _%$%g426320426443%_
                                               _%$%g426321426444%_)
                                        (if (null? _%clauses425929%_)
                                            (let* ((_%$%negation426468426475%_
                                                    _%negation425928%_)
                                                   (_%$%E426470426478%_
                                                    (lambda ()
                                                      (let ()
                                                        (declare (not safe))
                                                        (error '"No clause matching"
                                                               _%$%negation426468426475%_
                                                               '([E
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          .
                          negate])))
              '#!void))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%$%K426471426484%_
                                                    (lambda (_%negate426481%_
                                                             _%E426482%_)
                                                      (let ((__tmp429802
                                                             (cons '%#let-values
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons (cons (cons (cons _%E426482%_ '())
                                             (cons _%negate426481%_ '()))
                                       '())
                                 (cons (cons '%#let-values
                                             (cons (cons (cons (cons _%$%g426321426444%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '())
                       (cons (let ()
                               (##fast-call
                                gxc#compile-e__0
                                _%$%g426320426443%_))
                             '()))
                 '())
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (cons _%$%g426319426442%_
                                                         '())))
                                       '())))))
                (##fast-call
                 gxc#xform-wrap-source
                 __tmp429802
                 _%stx425806%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (if (pair? _%$%negation426468426475%_)
                                                  (let ((_%$%hd426472426487%_
                                                         (##car _%$%negation426468426475%_))
                                                        (_%$%tl426473426489%_
                                                         (##cdr _%$%negation426468426475%_)))
                                                    (let* ((_%E426492%_
                                                            _%$%hd426472426487%_)
                                                           (_%negate426494%_
                                                            _%$%tl426473426489%_))
                                                      (declare (not safe))
                                                      (_%$%K426471426484%_
                                                       _%negate426494%_
                                                       _%E426492%_)))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%E426470426478%_))))
                                            (gxc#optimize-match-body
                                             _%stx425806%_
                                             _%negation425928%_
                                             (cons (cons '#f
                                                         (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#datum->syntax__0 '#f '%#lambda))
                       (cons '() (cons _%$%g426319426442%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   _%clauses425929%_)
                                             (cons (cons _%$%g426321426444%_
                                                         (let ()
                                                           (##fast-call
                                                            gxc#compile-e__0
                                                            _%$%g426320426443%_)))
                                                   _%konts425930%_)))))
                                     (_%__kont426826426827%_
                                      (lambda ()
                                        (let* ((_%$%negation426353426360%_
                                                _%negation425928%_)
                                               (_%$%E426355426363%_
                                                (lambda ()
                                                  (let ()
                                                    (declare (not safe))
                                                    (error '"No clause matching"
                                                           _%$%negation426353426360%_
                                                           '([E . negate])))
                                                  '#!void))
                                               (_%$%K426356426369%_
                                                (lambda (_%negate426366%_
                                                         _%E426367%_)
                                                  (let ((__tmp429803
                                                         (cons '%#let-values
                                                               (cons (cons (cons (cons _%E426367%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                               '())
                                         (cons _%negate426366%_ '()))
                                   '())
                             (cons _%$%g425935426303%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     gxc#xform-wrap-source
                                                     __tmp429803
                                                     _%stx425806%_)))))
                                          (if (pair? _%$%negation426353426360%_)
                                              (let ((_%$%hd426357426372%_
                                                     (##car _%$%negation426353426360%_))
                                                    (_%$%tl426358426374%_
                                                     (##cdr _%$%negation426353426360%_)))
                                                (let* ((_%E426377%_
                                                        _%$%hd426357426372%_)
                                                       (_%negate426379%_
                                                        _%$%tl426358426374%_))
                                                  (declare (not safe))
                                                  (_%$%K426356426369%_
                                                   _%negate426379%_
                                                   _%E426377%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%E426355426363%_)))))))
                                 (let ((_%$%g426316426381%_
                                        (lambda ()
                                          (if (null? _%clauses425929%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%__kont426826426827%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g426317426347%_))))))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%__stx426822426823%_))
                                       (let ((_%$%e426322426386%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%__stx426822426823%_))))
                                         (let ((_%$%tl426324426391%_
                                                (##cdr _%$%e426322426386%_))
                                               (_%$%hd426323426389%_
                                                (##car _%$%e426322426386%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#identifier?
                                                  _%$%hd426323426389%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-eq?
                                                      '%#let-values
                                                      _%$%hd426323426389%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl426324426391%_))
                                                       (let ((_%$%e426325426394%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl426324426391%_))))
                 (let ((_%$%tl426327426399%_ (##cdr _%$%e426325426394%_))
                       (_%$%hd426326426397%_ (##car _%$%e426325426394%_)))
                   (if (let () (##fast-call gx#stx-pair? _%$%hd426326426397%_))
                       (let ((_%$%e426328426402%_
                              (let ()
                                (##fast-call gx#stx-e _%$%hd426326426397%_))))
                         (let ((_%$%tl426330426407%_
                                (##cdr _%$%e426328426402%_))
                               (_%$%hd426329426405%_
                                (##car _%$%e426328426402%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%hd426329426405%_))
                               (let ((_%$%e426331426410%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%hd426329426405%_))))
                                 (let ((_%$%tl426333426415%_
                                        (##cdr _%$%e426331426410%_))
                                       (_%$%hd426332426413%_
                                        (##car _%$%e426331426410%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd426332426413%_))
                                       (let ((_%$%e426334426418%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd426332426413%_))))
                                         (let ((_%$%tl426336426423%_
                                                (##cdr _%$%e426334426418%_))
                                               (_%$%hd426335426421%_
                                                (##car _%$%e426334426418%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-null?
                                                  _%$%tl426336426423%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl426333426415%_))
                                                   (let ((_%$%e426337426426%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl426333426415%_))))
                                                     (let ((_%$%tl426339426431%_
                                                            (##cdr _%$%e426337426426%_))
                                                           (_%$%hd426338426429%_
                                                            (##car _%$%e426337426426%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl426339426431%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-null? _%$%tl426330426407%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl426327426399%_))
                           (let ((_%$%e426340426434%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl426327426399%_))))
                             (let ((_%$%tl426342426439%_
                                    (##cdr _%$%e426340426434%_))
                                   (_%$%hd426341426437%_
                                    (##car _%$%e426340426434%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl426342426439%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%__kont426824426825%_
                                      _%$%hd426341426437%_
                                      _%$%hd426338426429%_
                                      _%$%hd426335426421%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g426316426381%_)))))
                           (let () (declare (not safe)) (_%$%g426316426381%_)))
                       (let () (declare (not safe)) (_%$%g426316426381%_)))
                   (let () (declare (not safe)) (_%$%g426316426381%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g426316426381%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g426316426381%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g426316426381%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g426316426381%_)))))
                       (let () (declare (not safe)) (_%$%g426316426381%_)))))
               (let () (declare (not safe)) (_%$%g426316426381%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g426316426381%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g426316426381%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g426316426381%_))))))))
                          (_%__kont426890426891%_
                           (lambda (_%$%g425945426034%_
                                    _%$%g425946426035%_
                                    _%$%g425947426036%_)
                             (let* ((_%__stx426706426707%_ _%$%g425946426035%_)
                                    (_%$%g426063426112%_
                                     (lambda ()
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%__stx426706426707%_)))))
                               (let ((_%__kont426708426709%_
                                      (lambda (_%$%g426065426240%_
                                               _%$%g426066426241%_
                                               _%$%g426067426242%_)
                                        (let ((__tmp429805
                                               (cons (cons _%$%g425947426036%_
                                                           (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#datum->syntax__0 '#f '%#lambda))
                         (cons '() (cons _%$%g426065426240%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%clauses425929%_))
                                              (__tmp429804
                                               (cons (cons _%$%g426067426242%_
                                                           (let ()
                                                             (##fast-call
                                                              gxc#compile-e__0
                                                              _%$%g426066426241%_)))
                                                     _%konts425930%_)))
                                          (declare (not safe))
                                          (_%lp425925%_
                                           _%$%g425945426034%_
                                           _%negation425928%_
                                           __tmp429805
                                           __tmp429804))))
                                     (_%__kont426710426711%_
                                      (lambda (_%$%g426098426141%_)
                                        (let ((__tmp429806
                                               (cons _%$%g425947426036%_
                                                     (let ()
                                                       (##fast-call
                                                        gxc#compile-e__0
                                                        _%$%g426098426141%_)))))
                                          (declare (not safe))
                                          (_%lp425925%_
                                           _%$%g425945426034%_
                                           __tmp429806
                                           _%clauses425929%_
                                           _%konts425930%_)))))
                                 (let ((_%__match426799426800%_
                                        (lambda (_%$%e426099426117%_
                                                 _%$%hd426100426120%_
                                                 _%$%tl426101426122%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#begin-annotation
                                                 _%$%hd426100426120%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl426101426122%_))
                                                  (let ((_%$%e426102426125%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl426101426122%_))))
                                                    (let ((_%$%tl426104426130%_
                                                           (##cdr _%$%e426102426125%_))
                                                          (_%$%hd426103426128%_
                                                           (##car _%$%e426102426125%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#identifier?
                                                             _%$%hd426103426128%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-eq?
                         '@match-else
                         _%$%hd426103426128%_))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl426104426130%_))
                          (let ((_%$%e426105426133%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl426104426130%_))))
                            (let ((_%$%tl426107426138%_
                                   (##cdr _%$%e426105426133%_))
                                  (_%$%hd426106426136%_
                                   (##car _%$%e426105426133%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl426107426138%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%__kont426710426711%_
                                     _%$%hd426106426136%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g426063426112%_)))))
                          (let () (declare (not safe)) (_%$%g426063426112%_)))
                      (let () (declare (not safe)) (_%$%g426063426112%_)))
                  (let () (declare (not safe)) (_%$%g426063426112%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g426063426112%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g426063426112%_))))))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%__stx426706426707%_))
                                       (let ((_%$%e426068426160%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%__stx426706426707%_))))
                                         (let ((_%$%tl426070426165%_
                                                (##cdr _%$%e426068426160%_))
                                               (_%$%hd426069426163%_
                                                (##car _%$%e426068426160%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#identifier?
                                                  _%$%hd426069426163%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-eq?
                                                      '%#lambda
                                                      _%$%hd426069426163%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl426070426165%_))
                                                       (let ((_%$%e426071426168%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl426070426165%_))))
                 (let ((_%$%tl426073426173%_ (##cdr _%$%e426071426168%_))
                       (_%$%hd426072426171%_ (##car _%$%e426071426168%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%hd426072426171%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl426073426173%_))
                           (let ((_%$%e426074426176%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl426073426173%_))))
                             (let ((_%$%tl426076426181%_
                                    (##cdr _%$%e426074426176%_))
                                   (_%$%hd426075426179%_
                                    (##car _%$%e426074426176%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd426075426179%_))
                                   (let ((_%$%e426077426184%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd426075426179%_))))
                                     (let ((_%$%tl426079426189%_
                                            (##cdr _%$%e426077426184%_))
                                           (_%$%hd426078426187%_
                                            (##car _%$%e426077426184%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#identifier?
                                              _%$%hd426078426187%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-eq?
                                                  '%#let-values
                                                  _%$%hd426078426187%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl426079426189%_))
                                                   (let ((_%$%e426080426192%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl426079426189%_))))
                                                     (let ((_%$%tl426082426197%_
                                                            (##cdr _%$%e426080426192%_))
                                                           (_%$%hd426081426195%_
                                                            (##car _%$%e426080426192%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%hd426081426195%_))
                                                           (let ((_%$%e426083426200%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%hd426081426195%_))))
                     (let ((_%$%tl426085426205%_ (##cdr _%$%e426083426200%_))
                           (_%$%hd426084426203%_ (##car _%$%e426083426200%_)))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%hd426084426203%_))
                           (let ((_%$%e426086426208%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%hd426084426203%_))))
                             (let ((_%$%tl426088426213%_
                                    (##cdr _%$%e426086426208%_))
                                   (_%$%hd426087426211%_
                                    (##car _%$%e426086426208%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd426087426211%_))
                                   (let ((_%$%e426089426216%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd426087426211%_))))
                                     (let ((_%$%tl426091426221%_
                                            (##cdr _%$%e426089426216%_))
                                           (_%$%hd426090426219%_
                                            (##car _%$%e426089426216%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-null?
                                              _%$%tl426091426221%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%tl426088426213%_))
                                               (let ((_%$%e426092426224%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%tl426088426213%_))))
                                                 (let ((_%$%tl426094426229%_
                                                        (##cdr _%$%e426092426224%_))
                                                       (_%$%hd426093426227%_
                                                        (##car _%$%e426092426224%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-null?
                                                          _%$%tl426094426229%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl426085426205%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%tl426082426197%_))
                       (let ((_%$%e426095426232%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl426082426197%_))))
                         (let ((_%$%tl426097426237%_
                                (##cdr _%$%e426095426232%_))
                               (_%$%hd426096426235%_
                                (##car _%$%e426095426232%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl426097426237%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl426076426181%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%__kont426708426709%_
                                      _%$%hd426096426235%_
                                      _%$%hd426093426227%_
                                      _%$%hd426090426219%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g426063426112%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g426063426112%_)))))
                       (let () (declare (not safe)) (_%$%g426063426112%_)))
                   (let () (declare (not safe)) (_%$%g426063426112%_)))
               (let () (declare (not safe)) (_%$%g426063426112%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g426063426112%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g426063426112%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g426063426112%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%g426063426112%_)))))
                   (let () (declare (not safe)) (_%$%g426063426112%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g426063426112%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g426063426112%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g426063426112%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g426063426112%_)))))
                           (let () (declare (not safe)) (_%$%g426063426112%_)))
                       (let () (declare (not safe)) (_%$%g426063426112%_)))))
               (let () (declare (not safe)) (_%$%g426063426112%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%__match426799426800%_
                                                      _%$%e426068426160%_
                                                      _%$%hd426069426163%_
                                                      _%$%tl426070426165%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g426063426112%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g426063426112%_)))))))))
                      (let ((_%__match426927426928%_
                             (lambda (_%$%e425948425978%_
                                      _%$%hd425949425981%_
                                      _%$%tl425950425983%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-eq?
                                      '%#let-values
                                      _%$%hd425949425981%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%tl425950425983%_))
                                       (let ((_%$%e425951425986%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%tl425950425983%_))))
                                         (let ((_%$%tl425953425991%_
                                                (##cdr _%$%e425951425986%_))
                                               (_%$%hd425952425989%_
                                                (##car _%$%e425951425986%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%hd425952425989%_))
                                               (let ((_%$%e425954425994%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%hd425952425989%_))))
                                                 (let ((_%$%tl425956425999%_
                                                        (##cdr _%$%e425954425994%_))
                                                       (_%$%hd425955425997%_
                                                        (##car _%$%e425954425994%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%hd425955425997%_))
                                                       (let ((_%$%e425957426002%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%hd425955425997%_))))
                 (let ((_%$%tl425959426007%_ (##cdr _%$%e425957426002%_))
                       (_%$%hd425958426005%_ (##car _%$%e425957426002%_)))
                   (if (let () (##fast-call gx#stx-pair? _%$%hd425958426005%_))
                       (let ((_%$%e425960426010%_
                              (let ()
                                (##fast-call gx#stx-e _%$%hd425958426005%_))))
                         (let ((_%$%tl425962426015%_
                                (##cdr _%$%e425960426010%_))
                               (_%$%hd425961426013%_
                                (##car _%$%e425960426010%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl425962426015%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%tl425959426007%_))
                                   (let ((_%$%e425963426018%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%tl425959426007%_))))
                                     (let ((_%$%tl425965426023%_
                                            (##cdr _%$%e425963426018%_))
                                           (_%$%hd425964426021%_
                                            (##car _%$%e425963426018%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-null?
                                              _%$%tl425965426023%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-null?
                                                  _%$%tl425956425999%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl425953425991%_))
                                                   (let ((_%$%e425966426026%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl425953425991%_))))
                                                     (let ((_%$%tl425968426031%_
                                                            (##cdr _%$%e425966426026%_))
                                                           (_%$%hd425967426029%_
                                                            (##car _%$%e425966426026%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl425968426031%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%__kont426890426891%_
                                                              _%$%hd425967426029%_
                                                              _%$%hd425964426021%_
                                                              _%$%hd425961426013%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%g425933425973%_)))))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g425933425973%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g425933425973%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g425933425973%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g425933425973%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g425933425973%_)))))
                       (let () (declare (not safe)) (_%$%g425933425973%_)))))
               (let () (declare (not safe)) (_%$%g425933425973%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g425933425973%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g425933425973%_)))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g425933425973%_))))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx426886426887%_))
                            (let ((_%$%e425936426279%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx426886426887%_))))
                              (let ((_%$%tl425938426284%_
                                     (##cdr _%$%e425936426279%_))
                                    (_%$%hd425937426282%_
                                     (##car _%$%e425936426279%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd425937426282%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#begin-annotation
                                           _%$%hd425937426282%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl425938426284%_))
                                            (let ((_%$%e425939426287%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl425938426284%_))))
                                              (let ((_%$%tl425941426292%_
                                                     (##cdr _%$%e425939426287%_))
                                                    (_%$%hd425940426290%_
                                                     (##car _%$%e425939426287%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd425940426290%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '@match-body
                                                           _%$%hd425940426290%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl425941426292%_))
                                                            (let ((_%$%e425942426295%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl425941426292%_))))
                      (let ((_%$%tl425944426300%_ (##cdr _%$%e425942426295%_))
                            (_%$%hd425943426298%_ (##car _%$%e425942426295%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl425944426300%_))
                            (let ()
                              (declare (not safe))
                              (_%__kont426888426889%_ _%$%hd425943426298%_))
                            (let ()
                              (declare (not safe))
                              (_%$%g425933425973%_)))))
                    (let () (declare (not safe)) (_%$%g425933425973%_)))
                (let () (declare (not safe)) (_%$%g425933425973%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g425933425973%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g425933425973%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%__match426927426928%_
                                           _%$%e425936426279%_
                                           _%$%hd425937426282%_
                                           _%$%tl425938426284%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g425933425973%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g425933425973%_)))))))
                (let ()
                  (declare (not safe))
                  (_%$%g425808425838%_ _%$%g425809425841%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g425808425838%_
                                                   _%$%g425809425841%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g425808425838%_
                                               _%$%g425809425841%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g425808425838%_
                                           _%$%g425809425841%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g425808425838%_ _%$%g425809425841%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g425808425838%_ _%$%g425809425841%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g425808425838%_ _%$%g425809425841%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g425808425838%_
                                                       _%$%g425809425841%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g425808425838%_
                                               _%$%g425809425841%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g425808425838%_
                                       _%$%g425809425841%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g425808425838%_ _%$%g425809425841%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g425808425838%_ _%$%g425809425841%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g425808425838%_ _%$%g425809425841%_))))))
        (declare (not safe))
        (_%$%g425807426502%_ _%stx425806%_))))
  (define gxc#optimize-match-body
    (lambda (_%stx425517%_
             _%negation425518%_
             _%clauses425519%_
             _%konts425520%_)
      (letrec ((_%push-variables425522%_
                (lambda (_%clause425766%_ _%kont425767%_)
                  (let ((_%$%clause425768425778%_ _%clause425766%_)
                        (_%$%kont425769425779%_ _%kont425767%_))
                    (let* ((_%$%E425771425782%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (error '"No clause matching"
                                       _%$%clause425768425778%_
                                       _%$%kont425769425779%_
                                       '([clause-name . clause-lambda]
                                         [K . _])))
                              '#!void))
                           (_%$%K425772425789%_
                            (lambda (_%clause-lambda425785%_
                                     _%clause-name425786%_
                                     _%K425787%_)
                              (cons _%clause-name425786%_
                                    (gxc#apply-push-match-vars__%
                                     '#f
                                     '()
                                     _%K425787%_
                                     _%clause-lambda425785%_)))))
                      (if (pair? _%$%clause425768425778%_)
                          (let ((_%$%hd425775425792%_
                                 (##car _%$%clause425768425778%_))
                                (_%$%tl425776425794%_
                                 (##cdr _%$%clause425768425778%_)))
                            (let* ((_%clause-name425797%_ _%$%hd425775425792%_)
                                   (_%clause-lambda425799%_
                                    _%$%tl425776425794%_))
                              (if (pair? _%$%kont425769425779%_)
                                  (let* ((_%$%hd425773425801%_
                                          (##car _%$%kont425769425779%_))
                                         (_%K425804%_ _%$%hd425773425801%_))
                                    (declare (not safe))
                                    (_%$%K425772425789%_
                                     _%clause-lambda425799%_
                                     _%clause-name425797%_
                                     _%K425804%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E425771425782%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%E425771425782%_)))))))
               (_%start-match425523%_
                (lambda (_%kont425700%_)
                  (let* ((_%$%g425702425718%_
                          (lambda (_%$%g425703425715%_)
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g425703425715%_))))
                         (_%$%g425701425763%_
                          (lambda (_%$%g425703425721%_)
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%g425703425721%_))
                                (let ((_%$%e425705425723%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g425703425721%_))))
                                  (let ((_%$%hd425706425726%_
                                         (##car _%$%e425705425723%_))
                                        (_%$%tl425707425728%_
                                         (##cdr _%$%e425705425723%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd425706425726%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#lambda
                                               _%$%hd425706425726%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl425707425728%_))
                                                (let ((_%$%e425708425731%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl425707425728%_))))
                                                  (let ((_%$%hd425709425734%_
                                                         (##car _%$%e425708425731%_))
                                                        (_%$%tl425710425736%_
                                                         (##cdr _%$%e425708425731%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%hd425709425734%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl425710425736%_))
                                                            (let ((_%$%e425711425739%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl425710425736%_))))
                      (let ((_%$%hd425712425742%_ (##car _%$%e425711425739%_))
                            (_%$%tl425713425744%_ (##cdr _%$%e425711425739%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl425713425744%_))
                            _%$%hd425712425742%_
                            (let ()
                              (declare (not safe))
                              (_%$%g425702425718%_ _%$%g425703425721%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g425702425718%_ _%$%g425703425721%_)))
                (let ()
                  (declare (not safe))
                  (_%$%g425702425718%_ _%$%g425703425721%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g425702425718%_
                                                   _%$%g425703425721%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g425702425718%_
                                               _%$%g425703425721%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g425702425718%_
                                           _%$%g425703425721%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g425702425718%_
                                   _%$%g425703425721%_))))))
                    (declare (not safe))
                    (_%$%g425701425763%_ _%kont425700%_))))
               (_%match-body425524%_
                (lambda (_%blocks425599%_)
                  (let* ((_%$%blocks425600425609%_ _%blocks425599%_)
                         (_%$%E425602425612%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (error '"No clause matching"
                                     _%$%blocks425600425609%_
                                     '([[#f . start] . rest])))
                            '#!void))
                         (_%$%K425603425683%_
                          (lambda (_%rest425615%_ _%start425616%_)
                            (let _%lp425618%_ ((_%rest425620%_ _%rest425615%_)
                                               (_%body425621%_
                                                (let ()
                                                  (declare (not safe))
                                                  (_%start-match425523%_
                                                   _%start425616%_))))
                              (let* ((_%$%rest425622425630%_ _%rest425620%_)
                                     (_%$%else425624425638%_
                                      (lambda () _%body425621%_))
                                     (_%$%K425626425671%_
                                      (lambda (_%rest425641%_ _%block425642%_)
                                        (let* ((_%$%block425643425650%_
                                                _%block425642%_)
                                               (_%$%E425645425653%_
                                                (lambda ()
                                                  (let ()
                                                    (declare (not safe))
                                                    (error '"No clause matching"
                                                           _%$%block425643425650%_
                                                           '([K . kont])))
                                                  '#!void))
                                               (_%$%K425646425659%_
                                                (lambda (_%kont425656%_
                                                         _%K425657%_)
                                                  (let ((__tmp429807
                                                         (cons '%#let-values
                                                               (cons (cons (cons (cons _%K425657%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                               '())
                                         (cons _%kont425656%_ '()))
                                   '())
                             (cons _%body425621%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%lp425618%_
                                                     _%rest425641%_
                                                     __tmp429807)))))
                                          (if (pair? _%$%block425643425650%_)
                                              (let ((_%$%hd425647425662%_
                                                     (##car _%$%block425643425650%_))
                                                    (_%$%tl425648425664%_
                                                     (##cdr _%$%block425643425650%_)))
                                                (let* ((_%K425667%_
                                                        _%$%hd425647425662%_)
                                                       (_%kont425669%_
                                                        _%$%tl425648425664%_))
                                                  (declare (not safe))
                                                  (_%$%K425646425659%_
                                                   _%kont425669%_
                                                   _%K425667%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%E425645425653%_)))))))
                                (if (pair? _%$%rest425622425630%_)
                                    (let ((_%$%hd425627425674%_
                                           (##car _%$%rest425622425630%_))
                                          (_%$%tl425628425676%_
                                           (##cdr _%$%rest425622425630%_)))
                                      (let* ((_%block425679%_
                                              _%$%hd425627425674%_)
                                             (_%rest425681%_
                                              _%$%tl425628425676%_))
                                        (declare (not safe))
                                        (_%$%K425626425671%_
                                         _%rest425681%_
                                         _%block425679%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else425624425638%_))))))))
                    (if (pair? _%$%blocks425600425609%_)
                        (let ((_%$%hd425604425686%_
                               (##car _%$%blocks425600425609%_))
                              (_%$%tl425605425688%_
                               (##cdr _%$%blocks425600425609%_)))
                          (if (pair? _%$%hd425604425686%_)
                              (let ((_%$%hd425606425691%_
                                     (##car _%$%hd425604425686%_))
                                    (_%$%tl425607425693%_
                                     (##cdr _%$%hd425604425686%_)))
                                (if (##eq? _%$%hd425606425691%_ '#f)
                                    (let* ((_%start425696%_
                                            _%$%tl425607425693%_)
                                           (_%rest425698%_
                                            _%$%tl425605425688%_))
                                      (declare (not safe))
                                      (_%$%K425603425683%_
                                       _%rest425698%_
                                       _%start425696%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%E425602425612%_))))
                              (let ()
                                (declare (not safe))
                                (_%$%E425602425612%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%E425602425612%_)))))))
        (let ((__tmp429809
               (lambda ()
                 (let* ((_%clauses425527%_
                         (map _%push-variables425522%_
                              _%clauses425519%_
                              _%konts425520%_))
                        (_%blocks425529%_
                         (gxc#optimize-match-basic-blocks _%clauses425527%_))
                        (_%blocks425531%_
                         (gxc#optimize-match-fold-basic-blocks
                          _%blocks425529%_))
                        (_%body425533%_
                         (let ()
                           (declare (not safe))
                           (_%match-body425524%_ _%blocks425531%_)))
                        (_%bind425567%_
                         (map (lambda (_%$%e425534425536%_)
                                (let* ((_%$%$%e425534425538425545%_
                                        _%$%e425534425536%_)
                                       (_%$%E425540425549%_
                                        (lambda ()
                                          (let ()
                                            (declare (not safe))
                                            (error '"No clause matching"
                                                   _%$%$%e425534425538425545%_
                                                   '([K . kont])))
                                          '#!void))
                                       (_%$%K425541425555%_
                                        (lambda (_%kont425552%_ _%K425553%_)
                                          (cons (cons _%K425553%_ '())
                                                (cons _%kont425552%_ '())))))
                                  (if (pair? _%$%$%e425534425538425545%_)
                                      (let ((_%$%hd425542425558%_
                                             (##car _%$%$%e425534425538425545%_))
                                            (_%$%tl425543425560%_
                                             (##cdr _%$%$%e425534425538425545%_)))
                                        (let* ((_%K425563%_
                                                _%$%hd425542425558%_)
                                               (_%kont425565%_
                                                _%$%tl425543425560%_))
                                          (declare (not safe))
                                          (_%$%K425541425555%_
                                           _%kont425565%_
                                           _%K425563%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%E425540425549%_)))))
                              _%konts425520%_))
                        (_%negate425596%_
                         (let* ((_%$%negation425568425575%_ _%negation425518%_)
                                (_%$%E425570425578%_
                                 (lambda ()
                                   (let ()
                                     (declare (not safe))
                                     (error '"No clause matching"
                                            _%$%negation425568425575%_
                                            '([K . kont])))
                                   '#!void))
                                (_%$%K425571425584%_
                                 (lambda (_%kont425581%_ _%K425582%_)
                                   (cons (cons _%K425582%_ '())
                                         (cons _%kont425581%_ '())))))
                           (if (pair? _%$%negation425568425575%_)
                               (let ((_%$%hd425572425587%_
                                      (##car _%$%negation425568425575%_))
                                     (_%$%tl425573425589%_
                                      (##cdr _%$%negation425568425575%_)))
                                 (let* ((_%K425592%_ _%$%hd425572425587%_)
                                        (_%kont425594%_ _%$%tl425573425589%_))
                                   (declare (not safe))
                                   (_%$%K425571425584%_
                                    _%kont425594%_
                                    _%K425592%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%E425570425578%_)))))
                        (__tmp429810
                         (cons '%#let-values
                               (cons (cons _%negate425596%_ '())
                                     (cons (cons '%#let-values
                                                 (cons _%bind425567%_
                                                       (cons _%body425533%_
                                                             '())))
                                           '())))))
                   (##fast-call
                    gxc#xform-wrap-source
                    __tmp429810
                    _%stx425517%_))))
              (__tmp429808
               (let ((__obj429773
                      (##structure gx#local-context::t '#f '#f '#f '#f '#f)))
                 (let () (##fast-call gx#local-context:::init!__0 __obj429773))
                 __obj429773)))
          (##fast-call
           call-with-parameters__1
           __tmp429809
           gx#current-expander-context
           __tmp429808)))))
  (define gxc#optimize-match-basic-blocks
    (lambda (_%clauses425477%_)
      (let _%lp425479%_ ((_%rest425481%_ _%clauses425477%_)
                         (_%blocks425482%_ '()))
        (let* ((_%$%rest425483425491%_ _%rest425481%_)
               (_%$%else425485425499%_ (lambda () (reverse _%blocks425482%_)))
               (_%$%K425487425505%_
                (lambda (_%rest425502%_ _%clause425503%_)
                  (let ((__tmp429811
                         (gxc#optimize-match-lift-basic-blocks
                          _%clause425503%_
                          _%blocks425482%_)))
                    (declare (not safe))
                    (_%lp425479%_ _%rest425502%_ __tmp429811)))))
          (if (pair? _%$%rest425483425491%_)
              (let ((_%$%hd425488425508%_ (##car _%$%rest425483425491%_))
                    (_%$%tl425489425510%_ (##cdr _%$%rest425483425491%_)))
                (let* ((_%clause425513%_ _%$%hd425488425508%_)
                       (_%rest425515%_ _%$%tl425489425510%_))
                  (declare (not safe))
                  (_%$%K425487425505%_ _%rest425515%_ _%clause425513%_)))
              (let () (declare (not safe)) (_%$%else425485425499%_)))))))
  (define gxc#optimize-match-lift-basic-blocks
    (lambda (_%clause424825%_ _%blocks424826%_)
      (letrec ((_%bind->args424828%_
                (lambda (_%bind425472%_)
                  (let ((__tmp429812
                         (lambda (_%b425474%_ _%r425475%_)
                           (cons (cons '%#ref (cons (car _%b425474%_) '()))
                                 _%r425475%_))))
                    (##fast-call foldl__0 __tmp429812 '() _%bind425472%_))))
               (_%create-block424829%_
                (lambda (_%body425420%_
                         _%let-bind425421%_
                         _%bind425422%_
                         _%assert425423%_)
                  (let* ((_%id425425%_
                          (let ((__tmp429813 (##gensym '__match)))
                            (##fast-call make-symbol__0 __tmp429813)))
                         (_%id425427%_
                          (let ()
                            (##fast-call
                             gx#core-quote-syntax__0
                             _%id425425%_)))
                         (_%_425429%_
                          (let ()
                            (##fast-call
                             gxc#compile-bind-runtime!
                             _%id425427%_)))
                         (_%block425431%_
                          (cons _%id425427%_
                                (cons _%body425420%_
                                      (cons _%bind425422%_
                                            (cons _%assert425423%_ '())))))
                         (_%continue425433%_
                          (cons '%#call
                                (cons (cons '%#ref (cons _%id425427%_ '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%bind->args424828%_
                                         _%bind425422%_)))))
                         (_%continue425469%_
                          (if (null? _%let-bind425421%_)
                              _%continue425433%_
                              (let ((_%locals425467%_
                                     (map (lambda (_%$%e425434425436%_)
                                            (let* ((_%$%$%e425434425438425445%_
                                                    _%$%e425434425436%_)
                                                   (_%$%E425440425449%_
                                                    (lambda ()
                                                      (let ()
                                                        (declare (not safe))
                                                        (error '"No clause matching"
                                                               _%$%$%e425434425438425445%_
                                                               '([id . expr])))
                                                      '#!void))
                                                   (_%$%K425441425455%_
                                                    (lambda (_%expr425452%_
                                                             _%id425453%_)
                                                      (cons (cons _%id425453%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '())
                    (cons _%expr425452%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (if (pair? _%$%$%e425434425438425445%_)
                                                  (let ((_%$%hd425442425458%_
                                                         (##car _%$%$%e425434425438425445%_))
                                                        (_%$%tl425443425460%_
                                                         (##cdr _%$%$%e425434425438425445%_)))
                                                    (let* ((_%id425463%_
                                                            _%$%hd425442425458%_)
                                                           (_%expr425465%_
                                                            _%$%tl425443425460%_))
                                                      (declare (not safe))
                                                      (_%$%K425441425455%_
                                                       _%expr425465%_
                                                       _%id425463%_)))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%E425440425449%_)))))
                                          _%let-bind425421%_)))
                                (cons '%#let-values
                                      (cons _%locals425467%_
                                            (cons _%continue425433%_ '())))))))
                    (values _%continue425469%_ _%block425431%_))))
               (_%basic-block424830%_
                (lambda (_%body425010%_ _%bind425011%_ _%assert425012%_)
                  (let* ((_%__stx426994426995%_ _%body425010%_)
                         (_%$%g425017425101%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx426994426995%_)))))
                    (let ((_%__kont426996426997%_
                           (lambda (_%$%g425019425356%_
                                    _%$%g425020425357%_
                                    _%$%g425021425358%_)
                             (let ((_g429814_
                                    (let ((__tmp429815
                                           (cons (cons _%$%g425021425358%_ '#t)
                                                 _%assert425012%_)))
                                      (declare (not safe))
                                      (_%create-block424829%_
                                       _%$%g425020425357%_
                                       '()
                                       _%bind425011%_
                                       __tmp429815))))
                               (begin
                                 #!void
                                 (let ((_%k-continue425376%_
                                        (##values-ref _g429814_ 0))
                                       (_%k-block425377%_
                                        (##values-ref _g429814_ 1)))
                                   (let* ((_%__stx426976426977%_
                                           _%$%g425019425356%_)
                                          (_%$%g425380425389%_
                                           (lambda ()
                                             (let ()
                                               (declare (not safe))
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%__stx426976426977%_)))))
                                     (let ((_%__kont426978426979%_
                                            (lambda ()
                                              (values (cons '%#if
                                                            (cons _%$%g425021425358%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%k-continue425376%_
                                (cons _%$%g425019425356%_ '()))))
              (cons _%k-block425377%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (_%__kont426980426981%_
                                            (lambda ()
                                              (let ((_g429816_
                                                     (let ((__tmp429817
                                                            (cons (cons _%$%g425021425358%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '#f)
                          _%assert425012%_)))
               (declare (not safe))
               (_%create-block424829%_
                _%$%g425019425356%_
                '()
                _%bind425011%_
                __tmp429817))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (begin
                                                  #!void
                                                  (let ((_%e-continue425396%_
                                                         (##values-ref
                                                          _g429816_
                                                          0))
                                                        (_%e-block425397%_
                                                         (##values-ref
                                                          _g429816_
                                                          1)))
                                                    (values (cons '%#if
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%g425021425358%_
                                (cons _%k-continue425376%_
                                      (cons _%e-continue425396%_ '()))))
                    (cons _%k-block425377%_
                          (cons _%e-block425397%_ '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%__stx426976426977%_))
                                           (let ((_%$%e425382425404%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%__stx426976426977%_))))
                                             (let ((_%$%tl425384425409%_
                                                    (##cdr _%$%e425382425404%_))
                                                   (_%$%hd425383425407%_
                                                    (##car _%$%e425382425404%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#identifier?
                                                      _%$%hd425383425407%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-eq?
                                                          '%#call
                                                          _%$%hd425383425407%_))
                                                       (_%__kont426978426979%_)
                                                       (_%__kont426980426981%_))
                                                   (_%__kont426980426981%_))))
                                           (_%__kont426980426981%_)))))))))
                          (_%__kont426998426999%_
                           (lambda () (values _%body425010%_ '())))
                          (_%__kont427002427003%_
                           (lambda (_%$%g425065425185%_
                                    _%$%g425066425186%_
                                    _%$%g425067425187%_)
                             (let* ((_%let-bind425222%_
                                     (map cons
                                          (let ((__tmp429818
                                                 (lambda (_%$%g425207425210%_
                                                          _%$%g425208425212%_)
                                                   (cons _%$%g425207425210%_
                                                         _%$%g425208425212%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp429818
                                             '()
                                             _%$%g425067425187%_))
                                          (let ((__tmp429819
                                                 (lambda (_%$%g425214425217%_
                                                          _%$%g425215425219%_)
                                                   (cons _%$%g425214425217%_
                                                         _%$%g425215425219%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp429819
                                             '()
                                             _%$%g425066425186%_))))
                                    (_g429820_
                                     (let ((__tmp429821
                                            (let ()
                                              (##fast-call
                                               foldl__0
                                               cons
                                               _%bind425011%_
                                               _%let-bind425222%_))))
                                       (declare (not safe))
                                       (_%create-block424829%_
                                        _%$%g425065425185%_
                                        _%let-bind425222%_
                                        __tmp429821
                                        _%assert425012%_))))
                               (begin
                                 #!void
                                 (let ((_%continue425224%_
                                        (##values-ref _g429820_ 0))
                                       (_%block425225%_
                                        (##values-ref _g429820_ 1)))
                                   (values _%continue425224%_
                                           (cons _%block425225%_ '())))))))
                          (_%__kont427006427007%_
                           (lambda () (values _%body425010%_ '()))))
                      (let* ((_%__match427085427086%_
                              (lambda (_%$%e425068425113%_
                                       _%$%hd425069425116%_
                                       _%$%tl425070425118%_
                                       _%$%e425071425121%_
                                       _%$%hd425072425124%_
                                       _%$%tl425073425126%_
                                       _%__splice427004427005%_
                                       _%$%target425074425129%_
                                       _%$%tl425076425131%_)
                                (letrec ((_%$%loop425077425134%_
                                          (lambda (_%$%hd425075425137%_
                                                   _%$%expr425081425139%_
                                                   _%$%id425082425140%_)
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd425075425137%_))
                                                (let ((_%$%e425078425142%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd425075425137%_))))
                                                  (let ((_%$%lp-tl425080425147%_
                                                         (##cdr _%$%e425078425142%_))
                                                        (_%$%lp-hd425079425145%_
                                                         (##car _%$%e425078425142%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%lp-hd425079425145%_))
                                                        (let ((_%$%e425085425150%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%lp-hd425079425145%_))))
                  (let ((_%$%tl425087425155%_ (##cdr _%$%e425085425150%_))
                        (_%$%hd425086425153%_ (##car _%$%e425085425150%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd425086425153%_))
                        (let ((_%$%e425088425158%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd425086425153%_))))
                          (let ((_%$%tl425090425163%_
                                 (##cdr _%$%e425088425158%_))
                                (_%$%hd425089425161%_
                                 (##car _%$%e425088425158%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl425090425163%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl425087425155%_))
                                    (let ((_%$%e425091425166%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl425087425155%_))))
                                      (let ((_%$%tl425093425171%_
                                             (##cdr _%$%e425091425166%_))
                                            (_%$%hd425092425169%_
                                             (##car _%$%e425091425166%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl425093425171%_))
                                            (let ((__tmp429823
                                                   (cons _%$%hd425092425169%_
                                                         _%$%expr425081425139%_))
                                                  (__tmp429822
                                                   (cons _%$%hd425089425161%_
                                                         _%$%id425082425140%_)))
                                              (declare (not safe))
                                              (_%$%loop425077425134%_
                                               _%$%lp-tl425080425147%_
                                               __tmp429823
                                               __tmp429822))
                                            (_%__kont427006427007%_))))
                                    (_%__kont427006427007%_))
                                (_%__kont427006427007%_))))
                        (_%__kont427006427007%_))))
                (_%__kont427006427007%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%id425084425175%_
                                                       (reverse _%$%id425082425140%_))
                                                      (_%$%expr425083425174%_
                                                       (reverse _%$%expr425081425139%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl425073425126%_))
                                                      (let ((_%$%e425094425177%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl425073425126%_))))
                                                        (let ((_%$%tl425096425182%_
                                                               (##cdr _%$%e425094425177%_))
                                                              (_%$%hd425095425180%_
                                                               (##car _%$%e425094425177%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl425096425182%_))
                      (_%__kont427002427003%_
                       _%$%hd425095425180%_
                       _%$%expr425083425174%_
                       _%$%id425084425175%_)
                      (_%__kont427006427007%_))))
              (_%__kont427006427007%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop425077425134%_
                                     _%$%target425074425129%_
                                     '()
                                     '())))))
                             (_%__match427061427062%_
                              (lambda (_%$%e425034425233%_
                                       _%$%hd425035425236%_
                                       _%$%tl425036425238%_
                                       _%$%e425037425241%_
                                       _%$%hd425038425244%_
                                       _%$%tl425039425246%_
                                       _%__splice427000427001%_
                                       _%$%target425040425249%_
                                       _%$%tl425042425251%_)
                                (letrec ((_%$%loop425043425254%_
                                          (lambda (_%$%hd425041425257%_)
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd425041425257%_))
                                                (let ((_%$%e425044425260%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd425041425257%_))))
                                                  (let ((_%$%lp-tl425046425265%_
                                                         (##cdr _%$%e425044425260%_))
                                                        (_%$%lp-hd425045425263%_
                                                         (##car _%$%e425044425260%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%lp-hd425045425263%_))
                                                        (let ((_%$%e425047425268%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%lp-hd425045425263%_))))
                  (let ((_%$%tl425049425273%_ (##cdr _%$%e425047425268%_))
                        (_%$%hd425048425271%_ (##car _%$%e425047425268%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd425048425271%_))
                        (let ((_%$%e425050425276%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd425048425271%_))))
                          (let ((_%$%tl425052425281%_
                                 (##cdr _%$%e425050425276%_))
                                (_%$%hd425051425279%_
                                 (##car _%$%e425050425276%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl425052425281%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl425049425273%_))
                                    (let ((_%$%e425053425284%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl425049425273%_))))
                                      (let ((_%$%tl425055425289%_
                                             (##cdr _%$%e425053425284%_))
                                            (_%$%hd425054425287%_
                                             (##car _%$%e425053425284%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd425054425287%_))
                                            (let ((_%$%e425056425292%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd425054425287%_))))
                                              (let ((_%$%tl425058425297%_
                                                     (##cdr _%$%e425056425292%_))
                                                    (_%$%hd425057425295%_
                                                     (##car _%$%e425056425292%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd425057425295%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '%#ref
                                                           _%$%hd425057425295%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl425058425297%_))
                                                            (let ((_%$%e425059425300%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl425058425297%_))))
                      (let ((_%$%tl425061425305%_ (##cdr _%$%e425059425300%_))
                            (_%$%hd425060425303%_ (##car _%$%e425059425300%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl425061425305%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl425055425289%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%loop425043425254%_
                                   _%$%lp-tl425046425265%_))
                                (_%__match427085427086%_
                                 _%$%e425034425233%_
                                 _%$%hd425035425236%_
                                 _%$%tl425036425238%_
                                 _%$%e425037425241%_
                                 _%$%hd425038425244%_
                                 _%$%tl425039425246%_
                                 _%__splice427000427001%_
                                 _%$%target425040425249%_
                                 _%$%tl425042425251%_))
                            (_%__match427085427086%_
                             _%$%e425034425233%_
                             _%$%hd425035425236%_
                             _%$%tl425036425238%_
                             _%$%e425037425241%_
                             _%$%hd425038425244%_
                             _%$%tl425039425246%_
                             _%__splice427000427001%_
                             _%$%target425040425249%_
                             _%$%tl425042425251%_))))
                    (_%__match427085427086%_
                     _%$%e425034425233%_
                     _%$%hd425035425236%_
                     _%$%tl425036425238%_
                     _%$%e425037425241%_
                     _%$%hd425038425244%_
                     _%$%tl425039425246%_
                     _%__splice427000427001%_
                     _%$%target425040425249%_
                     _%$%tl425042425251%_))
                (_%__match427085427086%_
                 _%$%e425034425233%_
                 _%$%hd425035425236%_
                 _%$%tl425036425238%_
                 _%$%e425037425241%_
                 _%$%hd425038425244%_
                 _%$%tl425039425246%_
                 _%__splice427000427001%_
                 _%$%target425040425249%_
                 _%$%tl425042425251%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match427085427086%_
                                                     _%$%e425034425233%_
                                                     _%$%hd425035425236%_
                                                     _%$%tl425036425238%_
                                                     _%$%e425037425241%_
                                                     _%$%hd425038425244%_
                                                     _%$%tl425039425246%_
                                                     _%__splice427000427001%_
                                                     _%$%target425040425249%_
                                                     _%$%tl425042425251%_))))
                                            (_%__match427085427086%_
                                             _%$%e425034425233%_
                                             _%$%hd425035425236%_
                                             _%$%tl425036425238%_
                                             _%$%e425037425241%_
                                             _%$%hd425038425244%_
                                             _%$%tl425039425246%_
                                             _%__splice427000427001%_
                                             _%$%target425040425249%_
                                             _%$%tl425042425251%_))))
                                    (_%__match427085427086%_
                                     _%$%e425034425233%_
                                     _%$%hd425035425236%_
                                     _%$%tl425036425238%_
                                     _%$%e425037425241%_
                                     _%$%hd425038425244%_
                                     _%$%tl425039425246%_
                                     _%__splice427000427001%_
                                     _%$%target425040425249%_
                                     _%$%tl425042425251%_))
                                (_%__match427085427086%_
                                 _%$%e425034425233%_
                                 _%$%hd425035425236%_
                                 _%$%tl425036425238%_
                                 _%$%e425037425241%_
                                 _%$%hd425038425244%_
                                 _%$%tl425039425246%_
                                 _%__splice427000427001%_
                                 _%$%target425040425249%_
                                 _%$%tl425042425251%_))))
                        (_%__match427085427086%_
                         _%$%e425034425233%_
                         _%$%hd425035425236%_
                         _%$%tl425036425238%_
                         _%$%e425037425241%_
                         _%$%hd425038425244%_
                         _%$%tl425039425246%_
                         _%__splice427000427001%_
                         _%$%target425040425249%_
                         _%$%tl425042425251%_))))
                (_%__match427085427086%_
                 _%$%e425034425233%_
                 _%$%hd425035425236%_
                 _%$%tl425036425238%_
                 _%$%e425037425241%_
                 _%$%hd425038425244%_
                 _%$%tl425039425246%_
                 _%__splice427000427001%_
                 _%$%target425040425249%_
                 _%$%tl425042425251%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl425039425246%_))
                                                    (let ((_%$%e425062425309%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl425039425246%_))))
                                                      (let ((_%$%tl425064425314%_
                                                             (##cdr _%$%e425062425309%_))
                                                            (_%$%hd425063425312%_
                                                             (##car _%$%e425062425309%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl425064425314%_))
                                                            (_%__kont426998426999%_)
                                                            (_%__match427085427086%_
                                                             _%$%e425034425233%_
                                                             _%$%hd425035425236%_
                                                             _%$%tl425036425238%_
                                                             _%$%e425037425241%_
                                                             _%$%hd425038425244%_
                                                             _%$%tl425039425246%_
                                                             _%__splice427000427001%_
                                                             _%$%target425040425249%_
                                                             _%$%tl425042425251%_))))
                                                    (_%__match427085427086%_
                                                     _%$%e425034425233%_
                                                     _%$%hd425035425236%_
                                                     _%$%tl425036425238%_
                                                     _%$%e425037425241%_
                                                     _%$%hd425038425244%_
                                                     _%$%tl425039425246%_
                                                     _%__splice427000427001%_
                                                     _%$%target425040425249%_
                                                     _%$%tl425042425251%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop425043425254%_
                                     _%$%target425040425249%_)))))
                             (_%__match427045427046%_
                              (lambda (_%$%e425034425233%_
                                       _%$%hd425035425236%_
                                       _%$%tl425036425238%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#let-values
                                       _%$%hd425035425236%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl425036425238%_))
                                        (let ((_%$%e425037425241%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl425036425238%_))))
                                          (let ((_%$%tl425039425246%_
                                                 (##cdr _%$%e425037425241%_))
                                                (_%$%hd425038425244%_
                                                 (##car _%$%e425037425241%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair/null?
                                                   _%$%hd425038425244%_))
                                                (let ((_%__splice427000427001%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#syntax-split-splice->vector
                                                          _%$%hd425038425244%_
                                                          '0))))
                                                  (let ((_%$%tl425042425251%_
                                                         (##vector-ref
                                                          _%__splice427000427001%_
                                                          '1))
                                                        (_%$%target425040425249%_
                                                         (##vector-ref
                                                          _%__splice427000427001%_
                                                          '0)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl425042425251%_))
                                                        (_%__match427061427062%_
                                                         _%$%e425034425233%_
                                                         _%$%hd425035425236%_
                                                         _%$%tl425036425238%_
                                                         _%$%e425037425241%_
                                                         _%$%hd425038425244%_
                                                         _%$%tl425039425246%_
                                                         _%__splice427000427001%_
                                                         _%$%target425040425249%_
                                                         _%$%tl425042425251%_)
                                                        (_%__kont427006427007%_))))
                                                (_%__kont427006427007%_))))
                                        (_%__kont427006427007%_))
                                    (_%__kont427006427007%_)))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx426994426995%_))
                            (let ((_%$%e425022425324%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx426994426995%_))))
                              (let ((_%$%tl425024425329%_
                                     (##cdr _%$%e425022425324%_))
                                    (_%$%hd425023425327%_
                                     (##car _%$%e425022425324%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd425023425327%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#if
                                           _%$%hd425023425327%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl425024425329%_))
                                            (let ((_%$%e425025425332%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl425024425329%_))))
                                              (let ((_%$%tl425027425337%_
                                                     (##cdr _%$%e425025425332%_))
                                                    (_%$%hd425026425335%_
                                                     (##car _%$%e425025425332%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl425027425337%_))
                                                    (let ((_%$%e425028425340%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl425027425337%_))))
                                                      (let ((_%$%tl425030425345%_
                                                             (##cdr _%$%e425028425340%_))
                                                            (_%$%hd425029425343%_
                                                             (##car _%$%e425028425340%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl425030425345%_))
                                                            (let ((_%$%e425031425348%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl425030425345%_))))
                      (let ((_%$%tl425033425353%_ (##cdr _%$%e425031425348%_))
                            (_%$%hd425032425351%_ (##car _%$%e425031425348%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl425033425353%_))
                            (_%__kont426996426997%_
                             _%$%hd425032425351%_
                             _%$%hd425029425343%_
                             _%$%hd425026425335%_)
                            (_%__kont427006427007%_))))
                    (_%__kont427006427007%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont427006427007%_))))
                                            (_%__kont427006427007%_))
                                        (_%__match427045427046%_
                                         _%$%e425022425324%_
                                         _%$%hd425023425327%_
                                         _%$%tl425024425329%_))
                                    (_%__kont427006427007%_))))
                            (_%__kont427006427007%_)))))))
               (_%fold-blocks424831%_
                (lambda (_%rest424929%_ _%blocks424930%_)
                  (let* ((_%$%rest424931424948%_ _%rest424929%_)
                         (_%$%E424934424952%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (error '"No clause matching"
                                     _%$%rest424931424948%_
                                     '([[name body bind assert] . rest])
                                     '([])))
                            '#!void)))
                    (let ((_%$%K424936424972%_
                           (lambda (_%rest424963%_
                                    _%assert424964%_
                                    _%bind424965%_
                                    _%body424966%_
                                    _%name424967%_)
                             (let ((_g429824_
                                    (let ()
                                      (declare (not safe))
                                      (_%basic-block424830%_
                                       _%body424966%_
                                       _%bind424965%_
                                       _%assert424964%_))))
                               (begin
                                 #!void
                                 (let ((_%body424969%_
                                        (##values-ref _g429824_ 0))
                                       (_%body-blocks424970%_
                                        (##values-ref _g429824_ 1)))
                                   (let ((__tmp429826
                                          (let ()
                                            (##fast-call
                                             foldl__0
                                             cons
                                             _%rest424963%_
                                             _%body-blocks424970%_)))
                                         (__tmp429825
                                          (cons (cons _%name424967%_
                                                      (cons 'continue:
                                                            (cons (cons '%#lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (cons (reverse (map car _%bind424965%_))
                                      (cons _%body424969%_ '())))
                          (cons _%assert424964%_ (cons _%bind424965%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                _%blocks424930%_)))
                                     (declare (not safe))
                                     (_%fold-blocks424831%_
                                      __tmp429826
                                      __tmp429825)))))))
                          (_%$%K424935424957%_ (lambda () _%blocks424930%_)))
                      (let ((_%$%try-match424933424960%_
                             (lambda ()
                               (if (null? _%$%rest424931424948%_)
                                   (let ()
                                     (declare (not safe))
                                     (_%$%K424935424957%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E424934424952%_))))))
                        (if (pair? _%$%rest424931424948%_)
                            (let ((_%$%tl424938424977%_
                                   (##cdr _%$%rest424931424948%_))
                                  (_%$%hd424937424975%_
                                   (##car _%$%rest424931424948%_)))
                              (if (pair? _%$%hd424937424975%_)
                                  (let ((_%$%tl424940424982%_
                                         (##cdr _%$%hd424937424975%_))
                                        (_%$%hd424939424980%_
                                         (##car _%$%hd424937424975%_)))
                                    (if (pair? _%$%tl424940424982%_)
                                        (let ((_%$%tl424942424989%_
                                               (##cdr _%$%tl424940424982%_))
                                              (_%$%hd424941424987%_
                                               (##car _%$%tl424940424982%_)))
                                          (if (pair? _%$%tl424942424989%_)
                                              (let ((_%$%tl424944424996%_
                                                     (##cdr _%$%tl424942424989%_))
                                                    (_%$%hd424943424994%_
                                                     (##car _%$%tl424942424989%_)))
                                                (if (pair? _%$%tl424944424996%_)
                                                    (let ((_%$%tl424946425003%_
                                                           (##cdr _%$%tl424944424996%_))
                                                          (_%$%hd424945425001%_
                                                           (##car _%$%tl424944424996%_)))
                                                      (if (null? _%$%tl424946425003%_)
                                                          (let ((_%name424985%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd424939424980%_)
                        (_%body424992%_ _%$%hd424941424987%_)
                        (_%bind424999%_ _%$%hd424943424994%_)
                        (_%assert425006%_ _%$%hd424945425001%_)
                        (_%rest425008%_ _%$%tl424938424977%_))
                    (let ()
                      (declare (not safe))
                      (_%$%K424936424972%_
                       _%rest425008%_
                       _%assert425006%_
                       _%bind424999%_
                       _%body424992%_
                       _%name424985%_)))
                  (let () (declare (not safe)) (_%$%E424934424952%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%E424934424952%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%E424934424952%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%E424934424952%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E424934424952%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%try-match424933424960%_)))))))))
        (let* ((_%$%clause424832424839%_ _%clause424825%_)
               (_%$%E424834424842%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"No clause matching"
                           _%$%clause424832424839%_
                           '([name . body])))
                  '#!void))
               (_%$%K424835424917%_
                (lambda (_%body424845%_ _%name424846%_)
                  (let* ((_%$%g424848424864%_
                          (lambda (_%$%g424849424861%_)
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g424849424861%_))))
                         (_%$%g424847424914%_
                          (lambda (_%$%g424849424867%_)
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%g424849424867%_))
                                (let ((_%$%e424851424869%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g424849424867%_))))
                                  (let ((_%$%hd424852424872%_
                                         (##car _%$%e424851424869%_))
                                        (_%$%tl424853424874%_
                                         (##cdr _%$%e424851424869%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd424852424872%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#lambda
                                               _%$%hd424852424872%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl424853424874%_))
                                                (let ((_%$%e424854424877%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl424853424874%_))))
                                                  (let ((_%$%hd424855424880%_
                                                         (##car _%$%e424854424877%_))
                                                        (_%$%tl424856424882%_
                                                         (##cdr _%$%e424854424877%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%hd424855424880%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl424856424882%_))
                                                            (let ((_%$%e424857424885%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl424856424882%_))))
                      (let ((_%$%hd424858424888%_ (##car _%$%e424857424885%_))
                            (_%$%tl424859424890%_ (##cdr _%$%e424857424885%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl424859424890%_))
                            (let ((_g429827_
                                   (let ()
                                     (declare (not safe))
                                     (_%basic-block424830%_
                                      _%$%hd424858424888%_
                                      '()
                                      '()))))
                              (begin
                                #!void
                                (let ((_%body424911%_
                                       (##values-ref _g429827_ 0))
                                      (_%body-blocks424912%_
                                       (##values-ref _g429827_ 1)))
                                  (let ((__tmp429828
                                         (cons (cons _%name424846%_
                                                     (cons 'restart:
                                                           (cons (cons '%#lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (cons '() (cons _%body424911%_ '())))
                         (cons '() '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               _%blocks424826%_)))
                                    (declare (not safe))
                                    (_%fold-blocks424831%_
                                     _%body-blocks424912%_
                                     __tmp429828)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g424848424864%_ _%$%g424849424867%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g424848424864%_ _%$%g424849424867%_)))
                (let ()
                  (declare (not safe))
                  (_%$%g424848424864%_ _%$%g424849424867%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g424848424864%_
                                                   _%$%g424849424867%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g424848424864%_
                                               _%$%g424849424867%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g424848424864%_
                                           _%$%g424849424867%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g424848424864%_
                                   _%$%g424849424867%_))))))
                    (declare (not safe))
                    (_%$%g424847424914%_ _%body424845%_)))))
          (if (pair? _%$%clause424832424839%_)
              (let ((_%$%hd424836424920%_ (##car _%$%clause424832424839%_))
                    (_%$%tl424837424922%_ (##cdr _%$%clause424832424839%_)))
                (let* ((_%name424925%_ _%$%hd424836424920%_)
                       (_%body424927%_ _%$%tl424837424922%_))
                  (declare (not safe))
                  (_%$%K424835424917%_ _%body424927%_ _%name424925%_)))
              (let () (declare (not safe)) (_%$%E424834424842%_)))))))
  (define gxc#optimize-match-fold-basic-blocks
    (lambda (_%blocks424434%_)
      (let _%lp424436%_ ((_%rest424438%_ _%blocks424434%_)
                         (_%blocks424439%_ '()))
        (let* ((_%$%rest424440424448%_ _%rest424438%_)
               (_%$%else424442424496%_
                (lambda ()
                  (let ((__tmp429829
                         (lambda (_%block424456%_ _%r424457%_)
                           (let* ((_%$%block424458424469%_ _%block424456%_)
                                  (_%$%E424460424472%_
                                   (lambda ()
                                     (let ()
                                       (declare (not safe))
                                       (error '"No clause matching"
                                              _%$%block424458424469%_
                                              '([name _ kont . _])))
                                     '#!void))
                                  (_%$%K424461424478%_
                                   (lambda (_%kont424475%_ _%name424476%_)
                                     (cons (cons _%name424476%_ _%kont424475%_)
                                           _%r424457%_))))
                             (if (pair? _%$%block424458424469%_)
                                 (let ((_%$%hd424462424481%_
                                        (##car _%$%block424458424469%_))
                                       (_%$%tl424463424483%_
                                        (##cdr _%$%block424458424469%_)))
                                   (let ((_%name424486%_ _%$%hd424462424481%_))
                                     (if (pair? _%$%tl424463424483%_)
                                         (let ((_%$%tl424465424488%_
                                                (##cdr _%$%tl424463424483%_)))
                                           (if (pair? _%$%tl424465424488%_)
                                               (let* ((_%$%hd424466424491%_
                                                       (##car _%$%tl424465424488%_))
                                                      (_%kont424494%_
                                                       _%$%hd424466424491%_))
                                                 (declare (not safe))
                                                 (_%$%K424461424478%_
                                                  _%kont424494%_
                                                  _%name424486%_))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%E424460424472%_))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%E424460424472%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%E424460424472%_)))))))
                    (##fast-call foldl__0 __tmp429829 '() _%blocks424439%_))))
               (_%$%K424444424813%_
                (lambda (_%rest424499%_ _%block424500%_)
                  (let* ((_%$%block424501424526%_ _%block424500%_)
                         (_%$%E424504424530%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (error '"No clause matching"
                                     _%$%block424501424526%_
                                     '([name restart: kont assert])
                                     '([name continue: kont assert bind])))
                            '#!void)))
                    (let ((_%$%K424516424784%_
                           (lambda (_%assert424706%_
                                    _%kont424707%_
                                    _%name424708%_)
                             (let* ((_%$%g424710424726%_
                                     (lambda (_%$%g424711424723%_)
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g424711424723%_))))
                                    (_%$%g424709424781%_
                                     (lambda (_%$%g424711424729%_)
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%g424711424729%_))
                                           (let ((_%$%e424713424731%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%g424711424729%_))))
                                             (let ((_%$%hd424714424734%_
                                                    (##car _%$%e424713424731%_))
                                                   (_%$%tl424715424736%_
                                                    (##cdr _%$%e424713424731%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#identifier?
                                                      _%$%hd424714424734%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-eq?
                                                          '%#lambda
                                                          _%$%hd424714424734%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%tl424715424736%_))
                                                           (let ((_%$%e424716424739%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%tl424715424736%_))))
                     (let ((_%$%hd424717424742%_ (##car _%$%e424716424739%_))
                           (_%$%tl424718424744%_ (##cdr _%$%e424716424739%_)))
                       (if (let ()
                             (##fast-call gx#stx-null? _%$%hd424717424742%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%tl424718424744%_))
                               (let ((_%$%e424719424747%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%tl424718424744%_))))
                                 (let ((_%$%hd424720424750%_
                                        (##car _%$%e424719424747%_))
                                       (_%$%tl424721424752%_
                                        (##cdr _%$%e424719424747%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-null?
                                          _%$%tl424721424752%_))
                                       (let* ((_%body424770%_
                                               (gxc#optimize-match-block
                                                _%$%hd424720424750%_
                                                _%assert424706%_
                                                '()
                                                _%rest424499%_))
                                              (_%block424772%_
                                               (cons _%name424708%_
                                                     (cons 'restart:
                                                           (cons (cons '%#lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (cons '() (cons _%body424770%_ '())))
                         (cons _%assert424706%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%blocks424774%_
                                               (cons _%block424772%_
                                                     _%blocks424439%_))
                                              (_%rest424776%_
                                               (gxc#optimize-match-prune-blocks
                                                _%rest424499%_
                                                _%blocks424774%_))
                                              (_%rest424778%_
                                               (gxc#optimize-match-fuse-restart-blocks
                                                _%rest424776%_
                                                _%blocks424774%_)))
                                         (declare (not safe))
                                         (_%lp424436%_
                                          _%rest424778%_
                                          _%blocks424774%_))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g424710424726%_
                                          _%$%g424711424729%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g424710424726%_ _%$%g424711424729%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%g424710424726%_ _%$%g424711424729%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g424710424726%_ _%$%g424711424729%_)))
               (let ()
                 (declare (not safe))
                 (_%$%g424710424726%_ _%$%g424711424729%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g424710424726%_
                                                      _%$%g424711424729%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g424710424726%_
                                              _%$%g424711424729%_))))))
                               (declare (not safe))
                               (_%$%g424709424781%_ _%kont424707%_))))
                          (_%$%K424505424667%_
                           (lambda (_%bind424534%_
                                    _%assert424535%_
                                    _%kont424536%_
                                    _%name424537%_)
                             (let* ((_%$%g424539424565%_
                                     (lambda (_%$%g424540424562%_)
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g424540424562%_))))
                                    (_%$%g424538424664%_
                                     (lambda (_%$%g424540424568%_)
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%g424540424568%_))
                                           (let ((_%$%e424543424570%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%g424540424568%_))))
                                             (let ((_%$%hd424544424573%_
                                                    (##car _%$%e424543424570%_))
                                                   (_%$%tl424545424575%_
                                                    (##cdr _%$%e424543424570%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#identifier?
                                                      _%$%hd424544424573%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-eq?
                                                          '%#lambda
                                                          _%$%hd424544424573%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%tl424545424575%_))
                                                           (let ((_%$%e424546424578%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%tl424545424575%_))))
                     (let ((_%$%hd424547424581%_ (##car _%$%e424546424578%_))
                           (_%$%tl424548424583%_ (##cdr _%$%e424546424578%_)))
                       (if (let ()
                             (##fast-call
                              gx#stx-pair/null?
                              _%$%hd424547424581%_))
                           (let ((_g429830_
                                  (let ()
                                    (##fast-call
                                     gx#syntax-split-splice
                                     _%$%hd424547424581%_
                                     '0))))
                             (begin
                               #!void
                               (let ((_%$%target424549424586%_
                                      (##values-ref _g429830_ 0))
                                     (_%$%tl424551424588%_
                                      (##values-ref _g429830_ 1)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl424551424588%_))
                                     (letrec ((_%$%loop424552424591%_
                                               (lambda (_%$%hd424550424594%_
                                                        _%$%id424556424596%_)
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%hd424550424594%_))
                                                     (let ((_%$%e424553424598%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%hd424550424594%_))))
                                                       (let ((_%$%lp-hd424554424601%_
                                                              (##car _%$%e424553424598%_))
                                                             (_%$%lp-tl424555424603%_
                                                              (##cdr _%$%e424553424598%_)))
                                                         (let ((__tmp429831
                                                                (cons _%$%lp-hd424554424601%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%id424556424596%_)))
                   (declare (not safe))
                   (_%$%loop424552424591%_
                    _%$%lp-tl424555424603%_
                    __tmp429831))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ((_%$%id424557424606%_
                                                            (reverse _%$%id424556424596%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%tl424548424583%_))
                                                           (let ((_%$%e424558424608%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%tl424548424583%_))))
                     (let ((_%$%hd424559424611%_ (##car _%$%e424558424608%_))
                           (_%$%tl424560424613%_ (##cdr _%$%e424558424608%_)))
                       (if (let ()
                             (##fast-call gx#stx-null? _%$%tl424560424613%_))
                           (let* ((_%body424646%_
                                   (gxc#optimize-match-block
                                    _%$%hd424559424611%_
                                    _%assert424535%_
                                    _%bind424534%_
                                    _%rest424499%_))
                                  (_%block424655%_
                                   (cons _%name424537%_
                                         (cons 'continue:
                                               (cons (cons '%#lambda
                                                           (cons (let ((__tmp429832
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (lambda (_%$%g424647424650%_
                                         _%$%g424648424652%_)
                                  (cons _%$%g424647424650%_
                                        _%$%g424648424652%_))))
                           (##fast-call
                            foldr__0
                            __tmp429832
                            '()
                            _%$%id424557424606%_))
                         (cons _%body424646%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%assert424535%_
                                                           (cons _%bind424534%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (_%blocks424657%_
                                   (cons _%block424655%_ _%blocks424439%_))
                                  (_%rest424659%_
                                   (gxc#optimize-match-prune-blocks
                                    _%rest424499%_
                                    _%blocks424657%_))
                                  (_%rest424661%_
                                   (gxc#optimize-match-fuse-restart-blocks
                                    _%rest424659%_
                                    _%blocks424657%_)))
                             (declare (not safe))
                             (_%lp424436%_ _%rest424661%_ _%blocks424657%_))
                           (let ()
                             (declare (not safe))
                             (_%$%g424539424565%_ _%$%g424540424568%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g424539424565%_ _%$%g424540424568%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       (let ()
                                         (declare (not safe))
                                         (_%$%loop424552424591%_
                                          _%$%target424549424586%_
                                          '())))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g424539424565%_
                                        _%$%g424540424568%_))))))
                           (let ()
                             (declare (not safe))
                             (_%$%g424539424565%_ _%$%g424540424568%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g424539424565%_ _%$%g424540424568%_)))
               (let ()
                 (declare (not safe))
                 (_%$%g424539424565%_ _%$%g424540424568%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g424539424565%_
                                                      _%$%g424540424568%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g424539424565%_
                                              _%$%g424540424568%_))))))
                               (declare (not safe))
                               (_%$%g424538424664%_ _%kont424536%_)))))
                      (let* ((_%__match427171427172%_
                              (lambda (_%$%hd424506424670%_
                                       _%$%tl424507424672%_
                                       _%$%hd424508424677%_
                                       _%$%tl424509424679%_
                                       _%$%hd424510424682%_
                                       _%$%tl424511424684%_
                                       _%$%hd424512424689%_
                                       _%$%tl424513424691%_
                                       _%$%hd424514424696%_
                                       _%$%tl424515424698%_)
                                (let ((_%name424675%_ _%$%hd424506424670%_)
                                      (_%kont424687%_ _%$%hd424510424682%_)
                                      (_%assert424694%_ _%$%hd424512424689%_)
                                      (_%bind424701%_ _%$%hd424514424696%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E424504424530%_)))))
                             (_%__match427165427166%_
                              (lambda (_%$%hd424506424670%_
                                       _%$%tl424507424672%_
                                       _%$%hd424508424677%_
                                       _%$%tl424509424679%_
                                       _%$%hd424510424682%_
                                       _%$%tl424511424684%_
                                       _%$%hd424512424689%_
                                       _%$%tl424513424691%_)
                                (let ((_%name424675%_ _%$%hd424506424670%_)
                                      (_%kont424687%_ _%$%hd424510424682%_)
                                      (_%assert424694%_ _%$%hd424512424689%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E424504424530%_)))))
                             (_%__match427159427160%_
                              (lambda (_%$%hd424506424670%_
                                       _%$%tl424507424672%_
                                       _%$%hd424508424677%_
                                       _%$%tl424509424679%_
                                       _%$%hd424510424682%_
                                       _%$%tl424511424684%_)
                                (let ((_%name424675%_ _%$%hd424506424670%_)
                                      (_%kont424687%_ _%$%hd424510424682%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E424504424530%_)))))
                             (_%__match427153427154%_
                              (lambda (_%$%hd424506424670%_
                                       _%$%tl424507424672%_
                                       _%$%hd424508424677%_
                                       _%$%tl424509424679%_)
                                (let ((_%name424675%_ _%$%hd424506424670%_))
                                  (declare (not safe))
                                  (_%$%E424504424530%_))))
                             (_%__match427149427150%_
                              (lambda (_%$%hd424506424670%_
                                       _%$%tl424507424672%_
                                       _%$%hd424508424677%_
                                       _%$%tl424509424679%_)
                                (let ((_%name424675%_ _%$%hd424506424670%_))
                                  (declare (not safe))
                                  (_%$%E424504424530%_))))
                             (_%__match427143427144%_
                              (lambda (_%$%hd424506424670%_
                                       _%$%tl424507424672%_)
                                (let ((_%name424675%_ _%$%hd424506424670%_))
                                  (declare (not safe))
                                  (_%$%E424504424530%_)))))
                        (if (pair? _%$%block424501424526%_)
                            (let ((_%$%tl424518424789%_
                                   (##cdr _%$%block424501424526%_))
                                  (_%$%hd424517424787%_
                                   (##car _%$%block424501424526%_)))
                              (if (pair? _%$%tl424518424789%_)
                                  (let ((_%$%tl424520424796%_
                                         (##cdr _%$%tl424518424789%_))
                                        (_%$%hd424519424794%_
                                         (##car _%$%tl424518424789%_)))
                                    (if (##eq? _%$%hd424519424794%_ 'restart:)
                                        (if (pair? _%$%tl424520424796%_)
                                            (let ((_%$%tl424522424801%_
                                                   (##cdr _%$%tl424520424796%_))
                                                  (_%$%hd424521424799%_
                                                   (##car _%$%tl424520424796%_)))
                                              (if (pair? _%$%tl424522424801%_)
                                                  (let ((_%$%tl424524424808%_
                                                         (##cdr _%$%tl424522424801%_))
                                                        (_%$%hd424523424806%_
                                                         (##car _%$%tl424522424801%_)))
                                                    (if (null? _%$%tl424524424808%_)
                                                        (let ((_%name424792%_
                                                               _%$%hd424517424787%_)
                                                              (_%kont424804%_
                                                               _%$%hd424521424799%_)
                                                              (_%assert424811%_
                                                               _%$%hd424523424806%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%K424516424784%_
                                                             _%assert424811%_
                                                             _%kont424804%_
                                                             _%name424792%_)))
                                                        (_%__match427149427150%_
                                                         _%$%hd424517424787%_
                                                         _%$%tl424518424789%_
                                                         _%$%hd424519424794%_
                                                         _%$%tl424520424796%_)))
                                                  (_%__match427149427150%_
                                                   _%$%hd424517424787%_
                                                   _%$%tl424518424789%_
                                                   _%$%hd424519424794%_
                                                   _%$%tl424520424796%_)))
                                            (_%__match427149427150%_
                                             _%$%hd424517424787%_
                                             _%$%tl424518424789%_
                                             _%$%hd424519424794%_
                                             _%$%tl424520424796%_))
                                        (if (##eq? _%$%hd424519424794%_
                                                   'continue:)
                                            (if (pair? _%$%tl424520424796%_)
                                                (let ((_%$%tl424511424684%_
                                                       (##cdr _%$%tl424520424796%_))
                                                      (_%$%hd424510424682%_
                                                       (##car _%$%tl424520424796%_)))
                                                  (if (pair? _%$%tl424511424684%_)
                                                      (let ((_%$%tl424513424691%_
                                                             (##cdr _%$%tl424511424684%_))
                                                            (_%$%hd424512424689%_
                                                             (##car _%$%tl424511424684%_)))
                                                        (if (pair? _%$%tl424513424691%_)
                                                            (let ((_%$%tl424515424698%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##cdr _%$%tl424513424691%_))
                          (_%$%hd424514424696%_ (##car _%$%tl424513424691%_)))
                      (if (null? _%$%tl424515424698%_)
                          (let ((_%name424675%_ _%$%hd424517424787%_)
                                (_%kont424687%_ _%$%hd424510424682%_)
                                (_%assert424694%_ _%$%hd424512424689%_)
                                (_%bind424701%_ _%$%hd424514424696%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K424505424667%_
                               _%bind424701%_
                               _%assert424694%_
                               _%kont424687%_
                               _%name424675%_)))
                          (_%__match427171427172%_
                           _%$%hd424517424787%_
                           _%$%tl424518424789%_
                           _%$%hd424519424794%_
                           _%$%tl424520424796%_
                           _%$%hd424510424682%_
                           _%$%tl424511424684%_
                           _%$%hd424512424689%_
                           _%$%tl424513424691%_
                           _%$%hd424514424696%_
                           _%$%tl424515424698%_)))
                    (_%__match427165427166%_
                     _%$%hd424517424787%_
                     _%$%tl424518424789%_
                     _%$%hd424519424794%_
                     _%$%tl424520424796%_
                     _%$%hd424510424682%_
                     _%$%tl424511424684%_
                     _%$%hd424512424689%_
                     _%$%tl424513424691%_)))
              (_%__match427159427160%_
               _%$%hd424517424787%_
               _%$%tl424518424789%_
               _%$%hd424519424794%_
               _%$%tl424520424796%_
               _%$%hd424510424682%_
               _%$%tl424511424684%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match427153427154%_
                                                 _%$%hd424517424787%_
                                                 _%$%tl424518424789%_
                                                 _%$%hd424519424794%_
                                                 _%$%tl424520424796%_))
                                            (_%__match427149427150%_
                                             _%$%hd424517424787%_
                                             _%$%tl424518424789%_
                                             _%$%hd424519424794%_
                                             _%$%tl424520424796%_))))
                                  (_%__match427143427144%_
                                   _%$%hd424517424787%_
                                   _%$%tl424518424789%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%E424504424530%_)))))))))
          (if (pair? _%$%rest424440424448%_)
              (let ((_%$%hd424445424816%_ (##car _%$%rest424440424448%_))
                    (_%$%tl424446424818%_ (##cdr _%$%rest424440424448%_)))
                (let* ((_%block424821%_ _%$%hd424445424816%_)
                       (_%rest424823%_ _%$%tl424446424818%_))
                  (declare (not safe))
                  (_%$%K424444424813%_ _%rest424823%_ _%block424821%_)))
              (let () (declare (not safe)) (_%$%else424442424496%_)))))))
  (define gxc#optimize-match-block
    (lambda (_%body418993%_ _%assert418994%_ _%bind418995%_ _%blocks418996%_)
      (letrec* ((_%env-assert419231%_ '())
                (_%env-type419232%_ '())
                (_%env-bind419233%_ '())
                (_%prefix-only?419234%_
                 (let ((_%context424429%_
                        (let ()
                          (declare (not safe))
                          (gxc#current-annotation-optimizer))))
                   (if (pair? _%context424429%_)
                       (let ((_%$e424431%_
                              (eq? (##car _%context424429%_) '@syntax-case)))
                         (if _%$e424431%_
                             _%$e424431%_
                             (memq '@match:prefix _%context424429%_)))
                       '#f)))
                (_%block-index419235%_
                 (map (lambda (_%block424427%_)
                        (cons (let ((__tmp429833 (car _%block424427%_)))
                                (##fast-call
                                 gxc#identifier-symbol
                                 __tmp429833))
                              _%block424427%_))
                      _%blocks418996%_))
                (_%inline-cache419236%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%do-assert419237%_
                 (lambda (_%assert424351%_ _%K424352%_)
                   (if (pair? _%assert424351%_)
                       (let _%lp424354%_ ((_%rest424356%_ _%assert424351%_)
                                          (_%env-assert424357%_
                                           _%env-assert419231%_)
                                          (_%env-type424358%_
                                           _%env-type419232%_))
                         (let* ((_%$%rest424359424367%_ _%rest424356%_)
                                (_%$%else424361424375%_
                                 (lambda ()
                                   (let ()
                                     (declare (not safe))
                                     (_%do-assert!419243%_
                                      _%env-assert424357%_
                                      _%env-type424358%_
                                      _%K424352%_))))
                                (_%$%K424363424415%_
                                 (lambda (_%rest424378%_ _%assert424379%_)
                                   (let* ((_%$%assert424380424387%_
                                           _%assert424379%_)
                                          (_%$%E424382424390%_
                                           (lambda ()
                                             (let ()
                                               (declare (not safe))
                                               (error '"No clause matching"
                                                      _%$%assert424380424387%_
                                                      '([expr . val])))
                                             '#!void))
                                          (_%$%K424383424403%_
                                           (lambda (_%val424393%_
                                                    _%expr424394%_)
                                             (let* ((_%sexpr424396%_
                                                     (gxc#apply-generate-runtime-repr
                                                      _%expr424394%_))
                                                    (_%env-assert424398%_
                                                     (cons (cons _%sexpr424396%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%val424393%_)
                   _%env-assert424357%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%env-type424400%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%fold-assert-type419239%_
                                                        _%expr424394%_
                                                        _%val424393%_
                                                        _%env-type424358%_))))
                                               (declare (not safe))
                                               (_%lp424354%_
                                                _%rest424378%_
                                                _%env-assert424398%_
                                                _%env-type424400%_)))))
                                     (if (pair? _%$%assert424380424387%_)
                                         (let ((_%$%hd424384424406%_
                                                (##car _%$%assert424380424387%_))
                                               (_%$%tl424385424408%_
                                                (##cdr _%$%assert424380424387%_)))
                                           (let* ((_%expr424411%_
                                                   _%$%hd424384424406%_)
                                                  (_%val424413%_
                                                   _%$%tl424385424408%_))
                                             (declare (not safe))
                                             (_%$%K424383424403%_
                                              _%val424413%_
                                              _%expr424411%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%E424382424390%_)))))))
                           (if (pair? _%$%rest424359424367%_)
                               (let ((_%$%hd424364424418%_
                                      (##car _%$%rest424359424367%_))
                                     (_%$%tl424365424420%_
                                      (##cdr _%$%rest424359424367%_)))
                                 (let* ((_%assert424423%_ _%$%hd424364424418%_)
                                        (_%rest424425%_ _%$%tl424365424420%_))
                                   (declare (not safe))
                                   (_%$%K424363424415%_
                                    _%rest424425%_
                                    _%assert424423%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%else424361424375%_)))))
                       (_%K424352%_))))
                (_%predicate-type419238%_
                 (lambda (_%id424296%_)
                   (let* ((_%sym424298%_
                           (let ()
                             (##fast-call gxc#identifier-symbol _%id424296%_)))
                          (_%$e424300%_ _%sym424298%_))
                     (let ((_%$%default424302424333%_
                            (lambda ()
                              (let* ((_%$%g424305424312%_
                                      (let ()
                                        (##fast-call
                                         gxc#optimizer-resolve-type
                                         _%sym424298%_)))
                                     (_%$%else424307424320%_ (lambda () '#f))
                                     (_%$%K424309424325%_
                                      (lambda (_%t424323%_)
                                        (let ((__tmp429834
                                               (list 'predicate-type
                                                     _%id424296%_)))
                                          (##fast-call
                                           gxc#optimizer-resolve-class
                                           __tmp429834
                                           _%t424323%_)))))
                                (if (##structure-instance-of?
                                     _%$%g424305424312%_
                                     'gxc#!predicate::t)
                                    (let* ((_%$%e424310424328%_
                                            (##unchecked-structure-ref
                                             _%$%g424305424312%_
                                             '1
                                             '#f
                                             '#f))
                                           (_%t424331%_ _%$%e424310424328%_))
                                      (declare (not safe))
                                      (_%$%K424309424325%_ _%t424331%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else424307424320%_))))))
                           (_%$%table424303424335%_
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
                       (if (symbol? _%$e424300%_)
                           (let* ((_%h424338%_ (##symbol-hash _%$e424300%_))
                                  (_%ix424341%_ (##fxmodulo _%h424338%_ '63))
                                  (_%q424344%_
                                   (##vector-ref
                                    _%$%table424303424335%_
                                    _%ix424341%_)))
                             (if _%q424344%_
                                 (if (eq? (##car _%q424344%_) _%$e424300%_)
                                     (let ((_%x424348%_ (##cdr _%q424344%_)))
                                       (if (##fx< _%x424348%_ '5)
                                           (if (##fx< _%x424348%_ '2)
                                               (if (##fx= _%x424348%_ '0)
                                                   'pair
                                                   'null)
                                               (if (##fx= _%x424348%_ '2)
                                                   'vector
                                                   (if (##fx= _%x424348%_ '3)
                                                       'box
                                                       'identifier)))
                                           (if (##fx< _%x424348%_ '7)
                                               (if (##fx= _%x424348%_ '5)
                                                   'stx-pair
                                                   'stx-null)
                                               (if (##fx= _%x424348%_ '7)
                                                   'stx-vector
                                                   (if (##fx= _%x424348%_ '8)
                                                       'stx-box
                                                       'stx-datum)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%default424302424333%_)))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%default424302424333%_))))
                           (let ()
                             (declare (not safe))
                             (_%$%default424302424333%_)))))))
                (_%fold-assert-type419239%_
                 (lambda (_%expr423242%_ _%val423243%_ _%env423244%_)
                   (let* ((_%__stx427268427269%_ _%expr423242%_)
                          (_%$%g423252423431%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx427268427269%_)))))
                     (let ((_%__kont427270427271%_
                            (lambda (_%$%g423254424264%_ _%$%g423255424265%_)
                              (let ((_%$e424287%_
                                     (let ()
                                       (declare (not safe))
                                       (_%predicate-type419238%_
                                        _%$%g423255424265%_))))
                                (if _%$e424287%_
                                    (let ((_%t424290%_ _%$e424287%_))
                                      (cons (cons _%$%g423254424264%_
                                                  (cons _%t424290%_
                                                        (cons _%val423243%_
                                                              '())))
                                            _%env423244%_))
                                    _%env423244%_))))
                           (_%__kont427272427273%_
                            (lambda (_%$%g423277423953%_
                                     _%$%g423278423954%_
                                     _%$%g423279423955%_)
                              (let ((_%$e423980%_
                                     (let ()
                                       (##fast-call
                                        gxc#identifier-symbol
                                        _%$%g423279423955%_))))
                                (if (or (eq? '##fx= _%$e423980%_)
                                        (eq? 'fx= _%$e423980%_))
                                    (let* ((_%__stx427174427175%_
                                            _%$%g423278423954%_)
                                           (_%$%g423987424016%_
                                            (lambda ()
                                              (let ()
                                                (declare (not safe))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%__stx427174427175%_)))))
                                      (let ((_%__kont427176427177%_
                                             (lambda (_%$%g423989424084%_
                                                      _%$%g423990424085%_)
                                               (let ((_%$e424110%_
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%countf-symbol419240%_
                                                         _%$%g423990424085%_))))
                                                 (if _%$e424110%_
                                                     (let ((_%sym424113%_
                                                            _%$e424110%_))
                                                       (cons (cons _%$%g423989424084%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%sym424113%_
                                 (cons (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g423277423953%_))
                                       (cons _%val423243%_ '()))))
                     _%env423244%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%env423244%_))))
                                            (_%__kont427178427179%_
                                             (lambda () _%env423244%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%__stx427174427175%_))
                                            (let ((_%$%e423991424028%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%__stx427174427175%_))))
                                              (let ((_%$%tl423993424033%_
                                                     (##cdr _%$%e423991424028%_))
                                                    (_%$%hd423992424031%_
                                                     (##car _%$%e423991424028%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd423992424031%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '%#call
                                                           _%$%hd423992424031%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl423993424033%_))
                                                            (let ((_%$%e423994424036%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl423993424033%_))))
                      (let ((_%$%tl423996424041%_ (##cdr _%$%e423994424036%_))
                            (_%$%hd423995424039%_ (##car _%$%e423994424036%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd423995424039%_))
                            (let ((_%$%e423997424044%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd423995424039%_))))
                              (let ((_%$%tl423999424049%_
                                     (##cdr _%$%e423997424044%_))
                                    (_%$%hd423998424047%_
                                     (##car _%$%e423997424044%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd423998424047%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#ref
                                           _%$%hd423998424047%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl423999424049%_))
                                            (let ((_%$%e424000424052%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl423999424049%_))))
                                              (let ((_%$%tl424002424057%_
                                                     (##cdr _%$%e424000424052%_))
                                                    (_%$%hd424001424055%_
                                                     (##car _%$%e424000424052%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl424002424057%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl423996424041%_))
                                                        (let ((_%$%e424003424060%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl423996424041%_))))
                  (let ((_%$%tl424005424065%_ (##cdr _%$%e424003424060%_))
                        (_%$%hd424004424063%_ (##car _%$%e424003424060%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd424004424063%_))
                        (let ((_%$%e424006424068%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd424004424063%_))))
                          (let ((_%$%tl424008424073%_
                                 (##cdr _%$%e424006424068%_))
                                (_%$%hd424007424071%_
                                 (##car _%$%e424006424068%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#identifier?
                                   _%$%hd424007424071%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#ref
                                       _%$%hd424007424071%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl424008424073%_))
                                        (let ((_%$%e424009424076%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl424008424073%_))))
                                          (let ((_%$%tl424011424081%_
                                                 (##cdr _%$%e424009424076%_))
                                                (_%$%hd424010424079%_
                                                 (##car _%$%e424009424076%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl424011424081%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl424005424065%_))
                                                    (_%__kont427176427177%_
                                                     _%$%hd424010424079%_
                                                     _%$%hd424001424055%_)
                                                    (_%__kont427178427179%_))
                                                (_%__kont427178427179%_))))
                                        (_%__kont427178427179%_))
                                    (_%__kont427178427179%_))
                                (_%__kont427178427179%_))))
                        (_%__kont427178427179%_))))
                (_%__kont427178427179%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont427178427179%_))))
                                            (_%__kont427178427179%_))
                                        (_%__kont427178427179%_))
                                    (_%__kont427178427179%_))))
                            (_%__kont427178427179%_))))
                    (_%__kont427178427179%_))
                (_%__kont427178427179%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont427178427179%_))))
                                            (_%__kont427178427179%_))))
                                    (if (or (eq? '##eq? _%$e423980%_)
                                            (eq? 'eq? _%$e423980%_)
                                            (eq? '##eqv? _%$e423980%_)
                                            (eq? 'eqv? _%$e423980%_)
                                            (eq? '##equal? _%$e423980%_)
                                            (eq? 'equal? _%$e423980%_)
                                            (eq? 'gx#free-identifier=?
                                                 _%$e423980%_)
                                            (eq? 'gx#stx-eq? _%$e423980%_))
                                        (let* ((_%sym424142%_
                                                (let ()
                                                  (declare (not safe))
                                                  (_%eqf-symbol419241%_
                                                   _%$e423980%_)))
                                               (_%__stx427242427243%_
                                                _%$%g423278423954%_)
                                               (_%$%g424145424158%_
                                                (lambda ()
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%__stx427242427243%_)))))
                                          (let ((_%__kont427244427245%_
                                                 (lambda (_%$%g424147424186%_)
                                                   (cons (cons _%$%g424147424186%_
                                                               (cons _%sym424142%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%g423277423953%_))
                                   (cons _%val423243%_ '()))))
                 _%env423244%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont427246427247%_
                                                 (lambda () _%env423244%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%__stx427242427243%_))
                                                (let ((_%$%e424148424170%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%__stx427242427243%_))))
                                                  (let ((_%$%tl424150424175%_
                                                         (##cdr _%$%e424148424170%_))
                                                        (_%$%hd424149424173%_
                                                         (##car _%$%e424148424170%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd424149424173%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#ref
                                                               _%$%hd424149424173%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl424150424175%_))
                        (let ((_%$%e424151424178%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl424150424175%_))))
                          (let ((_%$%tl424153424183%_
                                 (##cdr _%$%e424151424178%_))
                                (_%$%hd424152424181%_
                                 (##car _%$%e424151424178%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl424153424183%_))
                                (let ()
                                  (declare (not safe))
                                  (_%__kont427244427245%_
                                   _%$%hd424152424181%_))
                                (let ()
                                  (declare (not safe))
                                  (_%__kont427246427247%_)))))
                        (let () (declare (not safe)) (_%__kont427246427247%_)))
                    (let () (declare (not safe)) (_%__kont427246427247%_)))
                (let () (declare (not safe)) (_%__kont427246427247%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%__kont427246427247%_)))))
                                        _%env423244%_)))))
                           (_%__kont427274427275%_
                            (lambda (_%$%g423304423857%_
                                     _%$%g423305423858%_
                                     _%$%g423306423859%_)
                              (let ((__tmp429835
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
                                                       (cons _%$%g423306423859%_
                                                             '()))
                                                 (cons _%$%g423304423857%_
                                                       (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##fast-call gx#datum->syntax__0 '#f '%#quote))
                           (cons _%$%g423305423858%_ '()))
                     '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                (declare (not safe))
                                (_%fold-assert-type419239%_
                                 __tmp429835
                                 _%val423243%_
                                 _%env423244%_))))
                           (_%__kont427276427277%_
                            (lambda (_%$%g423331423747%_
                                     _%$%g423332423748%_
                                     _%$%g423333423749%_)
                              (let ((_%$e423778%_
                                     (let ()
                                       (##fast-call
                                        gxc#identifier-symbol
                                        _%$%g423333423749%_))))
                                (if (or (eq? 'gx#free-identifier=?
                                             _%$e423778%_)
                                        (eq? 'gx#stx-eq? _%$e423778%_))
                                    (let ((_%sym423786%_
                                           (let ()
                                             (declare (not safe))
                                             (_%eqf-symbol419241%_
                                              _%$e423778%_))))
                                      (cons (cons _%$%g423332423748%_
                                                  (cons _%sym423786%_
                                                        (cons _%$%g423331423747%_
                                                              (cons _%val423243%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            _%env423244%_))
                                    _%env423244%_))))
                           (_%__kont427278427279%_
                            (lambda (_%$%g423364423631%_
                                     _%$%g423365423632%_
                                     _%$%g423366423633%_)
                              (let ((__tmp429836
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
                                                       (cons _%$%g423366423633%_
                                                             '()))
                                                 (cons (cons (let ()
                                                               (##fast-call
                                                                gx#datum->syntax__0
                                                                '#f
                                                                '%#ref))
                                                             (cons _%$%g423364423631%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               (cons (cons (let ()
                             (##fast-call
                              gx#datum->syntax__0
                              '#f
                              '%#quote-syntax))
                           (cons _%$%g423365423632%_ '()))
                     '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                (declare (not safe))
                                (_%fold-assert-type419239%_
                                 __tmp429836
                                 _%val423243%_
                                 _%env423244%_))))
                           (_%__kont427280427281%_
                            (lambda (_%$%g423397423515%_
                                     _%$%g423398423516%_
                                     _%$%g423399423517%_)
                              (let ((__tmp429837
                                     (let ()
                                       (##fast-call
                                        gxc#apply-expression-subst__%
                                        '#f
                                        _%$%g423399423517%_
                                        _%$%g423397423515%_
                                        _%$%g423398423516%_))))
                                (declare (not safe))
                                (_%fold-assert-type419239%_
                                 __tmp429837
                                 _%val423243%_
                                 _%env423244%_))))
                           (_%__kont427282427283%_ (lambda () _%env423244%_)))
                       (let* ((_%__match427667427668%_
                               (lambda (_%$%e423400423443%_
                                        _%$%hd423401423446%_
                                        _%$%tl423402423448%_
                                        _%$%e423403423451%_
                                        _%$%hd423404423454%_
                                        _%$%tl423405423456%_
                                        _%$%e423406423459%_
                                        _%$%hd423407423462%_
                                        _%$%tl423408423464%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#lambda
                                        _%$%hd423407423462%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl423408423464%_))
                                         (let ((_%$%e423409423467%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl423408423464%_))))
                                           (let ((_%$%tl423411423472%_
                                                  (##cdr _%$%e423409423467%_))
                                                 (_%$%hd423410423470%_
                                                  (##car _%$%e423409423467%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd423410423470%_))
                                                 (let ((_%$%e423412423475%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd423410423470%_))))
                                                   (let ((_%$%tl423414423480%_
                                                          (##cdr _%$%e423412423475%_))
                                                         (_%$%hd423413423478%_
                                                          (##car _%$%e423412423475%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl423414423480%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl423411423472%_))
                                                             (let ((_%$%e423415423483%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl423411423472%_))))
                       (let ((_%$%tl423417423488%_ (##cdr _%$%e423415423483%_))
                             (_%$%hd423416423486%_
                              (##car _%$%e423415423483%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl423417423488%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl423405423456%_))
                                 (let ((_%$%e423418423491%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl423405423456%_))))
                                   (let ((_%$%tl423420423496%_
                                          (##cdr _%$%e423418423491%_))
                                         (_%$%hd423419423494%_
                                          (##car _%$%e423418423491%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%hd423419423494%_))
                                         (let ((_%$%e423421423499%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%hd423419423494%_))))
                                           (let ((_%$%tl423423423504%_
                                                  (##cdr _%$%e423421423499%_))
                                                 (_%$%hd423422423502%_
                                                  (##car _%$%e423421423499%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#identifier?
                                                    _%$%hd423422423502%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-eq?
                                                        '%#ref
                                                        _%$%hd423422423502%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%tl423423423504%_))
                                                         (let ((_%$%e423424423507%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%tl423423423504%_))))
                   (let ((_%$%tl423426423512%_ (##cdr _%$%e423424423507%_))
                         (_%$%hd423425423510%_ (##car _%$%e423424423507%_)))
                     (if (let ()
                           (##fast-call gx#stx-null? _%$%tl423426423512%_))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl423420423496%_))
                             (_%__kont427280427281%_
                              _%$%hd423425423510%_
                              _%$%hd423416423486%_
                              _%$%hd423413423478%_)
                             (_%__kont427282427283%_))
                         (_%__kont427282427283%_))))
                 (_%__kont427282427283%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont427282427283%_))
                                                 (_%__kont427282427283%_))))
                                         (_%__kont427282427283%_))))
                                 (_%__kont427282427283%_))
                             (_%__kont427282427283%_))))
                     (_%__kont427282427283%_))
                 (_%__kont427282427283%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont427282427283%_))))
                                         (_%__kont427282427283%_))
                                     (_%__kont427282427283%_))))
                              (_%__match427607427608%_
                               (lambda (_%$%e423367423551%_
                                        _%$%hd423368423554%_
                                        _%$%tl423369423556%_
                                        _%$%e423370423559%_
                                        _%$%hd423371423562%_
                                        _%$%tl423372423564%_
                                        _%$%e423373423567%_
                                        _%$%hd423374423570%_
                                        _%$%tl423375423572%_
                                        _%$%e423376423575%_
                                        _%$%hd423377423578%_
                                        _%$%tl423378423580%_
                                        _%$%e423379423583%_
                                        _%$%hd423380423586%_
                                        _%$%tl423381423588%_
                                        _%$%e423382423591%_
                                        _%$%hd423383423594%_
                                        _%$%tl423384423596%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#quote-syntax
                                        _%$%hd423383423594%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl423384423596%_))
                                         (let ((_%$%e423385423599%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl423384423596%_))))
                                           (let ((_%$%tl423387423604%_
                                                  (##cdr _%$%e423385423599%_))
                                                 (_%$%hd423386423602%_
                                                  (##car _%$%e423385423599%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl423387423604%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl423381423588%_))
                                                     (let ((_%$%e423388423607%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl423381423588%_))))
                                                       (let ((_%$%tl423390423612%_
                                                              (##cdr _%$%e423388423607%_))
                                                             (_%$%hd423389423610%_
                                                              (##car _%$%e423388423607%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%hd423389423610%_))
                                                             (let ((_%$%e423391423615%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%hd423389423610%_))))
                       (let ((_%$%tl423393423620%_ (##cdr _%$%e423391423615%_))
                             (_%$%hd423392423618%_
                              (##car _%$%e423391423615%_)))
                         (if (let ()
                               (##fast-call
                                gx#identifier?
                                _%$%hd423392423618%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-eq?
                                    '%#ref
                                    _%$%hd423392423618%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl423393423620%_))
                                     (let ((_%$%e423394423623%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl423393423620%_))))
                                       (let ((_%$%tl423396423628%_
                                              (##cdr _%$%e423394423623%_))
                                             (_%$%hd423395423626%_
                                              (##car _%$%e423394423623%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl423396423628%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl423390423612%_))
                                                 (_%__kont427278427279%_
                                                  _%$%hd423395423626%_
                                                  _%$%hd423386423602%_
                                                  _%$%hd423377423578%_)
                                                 (_%__kont427282427283%_))
                                             (_%__kont427282427283%_))))
                                     (_%__kont427282427283%_))
                                 (_%__kont427282427283%_))
                             (_%__kont427282427283%_))))
                     (_%__kont427282427283%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont427282427283%_))
                                                 (_%__kont427282427283%_))))
                                         (_%__kont427282427283%_))
                                     (_%__kont427282427283%_))))
                              (_%__match427523427524%_
                               (lambda (_%$%e423334423667%_
                                        _%$%hd423335423670%_
                                        _%$%tl423336423672%_
                                        _%$%e423337423675%_
                                        _%$%hd423338423678%_
                                        _%$%tl423339423680%_
                                        _%$%e423340423683%_
                                        _%$%hd423341423686%_
                                        _%$%tl423342423688%_
                                        _%$%e423343423691%_
                                        _%$%hd423344423694%_
                                        _%$%tl423345423696%_
                                        _%$%e423346423699%_
                                        _%$%hd423347423702%_
                                        _%$%tl423348423704%_
                                        _%$%e423349423707%_
                                        _%$%hd423350423710%_
                                        _%$%tl423351423712%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#ref
                                        _%$%hd423350423710%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl423351423712%_))
                                         (let ((_%$%e423352423715%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl423351423712%_))))
                                           (let ((_%$%tl423354423720%_
                                                  (##cdr _%$%e423352423715%_))
                                                 (_%$%hd423353423718%_
                                                  (##car _%$%e423352423715%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl423354423720%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl423348423704%_))
                                                     (let ((_%$%e423355423723%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl423348423704%_))))
                                                       (let ((_%$%tl423357423728%_
                                                              (##cdr _%$%e423355423723%_))
                                                             (_%$%hd423356423726%_
                                                              (##car _%$%e423355423723%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%hd423356423726%_))
                                                             (let ((_%$%e423358423731%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%hd423356423726%_))))
                       (let ((_%$%tl423360423736%_ (##cdr _%$%e423358423731%_))
                             (_%$%hd423359423734%_
                              (##car _%$%e423358423731%_)))
                         (if (let ()
                               (##fast-call
                                gx#identifier?
                                _%$%hd423359423734%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-eq?
                                    '%#quote-syntax
                                    _%$%hd423359423734%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl423360423736%_))
                                     (let ((_%$%e423361423739%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl423360423736%_))))
                                       (let ((_%$%tl423363423744%_
                                              (##cdr _%$%e423361423739%_))
                                             (_%$%hd423362423742%_
                                              (##car _%$%e423361423739%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl423363423744%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl423357423728%_))
                                                 (_%__kont427276427277%_
                                                  _%$%hd423362423742%_
                                                  _%$%hd423353423718%_
                                                  _%$%hd423344423694%_)
                                                 (_%__kont427282427283%_))
                                             (_%__kont427282427283%_))))
                                     (_%__kont427282427283%_))
                                 (_%__kont427282427283%_))
                             (_%__kont427282427283%_))))
                     (_%__kont427282427283%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont427282427283%_))
                                                 (_%__kont427282427283%_))))
                                         (_%__kont427282427283%_))
                                     (_%__match427607427608%_
                                      _%$%e423334423667%_
                                      _%$%hd423335423670%_
                                      _%$%tl423336423672%_
                                      _%$%e423337423675%_
                                      _%$%hd423338423678%_
                                      _%$%tl423339423680%_
                                      _%$%e423340423683%_
                                      _%$%hd423341423686%_
                                      _%$%tl423342423688%_
                                      _%$%e423343423691%_
                                      _%$%hd423344423694%_
                                      _%$%tl423345423696%_
                                      _%$%e423346423699%_
                                      _%$%hd423347423702%_
                                      _%$%tl423348423704%_
                                      _%$%e423349423707%_
                                      _%$%hd423350423710%_
                                      _%$%tl423351423712%_))))
                              (_%__match427449427450%_
                               (lambda (_%$%e423307423793%_
                                        _%$%hd423308423796%_
                                        _%$%tl423309423798%_
                                        _%$%e423310423801%_
                                        _%$%hd423311423804%_
                                        _%$%tl423312423806%_
                                        _%$%e423313423809%_
                                        _%$%hd423314423812%_
                                        _%$%tl423315423814%_
                                        _%$%e423316423817%_
                                        _%$%hd423317423820%_
                                        _%$%tl423318423822%_
                                        _%$%e423319423825%_
                                        _%$%hd423320423828%_
                                        _%$%tl423321423830%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%hd423320423828%_))
                                     (let ((_%$%e423322423833%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%hd423320423828%_))))
                                       (let ((_%$%tl423324423838%_
                                              (##cdr _%$%e423322423833%_))
                                             (_%$%hd423323423836%_
                                              (##car _%$%e423322423833%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#identifier?
                                                _%$%hd423323423836%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-eq?
                                                    '%#quote
                                                    _%$%hd423323423836%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl423324423838%_))
                                                     (let ((_%$%e423325423841%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl423324423838%_))))
                                                       (let ((_%$%tl423327423846%_
                                                              (##cdr _%$%e423325423841%_))
                                                             (_%$%hd423326423844%_
                                                              (##car _%$%e423325423841%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl423327423846%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl423321423830%_))
                         (let ((_%$%e423328423849%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl423321423830%_))))
                           (let ((_%$%tl423330423854%_
                                  (##cdr _%$%e423328423849%_))
                                 (_%$%hd423329423852%_
                                  (##car _%$%e423328423849%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl423330423854%_))
                                 (_%__kont427274427275%_
                                  _%$%hd423329423852%_
                                  _%$%hd423326423844%_
                                  _%$%hd423317423820%_)
                                 (_%__kont427282427283%_))))
                         (_%__kont427282427283%_))
                     (_%__kont427282427283%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont427282427283%_))
                                                 (_%__match427523427524%_
                                                  _%$%e423307423793%_
                                                  _%$%hd423308423796%_
                                                  _%$%tl423309423798%_
                                                  _%$%e423310423801%_
                                                  _%$%hd423311423804%_
                                                  _%$%tl423312423806%_
                                                  _%$%e423313423809%_
                                                  _%$%hd423314423812%_
                                                  _%$%tl423315423814%_
                                                  _%$%e423316423817%_
                                                  _%$%hd423317423820%_
                                                  _%$%tl423318423822%_
                                                  _%$%e423319423825%_
                                                  _%$%hd423320423828%_
                                                  _%$%tl423321423830%_
                                                  _%$%e423322423833%_
                                                  _%$%hd423323423836%_
                                                  _%$%tl423324423838%_))
                                             (_%__kont427282427283%_))))
                                     (_%__kont427282427283%_))))
                              (_%__match427383427384%_
                               (lambda (_%$%e423280423889%_
                                        _%$%hd423281423892%_
                                        _%$%tl423282423894%_
                                        _%$%e423283423897%_
                                        _%$%hd423284423900%_
                                        _%$%tl423285423902%_
                                        _%$%e423286423905%_
                                        _%$%hd423287423908%_
                                        _%$%tl423288423910%_
                                        _%$%e423289423913%_
                                        _%$%hd423290423916%_
                                        _%$%tl423291423918%_
                                        _%$%e423292423921%_
                                        _%$%hd423293423924%_
                                        _%$%tl423294423926%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl423294423926%_))
                                     (let ((_%$%e423295423929%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl423294423926%_))))
                                       (let ((_%$%tl423297423934%_
                                              (##cdr _%$%e423295423929%_))
                                             (_%$%hd423296423932%_
                                              (##car _%$%e423295423929%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd423296423932%_))
                                             (let ((_%$%e423298423937%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd423296423932%_))))
                                               (let ((_%$%tl423300423942%_
                                                      (##cdr _%$%e423298423937%_))
                                                     (_%$%hd423299423940%_
                                                      (##car _%$%e423298423937%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#identifier?
                                                        _%$%hd423299423940%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-eq?
                                                            '%#quote
                                                            _%$%hd423299423940%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl423300423942%_))
                                                             (let ((_%$%e423301423945%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl423300423942%_))))
                       (let ((_%$%tl423303423950%_ (##cdr _%$%e423301423945%_))
                             (_%$%hd423302423948%_
                              (##car _%$%e423301423945%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl423303423950%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl423297423934%_))
                                 (_%__kont427272427273%_
                                  _%$%hd423302423948%_
                                  _%$%hd423293423924%_
                                  _%$%hd423290423916%_)
                                 (_%__match427449427450%_
                                  _%$%e423280423889%_
                                  _%$%hd423281423892%_
                                  _%$%tl423282423894%_
                                  _%$%e423283423897%_
                                  _%$%hd423284423900%_
                                  _%$%tl423285423902%_
                                  _%$%e423286423905%_
                                  _%$%hd423287423908%_
                                  _%$%tl423288423910%_
                                  _%$%e423289423913%_
                                  _%$%hd423290423916%_
                                  _%$%tl423291423918%_
                                  _%$%e423292423921%_
                                  _%$%hd423293423924%_
                                  _%$%tl423294423926%_))
                             (_%__match427449427450%_
                              _%$%e423280423889%_
                              _%$%hd423281423892%_
                              _%$%tl423282423894%_
                              _%$%e423283423897%_
                              _%$%hd423284423900%_
                              _%$%tl423285423902%_
                              _%$%e423286423905%_
                              _%$%hd423287423908%_
                              _%$%tl423288423910%_
                              _%$%e423289423913%_
                              _%$%hd423290423916%_
                              _%$%tl423291423918%_
                              _%$%e423292423921%_
                              _%$%hd423293423924%_
                              _%$%tl423294423926%_))))
                     (_%__match427449427450%_
                      _%$%e423280423889%_
                      _%$%hd423281423892%_
                      _%$%tl423282423894%_
                      _%$%e423283423897%_
                      _%$%hd423284423900%_
                      _%$%tl423285423902%_
                      _%$%e423286423905%_
                      _%$%hd423287423908%_
                      _%$%tl423288423910%_
                      _%$%e423289423913%_
                      _%$%hd423290423916%_
                      _%$%tl423291423918%_
                      _%$%e423292423921%_
                      _%$%hd423293423924%_
                      _%$%tl423294423926%_))
                 (_%__match427449427450%_
                  _%$%e423280423889%_
                  _%$%hd423281423892%_
                  _%$%tl423282423894%_
                  _%$%e423283423897%_
                  _%$%hd423284423900%_
                  _%$%tl423285423902%_
                  _%$%e423286423905%_
                  _%$%hd423287423908%_
                  _%$%tl423288423910%_
                  _%$%e423289423913%_
                  _%$%hd423290423916%_
                  _%$%tl423291423918%_
                  _%$%e423292423921%_
                  _%$%hd423293423924%_
                  _%$%tl423294423926%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match427449427450%_
                                                      _%$%e423280423889%_
                                                      _%$%hd423281423892%_
                                                      _%$%tl423282423894%_
                                                      _%$%e423283423897%_
                                                      _%$%hd423284423900%_
                                                      _%$%tl423285423902%_
                                                      _%$%e423286423905%_
                                                      _%$%hd423287423908%_
                                                      _%$%tl423288423910%_
                                                      _%$%e423289423913%_
                                                      _%$%hd423290423916%_
                                                      _%$%tl423291423918%_
                                                      _%$%e423292423921%_
                                                      _%$%hd423293423924%_
                                                      _%$%tl423294423926%_))))
                                             (_%__match427449427450%_
                                              _%$%e423280423889%_
                                              _%$%hd423281423892%_
                                              _%$%tl423282423894%_
                                              _%$%e423283423897%_
                                              _%$%hd423284423900%_
                                              _%$%tl423285423902%_
                                              _%$%e423286423905%_
                                              _%$%hd423287423908%_
                                              _%$%tl423288423910%_
                                              _%$%e423289423913%_
                                              _%$%hd423290423916%_
                                              _%$%tl423291423918%_
                                              _%$%e423292423921%_
                                              _%$%hd423293423924%_
                                              _%$%tl423294423926%_))))
                                     (_%__match427449427450%_
                                      _%$%e423280423889%_
                                      _%$%hd423281423892%_
                                      _%$%tl423282423894%_
                                      _%$%e423283423897%_
                                      _%$%hd423284423900%_
                                      _%$%tl423285423902%_
                                      _%$%e423286423905%_
                                      _%$%hd423287423908%_
                                      _%$%tl423288423910%_
                                      _%$%e423289423913%_
                                      _%$%hd423290423916%_
                                      _%$%tl423291423918%_
                                      _%$%e423292423921%_
                                      _%$%hd423293423924%_
                                      _%$%tl423294423926%_)))))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair?
                                _%__stx427268427269%_))
                             (let ((_%$%e423256424208%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%__stx427268427269%_))))
                               (let ((_%$%tl423258424213%_
                                      (##cdr _%$%e423256424208%_))
                                     (_%$%hd423257424211%_
                                      (##car _%$%e423256424208%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd423257424211%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#call
                                            _%$%hd423257424211%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl423258424213%_))
                                             (let ((_%$%e423259424216%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl423258424213%_))))
                                               (let ((_%$%tl423261424221%_
                                                      (##cdr _%$%e423259424216%_))
                                                     (_%$%hd423260424219%_
                                                      (##car _%$%e423259424216%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%hd423260424219%_))
                                                     (let ((_%$%e423262424224%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%hd423260424219%_))))
                                                       (let ((_%$%tl423264424229%_
                                                              (##cdr _%$%e423262424224%_))
                                                             (_%$%hd423263424227%_
                                                              (##car _%$%e423262424224%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#identifier?
                                                                _%$%hd423263424227%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gx#stx-eq?
                            '%#ref
                            _%$%hd423263424227%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl423264424229%_))
                             (let ((_%$%e423265424232%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl423264424229%_))))
                               (let ((_%$%tl423267424237%_
                                      (##cdr _%$%e423265424232%_))
                                     (_%$%hd423266424235%_
                                      (##car _%$%e423265424232%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl423267424237%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl423261424221%_))
                                         (let ((_%$%e423268424240%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl423261424221%_))))
                                           (let ((_%$%tl423270424245%_
                                                  (##cdr _%$%e423268424240%_))
                                                 (_%$%hd423269424243%_
                                                  (##car _%$%e423268424240%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd423269424243%_))
                                                 (let ((_%$%e423271424248%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd423269424243%_))))
                                                   (let ((_%$%tl423273424253%_
                                                          (##cdr _%$%e423271424248%_))
                                                         (_%$%hd423272424251%_
                                                          (##car _%$%e423271424248%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#identifier?
                                                            _%$%hd423272424251%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-eq?
                                                                '%#ref
                                                                _%$%hd423272424251%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl423273424253%_))
                         (let ((_%$%e423274424256%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl423273424253%_))))
                           (let ((_%$%tl423276424261%_
                                  (##cdr _%$%e423274424256%_))
                                 (_%$%hd423275424259%_
                                  (##car _%$%e423274424256%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl423276424261%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl423270424245%_))
                                     (_%__kont427270427271%_
                                      _%$%hd423275424259%_
                                      _%$%hd423266424235%_)
                                     (_%__match427383427384%_
                                      _%$%e423256424208%_
                                      _%$%hd423257424211%_
                                      _%$%tl423258424213%_
                                      _%$%e423259424216%_
                                      _%$%hd423260424219%_
                                      _%$%tl423261424221%_
                                      _%$%e423262424224%_
                                      _%$%hd423263424227%_
                                      _%$%tl423264424229%_
                                      _%$%e423265424232%_
                                      _%$%hd423266424235%_
                                      _%$%tl423267424237%_
                                      _%$%e423268424240%_
                                      _%$%hd423269424243%_
                                      _%$%tl423270424245%_))
                                 (_%__match427383427384%_
                                  _%$%e423256424208%_
                                  _%$%hd423257424211%_
                                  _%$%tl423258424213%_
                                  _%$%e423259424216%_
                                  _%$%hd423260424219%_
                                  _%$%tl423261424221%_
                                  _%$%e423262424224%_
                                  _%$%hd423263424227%_
                                  _%$%tl423264424229%_
                                  _%$%e423265424232%_
                                  _%$%hd423266424235%_
                                  _%$%tl423267424237%_
                                  _%$%e423268424240%_
                                  _%$%hd423269424243%_
                                  _%$%tl423270424245%_))))
                         (_%__match427383427384%_
                          _%$%e423256424208%_
                          _%$%hd423257424211%_
                          _%$%tl423258424213%_
                          _%$%e423259424216%_
                          _%$%hd423260424219%_
                          _%$%tl423261424221%_
                          _%$%e423262424224%_
                          _%$%hd423263424227%_
                          _%$%tl423264424229%_
                          _%$%e423265424232%_
                          _%$%hd423266424235%_
                          _%$%tl423267424237%_
                          _%$%e423268424240%_
                          _%$%hd423269424243%_
                          _%$%tl423270424245%_))
                     (_%__match427383427384%_
                      _%$%e423256424208%_
                      _%$%hd423257424211%_
                      _%$%tl423258424213%_
                      _%$%e423259424216%_
                      _%$%hd423260424219%_
                      _%$%tl423261424221%_
                      _%$%e423262424224%_
                      _%$%hd423263424227%_
                      _%$%tl423264424229%_
                      _%$%e423265424232%_
                      _%$%hd423266424235%_
                      _%$%tl423267424237%_
                      _%$%e423268424240%_
                      _%$%hd423269424243%_
                      _%$%tl423270424245%_))
                 (_%__match427383427384%_
                  _%$%e423256424208%_
                  _%$%hd423257424211%_
                  _%$%tl423258424213%_
                  _%$%e423259424216%_
                  _%$%hd423260424219%_
                  _%$%tl423261424221%_
                  _%$%e423262424224%_
                  _%$%hd423263424227%_
                  _%$%tl423264424229%_
                  _%$%e423265424232%_
                  _%$%hd423266424235%_
                  _%$%tl423267424237%_
                  _%$%e423268424240%_
                  _%$%hd423269424243%_
                  _%$%tl423270424245%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__match427383427384%_
                                                  _%$%e423256424208%_
                                                  _%$%hd423257424211%_
                                                  _%$%tl423258424213%_
                                                  _%$%e423259424216%_
                                                  _%$%hd423260424219%_
                                                  _%$%tl423261424221%_
                                                  _%$%e423262424224%_
                                                  _%$%hd423263424227%_
                                                  _%$%tl423264424229%_
                                                  _%$%e423265424232%_
                                                  _%$%hd423266424235%_
                                                  _%$%tl423267424237%_
                                                  _%$%e423268424240%_
                                                  _%$%hd423269424243%_
                                                  _%$%tl423270424245%_))))
                                         (_%__kont427282427283%_))
                                     (_%__kont427282427283%_))))
                             (_%__kont427282427283%_))
                         (_%__match427667427668%_
                          _%$%e423256424208%_
                          _%$%hd423257424211%_
                          _%$%tl423258424213%_
                          _%$%e423259424216%_
                          _%$%hd423260424219%_
                          _%$%tl423261424221%_
                          _%$%e423262424224%_
                          _%$%hd423263424227%_
                          _%$%tl423264424229%_))
                     (_%__kont427282427283%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont427282427283%_))))
                                             (_%__kont427282427283%_))
                                         (_%__kont427282427283%_))
                                     (_%__kont427282427283%_))))
                             (_%__kont427282427283%_)))))))
                (_%countf-symbol419240%_
                 (lambda (_%id423234%_)
                   (let ((_%$e423236%_
                          (let ()
                            (##fast-call gxc#identifier-symbol _%id423234%_))))
                     (if (or (eq? '##vector-length _%$e423236%_)
                             (eq? 'vector-length _%$e423236%_))
                         'vector-length
                         (if (eq? 'values-count _%$e423236%_)
                             'values-count
                             '#f)))))
                (_%eqf-symbol419241%_
                 (lambda (_%sym423220%_)
                   (let ((_%$e423222%_ _%sym423220%_))
                     (if (or (eq? '##eq? _%$e423222%_) (eq? 'eq? _%$e423222%_))
                         'eq?
                         (if (or (eq? '##eqv? _%$e423222%_)
                                 (eq? 'eqv? _%$e423222%_))
                             'eqv?
                             (if (or (eq? '##equal? _%$e423222%_)
                                     (eq? 'equal? _%$e423222%_))
                                 'equal?
                                 (if (eq? 'gx#free-identifier=? _%$e423222%_)
                                     'free-identifier=?
                                     (if (eq? 'gx#stx-eq? _%$e423222%_)
                                         'stx-eq?
                                         '#f))))))))
                (_%eqf-symbol?419242%_
                 (lambda (_%sym423203%_)
                   (let ((_%$e423205%_ _%sym423203%_))
                     (if (or (eq? 'eq? _%$e423205%_)
                             (eq? 'eqv? _%$e423205%_)
                             (eq? 'equal? _%$e423205%_)
                             (eq? 'free-identifier=? _%$e423205%_)
                             (eq? 'stx-eq? _%$e423205%_))
                         '#t
                         '#f))))
                (_%do-assert!419243%_
                 (lambda (_%assert423194%_ _%type423195%_ _%K423196%_)
                   (let ((_%unwind-assert423198%_ _%env-assert419231%_)
                         (_%unwind-type423199%_ _%env-type419232%_))
                     (set! _%env-assert419231%_ _%assert423194%_)
                     (set! _%env-type419232%_ _%type423195%_)
                     (let ((_%val423201%_ (_%K423196%_)))
                       (set! _%env-assert419231%_ _%unwind-assert423198%_)
                       (set! _%env-type419232%_ _%unwind-type423199%_)
                       _%val423201%_))))
                (_%do-bind419244%_
                 (lambda (_%bind423191%_ _%K423192%_)
                   (if (pair? _%bind423191%_)
                       (let ((__tmp429838
                              (let ()
                                (declare (not safe))
                                (_%fold-bind-env419245%_
                                 _%bind423191%_
                                 _%env-bind419233%_))))
                         (declare (not safe))
                         (_%do-bind!419246%_ __tmp429838 _%K423192%_))
                       (_%K423192%_))))
                (_%fold-bind-env419245%_
                 (lambda (_%bind423121%_ _%env423122%_)
                   (let _%lp423124%_ ((_%rest423126%_ _%bind423121%_)
                                      (_%env423127%_ _%env423122%_))
                     (let* ((_%$%rest423128423136%_ _%rest423126%_)
                            (_%$%else423130423144%_ (lambda () _%env423127%_))
                            (_%$%K423132423179%_
                             (lambda (_%rest423147%_ _%bind423148%_)
                               (let* ((_%$%bind423149423156%_ _%bind423148%_)
                                      (_%$%E423151423159%_
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (error '"No clause matching"
                                                  _%$%bind423149423156%_
                                                  '([id . expr])))
                                         '#!void))
                                      (_%$%K423152423167%_
                                       (lambda (_%expr423162%_ _%id423163%_)
                                         (let* ((_%sexpr423165%_
                                                 (gxc#apply-generate-runtime-repr
                                                  _%expr423162%_))
                                                (__tmp429839
                                                 (cons (cons _%sexpr423165%_
                                                             _%id423163%_)
                                                       _%env423127%_)))
                                           (declare (not safe))
                                           (_%lp423124%_
                                            _%rest423147%_
                                            __tmp429839)))))
                                 (if (pair? _%$%bind423149423156%_)
                                     (let ((_%$%hd423153423170%_
                                            (##car _%$%bind423149423156%_))
                                           (_%$%tl423154423172%_
                                            (##cdr _%$%bind423149423156%_)))
                                       (let* ((_%id423175%_
                                               _%$%hd423153423170%_)
                                              (_%expr423177%_
                                               _%$%tl423154423172%_))
                                         (declare (not safe))
                                         (_%$%K423152423167%_
                                          _%expr423177%_
                                          _%id423175%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E423151423159%_)))))))
                       (if (pair? _%$%rest423128423136%_)
                           (let ((_%$%hd423133423182%_
                                  (##car _%$%rest423128423136%_))
                                 (_%$%tl423134423184%_
                                  (##cdr _%$%rest423128423136%_)))
                             (let* ((_%bind423187%_ _%$%hd423133423182%_)
                                    (_%rest423189%_ _%$%tl423134423184%_))
                               (declare (not safe))
                               (_%$%K423132423179%_
                                _%rest423189%_
                                _%bind423187%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%else423130423144%_)))))))
                (_%do-bind!419246%_
                 (lambda (_%env423114%_ _%K423115%_)
                   (let ((_%unwind423117%_ _%env-bind419233%_))
                     (set! _%env-bind419233%_ _%env423114%_)
                     (let ((_%val423119%_ (_%K423115%_)))
                       (set! _%env-bind419233%_ _%unwind423117%_)
                       _%val423119%_))))
                (_%do-splice!419247%_
                 (lambda (_%K423108%_)
                   (let ((_%unwind423110%_ _%prefix-only?419234%_))
                     (set! _%prefix-only?419234%_ '#t)
                     (let ((_%val423112%_ (_%K423108%_)))
                       (set! _%prefix-only?419234%_ _%unwind423110%_)
                       _%val423112%_))))
                (_%optimize-e419248%_
                 (lambda (_%expr422318%_)
                   (let* ((_%__stx427720427721%_ _%expr422318%_)
                          (_%$%g422325422498%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx427720427721%_)))))
                     (let ((_%__kont427722427723%_
                            (lambda (_%$%g422327423080%_
                                     _%$%g422328423081%_
                                     _%$%g422329423082%_)
                              (let ((_%$e423099%_
                                     (let ()
                                       (declare (not safe))
                                       (_%assert-e419251%_
                                        _%$%g422329423082%_))))
                                (if (eq? '#t _%$e423099%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%optimize-e419248%_
                                       _%$%g422328423081%_))
                                    (if (eq? '#f _%$e423099%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%optimize-e419248%_
                                           _%$%g422327423080%_))
                                        (let ((_%K423102%_
                                               (let ()
                                                 (declare (not safe))
                                                 (_%optimize-t__0__426667426668%_
                                                  _%$%g422328423081%_
                                                  _%$%g422329423082%_)))
                                              (_%E423103%_
                                               (let ()
                                                 (declare (not safe))
                                                 (_%optimize-f__426669426670%_
                                                  _%$%g422327423080%_
                                                  _%$%g422329423082%_))))
                                          (if (equal? (gxc#apply-generate-runtime-repr
                                                       _%K423102%_)
                                                      (gxc#apply-generate-runtime-repr
                                                       _%E423103%_))
                                              _%K423102%_
                                              (cons '%#if
                                                    (cons _%$%g422329423082%_
                                                          (cons _%K423102%_
                                                                (cons _%E423103%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '())))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                           (_%__kont427724427725%_
                            (lambda (_%$%g422342423009%_ _%$%g422343423010%_)
                              (let ((_%$e423030%_
                                     (let ()
                                       (declare (not safe))
                                       (_%lookup-block419256%_
                                        _%$%g422343423010%_))))
                                (if _%$e423030%_
                                    (let ((_%block423033%_ _%$e423030%_))
                                      (if (let ()
                                            (declare (not safe))
                                            (_%nonlinear-block?419258%_
                                             _%block423033%_))
                                          _%expr422318%_
                                          (let ((__tmp429840
                                                 (let ((__tmp429841
                                                        (let ((__tmp429842
                                                               (lambda (_%$%g423034423037%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%$%g423035423039%_)
                         (cons _%$%g423034423037%_ _%$%g423035423039%_))))
                  (##fast-call foldr__0 __tmp429842 '() _%$%g422342423009%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%inline-block419257%_
                                                    _%block423033%_
                                                    __tmp429841))))
                                            (declare (not safe))
                                            (_%optimize-e419248%_
                                             __tmp429840))))
                                    _%expr422318%_))))
                           (_%__kont427728427729%_
                            (lambda (_%$%g422371422901%_
                                     _%$%g422372422902%_
                                     _%$%g422373422903%_)
                              (let ((_%body422922%_
                                     (let ()
                                       (declare (not safe))
                                       (_%optimize-e419248%_
                                        _%$%g422371422901%_))))
                                (cons '%#let-values
                                      (cons (begin
                                              (let ()
                                                (declare (not safe))
                                                (gx#syntax-check-splice-targets
                                                 _%$%g422372422902%_
                                                 _%$%g422373422903%_))
                                              (let ((__tmp429843
                                                     (lambda (_%$%g422923422927%_
                                                              _%$%g422924422929%_
                                                              _%$%g422925422931%_)
                                                       (cons (cons (cons _%$%g422924422929%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '())
                           (cons (cons (let ()
                                         (##fast-call
                                          gx#datum->syntax__0
                                          '#f
                                          '%#ref))
                                       (cons _%$%g422923422927%_ '()))
                                 '()))
                     _%$%g422925422931%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (##fast-call
                                                 foldr__1
                                                 __tmp429843
                                                 '()
                                                 _%$%g422372422902%_
                                                 _%$%g422373422903%_)))
                                            (cons _%body422922%_ '()))))))
                           (_%__kont427732427733%_
                            (lambda (_%$%g422409422773%_
                                     _%$%g422410422774%_
                                     _%$%g422411422775%_)
                              (let ((__tmp429844
                                     (map cons
                                          (let ((__tmp429845
                                                 (lambda (_%$%g422793422796%_
                                                          _%$%g422794422798%_)
                                                   (cons _%$%g422793422796%_
                                                         _%$%g422794422798%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp429845
                                             '()
                                             _%$%g422411422775%_))
                                          (let ((__tmp429846
                                                 (lambda (_%$%g422800422803%_
                                                          _%$%g422801422805%_)
                                                   (cons _%$%g422800422803%_
                                                         _%$%g422801422805%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp429846
                                             '()
                                             _%$%g422410422774%_)))))
                                (declare (not safe))
                                (_%bind-e__0__426675426676%_
                                 __tmp429844
                                 _%$%g422409422773%_))))
                           (_%__kont427736427737%_
                            (lambda (_%$%g422441422634%_
                                     _%$%g422442422635%_
                                     _%$%g422443422636%_
                                     _%$%g422444422637%_
                                     _%$%g422445422638%_)
                              (let ((__tmp429847
                                     (lambda ()
                                       (let ((_%expr422680%_
                                              (let ()
                                                (declare (not safe))
                                                (_%optimize-e419248%_
                                                 _%$%g422443422636%_))))
                                         (cons '%#letrec-values
                                               (cons (cons (cons (cons _%$%g422445422638%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '())
                         (cons (cons '%#lambda
                                     (cons (let ((__tmp429848
                                                  (lambda (_%$%g422681422684%_
                                                           _%$%g422682422686%_)
                                                    (cons _%$%g422681422684%_
                                                          _%$%g422682422686%_))))
                                             (##fast-call
                                              foldr__0
                                              __tmp429848
                                              '()
                                              _%$%g422444422637%_))
                                           (cons _%expr422680%_ '())))
                               '()))
                   (let ((__tmp429849
                          (lambda (_%$%g422688422691%_ _%$%g422689422693%_)
                            (cons _%$%g422688422691%_ _%$%g422689422693%_))))
                     (##fast-call
                      foldr__0
                      __tmp429849
                      '()
                      _%$%g422442422635%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%$%g422441422634%_
                                                           '())))))))
                                (declare (not safe))
                                (_%do-splice!419247%_ __tmp429847))))
                           (_%__kont427742427743%_ (lambda () _%expr422318%_)))
                       (let* ((_%__match427929427930%_
                               (lambda (_%$%e422446422510%_
                                        _%$%hd422447422513%_
                                        _%$%tl422448422515%_
                                        _%$%e422449422518%_
                                        _%$%hd422450422521%_
                                        _%$%tl422451422523%_
                                        _%$%e422452422526%_
                                        _%$%hd422453422529%_
                                        _%$%tl422454422531%_
                                        _%$%e422455422534%_
                                        _%$%hd422456422537%_
                                        _%$%tl422457422539%_
                                        _%$%e422458422542%_
                                        _%$%hd422459422545%_
                                        _%$%tl422460422547%_
                                        _%$%e422461422550%_
                                        _%$%hd422462422553%_
                                        _%$%tl422463422555%_
                                        _%$%e422464422558%_
                                        _%$%hd422465422561%_
                                        _%$%tl422466422563%_
                                        _%$%e422467422566%_
                                        _%$%hd422468422569%_
                                        _%$%tl422469422571%_
                                        _%__splice427738427739%_
                                        _%$%target422470422574%_
                                        _%$%tl422472422576%_)
                                 (letrec ((_%$%loop422473422579%_
                                           (lambda (_%$%hd422471422582%_
                                                    _%$%id422477422584%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd422471422582%_))
                                                 (let ((_%$%e422474422586%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd422471422582%_))))
                                                   (let ((_%$%lp-tl422476422591%_
                                                          (##cdr _%$%e422474422586%_))
                                                         (_%$%lp-hd422475422589%_
                                                          (##car _%$%e422474422586%_)))
                                                     (let ((__tmp429850
                                                            (cons _%$%lp-hd422475422589%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%id422477422584%_)))
               (declare (not safe))
               (_%$%loop422473422579%_ _%$%lp-tl422476422591%_ __tmp429850))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%id422478422594%_
                                                        (reverse _%$%id422477422584%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl422469422571%_))
                                                       (let ((_%$%e422479422596%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl422469422571%_))))
                 (let ((_%$%tl422481422601%_ (##cdr _%$%e422479422596%_))
                       (_%$%hd422480422599%_ (##car _%$%e422479422596%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl422481422601%_))
                       (if (let ()
                             (##fast-call gx#stx-null? _%$%tl422463422555%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair/null?
                                  _%$%tl422454422531%_))
                               (let ((_%__splice427740427741%_
                                      (let ()
                                        (##fast-call
                                         gx#syntax-split-splice->vector
                                         _%$%tl422454422531%_
                                         '0))))
                                 (let ((_%$%tl422484422606%_
                                        (##vector-ref
                                         _%__splice427740427741%_
                                         '1))
                                       (_%$%target422482422604%_
                                        (##vector-ref
                                         _%__splice427740427741%_
                                         '0)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-null?
                                          _%$%tl422484422606%_))
                                       (letrec ((_%$%loop422485422609%_
                                                 (lambda (_%$%hd422483422612%_
                                                          _%$%bind422489422614%_)
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%hd422483422612%_))
                                                       (let ((_%$%e422486422616%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%hd422483422612%_))))
                 (let ((_%$%lp-tl422488422621%_ (##cdr _%$%e422486422616%_))
                       (_%$%lp-hd422487422619%_ (##car _%$%e422486422616%_)))
                   (let ((__tmp429851
                          (cons _%$%lp-hd422487422619%_
                                _%$%bind422489422614%_)))
                     (declare (not safe))
                     (_%$%loop422485422609%_
                      _%$%lp-tl422488422621%_
                      __tmp429851))))
               (let ((_%$%bind422490422624%_ (reverse _%$%bind422489422614%_)))
                 (if (let () (##fast-call gx#stx-pair? _%$%tl422451422523%_))
                     (let ((_%$%e422491422626%_
                            (let ()
                              (##fast-call gx#stx-e _%$%tl422451422523%_))))
                       (let ((_%$%tl422493422631%_ (##cdr _%$%e422491422626%_))
                             (_%$%hd422492422629%_
                              (##car _%$%e422491422626%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl422493422631%_))
                             (_%__kont427736427737%_
                              _%$%hd422492422629%_
                              _%$%bind422490422624%_
                              _%$%hd422480422599%_
                              _%$%id422478422594%_
                              _%$%hd422459422545%_)
                             (_%__kont427742427743%_))))
                     (_%__kont427742427743%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (let ()
                                           (declare (not safe))
                                           (_%$%loop422485422609%_
                                            _%$%target422482422604%_
                                            '())))
                                       (_%__kont427742427743%_))))
                               (_%__kont427742427743%_))
                           (_%__kont427742427743%_))
                       (_%__kont427742427743%_))))
               (_%__kont427742427743%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop422473422579%_
                                      _%$%target422470422574%_
                                      '())))))
                              (_%__match427871427872%_
                               (lambda (_%$%e422446422510%_
                                        _%$%hd422447422513%_
                                        _%$%tl422448422515%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#letrec-values
                                        _%$%hd422447422513%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl422448422515%_))
                                         (let ((_%$%e422449422518%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl422448422515%_))))
                                           (let ((_%$%tl422451422523%_
                                                  (##cdr _%$%e422449422518%_))
                                                 (_%$%hd422450422521%_
                                                  (##car _%$%e422449422518%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd422450422521%_))
                                                 (let ((_%$%e422452422526%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd422450422521%_))))
                                                   (let ((_%$%tl422454422531%_
                                                          (##cdr _%$%e422452422526%_))
                                                         (_%$%hd422453422529%_
                                                          (##car _%$%e422452422526%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd422453422529%_))
                                                         (let ((_%$%e422455422534%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd422453422529%_))))
                   (let ((_%$%tl422457422539%_ (##cdr _%$%e422455422534%_))
                         (_%$%hd422456422537%_ (##car _%$%e422455422534%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%hd422456422537%_))
                         (let ((_%$%e422458422542%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%hd422456422537%_))))
                           (let ((_%$%tl422460422547%_
                                  (##cdr _%$%e422458422542%_))
                                 (_%$%hd422459422545%_
                                  (##car _%$%e422458422542%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl422460422547%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl422457422539%_))
                                     (let ((_%$%e422461422550%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl422457422539%_))))
                                       (let ((_%$%tl422463422555%_
                                              (##cdr _%$%e422461422550%_))
                                             (_%$%hd422462422553%_
                                              (##car _%$%e422461422550%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd422462422553%_))
                                             (let ((_%$%e422464422558%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd422462422553%_))))
                                               (let ((_%$%tl422466422563%_
                                                      (##cdr _%$%e422464422558%_))
                                                     (_%$%hd422465422561%_
                                                      (##car _%$%e422464422558%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#identifier?
                                                        _%$%hd422465422561%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-eq?
                                                            '%#lambda
                                                            _%$%hd422465422561%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl422466422563%_))
                                                             (let ((_%$%e422467422566%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl422466422563%_))))
                       (let ((_%$%tl422469422571%_ (##cdr _%$%e422467422566%_))
                             (_%$%hd422468422569%_
                              (##car _%$%e422467422566%_)))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair/null?
                                _%$%hd422468422569%_))
                             (let ((_%__splice427738427739%_
                                    (let ()
                                      (##fast-call
                                       gx#syntax-split-splice->vector
                                       _%$%hd422468422569%_
                                       '0))))
                               (let ((_%$%tl422472422576%_
                                      (##vector-ref
                                       _%__splice427738427739%_
                                       '1))
                                     (_%$%target422470422574%_
                                      (##vector-ref
                                       _%__splice427738427739%_
                                       '0)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl422472422576%_))
                                     (_%__match427929427930%_
                                      _%$%e422446422510%_
                                      _%$%hd422447422513%_
                                      _%$%tl422448422515%_
                                      _%$%e422449422518%_
                                      _%$%hd422450422521%_
                                      _%$%tl422451422523%_
                                      _%$%e422452422526%_
                                      _%$%hd422453422529%_
                                      _%$%tl422454422531%_
                                      _%$%e422455422534%_
                                      _%$%hd422456422537%_
                                      _%$%tl422457422539%_
                                      _%$%e422458422542%_
                                      _%$%hd422459422545%_
                                      _%$%tl422460422547%_
                                      _%$%e422461422550%_
                                      _%$%hd422462422553%_
                                      _%$%tl422463422555%_
                                      _%$%e422464422558%_
                                      _%$%hd422465422561%_
                                      _%$%tl422466422563%_
                                      _%$%e422467422566%_
                                      _%$%hd422468422569%_
                                      _%$%tl422469422571%_
                                      _%__splice427738427739%_
                                      _%$%target422470422574%_
                                      _%$%tl422472422576%_)
                                     (_%__kont427742427743%_))))
                             (_%__kont427742427743%_))))
                     (_%__kont427742427743%_))
                 (_%__kont427742427743%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont427742427743%_))))
                                             (_%__kont427742427743%_))))
                                     (_%__kont427742427743%_))
                                 (_%__kont427742427743%_))))
                         (_%__kont427742427743%_))))
                 (_%__kont427742427743%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont427742427743%_))))
                                         (_%__kont427742427743%_))
                                     (_%__kont427742427743%_))))
                              (_%__match427863427864%_
                               (lambda (_%$%e422412422701%_
                                        _%$%hd422413422704%_
                                        _%$%tl422414422706%_
                                        _%$%e422415422709%_
                                        _%$%hd422416422712%_
                                        _%$%tl422417422714%_
                                        _%__splice427734427735%_
                                        _%$%target422418422717%_
                                        _%$%tl422420422719%_)
                                 (letrec ((_%$%loop422421422722%_
                                           (lambda (_%$%hd422419422725%_
                                                    _%$%expr422425422727%_
                                                    _%$%id422426422728%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd422419422725%_))
                                                 (let ((_%$%e422422422730%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd422419422725%_))))
                                                   (let ((_%$%lp-tl422424422735%_
                                                          (##cdr _%$%e422422422730%_))
                                                         (_%$%lp-hd422423422733%_
                                                          (##car _%$%e422422422730%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%lp-hd422423422733%_))
                                                         (let ((_%$%e422429422738%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%lp-hd422423422733%_))))
                   (let ((_%$%tl422431422743%_ (##cdr _%$%e422429422738%_))
                         (_%$%hd422430422741%_ (##car _%$%e422429422738%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%hd422430422741%_))
                         (let ((_%$%e422432422746%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%hd422430422741%_))))
                           (let ((_%$%tl422434422751%_
                                  (##cdr _%$%e422432422746%_))
                                 (_%$%hd422433422749%_
                                  (##car _%$%e422432422746%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl422434422751%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl422431422743%_))
                                     (let ((_%$%e422435422754%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl422431422743%_))))
                                       (let ((_%$%tl422437422759%_
                                              (##cdr _%$%e422435422754%_))
                                             (_%$%hd422436422757%_
                                              (##car _%$%e422435422754%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl422437422759%_))
                                             (let ((__tmp429853
                                                    (cons _%$%hd422436422757%_
                                                          _%$%expr422425422727%_))
                                                   (__tmp429852
                                                    (cons _%$%hd422433422749%_
                                                          _%$%id422426422728%_)))
                                               (declare (not safe))
                                               (_%$%loop422421422722%_
                                                _%$%lp-tl422424422735%_
                                                __tmp429853
                                                __tmp429852))
                                             (_%__kont427742427743%_))))
                                     (_%__kont427742427743%_))
                                 (_%__kont427742427743%_))))
                         (_%__kont427742427743%_))))
                 (_%__kont427742427743%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%id422428422763%_
                                                        (reverse _%$%id422426422728%_))
                                                       (_%$%expr422427422762%_
                                                        (reverse _%$%expr422425422727%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl422417422714%_))
                                                       (let ((_%$%e422438422765%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl422417422714%_))))
                 (let ((_%$%tl422440422770%_ (##cdr _%$%e422438422765%_))
                       (_%$%hd422439422768%_ (##car _%$%e422438422765%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl422440422770%_))
                       (_%__kont427732427733%_
                        _%$%hd422439422768%_
                        _%$%expr422427422762%_
                        _%$%id422428422763%_)
                       (_%__kont427742427743%_))))
               (_%__kont427742427743%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop422421422722%_
                                      _%$%target422418422717%_
                                      '()
                                      '())))))
                              (_%__match427839427840%_
                               (lambda (_%$%e422374422813%_
                                        _%$%hd422375422816%_
                                        _%$%tl422376422818%_
                                        _%$%e422377422821%_
                                        _%$%hd422378422824%_
                                        _%$%tl422379422826%_
                                        _%__splice427730427731%_
                                        _%$%target422380422829%_
                                        _%$%tl422382422831%_)
                                 (letrec ((_%$%loop422383422834%_
                                           (lambda (_%$%hd422381422837%_
                                                    _%$%xid422387422839%_
                                                    _%$%id422388422840%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd422381422837%_))
                                                 (let ((_%$%e422384422842%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd422381422837%_))))
                                                   (let ((_%$%lp-tl422386422847%_
                                                          (##cdr _%$%e422384422842%_))
                                                         (_%$%lp-hd422385422845%_
                                                          (##car _%$%e422384422842%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%lp-hd422385422845%_))
                                                         (let ((_%$%e422391422850%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%lp-hd422385422845%_))))
                   (let ((_%$%tl422393422855%_ (##cdr _%$%e422391422850%_))
                         (_%$%hd422392422853%_ (##car _%$%e422391422850%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%hd422392422853%_))
                         (let ((_%$%e422394422858%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%hd422392422853%_))))
                           (let ((_%$%tl422396422863%_
                                  (##cdr _%$%e422394422858%_))
                                 (_%$%hd422395422861%_
                                  (##car _%$%e422394422858%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl422396422863%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl422393422855%_))
                                     (let ((_%$%e422397422866%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl422393422855%_))))
                                       (let ((_%$%tl422399422871%_
                                              (##cdr _%$%e422397422866%_))
                                             (_%$%hd422398422869%_
                                              (##car _%$%e422397422866%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd422398422869%_))
                                             (let ((_%$%e422400422874%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd422398422869%_))))
                                               (let ((_%$%tl422402422879%_
                                                      (##cdr _%$%e422400422874%_))
                                                     (_%$%hd422401422877%_
                                                      (##car _%$%e422400422874%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#identifier?
                                                        _%$%hd422401422877%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-eq?
                                                            '%#ref
                                                            _%$%hd422401422877%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl422402422879%_))
                                                             (let ((_%$%e422403422882%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl422402422879%_))))
                       (let ((_%$%tl422405422887%_ (##cdr _%$%e422403422882%_))
                             (_%$%hd422404422885%_
                              (##car _%$%e422403422882%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl422405422887%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl422399422871%_))
                                 (let ((__tmp429855
                                        (cons _%$%hd422404422885%_
                                              _%$%xid422387422839%_))
                                       (__tmp429854
                                        (cons _%$%hd422395422861%_
                                              _%$%id422388422840%_)))
                                   (declare (not safe))
                                   (_%$%loop422383422834%_
                                    _%$%lp-tl422386422847%_
                                    __tmp429855
                                    __tmp429854))
                                 (_%__match427863427864%_
                                  _%$%e422374422813%_
                                  _%$%hd422375422816%_
                                  _%$%tl422376422818%_
                                  _%$%e422377422821%_
                                  _%$%hd422378422824%_
                                  _%$%tl422379422826%_
                                  _%__splice427730427731%_
                                  _%$%target422380422829%_
                                  _%$%tl422382422831%_))
                             (_%__match427863427864%_
                              _%$%e422374422813%_
                              _%$%hd422375422816%_
                              _%$%tl422376422818%_
                              _%$%e422377422821%_
                              _%$%hd422378422824%_
                              _%$%tl422379422826%_
                              _%__splice427730427731%_
                              _%$%target422380422829%_
                              _%$%tl422382422831%_))))
                     (_%__match427863427864%_
                      _%$%e422374422813%_
                      _%$%hd422375422816%_
                      _%$%tl422376422818%_
                      _%$%e422377422821%_
                      _%$%hd422378422824%_
                      _%$%tl422379422826%_
                      _%__splice427730427731%_
                      _%$%target422380422829%_
                      _%$%tl422382422831%_))
                 (_%__match427863427864%_
                  _%$%e422374422813%_
                  _%$%hd422375422816%_
                  _%$%tl422376422818%_
                  _%$%e422377422821%_
                  _%$%hd422378422824%_
                  _%$%tl422379422826%_
                  _%__splice427730427731%_
                  _%$%target422380422829%_
                  _%$%tl422382422831%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match427863427864%_
                                                      _%$%e422374422813%_
                                                      _%$%hd422375422816%_
                                                      _%$%tl422376422818%_
                                                      _%$%e422377422821%_
                                                      _%$%hd422378422824%_
                                                      _%$%tl422379422826%_
                                                      _%__splice427730427731%_
                                                      _%$%target422380422829%_
                                                      _%$%tl422382422831%_))))
                                             (_%__match427863427864%_
                                              _%$%e422374422813%_
                                              _%$%hd422375422816%_
                                              _%$%tl422376422818%_
                                              _%$%e422377422821%_
                                              _%$%hd422378422824%_
                                              _%$%tl422379422826%_
                                              _%__splice427730427731%_
                                              _%$%target422380422829%_
                                              _%$%tl422382422831%_))))
                                     (_%__match427863427864%_
                                      _%$%e422374422813%_
                                      _%$%hd422375422816%_
                                      _%$%tl422376422818%_
                                      _%$%e422377422821%_
                                      _%$%hd422378422824%_
                                      _%$%tl422379422826%_
                                      _%__splice427730427731%_
                                      _%$%target422380422829%_
                                      _%$%tl422382422831%_))
                                 (_%__match427863427864%_
                                  _%$%e422374422813%_
                                  _%$%hd422375422816%_
                                  _%$%tl422376422818%_
                                  _%$%e422377422821%_
                                  _%$%hd422378422824%_
                                  _%$%tl422379422826%_
                                  _%__splice427730427731%_
                                  _%$%target422380422829%_
                                  _%$%tl422382422831%_))))
                         (_%__match427863427864%_
                          _%$%e422374422813%_
                          _%$%hd422375422816%_
                          _%$%tl422376422818%_
                          _%$%e422377422821%_
                          _%$%hd422378422824%_
                          _%$%tl422379422826%_
                          _%__splice427730427731%_
                          _%$%target422380422829%_
                          _%$%tl422382422831%_))))
                 (_%__match427863427864%_
                  _%$%e422374422813%_
                  _%$%hd422375422816%_
                  _%$%tl422376422818%_
                  _%$%e422377422821%_
                  _%$%hd422378422824%_
                  _%$%tl422379422826%_
                  _%__splice427730427731%_
                  _%$%target422380422829%_
                  _%$%tl422382422831%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%id422390422891%_
                                                        (reverse _%$%id422388422840%_))
                                                       (_%$%xid422389422890%_
                                                        (reverse _%$%xid422387422839%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl422379422826%_))
                                                       (let ((_%$%e422406422893%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl422379422826%_))))
                 (let ((_%$%tl422408422898%_ (##cdr _%$%e422406422893%_))
                       (_%$%hd422407422896%_ (##car _%$%e422406422893%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl422408422898%_))
                       (_%__kont427728427729%_
                        _%$%hd422407422896%_
                        _%$%xid422389422890%_
                        _%$%id422390422891%_)
                       (_%__match427863427864%_
                        _%$%e422374422813%_
                        _%$%hd422375422816%_
                        _%$%tl422376422818%_
                        _%$%e422377422821%_
                        _%$%hd422378422824%_
                        _%$%tl422379422826%_
                        _%__splice427730427731%_
                        _%$%target422380422829%_
                        _%$%tl422382422831%_))))
               (_%__match427863427864%_
                _%$%e422374422813%_
                _%$%hd422375422816%_
                _%$%tl422376422818%_
                _%$%e422377422821%_
                _%$%hd422378422824%_
                _%$%tl422379422826%_
                _%__splice427730427731%_
                _%$%target422380422829%_
                _%$%tl422382422831%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop422383422834%_
                                      _%$%target422380422829%_
                                      '()
                                      '())))))
                              (_%__match427823427824%_
                               (lambda (_%$%e422374422813%_
                                        _%$%hd422375422816%_
                                        _%$%tl422376422818%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#let-values
                                        _%$%hd422375422816%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl422376422818%_))
                                         (let ((_%$%e422377422821%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl422376422818%_))))
                                           (let ((_%$%tl422379422826%_
                                                  (##cdr _%$%e422377422821%_))
                                                 (_%$%hd422378422824%_
                                                  (##car _%$%e422377422821%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair/null?
                                                    _%$%hd422378422824%_))
                                                 (let ((_%__splice427730427731%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#syntax-split-splice->vector
                                                           _%$%hd422378422824%_
                                                           '0))))
                                                   (let ((_%$%tl422382422831%_
                                                          (##vector-ref
                                                           _%__splice427730427731%_
                                                           '1))
                                                         (_%$%target422380422829%_
                                                          (##vector-ref
                                                           _%__splice427730427731%_
                                                           '0)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl422382422831%_))
                                                         (_%__match427839427840%_
                                                          _%$%e422374422813%_
                                                          _%$%hd422375422816%_
                                                          _%$%tl422376422818%_
                                                          _%$%e422377422821%_
                                                          _%$%hd422378422824%_
                                                          _%$%tl422379422826%_
                                                          _%__splice427730427731%_
                                                          _%$%target422380422829%_
                                                          _%$%tl422382422831%_)
                                                         (_%__kont427742427743%_))))
                                                 (_%__kont427742427743%_))))
                                         (_%__kont427742427743%_))
                                     (_%__match427871427872%_
                                      _%$%e422374422813%_
                                      _%$%hd422375422816%_
                                      _%$%tl422376422818%_))))
                              (_%__match427815427816%_
                               (lambda (_%$%e422344422939%_
                                        _%$%hd422345422942%_
                                        _%$%tl422346422944%_
                                        _%$%e422347422947%_
                                        _%$%hd422348422950%_
                                        _%$%tl422349422952%_
                                        _%$%e422350422955%_
                                        _%$%hd422351422958%_
                                        _%$%tl422352422960%_
                                        _%$%e422353422963%_
                                        _%$%hd422354422966%_
                                        _%$%tl422355422968%_
                                        _%__splice427726427727%_
                                        _%$%target422356422971%_
                                        _%$%tl422358422973%_)
                                 (letrec ((_%$%loop422359422976%_
                                           (lambda (_%$%hd422357422979%_
                                                    _%$%id422363422981%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd422357422979%_))
                                                 (let ((_%$%e422360422983%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd422357422979%_))))
                                                   (let ((_%$%lp-tl422362422988%_
                                                          (##cdr _%$%e422360422983%_))
                                                         (_%$%lp-hd422361422986%_
                                                          (##car _%$%e422360422983%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%lp-hd422361422986%_))
                                                         (let ((_%$%e422365422991%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%lp-hd422361422986%_))))
                   (let ((_%$%tl422367422996%_ (##cdr _%$%e422365422991%_))
                         (_%$%hd422366422994%_ (##car _%$%e422365422991%_)))
                     (if (let ()
                           (##fast-call gx#identifier? _%$%hd422366422994%_))
                         (if (let ()
                               (##fast-call
                                gx#stx-eq?
                                '%#ref
                                _%$%hd422366422994%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl422367422996%_))
                                 (let ((_%$%e422368422999%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl422367422996%_))))
                                   (let ((_%$%tl422370423004%_
                                          (##cdr _%$%e422368422999%_))
                                         (_%$%hd422369423002%_
                                          (##car _%$%e422368422999%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl422370423004%_))
                                         (let ((__tmp429856
                                                (cons _%$%hd422369423002%_
                                                      _%$%id422363422981%_)))
                                           (declare (not safe))
                                           (_%$%loop422359422976%_
                                            _%$%lp-tl422362422988%_
                                            __tmp429856))
                                         (_%__kont427742427743%_))))
                                 (_%__kont427742427743%_))
                             (_%__kont427742427743%_))
                         (_%__kont427742427743%_))))
                 (_%__kont427742427743%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%id422364423007%_
                                                        (reverse _%$%id422363422981%_)))
                                                   (_%__kont427724427725%_
                                                    _%$%id422364423007%_
                                                    _%$%hd422354422966%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop422359422976%_
                                      _%$%target422356422971%_
                                      '())))))
                              (_%__match427781427782%_
                               (lambda (_%$%e422344422939%_
                                        _%$%hd422345422942%_
                                        _%$%tl422346422944%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#call
                                        _%$%hd422345422942%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl422346422944%_))
                                         (let ((_%$%e422347422947%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl422346422944%_))))
                                           (let ((_%$%tl422349422952%_
                                                  (##cdr _%$%e422347422947%_))
                                                 (_%$%hd422348422950%_
                                                  (##car _%$%e422347422947%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd422348422950%_))
                                                 (let ((_%$%e422350422955%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd422348422950%_))))
                                                   (let ((_%$%tl422352422960%_
                                                          (##cdr _%$%e422350422955%_))
                                                         (_%$%hd422351422958%_
                                                          (##car _%$%e422350422955%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#identifier?
                                                            _%$%hd422351422958%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-eq?
                                                                '%#ref
                                                                _%$%hd422351422958%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl422352422960%_))
                         (let ((_%$%e422353422963%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl422352422960%_))))
                           (let ((_%$%tl422355422968%_
                                  (##cdr _%$%e422353422963%_))
                                 (_%$%hd422354422966%_
                                  (##car _%$%e422353422963%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl422355422968%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair/null?
                                        _%$%tl422349422952%_))
                                     (let ((_%__splice427726427727%_
                                            (let ()
                                              (##fast-call
                                               gx#syntax-split-splice->vector
                                               _%$%tl422349422952%_
                                               '0))))
                                       (let ((_%$%tl422358422973%_
                                              (##vector-ref
                                               _%__splice427726427727%_
                                               '1))
                                             (_%$%target422356422971%_
                                              (##vector-ref
                                               _%__splice427726427727%_
                                               '0)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl422358422973%_))
                                             (_%__match427815427816%_
                                              _%$%e422344422939%_
                                              _%$%hd422345422942%_
                                              _%$%tl422346422944%_
                                              _%$%e422347422947%_
                                              _%$%hd422348422950%_
                                              _%$%tl422349422952%_
                                              _%$%e422350422955%_
                                              _%$%hd422351422958%_
                                              _%$%tl422352422960%_
                                              _%$%e422353422963%_
                                              _%$%hd422354422966%_
                                              _%$%tl422355422968%_
                                              _%__splice427726427727%_
                                              _%$%target422356422971%_
                                              _%$%tl422358422973%_)
                                             (_%__kont427742427743%_))))
                                     (_%__kont427742427743%_))
                                 (_%__kont427742427743%_))))
                         (_%__kont427742427743%_))
                     (_%__kont427742427743%_))
                 (_%__kont427742427743%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont427742427743%_))))
                                         (_%__kont427742427743%_))
                                     (_%__match427823427824%_
                                      _%$%e422344422939%_
                                      _%$%hd422345422942%_
                                      _%$%tl422346422944%_)))))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair?
                                _%__stx427720427721%_))
                             (let ((_%$%e422330423048%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%__stx427720427721%_))))
                               (let ((_%$%tl422332423053%_
                                      (##cdr _%$%e422330423048%_))
                                     (_%$%hd422331423051%_
                                      (##car _%$%e422330423048%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd422331423051%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#if
                                            _%$%hd422331423051%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl422332423053%_))
                                             (let ((_%$%e422333423056%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl422332423053%_))))
                                               (let ((_%$%tl422335423061%_
                                                      (##cdr _%$%e422333423056%_))
                                                     (_%$%hd422334423059%_
                                                      (##car _%$%e422333423056%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl422335423061%_))
                                                     (let ((_%$%e422336423064%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl422335423061%_))))
                                                       (let ((_%$%tl422338423069%_
                                                              (##cdr _%$%e422336423064%_))
                                                             (_%$%hd422337423067%_
                                                              (##car _%$%e422336423064%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl422338423069%_))
                                                             (let ((_%$%e422339423072%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl422338423069%_))))
                       (let ((_%$%tl422341423077%_ (##cdr _%$%e422339423072%_))
                             (_%$%hd422340423075%_
                              (##car _%$%e422339423072%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl422341423077%_))
                             (_%__kont427722427723%_
                              _%$%hd422340423075%_
                              _%$%hd422337423067%_
                              _%$%hd422334423059%_)
                             (_%__kont427742427743%_))))
                     (_%__kont427742427743%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont427742427743%_))))
                                             (_%__kont427742427743%_))
                                         (_%__match427781427782%_
                                          _%$%e422330423048%_
                                          _%$%hd422331423051%_
                                          _%$%tl422332423053%_))
                                     (_%__kont427742427743%_))))
                             (_%__kont427742427743%_)))))))
                (_%optimize-t__426665426666%_
                 (lambda (_%expr422301%_ _%test422302%_ _%continue422303%_)
                   (let ((__tmp429858 (cons (cons _%test422302%_ '#t) '()))
                         (__tmp429857
                          (lambda () (_%continue422303%_ _%expr422301%_))))
                     (declare (not safe))
                     (_%do-assert419237%_ __tmp429858 __tmp429857))))
                (_%optimize-t__0__426667426668%_
                 (lambda (_%expr422309%_ _%test422310%_)
                   (let ((_%continue422312%_ _%optimize-e419248%_))
                     (declare (not safe))
                     (_%optimize-t__426665426666%_
                      _%expr422309%_
                      _%test422310%_
                      _%continue422312%_))))
                (_%optimize-t419249%_
                 (lambda (_g429859_
                          _g429860_
                          #!optional
                          (_g429861_ '#!missing-argument))
                   (cond ((##eq? _g429861_ '#!missing-argument)
                          ((lambda (_%expr422309%_ _%test422310%_)
                             (let ()
                               (declare (not safe))
                               (_%optimize-t__0__426667426668%_
                                _%expr422309%_
                                _%test422310%_)))
                           _g429859_
                           _g429860_))
                         (else
                          ((lambda (_%expr422314%_
                                    _%test422315%_
                                    _%continue422316%_)
                             (let ()
                               (declare (not safe))
                               (_%optimize-t__426665426666%_
                                _%expr422314%_
                                _%test422315%_
                                _%continue422316%_)))
                           _g429859_
                           _g429860_
                           _g429861_)))))
                (_%optimize-f__426669426670%_
                 (lambda (_%expr421399%_ _%test421400%_)
                   (let ((__tmp429879
                          (if _%test421400%_
                              (cons (cons _%test421400%_ '#f) '())
                              '()))
                         (__tmp429862
                          (lambda ()
                            (let* ((_%__stx427970427971%_ _%expr421399%_)
                                   (_%$%g421408421581%_
                                    (lambda ()
                                      (let ()
                                        (declare (not safe))
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%__stx427970427971%_)))))
                              (let ((_%__kont427972427973%_
                                     (lambda (_%$%g421410422155%_
                                              _%$%g421411422156%_)
                                       (let ((_%$e422176%_
                                              (let ()
                                                (declare (not safe))
                                                (_%lookup-block419256%_
                                                 _%$%g421411422156%_))))
                                         (if _%$e422176%_
                                             (let ((_%block422179%_
                                                    _%$e422176%_))
                                               (if (let ()
                                                     (declare (not safe))
                                                     (_%nonlinear-block?419258%_
                                                      _%block422179%_))
                                                   _%expr421399%_
                                                   (let* ((_%inline422188%_
                                                           (let ((__tmp429863
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ((__tmp429864
                                 (lambda (_%$%g422180422183%_
                                          _%$%g422181422185%_)
                                   (cons _%$%g422180422183%_
                                         _%$%g422181422185%_))))
                            (##fast-call
                             foldr__0
                             __tmp429864
                             '()
                             _%$%g421410422155%_))))
                     (declare (not safe))
                     (_%inline-block419257%_ _%block422179%_ __tmp429863)))
                  (_%__stx427932427933%_ _%inline422188%_)
                  (_%$%g422191422212%_
                   (lambda ()
                     (let ()
                       (declare (not safe))
                       (gx#raise-syntax-error
                        '#f
                        '"Bad syntax; invalid match target"
                        _%__stx427932427933%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ((_%__kont427934427935%_
                                                            (lambda (_%$%g422193422256%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g422194422257%_
                             _%$%g422195422258%_)
                      (let ((_%$e422280%_
                             (let ()
                               (declare (not safe))
                               (_%assert-e419251%_ _%$%g422195422258%_))))
                        (if (eq? '#t _%$e422280%_)
                            (if _%prefix-only?419234%_
                                (let ()
                                  (declare (not safe))
                                  (_%optimize-f__0__426671426672%_
                                   _%$%g422194422257%_))
                                (let ()
                                  (declare (not safe))
                                  (_%optimize-e419248%_ _%$%g422194422257%_)))
                            (if (eq? '#f _%$e422280%_)
                                (let ()
                                  (declare (not safe))
                                  (_%optimize-f__0__426671426672%_
                                   _%$%g422193422256%_))
                                _%expr421399%_)))))
                   (_%__kont427936427937%_
                    (lambda ()
                      (let ()
                        (declare (not safe))
                        (_%optimize-f__0__426671426672%_ _%inline422188%_)))))
               (if (let () (##fast-call gx#stx-pair? _%__stx427932427933%_))
                   (let ((_%$%e422196422224%_
                          (let ()
                            (##fast-call gx#stx-e _%__stx427932427933%_))))
                     (let ((_%$%tl422198422229%_ (##cdr _%$%e422196422224%_))
                           (_%$%hd422197422227%_ (##car _%$%e422196422224%_)))
                       (if (let ()
                             (##fast-call gx#identifier? _%$%hd422197422227%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-eq?
                                  '%#if
                                  _%$%hd422197422227%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%tl422198422229%_))
                                   (let ((_%$%e422199422232%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%tl422198422229%_))))
                                     (let ((_%$%tl422201422237%_
                                            (##cdr _%$%e422199422232%_))
                                           (_%$%hd422200422235%_
                                            (##car _%$%e422199422232%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%tl422201422237%_))
                                           (let ((_%$%e422202422240%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%tl422201422237%_))))
                                             (let ((_%$%tl422204422245%_
                                                    (##cdr _%$%e422202422240%_))
                                                   (_%$%hd422203422243%_
                                                    (##car _%$%e422202422240%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl422204422245%_))
                                                   (let ((_%$%e422205422248%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl422204422245%_))))
                                                     (let ((_%$%tl422207422253%_
                                                            (##cdr _%$%e422205422248%_))
                                                           (_%$%hd422206422251%_
                                                            (##car _%$%e422205422248%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl422207422253%_))
                                                           (_%__kont427934427935%_
                                                            _%$%hd422206422251%_
                                                            _%$%hd422203422243%_
                                                            _%$%hd422200422235%_)
                                                           (_%__kont427936427937%_))))
                                                   (_%__kont427936427937%_))))
                                           (_%__kont427936427937%_))))
                                   (_%__kont427936427937%_))
                               (_%__kont427936427937%_))
                           (_%__kont427936427937%_))))
                   (_%__kont427936427937%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             _%expr421399%_))))
                                    (_%__kont427976427977%_
                                     (lambda (_%$%g421439422055%_
                                              _%$%g421440422056%_
                                              _%$%g421441422057%_)
                                       (let ((_%$e422074%_
                                              (let ()
                                                (declare (not safe))
                                                (_%assert-e419251%_
                                                 _%$%g421441422057%_))))
                                         (if (eq? '#t _%$e422074%_)
                                             (if _%prefix-only?419234%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%optimize-f__0__426671426672%_
                                                    _%$%g421440422056%_))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%optimize-e419248%_
                                                    _%$%g421440422056%_)))
                                             (if (eq? '#f _%$e422074%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%optimize-f__0__426671426672%_
                                                    _%$%g421439422055%_))
                                                 (let ((_%K422077%_
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%optimize-t__426665426666%_
                                                           _%$%g421440422056%_
                                                           _%$%g421441422057%_
                                                           _%optimize-f419250%_)))
                                                       (_%E422078%_
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%optimize-f__426669426670%_
                                                           _%$%g421439422055%_
                                                           _%$%g421441422057%_))))
                                                   (if (equal? (gxc#apply-generate-runtime-repr
                                                                _%K422077%_)
                                                               (gxc#apply-generate-runtime-repr
                                                                _%E422078%_))
                                                       _%K422077%_
                                                       (cons '%#if
                                                             (cons _%$%g421441422057%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%K422077%_ (cons _%E422078%_ '())))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (_%__kont427978427979%_
                                     (lambda (_%$%g421454421985%_
                                              _%$%g421455421986%_
                                              _%$%g421456421987%_)
                                       (let ((_%body422006%_
                                              (let ()
                                                (declare (not safe))
                                                (_%optimize-f__0__426671426672%_
                                                 _%$%g421454421985%_))))
                                         (cons '%#let-values
                                               (cons (begin
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#syntax-check-splice-targets
                                                          _%$%g421455421986%_
                                                          _%$%g421456421987%_))
                                                       (let ((__tmp429865
                                                              (lambda (_%$%g422007422011%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g422008422013%_
                               _%$%g422009422015%_)
                        (cons (cons (cons _%$%g422008422013%_ '())
                                    (cons (cons (let ()
                                                  (##fast-call
                                                   gx#datum->syntax__0
                                                   '#f
                                                   '%#ref))
                                                (cons _%$%g422007422011%_ '()))
                                          '()))
                              _%$%g422009422015%_))))
                 (##fast-call
                  foldr__1
                  __tmp429865
                  '()
                  _%$%g421455421986%_
                  _%$%g421456421987%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%body422006%_
                                                           '()))))))
                                    (_%__kont427982427983%_
                                     (lambda (_%$%g421492421857%_
                                              _%$%g421493421858%_
                                              _%$%g421494421859%_)
                                       (let ((__tmp429866
                                              (map cons
                                                   (let ((__tmp429867
                                                          (lambda (_%$%g421877421880%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g421878421882%_)
                    (cons _%$%g421877421880%_ _%$%g421878421882%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      foldr__0
                                                      __tmp429867
                                                      '()
                                                      _%$%g421494421859%_))
                                                   (let ((__tmp429868
                                                          (lambda (_%$%g421884421887%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g421885421889%_)
                    (cons _%$%g421884421887%_ _%$%g421885421889%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      foldr__0
                                                      __tmp429868
                                                      '()
                                                      _%$%g421493421858%_)))))
                                         (declare (not safe))
                                         (_%bind-e__426673426674%_
                                          __tmp429866
                                          _%$%g421492421857%_
                                          _%optimize-f419250%_))))
                                    (_%__kont427986427987%_
                                     (lambda (_%$%g421524421717%_
                                              _%$%g421525421718%_
                                              _%$%g421526421719%_
                                              _%$%g421527421720%_
                                              _%$%g421528421721%_)
                                       (let ((__tmp429869
                                              (lambda ()
                                                (let ((_%expr421764%_
                                                       (let ()
                                                         (declare (not safe))
                                                         (_%optimize-f__0__426671426672%_
                                                          _%$%g421526421719%_))))
                                                  (cons '%#letrec-values
                                                        (cons (cons (cons (cons _%$%g421528421721%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                        '())
                                  (cons (cons '%#lambda
                                              (cons (let ((__tmp429870
                                                           (lambda (_%$%g421765421768%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%g421766421770%_)
                     (cons _%$%g421765421768%_ _%$%g421766421770%_))))
              (##fast-call foldr__0 __tmp429870 '() _%$%g421527421720%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons _%expr421764%_ '())))
                                        '()))
                            (let ((__tmp429871
                                   (lambda (_%$%g421772421775%_
                                            _%$%g421773421777%_)
                                     (cons _%$%g421772421775%_
                                           _%$%g421773421777%_))))
                              (##fast-call
                               foldr__0
                               __tmp429871
                               '()
                               _%$%g421525421718%_)))
                      (cons _%$%g421524421717%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (declare (not safe))
                                         (_%do-splice!419247%_ __tmp429869))))
                                    (_%__kont427992427993%_
                                     (lambda () _%expr421399%_)))
                                (let* ((_%__match428179428180%_
                                        (lambda (_%$%e421529421593%_
                                                 _%$%hd421530421596%_
                                                 _%$%tl421531421598%_
                                                 _%$%e421532421601%_
                                                 _%$%hd421533421604%_
                                                 _%$%tl421534421606%_
                                                 _%$%e421535421609%_
                                                 _%$%hd421536421612%_
                                                 _%$%tl421537421614%_
                                                 _%$%e421538421617%_
                                                 _%$%hd421539421620%_
                                                 _%$%tl421540421622%_
                                                 _%$%e421541421625%_
                                                 _%$%hd421542421628%_
                                                 _%$%tl421543421630%_
                                                 _%$%e421544421633%_
                                                 _%$%hd421545421636%_
                                                 _%$%tl421546421638%_
                                                 _%$%e421547421641%_
                                                 _%$%hd421548421644%_
                                                 _%$%tl421549421646%_
                                                 _%$%e421550421649%_
                                                 _%$%hd421551421652%_
                                                 _%$%tl421552421654%_
                                                 _%__splice427988427989%_
                                                 _%$%target421553421657%_
                                                 _%$%tl421555421659%_)
                                          (letrec ((_%$%loop421556421662%_
                                                    (lambda (_%$%hd421554421665%_
                                                             _%$%id421560421667%_)
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd421554421665%_))
                                                          (let ((_%$%e421557421669%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd421554421665%_))))
                    (let ((_%$%lp-tl421559421674%_ (##cdr _%$%e421557421669%_))
                          (_%$%lp-hd421558421672%_
                           (##car _%$%e421557421669%_)))
                      (let ((__tmp429872
                             (cons _%$%lp-hd421558421672%_
                                   _%$%id421560421667%_)))
                        (declare (not safe))
                        (_%$%loop421556421662%_
                         _%$%lp-tl421559421674%_
                         __tmp429872))))
                  (let ((_%$%id421561421677%_ (reverse _%$%id421560421667%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl421552421654%_))
                        (let ((_%$%e421562421679%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl421552421654%_))))
                          (let ((_%$%tl421564421684%_
                                 (##cdr _%$%e421562421679%_))
                                (_%$%hd421563421682%_
                                 (##car _%$%e421562421679%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl421564421684%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl421546421638%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair/null?
                                           _%$%tl421537421614%_))
                                        (let ((_%__splice427990427991%_
                                               (let ()
                                                 (##fast-call
                                                  gx#syntax-split-splice->vector
                                                  _%$%tl421537421614%_
                                                  '0))))
                                          (let ((_%$%tl421567421689%_
                                                 (##vector-ref
                                                  _%__splice427990427991%_
                                                  '1))
                                                (_%$%target421565421687%_
                                                 (##vector-ref
                                                  _%__splice427990427991%_
                                                  '0)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl421567421689%_))
                                                (letrec ((_%$%loop421568421692%_
                                                          (lambda (_%$%hd421566421695%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%bind421572421697%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd421566421695%_))
                        (let ((_%$%e421569421699%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd421566421695%_))))
                          (let ((_%$%lp-tl421571421704%_
                                 (##cdr _%$%e421569421699%_))
                                (_%$%lp-hd421570421702%_
                                 (##car _%$%e421569421699%_)))
                            (let ((__tmp429873
                                   (cons _%$%lp-hd421570421702%_
                                         _%$%bind421572421697%_)))
                              (declare (not safe))
                              (_%$%loop421568421692%_
                               _%$%lp-tl421571421704%_
                               __tmp429873))))
                        (let ((_%$%bind421573421707%_
                               (reverse _%$%bind421572421697%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl421534421606%_))
                              (let ((_%$%e421574421709%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl421534421606%_))))
                                (let ((_%$%tl421576421714%_
                                       (##cdr _%$%e421574421709%_))
                                      (_%$%hd421575421712%_
                                       (##car _%$%e421574421709%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl421576421714%_))
                                      (_%__kont427986427987%_
                                       _%$%hd421575421712%_
                                       _%$%bind421573421707%_
                                       _%$%hd421563421682%_
                                       _%$%id421561421677%_
                                       _%$%hd421542421628%_)
                                      (_%__kont427992427993%_))))
                              (_%__kont427992427993%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop421568421692%_
                                                     _%$%target421565421687%_
                                                     '())))
                                                (_%__kont427992427993%_))))
                                        (_%__kont427992427993%_))
                                    (_%__kont427992427993%_))
                                (_%__kont427992427993%_))))
                        (_%__kont427992427993%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%loop421556421662%_
                                               _%$%target421553421657%_
                                               '())))))
                                       (_%__match428121428122%_
                                        (lambda (_%$%e421529421593%_
                                                 _%$%hd421530421596%_
                                                 _%$%tl421531421598%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#letrec-values
                                                 _%$%hd421530421596%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl421531421598%_))
                                                  (let ((_%$%e421532421601%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl421531421598%_))))
                                                    (let ((_%$%tl421534421606%_
                                                           (##cdr _%$%e421532421601%_))
                                                          (_%$%hd421533421604%_
                                                           (##car _%$%e421532421601%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd421533421604%_))
                                                          (let ((_%$%e421535421609%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd421533421604%_))))
                    (let ((_%$%tl421537421614%_ (##cdr _%$%e421535421609%_))
                          (_%$%hd421536421612%_ (##car _%$%e421535421609%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%hd421536421612%_))
                          (let ((_%$%e421538421617%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%hd421536421612%_))))
                            (let ((_%$%tl421540421622%_
                                   (##cdr _%$%e421538421617%_))
                                  (_%$%hd421539421620%_
                                   (##car _%$%e421538421617%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd421539421620%_))
                                  (let ((_%$%e421541421625%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd421539421620%_))))
                                    (let ((_%$%tl421543421630%_
                                           (##cdr _%$%e421541421625%_))
                                          (_%$%hd421542421628%_
                                           (##car _%$%e421541421625%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-null?
                                             _%$%tl421543421630%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl421540421622%_))
                                              (let ((_%$%e421544421633%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl421540421622%_))))
                                                (let ((_%$%tl421546421638%_
                                                       (##cdr _%$%e421544421633%_))
                                                      (_%$%hd421545421636%_
                                                       (##car _%$%e421544421633%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd421545421636%_))
                                                      (let ((_%$%e421547421641%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd421545421636%_))))
                                                        (let ((_%$%tl421549421646%_
                                                               (##cdr _%$%e421547421641%_))
                                                              (_%$%hd421548421644%_
                                                               (##car _%$%e421547421641%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#identifier?
                         _%$%hd421548421644%_))
                      (if (let ()
                            (##fast-call
                             gx#stx-eq?
                             '%#lambda
                             _%$%hd421548421644%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl421549421646%_))
                              (let ((_%$%e421550421649%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl421549421646%_))))
                                (let ((_%$%tl421552421654%_
                                       (##cdr _%$%e421550421649%_))
                                      (_%$%hd421551421652%_
                                       (##car _%$%e421550421649%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair/null?
                                         _%$%hd421551421652%_))
                                      (let ((_%__splice427988427989%_
                                             (let ()
                                               (##fast-call
                                                gx#syntax-split-splice->vector
                                                _%$%hd421551421652%_
                                                '0))))
                                        (let ((_%$%tl421555421659%_
                                               (##vector-ref
                                                _%__splice427988427989%_
                                                '1))
                                              (_%$%target421553421657%_
                                               (##vector-ref
                                                _%__splice427988427989%_
                                                '0)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl421555421659%_))
                                              (_%__match428179428180%_
                                               _%$%e421529421593%_
                                               _%$%hd421530421596%_
                                               _%$%tl421531421598%_
                                               _%$%e421532421601%_
                                               _%$%hd421533421604%_
                                               _%$%tl421534421606%_
                                               _%$%e421535421609%_
                                               _%$%hd421536421612%_
                                               _%$%tl421537421614%_
                                               _%$%e421538421617%_
                                               _%$%hd421539421620%_
                                               _%$%tl421540421622%_
                                               _%$%e421541421625%_
                                               _%$%hd421542421628%_
                                               _%$%tl421543421630%_
                                               _%$%e421544421633%_
                                               _%$%hd421545421636%_
                                               _%$%tl421546421638%_
                                               _%$%e421547421641%_
                                               _%$%hd421548421644%_
                                               _%$%tl421549421646%_
                                               _%$%e421550421649%_
                                               _%$%hd421551421652%_
                                               _%$%tl421552421654%_
                                               _%__splice427988427989%_
                                               _%$%target421553421657%_
                                               _%$%tl421555421659%_)
                                              (_%__kont427992427993%_))))
                                      (_%__kont427992427993%_))))
                              (_%__kont427992427993%_))
                          (_%__kont427992427993%_))
                      (_%__kont427992427993%_))))
              (_%__kont427992427993%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont427992427993%_))
                                          (_%__kont427992427993%_))))
                                  (_%__kont427992427993%_))))
                          (_%__kont427992427993%_))))
                  (_%__kont427992427993%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont427992427993%_))
                                              (_%__kont427992427993%_))))
                                       (_%__match428113428114%_
                                        (lambda (_%$%e421495421785%_
                                                 _%$%hd421496421788%_
                                                 _%$%tl421497421790%_
                                                 _%$%e421498421793%_
                                                 _%$%hd421499421796%_
                                                 _%$%tl421500421798%_
                                                 _%__splice427984427985%_
                                                 _%$%target421501421801%_
                                                 _%$%tl421503421803%_)
                                          (letrec ((_%$%loop421504421806%_
                                                    (lambda (_%$%hd421502421809%_
                                                             _%$%expr421508421811%_
                                                             _%$%id421509421812%_)
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd421502421809%_))
                                                          (let ((_%$%e421505421814%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd421502421809%_))))
                    (let ((_%$%lp-tl421507421819%_ (##cdr _%$%e421505421814%_))
                          (_%$%lp-hd421506421817%_
                           (##car _%$%e421505421814%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%lp-hd421506421817%_))
                          (let ((_%$%e421512421822%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%lp-hd421506421817%_))))
                            (let ((_%$%tl421514421827%_
                                   (##cdr _%$%e421512421822%_))
                                  (_%$%hd421513421825%_
                                   (##car _%$%e421512421822%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd421513421825%_))
                                  (let ((_%$%e421515421830%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd421513421825%_))))
                                    (let ((_%$%tl421517421835%_
                                           (##cdr _%$%e421515421830%_))
                                          (_%$%hd421516421833%_
                                           (##car _%$%e421515421830%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-null?
                                             _%$%tl421517421835%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl421514421827%_))
                                              (let ((_%$%e421518421838%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl421514421827%_))))
                                                (let ((_%$%tl421520421843%_
                                                       (##cdr _%$%e421518421838%_))
                                                      (_%$%hd421519421841%_
                                                       (##car _%$%e421518421838%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl421520421843%_))
                                                      (let ((__tmp429875
                                                             (cons _%$%hd421519421841%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%expr421508421811%_))
                    (__tmp429874
                     (cons _%$%hd421516421833%_ _%$%id421509421812%_)))
                (declare (not safe))
                (_%$%loop421504421806%_
                 _%$%lp-tl421507421819%_
                 __tmp429875
                 __tmp429874))
              (_%__kont427992427993%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont427992427993%_))
                                          (_%__kont427992427993%_))))
                                  (_%__kont427992427993%_))))
                          (_%__kont427992427993%_))))
                  (let ((_%$%id421511421847%_ (reverse _%$%id421509421812%_))
                        (_%$%expr421510421846%_
                         (reverse _%$%expr421508421811%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl421500421798%_))
                        (let ((_%$%e421521421849%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl421500421798%_))))
                          (let ((_%$%tl421523421854%_
                                 (##cdr _%$%e421521421849%_))
                                (_%$%hd421522421852%_
                                 (##car _%$%e421521421849%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl421523421854%_))
                                (_%__kont427982427983%_
                                 _%$%hd421522421852%_
                                 _%$%expr421510421846%_
                                 _%$%id421511421847%_)
                                (_%__kont427992427993%_))))
                        (_%__kont427992427993%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%loop421504421806%_
                                               _%$%target421501421801%_
                                               '()
                                               '())))))
                                       (_%__match428089428090%_
                                        (lambda (_%$%e421457421897%_
                                                 _%$%hd421458421900%_
                                                 _%$%tl421459421902%_
                                                 _%$%e421460421905%_
                                                 _%$%hd421461421908%_
                                                 _%$%tl421462421910%_
                                                 _%__splice427980427981%_
                                                 _%$%target421463421913%_
                                                 _%$%tl421465421915%_)
                                          (letrec ((_%$%loop421466421918%_
                                                    (lambda (_%$%hd421464421921%_
                                                             _%$%xid421470421923%_
                                                             _%$%id421471421924%_)
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd421464421921%_))
                                                          (let ((_%$%e421467421926%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd421464421921%_))))
                    (let ((_%$%lp-tl421469421931%_ (##cdr _%$%e421467421926%_))
                          (_%$%lp-hd421468421929%_
                           (##car _%$%e421467421926%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%lp-hd421468421929%_))
                          (let ((_%$%e421474421934%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%lp-hd421468421929%_))))
                            (let ((_%$%tl421476421939%_
                                   (##cdr _%$%e421474421934%_))
                                  (_%$%hd421475421937%_
                                   (##car _%$%e421474421934%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd421475421937%_))
                                  (let ((_%$%e421477421942%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd421475421937%_))))
                                    (let ((_%$%tl421479421947%_
                                           (##cdr _%$%e421477421942%_))
                                          (_%$%hd421478421945%_
                                           (##car _%$%e421477421942%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-null?
                                             _%$%tl421479421947%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl421476421939%_))
                                              (let ((_%$%e421480421950%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl421476421939%_))))
                                                (let ((_%$%tl421482421955%_
                                                       (##cdr _%$%e421480421950%_))
                                                      (_%$%hd421481421953%_
                                                       (##car _%$%e421480421950%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd421481421953%_))
                                                      (let ((_%$%e421483421958%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd421481421953%_))))
                                                        (let ((_%$%tl421485421963%_
                                                               (##cdr _%$%e421483421958%_))
                                                              (_%$%hd421484421961%_
                                                               (##car _%$%e421483421958%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#identifier?
                         _%$%hd421484421961%_))
                      (if (let ()
                            (##fast-call
                             gx#stx-eq?
                             '%#ref
                             _%$%hd421484421961%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl421485421963%_))
                              (let ((_%$%e421486421966%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl421485421963%_))))
                                (let ((_%$%tl421488421971%_
                                       (##cdr _%$%e421486421966%_))
                                      (_%$%hd421487421969%_
                                       (##car _%$%e421486421966%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl421488421971%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-null?
                                             _%$%tl421482421955%_))
                                          (let ((__tmp429877
                                                 (cons _%$%hd421487421969%_
                                                       _%$%xid421470421923%_))
                                                (__tmp429876
                                                 (cons _%$%hd421478421945%_
                                                       _%$%id421471421924%_)))
                                            (declare (not safe))
                                            (_%$%loop421466421918%_
                                             _%$%lp-tl421469421931%_
                                             __tmp429877
                                             __tmp429876))
                                          (_%__match428113428114%_
                                           _%$%e421457421897%_
                                           _%$%hd421458421900%_
                                           _%$%tl421459421902%_
                                           _%$%e421460421905%_
                                           _%$%hd421461421908%_
                                           _%$%tl421462421910%_
                                           _%__splice427980427981%_
                                           _%$%target421463421913%_
                                           _%$%tl421465421915%_))
                                      (_%__match428113428114%_
                                       _%$%e421457421897%_
                                       _%$%hd421458421900%_
                                       _%$%tl421459421902%_
                                       _%$%e421460421905%_
                                       _%$%hd421461421908%_
                                       _%$%tl421462421910%_
                                       _%__splice427980427981%_
                                       _%$%target421463421913%_
                                       _%$%tl421465421915%_))))
                              (_%__match428113428114%_
                               _%$%e421457421897%_
                               _%$%hd421458421900%_
                               _%$%tl421459421902%_
                               _%$%e421460421905%_
                               _%$%hd421461421908%_
                               _%$%tl421462421910%_
                               _%__splice427980427981%_
                               _%$%target421463421913%_
                               _%$%tl421465421915%_))
                          (_%__match428113428114%_
                           _%$%e421457421897%_
                           _%$%hd421458421900%_
                           _%$%tl421459421902%_
                           _%$%e421460421905%_
                           _%$%hd421461421908%_
                           _%$%tl421462421910%_
                           _%__splice427980427981%_
                           _%$%target421463421913%_
                           _%$%tl421465421915%_))
                      (_%__match428113428114%_
                       _%$%e421457421897%_
                       _%$%hd421458421900%_
                       _%$%tl421459421902%_
                       _%$%e421460421905%_
                       _%$%hd421461421908%_
                       _%$%tl421462421910%_
                       _%__splice427980427981%_
                       _%$%target421463421913%_
                       _%$%tl421465421915%_))))
              (_%__match428113428114%_
               _%$%e421457421897%_
               _%$%hd421458421900%_
               _%$%tl421459421902%_
               _%$%e421460421905%_
               _%$%hd421461421908%_
               _%$%tl421462421910%_
               _%__splice427980427981%_
               _%$%target421463421913%_
               _%$%tl421465421915%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__match428113428114%_
                                               _%$%e421457421897%_
                                               _%$%hd421458421900%_
                                               _%$%tl421459421902%_
                                               _%$%e421460421905%_
                                               _%$%hd421461421908%_
                                               _%$%tl421462421910%_
                                               _%__splice427980427981%_
                                               _%$%target421463421913%_
                                               _%$%tl421465421915%_))
                                          (_%__match428113428114%_
                                           _%$%e421457421897%_
                                           _%$%hd421458421900%_
                                           _%$%tl421459421902%_
                                           _%$%e421460421905%_
                                           _%$%hd421461421908%_
                                           _%$%tl421462421910%_
                                           _%__splice427980427981%_
                                           _%$%target421463421913%_
                                           _%$%tl421465421915%_))))
                                  (_%__match428113428114%_
                                   _%$%e421457421897%_
                                   _%$%hd421458421900%_
                                   _%$%tl421459421902%_
                                   _%$%e421460421905%_
                                   _%$%hd421461421908%_
                                   _%$%tl421462421910%_
                                   _%__splice427980427981%_
                                   _%$%target421463421913%_
                                   _%$%tl421465421915%_))))
                          (_%__match428113428114%_
                           _%$%e421457421897%_
                           _%$%hd421458421900%_
                           _%$%tl421459421902%_
                           _%$%e421460421905%_
                           _%$%hd421461421908%_
                           _%$%tl421462421910%_
                           _%__splice427980427981%_
                           _%$%target421463421913%_
                           _%$%tl421465421915%_))))
                  (let ((_%$%id421473421975%_ (reverse _%$%id421471421924%_))
                        (_%$%xid421472421974%_
                         (reverse _%$%xid421470421923%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl421462421910%_))
                        (let ((_%$%e421489421977%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl421462421910%_))))
                          (let ((_%$%tl421491421982%_
                                 (##cdr _%$%e421489421977%_))
                                (_%$%hd421490421980%_
                                 (##car _%$%e421489421977%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl421491421982%_))
                                (_%__kont427978427979%_
                                 _%$%hd421490421980%_
                                 _%$%xid421472421974%_
                                 _%$%id421473421975%_)
                                (_%__match428113428114%_
                                 _%$%e421457421897%_
                                 _%$%hd421458421900%_
                                 _%$%tl421459421902%_
                                 _%$%e421460421905%_
                                 _%$%hd421461421908%_
                                 _%$%tl421462421910%_
                                 _%__splice427980427981%_
                                 _%$%target421463421913%_
                                 _%$%tl421465421915%_))))
                        (_%__match428113428114%_
                         _%$%e421457421897%_
                         _%$%hd421458421900%_
                         _%$%tl421459421902%_
                         _%$%e421460421905%_
                         _%$%hd421461421908%_
                         _%$%tl421462421910%_
                         _%__splice427980427981%_
                         _%$%target421463421913%_
                         _%$%tl421465421915%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%loop421466421918%_
                                               _%$%target421463421913%_
                                               '()
                                               '())))))
                                       (_%__match428073428074%_
                                        (lambda (_%$%e421457421897%_
                                                 _%$%hd421458421900%_
                                                 _%$%tl421459421902%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#let-values
                                                 _%$%hd421458421900%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl421459421902%_))
                                                  (let ((_%$%e421460421905%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl421459421902%_))))
                                                    (let ((_%$%tl421462421910%_
                                                           (##cdr _%$%e421460421905%_))
                                                          (_%$%hd421461421908%_
                                                           (##car _%$%e421460421905%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair/null?
                                                             _%$%hd421461421908%_))
                                                          (let ((_%__splice427980427981%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (##fast-call
                            gx#syntax-split-splice->vector
                            _%$%hd421461421908%_
                            '0))))
                    (let ((_%$%tl421465421915%_
                           (##vector-ref _%__splice427980427981%_ '1))
                          (_%$%target421463421913%_
                           (##vector-ref _%__splice427980427981%_ '0)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl421465421915%_))
                          (_%__match428089428090%_
                           _%$%e421457421897%_
                           _%$%hd421458421900%_
                           _%$%tl421459421902%_
                           _%$%e421460421905%_
                           _%$%hd421461421908%_
                           _%$%tl421462421910%_
                           _%__splice427980427981%_
                           _%$%target421463421913%_
                           _%$%tl421465421915%_)
                          (_%__kont427992427993%_))))
                  (_%__kont427992427993%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont427992427993%_))
                                              (_%__match428121428122%_
                                               _%$%e421457421897%_
                                               _%$%hd421458421900%_
                                               _%$%tl421459421902%_))))
                                       (_%__match428043428044%_
                                        (lambda (_%$%e421442422023%_
                                                 _%$%hd421443422026%_
                                                 _%$%tl421444422028%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#if
                                                 _%$%hd421443422026%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl421444422028%_))
                                                  (let ((_%$%e421445422031%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl421444422028%_))))
                                                    (let ((_%$%tl421447422036%_
                                                           (##cdr _%$%e421445422031%_))
                                                          (_%$%hd421446422034%_
                                                           (##car _%$%e421445422031%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl421447422036%_))
                                                          (let ((_%$%e421448422039%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl421447422036%_))))
                    (let ((_%$%tl421450422044%_ (##cdr _%$%e421448422039%_))
                          (_%$%hd421449422042%_ (##car _%$%e421448422039%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl421450422044%_))
                          (let ((_%$%e421451422047%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl421450422044%_))))
                            (let ((_%$%tl421453422052%_
                                   (##cdr _%$%e421451422047%_))
                                  (_%$%hd421452422050%_
                                   (##car _%$%e421451422047%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl421453422052%_))
                                  (_%__kont427976427977%_
                                   _%$%hd421452422050%_
                                   _%$%hd421449422042%_
                                   _%$%hd421446422034%_)
                                  (_%__kont427992427993%_))))
                          (_%__kont427992427993%_))))
                  (_%__kont427992427993%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont427992427993%_))
                                              (_%__match428073428074%_
                                               _%$%e421442422023%_
                                               _%$%hd421443422026%_
                                               _%$%tl421444422028%_))))
                                       (_%__match428035428036%_
                                        (lambda (_%$%e421412422085%_
                                                 _%$%hd421413422088%_
                                                 _%$%tl421414422090%_
                                                 _%$%e421415422093%_
                                                 _%$%hd421416422096%_
                                                 _%$%tl421417422098%_
                                                 _%$%e421418422101%_
                                                 _%$%hd421419422104%_
                                                 _%$%tl421420422106%_
                                                 _%$%e421421422109%_
                                                 _%$%hd421422422112%_
                                                 _%$%tl421423422114%_
                                                 _%__splice427974427975%_
                                                 _%$%target421424422117%_
                                                 _%$%tl421426422119%_)
                                          (letrec ((_%$%loop421427422122%_
                                                    (lambda (_%$%hd421425422125%_
                                                             _%$%id421431422127%_)
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd421425422125%_))
                                                          (let ((_%$%e421428422129%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd421425422125%_))))
                    (let ((_%$%lp-tl421430422134%_ (##cdr _%$%e421428422129%_))
                          (_%$%lp-hd421429422132%_
                           (##car _%$%e421428422129%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%lp-hd421429422132%_))
                          (let ((_%$%e421433422137%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%lp-hd421429422132%_))))
                            (let ((_%$%tl421435422142%_
                                   (##cdr _%$%e421433422137%_))
                                  (_%$%hd421434422140%_
                                   (##car _%$%e421433422137%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd421434422140%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#ref
                                         _%$%hd421434422140%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl421435422142%_))
                                          (let ((_%$%e421436422145%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl421435422142%_))))
                                            (let ((_%$%tl421438422150%_
                                                   (##cdr _%$%e421436422145%_))
                                                  (_%$%hd421437422148%_
                                                   (##car _%$%e421436422145%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl421438422150%_))
                                                  (let ((__tmp429878
                                                         (cons _%$%hd421437422148%_
                                                               _%$%id421431422127%_)))
                                                    (declare (not safe))
                                                    (_%$%loop421427422122%_
                                                     _%$%lp-tl421430422134%_
                                                     __tmp429878))
                                                  (_%__kont427992427993%_))))
                                          (_%__kont427992427993%_))
                                      (_%__kont427992427993%_))
                                  (_%__kont427992427993%_))))
                          (_%__kont427992427993%_))))
                  (let ((_%$%id421432422153%_ (reverse _%$%id421431422127%_)))
                    (_%__kont427972427973%_
                     _%$%id421432422153%_
                     _%$%hd421422422112%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%loop421427422122%_
                                               _%$%target421424422117%_
                                               '()))))))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%__stx427970427971%_))
                                      (let ((_%$%e421412422085%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%__stx427970427971%_))))
                                        (let ((_%$%tl421414422090%_
                                               (##cdr _%$%e421412422085%_))
                                              (_%$%hd421413422088%_
                                               (##car _%$%e421412422085%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#identifier?
                                                 _%$%hd421413422088%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-eq?
                                                     '%#call
                                                     _%$%hd421413422088%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl421414422090%_))
                                                      (let ((_%$%e421415422093%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl421414422090%_))))
                                                        (let ((_%$%tl421417422098%_
                                                               (##cdr _%$%e421415422093%_))
                                                              (_%$%hd421416422096%_
                                                               (##car _%$%e421415422093%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%hd421416422096%_))
                      (let ((_%$%e421418422101%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd421416422096%_))))
                        (let ((_%$%tl421420422106%_
                               (##cdr _%$%e421418422101%_))
                              (_%$%hd421419422104%_
                               (##car _%$%e421418422101%_)))
                          (if (let ()
                                (##fast-call
                                 gx#identifier?
                                 _%$%hd421419422104%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-eq?
                                     '%#ref
                                     _%$%hd421419422104%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl421420422106%_))
                                      (let ((_%$%e421421422109%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl421420422106%_))))
                                        (let ((_%$%tl421423422114%_
                                               (##cdr _%$%e421421422109%_))
                                              (_%$%hd421422422112%_
                                               (##car _%$%e421421422109%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl421423422114%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair/null?
                                                     _%$%tl421417422098%_))
                                                  (let ((_%__splice427974427975%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#syntax-split-splice->vector
                                                            _%$%tl421417422098%_
                                                            '0))))
                                                    (let ((_%$%tl421426422119%_
                                                           (##vector-ref
                                                            _%__splice427974427975%_
                                                            '1))
                                                          (_%$%target421424422117%_
                                                           (##vector-ref
                                                            _%__splice427974427975%_
                                                            '0)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl421426422119%_))
                                                          (_%__match428035428036%_
                                                           _%$%e421412422085%_
                                                           _%$%hd421413422088%_
                                                           _%$%tl421414422090%_
                                                           _%$%e421415422093%_
                                                           _%$%hd421416422096%_
                                                           _%$%tl421417422098%_
                                                           _%$%e421418422101%_
                                                           _%$%hd421419422104%_
                                                           _%$%tl421420422106%_
                                                           _%$%e421421422109%_
                                                           _%$%hd421422422112%_
                                                           _%$%tl421423422114%_
                                                           _%__splice427974427975%_
                                                           _%$%target421424422117%_
                                                           _%$%tl421426422119%_)
                                                          (_%__kont427992427993%_))))
                                                  (_%__kont427992427993%_))
                                              (_%__kont427992427993%_))))
                                      (_%__kont427992427993%_))
                                  (_%__kont427992427993%_))
                              (_%__kont427992427993%_))))
                      (_%__kont427992427993%_))))
              (_%__kont427992427993%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__match428043428044%_
                                                   _%$%e421412422085%_
                                                   _%$%hd421413422088%_
                                                   _%$%tl421414422090%_))
                                              (_%__kont427992427993%_))))
                                      (_%__kont427992427993%_))))))))
                     (declare (not safe))
                     (_%do-assert419237%_ __tmp429879 __tmp429862))))
                (_%optimize-f__0__426671426672%_
                 (lambda (_%expr422293%_)
                   (let ((_%test422295%_ '#f))
                     (declare (not safe))
                     (_%optimize-f__426669426670%_
                      _%expr422293%_
                      _%test422295%_))))
                (_%optimize-f419250%_
                 (lambda (_g429880_ #!optional (_g429881_ '#!missing-argument))
                   (cond ((##eq? _g429881_ '#!missing-argument)
                          ((lambda (_%expr422293%_)
                             (let ()
                               (declare (not safe))
                               (_%optimize-f__0__426671426672%_
                                _%expr422293%_)))
                           _g429880_))
                         (else
                          ((lambda (_%expr422297%_ _%test422298%_)
                             (let ()
                               (declare (not safe))
                               (_%optimize-f__426669426670%_
                                _%expr422297%_
                                _%test422298%_)))
                           _g429880_
                           _g429881_)))))
                (_%assert-e419251%_
                 (lambda (_%expr420336%_)
                   (let* ((_%sexpr420338%_
                           (gxc#apply-generate-runtime-repr _%expr420336%_))
                          (_%$e420340%_
                           (assoc _%sexpr420338%_ _%env-assert419231%_)))
                     (if _%$e420340%_
                         (##cdr _%$e420340%_)
                         (let _%assert420344%_ ((_%expr420346%_
                                                 _%expr420336%_))
                           (let* ((_%__stx428276428277%_ _%expr420346%_)
                                  (_%$%g420354420533%_
                                   (lambda ()
                                     (let ()
                                       (declare (not safe))
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%__stx428276428277%_)))))
                             (let ((_%__kont428278428279%_
                                    (lambda (_%$%g420356421366%_
                                             _%$%g420357421367%_)
                                      (let ((_%$e421389%_
                                             (let ()
                                               (declare (not safe))
                                               (_%predicate-type419238%_
                                                _%$%g420357421367%_))))
                                        (if _%$e421389%_
                                            (let ((_%t421392%_ _%$e421389%_))
                                              (declare (not safe))
                                              (_%assert-type419252%_
                                               _%$%g420356421366%_
                                               _%t421392%_))
                                            '#!void))))
                                   (_%__kont428280428281%_
                                    (lambda (_%$%g420379421058%_
                                             _%$%g420380421059%_
                                             _%$%g420381421060%_)
                                      (let ((_%$e421085%_
                                             (let ()
                                               (##fast-call
                                                gxc#identifier-symbol
                                                _%$%g420381421060%_))))
                                        (if (or (eq? '##fx= _%$e421085%_)
                                                (eq? 'fx= _%$e421085%_))
                                            (let* ((_%__stx428182428183%_
                                                    _%$%g420380421059%_)
                                                   (_%$%g421092421121%_
                                                    (lambda ()
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%__stx428182428183%_)))))
                                              (let ((_%__kont428184428185%_
                                                     (lambda (_%$%g421094421189%_
                                                              _%$%g421095421190%_)
                                                       (let ((_%$e421215%_
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (_%countf-symbol419240%_ _%$%g421095421190%_))))
                 (if _%$e421215%_
                     (let* ((_%sym421218%_ _%$e421215%_)
                            (__tmp429882
                             (let ()
                               (##fast-call gx#stx-e _%$%g420379421058%_))))
                       (declare (not safe))
                       (_%assert-count419253%_
                        _%$%g421094421189%_
                        _%sym421218%_
                        __tmp429882))
                     '#!void))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont428186428187%_
                                                     (lambda () '#!void)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%__stx428182428183%_))
                                                    (let ((_%$%e421096421133%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%__stx428182428183%_))))
                                                      (let ((_%$%tl421098421138%_
                                                             (##cdr _%$%e421096421133%_))
                                                            (_%$%hd421097421136%_
                                                             (##car _%$%e421096421133%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd421097421136%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#stx-eq?
                           '%#call
                           _%$%hd421097421136%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl421098421138%_))
                            (let ((_%$%e421099421141%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl421098421138%_))))
                              (let ((_%$%tl421101421146%_
                                     (##cdr _%$%e421099421141%_))
                                    (_%$%hd421100421144%_
                                     (##car _%$%e421099421141%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd421100421144%_))
                                    (let ((_%$%e421102421149%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd421100421144%_))))
                                      (let ((_%$%tl421104421154%_
                                             (##cdr _%$%e421102421149%_))
                                            (_%$%hd421103421152%_
                                             (##car _%$%e421102421149%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd421103421152%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#ref
                                                   _%$%hd421103421152%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl421104421154%_))
                                                    (let ((_%$%e421105421157%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl421104421154%_))))
                                                      (let ((_%$%tl421107421162%_
                                                             (##cdr _%$%e421105421157%_))
                                                            (_%$%hd421106421160%_
                                                             (##car _%$%e421105421157%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl421107421162%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl421101421146%_))
                        (let ((_%$%e421108421165%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl421101421146%_))))
                          (let ((_%$%tl421110421170%_
                                 (##cdr _%$%e421108421165%_))
                                (_%$%hd421109421168%_
                                 (##car _%$%e421108421165%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd421109421168%_))
                                (let ((_%$%e421111421173%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd421109421168%_))))
                                  (let ((_%$%tl421113421178%_
                                         (##cdr _%$%e421111421173%_))
                                        (_%$%hd421112421176%_
                                         (##car _%$%e421111421173%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd421112421176%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#ref
                                               _%$%hd421112421176%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl421113421178%_))
                                                (let ((_%$%e421114421181%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl421113421178%_))))
                                                  (let ((_%$%tl421116421186%_
                                                         (##cdr _%$%e421114421181%_))
                                                        (_%$%hd421115421184%_
                                                         (##car _%$%e421114421181%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl421116421186%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl421110421170%_))
                                                            (_%__kont428184428185%_
                                                             _%$%hd421115421184%_
                                                             _%$%hd421106421160%_)
                                                            (_%__kont428186428187%_))
                                                        (_%__kont428186428187%_))))
                                                (_%__kont428186428187%_))
                                            (_%__kont428186428187%_))
                                        (_%__kont428186428187%_))))
                                (_%__kont428186428187%_))))
                        (_%__kont428186428187%_))
                    (_%__kont428186428187%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont428186428187%_))
                                                (_%__kont428186428187%_))
                                            (_%__kont428186428187%_))))
                                    (_%__kont428186428187%_))))
                            (_%__kont428186428187%_))
                        (_%__kont428186428187%_))
                    (_%__kont428186428187%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont428186428187%_))))
                                            (if (or (eq? '##eq? _%$e421085%_)
                                                    (eq? 'eq? _%$e421085%_)
                                                    (eq? '##eqv? _%$e421085%_)
                                                    (eq? 'eqv? _%$e421085%_)
                                                    (eq? '##equal?
                                                         _%$e421085%_)
                                                    (eq? 'equal? _%$e421085%_)
                                                    (eq? 'gx#free-identifier=?
                                                         _%$e421085%_)
                                                    (eq? 'gx#stx-eq?
                                                         _%$e421085%_))
                                                (let* ((_%__stx428250428251%_
                                                        _%$%g420380421059%_)
                                                       (_%$%g421248421261%_
                                                        (lambda ()
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#raise-syntax-error
                                                             '#f
                                                             '"Bad syntax; invalid match target"
                                                             _%__stx428250428251%_)))))
                                                  (let ((_%__kont428252428253%_
                                                         (lambda (_%$%g421250421289%_)
                                                           (let ((__tmp429884
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (declare (not safe))
                            (_%eqf-symbol419241%_ _%$e421085%_)))
                         (__tmp429883
                          (let () (##fast-call gx#stx-e _%$%g420379421058%_))))
                     (declare (not safe))
                     (_%assert-eqf419254%_
                      _%$%g421250421289%_
                      __tmp429884
                      __tmp429883))))
                (_%__kont428254428255%_ (lambda () '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%__stx428250428251%_))
                                                        (let ((_%$%e421251421273%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%__stx428250428251%_))))
                  (let ((_%$%tl421253421278%_ (##cdr _%$%e421251421273%_))
                        (_%$%hd421252421276%_ (##car _%$%e421251421273%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd421252421276%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#ref
                               _%$%hd421252421276%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl421253421278%_))
                                (let ((_%$%e421254421281%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl421253421278%_))))
                                  (let ((_%$%tl421256421286%_
                                         (##cdr _%$%e421254421281%_))
                                        (_%$%hd421255421284%_
                                         (##car _%$%e421254421281%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl421256421286%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont428252428253%_
                                           _%$%hd421255421284%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont428254428255%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%__kont428254428255%_)))
                            (let ()
                              (declare (not safe))
                              (_%__kont428254428255%_)))
                        (let ()
                          (declare (not safe))
                          (_%__kont428254428255%_)))))
                (let () (declare (not safe)) (_%__kont428254428255%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '#!void)))))
                                   (_%__kont428282428283%_
                                    (lambda (_%$%g420406420962%_
                                             _%$%g420407420963%_
                                             _%$%g420408420964%_)
                                      (let ((__tmp429885
                                             (cons (let ()
                                                     (##fast-call
                                                      gx#datum->syntax__0
                                                      '#f
                                                      '%#call))
                                                   (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#datum->syntax__0 '#f '%#ref))
                       (cons _%$%g420408420964%_ '()))
                 (cons _%$%g420406420962%_
                       (cons (cons (let ()
                                     (##fast-call
                                      gx#datum->syntax__0
                                      '#f
                                      '%#quote))
                                   (cons _%$%g420407420963%_ '()))
                             '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (declare (not safe))
                                        (_%assert420344%_ __tmp429885))))
                                   (_%__kont428284428285%_
                                    (lambda (_%$%g420433420854%_
                                             _%$%g420434420855%_
                                             _%$%g420435420856%_)
                                      (let ((_%$e420885%_
                                             (let ()
                                               (##fast-call
                                                gxc#identifier-symbol
                                                _%$%g420435420856%_))))
                                        (if (or (eq? 'gx#free-identifier=?
                                                     _%$e420885%_)
                                                (eq? 'gx#stx-eq? _%$e420885%_))
                                            (let ((__tmp429886
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%eqf-symbol419241%_
                                                      _%$e420885%_))))
                                              (declare (not safe))
                                              (_%assert-eqf419254%_
                                               _%$%g420434420855%_
                                               __tmp429886
                                               _%$%g420433420854%_))
                                            '#!void))))
                                   (_%__kont428286428287%_
                                    (lambda (_%$%g420466420738%_
                                             _%$%g420467420739%_
                                             _%$%g420468420740%_)
                                      (let ((__tmp429887
                                             (cons (let ()
                                                     (##fast-call
                                                      gx#datum->syntax__0
                                                      '#f
                                                      '%#call))
                                                   (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#datum->syntax__0 '#f '%#ref))
                       (cons _%$%g420468420740%_ '()))
                 (cons (cons (let ()
                               (##fast-call gx#datum->syntax__0 '#f '%#ref))
                             (cons _%$%g420466420738%_ '()))
                       (cons (cons (let ()
                                     (##fast-call
                                      gx#datum->syntax__0
                                      '#f
                                      '%#quote-syntax))
                                   (cons _%$%g420467420739%_ '()))
                             '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (declare (not safe))
                                        (_%assert420344%_ __tmp429887))))
                                   (_%__kont428288428289%_
                                    (lambda (_%$%g420499420617%_
                                             _%$%g420500420618%_
                                             _%$%g420501420619%_)
                                      (let ((__tmp429888
                                             (let ()
                                               (##fast-call
                                                gxc#apply-expression-subst__%
                                                '#f
                                                _%$%g420501420619%_
                                                _%$%g420499420617%_
                                                _%$%g420500420618%_))))
                                        (declare (not safe))
                                        (_%assert420344%_ __tmp429888))))
                                   (_%__kont428290428291%_
                                    (lambda () '#!void)))
                               (let* ((_%__match428675428676%_
                                       (lambda (_%$%e420502420545%_
                                                _%$%hd420503420548%_
                                                _%$%tl420504420550%_
                                                _%$%e420505420553%_
                                                _%$%hd420506420556%_
                                                _%$%tl420507420558%_
                                                _%$%e420508420561%_
                                                _%$%hd420509420564%_
                                                _%$%tl420510420566%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-eq?
                                                '%#lambda
                                                _%$%hd420509420564%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl420510420566%_))
                                                 (let ((_%$%e420511420569%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl420510420566%_))))
                                                   (let ((_%$%tl420513420574%_
                                                          (##cdr _%$%e420511420569%_))
                                                         (_%$%hd420512420572%_
                                                          (##car _%$%e420511420569%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd420512420572%_))
                                                         (let ((_%$%e420514420577%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd420512420572%_))))
                   (let ((_%$%tl420516420582%_ (##cdr _%$%e420514420577%_))
                         (_%$%hd420515420580%_ (##car _%$%e420514420577%_)))
                     (if (let ()
                           (##fast-call gx#stx-null? _%$%tl420516420582%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl420513420574%_))
                             (let ((_%$%e420517420585%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl420513420574%_))))
                               (let ((_%$%tl420519420590%_
                                      (##cdr _%$%e420517420585%_))
                                     (_%$%hd420518420588%_
                                      (##car _%$%e420517420585%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl420519420590%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl420507420558%_))
                                         (let ((_%$%e420520420593%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl420507420558%_))))
                                           (let ((_%$%tl420522420598%_
                                                  (##cdr _%$%e420520420593%_))
                                                 (_%$%hd420521420596%_
                                                  (##car _%$%e420520420593%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd420521420596%_))
                                                 (let ((_%$%e420523420601%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd420521420596%_))))
                                                   (let ((_%$%tl420525420606%_
                                                          (##cdr _%$%e420523420601%_))
                                                         (_%$%hd420524420604%_
                                                          (##car _%$%e420523420601%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#identifier?
                                                            _%$%hd420524420604%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-eq?
                                                                '%#ref
                                                                _%$%hd420524420604%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl420525420606%_))
                         (let ((_%$%e420526420609%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl420525420606%_))))
                           (let ((_%$%tl420528420614%_
                                  (##cdr _%$%e420526420609%_))
                                 (_%$%hd420527420612%_
                                  (##car _%$%e420526420609%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl420528420614%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl420522420598%_))
                                     (_%__kont428288428289%_
                                      _%$%hd420527420612%_
                                      _%$%hd420518420588%_
                                      _%$%hd420515420580%_)
                                     (_%__kont428290428291%_))
                                 (_%__kont428290428291%_))))
                         (_%__kont428290428291%_))
                     (_%__kont428290428291%_))
                 (_%__kont428290428291%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont428290428291%_))))
                                         (_%__kont428290428291%_))
                                     (_%__kont428290428291%_))))
                             (_%__kont428290428291%_))
                         (_%__kont428290428291%_))))
                 (_%__kont428290428291%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont428290428291%_))
                                             (_%__kont428290428291%_))))
                                      (_%__match428615428616%_
                                       (lambda (_%$%e420469420658%_
                                                _%$%hd420470420661%_
                                                _%$%tl420471420663%_
                                                _%$%e420472420666%_
                                                _%$%hd420473420669%_
                                                _%$%tl420474420671%_
                                                _%$%e420475420674%_
                                                _%$%hd420476420677%_
                                                _%$%tl420477420679%_
                                                _%$%e420478420682%_
                                                _%$%hd420479420685%_
                                                _%$%tl420480420687%_
                                                _%$%e420481420690%_
                                                _%$%hd420482420693%_
                                                _%$%tl420483420695%_
                                                _%$%e420484420698%_
                                                _%$%hd420485420701%_
                                                _%$%tl420486420703%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-eq?
                                                '%#quote-syntax
                                                _%$%hd420485420701%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl420486420703%_))
                                                 (let ((_%$%e420487420706%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl420486420703%_))))
                                                   (let ((_%$%tl420489420711%_
                                                          (##cdr _%$%e420487420706%_))
                                                         (_%$%hd420488420709%_
                                                          (##car _%$%e420487420706%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl420489420711%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl420483420695%_))
                                                             (let ((_%$%e420490420714%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl420483420695%_))))
                       (let ((_%$%tl420492420719%_ (##cdr _%$%e420490420714%_))
                             (_%$%hd420491420717%_
                              (##car _%$%e420490420714%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%hd420491420717%_))
                             (let ((_%$%e420493420722%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%hd420491420717%_))))
                               (let ((_%$%tl420495420727%_
                                      (##cdr _%$%e420493420722%_))
                                     (_%$%hd420494420725%_
                                      (##car _%$%e420493420722%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd420494420725%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#ref
                                            _%$%hd420494420725%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl420495420727%_))
                                             (let ((_%$%e420496420730%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl420495420727%_))))
                                               (let ((_%$%tl420498420735%_
                                                      (##cdr _%$%e420496420730%_))
                                                     (_%$%hd420497420733%_
                                                      (##car _%$%e420496420730%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl420498420735%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl420492420719%_))
                                                         (_%__kont428286428287%_
                                                          _%$%hd420497420733%_
                                                          _%$%hd420488420709%_
                                                          _%$%hd420479420685%_)
                                                         (_%__kont428290428291%_))
                                                     (_%__kont428290428291%_))))
                                             (_%__kont428290428291%_))
                                         (_%__kont428290428291%_))
                                     (_%__kont428290428291%_))))
                             (_%__kont428290428291%_))))
                     (_%__kont428290428291%_))
                 (_%__kont428290428291%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont428290428291%_))
                                             (_%__kont428290428291%_))))
                                      (_%__match428531428532%_
                                       (lambda (_%$%e420436420774%_
                                                _%$%hd420437420777%_
                                                _%$%tl420438420779%_
                                                _%$%e420439420782%_
                                                _%$%hd420440420785%_
                                                _%$%tl420441420787%_
                                                _%$%e420442420790%_
                                                _%$%hd420443420793%_
                                                _%$%tl420444420795%_
                                                _%$%e420445420798%_
                                                _%$%hd420446420801%_
                                                _%$%tl420447420803%_
                                                _%$%e420448420806%_
                                                _%$%hd420449420809%_
                                                _%$%tl420450420811%_
                                                _%$%e420451420814%_
                                                _%$%hd420452420817%_
                                                _%$%tl420453420819%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-eq?
                                                '%#ref
                                                _%$%hd420452420817%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl420453420819%_))
                                                 (let ((_%$%e420454420822%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl420453420819%_))))
                                                   (let ((_%$%tl420456420827%_
                                                          (##cdr _%$%e420454420822%_))
                                                         (_%$%hd420455420825%_
                                                          (##car _%$%e420454420822%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl420456420827%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl420450420811%_))
                                                             (let ((_%$%e420457420830%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl420450420811%_))))
                       (let ((_%$%tl420459420835%_ (##cdr _%$%e420457420830%_))
                             (_%$%hd420458420833%_
                              (##car _%$%e420457420830%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%hd420458420833%_))
                             (let ((_%$%e420460420838%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%hd420458420833%_))))
                               (let ((_%$%tl420462420843%_
                                      (##cdr _%$%e420460420838%_))
                                     (_%$%hd420461420841%_
                                      (##car _%$%e420460420838%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd420461420841%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#quote-syntax
                                            _%$%hd420461420841%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl420462420843%_))
                                             (let ((_%$%e420463420846%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl420462420843%_))))
                                               (let ((_%$%tl420465420851%_
                                                      (##cdr _%$%e420463420846%_))
                                                     (_%$%hd420464420849%_
                                                      (##car _%$%e420463420846%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl420465420851%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl420459420835%_))
                                                         (_%__kont428284428285%_
                                                          _%$%hd420464420849%_
                                                          _%$%hd420455420825%_
                                                          _%$%hd420446420801%_)
                                                         (_%__kont428290428291%_))
                                                     (_%__kont428290428291%_))))
                                             (_%__kont428290428291%_))
                                         (_%__kont428290428291%_))
                                     (_%__kont428290428291%_))))
                             (_%__kont428290428291%_))))
                     (_%__kont428290428291%_))
                 (_%__kont428290428291%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont428290428291%_))
                                             (_%__match428615428616%_
                                              _%$%e420436420774%_
                                              _%$%hd420437420777%_
                                              _%$%tl420438420779%_
                                              _%$%e420439420782%_
                                              _%$%hd420440420785%_
                                              _%$%tl420441420787%_
                                              _%$%e420442420790%_
                                              _%$%hd420443420793%_
                                              _%$%tl420444420795%_
                                              _%$%e420445420798%_
                                              _%$%hd420446420801%_
                                              _%$%tl420447420803%_
                                              _%$%e420448420806%_
                                              _%$%hd420449420809%_
                                              _%$%tl420450420811%_
                                              _%$%e420451420814%_
                                              _%$%hd420452420817%_
                                              _%$%tl420453420819%_))))
                                      (_%__match428457428458%_
                                       (lambda (_%$%e420409420898%_
                                                _%$%hd420410420901%_
                                                _%$%tl420411420903%_
                                                _%$%e420412420906%_
                                                _%$%hd420413420909%_
                                                _%$%tl420414420911%_
                                                _%$%e420415420914%_
                                                _%$%hd420416420917%_
                                                _%$%tl420417420919%_
                                                _%$%e420418420922%_
                                                _%$%hd420419420925%_
                                                _%$%tl420420420927%_
                                                _%$%e420421420930%_
                                                _%$%hd420422420933%_
                                                _%$%tl420423420935%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd420422420933%_))
                                             (let ((_%$%e420424420938%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd420422420933%_))))
                                               (let ((_%$%tl420426420943%_
                                                      (##cdr _%$%e420424420938%_))
                                                     (_%$%hd420425420941%_
                                                      (##car _%$%e420424420938%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#identifier?
                                                        _%$%hd420425420941%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-eq?
                                                            '%#quote
                                                            _%$%hd420425420941%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl420426420943%_))
                                                             (let ((_%$%e420427420946%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl420426420943%_))))
                       (let ((_%$%tl420429420951%_ (##cdr _%$%e420427420946%_))
                             (_%$%hd420428420949%_
                              (##car _%$%e420427420946%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl420429420951%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl420423420935%_))
                                 (let ((_%$%e420430420954%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl420423420935%_))))
                                   (let ((_%$%tl420432420959%_
                                          (##cdr _%$%e420430420954%_))
                                         (_%$%hd420431420957%_
                                          (##car _%$%e420430420954%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl420432420959%_))
                                         (_%__kont428282428283%_
                                          _%$%hd420431420957%_
                                          _%$%hd420428420949%_
                                          _%$%hd420419420925%_)
                                         (_%__kont428290428291%_))))
                                 (_%__kont428290428291%_))
                             (_%__kont428290428291%_))))
                     (_%__kont428290428291%_))
                 (_%__match428531428532%_
                  _%$%e420409420898%_
                  _%$%hd420410420901%_
                  _%$%tl420411420903%_
                  _%$%e420412420906%_
                  _%$%hd420413420909%_
                  _%$%tl420414420911%_
                  _%$%e420415420914%_
                  _%$%hd420416420917%_
                  _%$%tl420417420919%_
                  _%$%e420418420922%_
                  _%$%hd420419420925%_
                  _%$%tl420420420927%_
                  _%$%e420421420930%_
                  _%$%hd420422420933%_
                  _%$%tl420423420935%_
                  _%$%e420424420938%_
                  _%$%hd420425420941%_
                  _%$%tl420426420943%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont428290428291%_))))
                                             (_%__kont428290428291%_))))
                                      (_%__match428391428392%_
                                       (lambda (_%$%e420382420994%_
                                                _%$%hd420383420997%_
                                                _%$%tl420384420999%_
                                                _%$%e420385421002%_
                                                _%$%hd420386421005%_
                                                _%$%tl420387421007%_
                                                _%$%e420388421010%_
                                                _%$%hd420389421013%_
                                                _%$%tl420390421015%_
                                                _%$%e420391421018%_
                                                _%$%hd420392421021%_
                                                _%$%tl420393421023%_
                                                _%$%e420394421026%_
                                                _%$%hd420395421029%_
                                                _%$%tl420396421031%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl420396421031%_))
                                             (let ((_%$%e420397421034%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl420396421031%_))))
                                               (let ((_%$%tl420399421039%_
                                                      (##cdr _%$%e420397421034%_))
                                                     (_%$%hd420398421037%_
                                                      (##car _%$%e420397421034%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%hd420398421037%_))
                                                     (let ((_%$%e420400421042%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%hd420398421037%_))))
                                                       (let ((_%$%tl420402421047%_
                                                              (##cdr _%$%e420400421042%_))
                                                             (_%$%hd420401421045%_
                                                              (##car _%$%e420400421042%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#identifier?
                                                                _%$%hd420401421045%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gx#stx-eq?
                            '%#quote
                            _%$%hd420401421045%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl420402421047%_))
                             (let ((_%$%e420403421050%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl420402421047%_))))
                               (let ((_%$%tl420405421055%_
                                      (##cdr _%$%e420403421050%_))
                                     (_%$%hd420404421053%_
                                      (##car _%$%e420403421050%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl420405421055%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl420399421039%_))
                                         (_%__kont428280428281%_
                                          _%$%hd420404421053%_
                                          _%$%hd420395421029%_
                                          _%$%hd420392421021%_)
                                         (_%__match428457428458%_
                                          _%$%e420382420994%_
                                          _%$%hd420383420997%_
                                          _%$%tl420384420999%_
                                          _%$%e420385421002%_
                                          _%$%hd420386421005%_
                                          _%$%tl420387421007%_
                                          _%$%e420388421010%_
                                          _%$%hd420389421013%_
                                          _%$%tl420390421015%_
                                          _%$%e420391421018%_
                                          _%$%hd420392421021%_
                                          _%$%tl420393421023%_
                                          _%$%e420394421026%_
                                          _%$%hd420395421029%_
                                          _%$%tl420396421031%_))
                                     (_%__match428457428458%_
                                      _%$%e420382420994%_
                                      _%$%hd420383420997%_
                                      _%$%tl420384420999%_
                                      _%$%e420385421002%_
                                      _%$%hd420386421005%_
                                      _%$%tl420387421007%_
                                      _%$%e420388421010%_
                                      _%$%hd420389421013%_
                                      _%$%tl420390421015%_
                                      _%$%e420391421018%_
                                      _%$%hd420392421021%_
                                      _%$%tl420393421023%_
                                      _%$%e420394421026%_
                                      _%$%hd420395421029%_
                                      _%$%tl420396421031%_))))
                             (_%__match428457428458%_
                              _%$%e420382420994%_
                              _%$%hd420383420997%_
                              _%$%tl420384420999%_
                              _%$%e420385421002%_
                              _%$%hd420386421005%_
                              _%$%tl420387421007%_
                              _%$%e420388421010%_
                              _%$%hd420389421013%_
                              _%$%tl420390421015%_
                              _%$%e420391421018%_
                              _%$%hd420392421021%_
                              _%$%tl420393421023%_
                              _%$%e420394421026%_
                              _%$%hd420395421029%_
                              _%$%tl420396421031%_))
                         (_%__match428457428458%_
                          _%$%e420382420994%_
                          _%$%hd420383420997%_
                          _%$%tl420384420999%_
                          _%$%e420385421002%_
                          _%$%hd420386421005%_
                          _%$%tl420387421007%_
                          _%$%e420388421010%_
                          _%$%hd420389421013%_
                          _%$%tl420390421015%_
                          _%$%e420391421018%_
                          _%$%hd420392421021%_
                          _%$%tl420393421023%_
                          _%$%e420394421026%_
                          _%$%hd420395421029%_
                          _%$%tl420396421031%_))
                     (_%__match428457428458%_
                      _%$%e420382420994%_
                      _%$%hd420383420997%_
                      _%$%tl420384420999%_
                      _%$%e420385421002%_
                      _%$%hd420386421005%_
                      _%$%tl420387421007%_
                      _%$%e420388421010%_
                      _%$%hd420389421013%_
                      _%$%tl420390421015%_
                      _%$%e420391421018%_
                      _%$%hd420392421021%_
                      _%$%tl420393421023%_
                      _%$%e420394421026%_
                      _%$%hd420395421029%_
                      _%$%tl420396421031%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match428457428458%_
                                                      _%$%e420382420994%_
                                                      _%$%hd420383420997%_
                                                      _%$%tl420384420999%_
                                                      _%$%e420385421002%_
                                                      _%$%hd420386421005%_
                                                      _%$%tl420387421007%_
                                                      _%$%e420388421010%_
                                                      _%$%hd420389421013%_
                                                      _%$%tl420390421015%_
                                                      _%$%e420391421018%_
                                                      _%$%hd420392421021%_
                                                      _%$%tl420393421023%_
                                                      _%$%e420394421026%_
                                                      _%$%hd420395421029%_
                                                      _%$%tl420396421031%_))))
                                             (_%__match428457428458%_
                                              _%$%e420382420994%_
                                              _%$%hd420383420997%_
                                              _%$%tl420384420999%_
                                              _%$%e420385421002%_
                                              _%$%hd420386421005%_
                                              _%$%tl420387421007%_
                                              _%$%e420388421010%_
                                              _%$%hd420389421013%_
                                              _%$%tl420390421015%_
                                              _%$%e420391421018%_
                                              _%$%hd420392421021%_
                                              _%$%tl420393421023%_
                                              _%$%e420394421026%_
                                              _%$%hd420395421029%_
                                              _%$%tl420396421031%_)))))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%__stx428276428277%_))
                                     (let ((_%$%e420358421310%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%__stx428276428277%_))))
                                       (let ((_%$%tl420360421315%_
                                              (##cdr _%$%e420358421310%_))
                                             (_%$%hd420359421313%_
                                              (##car _%$%e420358421310%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#identifier?
                                                _%$%hd420359421313%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-eq?
                                                    '%#call
                                                    _%$%hd420359421313%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl420360421315%_))
                                                     (let ((_%$%e420361421318%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl420360421315%_))))
                                                       (let ((_%$%tl420363421323%_
                                                              (##cdr _%$%e420361421318%_))
                                                             (_%$%hd420362421321%_
                                                              (##car _%$%e420361421318%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%hd420362421321%_))
                                                             (let ((_%$%e420364421326%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%hd420362421321%_))))
                       (let ((_%$%tl420366421331%_ (##cdr _%$%e420364421326%_))
                             (_%$%hd420365421329%_
                              (##car _%$%e420364421326%_)))
                         (if (let ()
                               (##fast-call
                                gx#identifier?
                                _%$%hd420365421329%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-eq?
                                    '%#ref
                                    _%$%hd420365421329%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl420366421331%_))
                                     (let ((_%$%e420367421334%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl420366421331%_))))
                                       (let ((_%$%tl420369421339%_
                                              (##cdr _%$%e420367421334%_))
                                             (_%$%hd420368421337%_
                                              (##car _%$%e420367421334%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl420369421339%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl420363421323%_))
                                                 (let ((_%$%e420370421342%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl420363421323%_))))
                                                   (let ((_%$%tl420372421347%_
                                                          (##cdr _%$%e420370421342%_))
                                                         (_%$%hd420371421345%_
                                                          (##car _%$%e420370421342%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd420371421345%_))
                                                         (let ((_%$%e420373421350%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd420371421345%_))))
                   (let ((_%$%tl420375421355%_ (##cdr _%$%e420373421350%_))
                         (_%$%hd420374421353%_ (##car _%$%e420373421350%_)))
                     (if (let ()
                           (##fast-call gx#identifier? _%$%hd420374421353%_))
                         (if (let ()
                               (##fast-call
                                gx#stx-eq?
                                '%#ref
                                _%$%hd420374421353%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl420375421355%_))
                                 (let ((_%$%e420376421358%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl420375421355%_))))
                                   (let ((_%$%tl420378421363%_
                                          (##cdr _%$%e420376421358%_))
                                         (_%$%hd420377421361%_
                                          (##car _%$%e420376421358%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl420378421363%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl420372421347%_))
                                             (_%__kont428278428279%_
                                              _%$%hd420377421361%_
                                              _%$%hd420368421337%_)
                                             (_%__match428391428392%_
                                              _%$%e420358421310%_
                                              _%$%hd420359421313%_
                                              _%$%tl420360421315%_
                                              _%$%e420361421318%_
                                              _%$%hd420362421321%_
                                              _%$%tl420363421323%_
                                              _%$%e420364421326%_
                                              _%$%hd420365421329%_
                                              _%$%tl420366421331%_
                                              _%$%e420367421334%_
                                              _%$%hd420368421337%_
                                              _%$%tl420369421339%_
                                              _%$%e420370421342%_
                                              _%$%hd420371421345%_
                                              _%$%tl420372421347%_))
                                         (_%__match428391428392%_
                                          _%$%e420358421310%_
                                          _%$%hd420359421313%_
                                          _%$%tl420360421315%_
                                          _%$%e420361421318%_
                                          _%$%hd420362421321%_
                                          _%$%tl420363421323%_
                                          _%$%e420364421326%_
                                          _%$%hd420365421329%_
                                          _%$%tl420366421331%_
                                          _%$%e420367421334%_
                                          _%$%hd420368421337%_
                                          _%$%tl420369421339%_
                                          _%$%e420370421342%_
                                          _%$%hd420371421345%_
                                          _%$%tl420372421347%_))))
                                 (_%__match428391428392%_
                                  _%$%e420358421310%_
                                  _%$%hd420359421313%_
                                  _%$%tl420360421315%_
                                  _%$%e420361421318%_
                                  _%$%hd420362421321%_
                                  _%$%tl420363421323%_
                                  _%$%e420364421326%_
                                  _%$%hd420365421329%_
                                  _%$%tl420366421331%_
                                  _%$%e420367421334%_
                                  _%$%hd420368421337%_
                                  _%$%tl420369421339%_
                                  _%$%e420370421342%_
                                  _%$%hd420371421345%_
                                  _%$%tl420372421347%_))
                             (_%__match428391428392%_
                              _%$%e420358421310%_
                              _%$%hd420359421313%_
                              _%$%tl420360421315%_
                              _%$%e420361421318%_
                              _%$%hd420362421321%_
                              _%$%tl420363421323%_
                              _%$%e420364421326%_
                              _%$%hd420365421329%_
                              _%$%tl420366421331%_
                              _%$%e420367421334%_
                              _%$%hd420368421337%_
                              _%$%tl420369421339%_
                              _%$%e420370421342%_
                              _%$%hd420371421345%_
                              _%$%tl420372421347%_))
                         (_%__match428391428392%_
                          _%$%e420358421310%_
                          _%$%hd420359421313%_
                          _%$%tl420360421315%_
                          _%$%e420361421318%_
                          _%$%hd420362421321%_
                          _%$%tl420363421323%_
                          _%$%e420364421326%_
                          _%$%hd420365421329%_
                          _%$%tl420366421331%_
                          _%$%e420367421334%_
                          _%$%hd420368421337%_
                          _%$%tl420369421339%_
                          _%$%e420370421342%_
                          _%$%hd420371421345%_
                          _%$%tl420372421347%_))))
                 (_%__match428391428392%_
                  _%$%e420358421310%_
                  _%$%hd420359421313%_
                  _%$%tl420360421315%_
                  _%$%e420361421318%_
                  _%$%hd420362421321%_
                  _%$%tl420363421323%_
                  _%$%e420364421326%_
                  _%$%hd420365421329%_
                  _%$%tl420366421331%_
                  _%$%e420367421334%_
                  _%$%hd420368421337%_
                  _%$%tl420369421339%_
                  _%$%e420370421342%_
                  _%$%hd420371421345%_
                  _%$%tl420372421347%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont428290428291%_))
                                             (_%__kont428290428291%_))))
                                     (_%__kont428290428291%_))
                                 (_%__match428675428676%_
                                  _%$%e420358421310%_
                                  _%$%hd420359421313%_
                                  _%$%tl420360421315%_
                                  _%$%e420361421318%_
                                  _%$%hd420362421321%_
                                  _%$%tl420363421323%_
                                  _%$%e420364421326%_
                                  _%$%hd420365421329%_
                                  _%$%tl420366421331%_))
                             (_%__kont428290428291%_))))
                     (_%__kont428290428291%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont428290428291%_))
                                                 (_%__kont428290428291%_))
                                             (_%__kont428290428291%_))))
                                     (_%__kont428290428291%_))))))))))
                (_%assert-type419252%_
                 (lambda (_%id420236%_ _%t420237%_)
                   (let _%lp420239%_ ((_%rest420241%_ _%env-type419232%_))
                     (let* ((_%$%rest420242420250%_ _%rest420241%_)
                            (_%$%else420244420258%_ (lambda () '#!void))
                            (_%$%K420246420324%_
                             (lambda (_%rest420261%_ _%type-info420262%_)
                               (let* ((_%$%type-info420263420275%_
                                       _%type-info420262%_)
                                      (_%$%else420265420283%_
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (_%lp420239%_ _%rest420261%_))))
                                      (_%$%K420267420300%_
                                       (lambda (_%val420286%_
                                                _%xt420287%_
                                                _%xid420288%_)
                                         (if (let ()
                                               (##fast-call
                                                gxc#compile-free-identifier=?
                                                _%id420236%_
                                                _%xid420288%_))
                                             (if (eq? _%t420237%_ _%xt420287%_)
                                                 _%val420286%_
                                                 (if _%val420286%_
                                                     (if (and (##structure-instance-of?
                                                               _%t420237%_
                                                               'gxc#!class::t)
                                                              (##structure-instance-of?
                                                               _%xt420287%_
                                                               'gxc#!class::t))
                                                         (if (let ()
                                                               (##fast-call
                                                                gxc#!class-subclass?
                                                                _%xt420287%_
                                                                _%t420237%_))
                                                             '#t
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gxc#!type-disjoint?
                            _%xt420287%_
                            _%t420237%_))
                         '#f
                         (let ()
                           (declare (not safe))
                           (_%lp420239%_ _%rest420261%_))))
                 (if (and (memq _%t420237%_ '(pair null vector box))
                          (memq _%xt420287%_ '(pair null vector box)))
                     '#f
                     (if (and (memq _%t420237%_
                                    '(identifier
                                      stx-pair
                                      stx-null
                                      stx-vector
                                      stx-box))
                              (memq _%xt420287%_
                                    '(identifier
                                      stx-pair
                                      stx-null
                                      stx-vector
                                      stx-box)))
                         '#f
                         (let ()
                           (declare (not safe))
                           (_%lp420239%_ _%rest420261%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (and (##structure-instance-of?
                                                               _%t420237%_
                                                               'gxc#!class::t)
                                                              (##structure-instance-of?
                                                               _%xt420287%_
                                                               'gxc#!class::t)
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gxc#!class-subclass?
                         _%t420237%_
                         _%xt420287%_)))
                 '#f
                 (let () (declare (not safe)) (_%lp420239%_ _%rest420261%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (let ()
                                               (declare (not safe))
                                               (_%lp420239%_
                                                _%rest420261%_))))))
                                 (if (pair? _%$%type-info420263420275%_)
                                     (let ((_%$%hd420268420303%_
                                            (##car _%$%type-info420263420275%_))
                                           (_%$%tl420269420305%_
                                            (##cdr _%$%type-info420263420275%_)))
                                       (let ((_%xid420308%_
                                              _%$%hd420268420303%_))
                                         (if (pair? _%$%tl420269420305%_)
                                             (let ((_%$%hd420270420310%_
                                                    (##car _%$%tl420269420305%_))
                                                   (_%$%tl420271420312%_
                                                    (##cdr _%$%tl420269420305%_)))
                                               (let ((_%xt420315%_
                                                      _%$%hd420270420310%_))
                                                 (if (pair? _%$%tl420271420312%_)
                                                     (let ((_%$%hd420272420317%_
                                                            (##car _%$%tl420271420312%_))
                                                           (_%$%tl420273420319%_
                                                            (##cdr _%$%tl420271420312%_)))
                                                       (let ((_%val420322%_
                                                              _%$%hd420272420317%_))
                                                         (if (null? _%$%tl420273420319%_)
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (_%$%K420267420300%_
                        _%val420322%_
                        _%xt420315%_
                        _%xid420308%_))
                     (let () (declare (not safe)) (_%$%else420265420283%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%else420265420283%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else420265420283%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%else420265420283%_)))))))
                       (if (pair? _%$%rest420242420250%_)
                           (let ((_%$%hd420247420327%_
                                  (##car _%$%rest420242420250%_))
                                 (_%$%tl420248420329%_
                                  (##cdr _%$%rest420242420250%_)))
                             (let* ((_%type-info420332%_ _%$%hd420247420327%_)
                                    (_%rest420334%_ _%$%tl420248420329%_))
                               (declare (not safe))
                               (_%$%K420246420324%_
                                _%rest420334%_
                                _%type-info420332%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%else420244420258%_)))))))
                (_%assert-count419253%_
                 (lambda (_%id420132%_ _%sym420133%_ _%count420134%_)
                   (let _%lp420136%_ ((_%rest420138%_ _%env-type419232%_))
                     (let* ((_%$%rest420139420147%_ _%rest420138%_)
                            (_%$%else420141420155%_ (lambda () '#!void))
                            (_%$%K420143420224%_
                             (lambda (_%rest420158%_ _%type-info420159%_)
                               (let* ((_%$%type-info420160420174%_
                                       _%type-info420159%_)
                                      (_%$%else420162420182%_
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (_%lp420136%_ _%rest420158%_))))
                                      (_%$%K420164420193%_
                                       (lambda (_%val420185%_
                                                _%xcount420186%_
                                                _%xsym420187%_
                                                _%xid420188%_)
                                         (if (and (eq? _%sym420133%_
                                                       _%xsym420187%_)
                                                  (let ()
                                                    (##fast-call
                                                     gxc#compile-free-identifier=?
                                                     _%id420132%_
                                                     _%xid420188%_)))
                                             (if _%val420185%_
                                                 (fx= _%count420134%_
                                                      _%xcount420186%_)
                                                 (if (fx= _%count420134%_
                                                          _%xcount420186%_)
                                                     '#f
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%lp420136%_
                                                        _%rest420158%_))))
                                             (let ()
                                               (declare (not safe))
                                               (_%lp420136%_
                                                _%rest420158%_))))))
                                 (if (pair? _%$%type-info420160420174%_)
                                     (let ((_%$%hd420165420196%_
                                            (##car _%$%type-info420160420174%_))
                                           (_%$%tl420166420198%_
                                            (##cdr _%$%type-info420160420174%_)))
                                       (let ((_%xid420201%_
                                              _%$%hd420165420196%_))
                                         (if (pair? _%$%tl420166420198%_)
                                             (let ((_%$%hd420167420203%_
                                                    (##car _%$%tl420166420198%_))
                                                   (_%$%tl420168420205%_
                                                    (##cdr _%$%tl420166420198%_)))
                                               (let ((_%xsym420208%_
                                                      _%$%hd420167420203%_))
                                                 (if (pair? _%$%tl420168420205%_)
                                                     (let ((_%$%hd420169420210%_
                                                            (##car _%$%tl420168420205%_))
                                                           (_%$%tl420170420212%_
                                                            (##cdr _%$%tl420168420205%_)))
                                                       (let ((_%xcount420215%_
                                                              _%$%hd420169420210%_))
                                                         (if (pair? _%$%tl420170420212%_)
                                                             (let ((_%$%hd420171420217%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##car _%$%tl420170420212%_))
                           (_%$%tl420172420219%_ (##cdr _%$%tl420170420212%_)))
                       (let ((_%val420222%_ _%$%hd420171420217%_))
                         (if (null? _%$%tl420172420219%_)
                             (let ()
                               (declare (not safe))
                               (_%$%K420164420193%_
                                _%val420222%_
                                _%xcount420215%_
                                _%xsym420208%_
                                _%xid420201%_))
                             (let ()
                               (declare (not safe))
                               (_%$%else420162420182%_)))))
                     (let () (declare (not safe)) (_%$%else420162420182%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%else420162420182%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else420162420182%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%else420162420182%_)))))))
                       (if (pair? _%$%rest420139420147%_)
                           (let ((_%$%hd420144420227%_
                                  (##car _%$%rest420139420147%_))
                                 (_%$%tl420145420229%_
                                  (##cdr _%$%rest420139420147%_)))
                             (let* ((_%type-info420232%_ _%$%hd420144420227%_)
                                    (_%rest420234%_ _%$%tl420145420229%_))
                               (declare (not safe))
                               (_%$%K420143420224%_
                                _%rest420234%_
                                _%type-info420232%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%else420141420155%_)))))))
                (_%assert-eqf419254%_
                 (lambda (_%id420019%_ _%sym420020%_ _%datum420021%_)
                   (letrec ((_%eqf420023%_
                             (lambda (_%sym420127%_)
                               (let ((_%$e420129%_ _%sym420127%_))
                                 (if (eq? 'eq? _%$e420129%_)
                                     eq?
                                     (if (eq? 'eqv? _%$e420129%_)
                                         eqv?
                                         (if (eq? 'equal? _%$e420129%_)
                                             equal?
                                             (if (eq? 'free-identifier=?
                                                      _%$e420129%_)
                                                 gxc#compile-free-identifier=?
                                                 (if (eq? 'stx-eq?
                                                          _%$e420129%_)
                                                     gx#stx-eq?
                                                     (let ()
                                                       (declare (not safe))
                                                       (gxc#raise-compile-error
                                                        '"Unexpected eqf symbol"
                                                        _%body418993%_
                                                        _%sym420127%_)))))))))))
                     (let _%lp420025%_ ((_%rest420027%_ _%env-type419232%_))
                       (let* ((_%$%rest420028420036%_ _%rest420027%_)
                              (_%$%else420030420044%_ (lambda () '#!void))
                              (_%$%K420032420115%_
                               (lambda (_%rest420047%_ _%type-info420048%_)
                                 (let* ((_%$%type-info420049420063%_
                                         _%type-info420048%_)
                                        (_%$%else420051420071%_
                                         (lambda ()
                                           (let ()
                                             (declare (not safe))
                                             (_%lp420025%_ _%rest420047%_))))
                                        (_%$%K420053420084%_
                                         (lambda (_%val420074%_
                                                  _%xdatum420075%_
                                                  _%xsym420076%_
                                                  _%xid420077%_)
                                           (if (and (eq? _%sym420020%_
                                                         _%xsym420076%_)
                                                    (let ()
                                                      (##fast-call
                                                       gxc#compile-free-identifier=?
                                                       _%id420019%_
                                                       _%xid420077%_)))
                                               (let ((_%=?420079%_
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%eqf420023%_
                                                         _%sym420020%_))))
                                                 (if _%val420074%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%=?420079%_
                                                        _%datum420021%_
                                                        _%xdatum420075%_))
                                                     (if (let ()
                                                           (declare (not safe))
                                                           (_%=?420079%_
                                                            _%datum420021%_
                                                            _%xdatum420075%_))
                                                         '#f
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%lp420025%_
                                                            _%rest420047%_)))))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%lp420025%_
                                                  _%rest420047%_))))))
                                   (if (pair? _%$%type-info420049420063%_)
                                       (let ((_%$%hd420054420087%_
                                              (##car _%$%type-info420049420063%_))
                                             (_%$%tl420055420089%_
                                              (##cdr _%$%type-info420049420063%_)))
                                         (let ((_%xid420092%_
                                                _%$%hd420054420087%_))
                                           (if (pair? _%$%tl420055420089%_)
                                               (let ((_%$%hd420056420094%_
                                                      (##car _%$%tl420055420089%_))
                                                     (_%$%tl420057420096%_
                                                      (##cdr _%$%tl420055420089%_)))
                                                 (let ((_%xsym420099%_
                                                        _%$%hd420056420094%_))
                                                   (if (pair? _%$%tl420057420096%_)
                                                       (let ((_%$%hd420058420101%_
                                                              (##car _%$%tl420057420096%_))
                                                             (_%$%tl420059420103%_
                                                              (##cdr _%$%tl420057420096%_)))
                                                         (let ((_%xdatum420106%_
                                                                _%$%hd420058420101%_))
                                                           (if (pair? _%$%tl420059420103%_)
                                                               (let ((_%$%hd420060420108%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##car _%$%tl420059420103%_))
                             (_%$%tl420061420110%_
                              (##cdr _%$%tl420059420103%_)))
                         (let ((_%val420113%_ _%$%hd420060420108%_))
                           (if (null? _%$%tl420061420110%_)
                               (let ()
                                 (declare (not safe))
                                 (_%$%K420053420084%_
                                  _%val420113%_
                                  _%xdatum420106%_
                                  _%xsym420099%_
                                  _%xid420092%_))
                               (let ()
                                 (declare (not safe))
                                 (_%$%else420051420071%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%else420051420071%_)))))
               (let () (declare (not safe)) (_%$%else420051420071%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%else420051420071%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%else420051420071%_)))))))
                         (if (pair? _%$%rest420028420036%_)
                             (let ((_%$%hd420033420118%_
                                    (##car _%$%rest420028420036%_))
                                   (_%$%tl420034420120%_
                                    (##cdr _%$%rest420028420036%_)))
                               (let* ((_%type-info420123%_
                                       _%$%hd420033420118%_)
                                      (_%rest420125%_ _%$%tl420034420120%_))
                                 (declare (not safe))
                                 (_%$%K420032420115%_
                                  _%rest420125%_
                                  _%type-info420123%_)))
                             (let ()
                               (declare (not safe))
                               (_%$%else420030420044%_))))))))
                (_%bind-e__426673426674%_
                 (lambda (_%bind419922%_ _%body419923%_ _%continue419924%_)
                   (let _%lp419926%_ ((_%rest419928%_ _%bind419922%_)
                                      (_%subst419929%_ '())
                                      (_%locals419930%_ '())
                                      (_%env419931%_ _%env-bind419233%_))
                     (let* ((_%$%rest419932419940%_ _%rest419928%_)
                            (_%$%else419934419954%_
                             (lambda ()
                               (let* ((_%body419948%_
                                       (if (null? _%subst419929%_)
                                           _%body419923%_
                                           (let ()
                                             (##fast-call
                                              gxc#apply-expression-subst*__%
                                              '#f
                                              _%subst419929%_
                                              _%body419923%_))))
                                      (_%body419951%_
                                       (let ((__tmp429889
                                              (lambda ()
                                                (_%continue419924%_
                                                 _%body419948%_))))
                                         (declare (not safe))
                                         (_%do-bind!419246%_
                                          _%env419931%_
                                          __tmp429889))))
                                 (if (null? _%locals419930%_)
                                     _%body419951%_
                                     (cons '%#let-values
                                           (cons _%locals419930%_
                                                 (cons _%body419951%_
                                                       '())))))))
                            (_%$%K419936419995%_
                             (lambda (_%rest419957%_ _%bind419958%_)
                               (let* ((_%$%bind419959419966%_ _%bind419958%_)
                                      (_%$%E419961419969%_
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (error '"No clause matching"
                                                  _%$%bind419959419966%_
                                                  '([id . expr])))
                                         '#!void))
                                      (_%$%K419962419983%_
                                       (lambda (_%expr419972%_ _%id419973%_)
                                         (let* ((_%sexpr419975%_
                                                 (gxc#apply-generate-runtime-repr
                                                  _%expr419972%_))
                                                (_%$e419977%_
                                                 (let ()
                                                   (##fast-call
                                                    aget__0
                                                    _%sexpr419975%_
                                                    _%env-bind419233%_))))
                                           (if _%$e419977%_
                                               (let* ((_%xid419980%_
                                                       _%$e419977%_)
                                                      (__tmp429890
                                                       (cons (cons _%id419973%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%xid419980%_)
                     _%subst419929%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%lp419926%_
                                                  _%rest419957%_
                                                  __tmp429890
                                                  _%locals419930%_
                                                  _%env419931%_))
                                               (let ((__tmp429892
                                                      (cons (cons (cons _%id419973%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '())
                          (cons _%expr419972%_ '()))
                    _%locals419930%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (__tmp429891
                                                      (cons (cons _%sexpr419975%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%id419973%_)
                    _%env419931%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%lp419926%_
                                                  _%rest419957%_
                                                  _%subst419929%_
                                                  __tmp429892
                                                  __tmp429891)))))))
                                 (if (pair? _%$%bind419959419966%_)
                                     (let ((_%$%hd419963419986%_
                                            (##car _%$%bind419959419966%_))
                                           (_%$%tl419964419988%_
                                            (##cdr _%$%bind419959419966%_)))
                                       (let* ((_%id419991%_
                                               _%$%hd419963419986%_)
                                              (_%expr419993%_
                                               _%$%tl419964419988%_))
                                         (declare (not safe))
                                         (_%$%K419962419983%_
                                          _%expr419993%_
                                          _%id419991%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E419961419969%_)))))))
                       (if (pair? _%$%rest419932419940%_)
                           (let ((_%$%hd419937419998%_
                                  (##car _%$%rest419932419940%_))
                                 (_%$%tl419938420000%_
                                  (##cdr _%$%rest419932419940%_)))
                             (let* ((_%bind420003%_ _%$%hd419937419998%_)
                                    (_%rest420005%_ _%$%tl419938420000%_))
                               (declare (not safe))
                               (_%$%K419936419995%_
                                _%rest420005%_
                                _%bind420003%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%else419934419954%_)))))))
                (_%bind-e__0__426675426676%_
                 (lambda (_%bind420010%_ _%body420011%_)
                   (let ((_%continue420013%_ _%optimize-e419248%_))
                     (declare (not safe))
                     (_%bind-e__426673426674%_
                      _%bind420010%_
                      _%body420011%_
                      _%continue420013%_))))
                (_%bind-e419255%_
                 (lambda (_g429893_
                          _g429894_
                          #!optional
                          (_g429895_ '#!missing-argument))
                   (cond ((##eq? _g429895_ '#!missing-argument)
                          ((lambda (_%bind420010%_ _%body420011%_)
                             (let ()
                               (declare (not safe))
                               (_%bind-e__0__426675426676%_
                                _%bind420010%_
                                _%body420011%_)))
                           _g429893_
                           _g429894_))
                         (else
                          ((lambda (_%bind420015%_
                                    _%body420016%_
                                    _%continue420017%_)
                             (let ()
                               (declare (not safe))
                               (_%bind-e__426673426674%_
                                _%bind420015%_
                                _%body420016%_
                                _%continue420017%_)))
                           _g429893_
                           _g429894_
                           _g429895_)))))
                (_%lookup-block419256%_
                 (lambda (_%id419919%_)
                   (if (pair? _%block-index419235%_)
                       (let ((__tmp429896
                              (let ()
                                (##fast-call
                                 gxc#identifier-symbol
                                 _%id419919%_))))
                         (##fast-call
                          agetq__0
                          __tmp429896
                          _%block-index419235%_))
                       '#f)))
                (_%inline-block419257%_
                 (lambda (_%block419711%_ _%args419712%_)
                   (let* ((_%kont419714%_ (caddr _%block419711%_))
                          (_%$%g419716419742%_
                           (lambda (_%$%g419717419739%_)
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g419717419739%_))))
                          (_%$%g419715419916%_
                           (lambda (_%$%g419717419745%_)
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%g419717419745%_))
                                 (let ((_%$%e419720419747%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%g419717419745%_))))
                                   (let ((_%$%hd419721419750%_
                                          (##car _%$%e419720419747%_))
                                         (_%$%tl419722419752%_
                                          (##cdr _%$%e419720419747%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#identifier?
                                            _%$%hd419721419750%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-eq?
                                                '%#lambda
                                                _%$%hd419721419750%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl419722419752%_))
                                                 (let ((_%$%e419723419755%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl419722419752%_))))
                                                   (let ((_%$%hd419724419758%_
                                                          (##car _%$%e419723419755%_))
                                                         (_%$%tl419725419760%_
                                                          (##cdr _%$%e419723419755%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair/null?
                                                            _%$%hd419724419758%_))
                                                         (let ((_g429897_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#syntax-split-splice
                           _%$%hd419724419758%_
                           '0))))
                   (begin
                     #!void
                     (let ((_%$%target419726419763%_
                            (##values-ref _g429897_ 0))
                           (_%$%tl419728419765%_ (##values-ref _g429897_ 1)))
                       (if (let ()
                             (##fast-call gx#stx-null? _%$%tl419728419765%_))
                           (letrec ((_%$%loop419729419768%_
                                     (lambda (_%$%hd419727419771%_
                                              _%$%id419733419773%_)
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%hd419727419771%_))
                                           (let ((_%$%e419730419775%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%hd419727419771%_))))
                                             (let ((_%$%lp-hd419731419778%_
                                                    (##car _%$%e419730419775%_))
                                                   (_%$%lp-tl419732419780%_
                                                    (##cdr _%$%e419730419775%_)))
                                               (let ((__tmp429898
                                                      (cons _%$%lp-hd419731419778%_
                                                            _%$%id419733419773%_)))
                                                 (declare (not safe))
                                                 (_%$%loop419729419768%_
                                                  _%$%lp-tl419732419780%_
                                                  __tmp429898))))
                                           (let ((_%$%id419734419783%_
                                                  (reverse _%$%id419733419773%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl419725419760%_))
                                                 (let ((_%$%e419735419785%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl419725419760%_))))
                                                   (let ((_%$%hd419736419788%_
                                                          (##car _%$%e419735419785%_))
                                                         (_%$%tl419737419790%_
                                                          (##cdr _%$%e419735419785%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl419737419790%_))
                                                         (if (null? (let ((__tmp429899
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   (lambda (_%$%g419813419816%_
                                            _%$%g419814419818%_)
                                     (cons _%$%g419813419816%_
                                           _%$%g419814419818%_))))
                              (##fast-call
                               foldr__0
                               __tmp429899
                               '()
                               _%$%id419734419783%_)))
                     _%$%hd419736419788%_
                     (let ((_%cached419853%_
                            (let* ((_%h419827%_ _%inline-cache419236%_)
                                   (_%key419830%_ _%block419711%_)
                                   (_%key419851%_
                                    (let ((_%owner419843%_ _%h419827%_)
                                          (_%candidate419845%_ _%key419830%_))
                                      _%candidate419845%_)))
                              (##fast-call
                               __hash-get
                               _%h419827%_
                               _%key419851%_))))
                       (if (and _%cached419853%_
                                (let ((__tmp429900 (car _%cached419853%_)))
                                  (##fast-call
                                   andmap__1
                                   eq?
                                   __tmp429900
                                   _%args419712%_)))
                           (cdr _%cached419853%_)
                           (let* ((_%subst419862%_
                                   (map cons
                                        (let ((__tmp429901
                                               (lambda (_%$%g419854419857%_
                                                        _%$%g419855419859%_)
                                                 (cons _%$%g419854419857%_
                                                       _%$%g419855419859%_))))
                                          (##fast-call
                                           foldr__0
                                           __tmp429901
                                           '()
                                           _%$%id419734419783%_))
                                        _%args419712%_))
                                  (_%body419864%_
                                   (let ()
                                     (##fast-call
                                      gxc#apply-expression-subst*__%
                                      '#f
                                      _%subst419862%_
                                      _%$%hd419736419788%_))))
                             (let* ((_%h419876%_ _%inline-cache419236%_)
                                    (_%key419879%_ _%block419711%_)
                                    (_%value419882%_
                                     (cons _%args419712%_ _%body419864%_))
                                    (_%key419904%_
                                     (let ((_%owner419896%_ _%h419876%_)
                                           (_%candidate419898%_ _%key419879%_))
                                       _%candidate419898%_))
                                    (_%value419914%_
                                     (let ((_%owner419906%_ _%h419876%_)
                                           (_%candidate419908%_
                                            _%value419882%_))
                                       _%candidate419908%_)))
                               (##fast-call
                                __hash-put!
                                _%h419876%_
                                _%key419904%_
                                _%value419914%_))
                             _%body419864%_))))
                 (let ()
                   (declare (not safe))
                   (_%$%g419716419742%_ _%$%g419717419745%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g419716419742%_
                                                    _%$%g419717419745%_))))))))
                             (let ()
                               (declare (not safe))
                               (_%$%loop419729419768%_
                                _%$%target419726419763%_
                                '())))
                           (let ()
                             (declare (not safe))
                             (_%$%g419716419742%_ _%$%g419717419745%_))))))
                 (let ()
                   (declare (not safe))
                   (_%$%g419716419742%_ _%$%g419717419745%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g419716419742%_
                                                    _%$%g419717419745%_)))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g419716419742%_
                                                _%$%g419717419745%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g419716419742%_
                                            _%$%g419717419745%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g419716419742%_
                                    _%$%g419717419745%_))))))
                     (declare (not safe))
                     (_%$%g419715419916%_ _%kont419714%_))))
                (_%nonlinear-block?419258%_
                 (lambda (_%block419262%_)
                   (letrec ((_%nonlinear-expr?419264%_
                             (lambda (_%expr419370%_)
                               (let* ((_%__stx428746428747%_ _%expr419370%_)
                                      (_%$%g419376419442%_
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx428746428747%_)))))
                                 (let ((_%__kont428748428749%_ (lambda () '#t))
                                       (_%__kont428750428751%_
                                        (lambda (_%$%g419381419641%_)
                                          (let* ((_%__stx428728428729%_
                                                  _%$%g419381419641%_)
                                                 (_%$%g419659419668%_
                                                  (lambda ()
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%__stx428728428729%_)))))
                                            (let ((_%__kont428730428731%_
                                                   (lambda () '#f))
                                                  (_%__kont428732428733%_
                                                   (lambda () '#t)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%__stx428728428729%_))
                                                  (let ((_%$%e419661419680%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%__stx428728428729%_))))
                                                    (let ((_%$%tl419663419685%_
                                                           (##cdr _%$%e419661419680%_))
                                                          (_%$%hd419662419683%_
                                                           (##car _%$%e419661419680%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#identifier?
                                                             _%$%hd419662419683%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-eq?
                         '%#call
                         _%$%hd419662419683%_))
                      (_%__kont428730428731%_)
                      (_%__kont428732428733%_))
                  (_%__kont428732428733%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont428732428733%_))))))
                                       (_%__kont428754428755%_
                                        (lambda (_%$%g419413419539%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%nonlinear-expr?419264%_
                                             _%$%g419413419539%_))))
                                       (_%__kont428756428757%_
                                        (lambda (_%$%g419423419486%_
                                                 _%$%g419424419487%_
                                                 _%$%g419425419488%_)
                                          (let ((_%$e419507%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%nonlinear-expr?419264%_
                                                    _%$%g419424419487%_))))
                                            (if _%$e419507%_
                                                _%$e419507%_
                                                (let ()
                                                  (declare (not safe))
                                                  (_%nonlinear-expr?419264%_
                                                   _%$%g419423419486%_))))))
                                       (_%__kont428758428759%_
                                        (lambda () '#f)))
                                   (let* ((_%__match428825428826%_
                                           (lambda (_%$%e419426419454%_
                                                    _%$%hd419427419457%_
                                                    _%$%tl419428419459%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-eq?
                                                    '%#if
                                                    _%$%hd419427419457%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl419428419459%_))
                                                     (let ((_%$%e419429419462%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl419428419459%_))))
                                                       (let ((_%$%tl419431419467%_
                                                              (##cdr _%$%e419429419462%_))
                                                             (_%$%hd419430419465%_
                                                              (##car _%$%e419429419462%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl419431419467%_))
                                                             (let ((_%$%e419432419470%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl419431419467%_))))
                       (let ((_%$%tl419434419475%_ (##cdr _%$%e419432419470%_))
                             (_%$%hd419433419473%_
                              (##car _%$%e419432419470%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl419434419475%_))
                             (let ((_%$%e419435419478%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl419434419475%_))))
                               (let ((_%$%tl419437419483%_
                                      (##cdr _%$%e419435419478%_))
                                     (_%$%hd419436419481%_
                                      (##car _%$%e419435419478%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl419437419483%_))
                                     (_%__kont428756428757%_
                                      _%$%hd419436419481%_
                                      _%$%hd419433419473%_
                                      _%$%hd419430419465%_)
                                     (_%__kont428758428759%_))))
                             (_%__kont428758428759%_))))
                     (_%__kont428758428759%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont428758428759%_))
                                                 (_%__kont428758428759%_))))
                                          (_%__match428809428810%_
                                           (lambda (_%$%e419414419515%_
                                                    _%$%hd419415419518%_
                                                    _%$%tl419416419520%_
                                                    _%$%e419417419523%_
                                                    _%$%hd419418419526%_
                                                    _%$%tl419419419528%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl419419419528%_))
                                                 (let ((_%$%e419420419531%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl419419419528%_))))
                                                   (let ((_%$%tl419422419536%_
                                                          (##cdr _%$%e419420419531%_))
                                                         (_%$%hd419421419534%_
                                                          (##car _%$%e419420419531%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl419422419536%_))
                                                         (_%__kont428754428755%_
                                                          _%$%hd419421419534%_)
                                                         (_%__kont428758428759%_))))
                                                 (_%__kont428758428759%_))))
                                          (_%__match428793428794%_
                                           (lambda (_%$%e419382419557%_
                                                    _%$%hd419383419560%_
                                                    _%$%tl419384419562%_
                                                    _%$%e419385419565%_
                                                    _%$%hd419386419568%_
                                                    _%$%tl419387419570%_
                                                    _%__splice428752428753%_
                                                    _%$%target419388419573%_
                                                    _%$%tl419390419575%_)
                                             (letrec ((_%$%loop419391419578%_
                                                       (lambda (_%$%hd419389419581%_)
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%hd419389419581%_))
                                                             (let ((_%$%e419392419584%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%hd419389419581%_))))
                       (let ((_%$%lp-tl419394419589%_
                              (##cdr _%$%e419392419584%_))
                             (_%$%lp-hd419393419587%_
                              (##car _%$%e419392419584%_)))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair?
                                _%$%lp-hd419393419587%_))
                             (let ((_%$%e419395419592%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%lp-hd419393419587%_))))
                               (let ((_%$%tl419397419597%_
                                      (##cdr _%$%e419395419592%_))
                                     (_%$%hd419396419595%_
                                      (##car _%$%e419395419592%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%hd419396419595%_))
                                     (let ((_%$%e419398419600%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%hd419396419595%_))))
                                       (let ((_%$%tl419400419605%_
                                              (##cdr _%$%e419398419600%_))
                                             (_%$%hd419399419603%_
                                              (##car _%$%e419398419600%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl419400419605%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl419397419597%_))
                                                 (let ((_%$%e419401419608%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl419397419597%_))))
                                                   (let ((_%$%tl419403419613%_
                                                          (##cdr _%$%e419401419608%_))
                                                         (_%$%hd419402419611%_
                                                          (##car _%$%e419401419608%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd419402419611%_))
                                                         (let ((_%$%e419404419616%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd419402419611%_))))
                   (let ((_%$%tl419406419621%_ (##cdr _%$%e419404419616%_))
                         (_%$%hd419405419619%_ (##car _%$%e419404419616%_)))
                     (if (let ()
                           (##fast-call gx#identifier? _%$%hd419405419619%_))
                         (if (let ()
                               (##fast-call
                                gx#stx-eq?
                                '%#ref
                                _%$%hd419405419619%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl419406419621%_))
                                 (let ((_%$%e419407419624%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl419406419621%_))))
                                   (let ((_%$%tl419409419629%_
                                          (##cdr _%$%e419407419624%_))
                                         (_%$%hd419408419627%_
                                          (##car _%$%e419407419624%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl419409419629%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl419403419613%_))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%loop419391419578%_
                                                _%$%lp-tl419394419589%_))
                                             (_%__match428809428810%_
                                              _%$%e419382419557%_
                                              _%$%hd419383419560%_
                                              _%$%tl419384419562%_
                                              _%$%e419385419565%_
                                              _%$%hd419386419568%_
                                              _%$%tl419387419570%_))
                                         (_%__match428809428810%_
                                          _%$%e419382419557%_
                                          _%$%hd419383419560%_
                                          _%$%tl419384419562%_
                                          _%$%e419385419565%_
                                          _%$%hd419386419568%_
                                          _%$%tl419387419570%_))))
                                 (_%__match428809428810%_
                                  _%$%e419382419557%_
                                  _%$%hd419383419560%_
                                  _%$%tl419384419562%_
                                  _%$%e419385419565%_
                                  _%$%hd419386419568%_
                                  _%$%tl419387419570%_))
                             (_%__match428809428810%_
                              _%$%e419382419557%_
                              _%$%hd419383419560%_
                              _%$%tl419384419562%_
                              _%$%e419385419565%_
                              _%$%hd419386419568%_
                              _%$%tl419387419570%_))
                         (_%__match428809428810%_
                          _%$%e419382419557%_
                          _%$%hd419383419560%_
                          _%$%tl419384419562%_
                          _%$%e419385419565%_
                          _%$%hd419386419568%_
                          _%$%tl419387419570%_))))
                 (_%__match428809428810%_
                  _%$%e419382419557%_
                  _%$%hd419383419560%_
                  _%$%tl419384419562%_
                  _%$%e419385419565%_
                  _%$%hd419386419568%_
                  _%$%tl419387419570%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__match428809428810%_
                                                  _%$%e419382419557%_
                                                  _%$%hd419383419560%_
                                                  _%$%tl419384419562%_
                                                  _%$%e419385419565%_
                                                  _%$%hd419386419568%_
                                                  _%$%tl419387419570%_))
                                             (_%__match428809428810%_
                                              _%$%e419382419557%_
                                              _%$%hd419383419560%_
                                              _%$%tl419384419562%_
                                              _%$%e419385419565%_
                                              _%$%hd419386419568%_
                                              _%$%tl419387419570%_))))
                                     (_%__match428809428810%_
                                      _%$%e419382419557%_
                                      _%$%hd419383419560%_
                                      _%$%tl419384419562%_
                                      _%$%e419385419565%_
                                      _%$%hd419386419568%_
                                      _%$%tl419387419570%_))))
                             (_%__match428809428810%_
                              _%$%e419382419557%_
                              _%$%hd419383419560%_
                              _%$%tl419384419562%_
                              _%$%e419385419565%_
                              _%$%hd419386419568%_
                              _%$%tl419387419570%_))))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%tl419387419570%_))
                         (let ((_%$%e419410419633%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl419387419570%_))))
                           (let ((_%$%tl419412419638%_
                                  (##cdr _%$%e419410419633%_))
                                 (_%$%hd419411419636%_
                                  (##car _%$%e419410419633%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl419412419638%_))
                                 (_%__kont428750428751%_ _%$%hd419411419636%_)
                                 (_%__kont428758428759%_))))
                         (_%__kont428758428759%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%loop419391419578%_
                                                  _%$%target419388419573%_)))))
                                          (_%__match428777428778%_
                                           (lambda (_%$%e419382419557%_
                                                    _%$%hd419383419560%_
                                                    _%$%tl419384419562%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-eq?
                                                    '%#let-values
                                                    _%$%hd419383419560%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl419384419562%_))
                                                     (let ((_%$%e419385419565%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl419384419562%_))))
                                                       (let ((_%$%tl419387419570%_
                                                              (##cdr _%$%e419385419565%_))
                                                             (_%$%hd419386419568%_
                                                              (##car _%$%e419385419565%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair/null?
                                                                _%$%hd419386419568%_))
                                                             (let ((_%__splice428752428753%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call
                               gx#syntax-split-splice->vector
                               _%$%hd419386419568%_
                               '0))))
                       (let ((_%$%tl419390419575%_
                              (##vector-ref _%__splice428752428753%_ '1))
                             (_%$%target419388419573%_
                              (##vector-ref _%__splice428752428753%_ '0)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl419390419575%_))
                             (_%__match428793428794%_
                              _%$%e419382419557%_
                              _%$%hd419383419560%_
                              _%$%tl419384419562%_
                              _%$%e419385419565%_
                              _%$%hd419386419568%_
                              _%$%tl419387419570%_
                              _%__splice428752428753%_
                              _%$%target419388419573%_
                              _%$%tl419390419575%_)
                             (_%__match428809428810%_
                              _%$%e419382419557%_
                              _%$%hd419383419560%_
                              _%$%tl419384419562%_
                              _%$%e419385419565%_
                              _%$%hd419386419568%_
                              _%$%tl419387419570%_))))
                     (_%__match428809428810%_
                      _%$%e419382419557%_
                      _%$%hd419383419560%_
                      _%$%tl419384419562%_
                      _%$%e419385419565%_
                      _%$%hd419386419568%_
                      _%$%tl419387419570%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont428758428759%_))
                                                 (_%__match428825428826%_
                                                  _%$%e419382419557%_
                                                  _%$%hd419383419560%_
                                                  _%$%tl419384419562%_)))))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%__stx428746428747%_))
                                         (let ((_%$%e419378419698%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%__stx428746428747%_))))
                                           (let ((_%$%tl419380419703%_
                                                  (##cdr _%$%e419378419698%_))
                                                 (_%$%hd419379419701%_
                                                  (##car _%$%e419378419698%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#identifier?
                                                    _%$%hd419379419701%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-eq?
                                                        '%#letrec-values
                                                        _%$%hd419379419701%_))
                                                     (_%__kont428748428749%_)
                                                     (_%__match428777428778%_
                                                      _%$%e419378419698%_
                                                      _%$%hd419379419701%_
                                                      _%$%tl419380419703%_))
                                                 (_%__kont428758428759%_))))
                                         (_%__kont428758428759%_))))))))
                     (let* ((_%kont419266%_ (caddr _%block419262%_))
                            (_%$%g419268419294%_
                             (lambda (_%$%g419269419291%_)
                               (let ()
                                 (declare (not safe))
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%$%g419269419291%_))))
                            (_%$%g419267419367%_
                             (lambda (_%$%g419269419297%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%g419269419297%_))
                                   (let ((_%$%e419272419299%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%g419269419297%_))))
                                     (let ((_%$%hd419273419302%_
                                            (##car _%$%e419272419299%_))
                                           (_%$%tl419274419304%_
                                            (##cdr _%$%e419272419299%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#identifier?
                                              _%$%hd419273419302%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-eq?
                                                  '%#lambda
                                                  _%$%hd419273419302%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl419274419304%_))
                                                   (let ((_%$%e419275419307%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl419274419304%_))))
                                                     (let ((_%$%hd419276419310%_
                                                            (##car _%$%e419275419307%_))
                                                           (_%$%tl419277419312%_
                                                            (##cdr _%$%e419275419307%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair/null?
                                                              _%$%hd419276419310%_))
                                                           (let ((_g429902_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call
                             gx#syntax-split-splice
                             _%$%hd419276419310%_
                             '0))))
                     (begin
                       #!void
                       (let ((_%$%target419278419315%_
                              (##values-ref _g429902_ 0))
                             (_%$%tl419280419317%_ (##values-ref _g429902_ 1)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl419280419317%_))
                             (letrec ((_%$%loop419281419320%_
                                       (lambda (_%$%hd419279419323%_
                                                _%$%id419285419325%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd419279419323%_))
                                             (let ((_%$%e419282419327%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd419279419323%_))))
                                               (let ((_%$%lp-hd419283419330%_
                                                      (##car _%$%e419282419327%_))
                                                     (_%$%lp-tl419284419332%_
                                                      (##cdr _%$%e419282419327%_)))
                                                 (let ((__tmp429903
                                                        (cons _%$%lp-hd419283419330%_
                                                              _%$%id419285419325%_)))
                                                   (declare (not safe))
                                                   (_%$%loop419281419320%_
                                                    _%$%lp-tl419284419332%_
                                                    __tmp429903))))
                                             (let ((_%$%id419286419335%_
                                                    (reverse _%$%id419285419325%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl419277419312%_))
                                                   (let ((_%$%e419287419337%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl419277419312%_))))
                                                     (let ((_%$%hd419288419340%_
                                                            (##car _%$%e419287419337%_))
                                                           (_%$%tl419289419342%_
                                                            (##cdr _%$%e419287419337%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl419289419342%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%nonlinear-expr?419264%_
                                                              _%$%hd419288419340%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%g419268419294%_
                                                              _%$%g419269419297%_)))))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g419268419294%_
                                                      _%$%g419269419297%_))))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%loop419281419320%_
                                  _%$%target419278419315%_
                                  '())))
                             (let ()
                               (declare (not safe))
                               (_%$%g419268419294%_ _%$%g419269419297%_))))))
                   (let ()
                     (declare (not safe))
                     (_%$%g419268419294%_ _%$%g419269419297%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g419268419294%_
                                                      _%$%g419269419297%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g419268419294%_
                                                  _%$%g419269419297%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g419268419294%_
                                              _%$%g419269419297%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g419268419294%_
                                      _%$%g419269419297%_))))))
                       (declare (not safe))
                       (_%$%g419267419367%_ _%kont419266%_))))))
        (let ((__tmp429904
               (lambda ()
                 (let ((__tmp429905
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (_%optimize-e419248%_ _%body418993%_)))))
                   (declare (not safe))
                   (_%do-bind419244%_ _%bind418995%_ __tmp429905)))))
          (declare (not safe))
          (_%do-assert419237%_ _%assert418994%_ __tmp429904)))))
  (define gxc#optimize-match-prune-blocks
    (lambda (_%blocks418834%_ _%konts418835%_)
      (letrec* ((_%rtab418837%_
                 (let () (declare (not safe)) (make-hash-table-eq))))
        (for-each
         (lambda (_%block418841%_)
           (let* ((_%stx418843%_ (caddr _%block418841%_))
                  (_%table418846%_ _%rtab418837%_)
                  (_%table418850%_ _%table418846%_))
             (##fast-call
              gxc#__apply-collect-runtime-refs__%
              '#f
              _%table418850%_
              _%stx418843%_)))
         _%konts418835%_)
        (let _%lp418858%_ ((_%rest418860%_ _%blocks418834%_) (_%r418861%_ '()))
          (let* ((_%$%rest418862418870%_ _%rest418860%_)
                 (_%$%else418864418878%_ (lambda () (reverse _%r418861%_)))
                 (_%$%K418866418981%_
                  (lambda (_%rest418881%_ _%block418882%_)
                    (let* ((_%$%block418883418894%_ _%block418882%_)
                           (_%$%E418885418898%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (error '"No clause matching"
                                       _%$%block418883418894%_
                                       '([name type kont . _])))
                              '#!void))
                           (_%$%K418886418959%_
                            (lambda (_%kont418901%_
                                     _%type418902%_
                                     _%name418903%_)
                              (if (let* ((_%h418919%_ _%rtab418837%_)
                                         (_%key418922%_
                                          (let ()
                                            (##fast-call
                                             gxc#identifier-symbol
                                             _%name418903%_)))
                                         (_%key418943%_
                                          (let ((_%owner418935%_ _%h418919%_)
                                                (_%candidate418937%_
                                                 _%key418922%_))
                                            _%candidate418937%_)))
                                    (##fast-call
                                     __hash-get
                                     _%h418919%_
                                     _%key418943%_))
                                  (begin
                                    (let* ((_%stx418945%_ _%kont418901%_)
                                           (_%table418948%_ _%rtab418837%_)
                                           (_%table418952%_ _%table418948%_))
                                      (##fast-call
                                       gxc#__apply-collect-runtime-refs__%
                                       '#f
                                       _%table418952%_
                                       _%stx418945%_))
                                    (let ((__tmp429906
                                           (cons _%block418882%_ _%r418861%_)))
                                      (declare (not safe))
                                      (_%lp418858%_
                                       _%rest418881%_
                                       __tmp429906)))
                                  (let ()
                                    (declare (not safe))
                                    (_%lp418858%_
                                     _%rest418881%_
                                     _%r418861%_))))))
                      (if (pair? _%$%block418883418894%_)
                          (let ((_%$%hd418887418962%_
                                 (##car _%$%block418883418894%_))
                                (_%$%tl418888418964%_
                                 (##cdr _%$%block418883418894%_)))
                            (let ((_%name418967%_ _%$%hd418887418962%_))
                              (if (pair? _%$%tl418888418964%_)
                                  (let ((_%$%hd418889418969%_
                                         (##car _%$%tl418888418964%_))
                                        (_%$%tl418890418971%_
                                         (##cdr _%$%tl418888418964%_)))
                                    (let ((_%type418974%_
                                           _%$%hd418889418969%_))
                                      (if (pair? _%$%tl418890418971%_)
                                          (let* ((_%$%hd418891418976%_
                                                  (##car _%$%tl418890418971%_))
                                                 (_%kont418979%_
                                                  _%$%hd418891418976%_))
                                            (declare (not safe))
                                            (_%$%K418886418959%_
                                             _%kont418979%_
                                             _%type418974%_
                                             _%name418967%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%E418885418898%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E418885418898%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%E418885418898%_)))))))
            (if (pair? _%$%rest418862418870%_)
                (let ((_%$%hd418867418984%_ (##car _%$%rest418862418870%_))
                      (_%$%tl418868418986%_ (##cdr _%$%rest418862418870%_)))
                  (let* ((_%block418989%_ _%$%hd418867418984%_)
                         (_%rest418991%_ _%$%tl418868418986%_))
                    (declare (not safe))
                    (_%$%K418866418981%_ _%rest418991%_ _%block418989%_)))
                (let () (declare (not safe)) (_%$%else418864418878%_))))))))
  (define gxc#optimize-match-fuse-restart-blocks
    (lambda (_%blocks418704%_ _%konts418705%_)
      (let* ((_%$%blocks418706418722%_ _%blocks418704%_)
             (_%$%else418708418730%_ (lambda () _%blocks418704%_))
             (_%$%K418710418802%_
              (lambda (_%rest418733%_ _%kont418734%_ _%name418735%_)
                (letrec* ((_%rtab418737%_
                           (let () (declare (not safe)) (make-hash-table-eq))))
                  (for-each
                   (lambda (_%block418745%_)
                     (let* ((_%stx418747%_ (caddr _%block418745%_))
                            (_%table418750%_ _%rtab418737%_)
                            (_%table418754%_ _%table418750%_))
                       (##fast-call
                        gxc#__apply-collect-runtime-refs__%
                        '#f
                        _%table418754%_
                        _%stx418747%_)))
                   _%konts418705%_)
                  (if (fx= (let* ((_%h418769%_ _%rtab418737%_)
                                  (_%key418772%_
                                   (let ()
                                     (##fast-call
                                      gxc#identifier-symbol
                                      _%name418735%_)))
                                  (_%key418793%_
                                   (let ((_%owner418785%_ _%h418769%_)
                                         (_%candidate418787%_ _%key418772%_))
                                     _%candidate418787%_)))
                             (##fast-call
                              __hash-ref__case0
                              _%h418769%_
                              _%key418793%_))
                           '1)
                      (let* ((_%rblock418797%_
                              (let ((__tmp429907
                                     (lambda (_%block418795%_)
                                       (let ((__tmp429909
                                              (cons _%name418735%_ '()))
                                             (__tmp429908
                                              (caddr _%block418795%_)))
                                         (##fast-call
                                          gxc#apply-find-var-refs__%
                                          '#f
                                          __tmp429909
                                          __tmp429908)))))
                                (##fast-call
                                 find
                                 __tmp429907
                                 _%konts418705%_)))
                             (_%assert418799%_
                              (gxc#optimize-match-assert-restart
                               _%rblock418797%_
                               _%name418735%_)))
                        (cons (cons _%name418735%_
                                    (cons 'restart:
                                          (cons _%kont418734%_
                                                (cons _%assert418799%_ '()))))
                              _%rest418733%_))
                      _%blocks418704%_)))))
        (if (pair? _%$%blocks418706418722%_)
            (let ((_%$%hd418711418805%_ (##car _%$%blocks418706418722%_))
                  (_%$%tl418712418807%_ (##cdr _%$%blocks418706418722%_)))
              (if (pair? _%$%hd418711418805%_)
                  (let ((_%$%hd418713418810%_ (##car _%$%hd418711418805%_))
                        (_%$%tl418714418812%_ (##cdr _%$%hd418711418805%_)))
                    (let ((_%name418815%_ _%$%hd418713418810%_))
                      (if (pair? _%$%tl418714418812%_)
                          (let ((_%$%hd418715418817%_
                                 (##car _%$%tl418714418812%_))
                                (_%$%tl418716418819%_
                                 (##cdr _%$%tl418714418812%_)))
                            (if (##eq? _%$%hd418715418817%_ 'restart:)
                                (if (pair? _%$%tl418716418819%_)
                                    (let ((_%$%hd418717418822%_
                                           (##car _%$%tl418716418819%_))
                                          (_%$%tl418718418824%_
                                           (##cdr _%$%tl418716418819%_)))
                                      (let ((_%kont418827%_
                                             _%$%hd418717418822%_))
                                        (if (pair? _%$%tl418718418824%_)
                                            (let ((_%$%tl418720418829%_
                                                   (##cdr _%$%tl418718418824%_)))
                                              (if (null? _%$%tl418720418829%_)
                                                  (let ((_%rest418832%_
                                                         _%$%tl418712418807%_))
                                                    (declare (not safe))
                                                    (_%$%K418710418802%_
                                                     _%rest418832%_
                                                     _%kont418827%_
                                                     _%name418815%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else418708418730%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else418708418730%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else418708418730%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else418708418730%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%else418708418730%_)))))
                  (let () (declare (not safe)) (_%$%else418708418730%_))))
            (let () (declare (not safe)) (_%$%else418708418730%_))))))
  (define gxc#optimize-match-assert-restart
    (lambda (_%block418106%_ _%name418107%_)
      (letrec ((_%assert-restart418109%_
                (lambda (_%expr418263%_ _%assert418264%_)
                  (let* ((_%__stx428850428851%_ _%expr418263%_)
                         (_%$%g418270418367%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx428850428851%_)))))
                    (let ((_%__kont428852428853%_
                           (lambda (_%$%g418272418679%_
                                    _%$%g418273418680%_
                                    _%$%g418274418681%_)
                             (let ((_%$e418698%_
                                    (let ((__tmp429910
                                           (cons (cons _%$%g418274418681%_ '#t)
                                                 _%assert418264%_)))
                                      (declare (not safe))
                                      (_%assert-restart418109%_
                                       _%$%g418273418680%_
                                       __tmp429910))))
                               (if _%$e418698%_
                                   _%$e418698%_
                                   (let ((__tmp429911
                                          (cons (cons _%$%g418274418681%_ '#f)
                                                _%assert418264%_)))
                                     (declare (not safe))
                                     (_%assert-restart418109%_
                                      _%$%g418272418679%_
                                      __tmp429911))))))
                          (_%__kont428854428855%_
                           (lambda (_%$%g418287418627%_)
                             (if (let ()
                                   (##fast-call
                                    gxc#compile-free-identifier=?
                                    _%$%g418287418627%_
                                    _%name418107%_))
                                 _%assert418264%_
                                 '#f)))
                          (_%__kont428856428857%_
                           (lambda (_%$%g418300418577%_)
                             (let ()
                               (declare (not safe))
                               (_%assert-restart418109%_
                                _%$%g418300418577%_
                                _%assert418264%_))))
                          (_%__kont428858428859%_
                           (lambda (_%$%g418310418503%_
                                    _%$%g418311418504%_
                                    _%$%g418312418505%_
                                    _%$%g418313418506%_
                                    _%$%g418314418507%_)
                             (let ()
                               (declare (not safe))
                               (_%assert-restart418109%_
                                _%$%g418312418505%_
                                _%assert418264%_))))
                          (_%__kont428864428865%_ (lambda () '#f)))
                      (let* ((_%__match429019429020%_
                              (lambda (_%$%e418315418379%_
                                       _%$%hd418316418382%_
                                       _%$%tl418317418384%_
                                       _%$%e418318418387%_
                                       _%$%hd418319418390%_
                                       _%$%tl418320418392%_
                                       _%$%e418321418395%_
                                       _%$%hd418322418398%_
                                       _%$%tl418323418400%_
                                       _%$%e418324418403%_
                                       _%$%hd418325418406%_
                                       _%$%tl418326418408%_
                                       _%$%e418327418411%_
                                       _%$%hd418328418414%_
                                       _%$%tl418329418416%_
                                       _%$%e418330418419%_
                                       _%$%hd418331418422%_
                                       _%$%tl418332418424%_
                                       _%$%e418333418427%_
                                       _%$%hd418334418430%_
                                       _%$%tl418335418432%_
                                       _%$%e418336418435%_
                                       _%$%hd418337418438%_
                                       _%$%tl418338418440%_
                                       _%__splice428860428861%_
                                       _%$%target418339418443%_
                                       _%$%tl418341418445%_)
                                (letrec ((_%$%loop418342418448%_
                                          (lambda (_%$%hd418340418451%_
                                                   _%$%id418346418453%_)
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd418340418451%_))
                                                (let ((_%$%e418343418455%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd418340418451%_))))
                                                  (let ((_%$%lp-tl418345418460%_
                                                         (##cdr _%$%e418343418455%_))
                                                        (_%$%lp-hd418344418458%_
                                                         (##car _%$%e418343418455%_)))
                                                    (let ((__tmp429912
                                                           (cons _%$%lp-hd418344418458%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%id418346418453%_)))
              (declare (not safe))
              (_%$%loop418342418448%_ _%$%lp-tl418345418460%_ __tmp429912))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%id418347418463%_
                                                       (reverse _%$%id418346418453%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl418338418440%_))
                                                      (let ((_%$%e418348418465%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl418338418440%_))))
                                                        (let ((_%$%tl418350418470%_
                                                               (##cdr _%$%e418348418465%_))
                                                              (_%$%hd418349418468%_
                                                               (##car _%$%e418348418465%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl418350418470%_))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl418332418424%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair/null?
                                 _%$%tl418323418400%_))
                              (let ((_%__splice428862428863%_
                                     (let ()
                                       (##fast-call
                                        gx#syntax-split-splice->vector
                                        _%$%tl418323418400%_
                                        '0))))
                                (let ((_%$%tl418353418475%_
                                       (##vector-ref
                                        _%__splice428862428863%_
                                        '1))
                                      (_%$%target418351418473%_
                                       (##vector-ref
                                        _%__splice428862428863%_
                                        '0)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl418353418475%_))
                                      (letrec ((_%$%loop418354418478%_
                                                (lambda (_%$%hd418352418481%_
                                                         _%$%bind418358418483%_)
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd418352418481%_))
                                                      (let ((_%$%e418355418485%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd418352418481%_))))
                                                        (let ((_%$%lp-tl418357418490%_
                                                               (##cdr _%$%e418355418485%_))
                                                              (_%$%lp-hd418356418488%_
                                                               (##car _%$%e418355418485%_)))
                                                          (let ((__tmp429913
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd418356418488%_
                               _%$%bind418358418483%_)))
                    (declare (not safe))
                    (_%$%loop418354418478%_
                     _%$%lp-tl418357418490%_
                     __tmp429913))))
              (let ((_%$%bind418359418493%_ (reverse _%$%bind418358418483%_)))
                (if (let () (##fast-call gx#stx-pair? _%$%tl418320418392%_))
                    (let ((_%$%e418360418495%_
                           (let ()
                             (##fast-call gx#stx-e _%$%tl418320418392%_))))
                      (let ((_%$%tl418362418500%_ (##cdr _%$%e418360418495%_))
                            (_%$%hd418361418498%_ (##car _%$%e418360418495%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl418362418500%_))
                            (_%__kont428858428859%_
                             _%$%hd418361418498%_
                             _%$%bind418359418493%_
                             _%$%hd418349418468%_
                             _%$%id418347418463%_
                             _%$%hd418328418414%_)
                            (_%__kont428864428865%_))))
                    (_%__kont428864428865%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop418354418478%_
                                           _%$%target418351418473%_
                                           '())))
                                      (_%__kont428864428865%_))))
                              (_%__kont428864428865%_))
                          (_%__kont428864428865%_))
                      (_%__kont428864428865%_))))
              (_%__kont428864428865%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop418342418448%_
                                     _%$%target418339418443%_
                                     '())))))
                             (_%__match428961428962%_
                              (lambda (_%$%e418315418379%_
                                       _%$%hd418316418382%_
                                       _%$%tl418317418384%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#letrec-values
                                       _%$%hd418316418382%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl418317418384%_))
                                        (let ((_%$%e418318418387%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl418317418384%_))))
                                          (let ((_%$%tl418320418392%_
                                                 (##cdr _%$%e418318418387%_))
                                                (_%$%hd418319418390%_
                                                 (##car _%$%e418318418387%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd418319418390%_))
                                                (let ((_%$%e418321418395%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd418319418390%_))))
                                                  (let ((_%$%tl418323418400%_
                                                         (##cdr _%$%e418321418395%_))
                                                        (_%$%hd418322418398%_
                                                         (##car _%$%e418321418395%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd418322418398%_))
                                                        (let ((_%$%e418324418403%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd418322418398%_))))
                  (let ((_%$%tl418326418408%_ (##cdr _%$%e418324418403%_))
                        (_%$%hd418325418406%_ (##car _%$%e418324418403%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd418325418406%_))
                        (let ((_%$%e418327418411%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd418325418406%_))))
                          (let ((_%$%tl418329418416%_
                                 (##cdr _%$%e418327418411%_))
                                (_%$%hd418328418414%_
                                 (##car _%$%e418327418411%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl418329418416%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl418326418408%_))
                                    (let ((_%$%e418330418419%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl418326418408%_))))
                                      (let ((_%$%tl418332418424%_
                                             (##cdr _%$%e418330418419%_))
                                            (_%$%hd418331418422%_
                                             (##car _%$%e418330418419%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd418331418422%_))
                                            (let ((_%$%e418333418427%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd418331418422%_))))
                                              (let ((_%$%tl418335418432%_
                                                     (##cdr _%$%e418333418427%_))
                                                    (_%$%hd418334418430%_
                                                     (##car _%$%e418333418427%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd418334418430%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '%#lambda
                                                           _%$%hd418334418430%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl418335418432%_))
                                                            (let ((_%$%e418336418435%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl418335418432%_))))
                      (let ((_%$%tl418338418440%_ (##cdr _%$%e418336418435%_))
                            (_%$%hd418337418438%_ (##car _%$%e418336418435%_)))
                        (if (let ()
                              (##fast-call
                               gx#stx-pair/null?
                               _%$%hd418337418438%_))
                            (let ((_%__splice428860428861%_
                                   (let ()
                                     (##fast-call
                                      gx#syntax-split-splice->vector
                                      _%$%hd418337418438%_
                                      '0))))
                              (let ((_%$%tl418341418445%_
                                     (##vector-ref
                                      _%__splice428860428861%_
                                      '1))
                                    (_%$%target418339418443%_
                                     (##vector-ref
                                      _%__splice428860428861%_
                                      '0)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl418341418445%_))
                                    (_%__match429019429020%_
                                     _%$%e418315418379%_
                                     _%$%hd418316418382%_
                                     _%$%tl418317418384%_
                                     _%$%e418318418387%_
                                     _%$%hd418319418390%_
                                     _%$%tl418320418392%_
                                     _%$%e418321418395%_
                                     _%$%hd418322418398%_
                                     _%$%tl418323418400%_
                                     _%$%e418324418403%_
                                     _%$%hd418325418406%_
                                     _%$%tl418326418408%_
                                     _%$%e418327418411%_
                                     _%$%hd418328418414%_
                                     _%$%tl418329418416%_
                                     _%$%e418330418419%_
                                     _%$%hd418331418422%_
                                     _%$%tl418332418424%_
                                     _%$%e418333418427%_
                                     _%$%hd418334418430%_
                                     _%$%tl418335418432%_
                                     _%$%e418336418435%_
                                     _%$%hd418337418438%_
                                     _%$%tl418338418440%_
                                     _%__splice428860428861%_
                                     _%$%target418339418443%_
                                     _%$%tl418341418445%_)
                                    (_%__kont428864428865%_))))
                            (_%__kont428864428865%_))))
                    (_%__kont428864428865%_))
                (_%__kont428864428865%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont428864428865%_))))
                                            (_%__kont428864428865%_))))
                                    (_%__kont428864428865%_))
                                (_%__kont428864428865%_))))
                        (_%__kont428864428865%_))))
                (_%__kont428864428865%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont428864428865%_))))
                                        (_%__kont428864428865%_))
                                    (_%__kont428864428865%_))))
                             (_%__match428937428938%_
                              (lambda (_%$%e418301418553%_
                                       _%$%hd418302418556%_
                                       _%$%tl418303418558%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#let-values
                                       _%$%hd418302418556%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl418303418558%_))
                                        (let ((_%$%e418304418561%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl418303418558%_))))
                                          (let ((_%$%tl418306418566%_
                                                 (##cdr _%$%e418304418561%_))
                                                (_%$%hd418305418564%_
                                                 (##car _%$%e418304418561%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl418306418566%_))
                                                (let ((_%$%e418307418569%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl418306418566%_))))
                                                  (let ((_%$%tl418309418574%_
                                                         (##cdr _%$%e418307418569%_))
                                                        (_%$%hd418308418572%_
                                                         (##car _%$%e418307418569%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl418309418574%_))
                                                        (_%__kont428856428857%_
                                                         _%$%hd418308418572%_)
                                                        (_%__kont428864428865%_))))
                                                (_%__kont428864428865%_))))
                                        (_%__kont428864428865%_))
                                    (_%__match428961428962%_
                                     _%$%e418301418553%_
                                     _%$%hd418302418556%_
                                     _%$%tl418303418558%_))))
                             (_%__match428903428904%_
                              (lambda (_%$%e418288418595%_
                                       _%$%hd418289418598%_
                                       _%$%tl418290418600%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#call
                                       _%$%hd418289418598%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl418290418600%_))
                                        (let ((_%$%e418291418603%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl418290418600%_))))
                                          (let ((_%$%tl418293418608%_
                                                 (##cdr _%$%e418291418603%_))
                                                (_%$%hd418292418606%_
                                                 (##car _%$%e418291418603%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd418292418606%_))
                                                (let ((_%$%e418294418611%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd418292418606%_))))
                                                  (let ((_%$%tl418296418616%_
                                                         (##cdr _%$%e418294418611%_))
                                                        (_%$%hd418295418614%_
                                                         (##car _%$%e418294418611%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd418295418614%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#ref
                                                               _%$%hd418295418614%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl418296418616%_))
                        (let ((_%$%e418297418619%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl418296418616%_))))
                          (let ((_%$%tl418299418624%_
                                 (##cdr _%$%e418297418619%_))
                                (_%$%hd418298418622%_
                                 (##car _%$%e418297418619%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl418299418624%_))
                                (_%__kont428854428855%_ _%$%hd418298418622%_)
                                (_%__kont428864428865%_))))
                        (_%__kont428864428865%_))
                    (_%__kont428864428865%_))
                (_%__kont428864428865%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont428864428865%_))))
                                        (_%__kont428864428865%_))
                                    (_%__match428937428938%_
                                     _%$%e418288418595%_
                                     _%$%hd418289418598%_
                                     _%$%tl418290418600%_)))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx428850428851%_))
                            (let ((_%$%e418275418647%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx428850428851%_))))
                              (let ((_%$%tl418277418652%_
                                     (##cdr _%$%e418275418647%_))
                                    (_%$%hd418276418650%_
                                     (##car _%$%e418275418647%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd418276418650%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#if
                                           _%$%hd418276418650%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl418277418652%_))
                                            (let ((_%$%e418278418655%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl418277418652%_))))
                                              (let ((_%$%tl418280418660%_
                                                     (##cdr _%$%e418278418655%_))
                                                    (_%$%hd418279418658%_
                                                     (##car _%$%e418278418655%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl418280418660%_))
                                                    (let ((_%$%e418281418663%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl418280418660%_))))
                                                      (let ((_%$%tl418283418668%_
                                                             (##cdr _%$%e418281418663%_))
                                                            (_%$%hd418282418666%_
                                                             (##car _%$%e418281418663%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl418283418668%_))
                                                            (let ((_%$%e418284418671%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl418283418668%_))))
                      (let ((_%$%tl418286418676%_ (##cdr _%$%e418284418671%_))
                            (_%$%hd418285418674%_ (##car _%$%e418284418671%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl418286418676%_))
                            (_%__kont428852428853%_
                             _%$%hd418285418674%_
                             _%$%hd418282418666%_
                             _%$%hd418279418658%_)
                            (_%__kont428864428865%_))))
                    (_%__kont428864428865%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont428864428865%_))))
                                            (_%__kont428864428865%_))
                                        (_%__match428903428904%_
                                         _%$%e418275418647%_
                                         _%$%hd418276418650%_
                                         _%$%tl418277418652%_))
                                    (_%__kont428864428865%_))))
                            (_%__kont428864428865%_))))))))
        (let* ((_%$%block418110418123%_ _%block418106%_)
               (_%$%E418112418127%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"No clause matching"
                           _%$%block418110418123%_
                           '([_ _ kont assert . maybe-bind])))
                  '#!void))
               (_%$%K418113418238%_
                (lambda (_%maybe-bind418130%_ _%assert418131%_ _%kont418132%_)
                  (let* ((_%$%g418134418160%_
                          (lambda (_%$%g418135418157%_)
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g418135418157%_))))
                         (_%$%g418133418235%_
                          (lambda (_%$%g418135418163%_)
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%g418135418163%_))
                                (let ((_%$%e418138418165%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g418135418163%_))))
                                  (let ((_%$%hd418139418168%_
                                         (##car _%$%e418138418165%_))
                                        (_%$%tl418140418170%_
                                         (##cdr _%$%e418138418165%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd418139418168%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#lambda
                                               _%$%hd418139418168%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl418140418170%_))
                                                (let ((_%$%e418141418173%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl418140418170%_))))
                                                  (let ((_%$%hd418142418176%_
                                                         (##car _%$%e418141418173%_))
                                                        (_%$%tl418143418178%_
                                                         (##cdr _%$%e418141418173%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair/null?
                                                           _%$%hd418142418176%_))
                                                        (let ((_g429914_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call
                          gx#syntax-split-splice
                          _%$%hd418142418176%_
                          '0))))
                  (begin
                    #!void
                    (let ((_%$%target418144418181%_ (##values-ref _g429914_ 0))
                          (_%$%tl418146418183%_ (##values-ref _g429914_ 1)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl418146418183%_))
                          (letrec ((_%$%loop418147418186%_
                                    (lambda (_%$%hd418145418189%_
                                             _%$%id418151418191%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%hd418145418189%_))
                                          (let ((_%$%e418148418193%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%hd418145418189%_))))
                                            (let ((_%$%lp-hd418149418196%_
                                                   (##car _%$%e418148418193%_))
                                                  (_%$%lp-tl418150418198%_
                                                   (##cdr _%$%e418148418193%_)))
                                              (let ((__tmp429915
                                                     (cons _%$%lp-hd418149418196%_
                                                           _%$%id418151418191%_)))
                                                (declare (not safe))
                                                (_%$%loop418147418186%_
                                                 _%$%lp-tl418150418198%_
                                                 __tmp429915))))
                                          (let ((_%$%id418152418201%_
                                                 (reverse _%$%id418151418191%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl418143418178%_))
                                                (let ((_%$%e418153418203%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl418143418178%_))))
                                                  (let ((_%$%hd418154418206%_
                                                         (##car _%$%e418153418203%_))
                                                        (_%$%tl418155418208%_
                                                         (##cdr _%$%e418153418203%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl418155418208%_))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%assert-restart418109%_
                                                           _%$%hd418154418206%_
                                                           _%assert418131%_))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g418134418160%_
                                                           _%$%g418135418163%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g418134418160%_
                                                   _%$%g418135418163%_))))))))
                            (let ()
                              (declare (not safe))
                              (_%$%loop418147418186%_
                               _%$%target418144418181%_
                               '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g418134418160%_ _%$%g418135418163%_))))))
                (let ()
                  (declare (not safe))
                  (_%$%g418134418160%_ _%$%g418135418163%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g418134418160%_
                                                   _%$%g418135418163%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g418134418160%_
                                               _%$%g418135418163%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g418134418160%_
                                           _%$%g418135418163%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g418134418160%_
                                   _%$%g418135418163%_))))))
                    (declare (not safe))
                    (_%$%g418133418235%_ _%kont418132%_)))))
          (if (pair? _%$%block418110418123%_)
              (let ((_%$%tl418115418241%_ (##cdr _%$%block418110418123%_)))
                (if (pair? _%$%tl418115418241%_)
                    (let ((_%$%tl418117418244%_ (##cdr _%$%tl418115418241%_)))
                      (if (pair? _%$%tl418117418244%_)
                          (let ((_%$%hd418118418247%_
                                 (##car _%$%tl418117418244%_))
                                (_%$%tl418119418249%_
                                 (##cdr _%$%tl418117418244%_)))
                            (let ((_%kont418252%_ _%$%hd418118418247%_))
                              (if (pair? _%$%tl418119418249%_)
                                  (let ((_%$%hd418120418254%_
                                         (##car _%$%tl418119418249%_))
                                        (_%$%tl418121418256%_
                                         (##cdr _%$%tl418119418249%_)))
                                    (let* ((_%assert418259%_
                                            _%$%hd418120418254%_)
                                           (_%maybe-bind418261%_
                                            _%$%tl418121418256%_))
                                      (declare (not safe))
                                      (_%$%K418113418238%_
                                       _%maybe-bind418261%_
                                       _%assert418259%_
                                       _%kont418252%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E418112418127%_)))))
                          (let () (declare (not safe)) (_%$%E418112418127%_))))
                    (let () (declare (not safe)) (_%$%E418112418127%_))))
              (let () (declare (not safe)) (_%$%E418112418127%_)))))))
  (define gxc#optimize-syntax-case
    (lambda (_%stx417738%_)
      (let* ((_%$%g417740417770%_
              (lambda (_%$%g417741417767%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g417741417767%_))))
             (_%$%g417739418103%_
              (lambda (_%$%g417741417773%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g417741417773%_))
                    (let ((_%$%e417745417775%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g417741417773%_))))
                      (let ((_%$%hd417746417778%_ (##car _%$%e417745417775%_))
                            (_%$%tl417747417780%_ (##cdr _%$%e417745417775%_)))
                        (if (let ()
                              (##fast-call
                               gx#identifier?
                               _%$%hd417746417778%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-eq?
                                   '%#let-values
                                   _%$%hd417746417778%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl417747417780%_))
                                    (let ((_%$%e417748417783%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl417747417780%_))))
                                      (let ((_%$%hd417749417786%_
                                             (##car _%$%e417748417783%_))
                                            (_%$%tl417750417788%_
                                             (##cdr _%$%e417748417783%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd417749417786%_))
                                            (let ((_%$%e417751417791%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd417749417786%_))))
                                              (let ((_%$%hd417752417794%_
                                                     (##car _%$%e417751417791%_))
                                                    (_%$%tl417753417796%_
                                                     (##cdr _%$%e417751417791%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd417752417794%_))
                                                    (let ((_%$%e417754417799%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd417752417794%_))))
                                                      (let ((_%$%hd417755417802%_
                                                             (##car _%$%e417754417799%_))
                                                            (_%$%tl417756417804%_
                                                             (##cdr _%$%e417754417799%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%hd417755417802%_))
                                                            (let ((_%$%e417757417807%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%hd417755417802%_))))
                      (let ((_%$%hd417758417810%_ (##car _%$%e417757417807%_))
                            (_%$%tl417759417812%_ (##cdr _%$%e417757417807%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl417759417812%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl417756417804%_))
                                (let ((_%$%e417760417815%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl417756417804%_))))
                                  (let ((_%$%hd417761417818%_
                                         (##car _%$%e417760417815%_))
                                        (_%$%tl417762417820%_
                                         (##cdr _%$%e417760417815%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl417762417820%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl417753417796%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl417750417788%_))
                                                (let ((_%$%e417763417823%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl417750417788%_))))
                                                  (let ((_%$%hd417764417826%_
                                                         (##car _%$%e417763417823%_))
                                                        (_%$%tl417765417828%_
                                                         (##cdr _%$%e417763417823%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl417765417828%_))
                                                        (let _%lp417857%_ ((_%body417859%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    _%$%hd417764417826%_)
                                   (_%clauses417860%_ '()))
                  (let* ((_%__stx429022429023%_ _%body417859%_)
                         (_%$%g417863417910%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx429022429023%_)))))
                    (let ((_%__kont429024429025%_
                           (lambda (_%$%g417865418075%_
                                    _%$%g417866418076%_
                                    _%$%g417867418077%_)
                             (let ((__tmp429916
                                    (cons (cons _%$%g417867418077%_
                                                (let ()
                                                  (##fast-call
                                                   gxc#compile-e__0
                                                   _%$%g417866418076%_)))
                                          _%clauses417860%_)))
                               (declare (not safe))
                               (_%lp417857%_
                                _%$%g417865418075%_
                                __tmp429916))))
                          (_%__kont429026429027%_
                           (lambda (_%$%g417889417955%_ _%$%g417890417956%_)
                             (let ((_%$e417977%_ (length _%clauses417860%_)))
                               (if (eq? '0 _%$e417977%_)
                                   (let ((__tmp429917
                                          (cons '%#let-values
                                                (cons (cons (cons (cons _%$%hd417758417810%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '())
                          (cons _%$%hd417761417818%_ '()))
                    '())
              (cons (let () (##fast-call gxc#compile-e__0 _%body417859%_))
                    '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (##fast-call
                                      gxc#xform-wrap-source
                                      __tmp429917
                                      _%stx417738%_))
                                   (if (eq? '1 _%$e417977%_)
                                       (let* ((_%$%clauses417979417988%_
                                               _%clauses417860%_)
                                              (_%$%E417981417991%_
                                               (lambda ()
                                                 (let ()
                                                   (declare (not safe))
                                                   (error '"No clause matching"
                                                          _%$%clauses417979417988%_
                                                          '([[clause
                                                              .
                                                              clause-lambda]])))
                                                 '#!void))
                                              (_%$%K417982417997%_
                                               (lambda (_%clause-lambda417994%_
                                                        _%clause417995%_)
                                                 (let ((__tmp429918
                                                        (cons '%#let-values
                                                              (cons (cons (cons (cons _%$%hd417758417810%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                              '())
                                        (cons _%$%hd417761417818%_ '()))
                                  '())
                            (cons (cons '%#let-values
                                        (cons (cons (cons (cons _%clause417995%_
                                                                '())
                                                          (cons _%clause-lambda417994%_
                                                                '()))
                                                    '())
                                              (cons (let ()
                                                      (##fast-call
                                                       gxc#compile-e__0
                                                       _%body417859%_))
                                                    '())))
                                  '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    gxc#xform-wrap-source
                                                    __tmp429918
                                                    _%stx417738%_)))))
                                         (if (pair? _%$%clauses417979417988%_)
                                             (let ((_%$%hd417983418000%_
                                                    (##car _%$%clauses417979417988%_))
                                                   (_%$%tl417984418002%_
                                                    (##cdr _%$%clauses417979417988%_)))
                                               (if (pair? _%$%hd417983418000%_)
                                                   (let ((_%$%hd417985418005%_
                                                          (##car _%$%hd417983418000%_))
                                                         (_%$%tl417986418007%_
                                                          (##cdr _%$%hd417983418000%_)))
                                                     (let* ((_%clause418010%_
                                                             _%$%hd417985418005%_)
                                                            (_%clause-lambda418012%_
                                                             _%$%tl417986418007%_))
                                                       (if (null? _%$%tl417984418002%_)
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%K417982417997%_
                                                              _%clause-lambda418012%_
                                                              _%clause418010%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%E417981417991%_)))))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%E417981417991%_))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%E417981417991%_))))
                                       (gxc#optimize-syntax-case-body
                                        _%stx417738%_
                                        (let ()
                                          (##fast-call
                                           gxc#compile-e__0
                                           _%$%g417889417955%_))
                                        (cons _%$%hd417758417810%_
                                              _%$%hd417761417818%_)
                                        _%clauses417860%_)))))))
                      (let ((_%__match429089429090%_
                             (lambda (_%$%e417891417915%_
                                      _%$%hd417892417918%_
                                      _%$%tl417893417920%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-eq?
                                      '%#call
                                      _%$%hd417892417918%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%tl417893417920%_))
                                       (let ((_%$%e417894417923%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%tl417893417920%_))))
                                         (let ((_%$%tl417896417928%_
                                                (##cdr _%$%e417894417923%_))
                                               (_%$%hd417895417926%_
                                                (##car _%$%e417894417923%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%hd417895417926%_))
                                               (let ((_%$%e417897417931%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%hd417895417926%_))))
                                                 (let ((_%$%tl417899417936%_
                                                        (##cdr _%$%e417897417931%_))
                                                       (_%$%hd417898417934%_
                                                        (##car _%$%e417897417931%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#identifier?
                                                          _%$%hd417898417934%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-eq?
                                                              '%#ref
                                                              _%$%hd417898417934%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%tl417899417936%_))
                       (let ((_%$%e417900417939%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl417899417936%_))))
                         (let ((_%$%tl417902417944%_
                                (##cdr _%$%e417900417939%_))
                               (_%$%hd417901417942%_
                                (##car _%$%e417900417939%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl417902417944%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%tl417896417928%_))
                                   (let ((_%$%e417903417947%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%tl417896417928%_))))
                                     (let ((_%$%tl417905417952%_
                                            (##cdr _%$%e417903417947%_))
                                           (_%$%hd417904417950%_
                                            (##car _%$%e417903417947%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-null?
                                              _%$%tl417905417952%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%__kont429026429027%_
                                              _%$%hd417904417950%_
                                              _%$%hd417901417942%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g417863417910%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g417863417910%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g417863417910%_)))))
                       (let () (declare (not safe)) (_%$%g417863417910%_)))
                   (let () (declare (not safe)) (_%$%g417863417910%_)))
               (let () (declare (not safe)) (_%$%g417863417910%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g417863417910%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g417863417910%_)))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g417863417910%_))))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx429022429023%_))
                            (let ((_%$%e417868418019%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx429022429023%_))))
                              (let ((_%$%tl417870418024%_
                                     (##cdr _%$%e417868418019%_))
                                    (_%$%hd417869418022%_
                                     (##car _%$%e417868418019%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd417869418022%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#let-values
                                           _%$%hd417869418022%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl417870418024%_))
                                            (let ((_%$%e417871418027%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl417870418024%_))))
                                              (let ((_%$%tl417873418032%_
                                                     (##cdr _%$%e417871418027%_))
                                                    (_%$%hd417872418030%_
                                                     (##car _%$%e417871418027%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd417872418030%_))
                                                    (let ((_%$%e417874418035%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd417872418030%_))))
                                                      (let ((_%$%tl417876418040%_
                                                             (##cdr _%$%e417874418035%_))
                                                            (_%$%hd417875418038%_
                                                             (##car _%$%e417874418035%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%hd417875418038%_))
                                                            (let ((_%$%e417877418043%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%hd417875418038%_))))
                      (let ((_%$%tl417879418048%_ (##cdr _%$%e417877418043%_))
                            (_%$%hd417878418046%_ (##car _%$%e417877418043%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd417878418046%_))
                            (let ((_%$%e417880418051%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd417878418046%_))))
                              (let ((_%$%tl417882418056%_
                                     (##cdr _%$%e417880418051%_))
                                    (_%$%hd417881418054%_
                                     (##car _%$%e417880418051%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl417882418056%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl417879418048%_))
                                        (let ((_%$%e417883418059%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl417879418048%_))))
                                          (let ((_%$%tl417885418064%_
                                                 (##cdr _%$%e417883418059%_))
                                                (_%$%hd417884418062%_
                                                 (##car _%$%e417883418059%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl417885418064%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl417876418040%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl417873418032%_))
                                                        (let ((_%$%e417886418067%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl417873418032%_))))
                  (let ((_%$%tl417888418072%_ (##cdr _%$%e417886418067%_))
                        (_%$%hd417887418070%_ (##car _%$%e417886418067%_)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl417888418072%_))
                        (let ()
                          (declare (not safe))
                          (_%__kont429024429025%_
                           _%$%hd417887418070%_
                           _%$%hd417884418062%_
                           _%$%hd417881418054%_))
                        (let () (declare (not safe)) (_%$%g417863417910%_)))))
                (let () (declare (not safe)) (_%$%g417863417910%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g417863417910%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g417863417910%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g417863417910%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g417863417910%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g417863417910%_)))))
                    (let () (declare (not safe)) (_%$%g417863417910%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g417863417910%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g417863417910%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%__match429089429090%_
                                           _%$%e417868418019%_
                                           _%$%hd417869418022%_
                                           _%$%tl417870418024%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g417863417910%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g417863417910%_)))))))
                (let ()
                  (declare (not safe))
                  (_%$%g417740417770%_ _%$%g417741417773%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g417740417770%_
                                                   _%$%g417741417773%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g417740417770%_
                                               _%$%g417741417773%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g417740417770%_
                                           _%$%g417741417773%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g417740417770%_ _%$%g417741417773%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g417740417770%_ _%$%g417741417773%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g417740417770%_ _%$%g417741417773%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g417740417770%_
                                                       _%$%g417741417773%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g417740417770%_
                                               _%$%g417741417773%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g417740417770%_
                                       _%$%g417741417773%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g417740417770%_ _%$%g417741417773%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g417740417770%_ _%$%g417741417773%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g417740417770%_ _%$%g417741417773%_))))))
        (declare (not safe))
        (_%$%g417739418103%_ _%stx417738%_))))
  (define gxc#optimize-syntax-case-body
    (lambda (_%stx417666%_ _%expr417667%_ _%negation417668%_ _%clauses417669%_)
      (letrec ((_%normalize417671%_
                (lambda (_%clauses417699%_)
                  (let* ((_%$%clauses417700417709%_ _%clauses417699%_)
                         (_%$%E417702417712%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (error '"No clause matching"
                                     _%$%clauses417700417709%_
                                     '([[id . kont] . rest])))
                            '#!void))
                         (_%$%K417703417719%_
                          (lambda (_%rest417715%_ _%kont417716%_ _%id417717%_)
                            (cons (cons '#f _%kont417716%_) _%rest417715%_))))
                    (if (pair? _%$%clauses417700417709%_)
                        (let ((_%$%hd417704417722%_
                               (##car _%$%clauses417700417709%_))
                              (_%$%tl417705417724%_
                               (##cdr _%$%clauses417700417709%_)))
                          (if (pair? _%$%hd417704417722%_)
                              (let ((_%$%hd417706417727%_
                                     (##car _%$%hd417704417722%_))
                                    (_%$%tl417707417729%_
                                     (##cdr _%$%hd417704417722%_)))
                                (let* ((_%id417732%_ _%$%hd417706417727%_)
                                       (_%kont417734%_ _%$%tl417707417729%_)
                                       (_%rest417736%_ _%$%tl417705417724%_))
                                  (declare (not safe))
                                  (_%$%K417703417719%_
                                   _%rest417736%_
                                   _%kont417734%_
                                   _%id417732%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%E417702417712%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%E417702417712%_)))))))
        (let ((__tmp429920
               (lambda ()
                 (let* ((_%id417674%_
                         (let ((__tmp429921 (##gensym '__stx)))
                           (##fast-call make-symbol__0 __tmp429921)))
                        (_%id417676%_
                         (let ()
                           (##fast-call gx#core-quote-syntax__0 _%id417674%_)))
                        (_%_417678%_
                         (let ()
                           (##fast-call
                            gxc#compile-bind-runtime!
                            _%id417676%_)))
                        (_g429922_
                         (gxc#optimize-syntax-case-clauses
                          _%clauses417669%_
                          (car _%negation417668%_))))
                   (begin
                     #!void
                     (let ((_%clauses417680%_ (##values-ref _g429922_ 0))
                           (_%konts417681%_ (##values-ref _g429922_ 1)))
                       (let* ((_%clauses417690%_
                               (map (lambda (_%$%g417682417685%_
                                             _%$%g417683417687%_)
                                      (gxc#optimize-syntax-case-closure
                                       _%$%g417682417685%_
                                       _%$%g417683417687%_
                                       _%id417676%_))
                                    _%clauses417680%_
                                    (append (map car (cdr _%clauses417680%_))
                                            (cons (car _%negation417668%_)
                                                  '()))))
                              (_%clauses417692%_
                               (let ()
                                 (declare (not safe))
                                 (_%normalize417671%_ _%clauses417690%_)))
                              (_%negation417694%_
                               (gxc#optimize-syntax-case-closure
                                _%negation417668%_
                                '#f
                                _%id417676%_))
                              (_%body417696%_
                               (gxc#optimize-match-body
                                _%stx417666%_
                                _%negation417694%_
                                _%clauses417692%_
                                _%konts417681%_))
                              (__tmp429923
                               (cons '%#let-values
                                     (cons (cons (cons (cons _%id417676%_ '())
                                                       (cons _%expr417667%_
                                                             '()))
                                                 '())
                                           (cons _%body417696%_ '())))))
                         (##fast-call
                          gxc#xform-wrap-source
                          __tmp429923
                          _%stx417666%_)))))))
              (__tmp429919
               (let ((__obj429774
                      (##structure gx#local-context::t '#f '#f '#f '#f '#f)))
                 (let () (##fast-call gx#local-context:::init!__0 __obj429774))
                 __obj429774)))
          (##fast-call
           call-with-parameters__1
           __tmp429920
           gx#current-expander-context
           __tmp429919)))))
  (define gxc#optimize-syntax-case-clauses
    (lambda (_%clauses416429%_ _%negation-id416430%_)
      (letrec ((_%xform-e416432%_
                (lambda (_%expr416814%_
                         _%kont-id416815%_
                         _%kont-box416816%_
                         _%negation-id416817%_)
                  (let* ((_%__stx429224429225%_ _%expr416814%_)
                         (_%$%g416823416956%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx429224429225%_)))))
                    (let ((_%__kont429226429227%_
                           (lambda (_%$%g416825417642%_
                                    _%$%g416826417643%_
                                    _%$%g416827417644%_)
                             (let ((_%K417661%_
                                    (let ()
                                      (declare (not safe))
                                      (_%xform-e416432%_
                                       _%$%g416826417643%_
                                       _%kont-id416815%_
                                       _%kont-box416816%_
                                       _%negation-id416817%_))))
                               (cons '%#if
                                     (cons _%$%g416827417644%_
                                           (cons _%K417661%_
                                                 (cons _%$%g416825417642%_
                                                       '())))))))
                          (_%__kont429228429229%_
                           (lambda (_%$%g416840417557%_
                                    _%$%g416841417558%_
                                    _%$%g416842417559%_
                                    _%$%g416843417560%_
                                    _%$%g416844417561%_)
                             (let* ((_%id417596%_
                                     (let ((__tmp429924 (##gensym '__splice)))
                                       (##fast-call
                                        make-symbol__0
                                        __tmp429924)))
                                    (_%id417598%_
                                     (let ()
                                       (##fast-call
                                        gx#core-quote-syntax__0
                                        _%id417596%_)))
                                    (_%_417600%_
                                     (let ()
                                       (##fast-call
                                        gxc#compile-bind-runtime!
                                        _%id417598%_)))
                                    (_%body417602%_
                                     (let ()
                                       (declare (not safe))
                                       (_%xform-e416432%_
                                        _%$%g416840417557%_
                                        _%kont-id416815%_
                                        _%kont-box416816%_
                                        _%negation-id416817%_))))
                               (cons '%#let-values
                                     (cons (cons (cons (cons _%id417598%_ '())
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
                                 _%$%g416841417558%_))
                     '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())
                                           (cons (cons '%#let-values
                                                       (cons (cons (cons (cons _%$%g416844417561%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                       '())
                                 (cons (cons '%#call
                                             (cons '(%#ref ##vector-ref)
                                                   (cons (cons '%#ref
                                                               (cons _%id417598%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '()))
                 (cons '(%#quote 0) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       '()))
                           (cons (cons (cons _%$%g416843417560%_ '())
                                       (cons (cons '%#call
                                                   (cons '(%#ref ##vector-ref)
                                                         (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons _%id417598%_ '()))
                       (cons '(%#quote 1) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             '()))
                                 '()))
                     (cons _%body417602%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '()))))))
                          (_%__kont429230429231%_
                           (lambda (_%$%g416881417439%_ _%$%g416882417440%_)
                             (let ((_%body417454%_
                                    (let ()
                                      (declare (not safe))
                                      (_%xform-e416432%_
                                       _%$%g416881417439%_
                                       _%kont-id416815%_
                                       _%kont-box416816%_
                                       _%negation-id416817%_))))
                               (cons '%#let-values
                                     (cons _%$%g416882417440%_
                                           (cons _%body417454%_ '()))))))
                          (_%__kont429232429233%_
                           (lambda (_%$%g416892417383%_
                                    _%$%g416893417384%_
                                    _%$%g416894417385%_)
                             (let ((_%lambda-expr417408%_
                                    (let ()
                                      (declare (not safe))
                                      (_%xform-loop-e416433%_
                                       _%$%g416893417384%_
                                       _%kont-id416815%_
                                       _%kont-box416816%_
                                       _%negation-id416817%_))))
                               (cons '%#letrec-values
                                     (cons (cons (cons (cons _%$%g416894417385%_
                                                             '())
                                                       (cons _%lambda-expr417408%_
                                                             '()))
                                                 '())
                                           (cons _%$%g416892417383%_ '()))))))
                          (_%__kont429234429235%_
                           (lambda (_%$%g416916417045%_
                                    _%$%g416917417046%_
                                    _%$%g416918417047%_)
                             (let* ((_%__stx429126429127%_ _%$%g416917417046%_)
                                    (_%$%g417076417119%_
                                     (lambda ()
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%__stx429126429127%_)))))
                               (let ((_%__kont429128429129%_
                                      (lambda (_%$%g417078417235%_
                                               _%$%g417079417236%_
                                               _%$%g417080417237%_
                                               _%$%g417081417238%_)
                                        (let ((_%kont417279%_
                                               (cons (let ()
                                                       (##fast-call
                                                        gx#datum->syntax__0
                                                        '#f
                                                        '%#lambda))
                                                     (cons (let ((__tmp429925
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%g417271417274%_ _%$%g417272417276%_)
                            (cons _%$%g417271417274%_ _%$%g417272417276%_))))
                     (##fast-call
                      foldr__0
                      __tmp429925
                      '()
                      _%$%g416918417047%_))
                   (cons _%$%g417080417237%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (set-box!
                                           _%kont-box416816%_
                                           _%kont417279%_)
                                          (let* ((_%kont-args417290%_
                                                  (map (lambda (_%id417281%_)
                                                         (cons '%#ref
                                                               (cons _%id417281%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '())))
               (let ((__tmp429926
                      (lambda (_%$%g417282417285%_ _%$%g417283417287%_)
                        (cons _%$%g417282417285%_ _%$%g417283417287%_))))
                 (##fast-call foldr__0 __tmp429926 '() _%$%g416918417047%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%body417292%_
                                                  (cons '%#if
                                                        (cons _%$%g417081417238%_
                                                              (cons (cons '%#call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (cons (cons '%#ref
                                              (cons _%kont-id416815%_ '()))
                                        _%kont-args417290%_))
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
                                                    (cons _%$%g417079417236%_
                                                          '()))
                                              (cons (cons (let ()
                                                            (##fast-call
                                                             gx#datum->syntax__0
                                                             '#f
                                                             '%#ref))
                                                          (cons _%$%g417078417235%_
                                                                '()))
                                                    '())))
                                  '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (if (null? (let ((__tmp429927
                                                              (lambda (_%$%g417294417297%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g417295417299%_)
                        (cons _%$%g417294417297%_ _%$%g417295417299%_))))
                 (##fast-call foldr__0 __tmp429927 '() _%$%g416918417047%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                _%body417292%_
                                                (cons '%#let-values
                                                      (cons (map (lambda (_%id417302%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  _%arg417303%_)
                           (cons (cons _%id417302%_ '())
                                 (cons _%arg417303%_ '())))
                         (let ((__tmp429928
                                (lambda (_%$%g417304417307%_
                                         _%$%g417305417309%_)
                                  (cons _%$%g417304417307%_
                                        _%$%g417305417309%_))))
                           (##fast-call
                            foldr__0
                            __tmp429928
                            '()
                            _%$%g416918417047%_))
                         (let ((__tmp429929
                                (lambda (_%$%g417311417314%_
                                         _%$%g417312417316%_)
                                  (cons _%$%g417311417314%_
                                        _%$%g417312417316%_))))
                           (##fast-call
                            foldr__0
                            __tmp429929
                            '()
                            _%$%g416916417045%_)))
                    (cons _%body417292%_ '()))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (_%__kont429130429131%_
                                      (lambda ()
                                        (let ((_%kont417133%_
                                               (cons (let ()
                                                       (##fast-call
                                                        gx#datum->syntax__0
                                                        '#f
                                                        '%#lambda))
                                                     (cons (let ((__tmp429930
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%g417125417128%_ _%$%g417126417130%_)
                            (cons _%$%g417125417128%_ _%$%g417126417130%_))))
                     (##fast-call
                      foldr__0
                      __tmp429930
                      '()
                      _%$%g416918417047%_))
                   (cons _%$%g416917417046%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (set-box!
                                           _%kont-box416816%_
                                           _%kont417133%_)
                                          (cons '%#call
                                                (cons (cons '%#ref
                                                            (cons _%kont-id416815%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              (let ((__tmp429931
                     (lambda (_%$%g417134417137%_ _%$%g417135417139%_)
                       (cons _%$%g417134417137%_ _%$%g417135417139%_))))
                (##fast-call
                 foldr__0
                 __tmp429931
                 '()
                 _%$%g416916417045%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (let ((_%__match429221429222%_
                                        (lambda (_%$%e417082417147%_
                                                 _%$%hd417083417150%_
                                                 _%$%tl417084417152%_
                                                 _%$%e417085417155%_
                                                 _%$%hd417086417158%_
                                                 _%$%tl417087417160%_
                                                 _%$%e417088417163%_
                                                 _%$%hd417089417166%_
                                                 _%$%tl417090417168%_
                                                 _%$%e417091417171%_
                                                 _%$%hd417092417174%_
                                                 _%$%tl417093417176%_
                                                 _%$%e417094417179%_
                                                 _%$%hd417095417182%_
                                                 _%$%tl417096417184%_
                                                 _%$%e417097417187%_
                                                 _%$%hd417098417190%_
                                                 _%$%tl417099417192%_
                                                 _%$%e417100417195%_
                                                 _%$%hd417101417198%_
                                                 _%$%tl417102417200%_
                                                 _%$%e417103417203%_
                                                 _%$%hd417104417206%_
                                                 _%$%tl417105417208%_
                                                 _%$%e417106417211%_
                                                 _%$%hd417107417214%_
                                                 _%$%tl417108417216%_
                                                 _%$%e417109417219%_
                                                 _%$%hd417110417222%_
                                                 _%$%tl417111417224%_
                                                 _%$%e417112417227%_
                                                 _%$%hd417113417230%_
                                                 _%$%tl417114417232%_)
                                          (let ((_%$%g417078417235%_
                                                 _%$%hd417113417230%_)
                                                (_%$%g417079417236%_
                                                 _%$%hd417104417206%_)
                                                (_%$%g417080417237%_
                                                 _%$%hd417089417166%_)
                                                (_%$%g417081417238%_
                                                 _%$%hd417086417158%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gxc#compile-free-identifier=?
                                                   _%$%g417079417236%_
                                                   _%negation-id416817%_))
                                                (_%__kont429128429129%_
                                                 _%$%g417078417235%_
                                                 _%$%g417079417236%_
                                                 _%$%g417080417237%_
                                                 _%$%g417081417238%_)
                                                (_%__kont429130429131%_))))))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%__stx429126429127%_))
                                       (let ((_%$%e417082417147%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%__stx429126429127%_))))
                                         (let ((_%$%tl417084417152%_
                                                (##cdr _%$%e417082417147%_))
                                               (_%$%hd417083417150%_
                                                (##car _%$%e417082417147%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#identifier?
                                                  _%$%hd417083417150%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-eq?
                                                      '%#if
                                                      _%$%hd417083417150%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl417084417152%_))
                                                       (let ((_%$%e417085417155%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl417084417152%_))))
                 (let ((_%$%tl417087417160%_ (##cdr _%$%e417085417155%_))
                       (_%$%hd417086417158%_ (##car _%$%e417085417155%_)))
                   (if (let () (##fast-call gx#stx-pair? _%$%tl417087417160%_))
                       (let ((_%$%e417088417163%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl417087417160%_))))
                         (let ((_%$%tl417090417168%_
                                (##cdr _%$%e417088417163%_))
                               (_%$%hd417089417166%_
                                (##car _%$%e417088417163%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%tl417090417168%_))
                               (let ((_%$%e417091417171%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%tl417090417168%_))))
                                 (let ((_%$%tl417093417176%_
                                        (##cdr _%$%e417091417171%_))
                                       (_%$%hd417092417174%_
                                        (##car _%$%e417091417171%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd417092417174%_))
                                       (let ((_%$%e417094417179%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd417092417174%_))))
                                         (let ((_%$%tl417096417184%_
                                                (##cdr _%$%e417094417179%_))
                                               (_%$%hd417095417182%_
                                                (##car _%$%e417094417179%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#identifier?
                                                  _%$%hd417095417182%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-eq?
                                                      '%#call
                                                      _%$%hd417095417182%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl417096417184%_))
                                                       (let ((_%$%e417097417187%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl417096417184%_))))
                 (let ((_%$%tl417099417192%_ (##cdr _%$%e417097417187%_))
                       (_%$%hd417098417190%_ (##car _%$%e417097417187%_)))
                   (if (let () (##fast-call gx#stx-pair? _%$%hd417098417190%_))
                       (let ((_%$%e417100417195%_
                              (let ()
                                (##fast-call gx#stx-e _%$%hd417098417190%_))))
                         (let ((_%$%tl417102417200%_
                                (##cdr _%$%e417100417195%_))
                               (_%$%hd417101417198%_
                                (##car _%$%e417100417195%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#identifier?
                                  _%$%hd417101417198%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-eq?
                                      '%#ref
                                      _%$%hd417101417198%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%tl417102417200%_))
                                       (let ((_%$%e417103417203%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%tl417102417200%_))))
                                         (let ((_%$%tl417105417208%_
                                                (##cdr _%$%e417103417203%_))
                                               (_%$%hd417104417206%_
                                                (##car _%$%e417103417203%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-null?
                                                  _%$%tl417105417208%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl417099417192%_))
                                                   (let ((_%$%e417106417211%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl417099417192%_))))
                                                     (let ((_%$%tl417108417216%_
                                                            (##cdr _%$%e417106417211%_))
                                                           (_%$%hd417107417214%_
                                                            (##car _%$%e417106417211%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%hd417107417214%_))
                                                           (let ((_%$%e417109417219%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%hd417107417214%_))))
                     (let ((_%$%tl417111417224%_ (##cdr _%$%e417109417219%_))
                           (_%$%hd417110417222%_ (##car _%$%e417109417219%_)))
                       (if (let ()
                             (##fast-call gx#identifier? _%$%hd417110417222%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-eq?
                                  '%#ref
                                  _%$%hd417110417222%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%tl417111417224%_))
                                   (let ((_%$%e417112417227%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%tl417111417224%_))))
                                     (let ((_%$%tl417114417232%_
                                            (##cdr _%$%e417112417227%_))
                                           (_%$%hd417113417230%_
                                            (##car _%$%e417112417227%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-null?
                                              _%$%tl417114417232%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-null?
                                                  _%$%tl417108417216%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-null?
                                                      _%$%tl417093417176%_))
                                                   (_%__match429221429222%_
                                                    _%$%e417082417147%_
                                                    _%$%hd417083417150%_
                                                    _%$%tl417084417152%_
                                                    _%$%e417085417155%_
                                                    _%$%hd417086417158%_
                                                    _%$%tl417087417160%_
                                                    _%$%e417088417163%_
                                                    _%$%hd417089417166%_
                                                    _%$%tl417090417168%_
                                                    _%$%e417091417171%_
                                                    _%$%hd417092417174%_
                                                    _%$%tl417093417176%_
                                                    _%$%e417094417179%_
                                                    _%$%hd417095417182%_
                                                    _%$%tl417096417184%_
                                                    _%$%e417097417187%_
                                                    _%$%hd417098417190%_
                                                    _%$%tl417099417192%_
                                                    _%$%e417100417195%_
                                                    _%$%hd417101417198%_
                                                    _%$%tl417102417200%_
                                                    _%$%e417103417203%_
                                                    _%$%hd417104417206%_
                                                    _%$%tl417105417208%_
                                                    _%$%e417106417211%_
                                                    _%$%hd417107417214%_
                                                    _%$%tl417108417216%_
                                                    _%$%e417109417219%_
                                                    _%$%hd417110417222%_
                                                    _%$%tl417111417224%_
                                                    _%$%e417112417227%_
                                                    _%$%hd417113417230%_
                                                    _%$%tl417114417232%_)
                                                   (_%__kont429130429131%_))
                                               (_%__kont429130429131%_))
                                           (_%__kont429130429131%_))))
                                   (_%__kont429130429131%_))
                               (_%__kont429130429131%_))
                           (_%__kont429130429131%_))))
                   (_%__kont429130429131%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont429130429131%_))
                                               (_%__kont429130429131%_))))
                                       (_%__kont429130429131%_))
                                   (_%__kont429130429131%_))
                               (_%__kont429130429131%_))))
                       (_%__kont429130429131%_))))
               (_%__kont429130429131%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont429130429131%_))
                                               (_%__kont429130429131%_))))
                                       (_%__kont429130429131%_))))
                               (_%__kont429130429131%_))))
                       (_%__kont429130429131%_))))
               (_%__kont429130429131%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont429130429131%_))
                                               (_%__kont429130429131%_))))
                                       (_%__kont429130429131%_))))))))
                      (let* ((_%__match429481429482%_
                              (lambda (_%$%e416919416961%_
                                       _%$%hd416920416964%_
                                       _%$%tl416921416966%_
                                       _%$%e416922416969%_
                                       _%$%hd416923416972%_
                                       _%$%tl416924416974%_
                                       _%$%e416925416977%_
                                       _%$%hd416926416980%_
                                       _%$%tl416927416982%_
                                       _%$%e416928416985%_
                                       _%$%hd416929416988%_
                                       _%$%tl416930416990%_
                                       _%__splice429236429237%_
                                       _%$%target416931416993%_
                                       _%$%tl416933416995%_)
                                (letrec ((_%$%loop416934416998%_
                                          (lambda (_%$%hd416932417001%_
                                                   _%$%id416938417003%_)
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd416932417001%_))
                                                (let ((_%$%e416935417005%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd416932417001%_))))
                                                  (let ((_%$%lp-tl416937417010%_
                                                         (##cdr _%$%e416935417005%_))
                                                        (_%$%lp-hd416936417008%_
                                                         (##car _%$%e416935417005%_)))
                                                    (let ((__tmp429932
                                                           (cons _%$%lp-hd416936417008%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%id416938417003%_)))
              (declare (not safe))
              (_%$%loop416934416998%_ _%$%lp-tl416937417010%_ __tmp429932))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%id416939417013%_
                                                       (reverse _%$%id416938417003%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl416930416990%_))
                                                      (let ((_%$%e416940417015%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl416930416990%_))))
                                                        (let ((_%$%tl416942417020%_
                                                               (##cdr _%$%e416940417015%_))
                                                              (_%$%hd416941417018%_
                                                               (##car _%$%e416940417015%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl416942417020%_))
                      (if (let ()
                            (##fast-call
                             gx#stx-pair/null?
                             _%$%tl416924416974%_))
                          (let ((_%__splice429238429239%_
                                 (let ()
                                   (##fast-call
                                    gx#syntax-split-splice->vector
                                    _%$%tl416924416974%_
                                    '0))))
                            (let ((_%$%tl416945417025%_
                                   (##vector-ref _%__splice429238429239%_ '1))
                                  (_%$%target416943417023%_
                                   (##vector-ref _%__splice429238429239%_ '0)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl416945417025%_))
                                  (letrec ((_%$%loop416946417028%_
                                            (lambda (_%$%hd416944417031%_
                                                     _%$%arg416950417033%_)
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%hd416944417031%_))
                                                  (let ((_%$%e416947417035%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%hd416944417031%_))))
                                                    (let ((_%$%lp-tl416949417040%_
                                                           (##cdr _%$%e416947417035%_))
                                                          (_%$%lp-hd416948417038%_
                                                           (##car _%$%e416947417035%_)))
                                                      (let ((__tmp429933
                                                             (cons _%$%lp-hd416948417038%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%arg416950417033%_)))
                (declare (not safe))
                (_%$%loop416946417028%_ _%$%lp-tl416949417040%_ __tmp429933))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%arg416951417043%_
                                                         (reverse _%$%arg416950417033%_)))
                                                    (_%__kont429234429235%_
                                                     _%$%arg416951417043%_
                                                     _%$%hd416941417018%_
                                                     _%$%id416939417013%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%loop416946417028%_
                                       _%$%target416943417023%_
                                       '())))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g416823416956%_)))))
                          (let () (declare (not safe)) (_%$%g416823416956%_)))
                      (let () (declare (not safe)) (_%$%g416823416956%_)))))
              (let () (declare (not safe)) (_%$%g416823416956%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop416934416998%_
                                     _%$%target416931416993%_
                                     '())))))
                             (_%__match429449429450%_
                              (lambda (_%$%e416919416961%_
                                       _%$%hd416920416964%_
                                       _%$%tl416921416966%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#call
                                       _%$%hd416920416964%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl416921416966%_))
                                        (let ((_%$%e416922416969%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl416921416966%_))))
                                          (let ((_%$%tl416924416974%_
                                                 (##cdr _%$%e416922416969%_))
                                                (_%$%hd416923416972%_
                                                 (##car _%$%e416922416969%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd416923416972%_))
                                                (let ((_%$%e416925416977%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd416923416972%_))))
                                                  (let ((_%$%tl416927416982%_
                                                         (##cdr _%$%e416925416977%_))
                                                        (_%$%hd416926416980%_
                                                         (##car _%$%e416925416977%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd416926416980%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#lambda
                                                               _%$%hd416926416980%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl416927416982%_))
                        (let ((_%$%e416928416985%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl416927416982%_))))
                          (let ((_%$%tl416930416990%_
                                 (##cdr _%$%e416928416985%_))
                                (_%$%hd416929416988%_
                                 (##car _%$%e416928416985%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair/null?
                                   _%$%hd416929416988%_))
                                (let ((_%__splice429236429237%_
                                       (let ()
                                         (##fast-call
                                          gx#syntax-split-splice->vector
                                          _%$%hd416929416988%_
                                          '0))))
                                  (let ((_%$%tl416933416995%_
                                         (##vector-ref
                                          _%__splice429236429237%_
                                          '1))
                                        (_%$%target416931416993%_
                                         (##vector-ref
                                          _%__splice429236429237%_
                                          '0)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl416933416995%_))
                                        (_%__match429481429482%_
                                         _%$%e416919416961%_
                                         _%$%hd416920416964%_
                                         _%$%tl416921416966%_
                                         _%$%e416922416969%_
                                         _%$%hd416923416972%_
                                         _%$%tl416924416974%_
                                         _%$%e416925416977%_
                                         _%$%hd416926416980%_
                                         _%$%tl416927416982%_
                                         _%$%e416928416985%_
                                         _%$%hd416929416988%_
                                         _%$%tl416930416990%_
                                         _%__splice429236429237%_
                                         _%$%target416931416993%_
                                         _%$%tl416933416995%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g416823416956%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g416823416956%_)))))
                        (let () (declare (not safe)) (_%$%g416823416956%_)))
                    (let () (declare (not safe)) (_%$%g416823416956%_)))
                (let () (declare (not safe)) (_%$%g416823416956%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g416823416956%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g416823416956%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g416823416956%_)))))
                             (_%__match429395429396%_
                              (lambda (_%$%e416895417327%_
                                       _%$%hd416896417330%_
                                       _%$%tl416897417332%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#letrec-values
                                       _%$%hd416896417330%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl416897417332%_))
                                        (let ((_%$%e416898417335%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl416897417332%_))))
                                          (let ((_%$%tl416900417340%_
                                                 (##cdr _%$%e416898417335%_))
                                                (_%$%hd416899417338%_
                                                 (##car _%$%e416898417335%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd416899417338%_))
                                                (let ((_%$%e416901417343%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd416899417338%_))))
                                                  (let ((_%$%tl416903417348%_
                                                         (##cdr _%$%e416901417343%_))
                                                        (_%$%hd416902417346%_
                                                         (##car _%$%e416901417343%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd416902417346%_))
                                                        (let ((_%$%e416904417351%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd416902417346%_))))
                  (let ((_%$%tl416906417356%_ (##cdr _%$%e416904417351%_))
                        (_%$%hd416905417354%_ (##car _%$%e416904417351%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd416905417354%_))
                        (let ((_%$%e416907417359%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd416905417354%_))))
                          (let ((_%$%tl416909417364%_
                                 (##cdr _%$%e416907417359%_))
                                (_%$%hd416908417362%_
                                 (##car _%$%e416907417359%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl416909417364%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl416906417356%_))
                                    (let ((_%$%e416910417367%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl416906417356%_))))
                                      (let ((_%$%tl416912417372%_
                                             (##cdr _%$%e416910417367%_))
                                            (_%$%hd416911417370%_
                                             (##car _%$%e416910417367%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl416912417372%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl416903417348%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl416900417340%_))
                                                    (let ((_%$%e416913417375%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl416900417340%_))))
                                                      (let ((_%$%tl416915417380%_
                                                             (##cdr _%$%e416913417375%_))
                                                            (_%$%hd416914417378%_
                                                             (##car _%$%e416913417375%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl416915417380%_))
                                                            (_%__kont429232429233%_
                                                             _%$%hd416914417378%_
                                                             _%$%hd416911417370%_
                                                             _%$%hd416908417362%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%g416823416956%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g416823416956%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g416823416956%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g416823416956%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g416823416956%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g416823416956%_)))))
                        (let () (declare (not safe)) (_%$%g416823416956%_)))))
                (let () (declare (not safe)) (_%$%g416823416956%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g416823416956%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g416823416956%_)))
                                    (_%__match429449429450%_
                                     _%$%e416895417327%_
                                     _%$%hd416896417330%_
                                     _%$%tl416897417332%_))))
                             (_%__match429379429380%_
                              (lambda (_%$%e416883417415%_
                                       _%$%hd416884417418%_
                                       _%$%tl416885417420%_
                                       _%$%e416886417423%_
                                       _%$%hd416887417426%_
                                       _%$%tl416888417428%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl416888417428%_))
                                    (let ((_%$%e416889417431%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl416888417428%_))))
                                      (let ((_%$%tl416891417436%_
                                             (##cdr _%$%e416889417431%_))
                                            (_%$%hd416890417434%_
                                             (##car _%$%e416889417431%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl416891417436%_))
                                            (_%__kont429230429231%_
                                             _%$%hd416890417434%_
                                             _%$%hd416887417426%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g416823416956%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g416823416956%_)))))
                             (_%__match429363429364%_
                              (lambda (_%$%e416845417461%_
                                       _%$%hd416846417464%_
                                       _%$%tl416847417466%_
                                       _%$%e416848417469%_
                                       _%$%hd416849417472%_
                                       _%$%tl416850417474%_
                                       _%$%e416851417477%_
                                       _%$%hd416852417480%_
                                       _%$%tl416853417482%_
                                       _%$%e416854417485%_
                                       _%$%hd416855417488%_
                                       _%$%tl416856417490%_
                                       _%$%e416857417493%_
                                       _%$%hd416858417496%_
                                       _%$%tl416859417498%_
                                       _%$%e416860417501%_
                                       _%$%hd416861417504%_
                                       _%$%tl416862417506%_
                                       _%$%e416863417509%_
                                       _%$%hd416864417512%_
                                       _%$%tl416865417514%_
                                       _%$%e416866417517%_
                                       _%$%hd416867417520%_
                                       _%$%tl416868417522%_
                                       _%$%e416869417525%_
                                       _%$%hd416870417528%_
                                       _%$%tl416871417530%_
                                       _%$%e416872417533%_
                                       _%$%hd416873417536%_
                                       _%$%tl416874417538%_
                                       _%$%e416875417541%_
                                       _%$%hd416876417544%_
                                       _%$%tl416877417546%_
                                       _%$%e416878417549%_
                                       _%$%hd416879417552%_
                                       _%$%tl416880417554%_)
                                (let ((_%$%g416840417557%_
                                       _%$%hd416879417552%_)
                                      (_%$%g416841417558%_
                                       _%$%tl416871417530%_)
                                      (_%$%g416842417559%_
                                       _%$%hd416876417544%_)
                                      (_%$%g416843417560%_
                                       _%$%hd416861417504%_)
                                      (_%$%g416844417561%_
                                       _%$%hd416858417496%_))
                                  (if (let ()
                                        (##fast-call
                                         gxc#runtime-identifier=?
                                         _%$%g416842417559%_
                                         'gx#syntax-split-splice))
                                      (_%__kont429228429229%_
                                       _%$%g416840417557%_
                                       _%$%g416841417558%_
                                       _%$%g416842417559%_
                                       _%$%g416843417560%_
                                       _%$%g416844417561%_)
                                      (_%__kont429230429231%_
                                       _%$%hd416879417552%_
                                       _%$%hd416849417472%_)))))
                             (_%__match429277429278%_
                              (lambda (_%$%e416845417461%_
                                       _%$%hd416846417464%_
                                       _%$%tl416847417466%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#let-values
                                       _%$%hd416846417464%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl416847417466%_))
                                        (let ((_%$%e416848417469%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl416847417466%_))))
                                          (let ((_%$%tl416850417474%_
                                                 (##cdr _%$%e416848417469%_))
                                                (_%$%hd416849417472%_
                                                 (##car _%$%e416848417469%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd416849417472%_))
                                                (let ((_%$%e416851417477%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd416849417472%_))))
                                                  (let ((_%$%tl416853417482%_
                                                         (##cdr _%$%e416851417477%_))
                                                        (_%$%hd416852417480%_
                                                         (##car _%$%e416851417477%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd416852417480%_))
                                                        (let ((_%$%e416854417485%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd416852417480%_))))
                  (let ((_%$%tl416856417490%_ (##cdr _%$%e416854417485%_))
                        (_%$%hd416855417488%_ (##car _%$%e416854417485%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd416855417488%_))
                        (let ((_%$%e416857417493%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd416855417488%_))))
                          (let ((_%$%tl416859417498%_
                                 (##cdr _%$%e416857417493%_))
                                (_%$%hd416858417496%_
                                 (##car _%$%e416857417493%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl416859417498%_))
                                (let ((_%$%e416860417501%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl416859417498%_))))
                                  (let ((_%$%tl416862417506%_
                                         (##cdr _%$%e416860417501%_))
                                        (_%$%hd416861417504%_
                                         (##car _%$%e416860417501%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl416862417506%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl416856417490%_))
                                            (let ((_%$%e416863417509%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl416856417490%_))))
                                              (let ((_%$%tl416865417514%_
                                                     (##cdr _%$%e416863417509%_))
                                                    (_%$%hd416864417512%_
                                                     (##car _%$%e416863417509%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd416864417512%_))
                                                    (let ((_%$%e416866417517%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd416864417512%_))))
                                                      (let ((_%$%tl416868417522%_
                                                             (##cdr _%$%e416866417517%_))
                                                            (_%$%hd416867417520%_
                                                             (##car _%$%e416866417517%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd416867417520%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#stx-eq?
                           '%#call
                           _%$%hd416867417520%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl416868417522%_))
                            (let ((_%$%e416869417525%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl416868417522%_))))
                              (let ((_%$%tl416871417530%_
                                     (##cdr _%$%e416869417525%_))
                                    (_%$%hd416870417528%_
                                     (##car _%$%e416869417525%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd416870417528%_))
                                    (let ((_%$%e416872417533%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd416870417528%_))))
                                      (let ((_%$%tl416874417538%_
                                             (##cdr _%$%e416872417533%_))
                                            (_%$%hd416873417536%_
                                             (##car _%$%e416872417533%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd416873417536%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#ref
                                                   _%$%hd416873417536%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl416874417538%_))
                                                    (let ((_%$%e416875417541%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl416874417538%_))))
                                                      (let ((_%$%tl416877417546%_
                                                             (##cdr _%$%e416875417541%_))
                                                            (_%$%hd416876417544%_
                                                             (##car _%$%e416875417541%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl416877417546%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-null? _%$%tl416865417514%_))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl416853417482%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl416850417474%_))
                                (let ((_%$%e416878417549%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl416850417474%_))))
                                  (let ((_%$%tl416880417554%_
                                         (##cdr _%$%e416878417549%_))
                                        (_%$%hd416879417552%_
                                         (##car _%$%e416878417549%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl416880417554%_))
                                        (_%__match429363429364%_
                                         _%$%e416845417461%_
                                         _%$%hd416846417464%_
                                         _%$%tl416847417466%_
                                         _%$%e416848417469%_
                                         _%$%hd416849417472%_
                                         _%$%tl416850417474%_
                                         _%$%e416851417477%_
                                         _%$%hd416852417480%_
                                         _%$%tl416853417482%_
                                         _%$%e416854417485%_
                                         _%$%hd416855417488%_
                                         _%$%tl416856417490%_
                                         _%$%e416857417493%_
                                         _%$%hd416858417496%_
                                         _%$%tl416859417498%_
                                         _%$%e416860417501%_
                                         _%$%hd416861417504%_
                                         _%$%tl416862417506%_
                                         _%$%e416863417509%_
                                         _%$%hd416864417512%_
                                         _%$%tl416865417514%_
                                         _%$%e416866417517%_
                                         _%$%hd416867417520%_
                                         _%$%tl416868417522%_
                                         _%$%e416869417525%_
                                         _%$%hd416870417528%_
                                         _%$%tl416871417530%_
                                         _%$%e416872417533%_
                                         _%$%hd416873417536%_
                                         _%$%tl416874417538%_
                                         _%$%e416875417541%_
                                         _%$%hd416876417544%_
                                         _%$%tl416877417546%_
                                         _%$%e416878417549%_
                                         _%$%hd416879417552%_
                                         _%$%tl416880417554%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g416823416956%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g416823416956%_)))
                            (_%__match429379429380%_
                             _%$%e416845417461%_
                             _%$%hd416846417464%_
                             _%$%tl416847417466%_
                             _%$%e416848417469%_
                             _%$%hd416849417472%_
                             _%$%tl416850417474%_))
                        (_%__match429379429380%_
                         _%$%e416845417461%_
                         _%$%hd416846417464%_
                         _%$%tl416847417466%_
                         _%$%e416848417469%_
                         _%$%hd416849417472%_
                         _%$%tl416850417474%_))
                    (_%__match429379429380%_
                     _%$%e416845417461%_
                     _%$%hd416846417464%_
                     _%$%tl416847417466%_
                     _%$%e416848417469%_
                     _%$%hd416849417472%_
                     _%$%tl416850417474%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match429379429380%_
                                                     _%$%e416845417461%_
                                                     _%$%hd416846417464%_
                                                     _%$%tl416847417466%_
                                                     _%$%e416848417469%_
                                                     _%$%hd416849417472%_
                                                     _%$%tl416850417474%_))
                                                (_%__match429379429380%_
                                                 _%$%e416845417461%_
                                                 _%$%hd416846417464%_
                                                 _%$%tl416847417466%_
                                                 _%$%e416848417469%_
                                                 _%$%hd416849417472%_
                                                 _%$%tl416850417474%_))
                                            (_%__match429379429380%_
                                             _%$%e416845417461%_
                                             _%$%hd416846417464%_
                                             _%$%tl416847417466%_
                                             _%$%e416848417469%_
                                             _%$%hd416849417472%_
                                             _%$%tl416850417474%_))))
                                    (_%__match429379429380%_
                                     _%$%e416845417461%_
                                     _%$%hd416846417464%_
                                     _%$%tl416847417466%_
                                     _%$%e416848417469%_
                                     _%$%hd416849417472%_
                                     _%$%tl416850417474%_))))
                            (_%__match429379429380%_
                             _%$%e416845417461%_
                             _%$%hd416846417464%_
                             _%$%tl416847417466%_
                             _%$%e416848417469%_
                             _%$%hd416849417472%_
                             _%$%tl416850417474%_))
                        (_%__match429379429380%_
                         _%$%e416845417461%_
                         _%$%hd416846417464%_
                         _%$%tl416847417466%_
                         _%$%e416848417469%_
                         _%$%hd416849417472%_
                         _%$%tl416850417474%_))
                    (_%__match429379429380%_
                     _%$%e416845417461%_
                     _%$%hd416846417464%_
                     _%$%tl416847417466%_
                     _%$%e416848417469%_
                     _%$%hd416849417472%_
                     _%$%tl416850417474%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match429379429380%_
                                                     _%$%e416845417461%_
                                                     _%$%hd416846417464%_
                                                     _%$%tl416847417466%_
                                                     _%$%e416848417469%_
                                                     _%$%hd416849417472%_
                                                     _%$%tl416850417474%_))))
                                            (_%__match429379429380%_
                                             _%$%e416845417461%_
                                             _%$%hd416846417464%_
                                             _%$%tl416847417466%_
                                             _%$%e416848417469%_
                                             _%$%hd416849417472%_
                                             _%$%tl416850417474%_))
                                        (_%__match429379429380%_
                                         _%$%e416845417461%_
                                         _%$%hd416846417464%_
                                         _%$%tl416847417466%_
                                         _%$%e416848417469%_
                                         _%$%hd416849417472%_
                                         _%$%tl416850417474%_))))
                                (_%__match429379429380%_
                                 _%$%e416845417461%_
                                 _%$%hd416846417464%_
                                 _%$%tl416847417466%_
                                 _%$%e416848417469%_
                                 _%$%hd416849417472%_
                                 _%$%tl416850417474%_))))
                        (_%__match429379429380%_
                         _%$%e416845417461%_
                         _%$%hd416846417464%_
                         _%$%tl416847417466%_
                         _%$%e416848417469%_
                         _%$%hd416849417472%_
                         _%$%tl416850417474%_))))
                (_%__match429379429380%_
                 _%$%e416845417461%_
                 _%$%hd416846417464%_
                 _%$%tl416847417466%_
                 _%$%e416848417469%_
                 _%$%hd416849417472%_
                 _%$%tl416850417474%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match429379429380%_
                                                 _%$%e416845417461%_
                                                 _%$%hd416846417464%_
                                                 _%$%tl416847417466%_
                                                 _%$%e416848417469%_
                                                 _%$%hd416849417472%_
                                                 _%$%tl416850417474%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g416823416956%_)))
                                    (_%__match429395429396%_
                                     _%$%e416845417461%_
                                     _%$%hd416846417464%_
                                     _%$%tl416847417466%_)))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx429224429225%_))
                            (let ((_%$%e416828417610%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx429224429225%_))))
                              (let ((_%$%tl416830417615%_
                                     (##cdr _%$%e416828417610%_))
                                    (_%$%hd416829417613%_
                                     (##car _%$%e416828417610%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd416829417613%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#if
                                           _%$%hd416829417613%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl416830417615%_))
                                            (let ((_%$%e416831417618%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl416830417615%_))))
                                              (let ((_%$%tl416833417623%_
                                                     (##cdr _%$%e416831417618%_))
                                                    (_%$%hd416832417621%_
                                                     (##car _%$%e416831417618%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl416833417623%_))
                                                    (let ((_%$%e416834417626%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl416833417623%_))))
                                                      (let ((_%$%tl416836417631%_
                                                             (##cdr _%$%e416834417626%_))
                                                            (_%$%hd416835417629%_
                                                             (##car _%$%e416834417626%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl416836417631%_))
                                                            (let ((_%$%e416837417634%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl416836417631%_))))
                      (let ((_%$%tl416839417639%_ (##cdr _%$%e416837417634%_))
                            (_%$%hd416838417637%_ (##car _%$%e416837417634%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl416839417639%_))
                            (_%__kont429226429227%_
                             _%$%hd416838417637%_
                             _%$%hd416835417629%_
                             _%$%hd416832417621%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g416823416956%_)))))
                    (let () (declare (not safe)) (_%$%g416823416956%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g416823416956%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g416823416956%_)))
                                        (_%__match429277429278%_
                                         _%$%e416828417610%_
                                         _%$%hd416829417613%_
                                         _%$%tl416830417615%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g416823416956%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g416823416956%_))))))))
               (_%xform-loop-e416433%_
                (lambda (_%expr416642%_
                         _%kont-id416643%_
                         _%kont-box416644%_
                         _%negation-id416645%_)
                  (let* ((_%$%g416647416687%_
                          (lambda (_%$%g416648416684%_)
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g416648416684%_))))
                         (_%$%g416646416811%_
                          (lambda (_%$%g416648416690%_)
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%g416648416690%_))
                                (let ((_%$%e416653416692%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g416648416690%_))))
                                  (let ((_%$%hd416654416695%_
                                         (##car _%$%e416653416692%_))
                                        (_%$%tl416655416697%_
                                         (##cdr _%$%e416653416692%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd416654416695%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#lambda
                                               _%$%hd416654416695%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl416655416697%_))
                                                (let ((_%$%e416656416700%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl416655416697%_))))
                                                  (let ((_%$%hd416657416703%_
                                                         (##car _%$%e416656416700%_))
                                                        (_%$%tl416658416705%_
                                                         (##cdr _%$%e416656416700%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair/null?
                                                           _%$%hd416657416703%_))
                                                        (let ((_g429934_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call
                          gx#syntax-split-splice
                          _%$%hd416657416703%_
                          '0))))
                  (begin
                    #!void
                    (let ((_%$%target416659416708%_ (##values-ref _g429934_ 0))
                          (_%$%tl416661416710%_ (##values-ref _g429934_ 1)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl416661416710%_))
                          (letrec ((_%$%loop416662416713%_
                                    (lambda (_%$%hd416660416716%_
                                             _%$%id416666416718%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%hd416660416716%_))
                                          (let ((_%$%e416663416720%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%hd416660416716%_))))
                                            (let ((_%$%lp-hd416664416723%_
                                                   (##car _%$%e416663416720%_))
                                                  (_%$%lp-tl416665416725%_
                                                   (##cdr _%$%e416663416720%_)))
                                              (let ((__tmp429935
                                                     (cons _%$%lp-hd416664416723%_
                                                           _%$%id416666416718%_)))
                                                (declare (not safe))
                                                (_%$%loop416662416713%_
                                                 _%$%lp-tl416665416725%_
                                                 __tmp429935))))
                                          (let ((_%$%id416667416728%_
                                                 (reverse _%$%id416666416718%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl416658416705%_))
                                                (let ((_%$%e416668416730%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl416658416705%_))))
                                                  (let ((_%$%hd416669416733%_
                                                         (##car _%$%e416668416730%_))
                                                        (_%$%tl416670416735%_
                                                         (##cdr _%$%e416668416730%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd416669416733%_))
                                                        (let ((_%$%e416671416738%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd416669416733%_))))
                  (let ((_%$%hd416672416741%_ (##car _%$%e416671416738%_))
                        (_%$%tl416673416743%_ (##cdr _%$%e416671416738%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd416672416741%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#if
                               _%$%hd416672416741%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl416673416743%_))
                                (let ((_%$%e416674416746%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl416673416743%_))))
                                  (let ((_%$%hd416675416749%_
                                         (##car _%$%e416674416746%_))
                                        (_%$%tl416676416751%_
                                         (##cdr _%$%e416674416746%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl416676416751%_))
                                        (let ((_%$%e416677416754%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl416676416751%_))))
                                          (let ((_%$%hd416678416757%_
                                                 (##car _%$%e416677416754%_))
                                                (_%$%tl416679416759%_
                                                 (##cdr _%$%e416677416754%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl416679416759%_))
                                                (let ((_%$%e416680416762%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl416679416759%_))))
                                                  (let ((_%$%hd416681416765%_
                                                         (##car _%$%e416680416762%_))
                                                        (_%$%tl416682416767%_
                                                         (##cdr _%$%e416680416762%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl416682416767%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl416670416735%_))
                                                            (let ((_%E416802%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (declare (not safe))
                             (_%xform-e416432%_
                              _%$%hd416681416765%_
                              _%kont-id416643%_
                              _%kont-box416644%_
                              _%negation-id416645%_))))
                      (cons '%#lambda
                            (cons (let ((__tmp429936
                                         (lambda (_%$%g416803416806%_
                                                  _%$%g416804416808%_)
                                           (cons _%$%g416803416806%_
                                                 _%$%g416804416808%_))))
                                    (##fast-call
                                     foldr__0
                                     __tmp429936
                                     '()
                                     _%$%id416667416728%_))
                                  (cons (cons '%#if
                                              (cons _%$%hd416675416749%_
                                                    (cons _%$%hd416678416757%_
                                                          (cons _%E416802%_
                                                                '()))))
                                        '()))))
                    (let ()
                      (declare (not safe))
                      (_%$%g416647416687%_ _%$%g416648416690%_)))
                (let ()
                  (declare (not safe))
                  (_%$%g416647416687%_ _%$%g416648416690%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g416647416687%_
                                                   _%$%g416648416690%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g416647416687%_
                                           _%$%g416648416690%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g416647416687%_ _%$%g416648416690%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g416647416687%_ _%$%g416648416690%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%g416647416687%_ _%$%g416648416690%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g416647416687%_ _%$%g416648416690%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g416647416687%_
                                                   _%$%g416648416690%_))))))))
                            (let ()
                              (declare (not safe))
                              (_%$%loop416662416713%_
                               _%$%target416659416708%_
                               '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g416647416687%_ _%$%g416648416690%_))))))
                (let ()
                  (declare (not safe))
                  (_%$%g416647416687%_ _%$%g416648416690%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g416647416687%_
                                                   _%$%g416648416690%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g416647416687%_
                                               _%$%g416648416690%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g416647416687%_
                                           _%$%g416648416690%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g416647416687%_
                                   _%$%g416648416690%_))))))
                    (declare (not safe))
                    (_%$%g416646416811%_ _%expr416642%_))))
               (_%clause-e416434%_
                (lambda (_%clause-lambda416512%_
                         _%kont-id416513%_
                         _%rest416514%_)
                  (letrec* ((_%kont-box416516%_ (box '#f)))
                    (let* ((_%negation-id416560%_
                            (let* ((_%$%rest416521416531%_ _%rest416514%_)
                                   (_%$%else416523416539%_
                                    (lambda () _%negation-id416430%_))
                                   (_%$%K416525416545%_
                                    (lambda (_%clause416542%_
                                             _%clause-id416543%_)
                                      _%clause-id416543%_)))
                              (if (pair? _%$%rest416521416531%_)
                                  (let ((_%$%hd416526416548%_
                                         (##car _%$%rest416521416531%_)))
                                    (if (pair? _%$%hd416526416548%_)
                                        (let ((_%$%hd416528416551%_
                                               (##car _%$%hd416526416548%_))
                                              (_%$%tl416529416553%_
                                               (##cdr _%$%hd416526416548%_)))
                                          (let* ((_%clause-id416556%_
                                                  _%$%hd416528416551%_)
                                                 (_%clause416558%_
                                                  _%$%tl416529416553%_))
                                            (declare (not safe))
                                            (_%$%K416525416545%_
                                             _%clause416558%_
                                             _%clause-id416556%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else416523416539%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else416523416539%_)))))
                           (_%$%g416562416582%_
                            (lambda (_%$%g416563416579%_)
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%$%g416563416579%_))))
                           (_%$%g416561416639%_
                            (lambda (_%$%g416563416585%_)
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%g416563416585%_))
                                  (let ((_%$%e416566416587%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%g416563416585%_))))
                                    (let ((_%$%hd416567416590%_
                                           (##car _%$%e416566416587%_))
                                          (_%$%tl416568416592%_
                                           (##cdr _%$%e416566416587%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#identifier?
                                             _%$%hd416567416590%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#lambda
                                                 _%$%hd416567416590%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl416568416592%_))
                                                  (let ((_%$%e416569416595%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl416568416592%_))))
                                                    (let ((_%$%hd416570416598%_
                                                           (##car _%$%e416569416595%_))
                                                          (_%$%tl416571416600%_
                                                           (##cdr _%$%e416569416595%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd416570416598%_))
                                                          (let ((_%$%e416572416603%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd416570416598%_))))
                    (let ((_%$%hd416573416606%_ (##car _%$%e416572416603%_))
                          (_%$%tl416574416608%_ (##cdr _%$%e416572416603%_)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl416574416608%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl416571416600%_))
                              (let ((_%$%e416575416611%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl416571416600%_))))
                                (let ((_%$%hd416576416614%_
                                       (##car _%$%e416575416611%_))
                                      (_%$%tl416577416616%_
                                       (##cdr _%$%e416575416611%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl416577416616%_))
                                      (let ((_%body416637%_
                                             (let ()
                                               (declare (not safe))
                                               (_%xform-e416432%_
                                                _%$%hd416576416614%_
                                                _%kont-id416513%_
                                                _%kont-box416516%_
                                                _%negation-id416560%_))))
                                        (values (cons '%#lambda
                                                      (cons (cons _%$%hd416573416606%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '())
                    (cons _%body416637%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (unbox _%kont-box416516%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g416562416582%_
                                         _%$%g416563416585%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g416562416582%_ _%$%g416563416585%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%g416562416582%_ _%$%g416563416585%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g416562416582%_ _%$%g416563416585%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g416562416582%_
                                                     _%$%g416563416585%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g416562416582%_
                                                 _%$%g416563416585%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g416562416582%_
                                             _%$%g416563416585%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g416562416582%_
                                     _%$%g416563416585%_))))))
                      (declare (not safe))
                      (_%$%g416561416639%_ _%clause-lambda416512%_))))))
        (let _%lp416436%_ ((_%rest416438%_ _%clauses416429%_)
                           (_%clauses416439%_ '())
                           (_%konts416440%_ '()))
          (let* ((_%$%rest416441416449%_ _%rest416438%_)
                 (_%$%else416443416457%_
                  (lambda ()
                    (values (reverse _%clauses416439%_)
                            (reverse _%konts416440%_))))
                 (_%$%K416445416500%_
                  (lambda (_%rest416460%_ _%clause416461%_)
                    (let* ((_%$%clause416462416469%_ _%clause416461%_)
                           (_%$%E416464416472%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (error '"No clause matching"
                                       _%$%clause416462416469%_
                                       '([clause-id . clause-lambda])))
                              '#!void))
                           (_%$%K416465416488%_
                            (lambda (_%clause-lambda416475%_
                                     _%clause-id416476%_)
                              (let* ((_%id416478%_
                                      (let ((__tmp429937 (##gensym '__kont)))
                                        (##fast-call
                                         make-symbol__0
                                         __tmp429937)))
                                     (_%id416480%_
                                      (let ()
                                        (##fast-call
                                         gx#core-quote-syntax__0
                                         _%id416478%_)))
                                     (_%_416482%_
                                      (let ()
                                        (##fast-call
                                         gxc#compile-bind-runtime!
                                         _%id416480%_)))
                                     (_g429938_
                                      (let ()
                                        (declare (not safe))
                                        (_%clause-e416434%_
                                         _%clause-lambda416475%_
                                         _%id416480%_
                                         _%rest416460%_))))
                                (begin
                                  #!void
                                  (let ((_%clause-lambda416484%_
                                         (##values-ref _g429938_ 0))
                                        (_%kont416485%_
                                         (##values-ref _g429938_ 1)))
                                    (let ((__tmp429940
                                           (cons (cons _%clause-id416476%_
                                                       _%clause-lambda416484%_)
                                                 _%clauses416439%_))
                                          (__tmp429939
                                           (cons (cons _%id416480%_
                                                       _%kont416485%_)
                                                 _%konts416440%_)))
                                      (declare (not safe))
                                      (_%lp416436%_
                                       _%rest416460%_
                                       __tmp429940
                                       __tmp429939))))))))
                      (if (pair? _%$%clause416462416469%_)
                          (let ((_%$%hd416466416491%_
                                 (##car _%$%clause416462416469%_))
                                (_%$%tl416467416493%_
                                 (##cdr _%$%clause416462416469%_)))
                            (let* ((_%clause-id416496%_ _%$%hd416466416491%_)
                                   (_%clause-lambda416498%_
                                    _%$%tl416467416493%_))
                              (declare (not safe))
                              (_%$%K416465416488%_
                               _%clause-lambda416498%_
                               _%clause-id416496%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%E416464416472%_)))))))
            (if (pair? _%$%rest416441416449%_)
                (let ((_%$%hd416446416503%_ (##car _%$%rest416441416449%_))
                      (_%$%tl416447416505%_ (##cdr _%$%rest416441416449%_)))
                  (let* ((_%clause416508%_ _%$%hd416446416503%_)
                         (_%rest416510%_ _%$%tl416447416505%_))
                    (declare (not safe))
                    (_%$%K416445416500%_ _%rest416510%_ _%clause416508%_)))
                (let () (declare (not safe)) (_%$%else416443416457%_))))))))
  (define gxc#optimize-syntax-case-closure
    (lambda (_%clause415778%_ _%negation415779%_ _%target415780%_)
      (letrec ((_%closure-e415782%_
                (lambda (_%expr415898%_)
                  (let* ((_%__stx429484429485%_ _%expr415898%_)
                         (_%$%g415905416020%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx429484429485%_)))))
                    (let ((_%__kont429486429487%_
                           (lambda (_%$%g415907416407%_
                                    _%$%g415908416408%_
                                    _%$%g415909416409%_)
                             (cons '%#if
                                   (cons _%$%g415909416409%_
                                         (cons (let ()
                                                 (declare (not safe))
                                                 (_%closure-e415782%_
                                                  _%$%g415908416408%_))
                                               (cons (let ()
                                                       (declare (not safe))
                                                       (_%closure-e415782%_
                                                        _%$%g415907416407%_))
                                                     '()))))))
                          (_%__kont429488429489%_
                           (lambda (_%$%g415922416355%_ _%$%g415923416356%_)
                             (cons '%#let-values
                                   (cons _%$%g415923416356%_
                                         (cons (let ()
                                                 (declare (not safe))
                                                 (_%closure-e415782%_
                                                  _%$%g415922416355%_))
                                               '())))))
                          (_%__kont429490429491%_
                           (lambda (_%$%g415933416301%_
                                    _%$%g415934416302%_
                                    _%$%g415935416303%_)
                             (cons '%#letrec-values
                                   (cons (cons (cons (cons _%$%g415935416303%_
                                                           '())
                                                     (cons (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%closure-e415782%_
                                                              _%$%g415934416302%_))
                                                           '()))
                                               '())
                                         (cons _%$%g415933416301%_ '())))))
                          (_%__kont429492429493%_
                           (lambda (_%$%g415957416214%_ _%$%g415958416215%_)
                             (cons '%#lambda
                                   (cons (let ((__tmp429941
                                                (lambda (_%$%g416232416235%_
                                                         _%$%g416233416237%_)
                                                  (cons _%$%g416232416235%_
                                                        _%$%g416233416237%_))))
                                           (##fast-call
                                            foldr__0
                                            __tmp429941
                                            '()
                                            _%$%g415958416215%_))
                                         (cons (let ()
                                                 (declare (not safe))
                                                 (_%closure-e415782%_
                                                  _%$%g415957416214%_))
                                               '())))))
                          (_%__kont429496429497%_
                           (lambda (_%$%g415977416146%_)
                             (cons '%#call
                                   (cons (cons (let ()
                                                 (##fast-call
                                                  gx#datum->syntax__0
                                                  '#f
                                                  '%#ref))
                                               (cons _%$%g415977416146%_ '()))
                                         '()))))
                          (_%__kont429498429499%_
                           (lambda (_%$%g415993416079%_ _%$%g415994416080%_)
                             _%expr415898%_)))
                      (let* ((_%__match429717429718%_
                              (lambda (_%$%e415995416025%_
                                       _%$%hd415996416028%_
                                       _%$%tl415997416030%_
                                       _%$%e415998416033%_
                                       _%$%hd415999416036%_
                                       _%$%tl416000416038%_
                                       _%$%e416001416041%_
                                       _%$%hd416002416044%_
                                       _%$%tl416003416046%_
                                       _%$%e416004416049%_
                                       _%$%hd416005416052%_
                                       _%$%tl416006416054%_
                                       _%__splice429500429501%_
                                       _%$%target416007416057%_
                                       _%$%tl416009416059%_)
                                (letrec ((_%$%loop416010416062%_
                                          (lambda (_%$%hd416008416065%_
                                                   _%$%arg416014416067%_)
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd416008416065%_))
                                                (let ((_%$%e416011416069%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd416008416065%_))))
                                                  (let ((_%$%lp-tl416013416074%_
                                                         (##cdr _%$%e416011416069%_))
                                                        (_%$%lp-hd416012416072%_
                                                         (##car _%$%e416011416069%_)))
                                                    (let ((__tmp429942
                                                           (cons _%$%lp-hd416012416072%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%arg416014416067%_)))
              (declare (not safe))
              (_%$%loop416010416062%_ _%$%lp-tl416013416074%_ __tmp429942))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%arg416015416077%_
                                                       (reverse _%$%arg416014416067%_)))
                                                  (_%__kont429498429499%_
                                                   _%$%arg416015416077%_
                                                   _%$%hd416005416052%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop416010416062%_
                                     _%$%target416007416057%_
                                     '())))))
                             (_%__match429709429710%_
                              (lambda (_%$%e415995416025%_
                                       _%$%hd415996416028%_
                                       _%$%tl415997416030%_
                                       _%$%e415998416033%_
                                       _%$%hd415999416036%_
                                       _%$%tl416000416038%_
                                       _%$%e416001416041%_
                                       _%$%hd416002416044%_
                                       _%$%tl416003416046%_
                                       _%$%e416004416049%_
                                       _%$%hd416005416052%_
                                       _%$%tl416006416054%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%tl416000416038%_))
                                    (let ((_%__splice429500429501%_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice->vector
                                              _%$%tl416000416038%_
                                              '0))))
                                      (let ((_%$%tl416009416059%_
                                             (##vector-ref
                                              _%__splice429500429501%_
                                              '1))
                                            (_%$%target416007416057%_
                                             (##vector-ref
                                              _%__splice429500429501%_
                                              '0)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl416009416059%_))
                                            (_%__match429717429718%_
                                             _%$%e415995416025%_
                                             _%$%hd415996416028%_
                                             _%$%tl415997416030%_
                                             _%$%e415998416033%_
                                             _%$%hd415999416036%_
                                             _%$%tl416000416038%_
                                             _%$%e416001416041%_
                                             _%$%hd416002416044%_
                                             _%$%tl416003416046%_
                                             _%$%e416004416049%_
                                             _%$%hd416005416052%_
                                             _%$%tl416006416054%_
                                             _%__splice429500429501%_
                                             _%$%target416007416057%_
                                             _%$%tl416009416059%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g415905416020%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g415905416020%_)))))
                             (_%__match429675429676%_
                              (lambda (_%$%e415978416106%_
                                       _%$%hd415979416109%_
                                       _%$%tl415980416111%_
                                       _%$%e415981416114%_
                                       _%$%hd415982416117%_
                                       _%$%tl415983416119%_
                                       _%$%e415984416122%_
                                       _%$%hd415985416125%_
                                       _%$%tl415986416127%_
                                       _%$%e415987416130%_
                                       _%$%hd415988416133%_
                                       _%$%tl415989416135%_
                                       _%$%e415990416138%_
                                       _%$%hd415991416141%_
                                       _%$%tl415992416143%_)
                                (let ((_%$%g415977416146%_
                                       _%$%hd415988416133%_))
                                  (if (let ()
                                        (##fast-call
                                         gxc#compile-free-identifier=?
                                         _%$%g415977416146%_
                                         _%negation415779%_))
                                      (_%__kont429496429497%_
                                       _%$%g415977416146%_)
                                      (_%__match429709429710%_
                                       _%$%e415978416106%_
                                       _%$%hd415979416109%_
                                       _%$%tl415980416111%_
                                       _%$%e415981416114%_
                                       _%$%hd415982416117%_
                                       _%$%tl415983416119%_
                                       _%$%e415984416122%_
                                       _%$%hd415985416125%_
                                       _%$%tl415986416127%_
                                       _%$%e415987416130%_
                                       _%$%hd415988416133%_
                                       _%$%tl415989416135%_)))))
                             (_%__match429641429642%_
                              (lambda (_%$%e415978416106%_
                                       _%$%hd415979416109%_
                                       _%$%tl415980416111%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#call
                                       _%$%hd415979416109%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl415980416111%_))
                                        (let ((_%$%e415981416114%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl415980416111%_))))
                                          (let ((_%$%tl415983416119%_
                                                 (##cdr _%$%e415981416114%_))
                                                (_%$%hd415982416117%_
                                                 (##car _%$%e415981416114%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd415982416117%_))
                                                (let ((_%$%e415984416122%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd415982416117%_))))
                                                  (let ((_%$%tl415986416127%_
                                                         (##cdr _%$%e415984416122%_))
                                                        (_%$%hd415985416125%_
                                                         (##car _%$%e415984416122%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd415985416125%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#ref
                                                               _%$%hd415985416125%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl415986416127%_))
                        (let ((_%$%e415987416130%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl415986416127%_))))
                          (let ((_%$%tl415989416135%_
                                 (##cdr _%$%e415987416130%_))
                                (_%$%hd415988416133%_
                                 (##car _%$%e415987416130%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl415989416135%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl415983416119%_))
                                    (let ((_%$%e415990416138%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl415983416119%_))))
                                      (let ((_%$%tl415992416143%_
                                             (##cdr _%$%e415990416138%_))
                                            (_%$%hd415991416141%_
                                             (##car _%$%e415990416138%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl415992416143%_))
                                            (_%__match429675429676%_
                                             _%$%e415978416106%_
                                             _%$%hd415979416109%_
                                             _%$%tl415980416111%_
                                             _%$%e415981416114%_
                                             _%$%hd415982416117%_
                                             _%$%tl415983416119%_
                                             _%$%e415984416122%_
                                             _%$%hd415985416125%_
                                             _%$%tl415986416127%_
                                             _%$%e415987416130%_
                                             _%$%hd415988416133%_
                                             _%$%tl415989416135%_
                                             _%$%e415990416138%_
                                             _%$%hd415991416141%_
                                             _%$%tl415992416143%_)
                                            (_%__match429709429710%_
                                             _%$%e415978416106%_
                                             _%$%hd415979416109%_
                                             _%$%tl415980416111%_
                                             _%$%e415981416114%_
                                             _%$%hd415982416117%_
                                             _%$%tl415983416119%_
                                             _%$%e415984416122%_
                                             _%$%hd415985416125%_
                                             _%$%tl415986416127%_
                                             _%$%e415987416130%_
                                             _%$%hd415988416133%_
                                             _%$%tl415989416135%_))))
                                    (_%__match429709429710%_
                                     _%$%e415978416106%_
                                     _%$%hd415979416109%_
                                     _%$%tl415980416111%_
                                     _%$%e415981416114%_
                                     _%$%hd415982416117%_
                                     _%$%tl415983416119%_
                                     _%$%e415984416122%_
                                     _%$%hd415985416125%_
                                     _%$%tl415986416127%_
                                     _%$%e415987416130%_
                                     _%$%hd415988416133%_
                                     _%$%tl415989416135%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g415905416020%_)))))
                        (let () (declare (not safe)) (_%$%g415905416020%_)))
                    (let () (declare (not safe)) (_%$%g415905416020%_)))
                (let () (declare (not safe)) (_%$%g415905416020%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g415905416020%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g415905416020%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g415905416020%_)))))
                             (_%__match429633429634%_
                              (lambda (_%$%e415959416168%_
                                       _%$%hd415960416171%_
                                       _%$%tl415961416173%_
                                       _%$%e415962416176%_
                                       _%$%hd415963416179%_
                                       _%$%tl415964416181%_
                                       _%__splice429494429495%_
                                       _%$%target415965416184%_
                                       _%$%tl415967416186%_)
                                (letrec ((_%$%loop415968416189%_
                                          (lambda (_%$%hd415966416192%_
                                                   _%$%id415972416194%_)
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd415966416192%_))
                                                (let ((_%$%e415969416196%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd415966416192%_))))
                                                  (let ((_%$%lp-tl415971416201%_
                                                         (##cdr _%$%e415969416196%_))
                                                        (_%$%lp-hd415970416199%_
                                                         (##car _%$%e415969416196%_)))
                                                    (let ((__tmp429943
                                                           (cons _%$%lp-hd415970416199%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%id415972416194%_)))
              (declare (not safe))
              (_%$%loop415968416189%_ _%$%lp-tl415971416201%_ __tmp429943))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%id415973416204%_
                                                       (reverse _%$%id415972416194%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl415964416181%_))
                                                      (let ((_%$%e415974416206%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl415964416181%_))))
                                                        (let ((_%$%tl415976416211%_
                                                               (##cdr _%$%e415974416206%_))
                                                              (_%$%hd415975416209%_
                                                               (##car _%$%e415974416206%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl415976416211%_))
                      (_%__kont429492429493%_
                       _%$%hd415975416209%_
                       _%$%id415973416204%_)
                      (let () (declare (not safe)) (_%$%g415905416020%_)))))
              (let () (declare (not safe)) (_%$%g415905416020%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop415968416189%_
                                     _%$%target415965416184%_
                                     '())))))
                             (_%__match429617429618%_
                              (lambda (_%$%e415959416168%_
                                       _%$%hd415960416171%_
                                       _%$%tl415961416173%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#lambda
                                       _%$%hd415960416171%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl415961416173%_))
                                        (let ((_%$%e415962416176%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl415961416173%_))))
                                          (let ((_%$%tl415964416181%_
                                                 (##cdr _%$%e415962416176%_))
                                                (_%$%hd415963416179%_
                                                 (##car _%$%e415962416176%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair/null?
                                                   _%$%hd415963416179%_))
                                                (let ((_%__splice429494429495%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#syntax-split-splice->vector
                                                          _%$%hd415963416179%_
                                                          '0))))
                                                  (let ((_%$%tl415967416186%_
                                                         (##vector-ref
                                                          _%__splice429494429495%_
                                                          '1))
                                                        (_%$%target415965416184%_
                                                         (##vector-ref
                                                          _%__splice429494429495%_
                                                          '0)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl415967416186%_))
                                                        (_%__match429633429634%_
                                                         _%$%e415959416168%_
                                                         _%$%hd415960416171%_
                                                         _%$%tl415961416173%_
                                                         _%$%e415962416176%_
                                                         _%$%hd415963416179%_
                                                         _%$%tl415964416181%_
                                                         _%__splice429494429495%_
                                                         _%$%target415965416184%_
                                                         _%$%tl415967416186%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g415905416020%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g415905416020%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g415905416020%_)))
                                    (_%__match429641429642%_
                                     _%$%e415959416168%_
                                     _%$%hd415960416171%_
                                     _%$%tl415961416173%_))))
                             (_%__match429563429564%_
                              (lambda (_%$%e415936416245%_
                                       _%$%hd415937416248%_
                                       _%$%tl415938416250%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#letrec-values
                                       _%$%hd415937416248%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl415938416250%_))
                                        (let ((_%$%e415939416253%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl415938416250%_))))
                                          (let ((_%$%tl415941416258%_
                                                 (##cdr _%$%e415939416253%_))
                                                (_%$%hd415940416256%_
                                                 (##car _%$%e415939416253%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd415940416256%_))
                                                (let ((_%$%e415942416261%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd415940416256%_))))
                                                  (let ((_%$%tl415944416266%_
                                                         (##cdr _%$%e415942416261%_))
                                                        (_%$%hd415943416264%_
                                                         (##car _%$%e415942416261%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd415943416264%_))
                                                        (let ((_%$%e415945416269%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd415943416264%_))))
                  (let ((_%$%tl415947416274%_ (##cdr _%$%e415945416269%_))
                        (_%$%hd415946416272%_ (##car _%$%e415945416269%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd415946416272%_))
                        (let ((_%$%e415948416277%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd415946416272%_))))
                          (let ((_%$%tl415950416282%_
                                 (##cdr _%$%e415948416277%_))
                                (_%$%hd415949416280%_
                                 (##car _%$%e415948416277%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl415950416282%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl415947416274%_))
                                    (let ((_%$%e415951416285%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl415947416274%_))))
                                      (let ((_%$%tl415953416290%_
                                             (##cdr _%$%e415951416285%_))
                                            (_%$%hd415952416288%_
                                             (##car _%$%e415951416285%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl415953416290%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl415944416266%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl415941416258%_))
                                                    (let ((_%$%e415954416293%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl415941416258%_))))
                                                      (let ((_%$%tl415956416298%_
                                                             (##cdr _%$%e415954416293%_))
                                                            (_%$%hd415955416296%_
                                                             (##car _%$%e415954416293%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl415956416298%_))
                                                            (_%__kont429490429491%_
                                                             _%$%hd415955416296%_
                                                             _%$%hd415952416288%_
                                                             _%$%hd415949416280%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%g415905416020%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g415905416020%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g415905416020%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g415905416020%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g415905416020%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g415905416020%_)))))
                        (let () (declare (not safe)) (_%$%g415905416020%_)))))
                (let () (declare (not safe)) (_%$%g415905416020%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g415905416020%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g415905416020%_)))
                                    (_%__match429617429618%_
                                     _%$%e415936416245%_
                                     _%$%hd415937416248%_
                                     _%$%tl415938416250%_))))
                             (_%__match429539429540%_
                              (lambda (_%$%e415924416331%_
                                       _%$%hd415925416334%_
                                       _%$%tl415926416336%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#let-values
                                       _%$%hd415925416334%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl415926416336%_))
                                        (let ((_%$%e415927416339%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl415926416336%_))))
                                          (let ((_%$%tl415929416344%_
                                                 (##cdr _%$%e415927416339%_))
                                                (_%$%hd415928416342%_
                                                 (##car _%$%e415927416339%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl415929416344%_))
                                                (let ((_%$%e415930416347%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl415929416344%_))))
                                                  (let ((_%$%tl415932416352%_
                                                         (##cdr _%$%e415930416347%_))
                                                        (_%$%hd415931416350%_
                                                         (##car _%$%e415930416347%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl415932416352%_))
                                                        (_%__kont429488429489%_
                                                         _%$%hd415931416350%_
                                                         _%$%hd415928416342%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g415905416020%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g415905416020%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g415905416020%_)))
                                    (_%__match429563429564%_
                                     _%$%e415924416331%_
                                     _%$%hd415925416334%_
                                     _%$%tl415926416336%_)))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx429484429485%_))
                            (let ((_%$%e415910416375%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx429484429485%_))))
                              (let ((_%$%tl415912416380%_
                                     (##cdr _%$%e415910416375%_))
                                    (_%$%hd415911416378%_
                                     (##car _%$%e415910416375%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd415911416378%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#if
                                           _%$%hd415911416378%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl415912416380%_))
                                            (let ((_%$%e415913416383%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl415912416380%_))))
                                              (let ((_%$%tl415915416388%_
                                                     (##cdr _%$%e415913416383%_))
                                                    (_%$%hd415914416386%_
                                                     (##car _%$%e415913416383%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl415915416388%_))
                                                    (let ((_%$%e415916416391%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl415915416388%_))))
                                                      (let ((_%$%tl415918416396%_
                                                             (##cdr _%$%e415916416391%_))
                                                            (_%$%hd415917416394%_
                                                             (##car _%$%e415916416391%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl415918416396%_))
                                                            (let ((_%$%e415919416399%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl415918416396%_))))
                      (let ((_%$%tl415921416404%_ (##cdr _%$%e415919416399%_))
                            (_%$%hd415920416402%_ (##car _%$%e415919416399%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl415921416404%_))
                            (_%__kont429486429487%_
                             _%$%hd415920416402%_
                             _%$%hd415917416394%_
                             _%$%hd415914416386%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g415905416020%_)))))
                    (let () (declare (not safe)) (_%$%g415905416020%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g415905416020%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g415905416020%_)))
                                        (_%__match429539429540%_
                                         _%$%e415910416375%_
                                         _%$%hd415911416378%_
                                         _%$%tl415912416380%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g415905416020%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g415905416020%_)))))))))
        (let* ((_%$%clause415783415790%_ _%clause415778%_)
               (_%$%E415785415793%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"No clause matching"
                           _%$%clause415783415790%_
                           '([id . kont])))
                  '#!void))
               (_%$%K415786415886%_
                (lambda (_%kont415796%_ _%id415797%_)
                  (let* ((_%$%g415799415819%_
                          (lambda (_%$%g415800415816%_)
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g415800415816%_))))
                         (_%$%g415798415883%_
                          (lambda (_%$%g415800415822%_)
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%g415800415822%_))
                                (let ((_%$%e415803415824%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g415800415822%_))))
                                  (let ((_%$%hd415804415827%_
                                         (##car _%$%e415803415824%_))
                                        (_%$%tl415805415829%_
                                         (##cdr _%$%e415803415824%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd415804415827%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#lambda
                                               _%$%hd415804415827%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl415805415829%_))
                                                (let ((_%$%e415806415832%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl415805415829%_))))
                                                  (let ((_%$%hd415807415835%_
                                                         (##car _%$%e415806415832%_))
                                                        (_%$%tl415808415837%_
                                                         (##cdr _%$%e415806415832%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd415807415835%_))
                                                        (let ((_%$%e415809415840%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd415807415835%_))))
                  (let ((_%$%hd415810415843%_ (##car _%$%e415809415840%_))
                        (_%$%tl415811415845%_ (##cdr _%$%e415809415840%_)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl415811415845%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl415808415837%_))
                            (let ((_%$%e415812415848%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl415808415837%_))))
                              (let ((_%$%hd415813415851%_
                                     (##car _%$%e415812415848%_))
                                    (_%$%tl415814415853%_
                                     (##cdr _%$%e415812415848%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl415814415853%_))
                                    (let* ((_%body415878%_
                                            (let ()
                                              (##fast-call
                                               gxc#apply-expression-subst__%
                                               '#f
                                               _%$%hd415810415843%_
                                               _%target415780%_
                                               _%$%hd415813415851%_)))
                                           (_%body415880%_
                                            (if _%negation415779%_
                                                (let ()
                                                  (declare (not safe))
                                                  (_%closure-e415782%_
                                                   _%body415878%_))
                                                _%body415878%_)))
                                      (let ((__tmp429945
                                             (let ()
                                               (##fast-call
                                                gxc#identifier-symbol
                                                _%id415797%_)))
                                            (__tmp429944
                                             (let ((__obj429775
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
                                                  __obj429775
                                                  '0
                                                  '#f))
                                               __obj429775)))
                                        (##fast-call
                                         gxc#optimizer-declare-type!__%
                                         __tmp429945
                                         __tmp429944
                                         '#t))
                                      (cons _%id415797%_
                                            (cons '%#lambda
                                                  (cons '()
                                                        (cons _%body415880%_
                                                              '())))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g415799415819%_
                                       _%$%g415800415822%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g415799415819%_ _%$%g415800415822%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%g415799415819%_ _%$%g415800415822%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g415799415819%_ _%$%g415800415822%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g415799415819%_
                                                   _%$%g415800415822%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g415799415819%_
                                               _%$%g415800415822%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g415799415819%_
                                           _%$%g415800415822%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g415799415819%_
                                   _%$%g415800415822%_))))))
                    (declare (not safe))
                    (_%$%g415798415883%_ _%kont415796%_)))))
          (if (pair? _%$%clause415783415790%_)
              (let ((_%$%hd415787415889%_ (##car _%$%clause415783415790%_))
                    (_%$%tl415788415891%_ (##cdr _%$%clause415783415790%_)))
                (let* ((_%id415894%_ _%$%hd415787415889%_)
                       (_%kont415896%_ _%$%tl415788415891%_))
                  (declare (not safe))
                  (_%$%K415786415886%_ _%kont415896%_ _%id415894%_)))
              (let () (declare (not safe)) (_%$%E415785415793%_)))))))
  (define gxc#__push-match-vars-let-values%
    (lambda (_%self415541%_ _%stx415542%_)
      (let* ((_%self415551%_ _%self415541%_)
             (_%$%g415563415580%_
              (lambda (_%$%g415564415577%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g415564415577%_))))
             (_%$%g415562415775%_
              (lambda (_%$%g415564415583%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g415564415583%_))
                    (let ((_%$%e415567415585%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g415564415583%_))))
                      (let ((_%$%hd415568415588%_ (##car _%$%e415567415585%_))
                            (_%$%tl415569415590%_ (##cdr _%$%e415567415585%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl415569415590%_))
                            (let ((_%$%e415570415593%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl415569415590%_))))
                              (let ((_%$%hd415571415596%_
                                     (##car _%$%e415570415593%_))
                                    (_%$%tl415572415598%_
                                     (##cdr _%$%e415570415593%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl415572415598%_))
                                    (let ((_%$%e415573415601%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl415572415598%_))))
                                      (let ((_%$%hd415574415604%_
                                             (##car _%$%e415573415601%_))
                                            (_%$%tl415575415606%_
                                             (##cdr _%$%e415573415601%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl415575415606%_))
                                            (let _%lp415625%_ ((_%rest415627%_
                                                                _%$%hd415571415596%_)
                                                               (_%rebind415628%_
                                                                '())
                                                               (_%vars415629%_
                                                                (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%self415551%_
                         '1
                         '#f
                         '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let* ((_%$%rest415630415638%_
                                                      _%rest415627%_)
                                                     (_%$%else415632415656%_
                                                      (lambda ()
                                                        (let ((_%sibling415646%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call __struct-copy _%self415551%_))))
                  (##unchecked-structure-set!
                   _%sibling415646%_
                   _%vars415629%_
                   '1
                   '#f
                   '#f)
                  (let ((__tmp429946
                         (lambda ()
                           (if (null? _%rebind415628%_)
                               (let ()
                                 (##fast-call
                                  gxc#compile-e__1
                                  _%sibling415646%_
                                  _%$%hd415574415604%_))
                               (let ((__tmp429947
                                      (cons '%#let-values
                                            (cons (reverse _%rebind415628%_)
                                                  (cons (let ()
                                                          (##fast-call
                                                           gxc#compile-e__1
                                                           _%sibling415646%_
                                                           _%$%hd415574415604%_))
                                                        '())))))
                                 (##fast-call
                                  gxc#xform-wrap-source
                                  __tmp429947
                                  _%stx415542%_))))))
                    (##fast-call
                     call-with-parameters__1
                     __tmp429946
                     gxc#current-compile-method
                     _%sibling415646%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%K415634415763%_
                                                      (lambda (_%rest415659%_
                                                               _%bind415660%_)
                                                        (let* ((_%__stx429720429721%_
                                                                _%bind415660%_)
                                                               (_%$%g415663415686%_
                                                                (lambda ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (declare (not safe))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx429720429721%_)))))
                  (let ((_%__kont429722429723%_
                         (lambda (_%$%g415665415738%_ _%$%g415666415739%_)
                           (let ((__tmp429948
                                  (cons _%bind415660%_ _%vars415629%_)))
                             (declare (not safe))
                             (_%lp415625%_
                              _%rest415659%_
                              _%rebind415628%_
                              __tmp429948))))
                        (_%__kont429724429725%_
                         (lambda ()
                           (let ((__tmp429949
                                  (cons _%bind415660%_ _%rebind415628%_)))
                             (declare (not safe))
                             (_%lp415625%_
                              _%rest415659%_
                              __tmp429949
                              _%vars415629%_)))))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%__stx429720429721%_))
                        (let ((_%$%e415667415698%_
                               (let ()
                                 (##fast-call
                                  gx#stx-e
                                  _%__stx429720429721%_))))
                          (let ((_%$%tl415669415703%_
                                 (##cdr _%$%e415667415698%_))
                                (_%$%hd415668415701%_
                                 (##car _%$%e415667415698%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd415668415701%_))
                                (let ((_%$%e415670415706%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd415668415701%_))))
                                  (let ((_%$%tl415672415711%_
                                         (##cdr _%$%e415670415706%_))
                                        (_%$%hd415671415709%_
                                         (##car _%$%e415670415706%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl415672415711%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl415669415703%_))
                                            (let ((_%$%e415673415714%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl415669415703%_))))
                                              (let ((_%$%tl415675415719%_
                                                     (##cdr _%$%e415673415714%_))
                                                    (_%$%hd415674415717%_
                                                     (##car _%$%e415673415714%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd415674415717%_))
                                                    (let ((_%$%e415676415722%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd415674415717%_))))
                                                      (let ((_%$%tl415678415727%_
                                                             (##cdr _%$%e415676415722%_))
                                                            (_%$%hd415677415725%_
                                                             (##car _%$%e415676415722%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd415677415725%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-eq? '%#ref _%$%hd415677415725%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl415678415727%_))
                            (let ((_%$%e415679415730%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl415678415727%_))))
                              (let ((_%$%tl415681415735%_
                                     (##cdr _%$%e415679415730%_))
                                    (_%$%hd415680415733%_
                                     (##car _%$%e415679415730%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl415681415735%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl415675415719%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont429722429723%_
                                           _%$%hd415680415733%_
                                           _%$%hd415671415709%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont429724429725%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%__kont429724429725%_)))))
                            (let ()
                              (declare (not safe))
                              (_%__kont429724429725%_)))
                        (let () (declare (not safe)) (_%__kont429724429725%_)))
                    (let () (declare (not safe)) (_%__kont429724429725%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%__kont429724429725%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%__kont429724429725%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont429724429725%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%__kont429724429725%_)))))
                        (let ()
                          (declare (not safe))
                          (_%__kont429724429725%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if (pair? _%$%rest415630415638%_)
                                                    (let ((_%$%hd415635415766%_
                                                           (##car _%$%rest415630415638%_))
                                                          (_%$%tl415636415768%_
                                                           (##cdr _%$%rest415630415638%_)))
                                                      (let* ((_%bind415771%_
                                                              _%$%hd415635415766%_)
                                                             (_%rest415773%_
                                                              _%$%tl415636415768%_))
                                                        (declare (not safe))
                                                        (_%$%K415634415763%_
                                                         _%rest415773%_
                                                         _%bind415771%_)))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else415632415656%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g415563415580%_
                                               _%$%g415564415583%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g415563415580%_
                                       _%$%g415564415583%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g415563415580%_ _%$%g415564415583%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g415563415580%_ _%$%g415564415583%_))))))
        (declare (not safe))
        (_%$%g415562415775%_ _%stx415542%_))))
  (define gxc#push-match-vars-let-values%
    (lambda (_%self415519%_ _%stx415520%_)
      (let ((_%self415529%_ _%self415519%_))
        (gxc#__push-match-vars-let-values% _%self415529%_ _%stx415520%_))))
  (define gxc#__push-match-vars-if%
    (lambda (_%self415401%_ _%stx415402%_)
      (let* ((_%self415411%_ _%self415401%_)
             (_%$%g415423415444%_
              (lambda (_%$%g415424415441%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g415424415441%_))))
             (_%$%g415422415516%_
              (lambda (_%$%g415424415447%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g415424415447%_))
                    (let ((_%$%e415428415449%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g415424415447%_))))
                      (let ((_%$%hd415429415452%_ (##car _%$%e415428415449%_))
                            (_%$%tl415430415454%_ (##cdr _%$%e415428415449%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl415430415454%_))
                            (let ((_%$%e415431415457%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl415430415454%_))))
                              (let ((_%$%hd415432415460%_
                                     (##car _%$%e415431415457%_))
                                    (_%$%tl415433415462%_
                                     (##cdr _%$%e415431415457%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl415433415462%_))
                                    (let ((_%$%e415434415465%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl415433415462%_))))
                                      (let ((_%$%hd415435415468%_
                                             (##car _%$%e415434415465%_))
                                            (_%$%tl415436415470%_
                                             (##cdr _%$%e415434415465%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl415436415470%_))
                                            (let ((_%$%e415437415473%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl415436415470%_))))
                                              (let ((_%$%hd415438415476%_
                                                     (##car _%$%e415437415473%_))
                                                    (_%$%tl415439415478%_
                                                     (##cdr _%$%e415437415473%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl415439415478%_))
                                                    (if (let ((__tmp429950
                                                               (map caar
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##unchecked-structure-ref
                             _%self415411%_
                             '1
                             '#f
                             '#f))))
                  (##fast-call
                   gxc#apply-find-var-refs__%
                   '#f
                   __tmp429950
                   _%$%hd415432415460%_))
                (let* ((_%self415501%_ _%self415411%_)
                       (_%stx415504%_ _%stx415402%_)
                       (_%self415508%_ _%self415501%_))
                  (gxc#__push-match-vars-stop _%self415508%_ _%stx415504%_))
                (let ((__tmp429951
                       (cons '%#if
                             (cons _%$%hd415432415460%_
                                   (cons (let ()
                                           (##fast-call
                                            gxc#compile-e__1
                                            _%self415411%_
                                            _%$%hd415435415468%_))
                                         (cons (let ()
                                                 (##fast-call
                                                  gxc#compile-e__1
                                                  _%self415411%_
                                                  _%$%hd415438415476%_))
                                               '()))))))
                  (##fast-call
                   gxc#xform-wrap-source
                   __tmp429951
                   _%stx415402%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g415423415444%_
                                                       _%$%g415424415447%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g415423415444%_
                                               _%$%g415424415447%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g415423415444%_
                                       _%$%g415424415447%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g415423415444%_ _%$%g415424415447%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g415423415444%_ _%$%g415424415447%_))))))
        (declare (not safe))
        (_%$%g415422415516%_ _%stx415402%_))))
  (define gxc#push-match-vars-if%
    (lambda (_%self415379%_ _%stx415380%_)
      (let ((_%self415389%_ _%self415379%_))
        (gxc#__push-match-vars-if% _%self415389%_ _%stx415380%_))))
  (define gxc#__push-match-vars-call%
    (lambda (_%self415282%_ _%stx415283%_)
      (let* ((_%self415292%_ _%self415282%_)
             (_%$%g415304415323%_
              (lambda (_%$%g415305415320%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g415305415320%_))))
             (_%$%g415303415376%_
              (lambda (_%$%g415305415326%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g415305415326%_))
                    (let ((_%$%e415307415328%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g415305415326%_))))
                      (let ((_%$%hd415308415331%_ (##car _%$%e415307415328%_))
                            (_%$%tl415309415333%_ (##cdr _%$%e415307415328%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl415309415333%_))
                            (let ((_%$%e415310415336%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl415309415333%_))))
                              (let ((_%$%hd415311415339%_
                                     (##car _%$%e415310415336%_))
                                    (_%$%tl415312415341%_
                                     (##cdr _%$%e415310415336%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd415311415339%_))
                                    (let ((_%$%e415313415344%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd415311415339%_))))
                                      (let ((_%$%hd415314415347%_
                                             (##car _%$%e415313415344%_))
                                            (_%$%tl415315415349%_
                                             (##cdr _%$%e415313415344%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd415314415347%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#ref
                                                   _%$%hd415314415347%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl415315415349%_))
                                                    (let ((_%$%e415316415352%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl415315415349%_))))
                                                      (let ((_%$%hd415317415355%_
                                                             (##car _%$%e415316415352%_))
                                                            (_%$%tl415318415357%_
                                                             (##cdr _%$%e415316415352%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl415318415357%_))
                                                            (if (and (let ((__tmp429952
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    (##unchecked-structure-ref
                                     _%self415292%_
                                     '2
                                     '#f
                                     '#f)))
                               (##fast-call
                                gxc#compile-free-identifier=?
                                _%$%hd415317415355%_
                                __tmp429952))
                             (pair? (##unchecked-structure-ref
                                     _%self415292%_
                                     '1
                                     '#f
                                     '#f)))
                        (let ((__tmp429953
                               (cons '%#let-values
                                     (cons (reverse (##unchecked-structure-ref
                                                     _%self415292%_
                                                     '1
                                                     '#f
                                                     '#f))
                                           (cons _%stx415283%_ '())))))
                          (##fast-call
                           gxc#xform-wrap-source
                           __tmp429953
                           _%stx415283%_))
                        _%stx415283%_)
                    (let ()
                      (declare (not safe))
                      (_%$%g415304415323%_ _%$%g415305415326%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g415304415323%_
                                                       _%$%g415305415326%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g415304415323%_
                                                   _%$%g415305415326%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g415304415323%_
                                               _%$%g415305415326%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g415304415323%_
                                       _%$%g415305415326%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g415304415323%_ _%$%g415305415326%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g415304415323%_ _%$%g415305415326%_))))))
        (declare (not safe))
        (_%$%g415303415376%_ _%stx415283%_))))
  (define gxc#push-match-vars-call%
    (lambda (_%self415260%_ _%stx415261%_)
      (let ((_%self415270%_ _%self415260%_))
        (gxc#__push-match-vars-call% _%self415270%_ _%stx415261%_))))
  (define gxc#__push-match-vars-stop
    (lambda (_%self415238%_ _%stx415239%_)
      (let ((_%self415248%_ _%self415238%_))
        (if (null? (##unchecked-structure-ref _%self415248%_ '1 '#f '#f))
            _%stx415239%_
            (let ((__tmp429954
                   (cons '%#let-values
                         (cons (reverse (##unchecked-structure-ref
                                         _%self415248%_
                                         '1
                                         '#f
                                         '#f))
                               (cons _%stx415239%_ '())))))
              (##fast-call
               gxc#xform-wrap-source
               __tmp429954
               _%stx415239%_))))))
  (define gxc#push-match-vars-stop
    (lambda (_%self415216%_ _%stx415217%_)
      (let ((_%self415226%_ _%self415216%_))
        (gxc#__push-match-vars-stop _%self415226%_ _%stx415217%_)))))
