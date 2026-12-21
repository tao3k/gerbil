(declare (block) (standard-bindings) (extended-bindings))
(begin
  (let ((__tmp254865
         (let ((__obj254862
                (##structure gx#top-context::t '#f '#f '#f '#f '#f)))
           (let () (##fast-call gx#top-context:::init!__0 __obj254862))
           __obj254862)))
    (declare (not safe))
    (gx#current-expander-context __tmp254865))
  (let ()
    (declare (not safe))
    (gx#current-expander-module-import gx#core-import-module))
  (let ()
    (declare (not safe))
    (gx#current-expander-module-eval gx#core-eval-module))
  (let () (declare (not safe)) (gx#current-expander-compile bootstrap-compile))
  (let () (declare (not safe)) (gx#current-expander-eval ##eval))
  (let ((__tmp254866
         (let ((__obj254863
                (##structure
                 gx#prelude-context::t
                 '#f
                 '#f
                 '#f
                 '#f
                 '#f
                 '#f
                 '#f
                 '#f)))
           (let () (##fast-call gx#prelude-context:::init!__0 __obj254863 '#f))
           __obj254863)))
    (##fast-call gx#core-bind-root-syntax!__% ':<root> __tmp254866 '#t))
  (define __load-expander-promise
    (let ((__tmp254867 (lambda () (__load-gxi))))
      (##fast-call make-atomic-promise __tmp254867)))
  (define gerbil-load-expander!
    (lambda ()
      (if __runtime-initialized
          '#!void
          (let ()
            (declare (not safe))
            (error '"runtime has not been initialized")))
      (force __load-expander-promise)))
  (define __load-gxi
    (lambda ()
      (letrec* ((_%+readtable+254838%_ __*readtable*))
        (let* ((_%core254842%_
                (let () (##fast-call gx#import-module__0 ':gerbil/core)))
               (_%pre254844%_
                (let ((__obj254864
                       (##structure
                        gx#prelude-context::t
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f)))
                  (let ()
                    (##fast-call
                     gx#prelude-context:::init!__0
                     __obj254864
                     _%core254842%_))
                  __obj254864)))
          (let ()
            (declare (not safe))
            (gx#current-expander-module-prelude _%pre254844%_))
          (let ()
            (##fast-call
             gx#core-bind-root-syntax!__%
             ':<core>
             _%pre254844%_
             '#t))
          (let () (##fast-call gx#eval-syntax__0 '(import :gerbil/core))))
        (let ((__tmp254868
               (lambda (_%src254849%_)
                 (##eval (cons '__noexpand: _%src254849%_)))))
          (declare (not safe))
          (gx#current-expander-eval __tmp254868))
        (##expand-source-set! __expand-source)
        (##macro-descr-set! __macro-descr)
        (##main-readtable-set! __*readtable*)
        (for-each
         (lambda (_%port254851%_)
           (input-port-readtable-set! _%port254851%_ _%+readtable+254838%_))
         (list ##stdin-port ##console-port))
        (for-each
         (lambda (_%port254853%_)
           (output-port-readtable-set!
            _%port254853%_
            (readtable-sharing-allowed?-set
             (output-port-readtable _%port254853%_)
             '#t)))
         (list ##stdout-port ##console-port)))))
  (define __expand-source
    (lambda (_%src254819%_)
      (letrec ((_%expand254821%_
                (lambda (_%src254835%_)
                  ((let () (declare (not safe)) (gx#current-expander-compile))
                   (let ((__tmp254869 (__source->syntax _%src254835%_)))
                     (##fast-call gx#core-expand__0 __tmp254869)))))
               (_%no-expand254822%_
                (lambda (_%src254828%_)
                  (if (let () (declare (not safe)) (__scheme-source))
                      _%src254828%_
                      (if (##source? _%src254828%_)
                          (let ((_%code254832%_ (##source-code _%src254828%_)))
                            (if (pair? _%code254832%_)
                                (if (eq? '__noexpand: (##car _%code254832%_))
                                    (##cdr _%code254832%_)
                                    '#f)
                                '#f))
                          '#f)))))
        (let ((_%$e254824%_
               (let ()
                 (declare (not safe))
                 (_%no-expand254822%_ _%src254819%_))))
          (if _%$e254824%_
              _%$e254824%_
              (let ()
                (declare (not safe))
                (_%expand254821%_ _%src254819%_)))))))
  (define __macro-descr
    (lambda (_%src254805%_ _%def-syntax?254806%_)
      (letrec ((_%fail!254808%_
                (lambda ()
                  (##raise-expression-parsing-exception
                   'ill-formed-macro-transformer
                   _%src254805%_)))
               (_%make-descr254809%_
                (lambda (_%size254813%_)
                  (let ((_%expander254816%_
                         (let ((__tmp254870
                                (lambda ()
                                  (##eval-top
                                   _%src254805%_
                                   ##interaction-cte))))
                           (##fast-call
                            call-with-parameters__1
                            __tmp254870
                            __scheme-source
                            'macro))))
                    (if (procedure? _%expander254816%_)
                        (##make-macro-descr
                         _%def-syntax?254806%_
                         _%size254813%_
                         _%expander254816%_
                         _%src254805%_)
                        (let () (declare (not safe)) (_%fail!254808%_)))))))
        (if _%def-syntax?254806%_
            (let () (declare (not safe)) (_%make-descr254809%_ '-1))
            (let ((_%code254811%_ (##source-code _%src254805%_)))
              (if (and (##pair? _%code254811%_)
                       (##memq (##source-code
                                (##sourcify
                                 (##car _%code254811%_)
                                 _%src254805%_))
                               '(##lambda lambda)))
                  (begin
                    (##shape _%src254805%_ _%src254805%_ '-3)
                    (let ((__tmp254871
                           (##form-size
                            (##sourcify
                             (##cadr _%code254811%_)
                             _%src254805%_))))
                      (declare (not safe))
                      (_%make-descr254809%_ __tmp254871)))
                  (let () (declare (not safe)) (_%fail!254808%_))))))))
  (define __source->syntax
    (lambda (_%src254794%_)
      (let _%recur254796%_ ((_%e254798%_ _%src254794%_))
        (if (##source? _%e254798%_)
            (##structure
             AST::t
             (let ((__tmp254872 (##source-code _%e254798%_)))
               (declare (not safe))
               (_%recur254796%_ __tmp254872))
             (##source-locat _%e254798%_))
            (if (pair? _%e254798%_)
                (cons (let ((__tmp254873 (##car _%e254798%_)))
                        (declare (not safe))
                        (_%recur254796%_ __tmp254873))
                      (let ((__tmp254874 (##cdr _%e254798%_)))
                        (declare (not safe))
                        (_%recur254796%_ __tmp254874)))
                (if (vector? _%e254798%_)
                    (vector-map _%recur254796%_ _%e254798%_)
                    (if (box? _%e254798%_)
                        (box (let ((__tmp254875 (unbox _%e254798%_)))
                               (declare (not safe))
                               (_%recur254796%_ __tmp254875)))
                        _%e254798%_)))))))
  (define __modstate (let () (declare (not safe)) (make-hash-table-eq)))
  (define __modstate-mx (make-mutex 'import))
  (define __modstate-cv (make-condition-variable 'import))
  (define __eval-import
    (lambda (_%in254562%_)
      (letrec ((_%import1254564%_
                (lambda (_%in254779%_ _%phi254780%_)
                  (if (##structure-direct-instance-of?
                       _%in254779%_
                       'gx#module-import::t)
                      (let ((_%iphi254783%_
                             (fx+ _%phi254780%_
                                  (##unchecked-structure-ref
                                   _%in254779%_
                                   '3
                                   '#f
                                   '#f))))
                        (if (##fxzero? _%iphi254783%_)
                            (let ((__tmp254876
                                   (##direct-structure-ref
                                    (##unchecked-structure-ref
                                     _%in254779%_
                                     '1
                                     '#f
                                     '#f)
                                    '1
                                    gx#module-export::t
                                    '#f)))
                              (declare (not safe))
                              (_%eval1254565%_ __tmp254876))
                            '#!void))
                      (if (##structure-instance-of?
                           _%in254779%_
                           'gx#module-context::t)
                          (if (fxzero? _%phi254780%_)
                              (let ()
                                (declare (not safe))
                                (_%eval1254565%_ _%in254779%_))
                              '#!void)
                          (if (##structure-direct-instance-of?
                               _%in254779%_
                               'gx#import-set::t)
                              (let ((_%iphi254787%_
                                     (fx+ _%phi254780%_
                                          (##unchecked-structure-ref
                                           _%in254779%_
                                           '2
                                           '#f
                                           '#f))))
                                (if (##fxzero? _%iphi254787%_)
                                    (let ((__tmp254877
                                           (##unchecked-structure-ref
                                            _%in254779%_
                                            '1
                                            '#f
                                            '#f)))
                                      (declare (not safe))
                                      (_%eval1254565%_ __tmp254877))
                                    (if (##fxpositive? _%iphi254787%_)
                                        (for-each
                                         (lambda (_%in254791%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%import1254564%_
                                              _%in254791%_
                                              _%iphi254787%_)))
                                         (##structure-ref
                                          (##unchecked-structure-ref
                                           _%in254779%_
                                           '1
                                           '#f
                                           '#f)
                                          '8
                                          gx#module-context::t
                                          '#f))
                                        '#!void)))
                              (let ()
                                (declare (not safe))
                                (error '"Unexpected import" _%in254779%_)))))))
               (_%eval1254565%_
                (lambda (_%ctx254569%_)
                  (mutex-lock! __modstate-mx)
                  (let ((_%$e254605%_
                         (let* ((_%h254579%_ __modstate)
                                (_%key254582%_ _%ctx254569%_)
                                (_%key254603%_
                                 (let ((_%owner254595%_ _%h254579%_)
                                       (_%candidate254597%_ _%key254582%_))
                                   _%candidate254597%_)))
                           (##fast-call
                            __hash-get
                            _%h254579%_
                            _%key254603%_))))
                    (if _%$e254605%_
                        (let* ((_%state254609%_ _%$e254605%_)
                               (_%$e254612%_ (car _%state254609%_)))
                          (if (eq? 'forcing _%$e254612%_)
                              (begin
                                (mutex-unlock! __modstate-mx __modstate-cv)
                                (let ()
                                  (declare (not safe))
                                  (_%eval1254565%_ _%ctx254569%_)))
                              (if (eq? 'ready _%$e254612%_)
                                  (begin
                                    (mutex-unlock! __modstate-mx)
                                    (cadr _%state254609%_))
                                  (if (eq? 'error _%$e254612%_)
                                      (begin
                                        (mutex-unlock! __modstate-mx)
                                        (let ((__tmp254878
                                               (cadr _%state254609%_)))
                                          (##fast-call raise __tmp254878)))
                                      (begin
                                        (mutex-unlock! __modstate-mx)
                                        (let ()
                                          (declare (not safe))
                                          (error '"internal error; unexpected module state"
                                                 _%state254609%_)))))))
                        (let ()
                          (let* ((_%h254622%_ __modstate)
                                 (_%key254625%_ _%ctx254569%_)
                                 (_%value254628%_ '(forcing))
                                 (_%key254650%_
                                  (let ((_%owner254642%_ _%h254622%_)
                                        (_%candidate254644%_ _%key254625%_))
                                    _%candidate254644%_))
                                 (_%value254660%_
                                  (let ((_%owner254652%_ _%h254622%_)
                                        (_%candidate254654%_ _%value254628%_))
                                    _%candidate254654%_)))
                            (##fast-call
                             __hash-put!
                             _%h254622%_
                             _%key254650%_
                             _%value254660%_))
                          (mutex-unlock! __modstate-mx)
                          (let* ((_%handler254718%_
                                  (lambda (_%exn254667%_)
                                    (mutex-lock! __modstate-mx)
                                    (let* ((_%h254678%_ __modstate)
                                           (_%key254681%_ _%ctx254569%_)
                                           (_%value254684%_
                                            (list 'error _%exn254667%_))
                                           (_%key254706%_
                                            (let ((_%owner254698%_ _%h254678%_)
                                                  (_%candidate254700%_
                                                   _%key254681%_))
                                              _%candidate254700%_))
                                           (_%value254716%_
                                            (let ((_%owner254708%_ _%h254678%_)
                                                  (_%candidate254710%_
                                                   _%value254684%_))
                                              _%candidate254710%_)))
                                      (##fast-call
                                       __hash-put!
                                       _%h254678%_
                                       _%key254706%_
                                       _%value254716%_))
                                    (condition-variable-broadcast!
                                     __modstate-cv)
                                    (mutex-unlock! __modstate-mx)
                                    (let ()
                                      (##fast-call raise _%exn254667%_))))
                                 (_%thunk254772%_
                                  (lambda ()
                                    (let ((_%result254722%_
                                           (let ()
                                             (##fast-call
                                              gx#core-eval-module
                                              _%ctx254569%_))))
                                      (mutex-lock! __modstate-mx)
                                      (let* ((_%h254732%_ __modstate)
                                             (_%key254735%_ _%ctx254569%_)
                                             (_%value254738%_
                                              (list 'ready _%result254722%_))
                                             (_%key254760%_
                                              (let ((_%owner254752%_
                                                     _%h254732%_)
                                                    (_%candidate254754%_
                                                     _%key254735%_))
                                                _%candidate254754%_))
                                             (_%value254770%_
                                              (let ((_%owner254762%_
                                                     _%h254732%_)
                                                    (_%candidate254764%_
                                                     _%value254738%_))
                                                _%candidate254764%_)))
                                        (##fast-call
                                         __hash-put!
                                         _%h254732%_
                                         _%key254760%_
                                         _%value254770%_))
                                      (condition-variable-broadcast!
                                       __modstate-cv)
                                      (mutex-unlock! __modstate-mx)
                                      _%result254722%_))))
                            (##fast-call
                             __with-catch
                             _%handler254718%_
                             _%thunk254772%_))))))))
        (if (pair? _%in254562%_)
            (for-each
             (lambda (_%in254567%_)
               (let ()
                 (declare (not safe))
                 (_%import1254564%_ _%in254567%_ '0)))
             _%in254562%_)
            (let ()
              (declare (not safe))
              (_%import1254564%_ _%in254562%_ '0)))))))
