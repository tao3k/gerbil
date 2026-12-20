(declare (block) (standard-bindings) (extended-bindings))
(begin
  (let ((__tmp254081
         (let ((__obj254078
                (##structure gx#top-context::t '#f '#f '#f '#f '#f)))
           (let () (##fast-call gx#top-context:::init!__0 __obj254078))
           __obj254078)))
    (declare (not safe))
    (gx#current-expander-context __tmp254081))
  (let ()
    (declare (not safe))
    (gx#current-expander-module-import gx#core-import-module))
  (let ()
    (declare (not safe))
    (gx#current-expander-module-eval gx#core-eval-module))
  (let () (declare (not safe)) (gx#current-expander-compile bootstrap-compile))
  (let () (declare (not safe)) (gx#current-expander-eval ##eval))
  (let ((__tmp254082
         (let ((__obj254079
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
           (let () (##fast-call gx#prelude-context:::init!__0 __obj254079 '#f))
           __obj254079)))
    (##fast-call gx#core-bind-root-syntax!__% ':<root> __tmp254082 '#t))
  (define __expander-loaded '#f)
  (define gerbil-load-expander!
    (lambda ()
      (if __runtime-initialized
          '#!void
          (let ()
            (declare (not safe))
            (error '"runtime has not been initialized")))
      (if __expander-loaded
          '#!void
          (begin (__load-gxi) (set! __expander-loaded '#t)))))
  (define __load-gxi
    (lambda ()
      (letrec* ((_%+readtable+254055%_ __*readtable*))
        (let* ((_%core254059%_
                (let () (##fast-call gx#import-module__0 ':gerbil/core)))
               (_%pre254061%_
                (let ((__obj254080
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
                     __obj254080
                     _%core254059%_))
                  __obj254080)))
          (let ()
            (declare (not safe))
            (gx#current-expander-module-prelude _%pre254061%_))
          (let ()
            (##fast-call
             gx#core-bind-root-syntax!__%
             ':<core>
             _%pre254061%_
             '#t))
          (let () (##fast-call gx#eval-syntax__0 '(import :gerbil/core))))
        (let ((__tmp254083
               (lambda (_%src254066%_)
                 (##eval (cons '__noexpand: _%src254066%_)))))
          (declare (not safe))
          (gx#current-expander-eval __tmp254083))
        (##expand-source-set! __expand-source)
        (##macro-descr-set! __macro-descr)
        (##main-readtable-set! __*readtable*)
        (for-each
         (lambda (_%port254068%_)
           (input-port-readtable-set! _%port254068%_ _%+readtable+254055%_))
         (list ##stdin-port ##console-port))
        (for-each
         (lambda (_%port254070%_)
           (output-port-readtable-set!
            _%port254070%_
            (readtable-sharing-allowed?-set
             (output-port-readtable _%port254070%_)
             '#t)))
         (list ##stdout-port ##console-port)))))
  (define __expand-source
    (lambda (_%src254036%_)
      (letrec ((_%expand254038%_
                (lambda (_%src254052%_)
                  ((let () (declare (not safe)) (gx#current-expander-compile))
                   (let ((__tmp254084 (__source->syntax _%src254052%_)))
                     (##fast-call gx#core-expand__0 __tmp254084)))))
               (_%no-expand254039%_
                (lambda (_%src254045%_)
                  (if (let () (declare (not safe)) (__scheme-source))
                      _%src254045%_
                      (if (##source? _%src254045%_)
                          (let ((_%code254049%_ (##source-code _%src254045%_)))
                            (if (pair? _%code254049%_)
                                (if (eq? '__noexpand: (##car _%code254049%_))
                                    (##cdr _%code254049%_)
                                    '#f)
                                '#f))
                          '#f)))))
        (let ((_%$e254041%_
               (let ()
                 (declare (not safe))
                 (_%no-expand254039%_ _%src254036%_))))
          (if _%$e254041%_
              _%$e254041%_
              (let ()
                (declare (not safe))
                (_%expand254038%_ _%src254036%_)))))))
  (define __macro-descr
    (lambda (_%src254022%_ _%def-syntax?254023%_)
      (letrec ((_%fail!254025%_
                (lambda ()
                  (##raise-expression-parsing-exception
                   'ill-formed-macro-transformer
                   _%src254022%_)))
               (_%make-descr254026%_
                (lambda (_%size254030%_)
                  (let ((_%expander254033%_
                         (let ((__tmp254085
                                (lambda ()
                                  (##eval-top
                                   _%src254022%_
                                   ##interaction-cte))))
                           (##fast-call
                            call-with-parameters__1
                            __tmp254085
                            __scheme-source
                            'macro))))
                    (if (procedure? _%expander254033%_)
                        (##make-macro-descr
                         _%def-syntax?254023%_
                         _%size254030%_
                         _%expander254033%_
                         _%src254022%_)
                        (let () (declare (not safe)) (_%fail!254025%_)))))))
        (if _%def-syntax?254023%_
            (let () (declare (not safe)) (_%make-descr254026%_ '-1))
            (let ((_%code254028%_ (##source-code _%src254022%_)))
              (if (and (##pair? _%code254028%_)
                       (##memq (##source-code
                                (##sourcify
                                 (##car _%code254028%_)
                                 _%src254022%_))
                               '(##lambda lambda)))
                  (begin
                    (##shape _%src254022%_ _%src254022%_ '-3)
                    (let ((__tmp254086
                           (##form-size
                            (##sourcify
                             (##cadr _%code254028%_)
                             _%src254022%_))))
                      (declare (not safe))
                      (_%make-descr254026%_ __tmp254086)))
                  (let () (declare (not safe)) (_%fail!254025%_))))))))
  (define __source->syntax
    (lambda (_%src254011%_)
      (let _%recur254013%_ ((_%e254015%_ _%src254011%_))
        (if (##source? _%e254015%_)
            (##structure
             AST::t
             (let ((__tmp254087 (##source-code _%e254015%_)))
               (declare (not safe))
               (_%recur254013%_ __tmp254087))
             (##source-locat _%e254015%_))
            (if (pair? _%e254015%_)
                (cons (let ((__tmp254088 (##car _%e254015%_)))
                        (declare (not safe))
                        (_%recur254013%_ __tmp254088))
                      (let ((__tmp254089 (##cdr _%e254015%_)))
                        (declare (not safe))
                        (_%recur254013%_ __tmp254089)))
                (if (vector? _%e254015%_)
                    (vector-map _%recur254013%_ _%e254015%_)
                    (if (box? _%e254015%_)
                        (box (let ((__tmp254090 (unbox _%e254015%_)))
                               (declare (not safe))
                               (_%recur254013%_ __tmp254090)))
                        _%e254015%_)))))))
  (define __modstate (let () (declare (not safe)) (make-hash-table-eq)))
  (define __modstate-mx (make-mutex 'import))
  (define __modstate-cv (make-condition-variable 'import))
  (define __eval-import
    (lambda (_%in253779%_)
      (letrec ((_%import1253781%_
                (lambda (_%in253996%_ _%phi253997%_)
                  (if (##structure-direct-instance-of?
                       _%in253996%_
                       'gx#module-import::t)
                      (let ((_%iphi254000%_
                             (fx+ _%phi253997%_
                                  (##unchecked-structure-ref
                                   _%in253996%_
                                   '3
                                   '#f
                                   '#f))))
                        (if (##fxzero? _%iphi254000%_)
                            (let ((__tmp254091
                                   (##direct-structure-ref
                                    (##unchecked-structure-ref
                                     _%in253996%_
                                     '1
                                     '#f
                                     '#f)
                                    '1
                                    gx#module-export::t
                                    '#f)))
                              (declare (not safe))
                              (_%eval1253782%_ __tmp254091))
                            '#!void))
                      (if (##structure-instance-of?
                           _%in253996%_
                           'gx#module-context::t)
                          (if (fxzero? _%phi253997%_)
                              (let ()
                                (declare (not safe))
                                (_%eval1253782%_ _%in253996%_))
                              '#!void)
                          (if (##structure-direct-instance-of?
                               _%in253996%_
                               'gx#import-set::t)
                              (let ((_%iphi254004%_
                                     (fx+ _%phi253997%_
                                          (##unchecked-structure-ref
                                           _%in253996%_
                                           '2
                                           '#f
                                           '#f))))
                                (if (##fxzero? _%iphi254004%_)
                                    (let ((__tmp254092
                                           (##unchecked-structure-ref
                                            _%in253996%_
                                            '1
                                            '#f
                                            '#f)))
                                      (declare (not safe))
                                      (_%eval1253782%_ __tmp254092))
                                    (if (##fxpositive? _%iphi254004%_)
                                        (for-each
                                         (lambda (_%in254008%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%import1253781%_
                                              _%in254008%_
                                              _%iphi254004%_)))
                                         (##structure-ref
                                          (##unchecked-structure-ref
                                           _%in253996%_
                                           '1
                                           '#f
                                           '#f)
                                          '8
                                          gx#module-context::t
                                          '#f))
                                        '#!void)))
                              (let ()
                                (declare (not safe))
                                (error '"Unexpected import" _%in253996%_)))))))
               (_%eval1253782%_
                (lambda (_%ctx253786%_)
                  (mutex-lock! __modstate-mx)
                  (let ((_%$e253822%_
                         (let* ((_%h253796%_ __modstate)
                                (_%key253799%_ _%ctx253786%_)
                                (_%key253820%_
                                 (let ((_%owner253812%_ _%h253796%_)
                                       (_%candidate253814%_ _%key253799%_))
                                   _%candidate253814%_)))
                           (##fast-call
                            __hash-get
                            _%h253796%_
                            _%key253820%_))))
                    (if _%$e253822%_
                        (let* ((_%state253826%_ _%$e253822%_)
                               (_%$e253829%_ (car _%state253826%_)))
                          (if (eq? 'forcing _%$e253829%_)
                              (begin
                                (mutex-unlock! __modstate-mx __modstate-cv)
                                (let ()
                                  (declare (not safe))
                                  (_%eval1253782%_ _%ctx253786%_)))
                              (if (eq? 'ready _%$e253829%_)
                                  (begin
                                    (mutex-unlock! __modstate-mx)
                                    (cadr _%state253826%_))
                                  (if (eq? 'error _%$e253829%_)
                                      (begin
                                        (mutex-unlock! __modstate-mx)
                                        (let ((__tmp254093
                                               (cadr _%state253826%_)))
                                          (##fast-call raise __tmp254093)))
                                      (begin
                                        (mutex-unlock! __modstate-mx)
                                        (let ()
                                          (declare (not safe))
                                          (error '"internal error; unexpected module state"
                                                 _%state253826%_)))))))
                        (let ()
                          (let* ((_%h253839%_ __modstate)
                                 (_%key253842%_ _%ctx253786%_)
                                 (_%value253845%_ '(forcing))
                                 (_%key253867%_
                                  (let ((_%owner253859%_ _%h253839%_)
                                        (_%candidate253861%_ _%key253842%_))
                                    _%candidate253861%_))
                                 (_%value253877%_
                                  (let ((_%owner253869%_ _%h253839%_)
                                        (_%candidate253871%_ _%value253845%_))
                                    _%candidate253871%_)))
                            (##fast-call
                             __hash-put!
                             _%h253839%_
                             _%key253867%_
                             _%value253877%_))
                          (mutex-unlock! __modstate-mx)
                          (let* ((_%handler253935%_
                                  (lambda (_%exn253884%_)
                                    (mutex-lock! __modstate-mx)
                                    (let* ((_%h253895%_ __modstate)
                                           (_%key253898%_ _%ctx253786%_)
                                           (_%value253901%_
                                            (list 'error _%exn253884%_))
                                           (_%key253923%_
                                            (let ((_%owner253915%_ _%h253895%_)
                                                  (_%candidate253917%_
                                                   _%key253898%_))
                                              _%candidate253917%_))
                                           (_%value253933%_
                                            (let ((_%owner253925%_ _%h253895%_)
                                                  (_%candidate253927%_
                                                   _%value253901%_))
                                              _%candidate253927%_)))
                                      (##fast-call
                                       __hash-put!
                                       _%h253895%_
                                       _%key253923%_
                                       _%value253933%_))
                                    (condition-variable-broadcast!
                                     __modstate-cv)
                                    (mutex-unlock! __modstate-mx)
                                    (let ()
                                      (##fast-call raise _%exn253884%_))))
                                 (_%thunk253989%_
                                  (lambda ()
                                    (let ((_%result253939%_
                                           (let ()
                                             (##fast-call
                                              gx#core-eval-module
                                              _%ctx253786%_))))
                                      (mutex-lock! __modstate-mx)
                                      (let* ((_%h253949%_ __modstate)
                                             (_%key253952%_ _%ctx253786%_)
                                             (_%value253955%_
                                              (list 'ready _%result253939%_))
                                             (_%key253977%_
                                              (let ((_%owner253969%_
                                                     _%h253949%_)
                                                    (_%candidate253971%_
                                                     _%key253952%_))
                                                _%candidate253971%_))
                                             (_%value253987%_
                                              (let ((_%owner253979%_
                                                     _%h253949%_)
                                                    (_%candidate253981%_
                                                     _%value253955%_))
                                                _%candidate253981%_)))
                                        (##fast-call
                                         __hash-put!
                                         _%h253949%_
                                         _%key253977%_
                                         _%value253987%_))
                                      (condition-variable-broadcast!
                                       __modstate-cv)
                                      (mutex-unlock! __modstate-mx)
                                      _%result253939%_))))
                            (##fast-call
                             __with-catch
                             _%handler253935%_
                             _%thunk253989%_))))))))
        (if (pair? _%in253779%_)
            (for-each
             (lambda (_%in253784%_)
               (let ()
                 (declare (not safe))
                 (_%import1253781%_ _%in253784%_ '0)))
             _%in253779%_)
            (let ()
              (declare (not safe))
              (_%import1253781%_ _%in253779%_ '0)))))))
