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
            (let ((_%stack-trace-head228929%_
                   (let ((_%$e228926%_
                          (string->number
                           (##getenv '"GERBIL_DEBUG_STACKTRACE" '"10"))))
                     (if _%$e228926%_ _%$e228926%_ '10))))
              (##continuation-capture
               (lambda (_%cont228931%_)
                 (display-continuation-backtrace
                  _%cont228931%_
                  (current-error-port)
                  '1
                  '1
                  '0
                  _%stack-trace-head228929%_)))))
          '#!void)
      (##default-user-interrupt-handler)))
  (define gerbil-runtime-init!
    (lambda (_%builtin-modules228747%_)
      (if __runtime-initialized
          '#!void
          (begin
            (let () (declare (not safe)) (dump-stack-trace? '#t))
            (let* ((_%home228749%_ (let () (##fast-call gerbil-home)))
                   (_%libdir228751%_ (path-expand '"lib" _%home228749%_))
                   (_%userpath228753%_
                    (path-expand '"lib" (let () (##fast-call gerbil-path))))
                   (_%loadpath228755%_
                    (if (##getenv '"GERBIL_BUILD_PREFIX" '#f)
                        (cons _%libdir228751%_ '())
                        (cons _%userpath228753%_ (cons _%libdir228751%_ '()))))
                   (_%loadpath228812%_
                    (let ((_%$e228757%_ (##getenv '"GERBIL_LOADPATH" '#f)))
                      (if _%$e228757%_
                          (let ((_%envvar228760%_ _%$e228757%_))
                            (##append
                             (filter (lambda (_%x228762%_)
                                       (not (let* ((_%str228775%_ _%x228762%_)
                                                   (_%str228782%_
                                                    (let ((_%val228779%_
                                                           _%str228775%_))
                                                      _%val228779%_)))
                                              (##fast-call
                                               __string-empty?
                                               _%str228782%_))))
                                     (let* ((_%str228788%_ _%envvar228760%_)
                                            (_%char228791%_ '#\:)
                                            (_%str228798%_
                                             (let ((_%val228795%_
                                                    _%str228788%_))
                                               (if (string? _%val228795%_)
                                                   _%val228795%_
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
                                                        _%val228795%_))
                                                     '#!void))))
                                            (_%char228807%_
                                             (let ((_%val228804%_
                                                    _%char228791%_))
                                               _%val228804%_)))
                                       (##fast-call
                                        __string-split
                                        _%str228798%_
                                        _%char228807%_)))
                             _%loadpath228755%_))
                          _%loadpath228755%_)))
                   (_%paths228815%_ _%loadpath228812%_)
                   (_%paths228824%_
                    (let ((_%val228819%_ _%paths228815%_))
                      (if (let ()
                            (##fast-call list-of?__1 string? _%val228819%_))
                          _%val228819%_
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
                               _%val228819%_))
                            '#!void)))))
              (##fast-call __set-load-path! _%paths228824%_))
            (for-each
             (lambda (_%mod228832%_)
               (let* ((_%h228840%_ __modules)
                      (_%key228843%_ _%mod228832%_)
                      (_%value228846%_ 'builtin)
                      (_%key228868%_
                       (let ((_%owner228860%_ _%h228840%_)
                             (_%candidate228862%_ _%key228843%_))
                         _%candidate228862%_))
                      (_%value228878%_
                       (let ((_%owner228870%_ _%h228840%_)
                             (_%candidate228872%_ _%value228846%_))
                         _%candidate228872%_)))
                 (##fast-call
                  __hash-put!
                  _%h228840%_
                  _%key228868%_
                  _%value228878%_))
               (let* ((_%h228885%_ __modules)
                      (_%key228888%_ (string-append _%mod228832%_ '"~0"))
                      (_%value228891%_ 'builtin)
                      (_%key228913%_
                       (let ((_%owner228905%_ _%h228885%_)
                             (_%candidate228907%_ _%key228888%_))
                         _%candidate228907%_))
                      (_%value228923%_
                       (let ((_%owner228915%_ _%h228885%_)
                             (_%candidate228917%_ _%value228891%_))
                         _%candidate228917%_)))
                 (##fast-call
                  __hash-put!
                  _%h228885%_
                  _%key228913%_
                  _%value228923%_)))
             _%builtin-modules228747%_)
            (current-user-interrupt-handler __interrupt-handler)
            (current-readtable __*readtable*)
            (random-source-randomize! default-random-source)
            (set! __runtime-initialized '#t))))))
