(declare (block) (standard-bindings) (extended-bindings))
(define replx
  (lambda ()
    (letrec ((_%write-reason227091%_
              (lambda (_%exn227119%_)
                (lambda (_%cont227121%_ _%port227122%_)
                  (##display-exception-in-context
                   _%exn227119%_
                   _%cont227121%_
                   _%port227122%_)
                  '#f))))
      (let* ((_%handler227109%_
              (lambda (_%exn227101%_)
                (##continuation-capture
                 (lambda (_%cont227107%_)
                   (##repl-within
                    _%cont227107%_
                    (let ()
                      (declare (not safe))
                      (_%write-reason227091%_ _%exn227101%_))
                    _%exn227101%_)))))
             (_%thunk227112%_ ##repl))
        (if (procedure? _%thunk227112%_)
            (let ()
              (##fast-call
               __with-exception-handler
               _%handler227109%_
               _%thunk227112%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/repl
                 'contract:
                 'procedure?
                 'value:
                 _%thunk227112%_))
              '#!void))))))
