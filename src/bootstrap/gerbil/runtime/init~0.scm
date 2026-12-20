(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define __runtime-initialized '#f)
  (define __interrupt-handler
    (lambda ()
      (if __DEBUG
          (begin
            (newline (current-error-port))
            (display '"--- continuation backtrace:" (current-error-port))
            (newline (current-error-port))
            (let ((_%stack-trace-head228232%_
                   (let ((_%$e228229%_
                          (string->number
                           (##getenv '"GERBIL_DEBUG_STACKTRACE" '"10"))))
                     (if _%$e228229%_ _%$e228229%_ '10))))
              (##continuation-capture
               (lambda (_%cont228234%_)
                 (display-continuation-backtrace
                  _%cont228234%_
                  (current-error-port)
                  '1
                  '1
                  '0
                  _%stack-trace-head228232%_)))))
          '#!void)
      (##default-user-interrupt-handler)))
  (define gerbil-runtime-init!
    (lambda (_%builtin-modules228050%_)
      (if __runtime-initialized
          '#!void
          (begin
            (let () (declare (not safe)) (dump-stack-trace? '#t))
            (let* ((_%home228052%_ (let () (##fast-call gerbil-home)))
                   (_%libdir228054%_ (path-expand '"lib" _%home228052%_))
                   (_%userpath228056%_
                    (path-expand '"lib" (let () (##fast-call gerbil-path))))
                   (_%loadpath228058%_
                    (if (##getenv '"GERBIL_BUILD_PREFIX" '#f)
                        (cons _%libdir228054%_ '())
                        (cons _%userpath228056%_ (cons _%libdir228054%_ '()))))
                   (_%loadpath228115%_
                    (let ((_%$e228060%_ (##getenv '"GERBIL_LOADPATH" '#f)))
                      (if _%$e228060%_
                          (let ((_%envvar228063%_ _%$e228060%_))
                            (##append
                             (filter (lambda (_%x228065%_)
                                       (not (let* ((_%str228078%_ _%x228065%_)
                                                   (_%str228085%_
                                                    (let ((_%val228082%_
                                                           _%str228078%_))
                                                      _%val228082%_)))
                                              (##fast-call
                                               __string-empty?
                                               _%str228085%_))))
                                     (let* ((_%str228091%_ _%envvar228063%_)
                                            (_%char228094%_ '#\:)
                                            (_%str228101%_
                                             (let ((_%val228098%_
                                                    _%str228091%_))
                                               (if (string? _%val228098%_)
                                                   _%val228098%_
                                                   (begin
                                                     (let ()
                                                       (declare (not safe))
                                                       (raise-contract-violation-error
                                                        '"contract violation"
                                                        'context:
                                                        'gerbil/runtime/init
                                                        'contract:
                                                        '(string? val)
                                                        'value:
                                                        _%val228098%_))
                                                     '#!void))))
                                            (_%char228110%_
                                             (let ((_%val228107%_
                                                    _%char228094%_))
                                               _%val228107%_)))
                                       (##fast-call
                                        __string-split
                                        _%str228101%_
                                        _%char228110%_)))
                             _%loadpath228058%_))
                          _%loadpath228058%_)))
                   (_%paths228118%_ _%loadpath228115%_)
                   (_%paths228127%_
                    (let ((_%val228122%_ _%paths228118%_))
                      (if (let ()
                            (##fast-call list-of?__1 string? _%val228122%_))
                          _%val228122%_
                          (begin
                            (let ()
                              (declare (not safe))
                              (raise-contract-violation-error
                               '"contract violation"
                               'context:
                               'gerbil/runtime/init
                               'contract:
                               '((lambda (val)
                                   (and (true val) (list-of? string? val)))
                                 val)
                               'value:
                               _%val228122%_))
                            '#!void)))))
              (##fast-call __set-load-path! _%paths228127%_))
            (for-each
             (lambda (_%mod228135%_)
               (let* ((_%h228143%_ __modules)
                      (_%key228146%_ _%mod228135%_)
                      (_%value228149%_ 'builtin)
                      (_%key228171%_
                       (let ((_%owner228163%_ _%h228143%_)
                             (_%candidate228165%_ _%key228146%_))
                         _%candidate228165%_))
                      (_%value228181%_
                       (let ((_%owner228173%_ _%h228143%_)
                             (_%candidate228175%_ _%value228149%_))
                         _%candidate228175%_)))
                 (##fast-call
                  __hash-put!
                  _%h228143%_
                  _%key228171%_
                  _%value228181%_))
               (let* ((_%h228188%_ __modules)
                      (_%key228191%_ (string-append _%mod228135%_ '"~0"))
                      (_%value228194%_ 'builtin)
                      (_%key228216%_
                       (let ((_%owner228208%_ _%h228188%_)
                             (_%candidate228210%_ _%key228191%_))
                         _%candidate228210%_))
                      (_%value228226%_
                       (let ((_%owner228218%_ _%h228188%_)
                             (_%candidate228220%_ _%value228194%_))
                         _%candidate228220%_)))
                 (##fast-call
                  __hash-put!
                  _%h228188%_
                  _%key228216%_
                  _%value228226%_)))
             _%builtin-modules228050%_)
            (current-user-interrupt-handler __interrupt-handler)
            (current-readtable __*readtable*)
            (random-source-randomize! default-random-source)
            (set! __runtime-initialized '#t))))))
