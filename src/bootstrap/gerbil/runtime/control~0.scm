(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define __make-promise
    (lambda (_%thunk186906%_)
      (let ((_%thunk186916%_ _%thunk186906%_))
        (##make-delay-promise _%thunk186916%_))))
  (define make-promise
    (lambda (_%thunk186880%_)
      (if (procedure? _%thunk186880%_)
          (let ((_%thunk186891%_ _%thunk186880%_))
            (declare (not safe))
            (__make-promise _%thunk186891%_))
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
               _%thunk186880%_))
            '#!void))))
  (define __make-atomic-promise
    (lambda (_%thunk186824%_)
      (let ((_%thunk186834%_ _%thunk186824%_))
        (let ((_%mx186858%_ (make-mutex 'promise))
              (_%inner186859%_
               (let ((_%thunk186852%_ _%thunk186834%_))
                 (declare (not safe))
                 (__make-promise _%thunk186852%_))))
          (let ((_%thunk186872%_
                 (lambda ()
                   (let ((_%once186866%_ (vector '0)))
                     (##dynamic-wind
                      (lambda ()
                        (declare (not interrupts-enabled))
                        (begin
                          (if (##fx= (##vector-cas! _%once186866%_ '0 '1 '0)
                                     '0)
                              '#!void
                              (error '"Cannot reenter atomic block"))
                          (mutex-lock! _%mx186858%_)))
                      (lambda () (##force-out-of-line _%inner186859%_))
                      (lambda () (mutex-unlock! _%mx186858%_)))))))
            (declare (not safe))
            (__make-promise _%thunk186872%_))))))
  (define make-atomic-promise
    (lambda (_%thunk186798%_)
      (if (procedure? _%thunk186798%_)
          (let ((_%thunk186809%_ _%thunk186798%_))
            (declare (not safe))
            (__make-atomic-promise _%thunk186809%_))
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
               _%thunk186798%_))
            '#!void))))
  (define __call-with-parameters__case0
    (lambda (_%thunk186773%_)
      (let ((_%thunk186783%_ _%thunk186773%_))
        (declare (not safe))
        (_%thunk186783%_))))
  (define call-with-parameters__case0
    (lambda (_%thunk186747%_)
      (if (procedure? _%thunk186747%_)
          (let ((_%thunk186758%_ _%thunk186747%_))
            (declare (not safe))
            (__call-with-parameters__case0 _%thunk186758%_))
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
               _%thunk186747%_))
            '#!void))))
  (define __call-with-parameters__case1
    (lambda (_%thunk186720%_ _%param186721%_ _%val186722%_)
      (let ((_%thunk186732%_ _%thunk186720%_))
        (##parameterize1 _%param186721%_ _%val186722%_ _%thunk186732%_))))
  (define call-with-parameters__case1
    (lambda (_%thunk186692%_ _%param186693%_ _%val186694%_)
      (if (procedure? _%thunk186692%_)
          (let ((_%thunk186705%_ _%thunk186692%_))
            (declare (not safe))
            (__call-with-parameters__case1
             _%thunk186705%_
             _%param186693%_
             _%val186694%_))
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
               _%thunk186692%_))
            '#!void))))
  (define call-with-parameters__0
    (lambda (_%$%arg185987186614%_)
      (let ((_%thunk186621%_ _%$%arg185987186614%_))
        (if (procedure? _%thunk186621%_)
            (let ()
              (declare (not safe))
              (__call-with-parameters__case0 _%thunk186621%_))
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
                 _%thunk186621%_))
              '#!void)))))
  (define call-with-parameters__1
    (lambda (_%$%arg185988186627%_ _%$%arg185989186628%_ _%$%arg185990186629%_)
      (let* ((_%thunk186635%_ _%$%arg185988186627%_)
             (_%param186638%_ _%$%arg185989186628%_)
             (_%val186641%_ _%$%arg185990186629%_))
        (if (procedure? _%thunk186635%_)
            (let ()
              (declare (not safe))
              (__call-with-parameters__case1
               _%thunk186635%_
               _%param186638%_
               _%val186641%_))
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
                 _%thunk186635%_))
              '#!void)))))
  (define call-with-parameters__2
    (lambda (_%thunk186647%_ _%param186648%_ _%val186649%_ . _%rest186650%_)
      (if (procedure? _%thunk186647%_)
          (let* ((_%thunk186660%_ _%thunk186647%_)
                 (_%thunk186678%_
                  (lambda ()
                    (##apply call-with-parameters
                             _%thunk186660%_
                             _%rest186650%_)))
                 (_%param186681%_ _%param186648%_)
                 (_%val186684%_ _%val186649%_))
            (declare (not safe))
            (__call-with-parameters__case1
             _%thunk186678%_
             _%param186681%_
             _%val186684%_))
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
               _%thunk186647%_))
            '#!void))))
  (define call-with-parameters
    (lambda _g187051_
      (let ((_g187052_ (##length _g187051_)))
        (cond ((##fx= _g187052_ 1) (apply call-with-parameters__0 _g187051_))
              ((##fx= _g187052_ 3) (apply call-with-parameters__1 _g187051_))
              ((##fx>= _g187052_ 3)
               (apply (lambda (_%thunk186647%_
                               _%param186648%_
                               _%val186649%_
                               .
                               _%rest186650%_)
                        (##apply call-with-parameters__2
                                 _%thunk186647%_
                                 _%param186648%_
                                 _%val186649%_
                                 _%rest186650%_))
                      _g187051_))
              (else
               (##raise-wrong-number-of-arguments-exception
                call-with-parameters
                _g187051_))))))
  (define __with-unwind-protect
    (lambda (_%K186581%_ _%fini186582%_)
      (let* ((_%K186592%_ _%K186581%_)
             (_%fini186597%_ _%fini186582%_)
             (_%once186608%_ (vector '0)))
        (##dynamic-wind
         (lambda ()
           (declare (not interrupts-enabled))
           (if (##fx= (##vector-cas! _%once186608%_ '0 '1 '0) '0)
               '#!void
               (error '"Cannot re-enter unwind protected block")))
         _%K186592%_
         _%fini186597%_))))
  (define with-unwind-protect
    (lambda (_%K186549%_ _%fini186550%_)
      (if (procedure? _%K186549%_)
          (let ((_%K186561%_ _%K186549%_))
            (if (procedure? _%fini186550%_)
                (let ((_%fini186568%_ _%fini186550%_))
                  (declare (not safe))
                  (__with-unwind-protect _%K186561%_ _%fini186568%_))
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
                     _%fini186550%_))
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
               _%K186549%_))
            '#!void))))
  (define __with-unwind-protect!
    (lambda (_%K186504%_ _%fini186505%_)
      (let* ((_%K186515%_ _%K186504%_)
             (_%fini186520%_ _%fini186505%_)
             (_%unwinding186531%_ '#f)
             (_%E186536%_ (current-exception-handler)))
        (with-exception-handler
         (lambda (_%e186538%_)
           (##with-exception-handler
            _%E186536%_
            (lambda ()
              (if _%unwinding186531%_
                  '#!void
                  (begin
                    (set! _%unwinding186531%_ '#t)
                    (let () (declare (not safe)) (_%fini186520%_))))
              (let () (declare (not safe)) (_%E186536%_ _%e186538%_)))))
         (lambda ()
           (let ((_%result186542%_
                  (let () (declare (not safe)) (_%K186515%_))))
             (if _%unwinding186531%_
                 '#!void
                 (begin
                   (set! _%unwinding186531%_ '#t)
                   (let () (declare (not safe)) (_%fini186520%_))))
             _%result186542%_))))))
  (define with-unwind-protect!
    (lambda (_%K186472%_ _%fini186473%_)
      (if (procedure? _%K186472%_)
          (let ((_%K186484%_ _%K186472%_))
            (if (procedure? _%fini186473%_)
                (let ((_%fini186491%_ _%fini186473%_))
                  (declare (not safe))
                  (__with-unwind-protect! _%K186484%_ _%fini186491%_))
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
                     _%fini186473%_))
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
               _%K186472%_))
            '#!void))))
  (define keyword-dispatch
    (lambda (_%kwt186351%_ _%K186352%_ . _%all-args186353%_)
      (letrec* ((_%table186355%_
                 (let ((_%val186467%_
                        (let ((_%$e186464%_ _%kwt186351%_))
                          (if _%$e186464%_ _%$e186464%_ '#()))))
                   (if (vector? _%val186467%_)
                       _%val186467%_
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
                            _%val186467%_))
                         '#!void)))))
        (if (procedure? _%K186352%_)
            '#!void
            (error '"keyword-dispatch: expected procedure" _%K186352%_))
        (let ((_%keys186359%_
               (let () (##fast-call make-symbolic-table__% '#f '0))))
          (let _%lp186361%_ ((_%rest186363%_ _%all-args186353%_)
                             (_%args186364%_ '#f)
                             (_%tail186365%_ '#f))
            (let* ((_%$%rest186366186374%_ _%rest186363%_)
                   (_%$%else186368186382%_
                    (lambda ()
                      (if _%args186364%_
                          (begin
                            (##set-cdr! _%tail186365%_ '())
                            (##apply _%K186352%_
                                     (cons _%keys186359%_ _%args186364%_)))
                          (_%K186352%_ _%keys186359%_))))
                   (_%$%K186370186452%_
                    (lambda (_%hd-rest186385%_ _%hd186386%_)
                      (if (keyword? _%hd186386%_)
                          (let* ((_%$%hd-rest186388186395%_ _%hd-rest186385%_)
                                 (_%$%E186390186399%_
                                  (lambda ()
                                    (error '"No clause matching"
                                           _%$%hd-rest186388186395%_
                                           '([val . rest]))
                                    '#!void))
                                 (_%$%K186391186409%_
                                  (lambda (_%rest186402%_ _%val186403%_)
                                    (if _%kwt186351%_
                                        (let ((_%n186405%_
                                               (##vector-length
                                                _%table186355%_)))
                                          (if (and (##fxpositive? _%n186405%_)
                                                   (let ((_%pos186407%_
                                                          (##fxmodulo
                                                           (##keyword-hash
                                                            _%hd186386%_)
                                                           _%n186405%_)))
                                                     (eq? _%hd186386%_
                                                          (##vector-ref
                                                           _%table186355%_
                                                           _%pos186407%_))))
                                              '#!void
                                              (error '"Unexpected keyword argument"
                                                     _%K186352%_
                                                     _%hd186386%_)))
                                        '#!void)
                                    (if (eq? (let ()
                                               (##fast-call
                                                symbolic-table-ref
                                                _%keys186359%_
                                                _%hd186386%_
                                                absent-value))
                                             absent-value)
                                        '#!void
                                        (error '"Duplicate keyword argument"
                                               _%K186352%_
                                               _%hd186386%_))
                                    (let ()
                                      (##fast-call
                                       symbolic-table-set!
                                       _%keys186359%_
                                       _%hd186386%_
                                       _%val186403%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%lp186361%_
                                       _%rest186402%_
                                       _%args186364%_
                                       _%tail186365%_)))))
                            (if (pair? _%$%hd-rest186388186395%_)
                                (let ((_%$%hd186392186412%_
                                       (##car _%$%hd-rest186388186395%_))
                                      (_%$%tl186393186414%_
                                       (##cdr _%$%hd-rest186388186395%_)))
                                  (let* ((_%val186417%_ _%$%hd186392186412%_)
                                         (_%rest186419%_ _%$%tl186393186414%_))
                                    (declare (not safe))
                                    (_%$%K186391186409%_
                                     _%rest186419%_
                                     _%val186417%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%E186390186399%_))))
                          (if (eq? _%hd186386%_ '#!key)
                              (let* ((_%$%hd-rest186421186428%_
                                      _%hd-rest186385%_)
                                     (_%$%E186423186432%_
                                      (lambda ()
                                        (error '"No clause matching"
                                               _%$%hd-rest186421186428%_
                                               '([val . rest]))
                                        '#!void))
                                     (_%$%K186424186438%_
                                      (lambda (_%rest186435%_ _%val186436%_)
                                        (if _%args186364%_
                                            (begin
                                              (##set-cdr!
                                               _%tail186365%_
                                               _%hd-rest186385%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%lp186361%_
                                                 _%rest186435%_
                                                 _%args186364%_
                                                 _%hd-rest186385%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%lp186361%_
                                               _%rest186435%_
                                               _%hd-rest186385%_
                                               _%hd-rest186385%_))))))
                                (if (pair? _%$%hd-rest186421186428%_)
                                    (let ((_%$%hd186425186441%_
                                           (##car _%$%hd-rest186421186428%_))
                                          (_%$%tl186426186443%_
                                           (##cdr _%$%hd-rest186421186428%_)))
                                      (let* ((_%val186446%_
                                              _%$%hd186425186441%_)
                                             (_%rest186448%_
                                              _%$%tl186426186443%_))
                                        (declare (not safe))
                                        (_%$%K186424186438%_
                                         _%rest186448%_
                                         _%val186446%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%E186423186432%_))))
                              (if (eq? _%hd186386%_ '#!rest)
                                  (if _%args186364%_
                                      (begin
                                        (##set-cdr!
                                         _%tail186365%_
                                         _%hd-rest186385%_)
                                        (##apply _%K186352%_
                                                 (cons _%keys186359%_
                                                       _%args186364%_)))
                                      (##apply _%K186352%_
                                               (cons _%keys186359%_
                                                     _%hd-rest186385%_)))
                                  (if _%args186364%_
                                      (begin
                                        (##set-cdr!
                                         _%tail186365%_
                                         _%rest186363%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%lp186361%_
                                           _%hd-rest186385%_
                                           _%args186364%_
                                           _%rest186363%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%lp186361%_
                                         _%hd-rest186385%_
                                         _%rest186363%_
                                         _%rest186363%_)))))))))
              (if (pair? _%$%rest186366186374%_)
                  (let ((_%$%hd186371186455%_ (##car _%$%rest186366186374%_))
                        (_%$%tl186372186457%_ (##cdr _%$%rest186366186374%_)))
                    (let* ((_%hd186460%_ _%$%hd186371186455%_)
                           (_%hd-rest186462%_ _%$%tl186372186457%_))
                      (declare (not safe))
                      (_%$%K186370186452%_ _%hd-rest186462%_ _%hd186460%_)))
                  (let () (declare (not safe)) (_%$%else186368186382%_)))))))))
  (define keyword-rest
    (lambda (_%kwt186343%_ . _%drop186344%_)
      (let ((_%rest186346%_ '()))
        (let ((__tmp187053
               (lambda (_%k186348%_ _%v186349%_)
                 (if (memq _%k186348%_ _%drop186344%_)
                     '#!void
                     (set! _%rest186346%_
                           (cons _%k186348%_
                                 (cons _%v186349%_ _%rest186346%_)))))))
          (##fast-call raw-table-for-each _%kwt186343%_ __tmp187053))
        _%rest186346%_))))
