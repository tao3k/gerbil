(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define __system_thread-group (make-thread-group 'system))
  (define system-thread-group (lambda () __system_thread-group))
  (define __make-system-thread
    (lambda (_%thunk226779%_ _%name226780%_)
      (let* ((_%thunk226789%_ _%thunk226779%_) (_%name226794%_ _%name226780%_))
        (make-thread
         (lambda () (thread-main _%thunk226789%_))
         _%name226794%_
         (system-thread-group)))))
  (define make-system-thread
    (lambda (_%thunk226748%_ _%name226749%_)
      (let* ((_%thunk226761%_
              (let ((_%val226758%_ _%thunk226748%_))
                (if (procedure? _%val226758%_)
                    _%val226758%_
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
                         _%val226758%_))
                      '#!void))))
             (_%name226769%_
              (let ((_%val226766%_ _%name226749%_))
                (if (symbol? _%val226766%_)
                    _%val226766%_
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
                         _%val226766%_))
                      '#!void)))))
        (__make-system-thread _%thunk226761%_ _%name226769%_))))
  (define __system-thread!
    (lambda (_%thunk226699%_ _%name226700%_)
      (let* ((_%thunk226709%_ _%thunk226699%_) (_%name226714%_ _%name226700%_))
        (thread-start!
         (let* ((_%thunk226724%_ _%thunk226709%_)
                (_%name226727%_ _%name226714%_)
                (_%thunk226734%_
                 (let ((_%val226731%_ _%thunk226724%_)) _%val226731%_))
                (_%name226744%_
                 (let ((_%val226741%_ _%name226727%_)) _%val226741%_)))
           (__make-system-thread _%thunk226734%_ _%name226744%_))))))
  (define system-thread!
    (lambda (_%thunk226668%_ _%name226669%_)
      (let* ((_%thunk226681%_
              (let ((_%val226678%_ _%thunk226668%_))
                (if (procedure? _%val226678%_)
                    _%val226678%_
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
                         _%val226678%_))
                      '#!void))))
             (_%name226689%_
              (let ((_%val226686%_ _%name226669%_))
                (if (symbol? _%val226686%_)
                    _%val226686%_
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
                         _%val226686%_))
                      '#!void)))))
        (__system-thread! _%thunk226681%_ _%name226689%_))))
  (define __system-actor!
    (lambda (_%thunk226595%_ _%name226596%_)
      (let* ((_%thunk226605%_ _%thunk226595%_)
             (_%name226610%_ _%name226596%_)
             (_%f226620%_ _%thunk226605%_)
             (_%args226623%_ '())
             (_%name226626%_ _%name226610%_)
             (_%tgroup226629%_ (system-thread-group))
             (_%f226636%_ (let ((_%val226633%_ _%f226620%_)) _%val226633%_))
             (_%args226650%_ _%args226623%_)
             (_%name226653%_ _%name226626%_)
             (_%tgroup226664%_ _%tgroup226629%_))
        (__spawn-actor
         _%f226636%_
         _%args226650%_
         _%name226653%_
         _%tgroup226664%_))))
  (define system-actor!
    (lambda (_%thunk226564%_ _%name226565%_)
      (let* ((_%thunk226577%_
              (let ((_%val226574%_ _%thunk226564%_))
                (if (procedure? _%val226574%_)
                    _%val226574%_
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
                         _%val226574%_))
                      '#!void))))
             (_%name226585%_
              (let ((_%val226582%_ _%name226565%_))
                (if (symbol? _%val226582%_)
                    _%val226582%_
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
                         _%val226582%_))
                      '#!void)))))
        (__system-actor! _%thunk226577%_ _%name226585%_))))
  (define __spawn
    (lambda (_%f226494%_ . _%args226495%_)
      (let* ((_%f226504%_ _%f226494%_)
             (_%f226516%_ _%f226504%_)
             (_%args226519%_ _%args226495%_)
             (_%name226522%_ '#!void)
             (_%tgroup226525%_ '#f)
             (_%f226532%_ (let ((_%val226529%_ _%f226516%_)) _%val226529%_))
             (_%args226546%_
              (let ((_%val226541%_ _%args226519%_))
                (if (let () (##fast-call list-of?__1 true _%val226541%_))
                    _%val226541%_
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
                         _%val226541%_))
                      '#!void))))
             (_%name226549%_ _%name226522%_)
             (_%tgroup226560%_ _%tgroup226525%_))
        (__spawn-actor
         _%f226532%_
         _%args226546%_
         _%name226549%_
         _%tgroup226560%_))))
  (define spawn
    (lambda (_%f226469%_ . _%args226470%_)
      (let ((_%f226482%_
             (let ((_%val226479%_ _%f226469%_))
               (if (procedure? _%val226479%_)
                   _%val226479%_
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
                        _%val226479%_))
                     '#!void)))))
        (##apply __spawn _%f226482%_ _%args226470%_))))
  (define __spawn/name
    (lambda (_%name226398%_ _%f226399%_ . _%args226400%_)
      (let* ((_%f226409%_ _%f226399%_)
             (_%f226421%_ _%f226409%_)
             (_%args226424%_ _%args226400%_)
             (_%name226427%_ _%name226398%_)
             (_%tgroup226430%_ '#f)
             (_%f226437%_ (let ((_%val226434%_ _%f226421%_)) _%val226434%_))
             (_%args226451%_
              (let ((_%val226446%_ _%args226424%_))
                (if (let () (##fast-call list-of?__1 true _%val226446%_))
                    _%val226446%_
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
                         _%val226446%_))
                      '#!void))))
             (_%name226454%_ _%name226427%_)
             (_%tgroup226465%_ _%tgroup226430%_))
        (__spawn-actor
         _%f226437%_
         _%args226451%_
         _%name226454%_
         _%tgroup226465%_))))
  (define spawn/name
    (lambda (_%name226372%_ _%f226373%_ . _%args226374%_)
      (let ((_%f226386%_
             (let ((_%val226383%_ _%f226373%_))
               (if (procedure? _%val226383%_)
                   _%val226383%_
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
                        _%val226383%_))
                     '#!void)))))
        (##apply __spawn/name _%name226372%_ _%f226386%_ _%args226374%_))))
  (define __spawn/group
    (lambda (_%name226298%_ _%f226299%_ . _%args226300%_)
      (let* ((_%f226309%_ _%f226299%_)
             (_%tgroup226321%_ (make-thread-group _%name226298%_))
             (_%f226323%_ _%f226309%_)
             (_%args226326%_ _%args226300%_)
             (_%name226329%_ _%name226298%_)
             (_%tgroup226332%_ _%tgroup226321%_)
             (_%f226339%_ (let ((_%val226336%_ _%f226323%_)) _%val226336%_))
             (_%args226354%_
              (let ((_%val226349%_ _%args226326%_))
                (if (let () (##fast-call list-of?__1 true _%val226349%_))
                    _%val226349%_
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
                         _%val226349%_))
                      '#!void))))
             (_%name226357%_ _%name226329%_)
             (_%tgroup226368%_ _%tgroup226332%_))
        (__spawn-actor
         _%f226339%_
         _%args226354%_
         _%name226357%_
         _%tgroup226368%_))))
  (define spawn/group
    (lambda (_%name226272%_ _%f226273%_ . _%args226274%_)
      (let ((_%f226286%_
             (let ((_%val226283%_ _%f226273%_))
               (if (procedure? _%val226283%_)
                   _%val226283%_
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
                        _%val226283%_))
                     '#!void)))))
        (##apply __spawn/group _%name226272%_ _%f226286%_ _%args226274%_))))
  (define __spawn-actor
    (lambda (_%f226200%_ _%args226201%_ _%name226202%_ _%tgroup226203%_)
      (let* ((_%f226212%_ _%f226200%_)
             (_%args226217%_ _%args226201%_)
             (_%name226220%_ _%name226202%_)
             (_%tgroup226223%_ _%tgroup226203%_)
             (_%thunk226234%_
              (if (null? _%args226217%_)
                  _%f226212%_
                  (lambda ()
                    (let ((_g226827_ _%f226212%_) (_g226828_ _%args226217%_))
                      (if (list? _g226828_)
                          (##apply _g226827_ _g226828_)
                          (apply _g226827_ _g226828_))))))
             (_%thunk226263%_
              (lambda ()
                (let* ((_%thunk226237%_ _%thunk226234%_)
                       (_%error-port226240%_ (current-error-port))
                       (_%thunk226247%_
                        (let ((_%val226244%_ _%thunk226237%_)) _%val226244%_))
                       (_%error-port226259%_
                        (let ((_%val226256%_ _%error-port226240%_))
                          _%val226256%_)))
                  (__with-exception-stack-trace__%
                   _%thunk226247%_
                   _%error-port226259%_))))
             (_%tgroup226268%_
              (let ((_%$e226265%_ _%tgroup226223%_))
                (if _%$e226265%_ _%$e226265%_ (current-thread-group)))))
        (thread-start!
         (thread-init!
          (construct-actor-thread '#f '#f)
          (lambda () (thread-main _%thunk226263%_))
          _%name226220%_
          _%tgroup226268%_)))))
  (define spawn-actor
    (lambda (_%f226151%_ _%args226152%_ _%name226153%_ _%tgroup226154%_)
      (let* ((_%f226166%_
              (let ((_%val226163%_ _%f226151%_))
                (if (procedure? _%val226163%_)
                    _%val226163%_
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
                         _%val226163%_))
                      '#!void))))
             (_%args226176%_
              (let ((_%val226171%_ _%args226152%_))
                (if (let () (##fast-call list-of?__1 true _%val226171%_))
                    _%val226171%_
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
                         _%val226171%_))
                      '#!void))))
             (_%name226179%_ _%name226153%_)
             (_%tgroup226190%_
              (let ((_%val226182%_ _%tgroup226154%_))
                (if (or (not _%val226182%_) (thread-group? _%val226182%_))
                    _%val226182%_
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
                         _%val226182%_))
                      '#!void)))))
        (__spawn-actor
         _%f226166%_
         _%args226176%_
         _%name226179%_
         _%tgroup226190%_))))
  (define spawn-thread__%
    (lambda (_%thunk226128%_ _%name226129%_ _%tgroup226130%_)
      (thread-start!
       (make-thread
        (lambda () (thread-main _%thunk226128%_))
        _%name226129%_
        _%tgroup226130%_))))
  (define spawn-thread__0
    (lambda (_%thunk226136%_)
      (let* ((_%name226138%_ absent-obj) (_%tgroup226140%_ absent-obj))
        (spawn-thread__% _%thunk226136%_ _%name226138%_ _%tgroup226140%_))))
  (define spawn-thread__1
    (lambda (_%thunk226142%_ _%name226143%_)
      (let ((_%tgroup226145%_ absent-obj))
        (spawn-thread__% _%thunk226142%_ _%name226143%_ _%tgroup226145%_))))
  (define spawn-thread
    (lambda (_g226833_
             #!optional
             (_g226834_ '#!missing-argument)
             (_g226835_ '#!missing-argument))
      (cond ((##eq? _g226834_ '#!missing-argument) (spawn-thread__0 _g226833_))
            ((##eq? _g226835_ '#!missing-argument)
             (spawn-thread__1 _g226833_ _g226834_))
            (else (spawn-thread__% _g226833_ _g226834_ _g226835_)))))
  (define thread-main
    (lambda (_%thunk226084%_)
      (let* ((_%handler226117%_
              (lambda (_%exn226092%_)
                (##continuation-capture
                 (lambda (_%cont226098%_)
                   (if (procedure? __unhandled-actor-exception-hook)
                       (let* ((_%handler226106%_ void)
                              (_%thunk226110%_
                               (lambda ()
                                 (__unhandled-actor-exception-hook
                                  _%cont226098%_
                                  _%exn226092%_))))
                         (##fast-call
                          __with-catch
                          _%handler226106%_
                          _%thunk226110%_))
                       '#!void)
                   (##continuation-graft
                    (##continuation-last _%cont226098%_)
                    ##primordial-exception-handler
                    _%exn226092%_)))))
             (_%thunk226120%_ _%thunk226084%_))
        (if (procedure? _%thunk226120%_)
            (let ()
              (##fast-call
               __with-exception-handler
               _%handler226117%_
               _%thunk226120%_))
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
                 _%thunk226120%_))
              '#!void)))))
  (define thread-local-ref__%
    (lambda (_%key226030%_ _%default226031%_)
      (let* ((_%tab226033%_ (thread-local-table))
             (_%h226044%_ _%tab226033%_)
             (_%key226047%_ _%key226030%_)
             (_%default226050%_ _%default226031%_))
        (if (##structure-instance-of? _%h226044%_ 'Table::template::t)
            (let ((_%key226072%_
                   (let ((_%owner226064%_ _%h226044%_)
                         (_%candidate226066%_ _%key226047%_))
                     ((let* ((_%obj226069%_ _%owner226064%_)
                             (__method226829
                              (let ()
                                (##fast-call
                                 method-ref
                                 _%obj226069%_
                                 '|[:0:]#Table::check-argument-0|))))
                        (if __method226829
                            (let ()
                              (declare (not safe))
                              (__method226829 _%obj226069%_))
                            (begin
                              (let ()
                                (declare (not safe))
                                (error '"Missing method"
                                       _%obj226069%_
                                       '|[:0:]#Table::check-argument-0|))
                              '#!void)))
                      _%candidate226066%_))))
              (##fast-call
               __hash-ref__case1
               _%h226044%_
               _%key226072%_
               _%default226050%_))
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
                 _%h226044%_))
              '#!void)))))
  (define thread-local-ref__0
    (lambda (_%key226077%_)
      (let ((_%default226079%_ absent-obj))
        (thread-local-ref__% _%key226077%_ _%default226079%_))))
  (define thread-local-ref
    (lambda (_g226836_ #!optional (_g226837_ '#!missing-argument))
      (cond ((##eq? _g226837_ '#!missing-argument)
             (thread-local-ref__0 _g226836_))
            (else (thread-local-ref__% _g226836_ _g226837_)))))
  (define thread-local-get
    (lambda (_%key226027%_) (thread-local-ref__% _%key226027%_ '#f)))
  (define thread-local-set!
    (lambda (_%key225975%_ _%value225976%_)
      (let* ((_%tab225978%_ (thread-local-table))
             (_%h225987%_ _%tab225978%_)
             (_%key225990%_ _%key225975%_)
             (_%value225993%_ _%value225976%_))
        (if (##structure-instance-of? _%h225987%_ 'Table::template::t)
            (let* ((_%key226015%_
                    (let ((_%owner226007%_ _%h225987%_)
                          (_%candidate226009%_ _%key225990%_))
                      ((let* ((_%obj226012%_ _%owner226007%_)
                              (__method226830
                               (let ()
                                 (##fast-call
                                  method-ref
                                  _%obj226012%_
                                  '|[:0:]#Table::check-argument-0|))))
                         (if __method226830
                             (let ()
                               (declare (not safe))
                               (__method226830 _%obj226012%_))
                             (begin
                               (let ()
                                 (declare (not safe))
                                 (error '"Missing method"
                                        _%obj226012%_
                                        '|[:0:]#Table::check-argument-0|))
                               '#!void)))
                       _%candidate226009%_)))
                   (_%value226025%_
                    (let ((_%owner226017%_ _%h225987%_)
                          (_%candidate226019%_ _%value225993%_))
                      ((let* ((_%obj226022%_ _%owner226017%_)
                              (__method226831
                               (let ()
                                 (##fast-call
                                  method-ref
                                  _%obj226022%_
                                  '|[:0:]#Table::check-argument-1|))))
                         (if __method226831
                             (let ()
                               (declare (not safe))
                               (__method226831 _%obj226022%_))
                             (begin
                               (let ()
                                 (declare (not safe))
                                 (error '"Missing method"
                                        _%obj226022%_
                                        '|[:0:]#Table::check-argument-1|))
                               '#!void)))
                       _%candidate226019%_))))
              (##fast-call
               __hash-put!
               _%h225987%_
               _%key226015%_
               _%value226025%_))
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
                 _%h225987%_))
              '#!void)))))
  (define thread-local-delete!
    (lambda (_%key225938%_)
      (let* ((_%tab225940%_ (thread-local-table))
             (_%h225949%_ _%tab225940%_)
             (_%key225952%_ _%key225938%_))
        (if (##structure-instance-of? _%h225949%_ 'Table::template::t)
            (let ((_%key225973%_
                   (let ((_%owner225965%_ _%h225949%_)
                         (_%candidate225967%_ _%key225952%_))
                     ((let* ((_%obj225970%_ _%owner225965%_)
                             (__method226832
                              (let ()
                                (##fast-call
                                 method-ref
                                 _%obj225970%_
                                 '|[:0:]#Table::check-argument-0|))))
                        (if __method226832
                            (let ()
                              (declare (not safe))
                              (__method226832 _%obj225970%_))
                            (begin
                              (let ()
                                (declare (not safe))
                                (error '"Missing method"
                                       _%obj225970%_
                                       '|[:0:]#Table::check-argument-0|))
                              '#!void)))
                      _%candidate225967%_))))
              (##fast-call __hash-remove! _%h225949%_ _%key225973%_))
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
                 _%h225949%_))
              '#!void)))))
  (define thread-local-table
    (lambda ()
      (let ((_%thr225832%_ (current-thread)))
        (if (actor-thread? _%thr225832%_)
            (let ((_%$e225835%_ (actor-thread-locals _%thr225832%_)))
              (if _%$e225835%_
                  _%$e225835%_
                  (let ((_%tab225839%_
                         (let () (declare (not safe)) (make-hash-table-eq))))
                    (actor-thread-locals-set! _%thr225832%_ _%tab225839%_)
                    _%tab225839%_)))
            (if (eq? _%thr225832%_ ##primordial-thread)
                __primordial-thread-locals
                (let ()
                  (mutex-lock! __thread-locals-mutex)
                  (let ((_%$e225881%_
                         (let* ((_%h225855%_ __thread-locals)
                                (_%key225858%_ _%thr225832%_)
                                (_%key225879%_
                                 (let ((_%owner225871%_ _%h225855%_)
                                       (_%candidate225873%_ _%key225858%_))
                                   _%candidate225873%_)))
                           (##fast-call
                            __hash-get
                            _%h225855%_
                            _%key225879%_))))
                    (if _%$e225881%_
                        (let ((_%tab225885%_ _%$e225881%_))
                          (mutex-unlock! __thread-locals-mutex)
                          _%tab225885%_)
                        (let ((_%tab225889%_
                               (let ()
                                 (declare (not safe))
                                 (make-hash-table-eq))))
                          (let* ((_%h225898%_ __thread-locals)
                                 (_%key225901%_ _%thr225832%_)
                                 (_%value225904%_ _%tab225889%_)
                                 (_%key225926%_
                                  (let ((_%owner225918%_ _%h225898%_)
                                        (_%candidate225920%_ _%key225901%_))
                                    _%candidate225920%_))
                                 (_%value225936%_
                                  (let ((_%owner225928%_ _%h225898%_)
                                        (_%candidate225930%_ _%value225904%_))
                                    _%candidate225930%_)))
                            (##fast-call
                             __hash-put!
                             _%h225898%_
                             _%key225926%_
                             _%value225936%_))
                          (mutex-unlock! __thread-locals-mutex)
                          _%tab225889%_)))))))))
  (define __primordial-thread-locals
    (let () (declare (not safe)) (make-hash-table-eq)))
  (define __thread-locals
    (let () (declare (not safe)) (make-hash-table-eq 'weak-keys: '#t)))
  (define __thread-locals-mutex (make-mutex 'thread-locals))
  (define __unhandled-actor-exception-hook '#f)
  (define unhandled-actor-exception-hook
    (lambda () __unhandled-actor-exception-hook))
  (define __unhandled-actor-exception-hook-set!
    (lambda (_%new-value225793%_)
      (let ((_%new-value225802%_ _%new-value225793%_))
        (set! __unhandled-actor-exception-hook _%new-value225802%_))))
  (define unhandled-actor-exception-hook-set!
    (lambda (_%new-value225763%_)
      (let ((_%new-value225781%_
             (let ((_%val225773%_ _%new-value225763%_))
               (if (or (not _%val225773%_) (procedure? _%val225773%_))
                   _%val225773%_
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
                        _%val225773%_))
                     '#!void)))))
        (__unhandled-actor-exception-hook-set! _%new-value225781%_))))
  (define current-thread-group
    (lambda () (thread-thread-group (current-thread))))
  (define __with-lock
    (lambda (_%mx225687%_ _%proc225688%_)
      (let* ((_%mx225698%_ _%mx225687%_)
             (_%proc225703%_ _%proc225688%_)
             (_%handler225714%_ (current-exception-handler))
             (_%handler225746%_
              (lambda (_%e225724%_)
                (let* ((_%handler225735%_ void)
                       (_%thunk225739%_
                        (lambda ()
                          (mutex-unlock! _%mx225698%_)
                          (let ()
                            (declare (not safe))
                            (_%handler225714%_ _%e225724%_)))))
                  (##fast-call __with-catch _%handler225735%_ _%thunk225739%_))
                (##thread-end-with-uncaught-exception! _%e225724%_)))
             (_%thunk225755%_
              (lambda ()
                (mutex-lock! _%mx225698%_)
                (let ((_%result225750%_
                       (let () (declare (not safe)) (_%proc225703%_))))
                  (mutex-unlock! _%mx225698%_)
                  _%result225750%_))))
        (##fast-call
         __with-exception-handler
         _%handler225746%_
         _%thunk225755%_))))
  (define with-lock
    (lambda (_%mx225654%_ _%proc225655%_)
      (let ((_%mx225668%_
             (let ((_%val225665%_ _%mx225654%_))
               (if (mutex? _%val225665%_)
                   _%val225665%_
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
                        _%val225665%_))
                     '#!void)))))
        (if (procedure? _%proc225655%_)
            (let ((_%proc225674%_ _%proc225655%_))
              (declare (not safe))
              (__with-lock _%mx225668%_ _%proc225674%_))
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
                 _%proc225655%_))
              '#!void)))))
  (define __with-dynamic-lock
    (lambda (_%mx225623%_ _%proc225624%_)
      (let* ((_%mx225634%_ _%mx225623%_) (_%proc225639%_ _%proc225624%_))
        (##dynamic-wind
         (lambda () (mutex-lock! _%mx225634%_))
         _%proc225639%_
         (lambda () (mutex-unlock! _%mx225634%_))))))
  (define with-dynamic-lock
    (lambda (_%mx225590%_ _%proc225591%_)
      (let ((_%mx225604%_
             (let ((_%val225601%_ _%mx225590%_))
               (if (mutex? _%val225601%_)
                   _%val225601%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/thread.ss\"@156.30-156.32"
                        'contract:
                        '(mutex? val)
                        'value:
                        _%val225601%_))
                     '#!void)))))
        (if (procedure? _%proc225591%_)
            (let ((_%proc225610%_ _%proc225591%_))
              (declare (not safe))
              (__with-dynamic-lock _%mx225604%_ _%proc225610%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 '"\"gerbil/runtime/thread.ss\"@157.30-157.34"
                 'contract:
                 'procedure?
                 'value:
                 _%proc225591%_))
              '#!void)))))
  (define __with-exception-stack-trace__%
    (lambda (_%thunk225531%_ _%error-port225532%_)
      (let* ((_%thunk225541%_ _%thunk225531%_)
             (_%error-port225546%_ _%error-port225532%_)
             (_%handler225568%_
              (let ((_%E225562%_ (current-exception-handler)))
                (lambda (_%exn225564%_)
                  (##continuation-capture
                   (lambda (_%cont225566%_)
                     (if (let () (declare (not safe)) (dump-stack-trace?))
                         (dump-stack-trace!__%
                          _%cont225566%_
                          _%exn225564%_
                          _%error-port225546%_)
                         '#!void)
                     (let ()
                       (declare (not safe))
                       (_%E225562%_ _%exn225564%_)))))))
             (_%thunk225571%_ _%thunk225541%_))
        (##fast-call
         __with-exception-handler
         _%handler225568%_
         _%thunk225571%_))))
  (define __with-exception-stack-trace__0
    (lambda (_%thunk225581%_)
      (let ((_%error-port225583%_ (current-error-port)))
        (__with-exception-stack-trace__%
         _%thunk225581%_
         _%error-port225583%_))))
  (define __with-exception-stack-trace
    (lambda (_g226838_ #!optional (_g226839_ '#!missing-argument))
      (cond ((##eq? _g226839_ '#!missing-argument)
             (__with-exception-stack-trace__0 _g226838_))
            (else (__with-exception-stack-trace__% _g226838_ _g226839_)))))
  (define with-exception-stack-trace__%
    (lambda (_%thunk225489%_ _%error-port225490%_)
      (let* ((_%thunk225502%_
              (let ((_%val225499%_ _%thunk225489%_))
                (if (procedure? _%val225499%_)
                    _%val225499%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/thread.ss\"@165.35-165.40"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val225499%_))
                      '#!void))))
             (_%error-port225510%_
              (let ((_%val225507%_ _%error-port225490%_))
                (if (port? _%val225507%_)
                    _%val225507%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/thread.ss\"@166.35-166.45"
                         'contract:
                         '(port? val)
                         'value:
                         _%val225507%_))
                      '#!void)))))
        (__with-exception-stack-trace__%
         _%thunk225502%_
         _%error-port225510%_))))
  (define with-exception-stack-trace__0
    (lambda (_%thunk225523%_)
      (let ((_%error-port225525%_ (current-error-port)))
        (with-exception-stack-trace__% _%thunk225523%_ _%error-port225525%_))))
  (define with-exception-stack-trace
    (lambda (_g226840_ #!optional (_g226841_ '#!missing-argument))
      (cond ((##eq? _g226841_ '#!missing-argument)
             (with-exception-stack-trace__0 _g226840_))
            (else (with-exception-stack-trace__% _g226840_ _g226841_)))))
  (define dump-stack-trace!__%
    (lambda (_%cont225470%_ _%exn225471%_ _%error-port225472%_)
      (let ((_%out225474%_ (open-output-string)))
        (let () (##fast-call fix-port-width! _%out225474%_))
        (display '"*** Unhandled exception in " _%out225474%_)
        (display (current-thread) _%out225474%_)
        (newline _%out225474%_)
        (let () (##fast-call display-exception__% _%exn225471%_ _%out225474%_))
        (if (let () (##fast-call class-instance? StackTrace::t _%exn225471%_))
            '#!void
            (begin
              (display '"Continuation backtrace: " _%out225474%_)
              (newline _%out225474%_)
              (display-continuation-backtrace _%cont225470%_ _%out225474%_)))
        (##write-string
         (get-output-string _%out225474%_)
         _%error-port225472%_))))
  (define dump-stack-trace!__0
    (lambda (_%cont225479%_ _%exn225480%_)
      (let ((_%error-port225482%_ (current-error-port)))
        (dump-stack-trace!__%
         _%cont225479%_
         _%exn225480%_
         _%error-port225482%_))))
  (define dump-stack-trace!
    (lambda (_g226842_ _g226843_ #!optional (_g226844_ '#!missing-argument))
      (cond ((##eq? _g226844_ '#!missing-argument)
             (dump-stack-trace!__0 _g226842_ _g226843_))
            (else (dump-stack-trace!__% _g226842_ _g226843_ _g226844_)))))
  (define __thread-dead?
    (lambda (_%thread225448%_)
      (let ((_%thread225457%_ _%thread225448%_))
        (not (macro-thread-end-condvar _%thread225457%_)))))
  (define thread-dead?
    (lambda (_%thread225424%_)
      (let ((_%thread225436%_
             (let ((_%val225433%_ _%thread225424%_))
               (if (thread? _%val225433%_)
                   _%val225433%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/thread.ss\"@192.21-192.27"
                        'contract:
                        '(thread? val)
                        'value:
                        _%val225433%_))
                     '#!void)))))
        (__thread-dead? _%thread225436%_))))
  (define-type-of-thread
   actor-thread
   constructor:
   construct-actor-thread
   id:
   actor::t
   state
   locals))
