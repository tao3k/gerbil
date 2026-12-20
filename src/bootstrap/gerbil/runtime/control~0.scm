(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define __make-promise
    (lambda (_%thunk186663%_)
      (let ((_%thunk186673%_ _%thunk186663%_))
        (##make-delay-promise _%thunk186673%_))))
  (define make-promise
    (lambda (_%thunk186637%_)
      (if (procedure? _%thunk186637%_)
          (let ((_%thunk186648%_ _%thunk186637%_))
            (declare (not safe))
            (__make-promise _%thunk186648%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/control.ss\"@11.25-11.30"
               'contract:
               'procedure?
               'value:
               _%thunk186637%_))
            '#!void))))
  (define __make-atomic-promise
    (lambda (_%thunk186581%_)
      (let ((_%thunk186591%_ _%thunk186581%_))
        (let ((_%mx186615%_ (make-mutex 'promise))
              (_%inner186616%_
               (let ((_%thunk186609%_ _%thunk186591%_))
                 (declare (not safe))
                 (__make-promise _%thunk186609%_))))
          (let ((_%thunk186629%_
                 (lambda ()
                   (let ((_%once186623%_ (vector '0)))
                     (##dynamic-wind
                      (lambda ()
                        (declare (not interrupts-enabled))
                        (begin
                          (if (##fx= (##vector-cas! _%once186623%_ '0 '1 '0)
                                     '0)
                              '#!void
                              (error '"Cannot reenter atomic block"))
                          (mutex-lock! _%mx186615%_)))
                      (lambda () (##force-out-of-line _%inner186616%_))
                      (lambda () (mutex-unlock! _%mx186615%_)))))))
            (declare (not safe))
            (__make-promise _%thunk186629%_))))))
  (define make-atomic-promise
    (lambda (_%thunk186555%_)
      (if (procedure? _%thunk186555%_)
          (let ((_%thunk186566%_ _%thunk186555%_))
            (declare (not safe))
            (__make-atomic-promise _%thunk186566%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/control.ss\"@15.32-15.37"
               'contract:
               'procedure?
               'value:
               _%thunk186555%_))
            '#!void))))
  (define __call-with-parameters__case0
    (lambda (_%thunk186530%_)
      (let ((_%thunk186540%_ _%thunk186530%_))
        (declare (not safe))
        (_%thunk186540%_))))
  (define call-with-parameters__case0
    (lambda (_%thunk186504%_)
      (if (procedure? _%thunk186504%_)
          (let ((_%thunk186515%_ _%thunk186504%_))
            (declare (not safe))
            (__call-with-parameters__case0 _%thunk186515%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/control.ss\"@32.6-32.11"
               'contract:
               'procedure?
               'value:
               _%thunk186504%_))
            '#!void))))
  (define __call-with-parameters__case1
    (lambda (_%thunk186477%_ _%param186478%_ _%val186479%_)
      (let ((_%thunk186489%_ _%thunk186477%_))
        (##parameterize1 _%param186478%_ _%val186479%_ _%thunk186489%_))))
  (define call-with-parameters__case1
    (lambda (_%thunk186449%_ _%param186450%_ _%val186451%_)
      (if (procedure? _%thunk186449%_)
          (let ((_%thunk186462%_ _%thunk186449%_))
            (declare (not safe))
            (__call-with-parameters__case1
             _%thunk186462%_
             _%param186450%_
             _%val186451%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/control.ss\"@35.6-35.11"
               'contract:
               'procedure?
               'value:
               _%thunk186449%_))
            '#!void))))
  (define call-with-parameters__0
    (lambda (_%$%arg185744186371%_)
      (let ((_%thunk186378%_ _%$%arg185744186371%_))
        (if (procedure? _%thunk186378%_)
            (let ()
              (declare (not safe))
              (__call-with-parameters__case0 _%thunk186378%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/control
                 'contract:
                 'procedure?
                 'value:
                 _%thunk186378%_))
              '#!void)))))
  (define call-with-parameters__1
    (lambda (_%$%arg185745186384%_ _%$%arg185746186385%_ _%$%arg185747186386%_)
      (let* ((_%thunk186392%_ _%$%arg185745186384%_)
             (_%param186395%_ _%$%arg185746186385%_)
             (_%val186398%_ _%$%arg185747186386%_))
        (if (procedure? _%thunk186392%_)
            (let ()
              (declare (not safe))
              (__call-with-parameters__case1
               _%thunk186392%_
               _%param186395%_
               _%val186398%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/control
                 'contract:
                 'procedure?
                 'value:
                 _%thunk186392%_))
              '#!void)))))
  (define call-with-parameters__2
    (lambda (_%thunk186404%_ _%param186405%_ _%val186406%_ . _%rest186407%_)
      (if (procedure? _%thunk186404%_)
          (let* ((_%thunk186417%_ _%thunk186404%_)
                 (_%thunk186435%_
                  (lambda ()
                    (##apply call-with-parameters
                             _%thunk186417%_
                             _%rest186407%_)))
                 (_%param186438%_ _%param186405%_)
                 (_%val186441%_ _%val186406%_))
            (declare (not safe))
            (__call-with-parameters__case1
             _%thunk186435%_
             _%param186438%_
             _%val186441%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/control.ss\"@38.6-38.11"
               'contract:
               'procedure?
               'value:
               _%thunk186404%_))
            '#!void))))
  (define call-with-parameters
    (lambda _g186808_
      (let ((_g186809_ (##length _g186808_)))
        (cond ((##fx= _g186809_ 1) (apply call-with-parameters__0 _g186808_))
              ((##fx= _g186809_ 3) (apply call-with-parameters__1 _g186808_))
              ((##fx>= _g186809_ 3)
               (apply (lambda (_%thunk186404%_
                               _%param186405%_
                               _%val186406%_
                               .
                               _%rest186407%_)
                        (##apply call-with-parameters__2
                                 _%thunk186404%_
                                 _%param186405%_
                                 _%val186406%_
                                 _%rest186407%_))
                      _g186808_))
              (else
               (##raise-wrong-number-of-arguments-exception
                call-with-parameters
                _g186808_))))))
  (define __with-unwind-protect
    (lambda (_%K186338%_ _%fini186339%_)
      (let* ((_%K186349%_ _%K186338%_)
             (_%fini186354%_ _%fini186339%_)
             (_%once186365%_ (vector '0)))
        (##dynamic-wind
         (lambda ()
           (declare (not interrupts-enabled))
           (if (##fx= (##vector-cas! _%once186365%_ '0 '1 '0) '0)
               '#!void
               (error '"Cannot re-enter unwind protected block")))
         _%K186349%_
         _%fini186354%_))))
  (define with-unwind-protect
    (lambda (_%K186306%_ _%fini186307%_)
      (if (procedure? _%K186306%_)
          (let ((_%K186318%_ _%K186306%_))
            (if (procedure? _%fini186307%_)
                (let ((_%fini186325%_ _%fini186307%_))
                  (declare (not safe))
                  (__with-unwind-protect _%K186318%_ _%fini186325%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (raise-contract-violation-error
                     '"contract violation"
                     'context:
                     '"\"gerbil/runtime/control.ss\"@45.32-45.36"
                     'contract:
                     'procedure?
                     'value:
                     _%fini186307%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/control.ss\"@44.32-44.33"
               'contract:
               'procedure?
               'value:
               _%K186306%_))
            '#!void))))
  (define __with-unwind-protect!
    (lambda (_%K186261%_ _%fini186262%_)
      (let* ((_%K186272%_ _%K186261%_)
             (_%fini186277%_ _%fini186262%_)
             (_%unwinding186288%_ '#f)
             (_%E186293%_ (current-exception-handler)))
        (with-exception-handler
         (lambda (_%e186295%_)
           (##with-exception-handler
            _%E186293%_
            (lambda ()
              (if _%unwinding186288%_
                  '#!void
                  (begin
                    (set! _%unwinding186288%_ '#t)
                    (let () (declare (not safe)) (_%fini186277%_))))
              (let () (declare (not safe)) (_%E186293%_ _%e186295%_)))))
         (lambda ()
           (let ((_%result186299%_
                  (let () (declare (not safe)) (_%K186272%_))))
             (if _%unwinding186288%_
                 '#!void
                 (begin
                   (set! _%unwinding186288%_ '#t)
                   (let () (declare (not safe)) (_%fini186277%_))))
             _%result186299%_))))))
  (define with-unwind-protect!
    (lambda (_%K186229%_ _%fini186230%_)
      (if (procedure? _%K186229%_)
          (let ((_%K186241%_ _%K186229%_))
            (if (procedure? _%fini186230%_)
                (let ((_%fini186248%_ _%fini186230%_))
                  (declare (not safe))
                  (__with-unwind-protect! _%K186241%_ _%fini186248%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (raise-contract-violation-error
                     '"contract violation"
                     'context:
                     '"\"gerbil/runtime/control.ss\"@60.33-60.37"
                     'contract:
                     'procedure?
                     'value:
                     _%fini186230%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/control.ss\"@59.33-59.34"
               'contract:
               'procedure?
               'value:
               _%K186229%_))
            '#!void))))
  (define keyword-dispatch
    (lambda (_%kwt186108%_ _%K186109%_ . _%all-args186110%_)
      (letrec* ((_%table186112%_
                 (let ((_%val186224%_
                        (let ((_%$e186221%_ _%kwt186108%_))
                          (if _%$e186221%_ _%$e186221%_ '#()))))
                   (if (vector? _%val186224%_)
                       _%val186224%_
                       (begin
                         (let ()
                           (declare (not safe))
                           (raise-contract-violation-error
                            '"contract violation"
                            'context:
                            '"\"gerbil/runtime/control.ss\"@84.14-84.27"
                            'contract:
                            '(vector? val)
                            'value:
                            _%val186224%_))
                         '#!void)))))
        (if (procedure? _%K186109%_)
            '#!void
            (error '"keyword-dispatch: expected procedure" _%K186109%_))
        (let ((_%keys186116%_
               (let () (##fast-call make-symbolic-table__% '#f '0))))
          (let _%lp186118%_ ((_%rest186120%_ _%all-args186110%_)
                             (_%args186121%_ '#f)
                             (_%tail186122%_ '#f))
            (let* ((_%$%rest186123186131%_ _%rest186120%_)
                   (_%$%else186125186139%_
                    (lambda ()
                      (if _%args186121%_
                          (begin
                            (##set-cdr! _%tail186122%_ '())
                            (##apply _%K186109%_
                                     (cons _%keys186116%_ _%args186121%_)))
                          (_%K186109%_ _%keys186116%_))))
                   (_%$%K186127186209%_
                    (lambda (_%hd-rest186142%_ _%hd186143%_)
                      (if (keyword? _%hd186143%_)
                          (let* ((_%$%hd-rest186145186152%_ _%hd-rest186142%_)
                                 (_%$%E186147186156%_
                                  (lambda ()
                                    (error '"No clause matching"
                                           _%$%hd-rest186145186152%_
                                           '([val . rest]))
                                    '#!void))
                                 (_%$%K186148186166%_
                                  (lambda (_%rest186159%_ _%val186160%_)
                                    (if _%kwt186108%_
                                        (let ((_%n186162%_
                                               (##vector-length
                                                _%table186112%_)))
                                          (if (and (##fxpositive? _%n186162%_)
                                                   (let ((_%pos186164%_
                                                          (##fxmodulo
                                                           (##keyword-hash
                                                            _%hd186143%_)
                                                           _%n186162%_)))
                                                     (eq? _%hd186143%_
                                                          (##vector-ref
                                                           _%table186112%_
                                                           _%pos186164%_))))
                                              '#!void
                                              (error '"Unexpected keyword argument"
                                                     _%K186109%_
                                                     _%hd186143%_)))
                                        '#!void)
                                    (if (eq? (let ()
                                               (##fast-call
                                                symbolic-table-ref
                                                _%keys186116%_
                                                _%hd186143%_
                                                absent-value))
                                             absent-value)
                                        '#!void
                                        (error '"Duplicate keyword argument"
                                               _%K186109%_
                                               _%hd186143%_))
                                    (let ()
                                      (##fast-call
                                       symbolic-table-set!
                                       _%keys186116%_
                                       _%hd186143%_
                                       _%val186160%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%lp186118%_
                                       _%rest186159%_
                                       _%args186121%_
                                       _%tail186122%_)))))
                            (if (pair? _%$%hd-rest186145186152%_)
                                (let ((_%$%hd186149186169%_
                                       (##car _%$%hd-rest186145186152%_))
                                      (_%$%tl186150186171%_
                                       (##cdr _%$%hd-rest186145186152%_)))
                                  (let* ((_%val186174%_ _%$%hd186149186169%_)
                                         (_%rest186176%_ _%$%tl186150186171%_))
                                    (declare (not safe))
                                    (_%$%K186148186166%_
                                     _%rest186176%_
                                     _%val186174%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%E186147186156%_))))
                          (if (eq? _%hd186143%_ '#!key)
                              (let* ((_%$%hd-rest186178186185%_
                                      _%hd-rest186142%_)
                                     (_%$%E186180186189%_
                                      (lambda ()
                                        (error '"No clause matching"
                                               _%$%hd-rest186178186185%_
                                               '([val . rest]))
                                        '#!void))
                                     (_%$%K186181186195%_
                                      (lambda (_%rest186192%_ _%val186193%_)
                                        (if _%args186121%_
                                            (begin
                                              (##set-cdr!
                                               _%tail186122%_
                                               _%hd-rest186142%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%lp186118%_
                                                 _%rest186192%_
                                                 _%args186121%_
                                                 _%hd-rest186142%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%lp186118%_
                                               _%rest186192%_
                                               _%hd-rest186142%_
                                               _%hd-rest186142%_))))))
                                (if (pair? _%$%hd-rest186178186185%_)
                                    (let ((_%$%hd186182186198%_
                                           (##car _%$%hd-rest186178186185%_))
                                          (_%$%tl186183186200%_
                                           (##cdr _%$%hd-rest186178186185%_)))
                                      (let* ((_%val186203%_
                                              _%$%hd186182186198%_)
                                             (_%rest186205%_
                                              _%$%tl186183186200%_))
                                        (declare (not safe))
                                        (_%$%K186181186195%_
                                         _%rest186205%_
                                         _%val186203%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%E186180186189%_))))
                              (if (eq? _%hd186143%_ '#!rest)
                                  (if _%args186121%_
                                      (begin
                                        (##set-cdr!
                                         _%tail186122%_
                                         _%hd-rest186142%_)
                                        (##apply _%K186109%_
                                                 (cons _%keys186116%_
                                                       _%args186121%_)))
                                      (##apply _%K186109%_
                                               (cons _%keys186116%_
                                                     _%hd-rest186142%_)))
                                  (if _%args186121%_
                                      (begin
                                        (##set-cdr!
                                         _%tail186122%_
                                         _%rest186120%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%lp186118%_
                                           _%hd-rest186142%_
                                           _%args186121%_
                                           _%rest186120%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%lp186118%_
                                         _%hd-rest186142%_
                                         _%rest186120%_
                                         _%rest186120%_)))))))))
              (if (pair? _%$%rest186123186131%_)
                  (let ((_%$%hd186128186212%_ (##car _%$%rest186123186131%_))
                        (_%$%tl186129186214%_ (##cdr _%$%rest186123186131%_)))
                    (let* ((_%hd186217%_ _%$%hd186128186212%_)
                           (_%hd-rest186219%_ _%$%tl186129186214%_))
                      (declare (not safe))
                      (_%$%K186127186209%_ _%hd-rest186219%_ _%hd186217%_)))
                  (let () (declare (not safe)) (_%$%else186125186139%_)))))))))
  (define keyword-rest
    (lambda (_%kwt186100%_ . _%drop186101%_)
      (let ((_%rest186103%_ '()))
        (let ((__tmp186810
               (lambda (_%k186105%_ _%v186106%_)
                 (if (memq _%k186105%_ _%drop186101%_)
                     '#!void
                     (set! _%rest186103%_
                           (cons _%k186105%_
                                 (cons _%v186106%_ _%rest186103%_)))))))
          (##fast-call raw-table-for-each _%kwt186100%_ __tmp186810))
        _%rest186103%_))))
