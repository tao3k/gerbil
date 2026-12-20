(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/mop~MOP-1[1]#_g30783_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gerbil/core/mop~MOP-1[1]#module-type-id|
      (lambda (_%type-t25646%_)
        (let ((_%ns25649%_
               (gx#module-context-ns (gx#current-expander-context)))
              (_%phi25651%_ (gx#current-expander-phi)))
          (if (fxzero? _%phi25651%_)
              (if _%ns25649%_
                  (gx#stx-identifier
                   _%type-t25646%_
                   _%ns25649%_
                   '"#"
                   _%type-t25646%_
                   '"::t")
                  (gx#stx-identifier _%type-t25646%_ _%type-t25646%_ '"::t"))
              (gx#stx-identifier
               _%type-t25646%_
               (let ((_%$e25655%_ _%ns25649%_))
                 (if _%$e25655%_ _%$e25655%_ '""))
               '"["
               (number->string _%phi25651%_)
               '"]#"
               _%type-t25646%_
               '"::t")))))
    (define |gerbil/core/mop~MOP-1[1]#make-class-type-id|
      (lambda (_%type-t25643%_)
        (if (gx#module-context? (gx#current-expander-context))
            (|gerbil/core/mop~MOP-1[1]#module-type-id| _%type-t25643%_)
            (make-symbol '"__" (gensym (gx#stx-e _%type-t25643%_)) '"::t"))))
    (define |gerbil/core/mop~MOP-1[1]#generate-typedef|
      (lambda (_%stx24078%_ _%struct?24080%_)
        (letrec ((_%wrap24082%_
                  (lambda (_%e-stx25640%_)
                    (gx#stx-wrap-source
                     _%e-stx25640%_
                     (gx#stx-source _%stx24078%_))))
                 (_%slot-name24084%_
                  (lambda (_%slot-spec25557%_)
                    (let* ((_%$%g2556025579%_
                            (lambda (_%$%g2556125575%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2556125575%_)))
                           (_%$%g2555925636%_
                            (lambda (_%$%g2556125583%_)
                              (if (gx#stx-pair? _%$%g2556125583%_)
                                  (let ((_%$%e2556525586%_
                                         (gx#syntax-e _%$%g2556125583%_)))
                                    (let ((_%$%hd2556625590%_
                                           (##car _%$%e2556525586%_))
                                          (_%$%tl2556725593%_
                                           (##cdr _%$%e2556525586%_)))
                                      (if (gx#stx-pair? _%$%tl2556725593%_)
                                          (let ((_%$%e2556825596%_
                                                 (gx#syntax-e
                                                  _%$%tl2556725593%_)))
                                            (let ((_%$%hd2556925600%_
                                                   (##car _%$%e2556825596%_))
                                                  (_%$%tl2557025603%_
                                                   (##cdr _%$%e2556825596%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl2557025603%_)
                                                  (let ((_%$%e2557125606%_
                                                         (gx#syntax-e
                                                          _%$%tl2557025603%_)))
                                                    (let ((_%$%hd2557225610%_
                                                           (##car _%$%e2557125606%_))
                                                          (_%$%tl2557325613%_
                                                           (##cdr _%$%e2557125606%_)))
                                                      (if (gx#stx-null?
                                                           _%$%tl2557325613%_)
                                                          _%$%hd2556625590%_
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%g2556025579%_
                                                             _%$%g2556125583%_)))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g2556025579%_
                                                     _%$%g2556125583%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g2556025579%_
                                             _%$%g2556125583%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2556025579%_ _%$%g2556125583%_))))))
                      (declare (not safe))
                      (_%$%g2555925636%_ _%slot-spec25557%_))))
                 (_%class-opt?24085%_
                  (lambda (_%key25554%_)
                    (memq (gx#stx-e _%key25554%_)
                          '(struct:
                            slots:
                            id:
                            name:
                            properties:
                            constructor:
                            final:
                            mixin:
                            metaclass:))))
                 (_%abstract-class?24086%_
                  (lambda (_%props25472%_)
                    (if _%props25472%_
                        (let* ((_%__stx3036330365%_ _%props25472%_)
                               (_%$%g2547625490%_
                                (lambda ()
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%__stx3036330365%_))))
                          (let ((_%__kont3036630367%_
                                 (lambda (_%$%g2547825528%_)
                                   (let ((_%properties25543%_
                                          (gx#syntax->datum
                                           _%$%g2547825528%_)))
                                     (if (or (agetq 'abstract:
                                                    _%properties25543%_)
                                             (agetq 'system:
                                                    _%properties25543%_))
                                         '#t
                                         '#f))))
                                (_%__kont3036830369%_ (lambda () 'unknown)))
                            (if (gx#stx-pair? _%__stx3036330365%_)
                                (let ((_%$%e2547925508%_
                                       (gx#syntax-e _%__stx3036330365%_)))
                                  (let ((_%$%tl2548125515%_
                                         (##cdr _%$%e2547925508%_))
                                        (_%$%hd2548025512%_
                                         (##car _%$%e2547925508%_)))
                                    (if (gx#identifier? _%$%hd2548025512%_)
                                        (if (gx#free-identifier=?
                                             |gerbil/core/mop~MOP-1[1]#_g30783_|
                                             _%$%hd2548025512%_)
                                            (if (gx#stx-pair?
                                                 _%$%tl2548125515%_)
                                                (let ((_%$%e2548225518%_
                                                       (gx#syntax-e
                                                        _%$%tl2548125515%_)))
                                                  (let ((_%$%tl2548425525%_
                                                         (##cdr _%$%e2548225518%_))
                                                        (_%$%hd2548325522%_
                                                         (##car _%$%e2548225518%_)))
                                                    (if (gx#stx-null?
                                                         _%$%tl2548425525%_)
                                                        (_%__kont3036630367%_
                                                         _%$%hd2548325522%_)
                                                        (_%__kont3036830369%_))))
                                                (_%__kont3036830369%_))
                                            (_%__kont3036830369%_))
                                        (_%__kont3036830369%_))))
                                (_%__kont3036830369%_))))
                        '#f))))
          (let* ((_%$%g2408824115%_
                  (lambda (_%$%g2408924111%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g2408924111%_)))
                 (_%$%g2408725468%_
                  (lambda (_%$%g2408924119%_)
                    (if (gx#stx-pair? _%$%g2408924119%_)
                        (let ((_%$%e2409524122%_
                               (gx#syntax-e _%$%g2408924119%_)))
                          (let ((_%$%hd2409624126%_ (##car _%$%e2409524122%_))
                                (_%$%tl2409724129%_ (##cdr _%$%e2409524122%_)))
                            (if (gx#stx-pair? _%$%tl2409724129%_)
                                (let ((_%$%e2409824132%_
                                       (gx#syntax-e _%$%tl2409724129%_)))
                                  (let ((_%$%hd2409924136%_
                                         (##car _%$%e2409824132%_))
                                        (_%$%tl2410024139%_
                                         (##cdr _%$%e2409824132%_)))
                                    (if (gx#stx-pair? _%$%tl2410024139%_)
                                        (let ((_%$%e2410124142%_
                                               (gx#syntax-e
                                                _%$%tl2410024139%_)))
                                          (let ((_%$%hd2410224146%_
                                                 (##car _%$%e2410124142%_))
                                                (_%$%tl2410324149%_
                                                 (##cdr _%$%e2410124142%_)))
                                            (if (gx#stx-pair?
                                                 _%$%tl2410324149%_)
                                                (let ((_%$%e2410424152%_
                                                       (gx#syntax-e
                                                        _%$%tl2410324149%_)))
                                                  (let ((_%$%hd2410524156%_
                                                         (##car _%$%e2410424152%_))
                                                        (_%$%tl2410624159%_
                                                         (##cdr _%$%e2410424152%_)))
                                                    (if (gx#stx-pair?
                                                         _%$%tl2410624159%_)
                                                        (let ((_%$%e2410724162%_
                                                               (gx#syntax-e
                                                                _%$%tl2410624159%_)))
                                                          (let ((_%$%hd2410824166%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e2410724162%_))
                        (_%$%tl2410924169%_ (##cdr _%$%e2410724162%_)))
                    (if (and (gx#identifier? _%$%hd2409924136%_)
                             (gx#identifier-list? _%$%hd2410224146%_)
                             (or (gx#identifier? _%$%hd2410524156%_)
                                 (gx#stx-false? _%$%hd2410524156%_))
                             (gx#identifier? _%$%hd2410824166%_)
                             (gx#stx-plist?
                              _%$%tl2410924169%_
                              _%class-opt?24085%_))
                        (let* ((_%struct?24217%_
                                (let ((_%$e24207%_ _%struct?24080%_))
                                  (if _%$e24207%_
                                      _%$e24207%_
                                      (let ((_%$e24211%_
                                             (gx#stx-getq
                                              'struct:
                                              _%$%tl2410924169%_)))
                                        (if _%$e24211%_
                                            (gx#stx-e _%$e24211%_)
                                            '#f)))))
                               (_%slots24224%_
                                (let ((_%$e24220%_
                                       (gx#stx-getq
                                        'slots:
                                        _%$%tl2410924169%_)))
                                  (if _%$e24220%_ _%$e24220%_ '())))
                               (_%mixin-slots24231%_
                                (let ((_%$e24227%_
                                       (gx#stx-getq
                                        'mixin:
                                        _%$%tl2410924169%_)))
                                  (if _%$e24227%_ _%$e24227%_ '())))
                               (_%accessible-slots24234%_
                                (append (gx#syntax->list _%slots24224%_)
                                        (gx#syntax->list
                                         _%mixin-slots24231%_)))
                               (_%metaclass24237%_
                                (gx#stx-getq 'metaclass: _%$%tl2410924169%_))
                               (_%$%g2424024257%_
                                (lambda (_%$%g2424124253%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g2424124253%_)))
                               (_%$%g2423925464%_
                                (lambda (_%$%g2424124261%_)
                                  (if (gx#stx-pair/null? _%$%g2424124261%_)
                                      (let ((_g30784_
                                             (gx#syntax-split-splice
                                              _%$%g2424124261%_
                                              '0)))
                                        (begin
                                          (let ((_g30785_
                                                 (if (##values? _g30784_)
                                                     (##values-length _g30784_)
                                                     1)))
                                            (if (not (##fx= _g30785_ 2))
                                                (error "Context expects 2 values"
                                                       _g30785_)))
                                          (let ((_%$%target2424324264%_
                                                 (##values-ref _g30784_ 0))
                                                (_%$%tl2424524267%_
                                                 (##values-ref _g30784_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl2424524267%_)
                                                (letrec ((_%$%loop2424624270%_
                                                          (lambda (_%$%hd2424424274%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%slot2425024277%_)
                    (if (gx#stx-pair? _%$%hd2424424274%_)
                        (let ((_%$%e2424724279%_
                               (gx#syntax-e _%$%hd2424424274%_)))
                          (let ((_%$%lp-hd2424824283%_
                                 (##car _%$%e2424724279%_))
                                (_%$%lp-tl2424924286%_
                                 (##cdr _%$%e2424724279%_)))
                            (let ((__tmp30786
                                   (cons _%$%lp-hd2424824283%_
                                         _%$%slot2425024277%_)))
                              (declare (not safe))
                              (_%$%loop2424624270%_
                               _%$%lp-tl2424924286%_
                               __tmp30786))))
                        (let* ((_%$%slot2425124289%_
                                (reverse _%$%slot2425024277%_))
                               (_%$%g2431324321%_
                                (lambda (_%$%g2431424317%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g2431424317%_)))
                               (_%$%g2431225460%_
                                (lambda (_%$%g2431424325%_)
                                  (let* ((_%$%g2434124349%_
                                          (lambda (_%$%g2434224345%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g2434224345%_)))
                                         (_%$%g2434025456%_
                                          (lambda (_%$%g2434224353%_)
                                            (let* ((_%$%g2436924377%_
                                                    (lambda (_%$%g2437024373%_)
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g2437024373%_)))
                                                   (_%$%g2436825448%_
                                                    (lambda (_%$%g2437024381%_)
                                                      (let* ((_%$%g2439724405%_
                                                              (lambda (_%$%g2439824401%_)
                                                                (gx#raise-syntax-error
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g2439824401%_)))
                     (_%$%g2439625440%_
                      (lambda (_%$%g2439824409%_)
                        (let* ((_%$%g2442524433%_
                                (lambda (_%$%g2442624429%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g2442624429%_)))
                               (_%$%g2442425436%_
                                (lambda (_%$%g2442624437%_)
                                  (let* ((_%$%g2445324461%_
                                          (lambda (_%$%g2445424457%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g2445424457%_)))
                                         (_%$%g2445225432%_
                                          (lambda (_%$%g2445424465%_)
                                            (let* ((_%$%g2448124489%_
                                                    (lambda (_%$%g2448224485%_)
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g2448224485%_)))
                                                   (_%$%g2448025428%_
                                                    (lambda (_%$%g2448224493%_)
                                                      (let* ((_%$%g2450924517%_
                                                              (lambda (_%$%g2451024513%_)
                                                                (gx#raise-syntax-error
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g2451024513%_)))
                     (_%$%g2450825424%_
                      (lambda (_%$%g2451024521%_)
                        (let* ((_%$%g2453724545%_
                                (lambda (_%$%g2453824541%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g2453824541%_)))
                               (_%$%g2453625420%_
                                (lambda (_%$%g2453824549%_)
                                  (let* ((_%$%g2456524573%_
                                          (lambda (_%$%g2456624569%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g2456624569%_)))
                                         (_%$%g2456425416%_
                                          (lambda (_%$%g2456624577%_)
                                            (let* ((_%$%g2459324601%_
                                                    (lambda (_%$%g2459424597%_)
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g2459424597%_)))
                                                   (_%$%g2459225408%_
                                                    (lambda (_%$%g2459424605%_)
                                                      (let* ((_%$%g2462124629%_
                                                              (lambda (_%$%g2462224625%_)
                                                                (gx#raise-syntax-error
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g2462224625%_)))
                     (_%$%g2462025404%_
                      (lambda (_%$%g2462224633%_)
                        (let* ((_%$%g2464924657%_
                                (lambda (_%$%g2465024653%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g2465024653%_)))
                               (_%$%g2464825400%_
                                (lambda (_%$%g2465024661%_)
                                  (let* ((_%$%g2467724685%_
                                          (lambda (_%$%g2467824681%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g2467824681%_)))
                                         (_%$%g2467625365%_
                                          (lambda (_%$%g2467824689%_)
                                            (let* ((_%$%g2470524713%_
                                                    (lambda (_%$%g2470624709%_)
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g2470624709%_)))
                                                   (_%$%g2470425361%_
                                                    (lambda (_%$%g2470624717%_)
                                                      (let* ((_%$%g2473324741%_
                                                              (lambda (_%$%g2473424737%_)
                                                                (gx#raise-syntax-error
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g2473424737%_)))
                     (_%$%g2473225349%_
                      (lambda (_%$%g2473424745%_)
                        (let* ((_%$%g2476124769%_
                                (lambda (_%$%g2476224765%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g2476224765%_)))
                               (_%$%g2476025337%_
                                (lambda (_%$%g2476224773%_)
                                  (let* ((_%$%g2478924797%_
                                          (lambda (_%$%g2479024793%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g2479024793%_)))
                                         (_%$%g2478825327%_
                                          (lambda (_%$%g2479024801%_)
                                            (let* ((_%$%g2481724825%_
                                                    (lambda (_%$%g2481824821%_)
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g2481824821%_)))
                                                   (_%$%g2481625323%_
                                                    (lambda (_%$%g2481824829%_)
                                                      (let* ((_%$%g2484524871%_
                                                              (lambda (_%$%g2484624867%_)
                                                                (gx#raise-syntax-error
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g2484624867%_)))
                     (_%$%g2484425235%_
                      (lambda (_%$%g2484624875%_)
                        (if (gx#stx-pair/null? _%$%g2484624875%_)
                            (let ((_g30787_
                                   (gx#syntax-split-splice
                                    _%$%g2484624875%_
                                    '0)))
                              (begin
                                (let ((_g30788_
                                       (if (##values? _g30787_)
                                           (##values-length _g30787_)
                                           1)))
                                  (if (not (##fx= _g30788_ 2))
                                      (error "Context expects 2 values"
                                             _g30788_)))
                                (let ((_%$%target2484924878%_
                                       (##values-ref _g30787_ 0))
                                      (_%$%tl2485124881%_
                                       (##values-ref _g30787_ 1)))
                                  (if (gx#stx-null? _%$%tl2485124881%_)
                                      (letrec ((_%$%loop2485224884%_
                                                (lambda (_%$%hd2485024888%_
                                                         _%$%def-setf2485624891%_
                                                         _%$%def-getf2485724892%_)
                                                  (if (gx#stx-pair?
                                                       _%$%hd2485024888%_)
                                                      (let ((_%$%e2485324894%_
                                                             (gx#syntax-e
                                                              _%$%hd2485024888%_)))
                                                        (let ((_%$%lp-hd2485424898%_
                                                               (##car _%$%e2485324894%_))
                                                              (_%$%lp-tl2485524901%_
                                                               (##cdr _%$%e2485324894%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%lp-hd2485424898%_)
                                                              (let ((_%$%e2486024904%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%lp-hd2485424898%_)))
                        (let ((_%$%hd2486124908%_ (##car _%$%e2486024904%_))
                              (_%$%tl2486224911%_ (##cdr _%$%e2486024904%_)))
                          (if (gx#stx-pair? _%$%tl2486224911%_)
                              (let ((_%$%e2486324914%_
                                     (gx#syntax-e _%$%tl2486224911%_)))
                                (let ((_%$%hd2486424918%_
                                       (##car _%$%e2486324914%_))
                                      (_%$%tl2486524921%_
                                       (##cdr _%$%e2486324914%_)))
                                  (if (gx#stx-null? _%$%tl2486524921%_)
                                      (let ((__tmp30790
                                             (cons _%$%hd2486424918%_
                                                   _%$%def-setf2485624891%_))
                                            (__tmp30789
                                             (cons _%$%hd2486124908%_
                                                   _%$%def-getf2485724892%_)))
                                        (declare (not safe))
                                        (_%$%loop2485224884%_
                                         _%$%lp-tl2485524901%_
                                         __tmp30790
                                         __tmp30789))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g2484524871%_
                                         _%$%g2484624875%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g2484524871%_ _%$%g2484624875%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g2484524871%_ _%$%g2484624875%_)))))
              (let ((_%$%def-setf2485824924%_
                     (reverse _%$%def-setf2485624891%_))
                    (_%$%def-getf2485924926%_
                     (reverse _%$%def-getf2485724892%_)))
                (let* ((_%$%g2494724973%_
                        (lambda (_%$%g2494824969%_)
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid match target"
                           _%$%g2494824969%_)))
                       (_%$%g2494625083%_
                        (lambda (_%$%g2494824977%_)
                          (if (gx#stx-pair/null? _%$%g2494824977%_)
                              (let ((_g30791_
                                     (gx#syntax-split-splice
                                      _%$%g2494824977%_
                                      '0)))
                                (begin
                                  (let ((_g30792_
                                         (if (##values? _g30791_)
                                             (##values-length _g30791_)
                                             1)))
                                    (if (not (##fx= _g30792_ 2))
                                        (error "Context expects 2 values"
                                               _g30792_)))
                                  (let ((_%$%target2495124980%_
                                         (##values-ref _g30791_ 0))
                                        (_%$%tl2495324983%_
                                         (##values-ref _g30791_ 1)))
                                    (if (gx#stx-null? _%$%tl2495324983%_)
                                        (letrec ((_%$%loop2495424986%_
                                                  (lambda (_%$%hd2495224990%_
                                                           _%$%def-usetf2495824993%_
                                                           _%$%def-ugetf2495924994%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd2495224990%_)
                                                        (let ((_%$%e2495524996%_
                                                               (gx#syntax-e
                                                                _%$%hd2495224990%_)))
                                                          (let ((_%$%lp-hd2495625000%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e2495524996%_))
                        (_%$%lp-tl2495725003%_ (##cdr _%$%e2495524996%_)))
                    (if (gx#stx-pair? _%$%lp-hd2495625000%_)
                        (let ((_%$%e2496225006%_
                               (gx#syntax-e _%$%lp-hd2495625000%_)))
                          (let ((_%$%hd2496325010%_ (##car _%$%e2496225006%_))
                                (_%$%tl2496425013%_ (##cdr _%$%e2496225006%_)))
                            (if (gx#stx-pair? _%$%tl2496425013%_)
                                (let ((_%$%e2496525016%_
                                       (gx#syntax-e _%$%tl2496425013%_)))
                                  (let ((_%$%hd2496625020%_
                                         (##car _%$%e2496525016%_))
                                        (_%$%tl2496725023%_
                                         (##cdr _%$%e2496525016%_)))
                                    (if (gx#stx-null? _%$%tl2496725023%_)
                                        (let ((__tmp30794
                                               (cons _%$%hd2496625020%_
                                                     _%$%def-usetf2495824993%_))
                                              (__tmp30793
                                               (cons _%$%hd2496325010%_
                                                     _%$%def-ugetf2495924994%_)))
                                          (declare (not safe))
                                          (_%$%loop2495424986%_
                                           _%$%lp-tl2495725003%_
                                           __tmp30794
                                           __tmp30793))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g2494724973%_
                                           _%$%g2494824977%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g2494724973%_ _%$%g2494824977%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g2494724973%_ _%$%g2494824977%_)))))
                (let ((_%$%def-usetf2496025026%_
                       (reverse _%$%def-usetf2495824993%_))
                      (_%$%def-ugetf2496125028%_
                       (reverse _%$%def-ugetf2495924994%_)))
                  (let ((__tmp30795
                         (cons (gx#datum->syntax '#f 'begin)
                               (cons _%$%g2476224773%_
                                     (cons _%$%g2434224353%_
                                           (cons _%$%g2481824829%_
                                                 (cons _%$%g2479024801%_
                                                       (foldr (lambda (_%$%g2505025059%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g2505125062%_)
                        (cons _%$%g2505025059%_ _%$%g2505125062%_))
                      (foldr (lambda (_%$%g2505225065%_ _%$%g2505325068%_)
                               (cons _%$%g2505225065%_ _%$%g2505325068%_))
                             (foldr (lambda (_%$%g2505425071%_
                                             _%$%g2505525074%_)
                                      (cons _%$%g2505425071%_
                                            _%$%g2505525074%_))
                                    (foldr (lambda (_%$%g2505625077%_
                                                    _%$%g2505725080%_)
                                             (cons _%$%g2505625077%_
                                                   _%$%g2505725080%_))
                                           '()
                                           _%$%def-usetf2496025026%_)
                                    _%$%def-ugetf2496125028%_)
                             _%$%def-setf2485824924%_)
                      _%$%def-getf2485924926%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                    (declare (not safe))
                    (_%wrap24082%_ __tmp30795)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop2495424986%_
                                             _%$%target2495124980%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g2494724973%_
                                           _%$%g2494824977%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g2494724973%_ _%$%g2494824977%_)))))
                       (__tmp30796
                        (gx#stx-map
                         (lambda (_%ref25087%_)
                           (let* ((_%$%g2509025109%_
                                   (lambda (_%$%g2509125105%_)
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%$%g2509125105%_)))
                                  (_%$%g2508925231%_
                                   (lambda (_%$%g2509125113%_)
                                     (if (gx#stx-pair? _%$%g2509125113%_)
                                         (let ((_%$%e2509525116%_
                                                (gx#syntax-e
                                                 _%$%g2509125113%_)))
                                           (let ((_%$%hd2509625120%_
                                                  (##car _%$%e2509525116%_))
                                                 (_%$%tl2509725123%_
                                                  (##cdr _%$%e2509525116%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl2509725123%_)
                                                 (let ((_%$%e2509825126%_
                                                        (gx#syntax-e
                                                         _%$%tl2509725123%_)))
                                                   (let ((_%$%hd2509925130%_
                                                          (##car _%$%e2509825126%_))
                                                         (_%$%tl2510025133%_
                                                          (##cdr _%$%e2509825126%_)))
                                                     (if (gx#stx-pair?
                                                          _%$%tl2510025133%_)
                                                         (let ((_%$%e2510125136%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl2510025133%_)))
                   (let ((_%$%hd2510225140%_ (##car _%$%e2510125136%_))
                         (_%$%tl2510325143%_ (##cdr _%$%e2510125136%_)))
                     (if (gx#stx-null? _%$%tl2510325143%_)
                         (let* ((_%$%g2516725182%_
                                 (lambda (_%$%g2516825178%_)
                                   (gx#raise-syntax-error
                                    '#f
                                    '"Bad syntax; invalid match target"
                                    _%$%g2516825178%_)))
                                (_%$%g2516625227%_
                                 (lambda (_%$%g2516825186%_)
                                   (if (gx#stx-pair? _%$%g2516825186%_)
                                       (let ((_%$%e2517125189%_
                                              (gx#syntax-e _%$%g2516825186%_)))
                                         (let ((_%$%hd2517225193%_
                                                (##car _%$%e2517125189%_))
                                               (_%$%tl2517325196%_
                                                (##cdr _%$%e2517125189%_)))
                                           (if (gx#stx-pair?
                                                _%$%tl2517325196%_)
                                               (let ((_%$%e2517425199%_
                                                      (gx#syntax-e
                                                       _%$%tl2517325196%_)))
                                                 (let ((_%$%hd2517525203%_
                                                        (##car _%$%e2517425199%_))
                                                       (_%$%tl2517625206%_
                                                        (##cdr _%$%e2517425199%_)))
                                                   (if (gx#stx-null?
                                                        _%$%tl2517625206%_)
                                                       (cons (let ((__tmp30797
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons (gx#datum->syntax '#f 'def)
                                  (cons _%$%hd2517225193%_
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'begin-annotation)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '@mop.accessor)
                        (cons _%$%g2445424465%_
                              (cons _%$%hd2509625120%_ (cons '#f '()))))
                  (cons (cons (gx#datum->syntax
                               '#f
                               'make-class-slot-unchecked-accessor)
                              (cons _%$%hd2409924136%_
                                    (cons (cons (gx#datum->syntax '#f 'quote)
                                                (cons _%$%hd2509625120%_ '()))
                                          '())))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())))))
                       (declare (not safe))
                       (_%wrap24082%_ __tmp30797))
                     (cons (let ((__tmp30798
                                  (cons (gx#datum->syntax '#f 'def)
                                        (cons _%$%hd2517525203%_
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'begin-annotation)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               '@mop.mutator)
                              (cons _%$%g2445424465%_
                                    (cons _%$%hd2509625120%_ (cons '#f '()))))
                        (cons (cons (gx#datum->syntax
                                     '#f
                                     'make-class-slot-unchecked-mutator)
                                    (cons _%$%hd2409924136%_
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'quote)
                                                      (cons _%$%hd2509625120%_
                                                            '()))
                                                '())))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())))))
                             (declare (not safe))
                             (_%wrap24082%_ __tmp30798))
                           '()))
               (let ()
                 (declare (not safe))
                 (_%$%g2516725182%_ _%$%g2516825186%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g2516725182%_
                                                  _%$%g2516825186%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g2516725182%_
                                          _%$%g2516825186%_)))))
                                (__tmp30799
                                 (list (gx#stx-identifier
                                        _%$%hd2509925130%_
                                        '"&"
                                        _%$%hd2509925130%_)
                                       (gx#stx-identifier
                                        _%$%hd2510225140%_
                                        '"&"
                                        _%$%hd2510225140%_))))
                           (declare (not safe))
                           (_%$%g2516625227%_ __tmp30799))
                         (let ()
                           (declare (not safe))
                           (_%$%g2509025109%_ _%$%g2509125113%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g2509025109%_ _%$%g2509125113%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g2509025109%_
                                                    _%$%g2509125113%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g2509025109%_
                                            _%$%g2509125113%_))))))
                             (declare (not safe))
                             (_%$%g2508925231%_ _%ref25087%_)))
                         _%accessible-slots24234%_)))
                  (declare (not safe))
                  (_%$%g2494625083%_ __tmp30796)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop2485224884%_
                                           _%$%target2484924878%_
                                           '()
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g2484524871%_
                                         _%$%g2484624875%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g2484524871%_ _%$%g2484624875%_)))))
                     (__tmp30800
                      (gx#stx-map
                       (lambda (_%ref25239%_)
                         (let* ((_%$%g2524225261%_
                                 (lambda (_%$%g2524325257%_)
                                   (gx#raise-syntax-error
                                    '#f
                                    '"Bad syntax; invalid match target"
                                    _%$%g2524325257%_)))
                                (_%$%g2524125319%_
                                 (lambda (_%$%g2524325265%_)
                                   (if (gx#stx-pair? _%$%g2524325265%_)
                                       (let ((_%$%e2524725268%_
                                              (gx#syntax-e _%$%g2524325265%_)))
                                         (let ((_%$%hd2524825272%_
                                                (##car _%$%e2524725268%_))
                                               (_%$%tl2524925275%_
                                                (##cdr _%$%e2524725268%_)))
                                           (if (gx#stx-pair?
                                                _%$%tl2524925275%_)
                                               (let ((_%$%e2525025278%_
                                                      (gx#syntax-e
                                                       _%$%tl2524925275%_)))
                                                 (let ((_%$%hd2525125282%_
                                                        (##car _%$%e2525025278%_))
                                                       (_%$%tl2525225285%_
                                                        (##cdr _%$%e2525025278%_)))
                                                   (if (gx#stx-pair?
                                                        _%$%tl2525225285%_)
                                                       (let ((_%$%e2525325288%_
                                                              (gx#syntax-e
                                                               _%$%tl2525225285%_)))
                                                         (let ((_%$%hd2525425292%_
                                                                (##car _%$%e2525325288%_))
                                                               (_%$%tl2525525295%_
                                                                (##cdr _%$%e2525325288%_)))
                                                           (if (gx#stx-null?
                                                                _%$%tl2525525295%_)
                                                               (cons (let ((__tmp30801
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    (cons (gx#datum->syntax '#f 'def)
                                          (cons _%$%hd2525125282%_
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'begin-annotation)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 '@mop.accessor)
                                (cons _%$%g2445424465%_
                                      (cons _%$%hd2524825272%_
                                            (cons '#t '()))))
                          (cons (cons (gx#datum->syntax
                                       '#f
                                       'make-class-slot-accessor)
                                      (cons _%$%hd2409924136%_
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'quote)
                                                        (cons _%$%hd2524825272%_
                                                              '()))
                                                  '())))
                                '())))
              '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               (declare (not safe))
                               (_%wrap24082%_ __tmp30801))
                             (cons (let ((__tmp30802
                                          (cons (gx#datum->syntax '#f 'def)
                                                (cons _%$%hd2525425292%_
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'begin-annotation)
                          (cons (cons (gx#datum->syntax '#f '@mop.mutator)
                                      (cons _%$%g2445424465%_
                                            (cons _%$%hd2524825272%_
                                                  (cons '#t '()))))
                                (cons (cons (gx#datum->syntax
                                             '#f
                                             'make-class-slot-mutator)
                                            (cons _%$%hd2409924136%_
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'quote)
                                                              (cons _%$%hd2524825272%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '())))
                    '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (declare (not safe))
                                     (_%wrap24082%_ __tmp30802))
                                   '()))
                       (let ()
                         (declare (not safe))
                         (_%$%g2524225261%_ _%$%g2524325265%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g2524225261%_ _%$%g2524325265%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g2524225261%_
                                                  _%$%g2524325265%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g2524225261%_
                                          _%$%g2524325265%_))))))
                           (declare (not safe))
                           (_%$%g2524125319%_ _%ref25239%_)))
                       _%accessible-slots24234%_)))
                (declare (not safe))
                (_%$%g2484425235%_ __tmp30800))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp30803
                                                    (let ((__tmp30804
                                                           (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'def)
                         (cons _%$%hd2410824166%_
                               (cons (cons (gx#datum->syntax
                                            '#f
                                            'begin-annotation)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        '@mop.predicate)
                                                       (cons _%$%g2445424465%_
                                                             '()))
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'make-class-predicate)
                                                             (cons _%$%hd2409924136%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
              (declare (not safe))
              (_%wrap24082%_ __tmp30804))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (declare (not safe))
                                              (_%$%g2481625323%_ __tmp30803))))
                                         (__tmp30805
                                          (if (gx#stx-false?
                                               _%$%hd2410524156%_)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'begin)
                                                    '())
                                              (if (gx#stx-e _%$%g2431424325%_)
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'def)
                                                        (cons (cons _%$%hd2410524156%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#datum->syntax '#f 'args))
                      (cons (cons (gx#datum->syntax '#f 'apply)
                                  (cons (gx#datum->syntax '#f 'make-instance)
                                        (cons _%$%hd2409924136%_
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'args)
                                                    '()))))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((__tmp30806
                                                         (cons (gx#datum->syntax
                                                                '#f
                                                                'def)
                                                               (cons _%$%hd2410524156%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons (cons (gx#datum->syntax
                                          '#f
                                          'begin-annotation)
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      '@mop.constructor)
                                                     (cons _%$%g2445424465%_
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
                                           (cons _%$%hd2409924136%_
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
                                                    (_%wrap24082%_
                                                     __tmp30806))))))
                                    (declare (not safe))
                                    (_%$%g2478825327%_ __tmp30805))))
                               (__tmp30807
                                (let ((__tmp30808
                                       (cons (gx#datum->syntax '#f 'def)
                                             (cons _%$%hd2409924136%_
                                                   (cons (cons (gx#datum->syntax
                                                                '#f
                                                                'begin-annotation)
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    '@mop.class)
                                   (cons _%$%g2437024381%_
                                         (cons _%$%g2448224493%_
                                               (cons (foldr (lambda (_%$%g2534025343%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g2534125346%_)
                      (cons _%$%g2534025343%_ _%$%g2534125346%_))
                    '()
                    _%$%slot2425124289%_)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%$%g2442624437%_
                                                           (cons _%$%g2451024521%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%g2453824549%_
                               (cons _%$%g2456624577%_ '()))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                             (cons _%$%g2473424745%_ '())))
                 '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (declare (not safe))
                                  (_%wrap24082%_ __tmp30808))))
                          (declare (not safe))
                          (_%$%g2476025337%_ __tmp30807))))
                     (__tmp30809
                      (cons (gx#datum->syntax '#f 'make-class-type)
                            (cons (cons (gx#datum->syntax '#f 'quote)
                                        (cons _%$%g2437024381%_ '()))
                                  (cons (cons (gx#datum->syntax '#f 'quote)
                                              (cons _%$%g2439824409%_ '()))
                                        (cons _%$%g2470624717%_
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'quote)
                                                          (cons (foldr (lambda (_%$%g2535225355%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                        _%$%g2535325358%_)
                                 (cons _%$%g2535225355%_ _%$%g2535325358%_))
                               '()
                               _%$%slot2425124289%_)
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons _%$%g2467824689%_
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'quote)
                              (cons _%$%g2442624437%_ '()))
                        '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                (declare (not safe))
                (_%$%g2473225349%_ __tmp30809))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp30810
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'list)
                                                          _%$%hd2410224146%_)))
                                              (declare (not safe))
                                              (_%$%g2470425361%_ __tmp30810))))
                                         (__tmp30811
                                          (if (gx#stx-e _%metaclass24237%_)
                                              (let* ((_%$%g2536925377%_
                                                      (lambda (_%$%g2537025373%_)
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%$%g2537025373%_)))
                                                     (_%$%g2536825396%_
                                                      (lambda (_%$%g2537025381%_)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               '@list)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   '@list)
                                  (cons 'metaclass:
                                        (cons '::
                                              (cons _%$%g2537025381%_ '()))))
                            (cons ':: (cons _%$%g2465024661%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%$%g2536825396%_
                                                 _%metaclass24237%_))
                                              _%$%g2465024661%_)))
                                    (declare (not safe))
                                    (_%$%g2467625365%_ __tmp30811))))
                               (__tmp30812
                                (if _%struct?24217%_
                                    (cons (gx#datum->syntax '#f '@list)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       '@list)
                                                      (cons 'struct: '#t))
                                                (cons '::
                                                      (cons _%$%g2462224633%_
                                                            '()))))
                                    _%$%g2462224633%_)))
                          (declare (not safe))
                          (_%$%g2464825400%_ __tmp30812))))
                     (__tmp30813
                      (if (gx#stx-e _%$%g2453824549%_)
                          (cons (gx#datum->syntax '#f '@list)
                                (cons (cons (gx#datum->syntax '#f '@list)
                                            (cons 'final: '#t))
                                      (cons ':: (cons _%$%g2459424605%_ '()))))
                          _%$%g2459424605%_)))
                (declare (not safe))
                (_%$%g2462025404%_ __tmp30813))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp30814
                                                    (let ((_%$e25412%_
                                                           (gx#stx-getq
                                                            'properties:
                                                            _%$%tl2410924169%_)))
                                                      (if _%$e25412%_
                                                          _%$e25412%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '@list)
                        '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (declare (not safe))
                                              (_%$%g2459225408%_ __tmp30814))))
                                         (__tmp30815
                                          (if (gx#stx-e _%metaclass24237%_)
                                              (gx#core-quote-syntax
                                               _%metaclass24237%_)
                                              '#f)))
                                    (declare (not safe))
                                    (_%$%g2456425416%_ __tmp30815))))
                               (__tmp30816
                                (gx#stx-getq 'final: _%$%tl2410924169%_)))
                          (declare (not safe))
                          (_%$%g2453625420%_ __tmp30816)))))
                (declare (not safe))
                (_%$%g2450825424%_ _%struct?24217%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp30817
                                                    (gx#stx-map
                                                     gx#core-quote-syntax
                                                     _%$%hd2410224146%_)))
                                              (declare (not safe))
                                              (_%$%g2448025428%_ __tmp30817))))
                                         (__tmp30818
                                          (gx#core-quote-syntax
                                           _%$%hd2409924136%_)))
                                    (declare (not safe))
                                    (_%$%g2445225432%_ __tmp30818))))
                               (__tmp30819
                                (gx#stx-getq
                                 'constructor:
                                 _%$%tl2410924169%_)))
                          (declare (not safe))
                          (_%$%g2442425436%_ __tmp30819))))
                     (__tmp30820
                      (let ((_%$e25444%_
                             (gx#stx-getq 'name: _%$%tl2410924169%_)))
                        (if _%$e25444%_ _%$e25444%_ _%$%hd2409924136%_))))
                (declare (not safe))
                (_%$%g2439625440%_ __tmp30820))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp30821
                                                    (let ((_%$e25452%_
                                                           (gx#stx-getq
                                                            'id:
                                                            _%$%tl2410924169%_)))
                                                      (if _%$e25452%_
                                                          _%$e25452%_
                                                          (|gerbil/core/mop~MOP-1[1]#make-class-type-id|
                                                           _%$%hd2409924136%_)))))
                                              (declare (not safe))
                                              (_%$%g2436825448%_ __tmp30821))))
                                         (__tmp30822
                                          (if (gx#stx-e _%$%g2431424325%_)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     '%#bind-runtime-properties!)
                                                    (cons (cons _%$%hd2409924136%_
                                                                '())
                                                          (cons (cons 'abstract:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons (cons (gx#datum->syntax '#f 'quote)
                                          (cons _%$%g2431424325%_ '()))
                                    '()))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'begin)
                                                    '()))))
                                    (declare (not safe))
                                    (_%$%g2434025456%_ __tmp30822))))
                               (__tmp30823
                                (let ((__tmp30824
                                       (gx#stx-getq
                                        'properties:
                                        _%$%tl2410924169%_)))
                                  (declare (not safe))
                                  (_%abstract-class?24086%_ __tmp30824))))
                          (declare (not safe))
                          (_%$%g2431225460%_ __tmp30823))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop2424624270%_
                                                     _%$%target2424324264%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g2424024257%_
                                                   _%$%g2424124261%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g2424024257%_
                                         _%$%g2424124261%_)))))
                               (__tmp30825
                                (gx#stx-map
                                 _%slot-name24084%_
                                 _%slots24224%_)))
                          (declare (not safe))
                          (_%$%g2423925464%_ __tmp30825))
                        (let ()
                          (declare (not safe))
                          (_%$%g2408824115%_ _%$%g2408924119%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g2408824115%_ _%$%g2408924119%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g2408824115%_
                                                   _%$%g2408924119%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g2408824115%_
                                           _%$%g2408924119%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g2408824115%_ _%$%g2408924119%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g2408824115%_ _%$%g2408924119%_))))))
            (declare (not safe))
            (_%$%g2408725468%_ _%stx24078%_)))))
    (define |gerbil/core/mop~MOP-1[:0:]#defstruct-type|
      (lambda (_%stx25666%_)
        (|gerbil/core/mop~MOP-1[1]#generate-typedef| _%stx25666%_ '#t)))
    (define |gerbil/core/mop~MOP-1[:0:]#defclass-type|
      (lambda (_%stx25669%_)
        (|gerbil/core/mop~MOP-1[1]#generate-typedef| _%stx25669%_ '#f)))))
