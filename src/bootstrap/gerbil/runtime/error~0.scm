(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define Exception::t
    (let ((__tmp202636 (list)))
      (##fast-call
       make-class-type
       'Exception::t
       'Exception
       __tmp202636
       '()
       '()
       '#f)))
  (define Exception?
    (let () (##fast-call __make-class-predicate Exception::t)))
  (define make-Exception
    (lambda _%$args202562%_
      (##apply make-instance Exception::t _%$args202562%_)))
  (define StackTrace::t
    (let ((__tmp202637 (list)))
      (##fast-call
       make-class-type
       'StackTrace::t
       'StackTrace
       __tmp202637
       '(continuation)
       '((transparent: . #t))
       '#f)))
  (define StackTrace?
    (let () (##fast-call __make-class-predicate StackTrace::t)))
  (define make-StackTrace
    (lambda _%$args202559%_
      (##apply make-instance StackTrace::t _%$args202559%_)))
  (define StackTrace-continuation
    (let ()
      (##fast-call __make-class-slot-accessor StackTrace::t 'continuation)))
  (define StackTrace-continuation-set!
    (let ()
      (##fast-call __make-class-slot-mutator StackTrace::t 'continuation)))
  (define &StackTrace-continuation
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       StackTrace::t
       'continuation)))
  (define &StackTrace-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       StackTrace::t
       'continuation)))
  (define Error::t
    (let ((__tmp202638 (list StackTrace::t Exception::t)))
      (##fast-call
       make-class-type
       'Error::t
       'Error
       __tmp202638
       '(message irritants where)
       '((transparent: . #t))
       ':init!)))
  (define Error? (let () (##fast-call __make-class-predicate Error::t)))
  (define make-Error
    (lambda _%$args202556%_ (##apply make-instance Error::t _%$args202556%_)))
  (define Error-message
    (let () (##fast-call __make-class-slot-accessor Error::t 'message)))
  (define Error-irritants
    (let () (##fast-call __make-class-slot-accessor Error::t 'irritants)))
  (define Error-where
    (let () (##fast-call __make-class-slot-accessor Error::t 'where)))
  (define Error-continuation
    (let () (##fast-call __make-class-slot-accessor Error::t 'continuation)))
  (define Error-message-set!
    (let () (##fast-call __make-class-slot-mutator Error::t 'message)))
  (define Error-irritants-set!
    (let () (##fast-call __make-class-slot-mutator Error::t 'irritants)))
  (define Error-where-set!
    (let () (##fast-call __make-class-slot-mutator Error::t 'where)))
  (define Error-continuation-set!
    (let () (##fast-call __make-class-slot-mutator Error::t 'continuation)))
  (define &Error-message
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor Error::t 'message)))
  (define &Error-irritants
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor Error::t 'irritants)))
  (define &Error-where
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor Error::t 'where)))
  (define &Error-continuation
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       Error::t
       'continuation)))
  (define &Error-message-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator Error::t 'message)))
  (define &Error-irritants-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator Error::t 'irritants)))
  (define &Error-where-set!
    (let () (##fast-call __make-class-slot-unchecked-mutator Error::t 'where)))
  (define &Error-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       Error::t
       'continuation)))
  (define ContractViolation::t
    (let ((__tmp202639 (list Error::t)))
      (##fast-call
       make-class-type
       'ContractViolation::t
       'ContractViolation
       __tmp202639
       '()
       '()
       ':init!)))
  (define ContractViolation?
    (let () (##fast-call __make-class-predicate ContractViolation::t)))
  (define make-ContractViolation
    (lambda _%$args202553%_
      (##apply make-instance ContractViolation::t _%$args202553%_)))
  (define ContractViolation-continuation
    (let ()
      (##fast-call
       __make-class-slot-accessor
       ContractViolation::t
       'continuation)))
  (define ContractViolation-message
    (let ()
      (##fast-call __make-class-slot-accessor ContractViolation::t 'message)))
  (define ContractViolation-irritants
    (let ()
      (##fast-call
       __make-class-slot-accessor
       ContractViolation::t
       'irritants)))
  (define ContractViolation-where
    (let ()
      (##fast-call __make-class-slot-accessor ContractViolation::t 'where)))
  (define ContractViolation-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       ContractViolation::t
       'continuation)))
  (define ContractViolation-message-set!
    (let ()
      (##fast-call __make-class-slot-mutator ContractViolation::t 'message)))
  (define ContractViolation-irritants-set!
    (let ()
      (##fast-call __make-class-slot-mutator ContractViolation::t 'irritants)))
  (define ContractViolation-where-set!
    (let ()
      (##fast-call __make-class-slot-mutator ContractViolation::t 'where)))
  (define &ContractViolation-continuation
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       ContractViolation::t
       'continuation)))
  (define &ContractViolation-message
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       ContractViolation::t
       'message)))
  (define &ContractViolation-irritants
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       ContractViolation::t
       'irritants)))
  (define &ContractViolation-where
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       ContractViolation::t
       'where)))
  (define &ContractViolation-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       ContractViolation::t
       'continuation)))
  (define &ContractViolation-message-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       ContractViolation::t
       'message)))
  (define &ContractViolation-irritants-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       ContractViolation::t
       'irritants)))
  (define &ContractViolation-where-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       ContractViolation::t
       'where)))
  (define RuntimeException::t
    (let ((__tmp202640 (list StackTrace::t Exception::t)))
      (##fast-call
       make-class-type
       'RuntimeException::t
       'RuntimeException
       __tmp202640
       '(exception)
       '((transparent: . #t))
       '#f)))
  (define RuntimeException?
    (let () (##fast-call __make-class-predicate RuntimeException::t)))
  (define make-RuntimeException
    (lambda _%$args202550%_
      (##apply make-instance RuntimeException::t _%$args202550%_)))
  (define RuntimeException-exception
    (let ()
      (##fast-call __make-class-slot-accessor RuntimeException::t 'exception)))
  (define RuntimeException-continuation
    (let ()
      (##fast-call
       __make-class-slot-accessor
       RuntimeException::t
       'continuation)))
  (define RuntimeException-exception-set!
    (let ()
      (##fast-call __make-class-slot-mutator RuntimeException::t 'exception)))
  (define RuntimeException-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       RuntimeException::t
       'continuation)))
  (define &RuntimeException-exception
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       RuntimeException::t
       'exception)))
  (define &RuntimeException-continuation
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       RuntimeException::t
       'continuation)))
  (define &RuntimeException-exception-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       RuntimeException::t
       'exception)))
  (define &RuntimeException-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       RuntimeException::t
       'continuation)))
  (define gerbil-exception-handler-hook
    (lambda (_%exn202545%_ _%continue202546%_)
      (let ((_%exn202548%_ (wrap-runtime-exception _%exn202545%_)))
        (##repl-exception-handler-hook _%exn202548%_ _%continue202546%_))))
  (##primordial-exception-handler-hook-set! gerbil-exception-handler-hook)
  (define raise
    (lambda (_%exn202541%_)
      (if (let () (##fast-call class-instance? StackTrace::t _%exn202541%_))
          (if (let ()
                (##fast-call unchecked-slot-ref _%exn202541%_ 'continuation))
              '#!void
              (##continuation-capture
               (lambda (_%cont202543%_)
                 (let ()
                   (##fast-call
                    unchecked-slot-set!
                    _%exn202541%_
                    'continuation
                    _%cont202543%_)))))
          '#!void)
      (##raise _%exn202541%_)
      (##thread-end-with-uncaught-exception! _%exn202541%_)
      '#!void))
  (define raise-continuable
    (lambda (_%exn202537%_)
      (if (let () (##fast-call class-instance? StackTrace::t _%exn202537%_))
          (if (let ()
                (##fast-call unchecked-slot-ref _%exn202537%_ 'continuation))
              '#!void
              (##continuation-capture
               (lambda (_%cont202539%_)
                 (let ()
                   (##fast-call
                    unchecked-slot-set!
                    _%exn202537%_
                    'continuation
                    _%cont202539%_)))))
          '#!void)
      (##raise _%exn202537%_)))
  (define error
    (lambda (_%message202534%_ . _%irritants202535%_)
      (raise (let ((__obj202623 (##structure Error::t '#f '#f '#f '#f)))
               (Error:::init!
                __obj202623
                _%message202534%_
                'irritants:
                _%irritants202535%_)
               __obj202623))))
  (define __raise-contract-violation-error__%
    (lambda (_%@@keywords202509%_
             _%$%ctx202504202510%_
             _%$%contract-expr202505202511%_
             _%$%value202506202512%_
             _%message202513%_)
      (let* ((_%ctx202515%_
              (if (eq? _%$%ctx202504202510%_ absent-value)
                  '#f
                  _%$%ctx202504202510%_))
             (_%contract-expr202517%_
              (if (eq? _%$%contract-expr202505202511%_ absent-value)
                  '#f
                  _%$%contract-expr202505202511%_))
             (_%value202519%_
              (if (eq? _%$%value202506202512%_ absent-value)
                  '#f
                  _%$%value202506202512%_)))
        (raise (let ((__obj202624
                      (##structure ContractViolation::t '#f '#f '#f '#f)))
                 (ContractViolation:::init!
                  __obj202624
                  _%message202513%_
                  'where:
                  _%ctx202515%_
                  'irritants:
                  (cons 'contract:
                        (cons _%contract-expr202517%_
                              (cons 'value: (cons _%value202519%_ '())))))
                 __obj202624)))))
  (define __raise-contract-violation-error__@
    (letrec ((_g202644_
              (lambda (_g202645_
                       #!optional
                       (_g202647_ '#!missing-argument)
                       #!rest
                       _g202646_)
                (if (##vector? _g202645_)
                    (let _g202648_ ((_g202650_ _g202647_) (_g202651_ #f))
                      (cond ((##not (##pair? _g202650_))
                             (##apply __raise-contract-violation-error__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g202647_))
                            ((##keyword? (##car _g202650_))
                             (let _g202649_ ((_g202650_ _g202650_)
                                             (_g202641_ absent-value)
                                             (_g202642_ absent-value)
                                             (_g202643_ absent-value))
                               (if (##pair? _g202650_)
                                   (let ((_g202652_ (##car _g202650_))
                                         (_g202653_ (##cdr _g202650_)))
                                     (cond ((##not (##pair? _g202653_))
                                            (##apply keyword-dispatch
                                                     _g202645_
                                                     _g202644_
                                                     _g202647_))
                                           ((and (##eq? _g202652_ 'context:)
                                                 (##eq? _g202641_
                                                        absent-value))
                                            (_g202649_
                                             (##cdr _g202653_)
                                             (##car _g202653_)
                                             _g202642_
                                             _g202643_))
                                           ((and (##eq? _g202652_ 'contract:)
                                                 (##eq? _g202642_
                                                        absent-value))
                                            (_g202649_
                                             (##cdr _g202653_)
                                             _g202641_
                                             (##car _g202653_)
                                             _g202643_))
                                           ((and (##eq? _g202652_ 'value:)
                                                 (##eq? _g202643_
                                                        absent-value))
                                            (_g202649_
                                             (##cdr _g202653_)
                                             _g202641_
                                             _g202642_
                                             (##car _g202653_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g202645_
                                                     _g202644_
                                                     _g202647_))))
                                   (if _g202651_
                                       (begin
                                         (##set-cdr! _g202651_ '())
                                         (##apply __raise-contract-violation-error__%
                                                  #f
                                                  _g202641_
                                                  _g202642_
                                                  _g202643_
                                                  _g202647_))
                                       (__raise-contract-violation-error__%
                                        #f
                                        _g202641_
                                        _g202642_
                                        _g202643_)))))
                            ((or (##eq? (##car _g202650_) '#!key)
                                 (##eq? (##car _g202650_) '#!rest))
                             (##apply keyword-dispatch
                                      _g202645_
                                      _g202644_
                                      _g202647_))
                            (else (_g202648_ (##cdr _g202650_) _g202650_))))
                    (##apply __raise-contract-violation-error__%
                             _g202645_
                             (symbolic-table-ref
                              _g202645_
                              'context:
                              absent-value)
                             (symbolic-table-ref
                              _g202645_
                              'contract:
                              absent-value)
                             (symbolic-table-ref
                              _g202645_
                              'value:
                              absent-value)
                             (if (##eq? _g202647_ '#!missing-argument)
                                 _g202646_
                                 (##cons _g202647_ _g202646_)))))))
      _g202644_))
  (define __raise-contract-violation-error
    (lambda _%$%args202507202531%_
      (__raise-contract-violation-error__@
       '#(context: #f value: contract:)
       _%$%args202507202531%_)))
  (set! raise-contract-violation-error
        (let ((_%val202500%_ __raise-contract-violation-error)) _%val202500%_))
  (define contract-violation-error? ContractViolation?)
  (define __with-exception-handler
    (lambda (_%handler202470%_ _%thunk202471%_)
      (let* ((_%handler202481%_ _%handler202470%_)
             (_%thunk202486%_ _%thunk202471%_))
        (##with-exception-handler
         (lambda (_%exn202497%_)
           (let ((__tmp202654 (wrap-runtime-exception _%exn202497%_)))
             (declare (not safe))
             (_%handler202481%_ __tmp202654)))
         _%thunk202486%_))))
  (define with-exception-handler
    (lambda (_%handler202437%_ _%thunk202438%_)
      (if (procedure? _%handler202437%_)
          (let ((_%handler202449%_ _%handler202437%_))
            (if (procedure? _%thunk202438%_)
                (let ((_%thunk202456%_ _%thunk202438%_))
                  (declare (not safe))
                  (__with-exception-handler _%handler202449%_ _%thunk202456%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (raise-contract-violation-error
                     '"contract violation"
                     'context:
                     '"\"gerbil/runtime/error.ss\"@72.37-72.42"
                     'contract:
                     'procedure?
                     'value:
                     _%thunk202438%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/error.ss\"@71.37-71.44"
               'contract:
               'procedure?
               'value:
               _%handler202437%_))
            '#!void))))
  (define __with-catch
    (lambda (_%handler202381%_ _%thunk202382%_)
      (let* ((_%handler202392%_ _%handler202381%_)
             (_%thunk202397%_ _%thunk202382%_))
        (##continuation-capture
         (lambda (_%cont202408%_)
           (let* ((_%handler202424%_
                   (lambda (_%exn202418%_)
                     (##continuation-graft
                      _%cont202408%_
                      _%handler202392%_
                      _%exn202418%_)))
                  (_%thunk202427%_ _%thunk202397%_))
             (declare (not safe))
             (__with-exception-handler _%handler202424%_ _%thunk202427%_)))))))
  (define with-catch
    (lambda (_%handler202348%_ _%thunk202349%_)
      (if (procedure? _%handler202348%_)
          (let ((_%handler202360%_ _%handler202348%_))
            (if (procedure? _%thunk202349%_)
                (let ((_%thunk202367%_ _%thunk202349%_))
                  (declare (not safe))
                  (__with-catch _%handler202360%_ _%thunk202367%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (raise-contract-violation-error
                     '"contract violation"
                     'context:
                     '"\"gerbil/runtime/error.ss\"@79.25-79.30"
                     'contract:
                     'procedure?
                     'value:
                     _%thunk202349%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/error.ss\"@78.25-78.32"
               'contract:
               'procedure?
               'value:
               _%handler202348%_))
            '#!void))))
  (define with-exception-catcher with-catch)
  (define wrap-runtime-exception
    (lambda (_%exn202329%_)
      (if (or (heap-overflow-exception? _%exn202329%_)
              (stack-overflow-exception? _%exn202329%_))
          _%exn202329%_
          (if (let () (##fast-call class-instance? Exception::t _%exn202329%_))
              _%exn202329%_
              (if (macro-exception? _%exn202329%_)
                  (let ((_%rte202337%_
                         (let ((__obj202625
                                (##structure RuntimeException::t '#f '#f)))
                           (##unchecked-structure-set!
                            __obj202625
                            _%exn202329%_
                            '2
                            '#f
                            '#f)
                           __obj202625)))
                    (##continuation-capture
                     (lambda (_%cont202342%_)
                       (let ((__tmp202655
                              (##continuation-next _%cont202342%_)))
                         (##fast-call
                          unchecked-slot-set!
                          _%rte202337%_
                          'continuation
                          __tmp202655))))
                    _%rte202337%_)
                  _%exn202329%_)))))
  (define exception? Exception?)
  (define error? Error?)
  (define error-object?
    (lambda (_%obj202324%_)
      (let ((_%$e202326%_
             (let () (##fast-call class-instance? Error::t _%obj202324%_))))
        (if _%$e202326%_ _%$e202326%_ (error-exception? _%obj202324%_)))))
  (define error-message
    (lambda (_%obj202289%_)
      (let ((_%$e202319%_
             (let* ((_%obj202291%_ _%obj202289%_)
                    (_%slot202294%_ 'message)
                    (_%E202297%_ false)
                    (_%slot202304%_
                     (let ((_%val202301%_ _%slot202294%_)) _%val202301%_))
                    (_%E202315%_
                     (let ((_%val202312%_ _%E202297%_)) _%val202312%_)))
               (##fast-call
                __slot-ref__%
                _%obj202291%_
                _%slot202304%_
                _%E202315%_))))
        (if _%$e202319%_
            _%$e202319%_
            (if (error-exception? _%obj202289%_)
                (error-exception-message _%obj202289%_)
                '#f)))))
  (define error-irritants
    (lambda (_%obj202284%_)
      (if (let () (##fast-call class-instance? Error::t _%obj202284%_))
          (let () (##fast-call unchecked-slot-ref _%obj202284%_ 'irritants))
          (if (error-exception? _%obj202284%_)
              (error-exception-parameters _%obj202284%_)
              '#f))))
  (define error-trace
    (lambda (_%obj202282%_)
      (if (let () (##fast-call class-instance? Error::t _%obj202282%_))
          (let () (##fast-call unchecked-slot-ref _%obj202282%_ 'where))
          '#f)))
  (define display-exception__%
    (lambda (_%e202245%_ _%port202246%_)
      (let ((_%$e202266%_
             (let* ((_%obj202248%_ _%e202245%_)
                    (_%id202251%_ 'display-exception)
                    (_%id202258%_
                     (let ((_%val202255%_ _%id202251%_)) _%val202255%_)))
               (##fast-call __method-ref _%obj202248%_ _%id202258%_))))
        (if _%$e202266%_
            (let ((_%f202269%_ _%$e202266%_))
              (declare (not safe))
              (_%f202269%_ _%e202245%_ _%port202246%_))
            (##default-display-exception _%e202245%_ _%port202246%_)))))
  (define display-exception__0
    (lambda (_%e202275%_)
      (let ((_%port202277%_ (current-error-port)))
        (display-exception__% _%e202275%_ _%port202277%_))))
  (define display-exception
    (lambda (_g202656_ #!optional (_g202657_ '#!missing-argument))
      (cond ((##eq? _g202657_ '#!missing-argument)
             (display-exception__0 _g202656_))
            (else (display-exception__% _g202656_ _g202657_)))))
  (##display-exception-hook-set! display-exception)
  (define Error:::init!
    (lambda (_%self202214%_ _%message202215%_ . _%rest202216%_)
      (let* ((_%self202226%_ _%self202214%_)
             (_%message202242%_
              (if (string? _%message202215%_)
                  _%message202215%_
                  (call-with-output-string
                   '""
                   (lambda (_%$%g202237202239%_)
                     (display _%message202215%_ _%$%g202237202239%_))))))
        (let ()
          (##fast-call
           unchecked-slot-set!
           _%self202226%_
           'message
           _%message202242%_))
        (##apply class-instance-init! _%self202226%_ _%rest202216%_))))
  (define Error:::init!::specialize
    (lambda (__klass202572 __method-table202573)
      (let ((__message202574
             (let ((__slot202575
                    (let ()
                      (##fast-call class-slot-offset __klass202572 'message))))
               (if __slot202575
                   __slot202575
                   (error '"Unknown slot" 'message)))))
        (lambda (_%self202214%_ _%message202215%_ . _%rest202216%_)
          (let* ((_%self202226%_ _%self202214%_)
                 (_%message202242%_
                  (if (string? _%message202215%_)
                      _%message202215%_
                      (call-with-output-string
                       '""
                       (lambda (_%$%g202237202239%_)
                         (display _%message202215%_ _%$%g202237202239%_))))))
            (##unchecked-structure-set!
             _%self202226%_
             _%message202242%_
             __message202574
             '#f
             '#f)
            (##apply class-instance-init! _%self202226%_ _%rest202216%_))))))
  (let ()
    (##fast-call bind-specializer! Error:::init! Error:::init!::specialize))
  (let () (##fast-call bind-method!__% Error::t ':init! Error:::init! '#f))
  (define ContractViolation:::init! Error:::init!)
  (let ()
    (##fast-call
     bind-method!__%
     ContractViolation::t
     ':init!
     ContractViolation:::init!
     '#f))
  (define dump-stack-trace? (make-parameter '#f))
  (define Error::display-exception
    (lambda (_%self201914%_ _%port201915%_)
      (let ((_%self201925%_ _%self201914%_))
        (let ((_%tmp-port201937%_ (open-output-string))
              (_%display-error-newline201938%_
               (> (output-port-column _%port201915%_) '0)))
          (fix-port-width! _%tmp-port201937%_)
          (let ((__tmp202658
                 (lambda ()
                   (if _%display-error-newline201938%_ (newline) '#!void)
                   (display '"*** ERROR IN ")
                   (let ((_%$e201941%_
                          (let ()
                            (##fast-call
                             unchecked-slot-ref
                             _%self201925%_
                             'where))))
                     (if _%$e201941%_ (display _%$e201941%_) (display '"?")))
                   (let ((__tmp202659
                          (##type-name
                           (let* ((_%obj201945%_ _%self201925%_)
                                  (_%obj201952%_
                                   (let ((_%val201949%_ _%obj201945%_))
                                     (if (let ()
                                           (##fast-call object? _%val201949%_))
                                         _%val201949%_
                                         (begin
                                           (let ()
                                             (declare (not safe))
                                             (raise-contract-violation-error
                                              '"contract violation"
                                              'context:
                                              'gerbil/runtime/error
                                              'contract:
                                              '(object? val)
                                              'value:
                                              _%val201949%_))
                                           '#!void)))))
                             (##fast-call __object-class _%obj201952%_)))))
                     (declare (not safe))
                     (display* '" [" __tmp202659 '"]: "))
                   (let ((__tmp202660
                          (let ()
                            (##fast-call
                             unchecked-slot-ref
                             _%self201925%_
                             'message))))
                     (declare (not safe))
                     (displayln __tmp202660))
                   (let ((_%irritants201961%_
                          (let ()
                            (##fast-call
                             unchecked-slot-ref
                             _%self201925%_
                             'irritants))))
                     (if (null? _%irritants201961%_)
                         '#!void
                         (begin
                           (display '"--- irritants: ")
                           (for-each
                            (lambda (_%obj201963%_)
                              (if (u8vector? _%obj201963%_)
                                  (##write (cons '<u8vector>
                                                 (cons (##u8vector-length
                                                        _%obj201963%_)
                                                       '())))
                                  (##write _%obj201963%_))
                              (##write-char '#\space))
                            _%irritants201961%_)
                           (newline))))
                   (if (let () (declare (not safe)) (dump-stack-trace?))
                       (let ((_%$%cont201964201966%_
                              (let ()
                                (##fast-call
                                 unchecked-slot-ref
                                 _%self201925%_
                                 'continuation))))
                         (if _%$%cont201964201966%_
                             (let ((_%cont201968%_ _%$%cont201964201966%_))
                               (let ()
                                 (declare (not safe))
                                 (displayln '"--- continuation backtrace:"))
                               (display-continuation-backtrace _%cont201968%_))
                             '#f))
                       '#!void))))
            (##fast-call
             call-with-parameters__1
             __tmp202658
             current-output-port
             _%tmp-port201937%_))
          (##write-string
           (get-output-string _%tmp-port201937%_)
           _%port201915%_)))))
  (define Error::display-exception::specialize
    (lambda (__klass202576 __method-table202577)
      (let ((__continuation202578
             (let ((__slot202582
                    (let ()
                      (##fast-call
                       class-slot-offset
                       __klass202576
                       'continuation))))
               (if __slot202582
                   __slot202582
                   (error '"Unknown slot" 'continuation))))
            (__where202579
             (let ((__slot202583
                    (let ()
                      (##fast-call class-slot-offset __klass202576 'where))))
               (if __slot202583 __slot202583 (error '"Unknown slot" 'where))))
            (__irritants202580
             (let ((__slot202584
                    (let ()
                      (##fast-call
                       class-slot-offset
                       __klass202576
                       'irritants))))
               (if __slot202584
                   __slot202584
                   (error '"Unknown slot" 'irritants))))
            (__message202581
             (let ((__slot202585
                    (let ()
                      (##fast-call class-slot-offset __klass202576 'message))))
               (if __slot202585
                   __slot202585
                   (error '"Unknown slot" 'message)))))
        (lambda (_%self201914%_ _%port201915%_)
          (let ((_%self201925%_ _%self201914%_))
            (let ((_%tmp-port201937%_ (open-output-string))
                  (_%display-error-newline201938%_
                   (> (output-port-column _%port201915%_) '0)))
              (fix-port-width! _%tmp-port201937%_)
              (let ((__tmp202661
                     (lambda ()
                       (if _%display-error-newline201938%_ (newline) '#!void)
                       (display '"*** ERROR IN ")
                       (let ((_%$e201941%_
                              (##unchecked-structure-ref
                               _%self201925%_
                               __where202579
                               '#f
                               '#f)))
                         (if _%$e201941%_
                             (display _%$e201941%_)
                             (display '"?")))
                       (let ((__tmp202662
                              (##type-name
                               (let* ((_%obj201945%_ _%self201925%_)
                                      (_%obj201952%_
                                       (let ((_%val201949%_ _%obj201945%_))
                                         (if (let ()
                                               (##fast-call
                                                object?
                                                _%val201949%_))
                                             _%val201949%_
                                             (begin
                                               (let ()
                                                 (declare (not safe))
                                                 (raise-contract-violation-error
                                                  '"contract violation"
                                                  'context:
                                                  'gerbil/runtime/error
                                                  'contract:
                                                  '(object? val)
                                                  'value:
                                                  _%val201949%_))
                                               '#!void)))))
                                 (##fast-call __object-class _%obj201952%_)))))
                         (declare (not safe))
                         (display* '" [" __tmp202662 '"]: "))
                       (let ((__tmp202663
                              (##unchecked-structure-ref
                               _%self201925%_
                               __message202581
                               '#f
                               '#f)))
                         (declare (not safe))
                         (displayln __tmp202663))
                       (let ((_%irritants201961%_
                              (##unchecked-structure-ref
                               _%self201925%_
                               __irritants202580
                               '#f
                               '#f)))
                         (if (null? _%irritants201961%_)
                             '#!void
                             (begin
                               (display '"--- irritants: ")
                               (for-each
                                (lambda (_%obj201963%_)
                                  (if (u8vector? _%obj201963%_)
                                      (##write (cons '<u8vector>
                                                     (cons (##u8vector-length
                                                            _%obj201963%_)
                                                           '())))
                                      (##write _%obj201963%_))
                                  (##write-char '#\space))
                                _%irritants201961%_)
                               (newline))))
                       (if (let () (declare (not safe)) (dump-stack-trace?))
                           (let ((_%$%cont201964201966%_
                                  (##unchecked-structure-ref
                                   _%self201925%_
                                   __continuation202578
                                   '#f
                                   '#f)))
                             (if _%$%cont201964201966%_
                                 (let ((_%cont201968%_ _%$%cont201964201966%_))
                                   (let ()
                                     (declare (not safe))
                                     (displayln
                                      '"--- continuation backtrace:"))
                                   (display-continuation-backtrace
                                    _%cont201968%_))
                                 '#f))
                           '#!void))))
                (##fast-call
                 call-with-parameters__1
                 __tmp202661
                 current-output-port
                 _%tmp-port201937%_))
              (##write-string
               (get-output-string _%tmp-port201937%_)
               _%port201915%_)))))))
  (let ()
    (##fast-call
     bind-specializer!
     Error::display-exception
     Error::display-exception::specialize))
  (let ()
    (##fast-call
     bind-method!__%
     Error::t
     'display-exception
     Error::display-exception
     '#t))
  (define RuntimeException::display-exception
    (lambda (_%self201762%_ _%port201763%_)
      (let* ((_%self201773%_ _%self201762%_)
             (_%tmp-port201785%_ (open-output-string)))
        (fix-port-width! _%tmp-port201785%_)
        (##default-display-exception
         (let () (##fast-call unchecked-slot-ref _%self201773%_ 'exception))
         _%tmp-port201785%_)
        (if (let () (declare (not safe)) (dump-stack-trace?))
            (let ((_%$%cont201786201788%_
                   (let ()
                     (##fast-call
                      unchecked-slot-ref
                      _%self201773%_
                      'continuation))))
              (if _%$%cont201786201788%_
                  (let ((_%cont201790%_ _%$%cont201786201788%_))
                    (display '"--- continuation backtrace:" _%tmp-port201785%_)
                    (newline _%tmp-port201785%_)
                    (display-continuation-backtrace
                     _%cont201790%_
                     _%tmp-port201785%_))
                  '#f))
            '#!void)
        (##write-string
         (get-output-string _%tmp-port201785%_)
         _%port201763%_))))
  (define RuntimeException::display-exception::specialize
    (lambda (__klass202586 __method-table202587)
      (let ((__continuation202588
             (let ((__slot202590
                    (let ()
                      (##fast-call
                       class-slot-offset
                       __klass202586
                       'continuation))))
               (if __slot202590
                   __slot202590
                   (error '"Unknown slot" 'continuation))))
            (__exception202589
             (let ((__slot202591
                    (let ()
                      (##fast-call
                       class-slot-offset
                       __klass202586
                       'exception))))
               (if __slot202591
                   __slot202591
                   (error '"Unknown slot" 'exception)))))
        (lambda (_%self201762%_ _%port201763%_)
          (let* ((_%self201773%_ _%self201762%_)
                 (_%tmp-port201785%_ (open-output-string)))
            (fix-port-width! _%tmp-port201785%_)
            (##default-display-exception
             (##unchecked-structure-ref
              _%self201773%_
              __exception202589
              '#f
              '#f)
             _%tmp-port201785%_)
            (if (let () (declare (not safe)) (dump-stack-trace?))
                (let ((_%$%cont201786201788%_
                       (##unchecked-structure-ref
                        _%self201773%_
                        __continuation202588
                        '#f
                        '#f)))
                  (if _%$%cont201786201788%_
                      (let ((_%cont201790%_ _%$%cont201786201788%_))
                        (display '"--- continuation backtrace:"
                                 _%tmp-port201785%_)
                        (newline _%tmp-port201785%_)
                        (display-continuation-backtrace
                         _%cont201790%_
                         _%tmp-port201785%_))
                      '#f))
                '#!void)
            (##write-string
             (get-output-string _%tmp-port201785%_)
             _%port201763%_))))))
  (let ()
    (##fast-call
     bind-specializer!
     RuntimeException::display-exception
     RuntimeException::display-exception::specialize))
  (let ()
    (##fast-call
     bind-method!__%
     RuntimeException::t
     'display-exception
     RuntimeException::display-exception
     '#f))
  (define fix-port-width!
    (lambda (_%port201634%_)
      (if (macro-character-port? _%port201634%_)
          (let ((_%old-width201636%_
                 (macro-character-port-output-width _%port201634%_)))
            (macro-character-port-output-width-set!
             _%port201634%_
             (lambda (_%port201638%_) '512))
            _%old-width201636%_)
          '#!void)))
  (define reset-port-width!
    (lambda (_%port201631%_ _%old-width201632%_)
      (if (macro-character-port? _%port201631%_)
          (macro-character-port-output-width-set!
           _%port201631%_
           _%old-width201632%_)
          '#!void)))
  (define datum-parsing-exception-filepos
    (lambda (_%e201629%_)
      (macro-readenv-filepos (datum-parsing-exception-readenv _%e201629%_))))
  (define abandoned-mutex-exception?
    (lambda (_%exn201623%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201623%_))
          (let ((_%e201626%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201623%_ 'exception))))
            (macro-abandoned-mutex-exception? _%e201626%_))
          (macro-abandoned-mutex-exception? _%exn201623%_))))
  (define cfun-conversion-exception?
    (lambda (_%exn201619%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201619%_))
          (let ((_%e201621%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201619%_ 'exception))))
            (macro-cfun-conversion-exception? _%e201621%_))
          (macro-cfun-conversion-exception? _%exn201619%_))))
  (define cfun-conversion-exception-arguments
    (lambda (_%exn201615%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201615%_))
          (let ((_%e201617%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201615%_ 'exception))))
            (if (macro-cfun-conversion-exception? _%e201617%_)
                (macro-cfun-conversion-exception-arguments _%e201617%_)
                (error '"not an instance"
                       'cfun-conversion-exception?
                       (cons 'cfun-conversion-exception-arguments
                             (cons _%e201617%_ '())))))
          (if (macro-cfun-conversion-exception? _%exn201615%_)
              (macro-cfun-conversion-exception-arguments _%exn201615%_)
              (error '"not an instance"
                     'cfun-conversion-exception?
                     (cons 'cfun-conversion-exception-arguments
                           (cons _%exn201615%_ '())))))))
  (define cfun-conversion-exception-code
    (lambda (_%exn201611%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201611%_))
          (let ((_%e201613%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201611%_ 'exception))))
            (if (macro-cfun-conversion-exception? _%e201613%_)
                (macro-cfun-conversion-exception-code _%e201613%_)
                (error '"not an instance"
                       'cfun-conversion-exception?
                       (cons 'cfun-conversion-exception-code
                             (cons _%e201613%_ '())))))
          (if (macro-cfun-conversion-exception? _%exn201611%_)
              (macro-cfun-conversion-exception-code _%exn201611%_)
              (error '"not an instance"
                     'cfun-conversion-exception?
                     (cons 'cfun-conversion-exception-code
                           (cons _%exn201611%_ '())))))))
  (define cfun-conversion-exception-message
    (lambda (_%exn201607%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201607%_))
          (let ((_%e201609%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201607%_ 'exception))))
            (if (macro-cfun-conversion-exception? _%e201609%_)
                (macro-cfun-conversion-exception-message _%e201609%_)
                (error '"not an instance"
                       'cfun-conversion-exception?
                       (cons 'cfun-conversion-exception-message
                             (cons _%e201609%_ '())))))
          (if (macro-cfun-conversion-exception? _%exn201607%_)
              (macro-cfun-conversion-exception-message _%exn201607%_)
              (error '"not an instance"
                     'cfun-conversion-exception?
                     (cons 'cfun-conversion-exception-message
                           (cons _%exn201607%_ '())))))))
  (define cfun-conversion-exception-procedure
    (lambda (_%exn201601%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201601%_))
          (let ((_%e201604%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201601%_ 'exception))))
            (if (macro-cfun-conversion-exception? _%e201604%_)
                (macro-cfun-conversion-exception-procedure _%e201604%_)
                (error '"not an instance"
                       'cfun-conversion-exception?
                       (cons 'cfun-conversion-exception-procedure
                             (cons _%e201604%_ '())))))
          (if (macro-cfun-conversion-exception? _%exn201601%_)
              (macro-cfun-conversion-exception-procedure _%exn201601%_)
              (error '"not an instance"
                     'cfun-conversion-exception?
                     (cons 'cfun-conversion-exception-procedure
                           (cons _%exn201601%_ '())))))))
  (define datum-parsing-exception?
    (lambda (_%exn201597%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201597%_))
          (let ((_%e201599%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201597%_ 'exception))))
            (macro-datum-parsing-exception? _%e201599%_))
          (macro-datum-parsing-exception? _%exn201597%_))))
  (define datum-parsing-exception-kind
    (lambda (_%exn201593%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201593%_))
          (let ((_%e201595%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201593%_ 'exception))))
            (if (macro-datum-parsing-exception? _%e201595%_)
                (macro-datum-parsing-exception-kind _%e201595%_)
                (error '"not an instance"
                       'datum-parsing-exception?
                       (cons 'datum-parsing-exception-kind
                             (cons _%e201595%_ '())))))
          (if (macro-datum-parsing-exception? _%exn201593%_)
              (macro-datum-parsing-exception-kind _%exn201593%_)
              (error '"not an instance"
                     'datum-parsing-exception?
                     (cons 'datum-parsing-exception-kind
                           (cons _%exn201593%_ '())))))))
  (define datum-parsing-exception-parameters
    (lambda (_%exn201589%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201589%_))
          (let ((_%e201591%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201589%_ 'exception))))
            (if (macro-datum-parsing-exception? _%e201591%_)
                (macro-datum-parsing-exception-parameters _%e201591%_)
                (error '"not an instance"
                       'datum-parsing-exception?
                       (cons 'datum-parsing-exception-parameters
                             (cons _%e201591%_ '())))))
          (if (macro-datum-parsing-exception? _%exn201589%_)
              (macro-datum-parsing-exception-parameters _%exn201589%_)
              (error '"not an instance"
                     'datum-parsing-exception?
                     (cons 'datum-parsing-exception-parameters
                           (cons _%exn201589%_ '())))))))
  (define datum-parsing-exception-readenv
    (lambda (_%exn201583%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201583%_))
          (let ((_%e201586%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201583%_ 'exception))))
            (if (macro-datum-parsing-exception? _%e201586%_)
                (macro-datum-parsing-exception-readenv _%e201586%_)
                (error '"not an instance"
                       'datum-parsing-exception?
                       (cons 'datum-parsing-exception-readenv
                             (cons _%e201586%_ '())))))
          (if (macro-datum-parsing-exception? _%exn201583%_)
              (macro-datum-parsing-exception-readenv _%exn201583%_)
              (error '"not an instance"
                     'datum-parsing-exception?
                     (cons 'datum-parsing-exception-readenv
                           (cons _%exn201583%_ '())))))))
  (define deadlock-exception?
    (lambda (_%exn201577%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201577%_))
          (let ((_%e201580%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201577%_ 'exception))))
            (macro-deadlock-exception? _%e201580%_))
          (macro-deadlock-exception? _%exn201577%_))))
  (define divide-by-zero-exception?
    (lambda (_%exn201573%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201573%_))
          (let ((_%e201575%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201573%_ 'exception))))
            (macro-divide-by-zero-exception? _%e201575%_))
          (macro-divide-by-zero-exception? _%exn201573%_))))
  (define divide-by-zero-exception-arguments
    (lambda (_%exn201569%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201569%_))
          (let ((_%e201571%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201569%_ 'exception))))
            (if (macro-divide-by-zero-exception? _%e201571%_)
                (macro-divide-by-zero-exception-arguments _%e201571%_)
                (error '"not an instance"
                       'divide-by-zero-exception?
                       (cons 'divide-by-zero-exception-arguments
                             (cons _%e201571%_ '())))))
          (if (macro-divide-by-zero-exception? _%exn201569%_)
              (macro-divide-by-zero-exception-arguments _%exn201569%_)
              (error '"not an instance"
                     'divide-by-zero-exception?
                     (cons 'divide-by-zero-exception-arguments
                           (cons _%exn201569%_ '())))))))
  (define divide-by-zero-exception-procedure
    (lambda (_%exn201563%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201563%_))
          (let ((_%e201566%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201563%_ 'exception))))
            (if (macro-divide-by-zero-exception? _%e201566%_)
                (macro-divide-by-zero-exception-procedure _%e201566%_)
                (error '"not an instance"
                       'divide-by-zero-exception?
                       (cons 'divide-by-zero-exception-procedure
                             (cons _%e201566%_ '())))))
          (if (macro-divide-by-zero-exception? _%exn201563%_)
              (macro-divide-by-zero-exception-procedure _%exn201563%_)
              (error '"not an instance"
                     'divide-by-zero-exception?
                     (cons 'divide-by-zero-exception-procedure
                           (cons _%exn201563%_ '())))))))
  (define error-exception?
    (lambda (_%exn201559%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201559%_))
          (let ((_%e201561%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201559%_ 'exception))))
            (macro-error-exception? _%e201561%_))
          (macro-error-exception? _%exn201559%_))))
  (define error-exception-message
    (lambda (_%exn201555%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201555%_))
          (let ((_%e201557%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201555%_ 'exception))))
            (if (macro-error-exception? _%e201557%_)
                (macro-error-exception-message _%e201557%_)
                (error '"not an instance"
                       'error-exception?
                       (cons 'error-exception-message
                             (cons _%e201557%_ '())))))
          (if (macro-error-exception? _%exn201555%_)
              (macro-error-exception-message _%exn201555%_)
              (error '"not an instance"
                     'error-exception?
                     (cons 'error-exception-message
                           (cons _%exn201555%_ '())))))))
  (define error-exception-parameters
    (lambda (_%exn201549%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201549%_))
          (let ((_%e201552%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201549%_ 'exception))))
            (if (macro-error-exception? _%e201552%_)
                (macro-error-exception-parameters _%e201552%_)
                (error '"not an instance"
                       'error-exception?
                       (cons 'error-exception-parameters
                             (cons _%e201552%_ '())))))
          (if (macro-error-exception? _%exn201549%_)
              (macro-error-exception-parameters _%exn201549%_)
              (error '"not an instance"
                     'error-exception?
                     (cons 'error-exception-parameters
                           (cons _%exn201549%_ '())))))))
  (define expression-parsing-exception?
    (lambda (_%exn201545%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201545%_))
          (let ((_%e201547%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201545%_ 'exception))))
            (macro-expression-parsing-exception? _%e201547%_))
          (macro-expression-parsing-exception? _%exn201545%_))))
  (define expression-parsing-exception-kind
    (lambda (_%exn201541%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201541%_))
          (let ((_%e201543%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201541%_ 'exception))))
            (if (macro-expression-parsing-exception? _%e201543%_)
                (macro-expression-parsing-exception-kind _%e201543%_)
                (error '"not an instance"
                       'expression-parsing-exception?
                       (cons 'expression-parsing-exception-kind
                             (cons _%e201543%_ '())))))
          (if (macro-expression-parsing-exception? _%exn201541%_)
              (macro-expression-parsing-exception-kind _%exn201541%_)
              (error '"not an instance"
                     'expression-parsing-exception?
                     (cons 'expression-parsing-exception-kind
                           (cons _%exn201541%_ '())))))))
  (define expression-parsing-exception-parameters
    (lambda (_%exn201537%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201537%_))
          (let ((_%e201539%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201537%_ 'exception))))
            (if (macro-expression-parsing-exception? _%e201539%_)
                (macro-expression-parsing-exception-parameters _%e201539%_)
                (error '"not an instance"
                       'expression-parsing-exception?
                       (cons 'expression-parsing-exception-parameters
                             (cons _%e201539%_ '())))))
          (if (macro-expression-parsing-exception? _%exn201537%_)
              (macro-expression-parsing-exception-parameters _%exn201537%_)
              (error '"not an instance"
                     'expression-parsing-exception?
                     (cons 'expression-parsing-exception-parameters
                           (cons _%exn201537%_ '())))))))
  (define expression-parsing-exception-source
    (lambda (_%exn201531%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201531%_))
          (let ((_%e201534%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201531%_ 'exception))))
            (if (macro-expression-parsing-exception? _%e201534%_)
                (macro-expression-parsing-exception-source _%e201534%_)
                (error '"not an instance"
                       'expression-parsing-exception?
                       (cons 'expression-parsing-exception-source
                             (cons _%e201534%_ '())))))
          (if (macro-expression-parsing-exception? _%exn201531%_)
              (macro-expression-parsing-exception-source _%exn201531%_)
              (error '"not an instance"
                     'expression-parsing-exception?
                     (cons 'expression-parsing-exception-source
                           (cons _%exn201531%_ '())))))))
  (define file-exists-exception?
    (lambda (_%exn201527%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201527%_))
          (let ((_%e201529%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201527%_ 'exception))))
            (macro-file-exists-exception? _%e201529%_))
          (macro-file-exists-exception? _%exn201527%_))))
  (define file-exists-exception-arguments
    (lambda (_%exn201523%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201523%_))
          (let ((_%e201525%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201523%_ 'exception))))
            (if (macro-file-exists-exception? _%e201525%_)
                (macro-file-exists-exception-arguments _%e201525%_)
                (error '"not an instance"
                       'file-exists-exception?
                       (cons 'file-exists-exception-arguments
                             (cons _%e201525%_ '())))))
          (if (macro-file-exists-exception? _%exn201523%_)
              (macro-file-exists-exception-arguments _%exn201523%_)
              (error '"not an instance"
                     'file-exists-exception?
                     (cons 'file-exists-exception-arguments
                           (cons _%exn201523%_ '())))))))
  (define file-exists-exception-procedure
    (lambda (_%exn201517%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201517%_))
          (let ((_%e201520%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201517%_ 'exception))))
            (if (macro-file-exists-exception? _%e201520%_)
                (macro-file-exists-exception-procedure _%e201520%_)
                (error '"not an instance"
                       'file-exists-exception?
                       (cons 'file-exists-exception-procedure
                             (cons _%e201520%_ '())))))
          (if (macro-file-exists-exception? _%exn201517%_)
              (macro-file-exists-exception-procedure _%exn201517%_)
              (error '"not an instance"
                     'file-exists-exception?
                     (cons 'file-exists-exception-procedure
                           (cons _%exn201517%_ '())))))))
  (define fixnum-overflow-exception?
    (lambda (_%exn201513%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201513%_))
          (let ((_%e201515%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201513%_ 'exception))))
            (macro-fixnum-overflow-exception? _%e201515%_))
          (macro-fixnum-overflow-exception? _%exn201513%_))))
  (define fixnum-overflow-exception-arguments
    (lambda (_%exn201509%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201509%_))
          (let ((_%e201511%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201509%_ 'exception))))
            (if (macro-fixnum-overflow-exception? _%e201511%_)
                (macro-fixnum-overflow-exception-arguments _%e201511%_)
                (error '"not an instance"
                       'fixnum-overflow-exception?
                       (cons 'fixnum-overflow-exception-arguments
                             (cons _%e201511%_ '())))))
          (if (macro-fixnum-overflow-exception? _%exn201509%_)
              (macro-fixnum-overflow-exception-arguments _%exn201509%_)
              (error '"not an instance"
                     'fixnum-overflow-exception?
                     (cons 'fixnum-overflow-exception-arguments
                           (cons _%exn201509%_ '())))))))
  (define fixnum-overflow-exception-procedure
    (lambda (_%exn201503%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201503%_))
          (let ((_%e201506%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201503%_ 'exception))))
            (if (macro-fixnum-overflow-exception? _%e201506%_)
                (macro-fixnum-overflow-exception-procedure _%e201506%_)
                (error '"not an instance"
                       'fixnum-overflow-exception?
                       (cons 'fixnum-overflow-exception-procedure
                             (cons _%e201506%_ '())))))
          (if (macro-fixnum-overflow-exception? _%exn201503%_)
              (macro-fixnum-overflow-exception-procedure _%exn201503%_)
              (error '"not an instance"
                     'fixnum-overflow-exception?
                     (cons 'fixnum-overflow-exception-procedure
                           (cons _%exn201503%_ '())))))))
  (define heap-overflow-exception?
    (lambda (_%exn201497%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201497%_))
          (let ((_%e201500%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201497%_ 'exception))))
            (macro-heap-overflow-exception? _%e201500%_))
          (macro-heap-overflow-exception? _%exn201497%_))))
  (define inactive-thread-exception?
    (lambda (_%exn201493%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201493%_))
          (let ((_%e201495%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201493%_ 'exception))))
            (macro-inactive-thread-exception? _%e201495%_))
          (macro-inactive-thread-exception? _%exn201493%_))))
  (define inactive-thread-exception-arguments
    (lambda (_%exn201489%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201489%_))
          (let ((_%e201491%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201489%_ 'exception))))
            (if (macro-inactive-thread-exception? _%e201491%_)
                (macro-inactive-thread-exception-arguments _%e201491%_)
                (error '"not an instance"
                       'inactive-thread-exception?
                       (cons 'inactive-thread-exception-arguments
                             (cons _%e201491%_ '())))))
          (if (macro-inactive-thread-exception? _%exn201489%_)
              (macro-inactive-thread-exception-arguments _%exn201489%_)
              (error '"not an instance"
                     'inactive-thread-exception?
                     (cons 'inactive-thread-exception-arguments
                           (cons _%exn201489%_ '())))))))
  (define inactive-thread-exception-procedure
    (lambda (_%exn201483%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201483%_))
          (let ((_%e201486%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201483%_ 'exception))))
            (if (macro-inactive-thread-exception? _%e201486%_)
                (macro-inactive-thread-exception-procedure _%e201486%_)
                (error '"not an instance"
                       'inactive-thread-exception?
                       (cons 'inactive-thread-exception-procedure
                             (cons _%e201486%_ '())))))
          (if (macro-inactive-thread-exception? _%exn201483%_)
              (macro-inactive-thread-exception-procedure _%exn201483%_)
              (error '"not an instance"
                     'inactive-thread-exception?
                     (cons 'inactive-thread-exception-procedure
                           (cons _%exn201483%_ '())))))))
  (define initialized-thread-exception?
    (lambda (_%exn201479%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201479%_))
          (let ((_%e201481%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201479%_ 'exception))))
            (macro-initialized-thread-exception? _%e201481%_))
          (macro-initialized-thread-exception? _%exn201479%_))))
  (define initialized-thread-exception-arguments
    (lambda (_%exn201475%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201475%_))
          (let ((_%e201477%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201475%_ 'exception))))
            (if (macro-initialized-thread-exception? _%e201477%_)
                (macro-initialized-thread-exception-arguments _%e201477%_)
                (error '"not an instance"
                       'initialized-thread-exception?
                       (cons 'initialized-thread-exception-arguments
                             (cons _%e201477%_ '())))))
          (if (macro-initialized-thread-exception? _%exn201475%_)
              (macro-initialized-thread-exception-arguments _%exn201475%_)
              (error '"not an instance"
                     'initialized-thread-exception?
                     (cons 'initialized-thread-exception-arguments
                           (cons _%exn201475%_ '())))))))
  (define initialized-thread-exception-procedure
    (lambda (_%exn201469%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201469%_))
          (let ((_%e201472%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201469%_ 'exception))))
            (if (macro-initialized-thread-exception? _%e201472%_)
                (macro-initialized-thread-exception-procedure _%e201472%_)
                (error '"not an instance"
                       'initialized-thread-exception?
                       (cons 'initialized-thread-exception-procedure
                             (cons _%e201472%_ '())))))
          (if (macro-initialized-thread-exception? _%exn201469%_)
              (macro-initialized-thread-exception-procedure _%exn201469%_)
              (error '"not an instance"
                     'initialized-thread-exception?
                     (cons 'initialized-thread-exception-procedure
                           (cons _%exn201469%_ '())))))))
  (define invalid-hash-number-exception?
    (lambda (_%exn201465%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201465%_))
          (let ((_%e201467%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201465%_ 'exception))))
            (macro-invalid-hash-number-exception? _%e201467%_))
          (macro-invalid-hash-number-exception? _%exn201465%_))))
  (define invalid-hash-number-exception-arguments
    (lambda (_%exn201461%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201461%_))
          (let ((_%e201463%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201461%_ 'exception))))
            (if (macro-invalid-hash-number-exception? _%e201463%_)
                (macro-invalid-hash-number-exception-arguments _%e201463%_)
                (error '"not an instance"
                       'invalid-hash-number-exception?
                       (cons 'invalid-hash-number-exception-arguments
                             (cons _%e201463%_ '())))))
          (if (macro-invalid-hash-number-exception? _%exn201461%_)
              (macro-invalid-hash-number-exception-arguments _%exn201461%_)
              (error '"not an instance"
                     'invalid-hash-number-exception?
                     (cons 'invalid-hash-number-exception-arguments
                           (cons _%exn201461%_ '())))))))
  (define invalid-hash-number-exception-procedure
    (lambda (_%exn201455%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201455%_))
          (let ((_%e201458%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201455%_ 'exception))))
            (if (macro-invalid-hash-number-exception? _%e201458%_)
                (macro-invalid-hash-number-exception-procedure _%e201458%_)
                (error '"not an instance"
                       'invalid-hash-number-exception?
                       (cons 'invalid-hash-number-exception-procedure
                             (cons _%e201458%_ '())))))
          (if (macro-invalid-hash-number-exception? _%exn201455%_)
              (macro-invalid-hash-number-exception-procedure _%exn201455%_)
              (error '"not an instance"
                     'invalid-hash-number-exception?
                     (cons 'invalid-hash-number-exception-procedure
                           (cons _%exn201455%_ '())))))))
  (define invalid-utf8-encoding-exception?
    (lambda (_%exn201451%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201451%_))
          (let ((_%e201453%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201451%_ 'exception))))
            (macro-invalid-utf8-encoding-exception? _%e201453%_))
          (macro-invalid-utf8-encoding-exception? _%exn201451%_))))
  (define invalid-utf8-encoding-exception-arguments
    (lambda (_%exn201447%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201447%_))
          (let ((_%e201449%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201447%_ 'exception))))
            (if (macro-invalid-utf8-encoding-exception? _%e201449%_)
                (macro-invalid-utf8-encoding-exception-arguments _%e201449%_)
                (error '"not an instance"
                       'invalid-utf8-encoding-exception?
                       (cons 'invalid-utf8-encoding-exception-arguments
                             (cons _%e201449%_ '())))))
          (if (macro-invalid-utf8-encoding-exception? _%exn201447%_)
              (macro-invalid-utf8-encoding-exception-arguments _%exn201447%_)
              (error '"not an instance"
                     'invalid-utf8-encoding-exception?
                     (cons 'invalid-utf8-encoding-exception-arguments
                           (cons _%exn201447%_ '())))))))
  (define invalid-utf8-encoding-exception-procedure
    (lambda (_%exn201441%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201441%_))
          (let ((_%e201444%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201441%_ 'exception))))
            (if (macro-invalid-utf8-encoding-exception? _%e201444%_)
                (macro-invalid-utf8-encoding-exception-procedure _%e201444%_)
                (error '"not an instance"
                       'invalid-utf8-encoding-exception?
                       (cons 'invalid-utf8-encoding-exception-procedure
                             (cons _%e201444%_ '())))))
          (if (macro-invalid-utf8-encoding-exception? _%exn201441%_)
              (macro-invalid-utf8-encoding-exception-procedure _%exn201441%_)
              (error '"not an instance"
                     'invalid-utf8-encoding-exception?
                     (cons 'invalid-utf8-encoding-exception-procedure
                           (cons _%exn201441%_ '())))))))
  (define join-timeout-exception?
    (lambda (_%exn201437%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201437%_))
          (let ((_%e201439%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201437%_ 'exception))))
            (macro-join-timeout-exception? _%e201439%_))
          (macro-join-timeout-exception? _%exn201437%_))))
  (define join-timeout-exception-arguments
    (lambda (_%exn201433%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201433%_))
          (let ((_%e201435%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201433%_ 'exception))))
            (if (macro-join-timeout-exception? _%e201435%_)
                (macro-join-timeout-exception-arguments _%e201435%_)
                (error '"not an instance"
                       'join-timeout-exception?
                       (cons 'join-timeout-exception-arguments
                             (cons _%e201435%_ '())))))
          (if (macro-join-timeout-exception? _%exn201433%_)
              (macro-join-timeout-exception-arguments _%exn201433%_)
              (error '"not an instance"
                     'join-timeout-exception?
                     (cons 'join-timeout-exception-arguments
                           (cons _%exn201433%_ '())))))))
  (define join-timeout-exception-procedure
    (lambda (_%exn201427%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201427%_))
          (let ((_%e201430%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201427%_ 'exception))))
            (if (macro-join-timeout-exception? _%e201430%_)
                (macro-join-timeout-exception-procedure _%e201430%_)
                (error '"not an instance"
                       'join-timeout-exception?
                       (cons 'join-timeout-exception-procedure
                             (cons _%e201430%_ '())))))
          (if (macro-join-timeout-exception? _%exn201427%_)
              (macro-join-timeout-exception-procedure _%exn201427%_)
              (error '"not an instance"
                     'join-timeout-exception?
                     (cons 'join-timeout-exception-procedure
                           (cons _%exn201427%_ '())))))))
  (define keyword-expected-exception?
    (lambda (_%exn201423%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201423%_))
          (let ((_%e201425%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201423%_ 'exception))))
            (macro-keyword-expected-exception? _%e201425%_))
          (macro-keyword-expected-exception? _%exn201423%_))))
  (define keyword-expected-exception-arguments
    (lambda (_%exn201419%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201419%_))
          (let ((_%e201421%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201419%_ 'exception))))
            (if (macro-keyword-expected-exception? _%e201421%_)
                (macro-keyword-expected-exception-arguments _%e201421%_)
                (error '"not an instance"
                       'keyword-expected-exception?
                       (cons 'keyword-expected-exception-arguments
                             (cons _%e201421%_ '())))))
          (if (macro-keyword-expected-exception? _%exn201419%_)
              (macro-keyword-expected-exception-arguments _%exn201419%_)
              (error '"not an instance"
                     'keyword-expected-exception?
                     (cons 'keyword-expected-exception-arguments
                           (cons _%exn201419%_ '())))))))
  (define keyword-expected-exception-procedure
    (lambda (_%exn201413%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201413%_))
          (let ((_%e201416%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201413%_ 'exception))))
            (if (macro-keyword-expected-exception? _%e201416%_)
                (macro-keyword-expected-exception-procedure _%e201416%_)
                (error '"not an instance"
                       'keyword-expected-exception?
                       (cons 'keyword-expected-exception-procedure
                             (cons _%e201416%_ '())))))
          (if (macro-keyword-expected-exception? _%exn201413%_)
              (macro-keyword-expected-exception-procedure _%exn201413%_)
              (error '"not an instance"
                     'keyword-expected-exception?
                     (cons 'keyword-expected-exception-procedure
                           (cons _%exn201413%_ '())))))))
  (define length-mismatch-exception?
    (lambda (_%exn201409%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201409%_))
          (let ((_%e201411%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201409%_ 'exception))))
            (macro-length-mismatch-exception? _%e201411%_))
          (macro-length-mismatch-exception? _%exn201409%_))))
  (define length-mismatch-exception-arg-id
    (lambda (_%exn201405%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201405%_))
          (let ((_%e201407%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201405%_ 'exception))))
            (if (macro-length-mismatch-exception? _%e201407%_)
                (macro-length-mismatch-exception-arg-id _%e201407%_)
                (error '"not an instance"
                       'length-mismatch-exception?
                       (cons 'length-mismatch-exception-arg-id
                             (cons _%e201407%_ '())))))
          (if (macro-length-mismatch-exception? _%exn201405%_)
              (macro-length-mismatch-exception-arg-id _%exn201405%_)
              (error '"not an instance"
                     'length-mismatch-exception?
                     (cons 'length-mismatch-exception-arg-id
                           (cons _%exn201405%_ '())))))))
  (define length-mismatch-exception-arguments
    (lambda (_%exn201401%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201401%_))
          (let ((_%e201403%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201401%_ 'exception))))
            (if (macro-length-mismatch-exception? _%e201403%_)
                (macro-length-mismatch-exception-arguments _%e201403%_)
                (error '"not an instance"
                       'length-mismatch-exception?
                       (cons 'length-mismatch-exception-arguments
                             (cons _%e201403%_ '())))))
          (if (macro-length-mismatch-exception? _%exn201401%_)
              (macro-length-mismatch-exception-arguments _%exn201401%_)
              (error '"not an instance"
                     'length-mismatch-exception?
                     (cons 'length-mismatch-exception-arguments
                           (cons _%exn201401%_ '())))))))
  (define length-mismatch-exception-procedure
    (lambda (_%exn201395%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201395%_))
          (let ((_%e201398%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201395%_ 'exception))))
            (if (macro-length-mismatch-exception? _%e201398%_)
                (macro-length-mismatch-exception-procedure _%e201398%_)
                (error '"not an instance"
                       'length-mismatch-exception?
                       (cons 'length-mismatch-exception-procedure
                             (cons _%e201398%_ '())))))
          (if (macro-length-mismatch-exception? _%exn201395%_)
              (macro-length-mismatch-exception-procedure _%exn201395%_)
              (error '"not an instance"
                     'length-mismatch-exception?
                     (cons 'length-mismatch-exception-procedure
                           (cons _%exn201395%_ '())))))))
  (define mailbox-receive-timeout-exception?
    (lambda (_%exn201391%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201391%_))
          (let ((_%e201393%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201391%_ 'exception))))
            (macro-mailbox-receive-timeout-exception? _%e201393%_))
          (macro-mailbox-receive-timeout-exception? _%exn201391%_))))
  (define mailbox-receive-timeout-exception-arguments
    (lambda (_%exn201387%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201387%_))
          (let ((_%e201389%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201387%_ 'exception))))
            (if (macro-mailbox-receive-timeout-exception? _%e201389%_)
                (macro-mailbox-receive-timeout-exception-arguments _%e201389%_)
                (error '"not an instance"
                       'mailbox-receive-timeout-exception?
                       (cons 'mailbox-receive-timeout-exception-arguments
                             (cons _%e201389%_ '())))))
          (if (macro-mailbox-receive-timeout-exception? _%exn201387%_)
              (macro-mailbox-receive-timeout-exception-arguments _%exn201387%_)
              (error '"not an instance"
                     'mailbox-receive-timeout-exception?
                     (cons 'mailbox-receive-timeout-exception-arguments
                           (cons _%exn201387%_ '())))))))
  (define mailbox-receive-timeout-exception-procedure
    (lambda (_%exn201381%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201381%_))
          (let ((_%e201384%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201381%_ 'exception))))
            (if (macro-mailbox-receive-timeout-exception? _%e201384%_)
                (macro-mailbox-receive-timeout-exception-procedure _%e201384%_)
                (error '"not an instance"
                       'mailbox-receive-timeout-exception?
                       (cons 'mailbox-receive-timeout-exception-procedure
                             (cons _%e201384%_ '())))))
          (if (macro-mailbox-receive-timeout-exception? _%exn201381%_)
              (macro-mailbox-receive-timeout-exception-procedure _%exn201381%_)
              (error '"not an instance"
                     'mailbox-receive-timeout-exception?
                     (cons 'mailbox-receive-timeout-exception-procedure
                           (cons _%exn201381%_ '())))))))
  (define module-not-found-exception?
    (lambda (_%exn201377%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201377%_))
          (let ((_%e201379%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201377%_ 'exception))))
            (macro-module-not-found-exception? _%e201379%_))
          (macro-module-not-found-exception? _%exn201377%_))))
  (define module-not-found-exception-arguments
    (lambda (_%exn201373%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201373%_))
          (let ((_%e201375%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201373%_ 'exception))))
            (if (macro-module-not-found-exception? _%e201375%_)
                (macro-module-not-found-exception-arguments _%e201375%_)
                (error '"not an instance"
                       'module-not-found-exception?
                       (cons 'module-not-found-exception-arguments
                             (cons _%e201375%_ '())))))
          (if (macro-module-not-found-exception? _%exn201373%_)
              (macro-module-not-found-exception-arguments _%exn201373%_)
              (error '"not an instance"
                     'module-not-found-exception?
                     (cons 'module-not-found-exception-arguments
                           (cons _%exn201373%_ '())))))))
  (define module-not-found-exception-procedure
    (lambda (_%exn201367%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201367%_))
          (let ((_%e201370%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201367%_ 'exception))))
            (if (macro-module-not-found-exception? _%e201370%_)
                (macro-module-not-found-exception-procedure _%e201370%_)
                (error '"not an instance"
                       'module-not-found-exception?
                       (cons 'module-not-found-exception-procedure
                             (cons _%e201370%_ '())))))
          (if (macro-module-not-found-exception? _%exn201367%_)
              (macro-module-not-found-exception-procedure _%exn201367%_)
              (error '"not an instance"
                     'module-not-found-exception?
                     (cons 'module-not-found-exception-procedure
                           (cons _%exn201367%_ '())))))))
  (define multiple-c-return-exception?
    (lambda (_%exn201361%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201361%_))
          (let ((_%e201364%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201361%_ 'exception))))
            (macro-multiple-c-return-exception? _%e201364%_))
          (macro-multiple-c-return-exception? _%exn201361%_))))
  (define no-such-file-or-directory-exception?
    (lambda (_%exn201357%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201357%_))
          (let ((_%e201359%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201357%_ 'exception))))
            (macro-no-such-file-or-directory-exception? _%e201359%_))
          (macro-no-such-file-or-directory-exception? _%exn201357%_))))
  (define no-such-file-or-directory-exception-arguments
    (lambda (_%exn201353%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201353%_))
          (let ((_%e201355%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201353%_ 'exception))))
            (if (macro-no-such-file-or-directory-exception? _%e201355%_)
                (macro-no-such-file-or-directory-exception-arguments
                 _%e201355%_)
                (error '"not an instance"
                       'no-such-file-or-directory-exception?
                       (cons 'no-such-file-or-directory-exception-arguments
                             (cons _%e201355%_ '())))))
          (if (macro-no-such-file-or-directory-exception? _%exn201353%_)
              (macro-no-such-file-or-directory-exception-arguments
               _%exn201353%_)
              (error '"not an instance"
                     'no-such-file-or-directory-exception?
                     (cons 'no-such-file-or-directory-exception-arguments
                           (cons _%exn201353%_ '())))))))
  (define no-such-file-or-directory-exception-procedure
    (lambda (_%exn201347%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201347%_))
          (let ((_%e201350%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201347%_ 'exception))))
            (if (macro-no-such-file-or-directory-exception? _%e201350%_)
                (macro-no-such-file-or-directory-exception-procedure
                 _%e201350%_)
                (error '"not an instance"
                       'no-such-file-or-directory-exception?
                       (cons 'no-such-file-or-directory-exception-procedure
                             (cons _%e201350%_ '())))))
          (if (macro-no-such-file-or-directory-exception? _%exn201347%_)
              (macro-no-such-file-or-directory-exception-procedure
               _%exn201347%_)
              (error '"not an instance"
                     'no-such-file-or-directory-exception?
                     (cons 'no-such-file-or-directory-exception-procedure
                           (cons _%exn201347%_ '())))))))
  (define noncontinuable-exception?
    (lambda (_%exn201343%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201343%_))
          (let ((_%e201345%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201343%_ 'exception))))
            (macro-noncontinuable-exception? _%e201345%_))
          (macro-noncontinuable-exception? _%exn201343%_))))
  (define noncontinuable-exception-reason
    (lambda (_%exn201337%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201337%_))
          (let ((_%e201340%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201337%_ 'exception))))
            (if (macro-noncontinuable-exception? _%e201340%_)
                (macro-noncontinuable-exception-reason _%e201340%_)
                (error '"not an instance"
                       'noncontinuable-exception?
                       (cons 'noncontinuable-exception-reason
                             (cons _%e201340%_ '())))))
          (if (macro-noncontinuable-exception? _%exn201337%_)
              (macro-noncontinuable-exception-reason _%exn201337%_)
              (error '"not an instance"
                     'noncontinuable-exception?
                     (cons 'noncontinuable-exception-reason
                           (cons _%exn201337%_ '())))))))
  (define nonempty-input-port-character-buffer-exception?
    (lambda (_%exn201333%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201333%_))
          (let ((_%e201335%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201333%_ 'exception))))
            (macro-nonempty-input-port-character-buffer-exception?
             _%e201335%_))
          (macro-nonempty-input-port-character-buffer-exception?
           _%exn201333%_))))
  (define nonempty-input-port-character-buffer-exception-arguments
    (lambda (_%exn201329%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201329%_))
          (let ((_%e201331%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201329%_ 'exception))))
            (if (macro-nonempty-input-port-character-buffer-exception?
                 _%e201331%_)
                (macro-nonempty-input-port-character-buffer-exception-arguments
                 _%e201331%_)
                (error '"not an instance"
                       'nonempty-input-port-character-buffer-exception?
                       (cons 'nonempty-input-port-character-buffer-exception-arguments
                             (cons _%e201331%_ '())))))
          (if (macro-nonempty-input-port-character-buffer-exception?
               _%exn201329%_)
              (macro-nonempty-input-port-character-buffer-exception-arguments
               _%exn201329%_)
              (error '"not an instance"
                     'nonempty-input-port-character-buffer-exception?
                     (cons 'nonempty-input-port-character-buffer-exception-arguments
                           (cons _%exn201329%_ '())))))))
  (define nonempty-input-port-character-buffer-exception-procedure
    (lambda (_%exn201323%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201323%_))
          (let ((_%e201326%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201323%_ 'exception))))
            (if (macro-nonempty-input-port-character-buffer-exception?
                 _%e201326%_)
                (macro-nonempty-input-port-character-buffer-exception-procedure
                 _%e201326%_)
                (error '"not an instance"
                       'nonempty-input-port-character-buffer-exception?
                       (cons 'nonempty-input-port-character-buffer-exception-procedure
                             (cons _%e201326%_ '())))))
          (if (macro-nonempty-input-port-character-buffer-exception?
               _%exn201323%_)
              (macro-nonempty-input-port-character-buffer-exception-procedure
               _%exn201323%_)
              (error '"not an instance"
                     'nonempty-input-port-character-buffer-exception?
                     (cons 'nonempty-input-port-character-buffer-exception-procedure
                           (cons _%exn201323%_ '())))))))
  (define nonprocedure-operator-exception?
    (lambda (_%exn201319%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201319%_))
          (let ((_%e201321%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201319%_ 'exception))))
            (macro-nonprocedure-operator-exception? _%e201321%_))
          (macro-nonprocedure-operator-exception? _%exn201319%_))))
  (define nonprocedure-operator-exception-arguments
    (lambda (_%exn201315%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201315%_))
          (let ((_%e201317%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201315%_ 'exception))))
            (if (macro-nonprocedure-operator-exception? _%e201317%_)
                (macro-nonprocedure-operator-exception-arguments _%e201317%_)
                (error '"not an instance"
                       'nonprocedure-operator-exception?
                       (cons 'nonprocedure-operator-exception-arguments
                             (cons _%e201317%_ '())))))
          (if (macro-nonprocedure-operator-exception? _%exn201315%_)
              (macro-nonprocedure-operator-exception-arguments _%exn201315%_)
              (error '"not an instance"
                     'nonprocedure-operator-exception?
                     (cons 'nonprocedure-operator-exception-arguments
                           (cons _%exn201315%_ '())))))))
  (define nonprocedure-operator-exception-code
    (lambda (_%exn201311%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201311%_))
          (let ((_%e201313%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201311%_ 'exception))))
            (if (macro-nonprocedure-operator-exception? _%e201313%_)
                (macro-nonprocedure-operator-exception-code _%e201313%_)
                (error '"not an instance"
                       'nonprocedure-operator-exception?
                       (cons 'nonprocedure-operator-exception-code
                             (cons _%e201313%_ '())))))
          (if (macro-nonprocedure-operator-exception? _%exn201311%_)
              (macro-nonprocedure-operator-exception-code _%exn201311%_)
              (error '"not an instance"
                     'nonprocedure-operator-exception?
                     (cons 'nonprocedure-operator-exception-code
                           (cons _%exn201311%_ '())))))))
  (define nonprocedure-operator-exception-operator
    (lambda (_%exn201307%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201307%_))
          (let ((_%e201309%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201307%_ 'exception))))
            (if (macro-nonprocedure-operator-exception? _%e201309%_)
                (macro-nonprocedure-operator-exception-operator _%e201309%_)
                (error '"not an instance"
                       'nonprocedure-operator-exception?
                       (cons 'nonprocedure-operator-exception-operator
                             (cons _%e201309%_ '())))))
          (if (macro-nonprocedure-operator-exception? _%exn201307%_)
              (macro-nonprocedure-operator-exception-operator _%exn201307%_)
              (error '"not an instance"
                     'nonprocedure-operator-exception?
                     (cons 'nonprocedure-operator-exception-operator
                           (cons _%exn201307%_ '())))))))
  (define nonprocedure-operator-exception-rte
    (lambda (_%exn201301%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201301%_))
          (let ((_%e201304%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201301%_ 'exception))))
            (if (macro-nonprocedure-operator-exception? _%e201304%_)
                (macro-nonprocedure-operator-exception-rte _%e201304%_)
                (error '"not an instance"
                       'nonprocedure-operator-exception?
                       (cons 'nonprocedure-operator-exception-rte
                             (cons _%e201304%_ '())))))
          (if (macro-nonprocedure-operator-exception? _%exn201301%_)
              (macro-nonprocedure-operator-exception-rte _%exn201301%_)
              (error '"not an instance"
                     'nonprocedure-operator-exception?
                     (cons 'nonprocedure-operator-exception-rte
                           (cons _%exn201301%_ '())))))))
  (define not-in-compilation-context-exception?
    (lambda (_%exn201297%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201297%_))
          (let ((_%e201299%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201297%_ 'exception))))
            (macro-not-in-compilation-context-exception? _%e201299%_))
          (macro-not-in-compilation-context-exception? _%exn201297%_))))
  (define not-in-compilation-context-exception-arguments
    (lambda (_%exn201293%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201293%_))
          (let ((_%e201295%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201293%_ 'exception))))
            (if (macro-not-in-compilation-context-exception? _%e201295%_)
                (macro-not-in-compilation-context-exception-arguments
                 _%e201295%_)
                (error '"not an instance"
                       'not-in-compilation-context-exception?
                       (cons 'not-in-compilation-context-exception-arguments
                             (cons _%e201295%_ '())))))
          (if (macro-not-in-compilation-context-exception? _%exn201293%_)
              (macro-not-in-compilation-context-exception-arguments
               _%exn201293%_)
              (error '"not an instance"
                     'not-in-compilation-context-exception?
                     (cons 'not-in-compilation-context-exception-arguments
                           (cons _%exn201293%_ '())))))))
  (define not-in-compilation-context-exception-procedure
    (lambda (_%exn201287%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201287%_))
          (let ((_%e201290%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201287%_ 'exception))))
            (if (macro-not-in-compilation-context-exception? _%e201290%_)
                (macro-not-in-compilation-context-exception-procedure
                 _%e201290%_)
                (error '"not an instance"
                       'not-in-compilation-context-exception?
                       (cons 'not-in-compilation-context-exception-procedure
                             (cons _%e201290%_ '())))))
          (if (macro-not-in-compilation-context-exception? _%exn201287%_)
              (macro-not-in-compilation-context-exception-procedure
               _%exn201287%_)
              (error '"not an instance"
                     'not-in-compilation-context-exception?
                     (cons 'not-in-compilation-context-exception-procedure
                           (cons _%exn201287%_ '())))))))
  (define number-of-arguments-limit-exception?
    (lambda (_%exn201283%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201283%_))
          (let ((_%e201285%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201283%_ 'exception))))
            (macro-number-of-arguments-limit-exception? _%e201285%_))
          (macro-number-of-arguments-limit-exception? _%exn201283%_))))
  (define number-of-arguments-limit-exception-arguments
    (lambda (_%exn201279%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201279%_))
          (let ((_%e201281%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201279%_ 'exception))))
            (if (macro-number-of-arguments-limit-exception? _%e201281%_)
                (macro-number-of-arguments-limit-exception-arguments
                 _%e201281%_)
                (error '"not an instance"
                       'number-of-arguments-limit-exception?
                       (cons 'number-of-arguments-limit-exception-arguments
                             (cons _%e201281%_ '())))))
          (if (macro-number-of-arguments-limit-exception? _%exn201279%_)
              (macro-number-of-arguments-limit-exception-arguments
               _%exn201279%_)
              (error '"not an instance"
                     'number-of-arguments-limit-exception?
                     (cons 'number-of-arguments-limit-exception-arguments
                           (cons _%exn201279%_ '())))))))
  (define number-of-arguments-limit-exception-procedure
    (lambda (_%exn201273%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201273%_))
          (let ((_%e201276%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201273%_ 'exception))))
            (if (macro-number-of-arguments-limit-exception? _%e201276%_)
                (macro-number-of-arguments-limit-exception-procedure
                 _%e201276%_)
                (error '"not an instance"
                       'number-of-arguments-limit-exception?
                       (cons 'number-of-arguments-limit-exception-procedure
                             (cons _%e201276%_ '())))))
          (if (macro-number-of-arguments-limit-exception? _%exn201273%_)
              (macro-number-of-arguments-limit-exception-procedure
               _%exn201273%_)
              (error '"not an instance"
                     'number-of-arguments-limit-exception?
                     (cons 'number-of-arguments-limit-exception-procedure
                           (cons _%exn201273%_ '())))))))
  (define os-exception?
    (lambda (_%exn201269%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201269%_))
          (let ((_%e201271%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201269%_ 'exception))))
            (macro-os-exception? _%e201271%_))
          (macro-os-exception? _%exn201269%_))))
  (define os-exception-arguments
    (lambda (_%exn201265%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201265%_))
          (let ((_%e201267%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201265%_ 'exception))))
            (if (macro-os-exception? _%e201267%_)
                (macro-os-exception-arguments _%e201267%_)
                (error '"not an instance"
                       'os-exception?
                       (cons 'os-exception-arguments (cons _%e201267%_ '())))))
          (if (macro-os-exception? _%exn201265%_)
              (macro-os-exception-arguments _%exn201265%_)
              (error '"not an instance"
                     'os-exception?
                     (cons 'os-exception-arguments
                           (cons _%exn201265%_ '())))))))
  (define os-exception-code
    (lambda (_%exn201261%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201261%_))
          (let ((_%e201263%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201261%_ 'exception))))
            (if (macro-os-exception? _%e201263%_)
                (macro-os-exception-code _%e201263%_)
                (error '"not an instance"
                       'os-exception?
                       (cons 'os-exception-code (cons _%e201263%_ '())))))
          (if (macro-os-exception? _%exn201261%_)
              (macro-os-exception-code _%exn201261%_)
              (error '"not an instance"
                     'os-exception?
                     (cons 'os-exception-code (cons _%exn201261%_ '())))))))
  (define os-exception-message
    (lambda (_%exn201257%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201257%_))
          (let ((_%e201259%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201257%_ 'exception))))
            (if (macro-os-exception? _%e201259%_)
                (macro-os-exception-message _%e201259%_)
                (error '"not an instance"
                       'os-exception?
                       (cons 'os-exception-message (cons _%e201259%_ '())))))
          (if (macro-os-exception? _%exn201257%_)
              (macro-os-exception-message _%exn201257%_)
              (error '"not an instance"
                     'os-exception?
                     (cons 'os-exception-message (cons _%exn201257%_ '())))))))
  (define os-exception-procedure
    (lambda (_%exn201251%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201251%_))
          (let ((_%e201254%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201251%_ 'exception))))
            (if (macro-os-exception? _%e201254%_)
                (macro-os-exception-procedure _%e201254%_)
                (error '"not an instance"
                       'os-exception?
                       (cons 'os-exception-procedure (cons _%e201254%_ '())))))
          (if (macro-os-exception? _%exn201251%_)
              (macro-os-exception-procedure _%exn201251%_)
              (error '"not an instance"
                     'os-exception?
                     (cons 'os-exception-procedure
                           (cons _%exn201251%_ '())))))))
  (define permission-denied-exception?
    (lambda (_%exn201247%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201247%_))
          (let ((_%e201249%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201247%_ 'exception))))
            (macro-permission-denied-exception? _%e201249%_))
          (macro-permission-denied-exception? _%exn201247%_))))
  (define permission-denied-exception-arguments
    (lambda (_%exn201243%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201243%_))
          (let ((_%e201245%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201243%_ 'exception))))
            (if (macro-permission-denied-exception? _%e201245%_)
                (macro-permission-denied-exception-arguments _%e201245%_)
                (error '"not an instance"
                       'permission-denied-exception?
                       (cons 'permission-denied-exception-arguments
                             (cons _%e201245%_ '())))))
          (if (macro-permission-denied-exception? _%exn201243%_)
              (macro-permission-denied-exception-arguments _%exn201243%_)
              (error '"not an instance"
                     'permission-denied-exception?
                     (cons 'permission-denied-exception-arguments
                           (cons _%exn201243%_ '())))))))
  (define permission-denied-exception-procedure
    (lambda (_%exn201237%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201237%_))
          (let ((_%e201240%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201237%_ 'exception))))
            (if (macro-permission-denied-exception? _%e201240%_)
                (macro-permission-denied-exception-procedure _%e201240%_)
                (error '"not an instance"
                       'permission-denied-exception?
                       (cons 'permission-denied-exception-procedure
                             (cons _%e201240%_ '())))))
          (if (macro-permission-denied-exception? _%exn201237%_)
              (macro-permission-denied-exception-procedure _%exn201237%_)
              (error '"not an instance"
                     'permission-denied-exception?
                     (cons 'permission-denied-exception-procedure
                           (cons _%exn201237%_ '())))))))
  (define range-exception?
    (lambda (_%exn201233%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201233%_))
          (let ((_%e201235%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201233%_ 'exception))))
            (macro-range-exception? _%e201235%_))
          (macro-range-exception? _%exn201233%_))))
  (define range-exception-arg-id
    (lambda (_%exn201229%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201229%_))
          (let ((_%e201231%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201229%_ 'exception))))
            (if (macro-range-exception? _%e201231%_)
                (macro-range-exception-arg-id _%e201231%_)
                (error '"not an instance"
                       'range-exception?
                       (cons 'range-exception-arg-id (cons _%e201231%_ '())))))
          (if (macro-range-exception? _%exn201229%_)
              (macro-range-exception-arg-id _%exn201229%_)
              (error '"not an instance"
                     'range-exception?
                     (cons 'range-exception-arg-id
                           (cons _%exn201229%_ '())))))))
  (define range-exception-arguments
    (lambda (_%exn201225%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201225%_))
          (let ((_%e201227%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201225%_ 'exception))))
            (if (macro-range-exception? _%e201227%_)
                (macro-range-exception-arguments _%e201227%_)
                (error '"not an instance"
                       'range-exception?
                       (cons 'range-exception-arguments
                             (cons _%e201227%_ '())))))
          (if (macro-range-exception? _%exn201225%_)
              (macro-range-exception-arguments _%exn201225%_)
              (error '"not an instance"
                     'range-exception?
                     (cons 'range-exception-arguments
                           (cons _%exn201225%_ '())))))))
  (define range-exception-procedure
    (lambda (_%exn201219%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201219%_))
          (let ((_%e201222%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201219%_ 'exception))))
            (if (macro-range-exception? _%e201222%_)
                (macro-range-exception-procedure _%e201222%_)
                (error '"not an instance"
                       'range-exception?
                       (cons 'range-exception-procedure
                             (cons _%e201222%_ '())))))
          (if (macro-range-exception? _%exn201219%_)
              (macro-range-exception-procedure _%exn201219%_)
              (error '"not an instance"
                     'range-exception?
                     (cons 'range-exception-procedure
                           (cons _%exn201219%_ '())))))))
  (define rpc-remote-error-exception?
    (lambda (_%exn201215%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201215%_))
          (let ((_%e201217%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201215%_ 'exception))))
            (macro-rpc-remote-error-exception? _%e201217%_))
          (macro-rpc-remote-error-exception? _%exn201215%_))))
  (define rpc-remote-error-exception-arguments
    (lambda (_%exn201211%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201211%_))
          (let ((_%e201213%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201211%_ 'exception))))
            (if (macro-rpc-remote-error-exception? _%e201213%_)
                (macro-rpc-remote-error-exception-arguments _%e201213%_)
                (error '"not an instance"
                       'rpc-remote-error-exception?
                       (cons 'rpc-remote-error-exception-arguments
                             (cons _%e201213%_ '())))))
          (if (macro-rpc-remote-error-exception? _%exn201211%_)
              (macro-rpc-remote-error-exception-arguments _%exn201211%_)
              (error '"not an instance"
                     'rpc-remote-error-exception?
                     (cons 'rpc-remote-error-exception-arguments
                           (cons _%exn201211%_ '())))))))
  (define rpc-remote-error-exception-message
    (lambda (_%exn201207%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201207%_))
          (let ((_%e201209%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201207%_ 'exception))))
            (if (macro-rpc-remote-error-exception? _%e201209%_)
                (macro-rpc-remote-error-exception-message _%e201209%_)
                (error '"not an instance"
                       'rpc-remote-error-exception?
                       (cons 'rpc-remote-error-exception-message
                             (cons _%e201209%_ '())))))
          (if (macro-rpc-remote-error-exception? _%exn201207%_)
              (macro-rpc-remote-error-exception-message _%exn201207%_)
              (error '"not an instance"
                     'rpc-remote-error-exception?
                     (cons 'rpc-remote-error-exception-message
                           (cons _%exn201207%_ '())))))))
  (define rpc-remote-error-exception-procedure
    (lambda (_%exn201201%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201201%_))
          (let ((_%e201204%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201201%_ 'exception))))
            (if (macro-rpc-remote-error-exception? _%e201204%_)
                (macro-rpc-remote-error-exception-procedure _%e201204%_)
                (error '"not an instance"
                       'rpc-remote-error-exception?
                       (cons 'rpc-remote-error-exception-procedure
                             (cons _%e201204%_ '())))))
          (if (macro-rpc-remote-error-exception? _%exn201201%_)
              (macro-rpc-remote-error-exception-procedure _%exn201201%_)
              (error '"not an instance"
                     'rpc-remote-error-exception?
                     (cons 'rpc-remote-error-exception-procedure
                           (cons _%exn201201%_ '())))))))
  (define scheduler-exception?
    (lambda (_%exn201197%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201197%_))
          (let ((_%e201199%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201197%_ 'exception))))
            (macro-scheduler-exception? _%e201199%_))
          (macro-scheduler-exception? _%exn201197%_))))
  (define scheduler-exception-reason
    (lambda (_%exn201191%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201191%_))
          (let ((_%e201194%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201191%_ 'exception))))
            (if (macro-scheduler-exception? _%e201194%_)
                (macro-scheduler-exception-reason _%e201194%_)
                (error '"not an instance"
                       'scheduler-exception?
                       (cons 'scheduler-exception-reason
                             (cons _%e201194%_ '())))))
          (if (macro-scheduler-exception? _%exn201191%_)
              (macro-scheduler-exception-reason _%exn201191%_)
              (error '"not an instance"
                     'scheduler-exception?
                     (cons 'scheduler-exception-reason
                           (cons _%exn201191%_ '())))))))
  (define sfun-conversion-exception?
    (lambda (_%exn201187%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201187%_))
          (let ((_%e201189%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201187%_ 'exception))))
            (macro-sfun-conversion-exception? _%e201189%_))
          (macro-sfun-conversion-exception? _%exn201187%_))))
  (define sfun-conversion-exception-arguments
    (lambda (_%exn201183%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201183%_))
          (let ((_%e201185%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201183%_ 'exception))))
            (if (macro-sfun-conversion-exception? _%e201185%_)
                (macro-sfun-conversion-exception-arguments _%e201185%_)
                (error '"not an instance"
                       'sfun-conversion-exception?
                       (cons 'sfun-conversion-exception-arguments
                             (cons _%e201185%_ '())))))
          (if (macro-sfun-conversion-exception? _%exn201183%_)
              (macro-sfun-conversion-exception-arguments _%exn201183%_)
              (error '"not an instance"
                     'sfun-conversion-exception?
                     (cons 'sfun-conversion-exception-arguments
                           (cons _%exn201183%_ '())))))))
  (define sfun-conversion-exception-code
    (lambda (_%exn201179%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201179%_))
          (let ((_%e201181%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201179%_ 'exception))))
            (if (macro-sfun-conversion-exception? _%e201181%_)
                (macro-sfun-conversion-exception-code _%e201181%_)
                (error '"not an instance"
                       'sfun-conversion-exception?
                       (cons 'sfun-conversion-exception-code
                             (cons _%e201181%_ '())))))
          (if (macro-sfun-conversion-exception? _%exn201179%_)
              (macro-sfun-conversion-exception-code _%exn201179%_)
              (error '"not an instance"
                     'sfun-conversion-exception?
                     (cons 'sfun-conversion-exception-code
                           (cons _%exn201179%_ '())))))))
  (define sfun-conversion-exception-message
    (lambda (_%exn201175%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201175%_))
          (let ((_%e201177%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201175%_ 'exception))))
            (if (macro-sfun-conversion-exception? _%e201177%_)
                (macro-sfun-conversion-exception-message _%e201177%_)
                (error '"not an instance"
                       'sfun-conversion-exception?
                       (cons 'sfun-conversion-exception-message
                             (cons _%e201177%_ '())))))
          (if (macro-sfun-conversion-exception? _%exn201175%_)
              (macro-sfun-conversion-exception-message _%exn201175%_)
              (error '"not an instance"
                     'sfun-conversion-exception?
                     (cons 'sfun-conversion-exception-message
                           (cons _%exn201175%_ '())))))))
  (define sfun-conversion-exception-procedure
    (lambda (_%exn201169%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201169%_))
          (let ((_%e201172%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201169%_ 'exception))))
            (if (macro-sfun-conversion-exception? _%e201172%_)
                (macro-sfun-conversion-exception-procedure _%e201172%_)
                (error '"not an instance"
                       'sfun-conversion-exception?
                       (cons 'sfun-conversion-exception-procedure
                             (cons _%e201172%_ '())))))
          (if (macro-sfun-conversion-exception? _%exn201169%_)
              (macro-sfun-conversion-exception-procedure _%exn201169%_)
              (error '"not an instance"
                     'sfun-conversion-exception?
                     (cons 'sfun-conversion-exception-procedure
                           (cons _%exn201169%_ '())))))))
  (define stack-overflow-exception?
    (lambda (_%exn201163%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201163%_))
          (let ((_%e201166%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201163%_ 'exception))))
            (macro-stack-overflow-exception? _%e201166%_))
          (macro-stack-overflow-exception? _%exn201163%_))))
  (define started-thread-exception?
    (lambda (_%exn201159%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201159%_))
          (let ((_%e201161%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201159%_ 'exception))))
            (macro-started-thread-exception? _%e201161%_))
          (macro-started-thread-exception? _%exn201159%_))))
  (define started-thread-exception-arguments
    (lambda (_%exn201155%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201155%_))
          (let ((_%e201157%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201155%_ 'exception))))
            (if (macro-started-thread-exception? _%e201157%_)
                (macro-started-thread-exception-arguments _%e201157%_)
                (error '"not an instance"
                       'started-thread-exception?
                       (cons 'started-thread-exception-arguments
                             (cons _%e201157%_ '())))))
          (if (macro-started-thread-exception? _%exn201155%_)
              (macro-started-thread-exception-arguments _%exn201155%_)
              (error '"not an instance"
                     'started-thread-exception?
                     (cons 'started-thread-exception-arguments
                           (cons _%exn201155%_ '())))))))
  (define started-thread-exception-procedure
    (lambda (_%exn201149%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201149%_))
          (let ((_%e201152%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201149%_ 'exception))))
            (if (macro-started-thread-exception? _%e201152%_)
                (macro-started-thread-exception-procedure _%e201152%_)
                (error '"not an instance"
                       'started-thread-exception?
                       (cons 'started-thread-exception-procedure
                             (cons _%e201152%_ '())))))
          (if (macro-started-thread-exception? _%exn201149%_)
              (macro-started-thread-exception-procedure _%exn201149%_)
              (error '"not an instance"
                     'started-thread-exception?
                     (cons 'started-thread-exception-procedure
                           (cons _%exn201149%_ '())))))))
  (define terminated-thread-exception?
    (lambda (_%exn201145%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201145%_))
          (let ((_%e201147%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201145%_ 'exception))))
            (macro-terminated-thread-exception? _%e201147%_))
          (macro-terminated-thread-exception? _%exn201145%_))))
  (define terminated-thread-exception-arguments
    (lambda (_%exn201141%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201141%_))
          (let ((_%e201143%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201141%_ 'exception))))
            (if (macro-terminated-thread-exception? _%e201143%_)
                (macro-terminated-thread-exception-arguments _%e201143%_)
                (error '"not an instance"
                       'terminated-thread-exception?
                       (cons 'terminated-thread-exception-arguments
                             (cons _%e201143%_ '())))))
          (if (macro-terminated-thread-exception? _%exn201141%_)
              (macro-terminated-thread-exception-arguments _%exn201141%_)
              (error '"not an instance"
                     'terminated-thread-exception?
                     (cons 'terminated-thread-exception-arguments
                           (cons _%exn201141%_ '())))))))
  (define terminated-thread-exception-procedure
    (lambda (_%exn201135%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201135%_))
          (let ((_%e201138%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201135%_ 'exception))))
            (if (macro-terminated-thread-exception? _%e201138%_)
                (macro-terminated-thread-exception-procedure _%e201138%_)
                (error '"not an instance"
                       'terminated-thread-exception?
                       (cons 'terminated-thread-exception-procedure
                             (cons _%e201138%_ '())))))
          (if (macro-terminated-thread-exception? _%exn201135%_)
              (macro-terminated-thread-exception-procedure _%exn201135%_)
              (error '"not an instance"
                     'terminated-thread-exception?
                     (cons 'terminated-thread-exception-procedure
                           (cons _%exn201135%_ '())))))))
  (define type-exception?
    (lambda (_%exn201131%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201131%_))
          (let ((_%e201133%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201131%_ 'exception))))
            (macro-type-exception? _%e201133%_))
          (macro-type-exception? _%exn201131%_))))
  (define type-exception-arg-id
    (lambda (_%exn201127%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201127%_))
          (let ((_%e201129%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201127%_ 'exception))))
            (if (macro-type-exception? _%e201129%_)
                (macro-type-exception-arg-id _%e201129%_)
                (error '"not an instance"
                       'type-exception?
                       (cons 'type-exception-arg-id (cons _%e201129%_ '())))))
          (if (macro-type-exception? _%exn201127%_)
              (macro-type-exception-arg-id _%exn201127%_)
              (error '"not an instance"
                     'type-exception?
                     (cons 'type-exception-arg-id
                           (cons _%exn201127%_ '())))))))
  (define type-exception-arguments
    (lambda (_%exn201123%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201123%_))
          (let ((_%e201125%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201123%_ 'exception))))
            (if (macro-type-exception? _%e201125%_)
                (macro-type-exception-arguments _%e201125%_)
                (error '"not an instance"
                       'type-exception?
                       (cons 'type-exception-arguments
                             (cons _%e201125%_ '())))))
          (if (macro-type-exception? _%exn201123%_)
              (macro-type-exception-arguments _%exn201123%_)
              (error '"not an instance"
                     'type-exception?
                     (cons 'type-exception-arguments
                           (cons _%exn201123%_ '())))))))
  (define type-exception-procedure
    (lambda (_%exn201119%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201119%_))
          (let ((_%e201121%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201119%_ 'exception))))
            (if (macro-type-exception? _%e201121%_)
                (macro-type-exception-procedure _%e201121%_)
                (error '"not an instance"
                       'type-exception?
                       (cons 'type-exception-procedure
                             (cons _%e201121%_ '())))))
          (if (macro-type-exception? _%exn201119%_)
              (macro-type-exception-procedure _%exn201119%_)
              (error '"not an instance"
                     'type-exception?
                     (cons 'type-exception-procedure
                           (cons _%exn201119%_ '())))))))
  (define type-exception-type-id
    (lambda (_%exn201113%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201113%_))
          (let ((_%e201116%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201113%_ 'exception))))
            (if (macro-type-exception? _%e201116%_)
                (macro-type-exception-type-id _%e201116%_)
                (error '"not an instance"
                       'type-exception?
                       (cons 'type-exception-type-id (cons _%e201116%_ '())))))
          (if (macro-type-exception? _%exn201113%_)
              (macro-type-exception-type-id _%exn201113%_)
              (error '"not an instance"
                     'type-exception?
                     (cons 'type-exception-type-id
                           (cons _%exn201113%_ '())))))))
  (define unbound-global-exception?
    (lambda (_%exn201109%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201109%_))
          (let ((_%e201111%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201109%_ 'exception))))
            (macro-unbound-global-exception? _%e201111%_))
          (macro-unbound-global-exception? _%exn201109%_))))
  (define unbound-global-exception-code
    (lambda (_%exn201105%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201105%_))
          (let ((_%e201107%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201105%_ 'exception))))
            (if (macro-unbound-global-exception? _%e201107%_)
                (macro-unbound-global-exception-code _%e201107%_)
                (error '"not an instance"
                       'unbound-global-exception?
                       (cons 'unbound-global-exception-code
                             (cons _%e201107%_ '())))))
          (if (macro-unbound-global-exception? _%exn201105%_)
              (macro-unbound-global-exception-code _%exn201105%_)
              (error '"not an instance"
                     'unbound-global-exception?
                     (cons 'unbound-global-exception-code
                           (cons _%exn201105%_ '())))))))
  (define unbound-global-exception-rte
    (lambda (_%exn201101%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201101%_))
          (let ((_%e201103%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201101%_ 'exception))))
            (if (macro-unbound-global-exception? _%e201103%_)
                (macro-unbound-global-exception-rte _%e201103%_)
                (error '"not an instance"
                       'unbound-global-exception?
                       (cons 'unbound-global-exception-rte
                             (cons _%e201103%_ '())))))
          (if (macro-unbound-global-exception? _%exn201101%_)
              (macro-unbound-global-exception-rte _%exn201101%_)
              (error '"not an instance"
                     'unbound-global-exception?
                     (cons 'unbound-global-exception-rte
                           (cons _%exn201101%_ '())))))))
  (define unbound-global-exception-variable
    (lambda (_%exn201095%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201095%_))
          (let ((_%e201098%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201095%_ 'exception))))
            (if (macro-unbound-global-exception? _%e201098%_)
                (macro-unbound-global-exception-variable _%e201098%_)
                (error '"not an instance"
                       'unbound-global-exception?
                       (cons 'unbound-global-exception-variable
                             (cons _%e201098%_ '())))))
          (if (macro-unbound-global-exception? _%exn201095%_)
              (macro-unbound-global-exception-variable _%exn201095%_)
              (error '"not an instance"
                     'unbound-global-exception?
                     (cons 'unbound-global-exception-variable
                           (cons _%exn201095%_ '())))))))
  (define unbound-key-exception?
    (lambda (_%exn201091%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201091%_))
          (let ((_%e201093%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201091%_ 'exception))))
            (macro-unbound-key-exception? _%e201093%_))
          (macro-unbound-key-exception? _%exn201091%_))))
  (define unbound-key-exception-arguments
    (lambda (_%exn201087%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201087%_))
          (let ((_%e201089%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201087%_ 'exception))))
            (if (macro-unbound-key-exception? _%e201089%_)
                (macro-unbound-key-exception-arguments _%e201089%_)
                (error '"not an instance"
                       'unbound-key-exception?
                       (cons 'unbound-key-exception-arguments
                             (cons _%e201089%_ '())))))
          (if (macro-unbound-key-exception? _%exn201087%_)
              (macro-unbound-key-exception-arguments _%exn201087%_)
              (error '"not an instance"
                     'unbound-key-exception?
                     (cons 'unbound-key-exception-arguments
                           (cons _%exn201087%_ '())))))))
  (define unbound-key-exception-procedure
    (lambda (_%exn201081%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201081%_))
          (let ((_%e201084%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201081%_ 'exception))))
            (if (macro-unbound-key-exception? _%e201084%_)
                (macro-unbound-key-exception-procedure _%e201084%_)
                (error '"not an instance"
                       'unbound-key-exception?
                       (cons 'unbound-key-exception-procedure
                             (cons _%e201084%_ '())))))
          (if (macro-unbound-key-exception? _%exn201081%_)
              (macro-unbound-key-exception-procedure _%exn201081%_)
              (error '"not an instance"
                     'unbound-key-exception?
                     (cons 'unbound-key-exception-procedure
                           (cons _%exn201081%_ '())))))))
  (define unbound-os-environment-variable-exception?
    (lambda (_%exn201077%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201077%_))
          (let ((_%e201079%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201077%_ 'exception))))
            (macro-unbound-os-environment-variable-exception? _%e201079%_))
          (macro-unbound-os-environment-variable-exception? _%exn201077%_))))
  (define unbound-os-environment-variable-exception-arguments
    (lambda (_%exn201073%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201073%_))
          (let ((_%e201075%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201073%_ 'exception))))
            (if (macro-unbound-os-environment-variable-exception? _%e201075%_)
                (macro-unbound-os-environment-variable-exception-arguments
                 _%e201075%_)
                (error '"not an instance"
                       'unbound-os-environment-variable-exception?
                       (cons 'unbound-os-environment-variable-exception-arguments
                             (cons _%e201075%_ '())))))
          (if (macro-unbound-os-environment-variable-exception? _%exn201073%_)
              (macro-unbound-os-environment-variable-exception-arguments
               _%exn201073%_)
              (error '"not an instance"
                     'unbound-os-environment-variable-exception?
                     (cons 'unbound-os-environment-variable-exception-arguments
                           (cons _%exn201073%_ '())))))))
  (define unbound-os-environment-variable-exception-procedure
    (lambda (_%exn201067%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201067%_))
          (let ((_%e201070%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201067%_ 'exception))))
            (if (macro-unbound-os-environment-variable-exception? _%e201070%_)
                (macro-unbound-os-environment-variable-exception-procedure
                 _%e201070%_)
                (error '"not an instance"
                       'unbound-os-environment-variable-exception?
                       (cons 'unbound-os-environment-variable-exception-procedure
                             (cons _%e201070%_ '())))))
          (if (macro-unbound-os-environment-variable-exception? _%exn201067%_)
              (macro-unbound-os-environment-variable-exception-procedure
               _%exn201067%_)
              (error '"not an instance"
                     'unbound-os-environment-variable-exception?
                     (cons 'unbound-os-environment-variable-exception-procedure
                           (cons _%exn201067%_ '())))))))
  (define unbound-serial-number-exception?
    (lambda (_%exn201063%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201063%_))
          (let ((_%e201065%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201063%_ 'exception))))
            (macro-unbound-serial-number-exception? _%e201065%_))
          (macro-unbound-serial-number-exception? _%exn201063%_))))
  (define unbound-serial-number-exception-arguments
    (lambda (_%exn201059%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201059%_))
          (let ((_%e201061%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201059%_ 'exception))))
            (if (macro-unbound-serial-number-exception? _%e201061%_)
                (macro-unbound-serial-number-exception-arguments _%e201061%_)
                (error '"not an instance"
                       'unbound-serial-number-exception?
                       (cons 'unbound-serial-number-exception-arguments
                             (cons _%e201061%_ '())))))
          (if (macro-unbound-serial-number-exception? _%exn201059%_)
              (macro-unbound-serial-number-exception-arguments _%exn201059%_)
              (error '"not an instance"
                     'unbound-serial-number-exception?
                     (cons 'unbound-serial-number-exception-arguments
                           (cons _%exn201059%_ '())))))))
  (define unbound-serial-number-exception-procedure
    (lambda (_%exn201053%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201053%_))
          (let ((_%e201056%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201053%_ 'exception))))
            (if (macro-unbound-serial-number-exception? _%e201056%_)
                (macro-unbound-serial-number-exception-procedure _%e201056%_)
                (error '"not an instance"
                       'unbound-serial-number-exception?
                       (cons 'unbound-serial-number-exception-procedure
                             (cons _%e201056%_ '())))))
          (if (macro-unbound-serial-number-exception? _%exn201053%_)
              (macro-unbound-serial-number-exception-procedure _%exn201053%_)
              (error '"not an instance"
                     'unbound-serial-number-exception?
                     (cons 'unbound-serial-number-exception-procedure
                           (cons _%exn201053%_ '())))))))
  (define uncaught-exception?
    (lambda (_%exn201049%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201049%_))
          (let ((_%e201051%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201049%_ 'exception))))
            (macro-uncaught-exception? _%e201051%_))
          (macro-uncaught-exception? _%exn201049%_))))
  (define uncaught-exception-arguments
    (lambda (_%exn201045%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201045%_))
          (let ((_%e201047%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201045%_ 'exception))))
            (if (macro-uncaught-exception? _%e201047%_)
                (macro-uncaught-exception-arguments _%e201047%_)
                (error '"not an instance"
                       'uncaught-exception?
                       (cons 'uncaught-exception-arguments
                             (cons _%e201047%_ '())))))
          (if (macro-uncaught-exception? _%exn201045%_)
              (macro-uncaught-exception-arguments _%exn201045%_)
              (error '"not an instance"
                     'uncaught-exception?
                     (cons 'uncaught-exception-arguments
                           (cons _%exn201045%_ '())))))))
  (define uncaught-exception-procedure
    (lambda (_%exn201041%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201041%_))
          (let ((_%e201043%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201041%_ 'exception))))
            (if (macro-uncaught-exception? _%e201043%_)
                (macro-uncaught-exception-procedure _%e201043%_)
                (error '"not an instance"
                       'uncaught-exception?
                       (cons 'uncaught-exception-procedure
                             (cons _%e201043%_ '())))))
          (if (macro-uncaught-exception? _%exn201041%_)
              (macro-uncaught-exception-procedure _%exn201041%_)
              (error '"not an instance"
                     'uncaught-exception?
                     (cons 'uncaught-exception-procedure
                           (cons _%exn201041%_ '())))))))
  (define uncaught-exception-reason
    (lambda (_%exn201035%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201035%_))
          (let ((_%e201038%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201035%_ 'exception))))
            (if (macro-uncaught-exception? _%e201038%_)
                (macro-uncaught-exception-reason _%e201038%_)
                (error '"not an instance"
                       'uncaught-exception?
                       (cons 'uncaught-exception-reason
                             (cons _%e201038%_ '())))))
          (if (macro-uncaught-exception? _%exn201035%_)
              (macro-uncaught-exception-reason _%exn201035%_)
              (error '"not an instance"
                     'uncaught-exception?
                     (cons 'uncaught-exception-reason
                           (cons _%exn201035%_ '())))))))
  (define uninitialized-thread-exception?
    (lambda (_%exn201031%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201031%_))
          (let ((_%e201033%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201031%_ 'exception))))
            (macro-uninitialized-thread-exception? _%e201033%_))
          (macro-uninitialized-thread-exception? _%exn201031%_))))
  (define uninitialized-thread-exception-arguments
    (lambda (_%exn201027%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201027%_))
          (let ((_%e201029%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201027%_ 'exception))))
            (if (macro-uninitialized-thread-exception? _%e201029%_)
                (macro-uninitialized-thread-exception-arguments _%e201029%_)
                (error '"not an instance"
                       'uninitialized-thread-exception?
                       (cons 'uninitialized-thread-exception-arguments
                             (cons _%e201029%_ '())))))
          (if (macro-uninitialized-thread-exception? _%exn201027%_)
              (macro-uninitialized-thread-exception-arguments _%exn201027%_)
              (error '"not an instance"
                     'uninitialized-thread-exception?
                     (cons 'uninitialized-thread-exception-arguments
                           (cons _%exn201027%_ '())))))))
  (define uninitialized-thread-exception-procedure
    (lambda (_%exn201021%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201021%_))
          (let ((_%e201024%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201021%_ 'exception))))
            (if (macro-uninitialized-thread-exception? _%e201024%_)
                (macro-uninitialized-thread-exception-procedure _%e201024%_)
                (error '"not an instance"
                       'uninitialized-thread-exception?
                       (cons 'uninitialized-thread-exception-procedure
                             (cons _%e201024%_ '())))))
          (if (macro-uninitialized-thread-exception? _%exn201021%_)
              (macro-uninitialized-thread-exception-procedure _%exn201021%_)
              (error '"not an instance"
                     'uninitialized-thread-exception?
                     (cons 'uninitialized-thread-exception-procedure
                           (cons _%exn201021%_ '())))))))
  (define unknown-keyword-argument-exception?
    (lambda (_%exn201017%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201017%_))
          (let ((_%e201019%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201017%_ 'exception))))
            (macro-unknown-keyword-argument-exception? _%e201019%_))
          (macro-unknown-keyword-argument-exception? _%exn201017%_))))
  (define unknown-keyword-argument-exception-arguments
    (lambda (_%exn201013%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201013%_))
          (let ((_%e201015%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201013%_ 'exception))))
            (if (macro-unknown-keyword-argument-exception? _%e201015%_)
                (macro-unknown-keyword-argument-exception-arguments
                 _%e201015%_)
                (error '"not an instance"
                       'unknown-keyword-argument-exception?
                       (cons 'unknown-keyword-argument-exception-arguments
                             (cons _%e201015%_ '())))))
          (if (macro-unknown-keyword-argument-exception? _%exn201013%_)
              (macro-unknown-keyword-argument-exception-arguments
               _%exn201013%_)
              (error '"not an instance"
                     'unknown-keyword-argument-exception?
                     (cons 'unknown-keyword-argument-exception-arguments
                           (cons _%exn201013%_ '())))))))
  (define unknown-keyword-argument-exception-procedure
    (lambda (_%exn201007%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201007%_))
          (let ((_%e201010%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201007%_ 'exception))))
            (if (macro-unknown-keyword-argument-exception? _%e201010%_)
                (macro-unknown-keyword-argument-exception-procedure
                 _%e201010%_)
                (error '"not an instance"
                       'unknown-keyword-argument-exception?
                       (cons 'unknown-keyword-argument-exception-procedure
                             (cons _%e201010%_ '())))))
          (if (macro-unknown-keyword-argument-exception? _%exn201007%_)
              (macro-unknown-keyword-argument-exception-procedure
               _%exn201007%_)
              (error '"not an instance"
                     'unknown-keyword-argument-exception?
                     (cons 'unknown-keyword-argument-exception-procedure
                           (cons _%exn201007%_ '())))))))
  (define unterminated-process-exception?
    (lambda (_%exn201003%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201003%_))
          (let ((_%e201005%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201003%_ 'exception))))
            (macro-unterminated-process-exception? _%e201005%_))
          (macro-unterminated-process-exception? _%exn201003%_))))
  (define unterminated-process-exception-arguments
    (lambda (_%exn200999%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200999%_))
          (let ((_%e201001%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200999%_ 'exception))))
            (if (macro-unterminated-process-exception? _%e201001%_)
                (macro-unterminated-process-exception-arguments _%e201001%_)
                (error '"not an instance"
                       'unterminated-process-exception?
                       (cons 'unterminated-process-exception-arguments
                             (cons _%e201001%_ '())))))
          (if (macro-unterminated-process-exception? _%exn200999%_)
              (macro-unterminated-process-exception-arguments _%exn200999%_)
              (error '"not an instance"
                     'unterminated-process-exception?
                     (cons 'unterminated-process-exception-arguments
                           (cons _%exn200999%_ '())))))))
  (define unterminated-process-exception-procedure
    (lambda (_%exn200993%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200993%_))
          (let ((_%e200996%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200993%_ 'exception))))
            (if (macro-unterminated-process-exception? _%e200996%_)
                (macro-unterminated-process-exception-procedure _%e200996%_)
                (error '"not an instance"
                       'unterminated-process-exception?
                       (cons 'unterminated-process-exception-procedure
                             (cons _%e200996%_ '())))))
          (if (macro-unterminated-process-exception? _%exn200993%_)
              (macro-unterminated-process-exception-procedure _%exn200993%_)
              (error '"not an instance"
                     'unterminated-process-exception?
                     (cons 'unterminated-process-exception-procedure
                           (cons _%exn200993%_ '())))))))
  (define wrong-number-of-arguments-exception?
    (lambda (_%exn200989%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200989%_))
          (let ((_%e200991%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200989%_ 'exception))))
            (macro-wrong-number-of-arguments-exception? _%e200991%_))
          (macro-wrong-number-of-arguments-exception? _%exn200989%_))))
  (define wrong-number-of-arguments-exception-arguments
    (lambda (_%exn200985%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200985%_))
          (let ((_%e200987%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200985%_ 'exception))))
            (if (macro-wrong-number-of-arguments-exception? _%e200987%_)
                (macro-wrong-number-of-arguments-exception-arguments
                 _%e200987%_)
                (error '"not an instance"
                       'wrong-number-of-arguments-exception?
                       (cons 'wrong-number-of-arguments-exception-arguments
                             (cons _%e200987%_ '())))))
          (if (macro-wrong-number-of-arguments-exception? _%exn200985%_)
              (macro-wrong-number-of-arguments-exception-arguments
               _%exn200985%_)
              (error '"not an instance"
                     'wrong-number-of-arguments-exception?
                     (cons 'wrong-number-of-arguments-exception-arguments
                           (cons _%exn200985%_ '())))))))
  (define wrong-number-of-arguments-exception-procedure
    (lambda (_%exn200979%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200979%_))
          (let ((_%e200982%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200979%_ 'exception))))
            (if (macro-wrong-number-of-arguments-exception? _%e200982%_)
                (macro-wrong-number-of-arguments-exception-procedure
                 _%e200982%_)
                (error '"not an instance"
                       'wrong-number-of-arguments-exception?
                       (cons 'wrong-number-of-arguments-exception-procedure
                             (cons _%e200982%_ '())))))
          (if (macro-wrong-number-of-arguments-exception? _%exn200979%_)
              (macro-wrong-number-of-arguments-exception-procedure
               _%exn200979%_)
              (error '"not an instance"
                     'wrong-number-of-arguments-exception?
                     (cons 'wrong-number-of-arguments-exception-procedure
                           (cons _%exn200979%_ '())))))))
  (define wrong-number-of-values-exception?
    (lambda (_%exn200975%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200975%_))
          (let ((_%e200977%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200975%_ 'exception))))
            (macro-wrong-number-of-values-exception? _%e200977%_))
          (macro-wrong-number-of-values-exception? _%exn200975%_))))
  (define wrong-number-of-values-exception-vals
    (lambda (_%exn200969%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200969%_))
          (let ((_%e200972%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200969%_ 'exception))))
            (if (macro-wrong-number-of-values-exception? _%e200972%_)
                (macro-wrong-number-of-values-exception-vals _%e200972%_)
                (error '"not an instance"
                       'wrong-number-of-values-exception?
                       (cons 'wrong-number-of-values-exception-vals
                             (cons _%e200972%_ '())))))
          (if (macro-wrong-number-of-values-exception? _%exn200969%_)
              (macro-wrong-number-of-values-exception-vals _%exn200969%_)
              (error '"not an instance"
                     'wrong-number-of-values-exception?
                     (cons 'wrong-number-of-values-exception-vals
                           (cons _%exn200969%_ '())))))))
  (define wrong-processor-c-return-exception?
    (lambda (_%exn200963%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200963%_))
          (let ((_%e200966%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200963%_ 'exception))))
            (macro-wrong-processor-c-return-exception? _%e200966%_))
          (macro-wrong-processor-c-return-exception? _%exn200963%_)))))
