(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define Exception::t
    (let ((__tmp202385 (list)))
      (##fast-call
       make-class-type
       'Exception::t
       'Exception
       __tmp202385
       '()
       '()
       '#f)))
  (define Exception?
    (let () (##fast-call __make-class-predicate Exception::t)))
  (define make-Exception
    (lambda _%$args202311%_
      (##apply make-instance Exception::t _%$args202311%_)))
  (define StackTrace::t
    (let ((__tmp202386 (list)))
      (##fast-call
       make-class-type
       'StackTrace::t
       'StackTrace
       __tmp202386
       '(continuation)
       '((transparent: . #t))
       '#f)))
  (define StackTrace?
    (let () (##fast-call __make-class-predicate StackTrace::t)))
  (define make-StackTrace
    (lambda _%$args202308%_
      (##apply make-instance StackTrace::t _%$args202308%_)))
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
    (let ((__tmp202387 (list StackTrace::t Exception::t)))
      (##fast-call
       make-class-type
       'Error::t
       'Error
       __tmp202387
       '(message irritants where)
       '((transparent: . #t))
       ':init!)))
  (define Error? (let () (##fast-call __make-class-predicate Error::t)))
  (define make-Error
    (lambda _%$args202305%_ (##apply make-instance Error::t _%$args202305%_)))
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
    (let ((__tmp202388 (list Error::t)))
      (##fast-call
       make-class-type
       'ContractViolation::t
       'ContractViolation
       __tmp202388
       '()
       '()
       ':init!)))
  (define ContractViolation?
    (let () (##fast-call __make-class-predicate ContractViolation::t)))
  (define make-ContractViolation
    (lambda _%$args202302%_
      (##apply make-instance ContractViolation::t _%$args202302%_)))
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
    (let ((__tmp202389 (list StackTrace::t Exception::t)))
      (##fast-call
       make-class-type
       'RuntimeException::t
       'RuntimeException
       __tmp202389
       '(exception)
       '((transparent: . #t))
       '#f)))
  (define RuntimeException?
    (let () (##fast-call __make-class-predicate RuntimeException::t)))
  (define make-RuntimeException
    (lambda _%$args202299%_
      (##apply make-instance RuntimeException::t _%$args202299%_)))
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
    (lambda (_%exn202294%_ _%continue202295%_)
      (let ((_%exn202297%_ (wrap-runtime-exception _%exn202294%_)))
        (##repl-exception-handler-hook _%exn202297%_ _%continue202295%_))))
  (##primordial-exception-handler-hook-set! gerbil-exception-handler-hook)
  (define raise
    (lambda (_%exn202290%_)
      (if (let () (##fast-call class-instance? StackTrace::t _%exn202290%_))
          (if (let ()
                (##fast-call unchecked-slot-ref _%exn202290%_ 'continuation))
              '#!void
              (##continuation-capture
               (lambda (_%cont202292%_)
                 (let ()
                   (##fast-call
                    unchecked-slot-set!
                    _%exn202290%_
                    'continuation
                    _%cont202292%_)))))
          '#!void)
      (##raise _%exn202290%_)
      (##thread-end-with-uncaught-exception! _%exn202290%_)
      '#!void))
  (define raise-continuable
    (lambda (_%exn202286%_)
      (if (let () (##fast-call class-instance? StackTrace::t _%exn202286%_))
          (if (let ()
                (##fast-call unchecked-slot-ref _%exn202286%_ 'continuation))
              '#!void
              (##continuation-capture
               (lambda (_%cont202288%_)
                 (let ()
                   (##fast-call
                    unchecked-slot-set!
                    _%exn202286%_
                    'continuation
                    _%cont202288%_)))))
          '#!void)
      (##raise _%exn202286%_)))
  (define error
    (lambda (_%message202283%_ . _%irritants202284%_)
      (raise (let ((__obj202372 (##structure Error::t '#f '#f '#f '#f)))
               (Error:::init!
                __obj202372
                _%message202283%_
                'irritants:
                _%irritants202284%_)
               __obj202372))))
  (define __raise-contract-violation-error__%
    (lambda (_%@@keywords202258%_
             _%$%ctx202253202259%_
             _%$%contract-expr202254202260%_
             _%$%value202255202261%_
             _%message202262%_)
      (let* ((_%ctx202264%_
              (if (eq? _%$%ctx202253202259%_ absent-value)
                  '#f
                  _%$%ctx202253202259%_))
             (_%contract-expr202266%_
              (if (eq? _%$%contract-expr202254202260%_ absent-value)
                  '#f
                  _%$%contract-expr202254202260%_))
             (_%value202268%_
              (if (eq? _%$%value202255202261%_ absent-value)
                  '#f
                  _%$%value202255202261%_)))
        (raise (let ((__obj202373
                      (##structure ContractViolation::t '#f '#f '#f '#f)))
                 (ContractViolation:::init!
                  __obj202373
                  _%message202262%_
                  'where:
                  _%ctx202264%_
                  'irritants:
                  (cons 'contract:
                        (cons _%contract-expr202266%_
                              (cons 'value: (cons _%value202268%_ '())))))
                 __obj202373)))))
  (define __raise-contract-violation-error__@
    (letrec ((_g202393_
              (lambda (_g202394_
                       #!optional
                       (_g202396_ '#!missing-argument)
                       #!rest
                       _g202395_)
                (if (##vector? _g202394_)
                    (let _g202397_ ((_g202399_ _g202396_) (_g202400_ #f))
                      (cond ((##not (##pair? _g202399_))
                             (##apply __raise-contract-violation-error__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g202396_))
                            ((##keyword? (##car _g202399_))
                             (let _g202398_ ((_g202399_ _g202399_)
                                             (_g202390_ absent-value)
                                             (_g202391_ absent-value)
                                             (_g202392_ absent-value))
                               (if (##pair? _g202399_)
                                   (let ((_g202401_ (##car _g202399_))
                                         (_g202402_ (##cdr _g202399_)))
                                     (cond ((##not (##pair? _g202402_))
                                            (##apply keyword-dispatch
                                                     _g202394_
                                                     _g202393_
                                                     _g202396_))
                                           ((and (##eq? _g202401_ 'context:)
                                                 (##eq? _g202390_
                                                        absent-value))
                                            (_g202398_
                                             (##cdr _g202402_)
                                             (##car _g202402_)
                                             _g202391_
                                             _g202392_))
                                           ((and (##eq? _g202401_ 'contract:)
                                                 (##eq? _g202391_
                                                        absent-value))
                                            (_g202398_
                                             (##cdr _g202402_)
                                             _g202390_
                                             (##car _g202402_)
                                             _g202392_))
                                           ((and (##eq? _g202401_ 'value:)
                                                 (##eq? _g202392_
                                                        absent-value))
                                            (_g202398_
                                             (##cdr _g202402_)
                                             _g202390_
                                             _g202391_
                                             (##car _g202402_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g202394_
                                                     _g202393_
                                                     _g202396_))))
                                   (if _g202400_
                                       (begin
                                         (##set-cdr! _g202400_ '())
                                         (##apply __raise-contract-violation-error__%
                                                  #f
                                                  _g202390_
                                                  _g202391_
                                                  _g202392_
                                                  _g202396_))
                                       (__raise-contract-violation-error__%
                                        #f
                                        _g202390_
                                        _g202391_
                                        _g202392_)))))
                            ((or (##eq? (##car _g202399_) '#!key)
                                 (##eq? (##car _g202399_) '#!rest))
                             (##apply keyword-dispatch
                                      _g202394_
                                      _g202393_
                                      _g202396_))
                            (else (_g202397_ (##cdr _g202399_) _g202399_))))
                    (##apply __raise-contract-violation-error__%
                             _g202394_
                             (symbolic-table-ref
                              _g202394_
                              'context:
                              absent-value)
                             (symbolic-table-ref
                              _g202394_
                              'contract:
                              absent-value)
                             (symbolic-table-ref
                              _g202394_
                              'value:
                              absent-value)
                             (if (##eq? _g202396_ '#!missing-argument)
                                 _g202395_
                                 (##cons _g202396_ _g202395_)))))))
      _g202393_))
  (define __raise-contract-violation-error
    (lambda _%$%args202256202280%_
      (__raise-contract-violation-error__@
       '#(context: #f value: contract:)
       _%$%args202256202280%_)))
  (set! raise-contract-violation-error
        (let ((_%val202249%_ __raise-contract-violation-error)) _%val202249%_))
  (define contract-violation-error? ContractViolation?)
  (define __with-exception-handler
    (lambda (_%handler202219%_ _%thunk202220%_)
      (let* ((_%handler202230%_ _%handler202219%_)
             (_%thunk202235%_ _%thunk202220%_))
        (##with-exception-handler
         (lambda (_%exn202246%_)
           (let ((__tmp202403 (wrap-runtime-exception _%exn202246%_)))
             (declare (not safe))
             (_%handler202230%_ __tmp202403)))
         _%thunk202235%_))))
  (define with-exception-handler
    (lambda (_%handler202186%_ _%thunk202187%_)
      (if (procedure? _%handler202186%_)
          (let ((_%handler202198%_ _%handler202186%_))
            (if (procedure? _%thunk202187%_)
                (let ((_%thunk202205%_ _%thunk202187%_))
                  (declare (not safe))
                  (__with-exception-handler _%handler202198%_ _%thunk202205%_))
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
                     _%thunk202187%_))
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
               _%handler202186%_))
            '#!void))))
  (define __with-catch
    (lambda (_%handler202130%_ _%thunk202131%_)
      (let* ((_%handler202141%_ _%handler202130%_)
             (_%thunk202146%_ _%thunk202131%_))
        (##continuation-capture
         (lambda (_%cont202157%_)
           (let* ((_%handler202173%_
                   (lambda (_%exn202167%_)
                     (##continuation-graft
                      _%cont202157%_
                      _%handler202141%_
                      _%exn202167%_)))
                  (_%thunk202176%_ _%thunk202146%_))
             (declare (not safe))
             (__with-exception-handler _%handler202173%_ _%thunk202176%_)))))))
  (define with-catch
    (lambda (_%handler202097%_ _%thunk202098%_)
      (if (procedure? _%handler202097%_)
          (let ((_%handler202109%_ _%handler202097%_))
            (if (procedure? _%thunk202098%_)
                (let ((_%thunk202116%_ _%thunk202098%_))
                  (declare (not safe))
                  (__with-catch _%handler202109%_ _%thunk202116%_))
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
                     _%thunk202098%_))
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
               _%handler202097%_))
            '#!void))))
  (define with-exception-catcher with-catch)
  (define wrap-runtime-exception
    (lambda (_%exn202078%_)
      (if (or (heap-overflow-exception? _%exn202078%_)
              (stack-overflow-exception? _%exn202078%_))
          _%exn202078%_
          (if (let () (##fast-call class-instance? Exception::t _%exn202078%_))
              _%exn202078%_
              (if (macro-exception? _%exn202078%_)
                  (let ((_%rte202086%_
                         (let ((__obj202374
                                (##structure RuntimeException::t '#f '#f)))
                           (##unchecked-structure-set!
                            __obj202374
                            _%exn202078%_
                            '2
                            '#f
                            '#f)
                           __obj202374)))
                    (##continuation-capture
                     (lambda (_%cont202091%_)
                       (let ((__tmp202404
                              (##continuation-next _%cont202091%_)))
                         (##fast-call
                          unchecked-slot-set!
                          _%rte202086%_
                          'continuation
                          __tmp202404))))
                    _%rte202086%_)
                  _%exn202078%_)))))
  (define exception? Exception?)
  (define error? Error?)
  (define error-object?
    (lambda (_%obj202073%_)
      (let ((_%$e202075%_
             (let () (##fast-call class-instance? Error::t _%obj202073%_))))
        (if _%$e202075%_ _%$e202075%_ (error-exception? _%obj202073%_)))))
  (define error-message
    (lambda (_%obj202038%_)
      (let ((_%$e202068%_
             (let* ((_%obj202040%_ _%obj202038%_)
                    (_%slot202043%_ 'message)
                    (_%E202046%_ false)
                    (_%slot202053%_
                     (let ((_%val202050%_ _%slot202043%_)) _%val202050%_))
                    (_%E202064%_
                     (let ((_%val202061%_ _%E202046%_)) _%val202061%_)))
               (##fast-call
                __slot-ref__%
                _%obj202040%_
                _%slot202053%_
                _%E202064%_))))
        (if _%$e202068%_
            _%$e202068%_
            (if (error-exception? _%obj202038%_)
                (error-exception-message _%obj202038%_)
                '#f)))))
  (define error-irritants
    (lambda (_%obj202033%_)
      (if (let () (##fast-call class-instance? Error::t _%obj202033%_))
          (let () (##fast-call unchecked-slot-ref _%obj202033%_ 'irritants))
          (if (error-exception? _%obj202033%_)
              (error-exception-parameters _%obj202033%_)
              '#f))))
  (define error-trace
    (lambda (_%obj202031%_)
      (if (let () (##fast-call class-instance? Error::t _%obj202031%_))
          (let () (##fast-call unchecked-slot-ref _%obj202031%_ 'where))
          '#f)))
  (define display-exception__%
    (lambda (_%e201994%_ _%port201995%_)
      (let ((_%$e202015%_
             (let* ((_%obj201997%_ _%e201994%_)
                    (_%id202000%_ 'display-exception)
                    (_%id202007%_
                     (let ((_%val202004%_ _%id202000%_)) _%val202004%_)))
               (##fast-call __method-ref _%obj201997%_ _%id202007%_))))
        (if _%$e202015%_
            (let ((_%f202018%_ _%$e202015%_))
              (declare (not safe))
              (_%f202018%_ _%e201994%_ _%port201995%_))
            (##default-display-exception _%e201994%_ _%port201995%_)))))
  (define display-exception__0
    (lambda (_%e202024%_)
      (let ((_%port202026%_ (current-error-port)))
        (display-exception__% _%e202024%_ _%port202026%_))))
  (define display-exception
    (lambda (_g202405_ #!optional (_g202406_ '#!missing-argument))
      (cond ((##eq? _g202406_ '#!missing-argument)
             (display-exception__0 _g202405_))
            (else (display-exception__% _g202405_ _g202406_)))))
  (##display-exception-hook-set! display-exception)
  (define Error:::init!
    (lambda (_%self201963%_ _%message201964%_ . _%rest201965%_)
      (let* ((_%self201975%_ _%self201963%_)
             (_%message201991%_
              (if (string? _%message201964%_)
                  _%message201964%_
                  (call-with-output-string
                   '""
                   (lambda (_%$%g201986201988%_)
                     (display _%message201964%_ _%$%g201986201988%_))))))
        (let ()
          (##fast-call
           unchecked-slot-set!
           _%self201975%_
           'message
           _%message201991%_))
        (##apply class-instance-init! _%self201975%_ _%rest201965%_))))
  (define Error:::init!::specialize
    (lambda (__klass202321 __method-table202322)
      (let ((__message202323
             (let ((__slot202324
                    (let ()
                      (##fast-call class-slot-offset __klass202321 'message))))
               (if __slot202324
                   __slot202324
                   (error '"Unknown slot" 'message)))))
        (lambda (_%self201963%_ _%message201964%_ . _%rest201965%_)
          (let* ((_%self201975%_ _%self201963%_)
                 (_%message201991%_
                  (if (string? _%message201964%_)
                      _%message201964%_
                      (call-with-output-string
                       '""
                       (lambda (_%$%g201986201988%_)
                         (display _%message201964%_ _%$%g201986201988%_))))))
            (##unchecked-structure-set!
             _%self201975%_
             _%message201991%_
             __message202323
             '#f
             '#f)
            (##apply class-instance-init! _%self201975%_ _%rest201965%_))))))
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
    (lambda (_%self201663%_ _%port201664%_)
      (let ((_%self201674%_ _%self201663%_))
        (let ((_%tmp-port201686%_ (open-output-string))
              (_%display-error-newline201687%_
               (> (output-port-column _%port201664%_) '0)))
          (fix-port-width! _%tmp-port201686%_)
          (let ((__tmp202407
                 (lambda ()
                   (if _%display-error-newline201687%_ (newline) '#!void)
                   (display '"*** ERROR IN ")
                   (let ((_%$e201690%_
                          (let ()
                            (##fast-call
                             unchecked-slot-ref
                             _%self201674%_
                             'where))))
                     (if _%$e201690%_ (display _%$e201690%_) (display '"?")))
                   (let ((__tmp202408
                          (##type-name
                           (let* ((_%obj201694%_ _%self201674%_)
                                  (_%obj201701%_
                                   (let ((_%val201698%_ _%obj201694%_))
                                     (if (let ()
                                           (##fast-call object? _%val201698%_))
                                         _%val201698%_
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
                                              _%val201698%_))
                                           '#!void)))))
                             (##fast-call __object-class _%obj201701%_)))))
                     (declare (not safe))
                     (display* '" [" __tmp202408 '"]: "))
                   (let ((__tmp202409
                          (let ()
                            (##fast-call
                             unchecked-slot-ref
                             _%self201674%_
                             'message))))
                     (declare (not safe))
                     (displayln __tmp202409))
                   (let ((_%irritants201710%_
                          (let ()
                            (##fast-call
                             unchecked-slot-ref
                             _%self201674%_
                             'irritants))))
                     (if (null? _%irritants201710%_)
                         '#!void
                         (begin
                           (display '"--- irritants: ")
                           (for-each
                            (lambda (_%obj201712%_)
                              (if (u8vector? _%obj201712%_)
                                  (##write (cons '<u8vector>
                                                 (cons (##u8vector-length
                                                        _%obj201712%_)
                                                       '())))
                                  (##write _%obj201712%_))
                              (##write-char '#\space))
                            _%irritants201710%_)
                           (newline))))
                   (if (let () (declare (not safe)) (dump-stack-trace?))
                       (let ((_%$%cont201713201715%_
                              (let ()
                                (##fast-call
                                 unchecked-slot-ref
                                 _%self201674%_
                                 'continuation))))
                         (if _%$%cont201713201715%_
                             (let ((_%cont201717%_ _%$%cont201713201715%_))
                               (let ()
                                 (declare (not safe))
                                 (displayln '"--- continuation backtrace:"))
                               (display-continuation-backtrace _%cont201717%_))
                             '#f))
                       '#!void))))
            (##fast-call
             call-with-parameters__1
             __tmp202407
             current-output-port
             _%tmp-port201686%_))
          (##write-string
           (get-output-string _%tmp-port201686%_)
           _%port201664%_)))))
  (define Error::display-exception::specialize
    (lambda (__klass202325 __method-table202326)
      (let ((__continuation202327
             (let ((__slot202331
                    (let ()
                      (##fast-call
                       class-slot-offset
                       __klass202325
                       'continuation))))
               (if __slot202331
                   __slot202331
                   (error '"Unknown slot" 'continuation))))
            (__message202328
             (let ((__slot202332
                    (let ()
                      (##fast-call class-slot-offset __klass202325 'message))))
               (if __slot202332
                   __slot202332
                   (error '"Unknown slot" 'message))))
            (__irritants202329
             (let ((__slot202333
                    (let ()
                      (##fast-call
                       class-slot-offset
                       __klass202325
                       'irritants))))
               (if __slot202333
                   __slot202333
                   (error '"Unknown slot" 'irritants))))
            (__where202330
             (let ((__slot202334
                    (let ()
                      (##fast-call class-slot-offset __klass202325 'where))))
               (if __slot202334 __slot202334 (error '"Unknown slot" 'where)))))
        (lambda (_%self201663%_ _%port201664%_)
          (let ((_%self201674%_ _%self201663%_))
            (let ((_%tmp-port201686%_ (open-output-string))
                  (_%display-error-newline201687%_
                   (> (output-port-column _%port201664%_) '0)))
              (fix-port-width! _%tmp-port201686%_)
              (let ((__tmp202410
                     (lambda ()
                       (if _%display-error-newline201687%_ (newline) '#!void)
                       (display '"*** ERROR IN ")
                       (let ((_%$e201690%_
                              (##unchecked-structure-ref
                               _%self201674%_
                               __where202330
                               '#f
                               '#f)))
                         (if _%$e201690%_
                             (display _%$e201690%_)
                             (display '"?")))
                       (let ((__tmp202411
                              (##type-name
                               (let* ((_%obj201694%_ _%self201674%_)
                                      (_%obj201701%_
                                       (let ((_%val201698%_ _%obj201694%_))
                                         (if (let ()
                                               (##fast-call
                                                object?
                                                _%val201698%_))
                                             _%val201698%_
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
                                                  _%val201698%_))
                                               '#!void)))))
                                 (##fast-call __object-class _%obj201701%_)))))
                         (declare (not safe))
                         (display* '" [" __tmp202411 '"]: "))
                       (let ((__tmp202412
                              (##unchecked-structure-ref
                               _%self201674%_
                               __message202328
                               '#f
                               '#f)))
                         (declare (not safe))
                         (displayln __tmp202412))
                       (let ((_%irritants201710%_
                              (##unchecked-structure-ref
                               _%self201674%_
                               __irritants202329
                               '#f
                               '#f)))
                         (if (null? _%irritants201710%_)
                             '#!void
                             (begin
                               (display '"--- irritants: ")
                               (for-each
                                (lambda (_%obj201712%_)
                                  (if (u8vector? _%obj201712%_)
                                      (##write (cons '<u8vector>
                                                     (cons (##u8vector-length
                                                            _%obj201712%_)
                                                           '())))
                                      (##write _%obj201712%_))
                                  (##write-char '#\space))
                                _%irritants201710%_)
                               (newline))))
                       (if (let () (declare (not safe)) (dump-stack-trace?))
                           (let ((_%$%cont201713201715%_
                                  (##unchecked-structure-ref
                                   _%self201674%_
                                   __continuation202327
                                   '#f
                                   '#f)))
                             (if _%$%cont201713201715%_
                                 (let ((_%cont201717%_ _%$%cont201713201715%_))
                                   (let ()
                                     (declare (not safe))
                                     (displayln
                                      '"--- continuation backtrace:"))
                                   (display-continuation-backtrace
                                    _%cont201717%_))
                                 '#f))
                           '#!void))))
                (##fast-call
                 call-with-parameters__1
                 __tmp202410
                 current-output-port
                 _%tmp-port201686%_))
              (##write-string
               (get-output-string _%tmp-port201686%_)
               _%port201664%_)))))))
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
    (lambda (_%self201511%_ _%port201512%_)
      (let* ((_%self201522%_ _%self201511%_)
             (_%tmp-port201534%_ (open-output-string)))
        (fix-port-width! _%tmp-port201534%_)
        (##default-display-exception
         (let () (##fast-call unchecked-slot-ref _%self201522%_ 'exception))
         _%tmp-port201534%_)
        (if (let () (declare (not safe)) (dump-stack-trace?))
            (let ((_%$%cont201535201537%_
                   (let ()
                     (##fast-call
                      unchecked-slot-ref
                      _%self201522%_
                      'continuation))))
              (if _%$%cont201535201537%_
                  (let ((_%cont201539%_ _%$%cont201535201537%_))
                    (display '"--- continuation backtrace:" _%tmp-port201534%_)
                    (newline _%tmp-port201534%_)
                    (display-continuation-backtrace
                     _%cont201539%_
                     _%tmp-port201534%_))
                  '#f))
            '#!void)
        (##write-string
         (get-output-string _%tmp-port201534%_)
         _%port201512%_))))
  (define RuntimeException::display-exception::specialize
    (lambda (__klass202335 __method-table202336)
      (let ((__exception202337
             (let ((__slot202339
                    (let ()
                      (##fast-call
                       class-slot-offset
                       __klass202335
                       'exception))))
               (if __slot202339
                   __slot202339
                   (error '"Unknown slot" 'exception))))
            (__continuation202338
             (let ((__slot202340
                    (let ()
                      (##fast-call
                       class-slot-offset
                       __klass202335
                       'continuation))))
               (if __slot202340
                   __slot202340
                   (error '"Unknown slot" 'continuation)))))
        (lambda (_%self201511%_ _%port201512%_)
          (let* ((_%self201522%_ _%self201511%_)
                 (_%tmp-port201534%_ (open-output-string)))
            (fix-port-width! _%tmp-port201534%_)
            (##default-display-exception
             (##unchecked-structure-ref
              _%self201522%_
              __exception202337
              '#f
              '#f)
             _%tmp-port201534%_)
            (if (let () (declare (not safe)) (dump-stack-trace?))
                (let ((_%$%cont201535201537%_
                       (##unchecked-structure-ref
                        _%self201522%_
                        __continuation202338
                        '#f
                        '#f)))
                  (if _%$%cont201535201537%_
                      (let ((_%cont201539%_ _%$%cont201535201537%_))
                        (display '"--- continuation backtrace:"
                                 _%tmp-port201534%_)
                        (newline _%tmp-port201534%_)
                        (display-continuation-backtrace
                         _%cont201539%_
                         _%tmp-port201534%_))
                      '#f))
                '#!void)
            (##write-string
             (get-output-string _%tmp-port201534%_)
             _%port201512%_))))))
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
    (lambda (_%port201383%_)
      (if (macro-character-port? _%port201383%_)
          (let ((_%old-width201385%_
                 (macro-character-port-output-width _%port201383%_)))
            (macro-character-port-output-width-set!
             _%port201383%_
             (lambda (_%port201387%_) '512))
            _%old-width201385%_)
          '#!void)))
  (define reset-port-width!
    (lambda (_%port201380%_ _%old-width201381%_)
      (if (macro-character-port? _%port201380%_)
          (macro-character-port-output-width-set!
           _%port201380%_
           _%old-width201381%_)
          '#!void)))
  (define datum-parsing-exception-filepos
    (lambda (_%e201378%_)
      (macro-readenv-filepos (datum-parsing-exception-readenv _%e201378%_))))
  (define abandoned-mutex-exception?
    (lambda (_%exn201372%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201372%_))
          (let ((_%e201375%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201372%_ 'exception))))
            (macro-abandoned-mutex-exception? _%e201375%_))
          (macro-abandoned-mutex-exception? _%exn201372%_))))
  (define cfun-conversion-exception?
    (lambda (_%exn201368%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201368%_))
          (let ((_%e201370%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201368%_ 'exception))))
            (macro-cfun-conversion-exception? _%e201370%_))
          (macro-cfun-conversion-exception? _%exn201368%_))))
  (define cfun-conversion-exception-arguments
    (lambda (_%exn201364%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201364%_))
          (let ((_%e201366%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201364%_ 'exception))))
            (if (macro-cfun-conversion-exception? _%e201366%_)
                (macro-cfun-conversion-exception-arguments _%e201366%_)
                (error '"not an instance"
                       'cfun-conversion-exception?
                       (cons 'cfun-conversion-exception-arguments
                             (cons _%e201366%_ '())))))
          (if (macro-cfun-conversion-exception? _%exn201364%_)
              (macro-cfun-conversion-exception-arguments _%exn201364%_)
              (error '"not an instance"
                     'cfun-conversion-exception?
                     (cons 'cfun-conversion-exception-arguments
                           (cons _%exn201364%_ '())))))))
  (define cfun-conversion-exception-code
    (lambda (_%exn201360%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201360%_))
          (let ((_%e201362%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201360%_ 'exception))))
            (if (macro-cfun-conversion-exception? _%e201362%_)
                (macro-cfun-conversion-exception-code _%e201362%_)
                (error '"not an instance"
                       'cfun-conversion-exception?
                       (cons 'cfun-conversion-exception-code
                             (cons _%e201362%_ '())))))
          (if (macro-cfun-conversion-exception? _%exn201360%_)
              (macro-cfun-conversion-exception-code _%exn201360%_)
              (error '"not an instance"
                     'cfun-conversion-exception?
                     (cons 'cfun-conversion-exception-code
                           (cons _%exn201360%_ '())))))))
  (define cfun-conversion-exception-message
    (lambda (_%exn201356%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201356%_))
          (let ((_%e201358%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201356%_ 'exception))))
            (if (macro-cfun-conversion-exception? _%e201358%_)
                (macro-cfun-conversion-exception-message _%e201358%_)
                (error '"not an instance"
                       'cfun-conversion-exception?
                       (cons 'cfun-conversion-exception-message
                             (cons _%e201358%_ '())))))
          (if (macro-cfun-conversion-exception? _%exn201356%_)
              (macro-cfun-conversion-exception-message _%exn201356%_)
              (error '"not an instance"
                     'cfun-conversion-exception?
                     (cons 'cfun-conversion-exception-message
                           (cons _%exn201356%_ '())))))))
  (define cfun-conversion-exception-procedure
    (lambda (_%exn201350%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201350%_))
          (let ((_%e201353%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201350%_ 'exception))))
            (if (macro-cfun-conversion-exception? _%e201353%_)
                (macro-cfun-conversion-exception-procedure _%e201353%_)
                (error '"not an instance"
                       'cfun-conversion-exception?
                       (cons 'cfun-conversion-exception-procedure
                             (cons _%e201353%_ '())))))
          (if (macro-cfun-conversion-exception? _%exn201350%_)
              (macro-cfun-conversion-exception-procedure _%exn201350%_)
              (error '"not an instance"
                     'cfun-conversion-exception?
                     (cons 'cfun-conversion-exception-procedure
                           (cons _%exn201350%_ '())))))))
  (define datum-parsing-exception?
    (lambda (_%exn201346%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201346%_))
          (let ((_%e201348%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201346%_ 'exception))))
            (macro-datum-parsing-exception? _%e201348%_))
          (macro-datum-parsing-exception? _%exn201346%_))))
  (define datum-parsing-exception-kind
    (lambda (_%exn201342%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201342%_))
          (let ((_%e201344%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201342%_ 'exception))))
            (if (macro-datum-parsing-exception? _%e201344%_)
                (macro-datum-parsing-exception-kind _%e201344%_)
                (error '"not an instance"
                       'datum-parsing-exception?
                       (cons 'datum-parsing-exception-kind
                             (cons _%e201344%_ '())))))
          (if (macro-datum-parsing-exception? _%exn201342%_)
              (macro-datum-parsing-exception-kind _%exn201342%_)
              (error '"not an instance"
                     'datum-parsing-exception?
                     (cons 'datum-parsing-exception-kind
                           (cons _%exn201342%_ '())))))))
  (define datum-parsing-exception-parameters
    (lambda (_%exn201338%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201338%_))
          (let ((_%e201340%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201338%_ 'exception))))
            (if (macro-datum-parsing-exception? _%e201340%_)
                (macro-datum-parsing-exception-parameters _%e201340%_)
                (error '"not an instance"
                       'datum-parsing-exception?
                       (cons 'datum-parsing-exception-parameters
                             (cons _%e201340%_ '())))))
          (if (macro-datum-parsing-exception? _%exn201338%_)
              (macro-datum-parsing-exception-parameters _%exn201338%_)
              (error '"not an instance"
                     'datum-parsing-exception?
                     (cons 'datum-parsing-exception-parameters
                           (cons _%exn201338%_ '())))))))
  (define datum-parsing-exception-readenv
    (lambda (_%exn201332%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201332%_))
          (let ((_%e201335%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201332%_ 'exception))))
            (if (macro-datum-parsing-exception? _%e201335%_)
                (macro-datum-parsing-exception-readenv _%e201335%_)
                (error '"not an instance"
                       'datum-parsing-exception?
                       (cons 'datum-parsing-exception-readenv
                             (cons _%e201335%_ '())))))
          (if (macro-datum-parsing-exception? _%exn201332%_)
              (macro-datum-parsing-exception-readenv _%exn201332%_)
              (error '"not an instance"
                     'datum-parsing-exception?
                     (cons 'datum-parsing-exception-readenv
                           (cons _%exn201332%_ '())))))))
  (define deadlock-exception?
    (lambda (_%exn201326%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201326%_))
          (let ((_%e201329%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201326%_ 'exception))))
            (macro-deadlock-exception? _%e201329%_))
          (macro-deadlock-exception? _%exn201326%_))))
  (define divide-by-zero-exception?
    (lambda (_%exn201322%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201322%_))
          (let ((_%e201324%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201322%_ 'exception))))
            (macro-divide-by-zero-exception? _%e201324%_))
          (macro-divide-by-zero-exception? _%exn201322%_))))
  (define divide-by-zero-exception-arguments
    (lambda (_%exn201318%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201318%_))
          (let ((_%e201320%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201318%_ 'exception))))
            (if (macro-divide-by-zero-exception? _%e201320%_)
                (macro-divide-by-zero-exception-arguments _%e201320%_)
                (error '"not an instance"
                       'divide-by-zero-exception?
                       (cons 'divide-by-zero-exception-arguments
                             (cons _%e201320%_ '())))))
          (if (macro-divide-by-zero-exception? _%exn201318%_)
              (macro-divide-by-zero-exception-arguments _%exn201318%_)
              (error '"not an instance"
                     'divide-by-zero-exception?
                     (cons 'divide-by-zero-exception-arguments
                           (cons _%exn201318%_ '())))))))
  (define divide-by-zero-exception-procedure
    (lambda (_%exn201312%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201312%_))
          (let ((_%e201315%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201312%_ 'exception))))
            (if (macro-divide-by-zero-exception? _%e201315%_)
                (macro-divide-by-zero-exception-procedure _%e201315%_)
                (error '"not an instance"
                       'divide-by-zero-exception?
                       (cons 'divide-by-zero-exception-procedure
                             (cons _%e201315%_ '())))))
          (if (macro-divide-by-zero-exception? _%exn201312%_)
              (macro-divide-by-zero-exception-procedure _%exn201312%_)
              (error '"not an instance"
                     'divide-by-zero-exception?
                     (cons 'divide-by-zero-exception-procedure
                           (cons _%exn201312%_ '())))))))
  (define error-exception?
    (lambda (_%exn201308%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201308%_))
          (let ((_%e201310%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201308%_ 'exception))))
            (macro-error-exception? _%e201310%_))
          (macro-error-exception? _%exn201308%_))))
  (define error-exception-message
    (lambda (_%exn201304%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201304%_))
          (let ((_%e201306%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201304%_ 'exception))))
            (if (macro-error-exception? _%e201306%_)
                (macro-error-exception-message _%e201306%_)
                (error '"not an instance"
                       'error-exception?
                       (cons 'error-exception-message
                             (cons _%e201306%_ '())))))
          (if (macro-error-exception? _%exn201304%_)
              (macro-error-exception-message _%exn201304%_)
              (error '"not an instance"
                     'error-exception?
                     (cons 'error-exception-message
                           (cons _%exn201304%_ '())))))))
  (define error-exception-parameters
    (lambda (_%exn201298%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201298%_))
          (let ((_%e201301%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201298%_ 'exception))))
            (if (macro-error-exception? _%e201301%_)
                (macro-error-exception-parameters _%e201301%_)
                (error '"not an instance"
                       'error-exception?
                       (cons 'error-exception-parameters
                             (cons _%e201301%_ '())))))
          (if (macro-error-exception? _%exn201298%_)
              (macro-error-exception-parameters _%exn201298%_)
              (error '"not an instance"
                     'error-exception?
                     (cons 'error-exception-parameters
                           (cons _%exn201298%_ '())))))))
  (define expression-parsing-exception?
    (lambda (_%exn201294%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201294%_))
          (let ((_%e201296%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201294%_ 'exception))))
            (macro-expression-parsing-exception? _%e201296%_))
          (macro-expression-parsing-exception? _%exn201294%_))))
  (define expression-parsing-exception-kind
    (lambda (_%exn201290%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201290%_))
          (let ((_%e201292%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201290%_ 'exception))))
            (if (macro-expression-parsing-exception? _%e201292%_)
                (macro-expression-parsing-exception-kind _%e201292%_)
                (error '"not an instance"
                       'expression-parsing-exception?
                       (cons 'expression-parsing-exception-kind
                             (cons _%e201292%_ '())))))
          (if (macro-expression-parsing-exception? _%exn201290%_)
              (macro-expression-parsing-exception-kind _%exn201290%_)
              (error '"not an instance"
                     'expression-parsing-exception?
                     (cons 'expression-parsing-exception-kind
                           (cons _%exn201290%_ '())))))))
  (define expression-parsing-exception-parameters
    (lambda (_%exn201286%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201286%_))
          (let ((_%e201288%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201286%_ 'exception))))
            (if (macro-expression-parsing-exception? _%e201288%_)
                (macro-expression-parsing-exception-parameters _%e201288%_)
                (error '"not an instance"
                       'expression-parsing-exception?
                       (cons 'expression-parsing-exception-parameters
                             (cons _%e201288%_ '())))))
          (if (macro-expression-parsing-exception? _%exn201286%_)
              (macro-expression-parsing-exception-parameters _%exn201286%_)
              (error '"not an instance"
                     'expression-parsing-exception?
                     (cons 'expression-parsing-exception-parameters
                           (cons _%exn201286%_ '())))))))
  (define expression-parsing-exception-source
    (lambda (_%exn201280%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201280%_))
          (let ((_%e201283%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201280%_ 'exception))))
            (if (macro-expression-parsing-exception? _%e201283%_)
                (macro-expression-parsing-exception-source _%e201283%_)
                (error '"not an instance"
                       'expression-parsing-exception?
                       (cons 'expression-parsing-exception-source
                             (cons _%e201283%_ '())))))
          (if (macro-expression-parsing-exception? _%exn201280%_)
              (macro-expression-parsing-exception-source _%exn201280%_)
              (error '"not an instance"
                     'expression-parsing-exception?
                     (cons 'expression-parsing-exception-source
                           (cons _%exn201280%_ '())))))))
  (define file-exists-exception?
    (lambda (_%exn201276%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201276%_))
          (let ((_%e201278%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201276%_ 'exception))))
            (macro-file-exists-exception? _%e201278%_))
          (macro-file-exists-exception? _%exn201276%_))))
  (define file-exists-exception-arguments
    (lambda (_%exn201272%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201272%_))
          (let ((_%e201274%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201272%_ 'exception))))
            (if (macro-file-exists-exception? _%e201274%_)
                (macro-file-exists-exception-arguments _%e201274%_)
                (error '"not an instance"
                       'file-exists-exception?
                       (cons 'file-exists-exception-arguments
                             (cons _%e201274%_ '())))))
          (if (macro-file-exists-exception? _%exn201272%_)
              (macro-file-exists-exception-arguments _%exn201272%_)
              (error '"not an instance"
                     'file-exists-exception?
                     (cons 'file-exists-exception-arguments
                           (cons _%exn201272%_ '())))))))
  (define file-exists-exception-procedure
    (lambda (_%exn201266%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201266%_))
          (let ((_%e201269%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201266%_ 'exception))))
            (if (macro-file-exists-exception? _%e201269%_)
                (macro-file-exists-exception-procedure _%e201269%_)
                (error '"not an instance"
                       'file-exists-exception?
                       (cons 'file-exists-exception-procedure
                             (cons _%e201269%_ '())))))
          (if (macro-file-exists-exception? _%exn201266%_)
              (macro-file-exists-exception-procedure _%exn201266%_)
              (error '"not an instance"
                     'file-exists-exception?
                     (cons 'file-exists-exception-procedure
                           (cons _%exn201266%_ '())))))))
  (define fixnum-overflow-exception?
    (lambda (_%exn201262%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201262%_))
          (let ((_%e201264%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201262%_ 'exception))))
            (macro-fixnum-overflow-exception? _%e201264%_))
          (macro-fixnum-overflow-exception? _%exn201262%_))))
  (define fixnum-overflow-exception-arguments
    (lambda (_%exn201258%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201258%_))
          (let ((_%e201260%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201258%_ 'exception))))
            (if (macro-fixnum-overflow-exception? _%e201260%_)
                (macro-fixnum-overflow-exception-arguments _%e201260%_)
                (error '"not an instance"
                       'fixnum-overflow-exception?
                       (cons 'fixnum-overflow-exception-arguments
                             (cons _%e201260%_ '())))))
          (if (macro-fixnum-overflow-exception? _%exn201258%_)
              (macro-fixnum-overflow-exception-arguments _%exn201258%_)
              (error '"not an instance"
                     'fixnum-overflow-exception?
                     (cons 'fixnum-overflow-exception-arguments
                           (cons _%exn201258%_ '())))))))
  (define fixnum-overflow-exception-procedure
    (lambda (_%exn201252%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201252%_))
          (let ((_%e201255%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201252%_ 'exception))))
            (if (macro-fixnum-overflow-exception? _%e201255%_)
                (macro-fixnum-overflow-exception-procedure _%e201255%_)
                (error '"not an instance"
                       'fixnum-overflow-exception?
                       (cons 'fixnum-overflow-exception-procedure
                             (cons _%e201255%_ '())))))
          (if (macro-fixnum-overflow-exception? _%exn201252%_)
              (macro-fixnum-overflow-exception-procedure _%exn201252%_)
              (error '"not an instance"
                     'fixnum-overflow-exception?
                     (cons 'fixnum-overflow-exception-procedure
                           (cons _%exn201252%_ '())))))))
  (define heap-overflow-exception?
    (lambda (_%exn201246%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201246%_))
          (let ((_%e201249%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201246%_ 'exception))))
            (macro-heap-overflow-exception? _%e201249%_))
          (macro-heap-overflow-exception? _%exn201246%_))))
  (define inactive-thread-exception?
    (lambda (_%exn201242%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201242%_))
          (let ((_%e201244%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201242%_ 'exception))))
            (macro-inactive-thread-exception? _%e201244%_))
          (macro-inactive-thread-exception? _%exn201242%_))))
  (define inactive-thread-exception-arguments
    (lambda (_%exn201238%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201238%_))
          (let ((_%e201240%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201238%_ 'exception))))
            (if (macro-inactive-thread-exception? _%e201240%_)
                (macro-inactive-thread-exception-arguments _%e201240%_)
                (error '"not an instance"
                       'inactive-thread-exception?
                       (cons 'inactive-thread-exception-arguments
                             (cons _%e201240%_ '())))))
          (if (macro-inactive-thread-exception? _%exn201238%_)
              (macro-inactive-thread-exception-arguments _%exn201238%_)
              (error '"not an instance"
                     'inactive-thread-exception?
                     (cons 'inactive-thread-exception-arguments
                           (cons _%exn201238%_ '())))))))
  (define inactive-thread-exception-procedure
    (lambda (_%exn201232%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201232%_))
          (let ((_%e201235%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201232%_ 'exception))))
            (if (macro-inactive-thread-exception? _%e201235%_)
                (macro-inactive-thread-exception-procedure _%e201235%_)
                (error '"not an instance"
                       'inactive-thread-exception?
                       (cons 'inactive-thread-exception-procedure
                             (cons _%e201235%_ '())))))
          (if (macro-inactive-thread-exception? _%exn201232%_)
              (macro-inactive-thread-exception-procedure _%exn201232%_)
              (error '"not an instance"
                     'inactive-thread-exception?
                     (cons 'inactive-thread-exception-procedure
                           (cons _%exn201232%_ '())))))))
  (define initialized-thread-exception?
    (lambda (_%exn201228%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201228%_))
          (let ((_%e201230%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201228%_ 'exception))))
            (macro-initialized-thread-exception? _%e201230%_))
          (macro-initialized-thread-exception? _%exn201228%_))))
  (define initialized-thread-exception-arguments
    (lambda (_%exn201224%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201224%_))
          (let ((_%e201226%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201224%_ 'exception))))
            (if (macro-initialized-thread-exception? _%e201226%_)
                (macro-initialized-thread-exception-arguments _%e201226%_)
                (error '"not an instance"
                       'initialized-thread-exception?
                       (cons 'initialized-thread-exception-arguments
                             (cons _%e201226%_ '())))))
          (if (macro-initialized-thread-exception? _%exn201224%_)
              (macro-initialized-thread-exception-arguments _%exn201224%_)
              (error '"not an instance"
                     'initialized-thread-exception?
                     (cons 'initialized-thread-exception-arguments
                           (cons _%exn201224%_ '())))))))
  (define initialized-thread-exception-procedure
    (lambda (_%exn201218%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201218%_))
          (let ((_%e201221%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201218%_ 'exception))))
            (if (macro-initialized-thread-exception? _%e201221%_)
                (macro-initialized-thread-exception-procedure _%e201221%_)
                (error '"not an instance"
                       'initialized-thread-exception?
                       (cons 'initialized-thread-exception-procedure
                             (cons _%e201221%_ '())))))
          (if (macro-initialized-thread-exception? _%exn201218%_)
              (macro-initialized-thread-exception-procedure _%exn201218%_)
              (error '"not an instance"
                     'initialized-thread-exception?
                     (cons 'initialized-thread-exception-procedure
                           (cons _%exn201218%_ '())))))))
  (define invalid-hash-number-exception?
    (lambda (_%exn201214%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201214%_))
          (let ((_%e201216%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201214%_ 'exception))))
            (macro-invalid-hash-number-exception? _%e201216%_))
          (macro-invalid-hash-number-exception? _%exn201214%_))))
  (define invalid-hash-number-exception-arguments
    (lambda (_%exn201210%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201210%_))
          (let ((_%e201212%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201210%_ 'exception))))
            (if (macro-invalid-hash-number-exception? _%e201212%_)
                (macro-invalid-hash-number-exception-arguments _%e201212%_)
                (error '"not an instance"
                       'invalid-hash-number-exception?
                       (cons 'invalid-hash-number-exception-arguments
                             (cons _%e201212%_ '())))))
          (if (macro-invalid-hash-number-exception? _%exn201210%_)
              (macro-invalid-hash-number-exception-arguments _%exn201210%_)
              (error '"not an instance"
                     'invalid-hash-number-exception?
                     (cons 'invalid-hash-number-exception-arguments
                           (cons _%exn201210%_ '())))))))
  (define invalid-hash-number-exception-procedure
    (lambda (_%exn201204%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201204%_))
          (let ((_%e201207%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201204%_ 'exception))))
            (if (macro-invalid-hash-number-exception? _%e201207%_)
                (macro-invalid-hash-number-exception-procedure _%e201207%_)
                (error '"not an instance"
                       'invalid-hash-number-exception?
                       (cons 'invalid-hash-number-exception-procedure
                             (cons _%e201207%_ '())))))
          (if (macro-invalid-hash-number-exception? _%exn201204%_)
              (macro-invalid-hash-number-exception-procedure _%exn201204%_)
              (error '"not an instance"
                     'invalid-hash-number-exception?
                     (cons 'invalid-hash-number-exception-procedure
                           (cons _%exn201204%_ '())))))))
  (define invalid-utf8-encoding-exception?
    (lambda (_%exn201200%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201200%_))
          (let ((_%e201202%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201200%_ 'exception))))
            (macro-invalid-utf8-encoding-exception? _%e201202%_))
          (macro-invalid-utf8-encoding-exception? _%exn201200%_))))
  (define invalid-utf8-encoding-exception-arguments
    (lambda (_%exn201196%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201196%_))
          (let ((_%e201198%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201196%_ 'exception))))
            (if (macro-invalid-utf8-encoding-exception? _%e201198%_)
                (macro-invalid-utf8-encoding-exception-arguments _%e201198%_)
                (error '"not an instance"
                       'invalid-utf8-encoding-exception?
                       (cons 'invalid-utf8-encoding-exception-arguments
                             (cons _%e201198%_ '())))))
          (if (macro-invalid-utf8-encoding-exception? _%exn201196%_)
              (macro-invalid-utf8-encoding-exception-arguments _%exn201196%_)
              (error '"not an instance"
                     'invalid-utf8-encoding-exception?
                     (cons 'invalid-utf8-encoding-exception-arguments
                           (cons _%exn201196%_ '())))))))
  (define invalid-utf8-encoding-exception-procedure
    (lambda (_%exn201190%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201190%_))
          (let ((_%e201193%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201190%_ 'exception))))
            (if (macro-invalid-utf8-encoding-exception? _%e201193%_)
                (macro-invalid-utf8-encoding-exception-procedure _%e201193%_)
                (error '"not an instance"
                       'invalid-utf8-encoding-exception?
                       (cons 'invalid-utf8-encoding-exception-procedure
                             (cons _%e201193%_ '())))))
          (if (macro-invalid-utf8-encoding-exception? _%exn201190%_)
              (macro-invalid-utf8-encoding-exception-procedure _%exn201190%_)
              (error '"not an instance"
                     'invalid-utf8-encoding-exception?
                     (cons 'invalid-utf8-encoding-exception-procedure
                           (cons _%exn201190%_ '())))))))
  (define join-timeout-exception?
    (lambda (_%exn201186%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201186%_))
          (let ((_%e201188%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201186%_ 'exception))))
            (macro-join-timeout-exception? _%e201188%_))
          (macro-join-timeout-exception? _%exn201186%_))))
  (define join-timeout-exception-arguments
    (lambda (_%exn201182%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201182%_))
          (let ((_%e201184%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201182%_ 'exception))))
            (if (macro-join-timeout-exception? _%e201184%_)
                (macro-join-timeout-exception-arguments _%e201184%_)
                (error '"not an instance"
                       'join-timeout-exception?
                       (cons 'join-timeout-exception-arguments
                             (cons _%e201184%_ '())))))
          (if (macro-join-timeout-exception? _%exn201182%_)
              (macro-join-timeout-exception-arguments _%exn201182%_)
              (error '"not an instance"
                     'join-timeout-exception?
                     (cons 'join-timeout-exception-arguments
                           (cons _%exn201182%_ '())))))))
  (define join-timeout-exception-procedure
    (lambda (_%exn201176%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201176%_))
          (let ((_%e201179%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201176%_ 'exception))))
            (if (macro-join-timeout-exception? _%e201179%_)
                (macro-join-timeout-exception-procedure _%e201179%_)
                (error '"not an instance"
                       'join-timeout-exception?
                       (cons 'join-timeout-exception-procedure
                             (cons _%e201179%_ '())))))
          (if (macro-join-timeout-exception? _%exn201176%_)
              (macro-join-timeout-exception-procedure _%exn201176%_)
              (error '"not an instance"
                     'join-timeout-exception?
                     (cons 'join-timeout-exception-procedure
                           (cons _%exn201176%_ '())))))))
  (define keyword-expected-exception?
    (lambda (_%exn201172%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201172%_))
          (let ((_%e201174%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201172%_ 'exception))))
            (macro-keyword-expected-exception? _%e201174%_))
          (macro-keyword-expected-exception? _%exn201172%_))))
  (define keyword-expected-exception-arguments
    (lambda (_%exn201168%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201168%_))
          (let ((_%e201170%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201168%_ 'exception))))
            (if (macro-keyword-expected-exception? _%e201170%_)
                (macro-keyword-expected-exception-arguments _%e201170%_)
                (error '"not an instance"
                       'keyword-expected-exception?
                       (cons 'keyword-expected-exception-arguments
                             (cons _%e201170%_ '())))))
          (if (macro-keyword-expected-exception? _%exn201168%_)
              (macro-keyword-expected-exception-arguments _%exn201168%_)
              (error '"not an instance"
                     'keyword-expected-exception?
                     (cons 'keyword-expected-exception-arguments
                           (cons _%exn201168%_ '())))))))
  (define keyword-expected-exception-procedure
    (lambda (_%exn201162%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201162%_))
          (let ((_%e201165%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201162%_ 'exception))))
            (if (macro-keyword-expected-exception? _%e201165%_)
                (macro-keyword-expected-exception-procedure _%e201165%_)
                (error '"not an instance"
                       'keyword-expected-exception?
                       (cons 'keyword-expected-exception-procedure
                             (cons _%e201165%_ '())))))
          (if (macro-keyword-expected-exception? _%exn201162%_)
              (macro-keyword-expected-exception-procedure _%exn201162%_)
              (error '"not an instance"
                     'keyword-expected-exception?
                     (cons 'keyword-expected-exception-procedure
                           (cons _%exn201162%_ '())))))))
  (define length-mismatch-exception?
    (lambda (_%exn201158%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201158%_))
          (let ((_%e201160%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201158%_ 'exception))))
            (macro-length-mismatch-exception? _%e201160%_))
          (macro-length-mismatch-exception? _%exn201158%_))))
  (define length-mismatch-exception-arg-id
    (lambda (_%exn201154%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201154%_))
          (let ((_%e201156%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201154%_ 'exception))))
            (if (macro-length-mismatch-exception? _%e201156%_)
                (macro-length-mismatch-exception-arg-id _%e201156%_)
                (error '"not an instance"
                       'length-mismatch-exception?
                       (cons 'length-mismatch-exception-arg-id
                             (cons _%e201156%_ '())))))
          (if (macro-length-mismatch-exception? _%exn201154%_)
              (macro-length-mismatch-exception-arg-id _%exn201154%_)
              (error '"not an instance"
                     'length-mismatch-exception?
                     (cons 'length-mismatch-exception-arg-id
                           (cons _%exn201154%_ '())))))))
  (define length-mismatch-exception-arguments
    (lambda (_%exn201150%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201150%_))
          (let ((_%e201152%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201150%_ 'exception))))
            (if (macro-length-mismatch-exception? _%e201152%_)
                (macro-length-mismatch-exception-arguments _%e201152%_)
                (error '"not an instance"
                       'length-mismatch-exception?
                       (cons 'length-mismatch-exception-arguments
                             (cons _%e201152%_ '())))))
          (if (macro-length-mismatch-exception? _%exn201150%_)
              (macro-length-mismatch-exception-arguments _%exn201150%_)
              (error '"not an instance"
                     'length-mismatch-exception?
                     (cons 'length-mismatch-exception-arguments
                           (cons _%exn201150%_ '())))))))
  (define length-mismatch-exception-procedure
    (lambda (_%exn201144%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201144%_))
          (let ((_%e201147%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201144%_ 'exception))))
            (if (macro-length-mismatch-exception? _%e201147%_)
                (macro-length-mismatch-exception-procedure _%e201147%_)
                (error '"not an instance"
                       'length-mismatch-exception?
                       (cons 'length-mismatch-exception-procedure
                             (cons _%e201147%_ '())))))
          (if (macro-length-mismatch-exception? _%exn201144%_)
              (macro-length-mismatch-exception-procedure _%exn201144%_)
              (error '"not an instance"
                     'length-mismatch-exception?
                     (cons 'length-mismatch-exception-procedure
                           (cons _%exn201144%_ '())))))))
  (define mailbox-receive-timeout-exception?
    (lambda (_%exn201140%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201140%_))
          (let ((_%e201142%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201140%_ 'exception))))
            (macro-mailbox-receive-timeout-exception? _%e201142%_))
          (macro-mailbox-receive-timeout-exception? _%exn201140%_))))
  (define mailbox-receive-timeout-exception-arguments
    (lambda (_%exn201136%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201136%_))
          (let ((_%e201138%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201136%_ 'exception))))
            (if (macro-mailbox-receive-timeout-exception? _%e201138%_)
                (macro-mailbox-receive-timeout-exception-arguments _%e201138%_)
                (error '"not an instance"
                       'mailbox-receive-timeout-exception?
                       (cons 'mailbox-receive-timeout-exception-arguments
                             (cons _%e201138%_ '())))))
          (if (macro-mailbox-receive-timeout-exception? _%exn201136%_)
              (macro-mailbox-receive-timeout-exception-arguments _%exn201136%_)
              (error '"not an instance"
                     'mailbox-receive-timeout-exception?
                     (cons 'mailbox-receive-timeout-exception-arguments
                           (cons _%exn201136%_ '())))))))
  (define mailbox-receive-timeout-exception-procedure
    (lambda (_%exn201130%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201130%_))
          (let ((_%e201133%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201130%_ 'exception))))
            (if (macro-mailbox-receive-timeout-exception? _%e201133%_)
                (macro-mailbox-receive-timeout-exception-procedure _%e201133%_)
                (error '"not an instance"
                       'mailbox-receive-timeout-exception?
                       (cons 'mailbox-receive-timeout-exception-procedure
                             (cons _%e201133%_ '())))))
          (if (macro-mailbox-receive-timeout-exception? _%exn201130%_)
              (macro-mailbox-receive-timeout-exception-procedure _%exn201130%_)
              (error '"not an instance"
                     'mailbox-receive-timeout-exception?
                     (cons 'mailbox-receive-timeout-exception-procedure
                           (cons _%exn201130%_ '())))))))
  (define module-not-found-exception?
    (lambda (_%exn201126%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201126%_))
          (let ((_%e201128%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201126%_ 'exception))))
            (macro-module-not-found-exception? _%e201128%_))
          (macro-module-not-found-exception? _%exn201126%_))))
  (define module-not-found-exception-arguments
    (lambda (_%exn201122%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201122%_))
          (let ((_%e201124%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201122%_ 'exception))))
            (if (macro-module-not-found-exception? _%e201124%_)
                (macro-module-not-found-exception-arguments _%e201124%_)
                (error '"not an instance"
                       'module-not-found-exception?
                       (cons 'module-not-found-exception-arguments
                             (cons _%e201124%_ '())))))
          (if (macro-module-not-found-exception? _%exn201122%_)
              (macro-module-not-found-exception-arguments _%exn201122%_)
              (error '"not an instance"
                     'module-not-found-exception?
                     (cons 'module-not-found-exception-arguments
                           (cons _%exn201122%_ '())))))))
  (define module-not-found-exception-procedure
    (lambda (_%exn201116%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201116%_))
          (let ((_%e201119%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201116%_ 'exception))))
            (if (macro-module-not-found-exception? _%e201119%_)
                (macro-module-not-found-exception-procedure _%e201119%_)
                (error '"not an instance"
                       'module-not-found-exception?
                       (cons 'module-not-found-exception-procedure
                             (cons _%e201119%_ '())))))
          (if (macro-module-not-found-exception? _%exn201116%_)
              (macro-module-not-found-exception-procedure _%exn201116%_)
              (error '"not an instance"
                     'module-not-found-exception?
                     (cons 'module-not-found-exception-procedure
                           (cons _%exn201116%_ '())))))))
  (define multiple-c-return-exception?
    (lambda (_%exn201110%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201110%_))
          (let ((_%e201113%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201110%_ 'exception))))
            (macro-multiple-c-return-exception? _%e201113%_))
          (macro-multiple-c-return-exception? _%exn201110%_))))
  (define no-such-file-or-directory-exception?
    (lambda (_%exn201106%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201106%_))
          (let ((_%e201108%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201106%_ 'exception))))
            (macro-no-such-file-or-directory-exception? _%e201108%_))
          (macro-no-such-file-or-directory-exception? _%exn201106%_))))
  (define no-such-file-or-directory-exception-arguments
    (lambda (_%exn201102%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201102%_))
          (let ((_%e201104%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201102%_ 'exception))))
            (if (macro-no-such-file-or-directory-exception? _%e201104%_)
                (macro-no-such-file-or-directory-exception-arguments
                 _%e201104%_)
                (error '"not an instance"
                       'no-such-file-or-directory-exception?
                       (cons 'no-such-file-or-directory-exception-arguments
                             (cons _%e201104%_ '())))))
          (if (macro-no-such-file-or-directory-exception? _%exn201102%_)
              (macro-no-such-file-or-directory-exception-arguments
               _%exn201102%_)
              (error '"not an instance"
                     'no-such-file-or-directory-exception?
                     (cons 'no-such-file-or-directory-exception-arguments
                           (cons _%exn201102%_ '())))))))
  (define no-such-file-or-directory-exception-procedure
    (lambda (_%exn201096%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201096%_))
          (let ((_%e201099%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201096%_ 'exception))))
            (if (macro-no-such-file-or-directory-exception? _%e201099%_)
                (macro-no-such-file-or-directory-exception-procedure
                 _%e201099%_)
                (error '"not an instance"
                       'no-such-file-or-directory-exception?
                       (cons 'no-such-file-or-directory-exception-procedure
                             (cons _%e201099%_ '())))))
          (if (macro-no-such-file-or-directory-exception? _%exn201096%_)
              (macro-no-such-file-or-directory-exception-procedure
               _%exn201096%_)
              (error '"not an instance"
                     'no-such-file-or-directory-exception?
                     (cons 'no-such-file-or-directory-exception-procedure
                           (cons _%exn201096%_ '())))))))
  (define noncontinuable-exception?
    (lambda (_%exn201092%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201092%_))
          (let ((_%e201094%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201092%_ 'exception))))
            (macro-noncontinuable-exception? _%e201094%_))
          (macro-noncontinuable-exception? _%exn201092%_))))
  (define noncontinuable-exception-reason
    (lambda (_%exn201086%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201086%_))
          (let ((_%e201089%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201086%_ 'exception))))
            (if (macro-noncontinuable-exception? _%e201089%_)
                (macro-noncontinuable-exception-reason _%e201089%_)
                (error '"not an instance"
                       'noncontinuable-exception?
                       (cons 'noncontinuable-exception-reason
                             (cons _%e201089%_ '())))))
          (if (macro-noncontinuable-exception? _%exn201086%_)
              (macro-noncontinuable-exception-reason _%exn201086%_)
              (error '"not an instance"
                     'noncontinuable-exception?
                     (cons 'noncontinuable-exception-reason
                           (cons _%exn201086%_ '())))))))
  (define nonempty-input-port-character-buffer-exception?
    (lambda (_%exn201082%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201082%_))
          (let ((_%e201084%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201082%_ 'exception))))
            (macro-nonempty-input-port-character-buffer-exception?
             _%e201084%_))
          (macro-nonempty-input-port-character-buffer-exception?
           _%exn201082%_))))
  (define nonempty-input-port-character-buffer-exception-arguments
    (lambda (_%exn201078%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201078%_))
          (let ((_%e201080%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201078%_ 'exception))))
            (if (macro-nonempty-input-port-character-buffer-exception?
                 _%e201080%_)
                (macro-nonempty-input-port-character-buffer-exception-arguments
                 _%e201080%_)
                (error '"not an instance"
                       'nonempty-input-port-character-buffer-exception?
                       (cons 'nonempty-input-port-character-buffer-exception-arguments
                             (cons _%e201080%_ '())))))
          (if (macro-nonempty-input-port-character-buffer-exception?
               _%exn201078%_)
              (macro-nonempty-input-port-character-buffer-exception-arguments
               _%exn201078%_)
              (error '"not an instance"
                     'nonempty-input-port-character-buffer-exception?
                     (cons 'nonempty-input-port-character-buffer-exception-arguments
                           (cons _%exn201078%_ '())))))))
  (define nonempty-input-port-character-buffer-exception-procedure
    (lambda (_%exn201072%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201072%_))
          (let ((_%e201075%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201072%_ 'exception))))
            (if (macro-nonempty-input-port-character-buffer-exception?
                 _%e201075%_)
                (macro-nonempty-input-port-character-buffer-exception-procedure
                 _%e201075%_)
                (error '"not an instance"
                       'nonempty-input-port-character-buffer-exception?
                       (cons 'nonempty-input-port-character-buffer-exception-procedure
                             (cons _%e201075%_ '())))))
          (if (macro-nonempty-input-port-character-buffer-exception?
               _%exn201072%_)
              (macro-nonempty-input-port-character-buffer-exception-procedure
               _%exn201072%_)
              (error '"not an instance"
                     'nonempty-input-port-character-buffer-exception?
                     (cons 'nonempty-input-port-character-buffer-exception-procedure
                           (cons _%exn201072%_ '())))))))
  (define nonprocedure-operator-exception?
    (lambda (_%exn201068%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201068%_))
          (let ((_%e201070%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201068%_ 'exception))))
            (macro-nonprocedure-operator-exception? _%e201070%_))
          (macro-nonprocedure-operator-exception? _%exn201068%_))))
  (define nonprocedure-operator-exception-arguments
    (lambda (_%exn201064%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201064%_))
          (let ((_%e201066%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201064%_ 'exception))))
            (if (macro-nonprocedure-operator-exception? _%e201066%_)
                (macro-nonprocedure-operator-exception-arguments _%e201066%_)
                (error '"not an instance"
                       'nonprocedure-operator-exception?
                       (cons 'nonprocedure-operator-exception-arguments
                             (cons _%e201066%_ '())))))
          (if (macro-nonprocedure-operator-exception? _%exn201064%_)
              (macro-nonprocedure-operator-exception-arguments _%exn201064%_)
              (error '"not an instance"
                     'nonprocedure-operator-exception?
                     (cons 'nonprocedure-operator-exception-arguments
                           (cons _%exn201064%_ '())))))))
  (define nonprocedure-operator-exception-code
    (lambda (_%exn201060%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201060%_))
          (let ((_%e201062%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201060%_ 'exception))))
            (if (macro-nonprocedure-operator-exception? _%e201062%_)
                (macro-nonprocedure-operator-exception-code _%e201062%_)
                (error '"not an instance"
                       'nonprocedure-operator-exception?
                       (cons 'nonprocedure-operator-exception-code
                             (cons _%e201062%_ '())))))
          (if (macro-nonprocedure-operator-exception? _%exn201060%_)
              (macro-nonprocedure-operator-exception-code _%exn201060%_)
              (error '"not an instance"
                     'nonprocedure-operator-exception?
                     (cons 'nonprocedure-operator-exception-code
                           (cons _%exn201060%_ '())))))))
  (define nonprocedure-operator-exception-operator
    (lambda (_%exn201056%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201056%_))
          (let ((_%e201058%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201056%_ 'exception))))
            (if (macro-nonprocedure-operator-exception? _%e201058%_)
                (macro-nonprocedure-operator-exception-operator _%e201058%_)
                (error '"not an instance"
                       'nonprocedure-operator-exception?
                       (cons 'nonprocedure-operator-exception-operator
                             (cons _%e201058%_ '())))))
          (if (macro-nonprocedure-operator-exception? _%exn201056%_)
              (macro-nonprocedure-operator-exception-operator _%exn201056%_)
              (error '"not an instance"
                     'nonprocedure-operator-exception?
                     (cons 'nonprocedure-operator-exception-operator
                           (cons _%exn201056%_ '())))))))
  (define nonprocedure-operator-exception-rte
    (lambda (_%exn201050%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201050%_))
          (let ((_%e201053%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201050%_ 'exception))))
            (if (macro-nonprocedure-operator-exception? _%e201053%_)
                (macro-nonprocedure-operator-exception-rte _%e201053%_)
                (error '"not an instance"
                       'nonprocedure-operator-exception?
                       (cons 'nonprocedure-operator-exception-rte
                             (cons _%e201053%_ '())))))
          (if (macro-nonprocedure-operator-exception? _%exn201050%_)
              (macro-nonprocedure-operator-exception-rte _%exn201050%_)
              (error '"not an instance"
                     'nonprocedure-operator-exception?
                     (cons 'nonprocedure-operator-exception-rte
                           (cons _%exn201050%_ '())))))))
  (define not-in-compilation-context-exception?
    (lambda (_%exn201046%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201046%_))
          (let ((_%e201048%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201046%_ 'exception))))
            (macro-not-in-compilation-context-exception? _%e201048%_))
          (macro-not-in-compilation-context-exception? _%exn201046%_))))
  (define not-in-compilation-context-exception-arguments
    (lambda (_%exn201042%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201042%_))
          (let ((_%e201044%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201042%_ 'exception))))
            (if (macro-not-in-compilation-context-exception? _%e201044%_)
                (macro-not-in-compilation-context-exception-arguments
                 _%e201044%_)
                (error '"not an instance"
                       'not-in-compilation-context-exception?
                       (cons 'not-in-compilation-context-exception-arguments
                             (cons _%e201044%_ '())))))
          (if (macro-not-in-compilation-context-exception? _%exn201042%_)
              (macro-not-in-compilation-context-exception-arguments
               _%exn201042%_)
              (error '"not an instance"
                     'not-in-compilation-context-exception?
                     (cons 'not-in-compilation-context-exception-arguments
                           (cons _%exn201042%_ '())))))))
  (define not-in-compilation-context-exception-procedure
    (lambda (_%exn201036%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201036%_))
          (let ((_%e201039%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201036%_ 'exception))))
            (if (macro-not-in-compilation-context-exception? _%e201039%_)
                (macro-not-in-compilation-context-exception-procedure
                 _%e201039%_)
                (error '"not an instance"
                       'not-in-compilation-context-exception?
                       (cons 'not-in-compilation-context-exception-procedure
                             (cons _%e201039%_ '())))))
          (if (macro-not-in-compilation-context-exception? _%exn201036%_)
              (macro-not-in-compilation-context-exception-procedure
               _%exn201036%_)
              (error '"not an instance"
                     'not-in-compilation-context-exception?
                     (cons 'not-in-compilation-context-exception-procedure
                           (cons _%exn201036%_ '())))))))
  (define number-of-arguments-limit-exception?
    (lambda (_%exn201032%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201032%_))
          (let ((_%e201034%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201032%_ 'exception))))
            (macro-number-of-arguments-limit-exception? _%e201034%_))
          (macro-number-of-arguments-limit-exception? _%exn201032%_))))
  (define number-of-arguments-limit-exception-arguments
    (lambda (_%exn201028%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201028%_))
          (let ((_%e201030%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201028%_ 'exception))))
            (if (macro-number-of-arguments-limit-exception? _%e201030%_)
                (macro-number-of-arguments-limit-exception-arguments
                 _%e201030%_)
                (error '"not an instance"
                       'number-of-arguments-limit-exception?
                       (cons 'number-of-arguments-limit-exception-arguments
                             (cons _%e201030%_ '())))))
          (if (macro-number-of-arguments-limit-exception? _%exn201028%_)
              (macro-number-of-arguments-limit-exception-arguments
               _%exn201028%_)
              (error '"not an instance"
                     'number-of-arguments-limit-exception?
                     (cons 'number-of-arguments-limit-exception-arguments
                           (cons _%exn201028%_ '())))))))
  (define number-of-arguments-limit-exception-procedure
    (lambda (_%exn201022%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201022%_))
          (let ((_%e201025%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201022%_ 'exception))))
            (if (macro-number-of-arguments-limit-exception? _%e201025%_)
                (macro-number-of-arguments-limit-exception-procedure
                 _%e201025%_)
                (error '"not an instance"
                       'number-of-arguments-limit-exception?
                       (cons 'number-of-arguments-limit-exception-procedure
                             (cons _%e201025%_ '())))))
          (if (macro-number-of-arguments-limit-exception? _%exn201022%_)
              (macro-number-of-arguments-limit-exception-procedure
               _%exn201022%_)
              (error '"not an instance"
                     'number-of-arguments-limit-exception?
                     (cons 'number-of-arguments-limit-exception-procedure
                           (cons _%exn201022%_ '())))))))
  (define os-exception?
    (lambda (_%exn201018%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201018%_))
          (let ((_%e201020%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201018%_ 'exception))))
            (macro-os-exception? _%e201020%_))
          (macro-os-exception? _%exn201018%_))))
  (define os-exception-arguments
    (lambda (_%exn201014%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201014%_))
          (let ((_%e201016%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201014%_ 'exception))))
            (if (macro-os-exception? _%e201016%_)
                (macro-os-exception-arguments _%e201016%_)
                (error '"not an instance"
                       'os-exception?
                       (cons 'os-exception-arguments (cons _%e201016%_ '())))))
          (if (macro-os-exception? _%exn201014%_)
              (macro-os-exception-arguments _%exn201014%_)
              (error '"not an instance"
                     'os-exception?
                     (cons 'os-exception-arguments
                           (cons _%exn201014%_ '())))))))
  (define os-exception-code
    (lambda (_%exn201010%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201010%_))
          (let ((_%e201012%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201010%_ 'exception))))
            (if (macro-os-exception? _%e201012%_)
                (macro-os-exception-code _%e201012%_)
                (error '"not an instance"
                       'os-exception?
                       (cons 'os-exception-code (cons _%e201012%_ '())))))
          (if (macro-os-exception? _%exn201010%_)
              (macro-os-exception-code _%exn201010%_)
              (error '"not an instance"
                     'os-exception?
                     (cons 'os-exception-code (cons _%exn201010%_ '())))))))
  (define os-exception-message
    (lambda (_%exn201006%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201006%_))
          (let ((_%e201008%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201006%_ 'exception))))
            (if (macro-os-exception? _%e201008%_)
                (macro-os-exception-message _%e201008%_)
                (error '"not an instance"
                       'os-exception?
                       (cons 'os-exception-message (cons _%e201008%_ '())))))
          (if (macro-os-exception? _%exn201006%_)
              (macro-os-exception-message _%exn201006%_)
              (error '"not an instance"
                     'os-exception?
                     (cons 'os-exception-message (cons _%exn201006%_ '())))))))
  (define os-exception-procedure
    (lambda (_%exn201000%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn201000%_))
          (let ((_%e201003%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn201000%_ 'exception))))
            (if (macro-os-exception? _%e201003%_)
                (macro-os-exception-procedure _%e201003%_)
                (error '"not an instance"
                       'os-exception?
                       (cons 'os-exception-procedure (cons _%e201003%_ '())))))
          (if (macro-os-exception? _%exn201000%_)
              (macro-os-exception-procedure _%exn201000%_)
              (error '"not an instance"
                     'os-exception?
                     (cons 'os-exception-procedure
                           (cons _%exn201000%_ '())))))))
  (define permission-denied-exception?
    (lambda (_%exn200996%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200996%_))
          (let ((_%e200998%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200996%_ 'exception))))
            (macro-permission-denied-exception? _%e200998%_))
          (macro-permission-denied-exception? _%exn200996%_))))
  (define permission-denied-exception-arguments
    (lambda (_%exn200992%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200992%_))
          (let ((_%e200994%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200992%_ 'exception))))
            (if (macro-permission-denied-exception? _%e200994%_)
                (macro-permission-denied-exception-arguments _%e200994%_)
                (error '"not an instance"
                       'permission-denied-exception?
                       (cons 'permission-denied-exception-arguments
                             (cons _%e200994%_ '())))))
          (if (macro-permission-denied-exception? _%exn200992%_)
              (macro-permission-denied-exception-arguments _%exn200992%_)
              (error '"not an instance"
                     'permission-denied-exception?
                     (cons 'permission-denied-exception-arguments
                           (cons _%exn200992%_ '())))))))
  (define permission-denied-exception-procedure
    (lambda (_%exn200986%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200986%_))
          (let ((_%e200989%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200986%_ 'exception))))
            (if (macro-permission-denied-exception? _%e200989%_)
                (macro-permission-denied-exception-procedure _%e200989%_)
                (error '"not an instance"
                       'permission-denied-exception?
                       (cons 'permission-denied-exception-procedure
                             (cons _%e200989%_ '())))))
          (if (macro-permission-denied-exception? _%exn200986%_)
              (macro-permission-denied-exception-procedure _%exn200986%_)
              (error '"not an instance"
                     'permission-denied-exception?
                     (cons 'permission-denied-exception-procedure
                           (cons _%exn200986%_ '())))))))
  (define range-exception?
    (lambda (_%exn200982%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200982%_))
          (let ((_%e200984%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200982%_ 'exception))))
            (macro-range-exception? _%e200984%_))
          (macro-range-exception? _%exn200982%_))))
  (define range-exception-arg-id
    (lambda (_%exn200978%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200978%_))
          (let ((_%e200980%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200978%_ 'exception))))
            (if (macro-range-exception? _%e200980%_)
                (macro-range-exception-arg-id _%e200980%_)
                (error '"not an instance"
                       'range-exception?
                       (cons 'range-exception-arg-id (cons _%e200980%_ '())))))
          (if (macro-range-exception? _%exn200978%_)
              (macro-range-exception-arg-id _%exn200978%_)
              (error '"not an instance"
                     'range-exception?
                     (cons 'range-exception-arg-id
                           (cons _%exn200978%_ '())))))))
  (define range-exception-arguments
    (lambda (_%exn200974%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200974%_))
          (let ((_%e200976%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200974%_ 'exception))))
            (if (macro-range-exception? _%e200976%_)
                (macro-range-exception-arguments _%e200976%_)
                (error '"not an instance"
                       'range-exception?
                       (cons 'range-exception-arguments
                             (cons _%e200976%_ '())))))
          (if (macro-range-exception? _%exn200974%_)
              (macro-range-exception-arguments _%exn200974%_)
              (error '"not an instance"
                     'range-exception?
                     (cons 'range-exception-arguments
                           (cons _%exn200974%_ '())))))))
  (define range-exception-procedure
    (lambda (_%exn200968%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200968%_))
          (let ((_%e200971%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200968%_ 'exception))))
            (if (macro-range-exception? _%e200971%_)
                (macro-range-exception-procedure _%e200971%_)
                (error '"not an instance"
                       'range-exception?
                       (cons 'range-exception-procedure
                             (cons _%e200971%_ '())))))
          (if (macro-range-exception? _%exn200968%_)
              (macro-range-exception-procedure _%exn200968%_)
              (error '"not an instance"
                     'range-exception?
                     (cons 'range-exception-procedure
                           (cons _%exn200968%_ '())))))))
  (define rpc-remote-error-exception?
    (lambda (_%exn200964%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200964%_))
          (let ((_%e200966%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200964%_ 'exception))))
            (macro-rpc-remote-error-exception? _%e200966%_))
          (macro-rpc-remote-error-exception? _%exn200964%_))))
  (define rpc-remote-error-exception-arguments
    (lambda (_%exn200960%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200960%_))
          (let ((_%e200962%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200960%_ 'exception))))
            (if (macro-rpc-remote-error-exception? _%e200962%_)
                (macro-rpc-remote-error-exception-arguments _%e200962%_)
                (error '"not an instance"
                       'rpc-remote-error-exception?
                       (cons 'rpc-remote-error-exception-arguments
                             (cons _%e200962%_ '())))))
          (if (macro-rpc-remote-error-exception? _%exn200960%_)
              (macro-rpc-remote-error-exception-arguments _%exn200960%_)
              (error '"not an instance"
                     'rpc-remote-error-exception?
                     (cons 'rpc-remote-error-exception-arguments
                           (cons _%exn200960%_ '())))))))
  (define rpc-remote-error-exception-message
    (lambda (_%exn200956%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200956%_))
          (let ((_%e200958%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200956%_ 'exception))))
            (if (macro-rpc-remote-error-exception? _%e200958%_)
                (macro-rpc-remote-error-exception-message _%e200958%_)
                (error '"not an instance"
                       'rpc-remote-error-exception?
                       (cons 'rpc-remote-error-exception-message
                             (cons _%e200958%_ '())))))
          (if (macro-rpc-remote-error-exception? _%exn200956%_)
              (macro-rpc-remote-error-exception-message _%exn200956%_)
              (error '"not an instance"
                     'rpc-remote-error-exception?
                     (cons 'rpc-remote-error-exception-message
                           (cons _%exn200956%_ '())))))))
  (define rpc-remote-error-exception-procedure
    (lambda (_%exn200950%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200950%_))
          (let ((_%e200953%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200950%_ 'exception))))
            (if (macro-rpc-remote-error-exception? _%e200953%_)
                (macro-rpc-remote-error-exception-procedure _%e200953%_)
                (error '"not an instance"
                       'rpc-remote-error-exception?
                       (cons 'rpc-remote-error-exception-procedure
                             (cons _%e200953%_ '())))))
          (if (macro-rpc-remote-error-exception? _%exn200950%_)
              (macro-rpc-remote-error-exception-procedure _%exn200950%_)
              (error '"not an instance"
                     'rpc-remote-error-exception?
                     (cons 'rpc-remote-error-exception-procedure
                           (cons _%exn200950%_ '())))))))
  (define scheduler-exception?
    (lambda (_%exn200946%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200946%_))
          (let ((_%e200948%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200946%_ 'exception))))
            (macro-scheduler-exception? _%e200948%_))
          (macro-scheduler-exception? _%exn200946%_))))
  (define scheduler-exception-reason
    (lambda (_%exn200940%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200940%_))
          (let ((_%e200943%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200940%_ 'exception))))
            (if (macro-scheduler-exception? _%e200943%_)
                (macro-scheduler-exception-reason _%e200943%_)
                (error '"not an instance"
                       'scheduler-exception?
                       (cons 'scheduler-exception-reason
                             (cons _%e200943%_ '())))))
          (if (macro-scheduler-exception? _%exn200940%_)
              (macro-scheduler-exception-reason _%exn200940%_)
              (error '"not an instance"
                     'scheduler-exception?
                     (cons 'scheduler-exception-reason
                           (cons _%exn200940%_ '())))))))
  (define sfun-conversion-exception?
    (lambda (_%exn200936%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200936%_))
          (let ((_%e200938%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200936%_ 'exception))))
            (macro-sfun-conversion-exception? _%e200938%_))
          (macro-sfun-conversion-exception? _%exn200936%_))))
  (define sfun-conversion-exception-arguments
    (lambda (_%exn200932%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200932%_))
          (let ((_%e200934%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200932%_ 'exception))))
            (if (macro-sfun-conversion-exception? _%e200934%_)
                (macro-sfun-conversion-exception-arguments _%e200934%_)
                (error '"not an instance"
                       'sfun-conversion-exception?
                       (cons 'sfun-conversion-exception-arguments
                             (cons _%e200934%_ '())))))
          (if (macro-sfun-conversion-exception? _%exn200932%_)
              (macro-sfun-conversion-exception-arguments _%exn200932%_)
              (error '"not an instance"
                     'sfun-conversion-exception?
                     (cons 'sfun-conversion-exception-arguments
                           (cons _%exn200932%_ '())))))))
  (define sfun-conversion-exception-code
    (lambda (_%exn200928%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200928%_))
          (let ((_%e200930%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200928%_ 'exception))))
            (if (macro-sfun-conversion-exception? _%e200930%_)
                (macro-sfun-conversion-exception-code _%e200930%_)
                (error '"not an instance"
                       'sfun-conversion-exception?
                       (cons 'sfun-conversion-exception-code
                             (cons _%e200930%_ '())))))
          (if (macro-sfun-conversion-exception? _%exn200928%_)
              (macro-sfun-conversion-exception-code _%exn200928%_)
              (error '"not an instance"
                     'sfun-conversion-exception?
                     (cons 'sfun-conversion-exception-code
                           (cons _%exn200928%_ '())))))))
  (define sfun-conversion-exception-message
    (lambda (_%exn200924%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200924%_))
          (let ((_%e200926%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200924%_ 'exception))))
            (if (macro-sfun-conversion-exception? _%e200926%_)
                (macro-sfun-conversion-exception-message _%e200926%_)
                (error '"not an instance"
                       'sfun-conversion-exception?
                       (cons 'sfun-conversion-exception-message
                             (cons _%e200926%_ '())))))
          (if (macro-sfun-conversion-exception? _%exn200924%_)
              (macro-sfun-conversion-exception-message _%exn200924%_)
              (error '"not an instance"
                     'sfun-conversion-exception?
                     (cons 'sfun-conversion-exception-message
                           (cons _%exn200924%_ '())))))))
  (define sfun-conversion-exception-procedure
    (lambda (_%exn200918%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200918%_))
          (let ((_%e200921%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200918%_ 'exception))))
            (if (macro-sfun-conversion-exception? _%e200921%_)
                (macro-sfun-conversion-exception-procedure _%e200921%_)
                (error '"not an instance"
                       'sfun-conversion-exception?
                       (cons 'sfun-conversion-exception-procedure
                             (cons _%e200921%_ '())))))
          (if (macro-sfun-conversion-exception? _%exn200918%_)
              (macro-sfun-conversion-exception-procedure _%exn200918%_)
              (error '"not an instance"
                     'sfun-conversion-exception?
                     (cons 'sfun-conversion-exception-procedure
                           (cons _%exn200918%_ '())))))))
  (define stack-overflow-exception?
    (lambda (_%exn200912%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200912%_))
          (let ((_%e200915%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200912%_ 'exception))))
            (macro-stack-overflow-exception? _%e200915%_))
          (macro-stack-overflow-exception? _%exn200912%_))))
  (define started-thread-exception?
    (lambda (_%exn200908%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200908%_))
          (let ((_%e200910%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200908%_ 'exception))))
            (macro-started-thread-exception? _%e200910%_))
          (macro-started-thread-exception? _%exn200908%_))))
  (define started-thread-exception-arguments
    (lambda (_%exn200904%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200904%_))
          (let ((_%e200906%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200904%_ 'exception))))
            (if (macro-started-thread-exception? _%e200906%_)
                (macro-started-thread-exception-arguments _%e200906%_)
                (error '"not an instance"
                       'started-thread-exception?
                       (cons 'started-thread-exception-arguments
                             (cons _%e200906%_ '())))))
          (if (macro-started-thread-exception? _%exn200904%_)
              (macro-started-thread-exception-arguments _%exn200904%_)
              (error '"not an instance"
                     'started-thread-exception?
                     (cons 'started-thread-exception-arguments
                           (cons _%exn200904%_ '())))))))
  (define started-thread-exception-procedure
    (lambda (_%exn200898%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200898%_))
          (let ((_%e200901%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200898%_ 'exception))))
            (if (macro-started-thread-exception? _%e200901%_)
                (macro-started-thread-exception-procedure _%e200901%_)
                (error '"not an instance"
                       'started-thread-exception?
                       (cons 'started-thread-exception-procedure
                             (cons _%e200901%_ '())))))
          (if (macro-started-thread-exception? _%exn200898%_)
              (macro-started-thread-exception-procedure _%exn200898%_)
              (error '"not an instance"
                     'started-thread-exception?
                     (cons 'started-thread-exception-procedure
                           (cons _%exn200898%_ '())))))))
  (define terminated-thread-exception?
    (lambda (_%exn200894%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200894%_))
          (let ((_%e200896%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200894%_ 'exception))))
            (macro-terminated-thread-exception? _%e200896%_))
          (macro-terminated-thread-exception? _%exn200894%_))))
  (define terminated-thread-exception-arguments
    (lambda (_%exn200890%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200890%_))
          (let ((_%e200892%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200890%_ 'exception))))
            (if (macro-terminated-thread-exception? _%e200892%_)
                (macro-terminated-thread-exception-arguments _%e200892%_)
                (error '"not an instance"
                       'terminated-thread-exception?
                       (cons 'terminated-thread-exception-arguments
                             (cons _%e200892%_ '())))))
          (if (macro-terminated-thread-exception? _%exn200890%_)
              (macro-terminated-thread-exception-arguments _%exn200890%_)
              (error '"not an instance"
                     'terminated-thread-exception?
                     (cons 'terminated-thread-exception-arguments
                           (cons _%exn200890%_ '())))))))
  (define terminated-thread-exception-procedure
    (lambda (_%exn200884%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200884%_))
          (let ((_%e200887%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200884%_ 'exception))))
            (if (macro-terminated-thread-exception? _%e200887%_)
                (macro-terminated-thread-exception-procedure _%e200887%_)
                (error '"not an instance"
                       'terminated-thread-exception?
                       (cons 'terminated-thread-exception-procedure
                             (cons _%e200887%_ '())))))
          (if (macro-terminated-thread-exception? _%exn200884%_)
              (macro-terminated-thread-exception-procedure _%exn200884%_)
              (error '"not an instance"
                     'terminated-thread-exception?
                     (cons 'terminated-thread-exception-procedure
                           (cons _%exn200884%_ '())))))))
  (define type-exception?
    (lambda (_%exn200880%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200880%_))
          (let ((_%e200882%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200880%_ 'exception))))
            (macro-type-exception? _%e200882%_))
          (macro-type-exception? _%exn200880%_))))
  (define type-exception-arg-id
    (lambda (_%exn200876%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200876%_))
          (let ((_%e200878%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200876%_ 'exception))))
            (if (macro-type-exception? _%e200878%_)
                (macro-type-exception-arg-id _%e200878%_)
                (error '"not an instance"
                       'type-exception?
                       (cons 'type-exception-arg-id (cons _%e200878%_ '())))))
          (if (macro-type-exception? _%exn200876%_)
              (macro-type-exception-arg-id _%exn200876%_)
              (error '"not an instance"
                     'type-exception?
                     (cons 'type-exception-arg-id
                           (cons _%exn200876%_ '())))))))
  (define type-exception-arguments
    (lambda (_%exn200872%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200872%_))
          (let ((_%e200874%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200872%_ 'exception))))
            (if (macro-type-exception? _%e200874%_)
                (macro-type-exception-arguments _%e200874%_)
                (error '"not an instance"
                       'type-exception?
                       (cons 'type-exception-arguments
                             (cons _%e200874%_ '())))))
          (if (macro-type-exception? _%exn200872%_)
              (macro-type-exception-arguments _%exn200872%_)
              (error '"not an instance"
                     'type-exception?
                     (cons 'type-exception-arguments
                           (cons _%exn200872%_ '())))))))
  (define type-exception-procedure
    (lambda (_%exn200868%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200868%_))
          (let ((_%e200870%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200868%_ 'exception))))
            (if (macro-type-exception? _%e200870%_)
                (macro-type-exception-procedure _%e200870%_)
                (error '"not an instance"
                       'type-exception?
                       (cons 'type-exception-procedure
                             (cons _%e200870%_ '())))))
          (if (macro-type-exception? _%exn200868%_)
              (macro-type-exception-procedure _%exn200868%_)
              (error '"not an instance"
                     'type-exception?
                     (cons 'type-exception-procedure
                           (cons _%exn200868%_ '())))))))
  (define type-exception-type-id
    (lambda (_%exn200862%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200862%_))
          (let ((_%e200865%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200862%_ 'exception))))
            (if (macro-type-exception? _%e200865%_)
                (macro-type-exception-type-id _%e200865%_)
                (error '"not an instance"
                       'type-exception?
                       (cons 'type-exception-type-id (cons _%e200865%_ '())))))
          (if (macro-type-exception? _%exn200862%_)
              (macro-type-exception-type-id _%exn200862%_)
              (error '"not an instance"
                     'type-exception?
                     (cons 'type-exception-type-id
                           (cons _%exn200862%_ '())))))))
  (define unbound-global-exception?
    (lambda (_%exn200858%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200858%_))
          (let ((_%e200860%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200858%_ 'exception))))
            (macro-unbound-global-exception? _%e200860%_))
          (macro-unbound-global-exception? _%exn200858%_))))
  (define unbound-global-exception-code
    (lambda (_%exn200854%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200854%_))
          (let ((_%e200856%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200854%_ 'exception))))
            (if (macro-unbound-global-exception? _%e200856%_)
                (macro-unbound-global-exception-code _%e200856%_)
                (error '"not an instance"
                       'unbound-global-exception?
                       (cons 'unbound-global-exception-code
                             (cons _%e200856%_ '())))))
          (if (macro-unbound-global-exception? _%exn200854%_)
              (macro-unbound-global-exception-code _%exn200854%_)
              (error '"not an instance"
                     'unbound-global-exception?
                     (cons 'unbound-global-exception-code
                           (cons _%exn200854%_ '())))))))
  (define unbound-global-exception-rte
    (lambda (_%exn200850%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200850%_))
          (let ((_%e200852%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200850%_ 'exception))))
            (if (macro-unbound-global-exception? _%e200852%_)
                (macro-unbound-global-exception-rte _%e200852%_)
                (error '"not an instance"
                       'unbound-global-exception?
                       (cons 'unbound-global-exception-rte
                             (cons _%e200852%_ '())))))
          (if (macro-unbound-global-exception? _%exn200850%_)
              (macro-unbound-global-exception-rte _%exn200850%_)
              (error '"not an instance"
                     'unbound-global-exception?
                     (cons 'unbound-global-exception-rte
                           (cons _%exn200850%_ '())))))))
  (define unbound-global-exception-variable
    (lambda (_%exn200844%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200844%_))
          (let ((_%e200847%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200844%_ 'exception))))
            (if (macro-unbound-global-exception? _%e200847%_)
                (macro-unbound-global-exception-variable _%e200847%_)
                (error '"not an instance"
                       'unbound-global-exception?
                       (cons 'unbound-global-exception-variable
                             (cons _%e200847%_ '())))))
          (if (macro-unbound-global-exception? _%exn200844%_)
              (macro-unbound-global-exception-variable _%exn200844%_)
              (error '"not an instance"
                     'unbound-global-exception?
                     (cons 'unbound-global-exception-variable
                           (cons _%exn200844%_ '())))))))
  (define unbound-key-exception?
    (lambda (_%exn200840%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200840%_))
          (let ((_%e200842%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200840%_ 'exception))))
            (macro-unbound-key-exception? _%e200842%_))
          (macro-unbound-key-exception? _%exn200840%_))))
  (define unbound-key-exception-arguments
    (lambda (_%exn200836%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200836%_))
          (let ((_%e200838%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200836%_ 'exception))))
            (if (macro-unbound-key-exception? _%e200838%_)
                (macro-unbound-key-exception-arguments _%e200838%_)
                (error '"not an instance"
                       'unbound-key-exception?
                       (cons 'unbound-key-exception-arguments
                             (cons _%e200838%_ '())))))
          (if (macro-unbound-key-exception? _%exn200836%_)
              (macro-unbound-key-exception-arguments _%exn200836%_)
              (error '"not an instance"
                     'unbound-key-exception?
                     (cons 'unbound-key-exception-arguments
                           (cons _%exn200836%_ '())))))))
  (define unbound-key-exception-procedure
    (lambda (_%exn200830%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200830%_))
          (let ((_%e200833%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200830%_ 'exception))))
            (if (macro-unbound-key-exception? _%e200833%_)
                (macro-unbound-key-exception-procedure _%e200833%_)
                (error '"not an instance"
                       'unbound-key-exception?
                       (cons 'unbound-key-exception-procedure
                             (cons _%e200833%_ '())))))
          (if (macro-unbound-key-exception? _%exn200830%_)
              (macro-unbound-key-exception-procedure _%exn200830%_)
              (error '"not an instance"
                     'unbound-key-exception?
                     (cons 'unbound-key-exception-procedure
                           (cons _%exn200830%_ '())))))))
  (define unbound-os-environment-variable-exception?
    (lambda (_%exn200826%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200826%_))
          (let ((_%e200828%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200826%_ 'exception))))
            (macro-unbound-os-environment-variable-exception? _%e200828%_))
          (macro-unbound-os-environment-variable-exception? _%exn200826%_))))
  (define unbound-os-environment-variable-exception-arguments
    (lambda (_%exn200822%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200822%_))
          (let ((_%e200824%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200822%_ 'exception))))
            (if (macro-unbound-os-environment-variable-exception? _%e200824%_)
                (macro-unbound-os-environment-variable-exception-arguments
                 _%e200824%_)
                (error '"not an instance"
                       'unbound-os-environment-variable-exception?
                       (cons 'unbound-os-environment-variable-exception-arguments
                             (cons _%e200824%_ '())))))
          (if (macro-unbound-os-environment-variable-exception? _%exn200822%_)
              (macro-unbound-os-environment-variable-exception-arguments
               _%exn200822%_)
              (error '"not an instance"
                     'unbound-os-environment-variable-exception?
                     (cons 'unbound-os-environment-variable-exception-arguments
                           (cons _%exn200822%_ '())))))))
  (define unbound-os-environment-variable-exception-procedure
    (lambda (_%exn200816%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200816%_))
          (let ((_%e200819%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200816%_ 'exception))))
            (if (macro-unbound-os-environment-variable-exception? _%e200819%_)
                (macro-unbound-os-environment-variable-exception-procedure
                 _%e200819%_)
                (error '"not an instance"
                       'unbound-os-environment-variable-exception?
                       (cons 'unbound-os-environment-variable-exception-procedure
                             (cons _%e200819%_ '())))))
          (if (macro-unbound-os-environment-variable-exception? _%exn200816%_)
              (macro-unbound-os-environment-variable-exception-procedure
               _%exn200816%_)
              (error '"not an instance"
                     'unbound-os-environment-variable-exception?
                     (cons 'unbound-os-environment-variable-exception-procedure
                           (cons _%exn200816%_ '())))))))
  (define unbound-serial-number-exception?
    (lambda (_%exn200812%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200812%_))
          (let ((_%e200814%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200812%_ 'exception))))
            (macro-unbound-serial-number-exception? _%e200814%_))
          (macro-unbound-serial-number-exception? _%exn200812%_))))
  (define unbound-serial-number-exception-arguments
    (lambda (_%exn200808%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200808%_))
          (let ((_%e200810%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200808%_ 'exception))))
            (if (macro-unbound-serial-number-exception? _%e200810%_)
                (macro-unbound-serial-number-exception-arguments _%e200810%_)
                (error '"not an instance"
                       'unbound-serial-number-exception?
                       (cons 'unbound-serial-number-exception-arguments
                             (cons _%e200810%_ '())))))
          (if (macro-unbound-serial-number-exception? _%exn200808%_)
              (macro-unbound-serial-number-exception-arguments _%exn200808%_)
              (error '"not an instance"
                     'unbound-serial-number-exception?
                     (cons 'unbound-serial-number-exception-arguments
                           (cons _%exn200808%_ '())))))))
  (define unbound-serial-number-exception-procedure
    (lambda (_%exn200802%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200802%_))
          (let ((_%e200805%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200802%_ 'exception))))
            (if (macro-unbound-serial-number-exception? _%e200805%_)
                (macro-unbound-serial-number-exception-procedure _%e200805%_)
                (error '"not an instance"
                       'unbound-serial-number-exception?
                       (cons 'unbound-serial-number-exception-procedure
                             (cons _%e200805%_ '())))))
          (if (macro-unbound-serial-number-exception? _%exn200802%_)
              (macro-unbound-serial-number-exception-procedure _%exn200802%_)
              (error '"not an instance"
                     'unbound-serial-number-exception?
                     (cons 'unbound-serial-number-exception-procedure
                           (cons _%exn200802%_ '())))))))
  (define uncaught-exception?
    (lambda (_%exn200798%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200798%_))
          (let ((_%e200800%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200798%_ 'exception))))
            (macro-uncaught-exception? _%e200800%_))
          (macro-uncaught-exception? _%exn200798%_))))
  (define uncaught-exception-arguments
    (lambda (_%exn200794%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200794%_))
          (let ((_%e200796%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200794%_ 'exception))))
            (if (macro-uncaught-exception? _%e200796%_)
                (macro-uncaught-exception-arguments _%e200796%_)
                (error '"not an instance"
                       'uncaught-exception?
                       (cons 'uncaught-exception-arguments
                             (cons _%e200796%_ '())))))
          (if (macro-uncaught-exception? _%exn200794%_)
              (macro-uncaught-exception-arguments _%exn200794%_)
              (error '"not an instance"
                     'uncaught-exception?
                     (cons 'uncaught-exception-arguments
                           (cons _%exn200794%_ '())))))))
  (define uncaught-exception-procedure
    (lambda (_%exn200790%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200790%_))
          (let ((_%e200792%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200790%_ 'exception))))
            (if (macro-uncaught-exception? _%e200792%_)
                (macro-uncaught-exception-procedure _%e200792%_)
                (error '"not an instance"
                       'uncaught-exception?
                       (cons 'uncaught-exception-procedure
                             (cons _%e200792%_ '())))))
          (if (macro-uncaught-exception? _%exn200790%_)
              (macro-uncaught-exception-procedure _%exn200790%_)
              (error '"not an instance"
                     'uncaught-exception?
                     (cons 'uncaught-exception-procedure
                           (cons _%exn200790%_ '())))))))
  (define uncaught-exception-reason
    (lambda (_%exn200784%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200784%_))
          (let ((_%e200787%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200784%_ 'exception))))
            (if (macro-uncaught-exception? _%e200787%_)
                (macro-uncaught-exception-reason _%e200787%_)
                (error '"not an instance"
                       'uncaught-exception?
                       (cons 'uncaught-exception-reason
                             (cons _%e200787%_ '())))))
          (if (macro-uncaught-exception? _%exn200784%_)
              (macro-uncaught-exception-reason _%exn200784%_)
              (error '"not an instance"
                     'uncaught-exception?
                     (cons 'uncaught-exception-reason
                           (cons _%exn200784%_ '())))))))
  (define uninitialized-thread-exception?
    (lambda (_%exn200780%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200780%_))
          (let ((_%e200782%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200780%_ 'exception))))
            (macro-uninitialized-thread-exception? _%e200782%_))
          (macro-uninitialized-thread-exception? _%exn200780%_))))
  (define uninitialized-thread-exception-arguments
    (lambda (_%exn200776%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200776%_))
          (let ((_%e200778%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200776%_ 'exception))))
            (if (macro-uninitialized-thread-exception? _%e200778%_)
                (macro-uninitialized-thread-exception-arguments _%e200778%_)
                (error '"not an instance"
                       'uninitialized-thread-exception?
                       (cons 'uninitialized-thread-exception-arguments
                             (cons _%e200778%_ '())))))
          (if (macro-uninitialized-thread-exception? _%exn200776%_)
              (macro-uninitialized-thread-exception-arguments _%exn200776%_)
              (error '"not an instance"
                     'uninitialized-thread-exception?
                     (cons 'uninitialized-thread-exception-arguments
                           (cons _%exn200776%_ '())))))))
  (define uninitialized-thread-exception-procedure
    (lambda (_%exn200770%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200770%_))
          (let ((_%e200773%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200770%_ 'exception))))
            (if (macro-uninitialized-thread-exception? _%e200773%_)
                (macro-uninitialized-thread-exception-procedure _%e200773%_)
                (error '"not an instance"
                       'uninitialized-thread-exception?
                       (cons 'uninitialized-thread-exception-procedure
                             (cons _%e200773%_ '())))))
          (if (macro-uninitialized-thread-exception? _%exn200770%_)
              (macro-uninitialized-thread-exception-procedure _%exn200770%_)
              (error '"not an instance"
                     'uninitialized-thread-exception?
                     (cons 'uninitialized-thread-exception-procedure
                           (cons _%exn200770%_ '())))))))
  (define unknown-keyword-argument-exception?
    (lambda (_%exn200766%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200766%_))
          (let ((_%e200768%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200766%_ 'exception))))
            (macro-unknown-keyword-argument-exception? _%e200768%_))
          (macro-unknown-keyword-argument-exception? _%exn200766%_))))
  (define unknown-keyword-argument-exception-arguments
    (lambda (_%exn200762%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200762%_))
          (let ((_%e200764%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200762%_ 'exception))))
            (if (macro-unknown-keyword-argument-exception? _%e200764%_)
                (macro-unknown-keyword-argument-exception-arguments
                 _%e200764%_)
                (error '"not an instance"
                       'unknown-keyword-argument-exception?
                       (cons 'unknown-keyword-argument-exception-arguments
                             (cons _%e200764%_ '())))))
          (if (macro-unknown-keyword-argument-exception? _%exn200762%_)
              (macro-unknown-keyword-argument-exception-arguments
               _%exn200762%_)
              (error '"not an instance"
                     'unknown-keyword-argument-exception?
                     (cons 'unknown-keyword-argument-exception-arguments
                           (cons _%exn200762%_ '())))))))
  (define unknown-keyword-argument-exception-procedure
    (lambda (_%exn200756%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200756%_))
          (let ((_%e200759%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200756%_ 'exception))))
            (if (macro-unknown-keyword-argument-exception? _%e200759%_)
                (macro-unknown-keyword-argument-exception-procedure
                 _%e200759%_)
                (error '"not an instance"
                       'unknown-keyword-argument-exception?
                       (cons 'unknown-keyword-argument-exception-procedure
                             (cons _%e200759%_ '())))))
          (if (macro-unknown-keyword-argument-exception? _%exn200756%_)
              (macro-unknown-keyword-argument-exception-procedure
               _%exn200756%_)
              (error '"not an instance"
                     'unknown-keyword-argument-exception?
                     (cons 'unknown-keyword-argument-exception-procedure
                           (cons _%exn200756%_ '())))))))
  (define unterminated-process-exception?
    (lambda (_%exn200752%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200752%_))
          (let ((_%e200754%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200752%_ 'exception))))
            (macro-unterminated-process-exception? _%e200754%_))
          (macro-unterminated-process-exception? _%exn200752%_))))
  (define unterminated-process-exception-arguments
    (lambda (_%exn200748%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200748%_))
          (let ((_%e200750%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200748%_ 'exception))))
            (if (macro-unterminated-process-exception? _%e200750%_)
                (macro-unterminated-process-exception-arguments _%e200750%_)
                (error '"not an instance"
                       'unterminated-process-exception?
                       (cons 'unterminated-process-exception-arguments
                             (cons _%e200750%_ '())))))
          (if (macro-unterminated-process-exception? _%exn200748%_)
              (macro-unterminated-process-exception-arguments _%exn200748%_)
              (error '"not an instance"
                     'unterminated-process-exception?
                     (cons 'unterminated-process-exception-arguments
                           (cons _%exn200748%_ '())))))))
  (define unterminated-process-exception-procedure
    (lambda (_%exn200742%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200742%_))
          (let ((_%e200745%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200742%_ 'exception))))
            (if (macro-unterminated-process-exception? _%e200745%_)
                (macro-unterminated-process-exception-procedure _%e200745%_)
                (error '"not an instance"
                       'unterminated-process-exception?
                       (cons 'unterminated-process-exception-procedure
                             (cons _%e200745%_ '())))))
          (if (macro-unterminated-process-exception? _%exn200742%_)
              (macro-unterminated-process-exception-procedure _%exn200742%_)
              (error '"not an instance"
                     'unterminated-process-exception?
                     (cons 'unterminated-process-exception-procedure
                           (cons _%exn200742%_ '())))))))
  (define wrong-number-of-arguments-exception?
    (lambda (_%exn200738%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200738%_))
          (let ((_%e200740%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200738%_ 'exception))))
            (macro-wrong-number-of-arguments-exception? _%e200740%_))
          (macro-wrong-number-of-arguments-exception? _%exn200738%_))))
  (define wrong-number-of-arguments-exception-arguments
    (lambda (_%exn200734%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200734%_))
          (let ((_%e200736%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200734%_ 'exception))))
            (if (macro-wrong-number-of-arguments-exception? _%e200736%_)
                (macro-wrong-number-of-arguments-exception-arguments
                 _%e200736%_)
                (error '"not an instance"
                       'wrong-number-of-arguments-exception?
                       (cons 'wrong-number-of-arguments-exception-arguments
                             (cons _%e200736%_ '())))))
          (if (macro-wrong-number-of-arguments-exception? _%exn200734%_)
              (macro-wrong-number-of-arguments-exception-arguments
               _%exn200734%_)
              (error '"not an instance"
                     'wrong-number-of-arguments-exception?
                     (cons 'wrong-number-of-arguments-exception-arguments
                           (cons _%exn200734%_ '())))))))
  (define wrong-number-of-arguments-exception-procedure
    (lambda (_%exn200728%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200728%_))
          (let ((_%e200731%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200728%_ 'exception))))
            (if (macro-wrong-number-of-arguments-exception? _%e200731%_)
                (macro-wrong-number-of-arguments-exception-procedure
                 _%e200731%_)
                (error '"not an instance"
                       'wrong-number-of-arguments-exception?
                       (cons 'wrong-number-of-arguments-exception-procedure
                             (cons _%e200731%_ '())))))
          (if (macro-wrong-number-of-arguments-exception? _%exn200728%_)
              (macro-wrong-number-of-arguments-exception-procedure
               _%exn200728%_)
              (error '"not an instance"
                     'wrong-number-of-arguments-exception?
                     (cons 'wrong-number-of-arguments-exception-procedure
                           (cons _%exn200728%_ '())))))))
  (define wrong-number-of-values-exception?
    (lambda (_%exn200724%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200724%_))
          (let ((_%e200726%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200724%_ 'exception))))
            (macro-wrong-number-of-values-exception? _%e200726%_))
          (macro-wrong-number-of-values-exception? _%exn200724%_))))
  (define wrong-number-of-values-exception-vals
    (lambda (_%exn200718%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200718%_))
          (let ((_%e200721%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200718%_ 'exception))))
            (if (macro-wrong-number-of-values-exception? _%e200721%_)
                (macro-wrong-number-of-values-exception-vals _%e200721%_)
                (error '"not an instance"
                       'wrong-number-of-values-exception?
                       (cons 'wrong-number-of-values-exception-vals
                             (cons _%e200721%_ '())))))
          (if (macro-wrong-number-of-values-exception? _%exn200718%_)
              (macro-wrong-number-of-values-exception-vals _%exn200718%_)
              (error '"not an instance"
                     'wrong-number-of-values-exception?
                     (cons 'wrong-number-of-values-exception-vals
                           (cons _%exn200718%_ '())))))))
  (define wrong-processor-c-return-exception?
    (lambda (_%exn200712%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn200712%_))
          (let ((_%e200715%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn200712%_ 'exception))))
            (macro-wrong-processor-c-return-exception? _%e200715%_))
          (macro-wrong-processor-c-return-exception? _%exn200712%_)))))
