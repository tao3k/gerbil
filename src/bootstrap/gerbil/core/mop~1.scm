(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/mop~MOP-1[1]#_g30781_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gerbil/core/mop~MOP-1[1]#module-type-id|
      (lambda (_%type-t25644%_)
        (let ((_%ns25647%_
               (gx#module-context-ns (gx#current-expander-context)))
              (_%phi25649%_ (gx#current-expander-phi)))
          (if (fxzero? _%phi25649%_)
              (if _%ns25647%_
                  (gx#stx-identifier
                   _%type-t25644%_
                   _%ns25647%_
                   '"#"
                   _%type-t25644%_
                   '"::t")
                  (gx#stx-identifier _%type-t25644%_ _%type-t25644%_ '"::t"))
              (gx#stx-identifier
               _%type-t25644%_
               (let ((_%$e25653%_ _%ns25647%_))
                 (if _%$e25653%_ _%$e25653%_ '""))
               '"["
               (number->string _%phi25649%_)
               '"]#"
               _%type-t25644%_
               '"::t")))))
    (define |gerbil/core/mop~MOP-1[1]#make-class-type-id|
      (lambda (_%type-t25641%_)
        (if (gx#module-context? (gx#current-expander-context))
            (|gerbil/core/mop~MOP-1[1]#module-type-id| _%type-t25641%_)
            (make-symbol '"__" (gensym (gx#stx-e _%type-t25641%_)) '"::t"))))
    (define |gerbil/core/mop~MOP-1[1]#generate-typedef|
      (lambda (_%stx24076%_ _%struct?24078%_)
        (letrec ((_%wrap24080%_
                  (lambda (_%e-stx25638%_)
                    (gx#stx-wrap-source
                     _%e-stx25638%_
                     (gx#stx-source _%stx24076%_))))
                 (_%slot-name24082%_
                  (lambda (_%slot-spec25555%_)
                    (let* ((_%$%g2555825577%_
                            (lambda (_%$%g2555925573%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2555925573%_)))
                           (_%$%g2555725634%_
                            (lambda (_%$%g2555925581%_)
                              (if (gx#stx-pair? _%$%g2555925581%_)
                                  (let ((_%$%e2556325584%_
                                         (gx#syntax-e _%$%g2555925581%_)))
                                    (let ((_%$%hd2556425588%_
                                           (##car _%$%e2556325584%_))
                                          (_%$%tl2556525591%_
                                           (##cdr _%$%e2556325584%_)))
                                      (if (gx#stx-pair? _%$%tl2556525591%_)
                                          (let ((_%$%e2556625594%_
                                                 (gx#syntax-e
                                                  _%$%tl2556525591%_)))
                                            (let ((_%$%hd2556725598%_
                                                   (##car _%$%e2556625594%_))
                                                  (_%$%tl2556825601%_
                                                   (##cdr _%$%e2556625594%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl2556825601%_)
                                                  (let ((_%$%e2556925604%_
                                                         (gx#syntax-e
                                                          _%$%tl2556825601%_)))
                                                    (let ((_%$%hd2557025608%_
                                                           (##car _%$%e2556925604%_))
                                                          (_%$%tl2557125611%_
                                                           (##cdr _%$%e2556925604%_)))
                                                      (if (gx#stx-null?
                                                           _%$%tl2557125611%_)
                                                          _%$%hd2556425588%_
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%g2555825577%_
                                                             _%$%g2555925581%_)))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g2555825577%_
                                                     _%$%g2555925581%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g2555825577%_
                                             _%$%g2555925581%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2555825577%_ _%$%g2555925581%_))))))
                      (declare (not safe))
                      (_%$%g2555725634%_ _%slot-spec25555%_))))
                 (_%class-opt?24083%_
                  (lambda (_%key25552%_)
                    (memq (gx#stx-e _%key25552%_)
                          '(struct:
                            slots:
                            id:
                            name:
                            properties:
                            constructor:
                            final:
                            mixin:
                            metaclass:))))
                 (_%abstract-class?24084%_
                  (lambda (_%props25470%_)
                    (if _%props25470%_
                        (let* ((_%__stx3036130363%_ _%props25470%_)
                               (_%$%g2547425488%_
                                (lambda ()
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%__stx3036130363%_))))
                          (let ((_%__kont3036430365%_
                                 (lambda (_%$%g2547625526%_)
                                   (let ((_%properties25541%_
                                          (gx#syntax->datum
                                           _%$%g2547625526%_)))
                                     (if (or (agetq 'abstract:
                                                    _%properties25541%_)
                                             (agetq 'system:
                                                    _%properties25541%_))
                                         '#t
                                         '#f))))
                                (_%__kont3036630367%_ (lambda () 'unknown)))
                            (if (gx#stx-pair? _%__stx3036130363%_)
                                (let ((_%$%e2547725506%_
                                       (gx#syntax-e _%__stx3036130363%_)))
                                  (let ((_%$%tl2547925513%_
                                         (##cdr _%$%e2547725506%_))
                                        (_%$%hd2547825510%_
                                         (##car _%$%e2547725506%_)))
                                    (if (gx#identifier? _%$%hd2547825510%_)
                                        (if (gx#free-identifier=?
                                             |gerbil/core/mop~MOP-1[1]#_g30781_|
                                             _%$%hd2547825510%_)
                                            (if (gx#stx-pair?
                                                 _%$%tl2547925513%_)
                                                (let ((_%$%e2548025516%_
                                                       (gx#syntax-e
                                                        _%$%tl2547925513%_)))
                                                  (let ((_%$%tl2548225523%_
                                                         (##cdr _%$%e2548025516%_))
                                                        (_%$%hd2548125520%_
                                                         (##car _%$%e2548025516%_)))
                                                    (if (gx#stx-null?
                                                         _%$%tl2548225523%_)
                                                        (_%__kont3036430365%_
                                                         _%$%hd2548125520%_)
                                                        (_%__kont3036630367%_))))
                                                (_%__kont3036630367%_))
                                            (_%__kont3036630367%_))
                                        (_%__kont3036630367%_))))
                                (_%__kont3036630367%_))))
                        '#f))))
          (let* ((_%$%g2408624113%_
                  (lambda (_%$%g2408724109%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g2408724109%_)))
                 (_%$%g2408525466%_
                  (lambda (_%$%g2408724117%_)
                    (if (gx#stx-pair? _%$%g2408724117%_)
                        (let ((_%$%e2409324120%_
                               (gx#syntax-e _%$%g2408724117%_)))
                          (let ((_%$%hd2409424124%_ (##car _%$%e2409324120%_))
                                (_%$%tl2409524127%_ (##cdr _%$%e2409324120%_)))
                            (if (gx#stx-pair? _%$%tl2409524127%_)
                                (let ((_%$%e2409624130%_
                                       (gx#syntax-e _%$%tl2409524127%_)))
                                  (let ((_%$%hd2409724134%_
                                         (##car _%$%e2409624130%_))
                                        (_%$%tl2409824137%_
                                         (##cdr _%$%e2409624130%_)))
                                    (if (gx#stx-pair? _%$%tl2409824137%_)
                                        (let ((_%$%e2409924140%_
                                               (gx#syntax-e
                                                _%$%tl2409824137%_)))
                                          (let ((_%$%hd2410024144%_
                                                 (##car _%$%e2409924140%_))
                                                (_%$%tl2410124147%_
                                                 (##cdr _%$%e2409924140%_)))
                                            (if (gx#stx-pair?
                                                 _%$%tl2410124147%_)
                                                (let ((_%$%e2410224150%_
                                                       (gx#syntax-e
                                                        _%$%tl2410124147%_)))
                                                  (let ((_%$%hd2410324154%_
                                                         (##car _%$%e2410224150%_))
                                                        (_%$%tl2410424157%_
                                                         (##cdr _%$%e2410224150%_)))
                                                    (if (gx#stx-pair?
                                                         _%$%tl2410424157%_)
                                                        (let ((_%$%e2410524160%_
                                                               (gx#syntax-e
                                                                _%$%tl2410424157%_)))
                                                          (let ((_%$%hd2410624164%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e2410524160%_))
                        (_%$%tl2410724167%_ (##cdr _%$%e2410524160%_)))
                    (if (and (gx#identifier? _%$%hd2409724134%_)
                             (gx#identifier-list? _%$%hd2410024144%_)
                             (or (gx#identifier? _%$%hd2410324154%_)
                                 (gx#stx-false? _%$%hd2410324154%_))
                             (gx#identifier? _%$%hd2410624164%_)
                             (gx#stx-plist?
                              _%$%tl2410724167%_
                              _%class-opt?24083%_))
                        (let* ((_%struct?24215%_
                                (let ((_%$e24205%_ _%struct?24078%_))
                                  (if _%$e24205%_
                                      _%$e24205%_
                                      (let ((_%$e24209%_
                                             (gx#stx-getq
                                              'struct:
                                              _%$%tl2410724167%_)))
                                        (if _%$e24209%_
                                            (gx#stx-e _%$e24209%_)
                                            '#f)))))
                               (_%slots24222%_
                                (let ((_%$e24218%_
                                       (gx#stx-getq
                                        'slots:
                                        _%$%tl2410724167%_)))
                                  (if _%$e24218%_ _%$e24218%_ '())))
                               (_%mixin-slots24229%_
                                (let ((_%$e24225%_
                                       (gx#stx-getq
                                        'mixin:
                                        _%$%tl2410724167%_)))
                                  (if _%$e24225%_ _%$e24225%_ '())))
                               (_%accessible-slots24232%_
                                (append (gx#syntax->list _%slots24222%_)
                                        (gx#syntax->list
                                         _%mixin-slots24229%_)))
                               (_%metaclass24235%_
                                (gx#stx-getq 'metaclass: _%$%tl2410724167%_))
                               (_%$%g2423824255%_
                                (lambda (_%$%g2423924251%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g2423924251%_)))
                               (_%$%g2423725462%_
                                (lambda (_%$%g2423924259%_)
                                  (if (gx#stx-pair/null? _%$%g2423924259%_)
                                      (let ((_g30782_
                                             (gx#syntax-split-splice
                                              _%$%g2423924259%_
                                              '0)))
                                        (begin
                                          (let ((_g30783_
                                                 (if (##values? _g30782_)
                                                     (##values-length _g30782_)
                                                     1)))
                                            (if (not (##fx= _g30783_ 2))
                                                (error "Context expects 2 values"
                                                       _g30783_)))
                                          (let ((_%$%target2424124262%_
                                                 (##values-ref _g30782_ 0))
                                                (_%$%tl2424324265%_
                                                 (##values-ref _g30782_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl2424324265%_)
                                                (letrec ((_%$%loop2424424268%_
                                                          (lambda (_%$%hd2424224272%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%slot2424824275%_)
                    (if (gx#stx-pair? _%$%hd2424224272%_)
                        (let ((_%$%e2424524277%_
                               (gx#syntax-e _%$%hd2424224272%_)))
                          (let ((_%$%lp-hd2424624281%_
                                 (##car _%$%e2424524277%_))
                                (_%$%lp-tl2424724284%_
                                 (##cdr _%$%e2424524277%_)))
                            (let ((__tmp30784
                                   (cons _%$%lp-hd2424624281%_
                                         _%$%slot2424824275%_)))
                              (declare (not safe))
                              (_%$%loop2424424268%_
                               _%$%lp-tl2424724284%_
                               __tmp30784))))
                        (let* ((_%$%slot2424924287%_
                                (reverse _%$%slot2424824275%_))
                               (_%$%g2431124319%_
                                (lambda (_%$%g2431224315%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g2431224315%_)))
                               (_%$%g2431025458%_
                                (lambda (_%$%g2431224323%_)
                                  (let* ((_%$%g2433924347%_
                                          (lambda (_%$%g2434024343%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g2434024343%_)))
                                         (_%$%g2433825454%_
                                          (lambda (_%$%g2434024351%_)
                                            (let* ((_%$%g2436724375%_
                                                    (lambda (_%$%g2436824371%_)
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g2436824371%_)))
                                                   (_%$%g2436625446%_
                                                    (lambda (_%$%g2436824379%_)
                                                      (let* ((_%$%g2439524403%_
                                                              (lambda (_%$%g2439624399%_)
                                                                (gx#raise-syntax-error
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g2439624399%_)))
                     (_%$%g2439425438%_
                      (lambda (_%$%g2439624407%_)
                        (let* ((_%$%g2442324431%_
                                (lambda (_%$%g2442424427%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g2442424427%_)))
                               (_%$%g2442225434%_
                                (lambda (_%$%g2442424435%_)
                                  (let* ((_%$%g2445124459%_
                                          (lambda (_%$%g2445224455%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g2445224455%_)))
                                         (_%$%g2445025430%_
                                          (lambda (_%$%g2445224463%_)
                                            (let* ((_%$%g2447924487%_
                                                    (lambda (_%$%g2448024483%_)
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g2448024483%_)))
                                                   (_%$%g2447825426%_
                                                    (lambda (_%$%g2448024491%_)
                                                      (let* ((_%$%g2450724515%_
                                                              (lambda (_%$%g2450824511%_)
                                                                (gx#raise-syntax-error
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g2450824511%_)))
                     (_%$%g2450625422%_
                      (lambda (_%$%g2450824519%_)
                        (let* ((_%$%g2453524543%_
                                (lambda (_%$%g2453624539%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g2453624539%_)))
                               (_%$%g2453425418%_
                                (lambda (_%$%g2453624547%_)
                                  (let* ((_%$%g2456324571%_
                                          (lambda (_%$%g2456424567%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g2456424567%_)))
                                         (_%$%g2456225414%_
                                          (lambda (_%$%g2456424575%_)
                                            (let* ((_%$%g2459124599%_
                                                    (lambda (_%$%g2459224595%_)
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g2459224595%_)))
                                                   (_%$%g2459025406%_
                                                    (lambda (_%$%g2459224603%_)
                                                      (let* ((_%$%g2461924627%_
                                                              (lambda (_%$%g2462024623%_)
                                                                (gx#raise-syntax-error
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g2462024623%_)))
                     (_%$%g2461825402%_
                      (lambda (_%$%g2462024631%_)
                        (let* ((_%$%g2464724655%_
                                (lambda (_%$%g2464824651%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g2464824651%_)))
                               (_%$%g2464625398%_
                                (lambda (_%$%g2464824659%_)
                                  (let* ((_%$%g2467524683%_
                                          (lambda (_%$%g2467624679%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g2467624679%_)))
                                         (_%$%g2467425363%_
                                          (lambda (_%$%g2467624687%_)
                                            (let* ((_%$%g2470324711%_
                                                    (lambda (_%$%g2470424707%_)
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g2470424707%_)))
                                                   (_%$%g2470225359%_
                                                    (lambda (_%$%g2470424715%_)
                                                      (let* ((_%$%g2473124739%_
                                                              (lambda (_%$%g2473224735%_)
                                                                (gx#raise-syntax-error
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g2473224735%_)))
                     (_%$%g2473025347%_
                      (lambda (_%$%g2473224743%_)
                        (let* ((_%$%g2475924767%_
                                (lambda (_%$%g2476024763%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g2476024763%_)))
                               (_%$%g2475825335%_
                                (lambda (_%$%g2476024771%_)
                                  (let* ((_%$%g2478724795%_
                                          (lambda (_%$%g2478824791%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g2478824791%_)))
                                         (_%$%g2478625325%_
                                          (lambda (_%$%g2478824799%_)
                                            (let* ((_%$%g2481524823%_
                                                    (lambda (_%$%g2481624819%_)
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g2481624819%_)))
                                                   (_%$%g2481425321%_
                                                    (lambda (_%$%g2481624827%_)
                                                      (let* ((_%$%g2484324869%_
                                                              (lambda (_%$%g2484424865%_)
                                                                (gx#raise-syntax-error
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g2484424865%_)))
                     (_%$%g2484225233%_
                      (lambda (_%$%g2484424873%_)
                        (if (gx#stx-pair/null? _%$%g2484424873%_)
                            (let ((_g30785_
                                   (gx#syntax-split-splice
                                    _%$%g2484424873%_
                                    '0)))
                              (begin
                                (let ((_g30786_
                                       (if (##values? _g30785_)
                                           (##values-length _g30785_)
                                           1)))
                                  (if (not (##fx= _g30786_ 2))
                                      (error "Context expects 2 values"
                                             _g30786_)))
                                (let ((_%$%target2484724876%_
                                       (##values-ref _g30785_ 0))
                                      (_%$%tl2484924879%_
                                       (##values-ref _g30785_ 1)))
                                  (if (gx#stx-null? _%$%tl2484924879%_)
                                      (letrec ((_%$%loop2485024882%_
                                                (lambda (_%$%hd2484824886%_
                                                         _%$%def-setf2485424889%_
                                                         _%$%def-getf2485524890%_)
                                                  (if (gx#stx-pair?
                                                       _%$%hd2484824886%_)
                                                      (let ((_%$%e2485124892%_
                                                             (gx#syntax-e
                                                              _%$%hd2484824886%_)))
                                                        (let ((_%$%lp-hd2485224896%_
                                                               (##car _%$%e2485124892%_))
                                                              (_%$%lp-tl2485324899%_
                                                               (##cdr _%$%e2485124892%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%lp-hd2485224896%_)
                                                              (let ((_%$%e2485824902%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%lp-hd2485224896%_)))
                        (let ((_%$%hd2485924906%_ (##car _%$%e2485824902%_))
                              (_%$%tl2486024909%_ (##cdr _%$%e2485824902%_)))
                          (if (gx#stx-pair? _%$%tl2486024909%_)
                              (let ((_%$%e2486124912%_
                                     (gx#syntax-e _%$%tl2486024909%_)))
                                (let ((_%$%hd2486224916%_
                                       (##car _%$%e2486124912%_))
                                      (_%$%tl2486324919%_
                                       (##cdr _%$%e2486124912%_)))
                                  (if (gx#stx-null? _%$%tl2486324919%_)
                                      (let ((__tmp30788
                                             (cons _%$%hd2486224916%_
                                                   _%$%def-setf2485424889%_))
                                            (__tmp30787
                                             (cons _%$%hd2485924906%_
                                                   _%$%def-getf2485524890%_)))
                                        (declare (not safe))
                                        (_%$%loop2485024882%_
                                         _%$%lp-tl2485324899%_
                                         __tmp30788
                                         __tmp30787))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g2484324869%_
                                         _%$%g2484424873%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g2484324869%_ _%$%g2484424873%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g2484324869%_ _%$%g2484424873%_)))))
              (let ((_%$%def-setf2485624922%_
                     (reverse _%$%def-setf2485424889%_))
                    (_%$%def-getf2485724924%_
                     (reverse _%$%def-getf2485524890%_)))
                (let* ((_%$%g2494524971%_
                        (lambda (_%$%g2494624967%_)
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid match target"
                           _%$%g2494624967%_)))
                       (_%$%g2494425081%_
                        (lambda (_%$%g2494624975%_)
                          (if (gx#stx-pair/null? _%$%g2494624975%_)
                              (let ((_g30789_
                                     (gx#syntax-split-splice
                                      _%$%g2494624975%_
                                      '0)))
                                (begin
                                  (let ((_g30790_
                                         (if (##values? _g30789_)
                                             (##values-length _g30789_)
                                             1)))
                                    (if (not (##fx= _g30790_ 2))
                                        (error "Context expects 2 values"
                                               _g30790_)))
                                  (let ((_%$%target2494924978%_
                                         (##values-ref _g30789_ 0))
                                        (_%$%tl2495124981%_
                                         (##values-ref _g30789_ 1)))
                                    (if (gx#stx-null? _%$%tl2495124981%_)
                                        (letrec ((_%$%loop2495224984%_
                                                  (lambda (_%$%hd2495024988%_
                                                           _%$%def-usetf2495624991%_
                                                           _%$%def-ugetf2495724992%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd2495024988%_)
                                                        (let ((_%$%e2495324994%_
                                                               (gx#syntax-e
                                                                _%$%hd2495024988%_)))
                                                          (let ((_%$%lp-hd2495424998%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e2495324994%_))
                        (_%$%lp-tl2495525001%_ (##cdr _%$%e2495324994%_)))
                    (if (gx#stx-pair? _%$%lp-hd2495424998%_)
                        (let ((_%$%e2496025004%_
                               (gx#syntax-e _%$%lp-hd2495424998%_)))
                          (let ((_%$%hd2496125008%_ (##car _%$%e2496025004%_))
                                (_%$%tl2496225011%_ (##cdr _%$%e2496025004%_)))
                            (if (gx#stx-pair? _%$%tl2496225011%_)
                                (let ((_%$%e2496325014%_
                                       (gx#syntax-e _%$%tl2496225011%_)))
                                  (let ((_%$%hd2496425018%_
                                         (##car _%$%e2496325014%_))
                                        (_%$%tl2496525021%_
                                         (##cdr _%$%e2496325014%_)))
                                    (if (gx#stx-null? _%$%tl2496525021%_)
                                        (let ((__tmp30792
                                               (cons _%$%hd2496425018%_
                                                     _%$%def-usetf2495624991%_))
                                              (__tmp30791
                                               (cons _%$%hd2496125008%_
                                                     _%$%def-ugetf2495724992%_)))
                                          (declare (not safe))
                                          (_%$%loop2495224984%_
                                           _%$%lp-tl2495525001%_
                                           __tmp30792
                                           __tmp30791))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g2494524971%_
                                           _%$%g2494624975%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g2494524971%_ _%$%g2494624975%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g2494524971%_ _%$%g2494624975%_)))))
                (let ((_%$%def-usetf2495825024%_
                       (reverse _%$%def-usetf2495624991%_))
                      (_%$%def-ugetf2495925026%_
                       (reverse _%$%def-ugetf2495724992%_)))
                  (let ((__tmp30793
                         (cons (gx#datum->syntax '#f 'begin)
                               (cons _%$%g2476024771%_
                                     (cons _%$%g2434024351%_
                                           (cons _%$%g2481624827%_
                                                 (cons _%$%g2478824799%_
                                                       (foldr (lambda (_%$%g2504825057%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g2504925060%_)
                        (cons _%$%g2504825057%_ _%$%g2504925060%_))
                      (foldr (lambda (_%$%g2505025063%_ _%$%g2505125066%_)
                               (cons _%$%g2505025063%_ _%$%g2505125066%_))
                             (foldr (lambda (_%$%g2505225069%_
                                             _%$%g2505325072%_)
                                      (cons _%$%g2505225069%_
                                            _%$%g2505325072%_))
                                    (foldr (lambda (_%$%g2505425075%_
                                                    _%$%g2505525078%_)
                                             (cons _%$%g2505425075%_
                                                   _%$%g2505525078%_))
                                           '()
                                           _%$%def-usetf2495825024%_)
                                    _%$%def-ugetf2495925026%_)
                             _%$%def-setf2485624922%_)
                      _%$%def-getf2485724924%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                    (declare (not safe))
                    (_%wrap24080%_ __tmp30793)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop2495224984%_
                                             _%$%target2494924978%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g2494524971%_
                                           _%$%g2494624975%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g2494524971%_ _%$%g2494624975%_)))))
                       (__tmp30794
                        (gx#stx-map
                         (lambda (_%ref25085%_)
                           (let* ((_%$%g2508825107%_
                                   (lambda (_%$%g2508925103%_)
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%$%g2508925103%_)))
                                  (_%$%g2508725229%_
                                   (lambda (_%$%g2508925111%_)
                                     (if (gx#stx-pair? _%$%g2508925111%_)
                                         (let ((_%$%e2509325114%_
                                                (gx#syntax-e
                                                 _%$%g2508925111%_)))
                                           (let ((_%$%hd2509425118%_
                                                  (##car _%$%e2509325114%_))
                                                 (_%$%tl2509525121%_
                                                  (##cdr _%$%e2509325114%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl2509525121%_)
                                                 (let ((_%$%e2509625124%_
                                                        (gx#syntax-e
                                                         _%$%tl2509525121%_)))
                                                   (let ((_%$%hd2509725128%_
                                                          (##car _%$%e2509625124%_))
                                                         (_%$%tl2509825131%_
                                                          (##cdr _%$%e2509625124%_)))
                                                     (if (gx#stx-pair?
                                                          _%$%tl2509825131%_)
                                                         (let ((_%$%e2509925134%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl2509825131%_)))
                   (let ((_%$%hd2510025138%_ (##car _%$%e2509925134%_))
                         (_%$%tl2510125141%_ (##cdr _%$%e2509925134%_)))
                     (if (gx#stx-null? _%$%tl2510125141%_)
                         (let* ((_%$%g2516525180%_
                                 (lambda (_%$%g2516625176%_)
                                   (gx#raise-syntax-error
                                    '#f
                                    '"Bad syntax; invalid match target"
                                    _%$%g2516625176%_)))
                                (_%$%g2516425225%_
                                 (lambda (_%$%g2516625184%_)
                                   (if (gx#stx-pair? _%$%g2516625184%_)
                                       (let ((_%$%e2516925187%_
                                              (gx#syntax-e _%$%g2516625184%_)))
                                         (let ((_%$%hd2517025191%_
                                                (##car _%$%e2516925187%_))
                                               (_%$%tl2517125194%_
                                                (##cdr _%$%e2516925187%_)))
                                           (if (gx#stx-pair?
                                                _%$%tl2517125194%_)
                                               (let ((_%$%e2517225197%_
                                                      (gx#syntax-e
                                                       _%$%tl2517125194%_)))
                                                 (let ((_%$%hd2517325201%_
                                                        (##car _%$%e2517225197%_))
                                                       (_%$%tl2517425204%_
                                                        (##cdr _%$%e2517225197%_)))
                                                   (if (gx#stx-null?
                                                        _%$%tl2517425204%_)
                                                       (cons (let ((__tmp30795
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons (gx#datum->syntax '#f 'def)
                                  (cons _%$%hd2517025191%_
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'begin-annotation)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '@mop.accessor)
                        (cons _%$%g2445224463%_
                              (cons _%$%hd2509425118%_ (cons '#f '()))))
                  (cons (cons (gx#datum->syntax
                               '#f
                               'make-class-slot-unchecked-accessor)
                              (cons _%$%hd2409724134%_
                                    (cons (cons (gx#datum->syntax '#f 'quote)
                                                (cons _%$%hd2509425118%_ '()))
                                          '())))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())))))
                       (declare (not safe))
                       (_%wrap24080%_ __tmp30795))
                     (cons (let ((__tmp30796
                                  (cons (gx#datum->syntax '#f 'def)
                                        (cons _%$%hd2517325201%_
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'begin-annotation)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               '@mop.mutator)
                              (cons _%$%g2445224463%_
                                    (cons _%$%hd2509425118%_ (cons '#f '()))))
                        (cons (cons (gx#datum->syntax
                                     '#f
                                     'make-class-slot-unchecked-mutator)
                                    (cons _%$%hd2409724134%_
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'quote)
                                                      (cons _%$%hd2509425118%_
                                                            '()))
                                                '())))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())))))
                             (declare (not safe))
                             (_%wrap24080%_ __tmp30796))
                           '()))
               (let ()
                 (declare (not safe))
                 (_%$%g2516525180%_ _%$%g2516625184%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g2516525180%_
                                                  _%$%g2516625184%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g2516525180%_
                                          _%$%g2516625184%_)))))
                                (__tmp30797
                                 (list (gx#stx-identifier
                                        _%$%hd2509725128%_
                                        '"&"
                                        _%$%hd2509725128%_)
                                       (gx#stx-identifier
                                        _%$%hd2510025138%_
                                        '"&"
                                        _%$%hd2510025138%_))))
                           (declare (not safe))
                           (_%$%g2516425225%_ __tmp30797))
                         (let ()
                           (declare (not safe))
                           (_%$%g2508825107%_ _%$%g2508925111%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g2508825107%_ _%$%g2508925111%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g2508825107%_
                                                    _%$%g2508925111%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g2508825107%_
                                            _%$%g2508925111%_))))))
                             (declare (not safe))
                             (_%$%g2508725229%_ _%ref25085%_)))
                         _%accessible-slots24232%_)))
                  (declare (not safe))
                  (_%$%g2494425081%_ __tmp30794)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop2485024882%_
                                           _%$%target2484724876%_
                                           '()
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g2484324869%_
                                         _%$%g2484424873%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g2484324869%_ _%$%g2484424873%_)))))
                     (__tmp30798
                      (gx#stx-map
                       (lambda (_%ref25237%_)
                         (let* ((_%$%g2524025259%_
                                 (lambda (_%$%g2524125255%_)
                                   (gx#raise-syntax-error
                                    '#f
                                    '"Bad syntax; invalid match target"
                                    _%$%g2524125255%_)))
                                (_%$%g2523925317%_
                                 (lambda (_%$%g2524125263%_)
                                   (if (gx#stx-pair? _%$%g2524125263%_)
                                       (let ((_%$%e2524525266%_
                                              (gx#syntax-e _%$%g2524125263%_)))
                                         (let ((_%$%hd2524625270%_
                                                (##car _%$%e2524525266%_))
                                               (_%$%tl2524725273%_
                                                (##cdr _%$%e2524525266%_)))
                                           (if (gx#stx-pair?
                                                _%$%tl2524725273%_)
                                               (let ((_%$%e2524825276%_
                                                      (gx#syntax-e
                                                       _%$%tl2524725273%_)))
                                                 (let ((_%$%hd2524925280%_
                                                        (##car _%$%e2524825276%_))
                                                       (_%$%tl2525025283%_
                                                        (##cdr _%$%e2524825276%_)))
                                                   (if (gx#stx-pair?
                                                        _%$%tl2525025283%_)
                                                       (let ((_%$%e2525125286%_
                                                              (gx#syntax-e
                                                               _%$%tl2525025283%_)))
                                                         (let ((_%$%hd2525225290%_
                                                                (##car _%$%e2525125286%_))
                                                               (_%$%tl2525325293%_
                                                                (##cdr _%$%e2525125286%_)))
                                                           (if (gx#stx-null?
                                                                _%$%tl2525325293%_)
                                                               (cons (let ((__tmp30799
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    (cons (gx#datum->syntax '#f 'def)
                                          (cons _%$%hd2524925280%_
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'begin-annotation)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 '@mop.accessor)
                                (cons _%$%g2445224463%_
                                      (cons _%$%hd2524625270%_
                                            (cons '#t '()))))
                          (cons (cons (gx#datum->syntax
                                       '#f
                                       'make-class-slot-accessor)
                                      (cons _%$%hd2409724134%_
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'quote)
                                                        (cons _%$%hd2524625270%_
                                                              '()))
                                                  '())))
                                '())))
              '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               (declare (not safe))
                               (_%wrap24080%_ __tmp30799))
                             (cons (let ((__tmp30800
                                          (cons (gx#datum->syntax '#f 'def)
                                                (cons _%$%hd2525225290%_
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'begin-annotation)
                          (cons (cons (gx#datum->syntax '#f '@mop.mutator)
                                      (cons _%$%g2445224463%_
                                            (cons _%$%hd2524625270%_
                                                  (cons '#t '()))))
                                (cons (cons (gx#datum->syntax
                                             '#f
                                             'make-class-slot-mutator)
                                            (cons _%$%hd2409724134%_
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'quote)
                                                              (cons _%$%hd2524625270%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '())))
                    '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (declare (not safe))
                                     (_%wrap24080%_ __tmp30800))
                                   '()))
                       (let ()
                         (declare (not safe))
                         (_%$%g2524025259%_ _%$%g2524125263%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g2524025259%_ _%$%g2524125263%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g2524025259%_
                                                  _%$%g2524125263%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g2524025259%_
                                          _%$%g2524125263%_))))))
                           (declare (not safe))
                           (_%$%g2523925317%_ _%ref25237%_)))
                       _%accessible-slots24232%_)))
                (declare (not safe))
                (_%$%g2484225233%_ __tmp30798))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp30801
                                                    (let ((__tmp30802
                                                           (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'def)
                         (cons _%$%hd2410624164%_
                               (cons (cons (gx#datum->syntax
                                            '#f
                                            'begin-annotation)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        '@mop.predicate)
                                                       (cons _%$%g2445224463%_
                                                             '()))
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'make-class-predicate)
                                                             (cons _%$%hd2409724134%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
              (declare (not safe))
              (_%wrap24080%_ __tmp30802))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (declare (not safe))
                                              (_%$%g2481425321%_ __tmp30801))))
                                         (__tmp30803
                                          (if (gx#stx-false?
                                               _%$%hd2410324154%_)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'begin)
                                                    '())
                                              (if (gx#stx-e _%$%g2431224323%_)
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'def)
                                                        (cons (cons _%$%hd2410324154%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#datum->syntax '#f 'args))
                      (cons (cons (gx#datum->syntax '#f 'apply)
                                  (cons (gx#datum->syntax '#f 'make-instance)
                                        (cons _%$%hd2409724134%_
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'args)
                                                    '()))))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((__tmp30804
                                                         (cons (gx#datum->syntax
                                                                '#f
                                                                'def)
                                                               (cons _%$%hd2410324154%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons (cons (gx#datum->syntax
                                          '#f
                                          'begin-annotation)
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      '@mop.constructor)
                                                     (cons _%$%g2445224463%_
                                                           '()))
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'lambda)
                                                           (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          '$args)
                         (cons (cons (gx#datum->syntax '#f 'apply)
                                     (cons (gx#datum->syntax
                                            '#f
                                            'make-instance)
                                           (cons _%$%hd2409724134%_
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        '$args)
                                                       '()))))
                               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '())))
                                   '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%wrap24080%_
                                                     __tmp30804))))))
                                    (declare (not safe))
                                    (_%$%g2478625325%_ __tmp30803))))
                               (__tmp30805
                                (let ((__tmp30806
                                       (cons (gx#datum->syntax '#f 'def)
                                             (cons _%$%hd2409724134%_
                                                   (cons (cons (gx#datum->syntax
                                                                '#f
                                                                'begin-annotation)
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    '@mop.class)
                                   (cons _%$%g2436824379%_
                                         (cons _%$%g2448024491%_
                                               (cons (foldr (lambda (_%$%g2533825341%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g2533925344%_)
                      (cons _%$%g2533825341%_ _%$%g2533925344%_))
                    '()
                    _%$%slot2424924287%_)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%$%g2442424435%_
                                                           (cons _%$%g2450824519%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%g2453624547%_
                               (cons _%$%g2456424575%_ '()))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                             (cons _%$%g2473224743%_ '())))
                 '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (declare (not safe))
                                  (_%wrap24080%_ __tmp30806))))
                          (declare (not safe))
                          (_%$%g2475825335%_ __tmp30805))))
                     (__tmp30807
                      (cons (gx#datum->syntax '#f 'make-class-type)
                            (cons (cons (gx#datum->syntax '#f 'quote)
                                        (cons _%$%g2436824379%_ '()))
                                  (cons (cons (gx#datum->syntax '#f 'quote)
                                              (cons _%$%g2439624407%_ '()))
                                        (cons _%$%g2470424715%_
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'quote)
                                                          (cons (foldr (lambda (_%$%g2535025353%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                        _%$%g2535125356%_)
                                 (cons _%$%g2535025353%_ _%$%g2535125356%_))
                               '()
                               _%$%slot2424924287%_)
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons _%$%g2467624687%_
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'quote)
                              (cons _%$%g2442424435%_ '()))
                        '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                (declare (not safe))
                (_%$%g2473025347%_ __tmp30807))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp30808
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'list)
                                                          _%$%hd2410024144%_)))
                                              (declare (not safe))
                                              (_%$%g2470225359%_ __tmp30808))))
                                         (__tmp30809
                                          (if (gx#stx-e _%metaclass24235%_)
                                              (let* ((_%$%g2536725375%_
                                                      (lambda (_%$%g2536825371%_)
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%$%g2536825371%_)))
                                                     (_%$%g2536625394%_
                                                      (lambda (_%$%g2536825379%_)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               '@list)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   '@list)
                                  (cons 'metaclass:
                                        (cons '::
                                              (cons _%$%g2536825379%_ '()))))
                            (cons ':: (cons _%$%g2464824659%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%$%g2536625394%_
                                                 _%metaclass24235%_))
                                              _%$%g2464824659%_)))
                                    (declare (not safe))
                                    (_%$%g2467425363%_ __tmp30809))))
                               (__tmp30810
                                (if _%struct?24215%_
                                    (cons (gx#datum->syntax '#f '@list)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       '@list)
                                                      (cons 'struct: '#t))
                                                (cons '::
                                                      (cons _%$%g2462024631%_
                                                            '()))))
                                    _%$%g2462024631%_)))
                          (declare (not safe))
                          (_%$%g2464625398%_ __tmp30810))))
                     (__tmp30811
                      (if (gx#stx-e _%$%g2453624547%_)
                          (cons (gx#datum->syntax '#f '@list)
                                (cons (cons (gx#datum->syntax '#f '@list)
                                            (cons 'final: '#t))
                                      (cons ':: (cons _%$%g2459224603%_ '()))))
                          _%$%g2459224603%_)))
                (declare (not safe))
                (_%$%g2461825402%_ __tmp30811))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp30812
                                                    (let ((_%$e25410%_
                                                           (gx#stx-getq
                                                            'properties:
                                                            _%$%tl2410724167%_)))
                                                      (if _%$e25410%_
                                                          _%$e25410%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '@list)
                        '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (declare (not safe))
                                              (_%$%g2459025406%_ __tmp30812))))
                                         (__tmp30813
                                          (if (gx#stx-e _%metaclass24235%_)
                                              (gx#core-quote-syntax
                                               _%metaclass24235%_)
                                              '#f)))
                                    (declare (not safe))
                                    (_%$%g2456225414%_ __tmp30813))))
                               (__tmp30814
                                (gx#stx-getq 'final: _%$%tl2410724167%_)))
                          (declare (not safe))
                          (_%$%g2453425418%_ __tmp30814)))))
                (declare (not safe))
                (_%$%g2450625422%_ _%struct?24215%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp30815
                                                    (gx#stx-map
                                                     gx#core-quote-syntax
                                                     _%$%hd2410024144%_)))
                                              (declare (not safe))
                                              (_%$%g2447825426%_ __tmp30815))))
                                         (__tmp30816
                                          (gx#core-quote-syntax
                                           _%$%hd2409724134%_)))
                                    (declare (not safe))
                                    (_%$%g2445025430%_ __tmp30816))))
                               (__tmp30817
                                (gx#stx-getq
                                 'constructor:
                                 _%$%tl2410724167%_)))
                          (declare (not safe))
                          (_%$%g2442225434%_ __tmp30817))))
                     (__tmp30818
                      (let ((_%$e25442%_
                             (gx#stx-getq 'name: _%$%tl2410724167%_)))
                        (if _%$e25442%_ _%$e25442%_ _%$%hd2409724134%_))))
                (declare (not safe))
                (_%$%g2439425438%_ __tmp30818))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp30819
                                                    (let ((_%$e25450%_
                                                           (gx#stx-getq
                                                            'id:
                                                            _%$%tl2410724167%_)))
                                                      (if _%$e25450%_
                                                          _%$e25450%_
                                                          (|gerbil/core/mop~MOP-1[1]#make-class-type-id|
                                                           _%$%hd2409724134%_)))))
                                              (declare (not safe))
                                              (_%$%g2436625446%_ __tmp30819))))
                                         (__tmp30820
                                          (if (gx#stx-e _%$%g2431224323%_)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     '%#bind-runtime-properties!)
                                                    (cons (cons _%$%hd2409724134%_
                                                                '())
                                                          (cons (cons 'abstract:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons (cons (gx#datum->syntax '#f 'quote)
                                          (cons _%$%g2431224323%_ '()))
                                    '()))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'begin)
                                                    '()))))
                                    (declare (not safe))
                                    (_%$%g2433825454%_ __tmp30820))))
                               (__tmp30821
                                (let ((__tmp30822
                                       (gx#stx-getq
                                        'properties:
                                        _%$%tl2410724167%_)))
                                  (declare (not safe))
                                  (_%abstract-class?24084%_ __tmp30822))))
                          (declare (not safe))
                          (_%$%g2431025458%_ __tmp30821))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop2424424268%_
                                                     _%$%target2424124262%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g2423824255%_
                                                   _%$%g2423924259%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g2423824255%_
                                         _%$%g2423924259%_)))))
                               (__tmp30823
                                (gx#stx-map
                                 _%slot-name24082%_
                                 _%slots24222%_)))
                          (declare (not safe))
                          (_%$%g2423725462%_ __tmp30823))
                        (let ()
                          (declare (not safe))
                          (_%$%g2408624113%_ _%$%g2408724117%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g2408624113%_ _%$%g2408724117%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g2408624113%_
                                                   _%$%g2408724117%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g2408624113%_
                                           _%$%g2408724117%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g2408624113%_ _%$%g2408724117%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g2408624113%_ _%$%g2408724117%_))))))
            (declare (not safe))
            (_%$%g2408525466%_ _%stx24076%_)))))
    (define |gerbil/core/mop~MOP-1[:0:]#defstruct-type|
      (lambda (_%stx25664%_)
        (|gerbil/core/mop~MOP-1[1]#generate-typedef| _%stx25664%_ '#t)))
    (define |gerbil/core/mop~MOP-1[:0:]#defclass-type|
      (lambda (_%stx25667%_)
        (|gerbil/core/mop~MOP-1[1]#generate-typedef| _%stx25667%_ '#f)))))
