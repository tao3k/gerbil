(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define __system_thread-group (make-thread-group 'system))
  (define system-thread-group (lambda () __system_thread-group))
  (define __make-system-thread
    (lambda (_%thunk227030%_ _%name227031%_)
      (let* ((_%thunk227040%_ _%thunk227030%_) (_%name227045%_ _%name227031%_))
        (make-thread
         (lambda () (thread-main _%thunk227040%_))
         _%name227045%_
         (system-thread-group)))))
  (define make-system-thread
    (lambda (_%thunk226999%_ _%name227000%_)
      (let* ((_%thunk227012%_
              (let ((_%val227009%_ _%thunk226999%_))
                (if (procedure? _%val227009%_)
                    _%val227009%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/thread.ss\"@18.27-18.32"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val227009%_))
                      '#!void))))
             (_%name227020%_
              (let ((_%val227017%_ _%name227000%_))
                (if (symbol? _%val227017%_)
                    _%val227017%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/thread.ss\"@18.48-18.52"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val227017%_))
                      '#!void)))))
        (__make-system-thread _%thunk227012%_ _%name227020%_))))
  (define __system-thread!
    (lambda (_%thunk226950%_ _%name226951%_)
      (let* ((_%thunk226960%_ _%thunk226950%_) (_%name226965%_ _%name226951%_))
        (thread-start!
         (let* ((_%thunk226975%_ _%thunk226960%_)
                (_%name226978%_ _%name226965%_)
                (_%thunk226985%_
                 (let ((_%val226982%_ _%thunk226975%_)) _%val226982%_))
                (_%name226995%_
                 (let ((_%val226992%_ _%name226978%_)) _%val226992%_)))
           (__make-system-thread _%thunk226985%_ _%name226995%_))))))
  (define system-thread!
    (lambda (_%thunk226919%_ _%name226920%_)
      (let* ((_%thunk226932%_
              (let ((_%val226929%_ _%thunk226919%_))
                (if (procedure? _%val226929%_)
                    _%val226929%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/thread.ss\"@21.23-21.28"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val226929%_))
                      '#!void))))
             (_%name226940%_
              (let ((_%val226937%_ _%name226920%_))
                (if (symbol? _%val226937%_)
                    _%val226937%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/thread.ss\"@21.44-21.48"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val226937%_))
                      '#!void)))))
        (__system-thread! _%thunk226932%_ _%name226940%_))))
  (define __system-actor!
    (lambda (_%thunk226846%_ _%name226847%_)
      (let* ((_%thunk226856%_ _%thunk226846%_)
             (_%name226861%_ _%name226847%_)
             (_%f226871%_ _%thunk226856%_)
             (_%args226874%_ '())
             (_%name226877%_ _%name226861%_)
             (_%tgroup226880%_ (system-thread-group))
             (_%f226887%_ (let ((_%val226884%_ _%f226871%_)) _%val226884%_))
             (_%args226901%_ _%args226874%_)
             (_%name226904%_ _%name226877%_)
             (_%tgroup226915%_ _%tgroup226880%_))
        (__spawn-actor
         _%f226887%_
         _%args226901%_
         _%name226904%_
         _%tgroup226915%_))))
  (define system-actor!
    (lambda (_%thunk226815%_ _%name226816%_)
      (let* ((_%thunk226828%_
              (let ((_%val226825%_ _%thunk226815%_))
                (if (procedure? _%val226825%_)
                    _%val226825%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/thread.ss\"@24.22-24.27"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val226825%_))
                      '#!void))))
             (_%name226836%_
              (let ((_%val226833%_ _%name226816%_))
                (if (symbol? _%val226833%_)
                    _%val226833%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/thread.ss\"@24.43-24.47"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val226833%_))
                      '#!void)))))
        (__system-actor! _%thunk226828%_ _%name226836%_))))
  (define __spawn
    (lambda (_%f226745%_ . _%args226746%_)
      (let* ((_%f226755%_ _%f226745%_)
             (_%f226767%_ _%f226755%_)
             (_%args226770%_ _%args226746%_)
             (_%name226773%_ '#!void)
             (_%tgroup226776%_ '#f)
             (_%f226783%_ (let ((_%val226780%_ _%f226767%_)) _%val226780%_))
             (_%args226797%_
              (let ((_%val226792%_ _%args226770%_))
                (if (let () (##fast-call list-of?__1 true _%val226792%_))
                    _%val226792%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/thread
                         'contract:
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         'value:
                         _%val226792%_))
                      '#!void))))
             (_%name226800%_ _%name226773%_)
             (_%tgroup226811%_ _%tgroup226776%_))
        (__spawn-actor
         _%f226783%_
         _%args226797%_
         _%name226800%_
         _%tgroup226811%_))))
  (define spawn
    (lambda (_%f226720%_ . _%args226721%_)
      (let ((_%f226733%_
             (let ((_%val226730%_ _%f226720%_))
               (if (procedure? _%val226730%_)
                   _%val226730%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/thread.ss\"@28.14-28.15"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val226730%_))
                     '#!void)))))
        (##apply __spawn _%f226733%_ _%args226721%_))))
  (define __spawn/name
    (lambda (_%name226649%_ _%f226650%_ . _%args226651%_)
      (let* ((_%f226660%_ _%f226650%_)
             (_%f226672%_ _%f226660%_)
             (_%args226675%_ _%args226651%_)
             (_%name226678%_ _%name226649%_)
             (_%tgroup226681%_ '#f)
             (_%f226688%_ (let ((_%val226685%_ _%f226672%_)) _%val226685%_))
             (_%args226702%_
              (let ((_%val226697%_ _%args226675%_))
                (if (let () (##fast-call list-of?__1 true _%val226697%_))
                    _%val226697%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/thread
                         'contract:
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         'value:
                         _%val226697%_))
                      '#!void))))
             (_%name226705%_ _%name226678%_)
             (_%tgroup226716%_ _%tgroup226681%_))
        (__spawn-actor
         _%f226688%_
         _%args226702%_
         _%name226705%_
         _%tgroup226716%_))))
  (define spawn/name
    (lambda (_%name226623%_ _%f226624%_ . _%args226625%_)
      (let ((_%f226637%_
             (let ((_%val226634%_ _%f226624%_))
               (if (procedure? _%val226634%_)
                   _%val226634%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/thread.ss\"@33.24-33.25"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val226634%_))
                     '#!void)))))
        (##apply __spawn/name _%name226623%_ _%f226637%_ _%args226625%_))))
  (define __spawn/group
    (lambda (_%name226549%_ _%f226550%_ . _%args226551%_)
      (let* ((_%f226560%_ _%f226550%_)
             (_%tgroup226572%_ (make-thread-group _%name226549%_))
             (_%f226574%_ _%f226560%_)
             (_%args226577%_ _%args226551%_)
             (_%name226580%_ _%name226549%_)
             (_%tgroup226583%_ _%tgroup226572%_)
             (_%f226590%_ (let ((_%val226587%_ _%f226574%_)) _%val226587%_))
             (_%args226605%_
              (let ((_%val226600%_ _%args226577%_))
                (if (let () (##fast-call list-of?__1 true _%val226600%_))
                    _%val226600%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/thread
                         'contract:
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         'value:
                         _%val226600%_))
                      '#!void))))
             (_%name226608%_ _%name226580%_)
             (_%tgroup226619%_ _%tgroup226583%_))
        (__spawn-actor
         _%f226590%_
         _%args226605%_
         _%name226608%_
         _%tgroup226619%_))))
  (define spawn/group
    (lambda (_%name226523%_ _%f226524%_ . _%args226525%_)
      (let ((_%f226537%_
             (let ((_%val226534%_ _%f226524%_))
               (if (procedure? _%val226534%_)
                   _%val226534%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/thread.ss\"@38.25-38.26"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val226534%_))
                     '#!void)))))
        (##apply __spawn/group _%name226523%_ _%f226537%_ _%args226525%_))))
  (define __spawn-actor
    (lambda (_%f226451%_ _%args226452%_ _%name226453%_ _%tgroup226454%_)
      (let* ((_%f226463%_ _%f226451%_)
             (_%args226468%_ _%args226452%_)
             (_%name226471%_ _%name226453%_)
             (_%tgroup226474%_ _%tgroup226454%_)
             (_%thunk226485%_
              (if (null? _%args226468%_)
                  _%f226463%_
                  (lambda ()
                    (let ((_g227078_ _%f226463%_) (_g227079_ _%args226468%_))
                      (if (list? _g227079_)
                          (##apply _g227078_ _g227079_)
                          (apply _g227078_ _g227079_))))))
             (_%thunk226514%_
              (lambda ()
                (let* ((_%thunk226488%_ _%thunk226485%_)
                       (_%error-port226491%_ (current-error-port))
                       (_%thunk226498%_
                        (let ((_%val226495%_ _%thunk226488%_)) _%val226495%_))
                       (_%error-port226510%_
                        (let ((_%val226507%_ _%error-port226491%_))
                          _%val226507%_)))
                  (__with-exception-stack-trace__%
                   _%thunk226498%_
                   _%error-port226510%_))))
             (_%tgroup226519%_
              (let ((_%$e226516%_ _%tgroup226474%_))
                (if _%$e226516%_ _%$e226516%_ (current-thread-group)))))
        (thread-start!
         (thread-init!
          (construct-actor-thread '#f '#f)
          (lambda () (thread-main _%thunk226514%_))
          _%name226471%_
          _%tgroup226519%_)))))
  (define spawn-actor
    (lambda (_%f226402%_ _%args226403%_ _%name226404%_ _%tgroup226405%_)
      (let* ((_%f226417%_
              (let ((_%val226414%_ _%f226402%_))
                (if (procedure? _%val226414%_)
                    _%val226414%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/thread.ss\"@43.20-43.21"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val226414%_))
                      '#!void))))
             (_%args226427%_
              (let ((_%val226422%_ _%args226403%_))
                (if (let () (##fast-call list-of?__1 true _%val226422%_))
                    _%val226422%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/thread.ss\"@44.20-44.24"
                         'contract:
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         'value:
                         _%val226422%_))
                      '#!void))))
             (_%name226430%_ _%name226404%_)
             (_%tgroup226441%_
              (let ((_%val226433%_ _%tgroup226405%_))
                (if (or (not _%val226433%_) (thread-group? _%val226433%_))
                    _%val226433%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/thread.ss\"@46.20-46.26"
                         'contract:
                         '((lambda (val) (or (not val) (thread-group? val)))
                           val)
                         'value:
                         _%val226433%_))
                      '#!void)))))
        (__spawn-actor
         _%f226417%_
         _%args226427%_
         _%name226430%_
         _%tgroup226441%_))))
  (define spawn-thread__%
    (lambda (_%thunk226379%_ _%name226380%_ _%tgroup226381%_)
      (thread-start!
       (make-thread
        (lambda () (thread-main _%thunk226379%_))
        _%name226380%_
        _%tgroup226381%_))))
  (define spawn-thread__0
    (lambda (_%thunk226387%_)
      (let* ((_%name226389%_ absent-obj) (_%tgroup226391%_ absent-obj))
        (spawn-thread__% _%thunk226387%_ _%name226389%_ _%tgroup226391%_))))
  (define spawn-thread__1
    (lambda (_%thunk226393%_ _%name226394%_)
      (let ((_%tgroup226396%_ absent-obj))
        (spawn-thread__% _%thunk226393%_ _%name226394%_ _%tgroup226396%_))))
  (define spawn-thread
    (lambda (_g227084_
             #!optional
             (_g227085_ '#!missing-argument)
             (_g227086_ '#!missing-argument))
      (cond ((##eq? _g227085_ '#!missing-argument) (spawn-thread__0 _g227084_))
            ((##eq? _g227086_ '#!missing-argument)
             (spawn-thread__1 _g227084_ _g227085_))
            (else (spawn-thread__% _g227084_ _g227085_ _g227086_)))))
  (define thread-main
    (lambda (_%thunk226335%_)
      (let* ((_%handler226368%_
              (lambda (_%exn226343%_)
                (##continuation-capture
                 (lambda (_%cont226349%_)
                   (if (procedure? __unhandled-actor-exception-hook)
                       (let* ((_%handler226357%_ void)
                              (_%thunk226361%_
                               (lambda ()
                                 (__unhandled-actor-exception-hook
                                  _%cont226349%_
                                  _%exn226343%_))))
                         (##fast-call
                          __with-catch
                          _%handler226357%_
                          _%thunk226361%_))
                       '#!void)
                   (##continuation-graft
                    (##continuation-last _%cont226349%_)
                    ##primordial-exception-handler
                    _%exn226343%_)))))
             (_%thunk226371%_ _%thunk226335%_))
        (if (procedure? _%thunk226371%_)
            (let ()
              (##fast-call
               __with-exception-handler
               _%handler226368%_
               _%thunk226371%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/thread
                 'contract:
                 'procedure?
                 'value:
                 _%thunk226371%_))
              '#!void)))))
  (define thread-local-ref__%
    (lambda (_%key226281%_ _%default226282%_)
      (let* ((_%tab226284%_ (thread-local-table))
             (_%h226295%_ _%tab226284%_)
             (_%key226298%_ _%key226281%_)
             (_%default226301%_ _%default226282%_))
        (if (##structure-instance-of? _%h226295%_ 'Table::template::t)
            (let ((_%key226323%_
                   (let ((_%owner226315%_ _%h226295%_)
                         (_%candidate226317%_ _%key226298%_))
                     ((let* ((_%obj226320%_ _%owner226315%_)
                             (__method227080
                              (let ()
                                (##fast-call
                                 method-ref
                                 _%obj226320%_
                                 '|[:0:]#Table::check-argument-0|))))
                        (if __method227080
                            (let ()
                              (declare (not safe))
                              (__method227080 _%obj226320%_))
                            (begin
                              (let ()
                                (declare (not safe))
                                (error '"Missing method"
                                       _%obj226320%_
                                       '|[:0:]#Table::check-argument-0|))
                              '#!void)))
                      _%candidate226317%_))))
              (##fast-call
               __hash-ref__case1
               _%h226295%_
               _%key226323%_
               _%default226301%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/thread
                 'contract:
                 '(Table::template? h)
                 'value:
                 _%h226295%_))
              '#!void)))))
  (define thread-local-ref__0
    (lambda (_%key226328%_)
      (let ((_%default226330%_ absent-obj))
        (thread-local-ref__% _%key226328%_ _%default226330%_))))
  (define thread-local-ref
    (lambda (_g227087_ #!optional (_g227088_ '#!missing-argument))
      (cond ((##eq? _g227088_ '#!missing-argument)
             (thread-local-ref__0 _g227087_))
            (else (thread-local-ref__% _g227087_ _g227088_)))))
  (define thread-local-get
    (lambda (_%key226278%_) (thread-local-ref__% _%key226278%_ '#f)))
  (define thread-local-set!
    (lambda (_%key226226%_ _%value226227%_)
      (let* ((_%tab226229%_ (thread-local-table))
             (_%h226238%_ _%tab226229%_)
             (_%key226241%_ _%key226226%_)
             (_%value226244%_ _%value226227%_))
        (if (##structure-instance-of? _%h226238%_ 'Table::template::t)
            (let* ((_%key226266%_
                    (let ((_%owner226258%_ _%h226238%_)
                          (_%candidate226260%_ _%key226241%_))
                      ((let* ((_%obj226263%_ _%owner226258%_)
                              (__method227081
                               (let ()
                                 (##fast-call
                                  method-ref
                                  _%obj226263%_
                                  '|[:0:]#Table::check-argument-0|))))
                         (if __method227081
                             (let ()
                               (declare (not safe))
                               (__method227081 _%obj226263%_))
                             (begin
                               (let ()
                                 (declare (not safe))
                                 (error '"Missing method"
                                        _%obj226263%_
                                        '|[:0:]#Table::check-argument-0|))
                               '#!void)))
                       _%candidate226260%_)))
                   (_%value226276%_
                    (let ((_%owner226268%_ _%h226238%_)
                          (_%candidate226270%_ _%value226244%_))
                      ((let* ((_%obj226273%_ _%owner226268%_)
                              (__method227082
                               (let ()
                                 (##fast-call
                                  method-ref
                                  _%obj226273%_
                                  '|[:0:]#Table::check-argument-1|))))
                         (if __method227082
                             (let ()
                               (declare (not safe))
                               (__method227082 _%obj226273%_))
                             (begin
                               (let ()
                                 (declare (not safe))
                                 (error '"Missing method"
                                        _%obj226273%_
                                        '|[:0:]#Table::check-argument-1|))
                               '#!void)))
                       _%candidate226270%_))))
              (##fast-call
               __hash-put!
               _%h226238%_
               _%key226266%_
               _%value226276%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/thread
                 'contract:
                 '(Table::template? h)
                 'value:
                 _%h226238%_))
              '#!void)))))
  (define thread-local-delete!
    (lambda (_%key226189%_)
      (let* ((_%tab226191%_ (thread-local-table))
             (_%h226200%_ _%tab226191%_)
             (_%key226203%_ _%key226189%_))
        (if (##structure-instance-of? _%h226200%_ 'Table::template::t)
            (let ((_%key226224%_
                   (let ((_%owner226216%_ _%h226200%_)
                         (_%candidate226218%_ _%key226203%_))
                     ((let* ((_%obj226221%_ _%owner226216%_)
                             (__method227083
                              (let ()
                                (##fast-call
                                 method-ref
                                 _%obj226221%_
                                 '|[:0:]#Table::check-argument-0|))))
                        (if __method227083
                            (let ()
                              (declare (not safe))
                              (__method227083 _%obj226221%_))
                            (begin
                              (let ()
                                (declare (not safe))
                                (error '"Missing method"
                                       _%obj226221%_
                                       '|[:0:]#Table::check-argument-0|))
                              '#!void)))
                      _%candidate226218%_))))
              (##fast-call __hash-remove! _%h226200%_ _%key226224%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/thread
                 'contract:
                 '(Table::template? h)
                 'value:
                 _%h226200%_))
              '#!void)))))
  (define thread-local-table
    (lambda ()
      (let ((_%thr226083%_ (current-thread)))
        (if (actor-thread? _%thr226083%_)
            (let ((_%$e226086%_ (actor-thread-locals _%thr226083%_)))
              (if _%$e226086%_
                  _%$e226086%_
                  (let ((_%tab226090%_
                         (let () (declare (not safe)) (make-hash-table-eq))))
                    (actor-thread-locals-set! _%thr226083%_ _%tab226090%_)
                    _%tab226090%_)))
            (if (eq? _%thr226083%_ ##primordial-thread)
                __primordial-thread-locals
                (let ()
                  (mutex-lock! __thread-locals-mutex)
                  (let ((_%$e226132%_
                         (let* ((_%h226106%_ __thread-locals)
                                (_%key226109%_ _%thr226083%_)
                                (_%key226130%_
                                 (let ((_%owner226122%_ _%h226106%_)
                                       (_%candidate226124%_ _%key226109%_))
                                   _%candidate226124%_)))
                           (##fast-call
                            __hash-get
                            _%h226106%_
                            _%key226130%_))))
                    (if _%$e226132%_
                        (let ((_%tab226136%_ _%$e226132%_))
                          (mutex-unlock! __thread-locals-mutex)
                          _%tab226136%_)
                        (let ((_%tab226140%_
                               (let ()
                                 (declare (not safe))
                                 (make-hash-table-eq))))
                          (let* ((_%h226149%_ __thread-locals)
                                 (_%key226152%_ _%thr226083%_)
                                 (_%value226155%_ _%tab226140%_)
                                 (_%key226177%_
                                  (let ((_%owner226169%_ _%h226149%_)
                                        (_%candidate226171%_ _%key226152%_))
                                    _%candidate226171%_))
                                 (_%value226187%_
                                  (let ((_%owner226179%_ _%h226149%_)
                                        (_%candidate226181%_ _%value226155%_))
                                    _%candidate226181%_)))
                            (##fast-call
                             __hash-put!
                             _%h226149%_
                             _%key226177%_
                             _%value226187%_))
                          (mutex-unlock! __thread-locals-mutex)
                          _%tab226140%_)))))))))
  (define __primordial-thread-locals
    (let () (declare (not safe)) (make-hash-table-eq)))
  (define __thread-locals
    (let () (declare (not safe)) (make-hash-table-eq 'weak-keys: '#t)))
  (define __thread-locals-mutex (make-mutex 'thread-locals))
  (define __unhandled-actor-exception-hook '#f)
  (define unhandled-actor-exception-hook
    (lambda () __unhandled-actor-exception-hook))
  (define __unhandled-actor-exception-hook-set!
    (lambda (_%new-value226044%_)
      (let ((_%new-value226053%_ _%new-value226044%_))
        (set! __unhandled-actor-exception-hook _%new-value226053%_))))
  (define unhandled-actor-exception-hook-set!
    (lambda (_%new-value226014%_)
      (let ((_%new-value226032%_
             (let ((_%val226024%_ _%new-value226014%_))
               (if (or (not _%val226024%_) (procedure? _%val226024%_))
                   _%val226024%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        'gerbil/runtime/thread
                        'contract:
                        '((lambda (val) (or (not val) (procedure? val))) val)
                        'value:
                        _%val226024%_))
                     '#!void)))))
        (__unhandled-actor-exception-hook-set! _%new-value226032%_))))
  (define current-thread-group
    (lambda () (thread-thread-group (current-thread))))
  (define __with-lock
    (lambda (_%mx225938%_ _%proc225939%_)
      (let* ((_%mx225949%_ _%mx225938%_)
             (_%proc225954%_ _%proc225939%_)
             (_%handler225965%_ (current-exception-handler))
             (_%handler225997%_
              (lambda (_%e225975%_)
                (mutex-unlock! _%mx225949%_)
                (let* ((_%handler225986%_ _%handler225965%_)
                       (_%thunk225990%_
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (_%handler225965%_ _%e225975%_)))))
                  (if (procedure? _%handler225986%_)
                      (let ()
                        (##fast-call
                         __with-exception-handler
                         _%handler225986%_
                         _%thunk225990%_))
                      (begin
                        (let ()
                          (declare (not safe))
                          (raise-contract-violation-error
                           '"contract violation"
                           'context:
                           'gerbil/runtime/thread
                           'contract:
                           'procedure?
                           'value:
                           _%handler225986%_))
                        '#!void)))
                (##thread-end-with-uncaught-exception! _%e225975%_)))
             (_%thunk226006%_
              (lambda ()
                (mutex-lock! _%mx225949%_)
                (let ((_%result226001%_
                       (let () (declare (not safe)) (_%proc225954%_))))
                  (mutex-unlock! _%mx225949%_)
                  _%result226001%_))))
        (##fast-call
         __with-exception-handler
         _%handler225997%_
         _%thunk226006%_))))
  (define with-lock
    (lambda (_%mx225905%_ _%proc225906%_)
      (let ((_%mx225919%_
             (let ((_%val225916%_ _%mx225905%_))
               (if (mutex? _%val225916%_)
                   _%val225916%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/thread.ss\"@138.22-138.24"
                        'contract:
                        '(mutex? val)
                        'value:
                        _%val225916%_))
                     '#!void)))))
        (if (procedure? _%proc225906%_)
            (let ((_%proc225925%_ _%proc225906%_))
              (declare (not safe))
              (__with-lock _%mx225919%_ _%proc225925%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 '"\"gerbil/runtime/thread.ss\"@139.22-139.26"
                 'contract:
                 'procedure?
                 'value:
                 _%proc225906%_))
              '#!void)))))
  (define __with-dynamic-lock
    (lambda (_%mx225874%_ _%proc225875%_)
      (let* ((_%mx225885%_ _%mx225874%_) (_%proc225890%_ _%proc225875%_))
        (##dynamic-wind
         (lambda () (mutex-lock! _%mx225885%_))
         _%proc225890%_
         (lambda () (mutex-unlock! _%mx225885%_))))))
  (define with-dynamic-lock
    (lambda (_%mx225841%_ _%proc225842%_)
      (let ((_%mx225855%_
             (let ((_%val225852%_ _%mx225841%_))
               (if (mutex? _%val225852%_)
                   _%val225852%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/thread.ss\"@155.30-155.32"
                        'contract:
                        '(mutex? val)
                        'value:
                        _%val225852%_))
                     '#!void)))))
        (if (procedure? _%proc225842%_)
            (let ((_%proc225861%_ _%proc225842%_))
              (declare (not safe))
              (__with-dynamic-lock _%mx225855%_ _%proc225861%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 '"\"gerbil/runtime/thread.ss\"@156.30-156.34"
                 'contract:
                 'procedure?
                 'value:
                 _%proc225842%_))
              '#!void)))))
  (define __with-exception-stack-trace__%
    (lambda (_%thunk225782%_ _%error-port225783%_)
      (let* ((_%thunk225792%_ _%thunk225782%_)
             (_%error-port225797%_ _%error-port225783%_)
             (_%handler225819%_
              (let ((_%E225813%_ (current-exception-handler)))
                (lambda (_%exn225815%_)
                  (##continuation-capture
                   (lambda (_%cont225817%_)
                     (if (let () (declare (not safe)) (dump-stack-trace?))
                         (dump-stack-trace!__%
                          _%cont225817%_
                          _%exn225815%_
                          _%error-port225797%_)
                         '#!void)
                     (let ()
                       (declare (not safe))
                       (_%E225813%_ _%exn225815%_)))))))
             (_%thunk225822%_ _%thunk225792%_))
        (##fast-call
         __with-exception-handler
         _%handler225819%_
         _%thunk225822%_))))
  (define __with-exception-stack-trace__0
    (lambda (_%thunk225832%_)
      (let ((_%error-port225834%_ (current-error-port)))
        (__with-exception-stack-trace__%
         _%thunk225832%_
         _%error-port225834%_))))
  (define __with-exception-stack-trace
    (lambda (_g227089_ #!optional (_g227090_ '#!missing-argument))
      (cond ((##eq? _g227090_ '#!missing-argument)
             (__with-exception-stack-trace__0 _g227089_))
            (else (__with-exception-stack-trace__% _g227089_ _g227090_)))))
  (define with-exception-stack-trace__%
    (lambda (_%thunk225740%_ _%error-port225741%_)
      (let* ((_%thunk225753%_
              (let ((_%val225750%_ _%thunk225740%_))
                (if (procedure? _%val225750%_)
                    _%val225750%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/thread.ss\"@164.35-164.40"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val225750%_))
                      '#!void))))
             (_%error-port225761%_
              (let ((_%val225758%_ _%error-port225741%_))
                (if (port? _%val225758%_)
                    _%val225758%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/thread.ss\"@165.35-165.45"
                         'contract:
                         '(port? val)
                         'value:
                         _%val225758%_))
                      '#!void)))))
        (__with-exception-stack-trace__%
         _%thunk225753%_
         _%error-port225761%_))))
  (define with-exception-stack-trace__0
    (lambda (_%thunk225774%_)
      (let ((_%error-port225776%_ (current-error-port)))
        (with-exception-stack-trace__% _%thunk225774%_ _%error-port225776%_))))
  (define with-exception-stack-trace
    (lambda (_g227091_ #!optional (_g227092_ '#!missing-argument))
      (cond ((##eq? _g227092_ '#!missing-argument)
             (with-exception-stack-trace__0 _g227091_))
            (else (with-exception-stack-trace__% _g227091_ _g227092_)))))
  (define dump-stack-trace!__%
    (lambda (_%cont225721%_ _%exn225722%_ _%error-port225723%_)
      (let ((_%out225725%_ (open-output-string)))
        (let () (##fast-call fix-port-width! _%out225725%_))
        (display '"*** Unhandled exception in " _%out225725%_)
        (display (current-thread) _%out225725%_)
        (newline _%out225725%_)
        (let () (##fast-call display-exception__% _%exn225722%_ _%out225725%_))
        (if (let () (##fast-call class-instance? StackTrace::t _%exn225722%_))
            '#!void
            (begin
              (display '"Continuation backtrace: " _%out225725%_)
              (newline _%out225725%_)
              (display-continuation-backtrace _%cont225721%_ _%out225725%_)))
        (##write-string
         (get-output-string _%out225725%_)
         _%error-port225723%_))))
  (define dump-stack-trace!__0
    (lambda (_%cont225730%_ _%exn225731%_)
      (let ((_%error-port225733%_ (current-error-port)))
        (dump-stack-trace!__%
         _%cont225730%_
         _%exn225731%_
         _%error-port225733%_))))
  (define dump-stack-trace!
    (lambda (_g227093_ _g227094_ #!optional (_g227095_ '#!missing-argument))
      (cond ((##eq? _g227095_ '#!missing-argument)
             (dump-stack-trace!__0 _g227093_ _g227094_))
            (else (dump-stack-trace!__% _g227093_ _g227094_ _g227095_)))))
  (define __thread-dead?
    (lambda (_%thread225699%_)
      (let ((_%thread225708%_ _%thread225699%_))
        (not (macro-thread-end-condvar _%thread225708%_)))))
  (define thread-dead?
    (lambda (_%thread225675%_)
      (let ((_%thread225687%_
             (let ((_%val225684%_ _%thread225675%_))
               (if (thread? _%val225684%_)
                   _%val225684%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/thread.ss\"@191.21-191.27"
                        'contract:
                        '(thread? val)
                        'value:
                        _%val225684%_))
                     '#!void)))))
        (__thread-dead? _%thread225687%_))))
  (define-type-of-thread
   actor-thread
   constructor:
   construct-actor-thread
   id:
   actor::t
   state
   locals))
