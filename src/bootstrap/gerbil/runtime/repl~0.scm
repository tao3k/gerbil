(declare (block) (standard-bindings) (extended-bindings))
(define replx
  (lambda ()
    (letrec ((_%write-reason227342%_
              (lambda (_%exn227370%_)
                (lambda (_%cont227372%_ _%port227373%_)
                  (##display-exception-in-context
                   _%exn227370%_
                   _%cont227372%_
                   _%port227373%_)
                  '#f))))
      (let* ((_%handler227360%_
              (lambda (_%exn227352%_)
                (##continuation-capture
                 (lambda (_%cont227358%_)
                   (##repl-within
                    _%cont227358%_
                    (let ()
                      (declare (not safe))
                      (_%write-reason227342%_ _%exn227352%_))
                    _%exn227352%_)))))
             (_%thunk227363%_ ##repl))
        (if (procedure? _%thunk227363%_)
            (let ()
              (##fast-call
               __with-exception-handler
               _%handler227360%_
               _%thunk227363%_))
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
                 _%thunk227363%_))
              '#!void))))))
