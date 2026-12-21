(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#inference-proof::t
    (let ((__tmp282789 (list))
          (__tmp282788
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#inference-proof::t
       'inference-proof
       __tmp282789
       '(goal source premises)
       __tmp282788
       '#f)))
  (define gxc#inference-proof?
    (let () (##fast-call __make-class-predicate gxc#inference-proof::t)))
  (define gxc#make-inference-proof
    (lambda _%$args282758%_
      (##apply make-instance gxc#inference-proof::t _%$args282758%_)))
  (define gxc#inference-proof-goal
    (let ()
      (##fast-call __make-class-slot-accessor gxc#inference-proof::t 'goal)))
  (define gxc#inference-proof-source
    (let ()
      (##fast-call __make-class-slot-accessor gxc#inference-proof::t 'source)))
  (define gxc#inference-proof-premises
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#inference-proof::t
       'premises)))
  (define gxc#inference-proof-goal-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#inference-proof::t 'goal)))
  (define gxc#inference-proof-source-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#inference-proof::t 'source)))
  (define gxc#inference-proof-premises-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#inference-proof::t
       'premises)))
  (define gxc#&inference-proof-goal
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#inference-proof::t
       'goal)))
  (define gxc#&inference-proof-source
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#inference-proof::t
       'source)))
  (define gxc#&inference-proof-premises
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#inference-proof::t
       'premises)))
  (define gxc#&inference-proof-goal-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#inference-proof::t
       'goal)))
  (define gxc#&inference-proof-source-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#inference-proof::t
       'source)))
  (define gxc#&inference-proof-premises-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#inference-proof::t
       'premises)))
  (define gxc#inference-answer::t
    (let ((__tmp282791 (list))
          (__tmp282790
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#inference-answer::t
       'inference-answer
       __tmp282791
       '(status proof)
       __tmp282790
       '#f)))
  (define gxc#inference-answer?
    (let () (##fast-call __make-class-predicate gxc#inference-answer::t)))
  (define gxc#inference-answer-status
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#inference-answer::t
       'status)))
  (define gxc#inference-answer-proof
    (let ()
      (##fast-call __make-class-slot-accessor gxc#inference-answer::t 'proof)))
  (define gxc#inference-answer-unchecked-status-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#inference-answer::t 'status)))
  (define gxc#inference-answer-unchecked-proof-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#inference-answer::t 'proof)))
  (define gxc#&inference-answer-status
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#inference-answer::t
       'status)))
  (define gxc#&inference-answer-proof
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#inference-answer::t
       'proof)))
  (define gxc#&inference-answer-unchecked-status-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#inference-answer::t
       'status)))
  (define gxc#&inference-answer-unchecked-proof-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#inference-answer::t
       'proof)))
  (define gxc#__make-inference-answer
    (lambda (_%status282733%_ _%proof282734%_)
      (let* ((_%status282743%_ _%status282733%_)
             (_%proof282748%_ _%proof282734%_))
        (##structure
         gxc#inference-answer::t
         _%status282743%_
         _%proof282748%_))))
  (define gxc#make-inference-answer
    (lambda (_%status282697%_ _%proof282698%_)
      (let* ((_%status282710%_
              (let ((_%val282707%_ _%status282697%_))
                (if (symbol? _%val282707%_)
                    _%val282707%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/inference
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val282707%_))
                      '#!void))))
             (_%proof282723%_
              (let ((_%val282715%_ _%proof282698%_))
                (if (or (not _%val282715%_)
                        (##structure-direct-instance-of?
                         _%val282715%_
                         'gxc#inference-proof::t))
                    _%val282715%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/inference
                         'contract:
                         '((lambda (val) (or (not val) (inference-proof? val)))
                           val)
                         'value:
                         _%val282715%_))
                      '#!void)))))
        (gxc#__make-inference-answer _%status282710%_ _%proof282723%_))))
  (define gxc#__inference-answer-status-set!
    (lambda (_%$obj282672%_ _%status282673%_)
      (let* ((_%$obj282682%_ _%$obj282672%_)
             (_%status282687%_ _%status282673%_))
        (##unchecked-structure-set!
         _%$obj282682%_
         _%status282687%_
         '1
         '#f
         '#f))))
  (define gxc#inference-answer-status-set!
    (lambda (_%$obj282640%_ _%status282641%_)
      (let* ((_%$obj282654%_
              (let ((_%val282651%_ _%$obj282640%_))
                (if (##structure-direct-instance-of?
                     _%val282651%_
                     'gxc#inference-answer::t)
                    _%val282651%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/inference
                         'contract:
                         '(inference-answer? val)
                         'value:
                         _%val282651%_))
                      '#!void))))
             (_%status282662%_
              (let ((_%val282659%_ _%status282641%_))
                (if (symbol? _%val282659%_)
                    _%val282659%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/inference
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val282659%_))
                      '#!void)))))
        (gxc#__inference-answer-status-set! _%$obj282654%_ _%status282662%_))))
  (define gxc#__inference-answer-proof-set!
    (lambda (_%$obj282615%_ _%proof282616%_)
      (let* ((_%$obj282625%_ _%$obj282615%_) (_%proof282630%_ _%proof282616%_))
        (##unchecked-structure-set!
         _%$obj282625%_
         _%proof282630%_
         '2
         '#f
         '#f))))
  (define gxc#inference-answer-proof-set!
    (lambda (_%$obj282577%_ _%proof282579%_)
      (let* ((_%$obj282592%_
              (let ((_%val282589%_ _%$obj282577%_))
                (if (##structure-direct-instance-of?
                     _%val282589%_
                     'gxc#inference-answer::t)
                    _%val282589%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/inference
                         'contract:
                         '(inference-answer? val)
                         'value:
                         _%val282589%_))
                      '#!void))))
             (_%proof282605%_
              (let ((_%val282597%_ _%proof282579%_))
                (if (or (not _%val282597%_)
                        (##structure-direct-instance-of?
                         _%val282597%_
                         'gxc#inference-proof::t))
                    _%val282597%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/inference
                         'contract:
                         '((lambda (val) (or (not val) (inference-proof? val)))
                           val)
                         'value:
                         _%val282597%_))
                      '#!void)))))
        (gxc#__inference-answer-proof-set! _%$obj282592%_ _%proof282605%_))))
  (define gxc#inference-guard::t
    (let ((__tmp282793 (list))
          (__tmp282792
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#inference-guard::t
       'inference-guard
       __tmp282793
       '(arity test)
       __tmp282792
       '#f)))
  (define gxc#inference-guard?
    (let () (##fast-call __make-class-predicate gxc#inference-guard::t)))
  (define gxc#inference-guard-arity
    (let ()
      (##fast-call __make-class-slot-accessor gxc#inference-guard::t 'arity)))
  (define gxc#inference-guard-test
    (let ()
      (##fast-call __make-class-slot-accessor gxc#inference-guard::t 'test)))
  (define gxc#inference-guard-unchecked-arity-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#inference-guard::t 'arity)))
  (define gxc#inference-guard-unchecked-test-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#inference-guard::t 'test)))
  (define gxc#&inference-guard-arity
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#inference-guard::t
       'arity)))
  (define gxc#&inference-guard-test
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#inference-guard::t
       'test)))
  (define gxc#&inference-guard-unchecked-arity-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#inference-guard::t
       'arity)))
  (define gxc#&inference-guard-unchecked-test-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#inference-guard::t
       'test)))
  (define gxc#__make-inference-guard
    (lambda (_%arity282552%_ _%test282553%_)
      (let* ((_%arity282562%_ _%arity282552%_) (_%test282567%_ _%test282553%_))
        (##structure gxc#inference-guard::t _%arity282562%_ _%test282567%_))))
  (define gxc#make-inference-guard
    (lambda (_%arity282521%_ _%test282522%_)
      (let* ((_%arity282534%_
              (let ((_%val282531%_ _%arity282521%_))
                (if (fixnum? _%val282531%_)
                    _%val282531%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/inference
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val282531%_))
                      '#!void))))
             (_%test282542%_
              (let ((_%val282539%_ _%test282522%_))
                (if (procedure? _%val282539%_)
                    _%val282539%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/inference
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val282539%_))
                      '#!void)))))
        (gxc#__make-inference-guard _%arity282534%_ _%test282542%_))))
  (define gxc#__inference-guard-arity-set!
    (lambda (_%$obj282496%_ _%arity282497%_)
      (let* ((_%$obj282506%_ _%$obj282496%_) (_%arity282511%_ _%arity282497%_))
        (##unchecked-structure-set!
         _%$obj282506%_
         _%arity282511%_
         '1
         '#f
         '#f))))
  (define gxc#inference-guard-arity-set!
    (lambda (_%$obj282464%_ _%arity282465%_)
      (let* ((_%$obj282478%_
              (let ((_%val282475%_ _%$obj282464%_))
                (if (##structure-direct-instance-of?
                     _%val282475%_
                     'gxc#inference-guard::t)
                    _%val282475%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/inference
                         'contract:
                         '(inference-guard? val)
                         'value:
                         _%val282475%_))
                      '#!void))))
             (_%arity282486%_
              (let ((_%val282483%_ _%arity282465%_))
                (if (fixnum? _%val282483%_)
                    _%val282483%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/inference
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val282483%_))
                      '#!void)))))
        (gxc#__inference-guard-arity-set! _%$obj282478%_ _%arity282486%_))))
  (define gxc#__inference-guard-test-set!
    (lambda (_%$obj282439%_ _%test282440%_)
      (let* ((_%$obj282449%_ _%$obj282439%_) (_%test282454%_ _%test282440%_))
        (##unchecked-structure-set!
         _%$obj282449%_
         _%test282454%_
         '2
         '#f
         '#f))))
  (define gxc#inference-guard-test-set!
    (lambda (_%$obj282406%_ _%test282408%_)
      (let* ((_%$obj282421%_
              (let ((_%val282418%_ _%$obj282406%_))
                (if (##structure-direct-instance-of?
                     _%val282418%_
                     'gxc#inference-guard::t)
                    _%val282418%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/inference
                         'contract:
                         '(inference-guard? val)
                         'value:
                         _%val282418%_))
                      '#!void))))
             (_%test282429%_
              (let ((_%val282426%_ _%test282408%_))
                (if (procedure? _%val282426%_)
                    _%val282426%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/inference
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val282426%_))
                      '#!void)))))
        (gxc#__inference-guard-test-set! _%$obj282421%_ _%test282429%_))))
  (define gxc#integer-comparison
    (lambda (_%compare282372%_)
      (let* ((_%arity282374%_ '2)
             (_%test282387%_
              (lambda (_%operands282377%_)
                (let ((_%a282384%_ (car _%operands282377%_))
                      (_%b282385%_ (cadr _%operands282377%_)))
                  (if (exact-integer? _%a282384%_)
                      (if (exact-integer? _%b282385%_)
                          (_%compare282372%_ _%a282384%_ _%b282385%_)
                          '#f)
                      '#f))))
             (_%arity282394%_
              (let ((_%val282391%_ _%arity282374%_)) _%val282391%_))
             (_%test282402%_
              (let ((_%val282399%_ _%test282387%_)) _%val282399%_)))
        (gxc#__make-inference-guard _%arity282394%_ _%test282402%_))))
  (define gxc#integer-operations
    (let ((_%ht282366%_
           (let () (declare (not safe)) (make-hash-table-eq 'size: '4))))
      (let () (##fast-call hash-put! _%ht282366%_ '+ +))
      (let () (##fast-call hash-put! _%ht282366%_ '- -))
      (let () (##fast-call hash-put! _%ht282366%_ '* *))
      (let ((__tmp282794
             (lambda (_%x282369%_ _%y282370%_)
               (if (zero? _%y282370%_) '#f (/ _%x282369%_ _%y282370%_)))))
        (##fast-call hash-put! _%ht282366%_ '/ __tmp282794))
      _%ht282366%_))
  (define gxc#inference-integer-result
    (lambda (_%op282319%_ _%x282320%_ _%y282321%_)
      (if (exact-integer? _%x282320%_)
          (if (exact-integer? _%y282321%_)
              (let ((_%$%proc282322282356%_
                     (let* ((_%h282330%_ gxc#integer-operations)
                            (_%key282333%_ _%op282319%_)
                            (_%key282354%_
                             (let ((_%owner282346%_ _%h282330%_)
                                   (_%candidate282348%_ _%key282333%_))
                               _%candidate282348%_)))
                       (##fast-call __hash-get _%h282330%_ _%key282354%_))))
                (if _%$%proc282322282356%_
                    (let* ((_%proc282358%_ _%$%proc282322282356%_)
                           (_%$%n282359282361%_
                            (_%proc282358%_ _%x282320%_ _%y282321%_)))
                      (if _%$%n282359282361%_
                          (let ((_%n282363%_ _%$%n282359282361%_))
                            (if (exact-integer? _%n282363%_) _%n282363%_ '#f))
                          '#f))
                    '#f))
              '#f)
          '#f)))
  (define gxc#inference-guards
    (let ((_%ht282069%_
           (let () (declare (not safe)) (make-hash-table-eq 'size: '5))))
      (let ((__tmp282795 (gxc#integer-comparison <)))
        (##fast-call hash-put! _%ht282069%_ 'integer< __tmp282795))
      (let ((__tmp282796 (gxc#integer-comparison <=)))
        (##fast-call hash-put! _%ht282069%_ 'integer<= __tmp282796))
      (let ((__tmp282797
             (let* ((_%arity282072%_ '3)
                    (_%test282128%_
                     (lambda (_%args282075%_)
                       (let* ((_%$%args282081282092%_ _%args282075%_)
                              (_%$%E282083282095%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (error '"No clause matching"
                                          _%$%args282081282092%_
                                          '([lower upper greatest])))
                                 '#!void))
                              (_%$%K282084282104%_
                               (lambda (_%greatest282098%_
                                        _%upper282099%_
                                        _%lower282100%_)
                                 (if (let ()
                                       (##fast-call
                                        andmap__0
                                        exact-integer?
                                        _%args282075%_))
                                     (let ((_%digits282102%_
                                            (integer-length
                                             _%greatest282098%_)))
                                       (<= (- _%digits282102%_)
                                           _%lower282100%_
                                           _%upper282099%_
                                           _%digits282102%_))
                                     '#f))))
                         (if (pair? _%$%args282081282092%_)
                             (let ((_%$%hd282085282107%_
                                    (##car _%$%args282081282092%_))
                                   (_%$%tl282086282109%_
                                    (##cdr _%$%args282081282092%_)))
                               (let ((_%lower282112%_ _%$%hd282085282107%_))
                                 (if (pair? _%$%tl282086282109%_)
                                     (let ((_%$%hd282087282114%_
                                            (##car _%$%tl282086282109%_))
                                           (_%$%tl282088282116%_
                                            (##cdr _%$%tl282086282109%_)))
                                       (let ((_%upper282119%_
                                              _%$%hd282087282114%_))
                                         (if (pair? _%$%tl282088282116%_)
                                             (let ((_%$%hd282089282121%_
                                                    (##car _%$%tl282088282116%_))
                                                   (_%$%tl282090282123%_
                                                    (##cdr _%$%tl282088282116%_)))
                                               (let ((_%greatest282126%_
                                                      _%$%hd282089282121%_))
                                                 (if (null? _%$%tl282090282123%_)
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%K282084282104%_
                                                        _%greatest282126%_
                                                        _%upper282119%_
                                                        _%lower282112%_))
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%E282083282095%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%E282083282095%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E282083282095%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%E282083282095%_))))))
                    (_%arity282135%_
                     (let ((_%val282132%_ _%arity282072%_)) _%val282132%_))
                    (_%test282143%_
                     (let ((_%val282140%_ _%test282128%_)) _%val282140%_)))
               (gxc#__make-inference-guard _%arity282135%_ _%test282143%_))))
        (##fast-call hash-put! _%ht282069%_ 'shift-count-range __tmp282797))
      (let ((__tmp282798
             (let* ((_%arity282147%_ '3)
                    (_%test282203%_
                     (lambda (_%args282150%_)
                       (let* ((_%$%args282155282166%_ _%args282150%_)
                              (_%$%E282157282169%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (error '"No clause matching"
                                          _%$%args282155282166%_
                                          '([value count greatest])))
                                 '#!void))
                              (_%$%K282158282179%_
                               (lambda (_%greatest282172%_
                                        _%count282173%_
                                        _%value282174%_)
                                 (if (let ()
                                       (##fast-call
                                        andmap__0
                                        exact-integer?
                                        _%args282150%_))
                                     (if (>= _%count282173%_ '0)
                                         (let ((_%$e282176%_
                                                (zero? _%value282174%_)))
                                           (if _%$e282176%_
                                               _%$e282176%_
                                               (<= (+ (integer-length
                                                       _%value282174%_)
                                                      _%count282173%_)
                                                   (integer-length
                                                    _%greatest282172%_))))
                                         '#f)
                                     '#f))))
                         (if (pair? _%$%args282155282166%_)
                             (let ((_%$%hd282159282182%_
                                    (##car _%$%args282155282166%_))
                                   (_%$%tl282160282184%_
                                    (##cdr _%$%args282155282166%_)))
                               (let ((_%value282187%_ _%$%hd282159282182%_))
                                 (if (pair? _%$%tl282160282184%_)
                                     (let ((_%$%hd282161282189%_
                                            (##car _%$%tl282160282184%_))
                                           (_%$%tl282162282191%_
                                            (##cdr _%$%tl282160282184%_)))
                                       (let ((_%count282194%_
                                              _%$%hd282161282189%_))
                                         (if (pair? _%$%tl282162282191%_)
                                             (let ((_%$%hd282163282196%_
                                                    (##car _%$%tl282162282191%_))
                                                   (_%$%tl282164282198%_
                                                    (##cdr _%$%tl282162282191%_)))
                                               (let ((_%greatest282201%_
                                                      _%$%hd282163282196%_))
                                                 (if (null? _%$%tl282164282198%_)
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%K282158282179%_
                                                        _%greatest282201%_
                                                        _%count282194%_
                                                        _%value282187%_))
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%E282157282169%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%E282157282169%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E282157282169%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%E282157282169%_))))))
                    (_%arity282210%_
                     (let ((_%val282207%_ _%arity282147%_)) _%val282207%_))
                    (_%test282218%_
                     (let ((_%val282215%_ _%test282203%_)) _%val282215%_)))
               (gxc#__make-inference-guard _%arity282210%_ _%test282218%_))))
        (##fast-call hash-put! _%ht282069%_ 'left-shift-fits __tmp282798))
      (let ((__tmp282799
             (let* ((_%arity282222%_ '5)
                    (_%test282300%_
                     (lambda (_%args282225%_)
                       (let* ((_%$%args282230282245%_ _%args282225%_)
                              (_%$%E282232282248%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (error '"No clause matching"
                                          _%$%args282230282245%_
                                          '([op lo a b hi])))
                                 '#!void))
                              (_%$%K282233282262%_
                               (lambda (_%hi282251%_
                                        _%b282252%_
                                        _%a282253%_
                                        _%lo282254%_
                                        _%op282255%_)
                                 (if (exact-integer? _%lo282254%_)
                                     (if (exact-integer? _%hi282251%_)
                                         (let ((_%$%n282256282258%_
                                                (gxc#inference-integer-result
                                                 _%op282255%_
                                                 _%a282253%_
                                                 _%b282252%_)))
                                           (if _%$%n282256282258%_
                                               (let ((_%n282260%_
                                                      _%$%n282256282258%_))
                                                 (<= _%lo282254%_
                                                     _%n282260%_
                                                     _%hi282251%_))
                                               '#f))
                                         '#f)
                                     '#f))))
                         (if (pair? _%$%args282230282245%_)
                             (let ((_%$%hd282234282265%_
                                    (##car _%$%args282230282245%_))
                                   (_%$%tl282235282267%_
                                    (##cdr _%$%args282230282245%_)))
                               (let ((_%op282270%_ _%$%hd282234282265%_))
                                 (if (pair? _%$%tl282235282267%_)
                                     (let ((_%$%hd282236282272%_
                                            (##car _%$%tl282235282267%_))
                                           (_%$%tl282237282274%_
                                            (##cdr _%$%tl282235282267%_)))
                                       (let ((_%lo282277%_
                                              _%$%hd282236282272%_))
                                         (if (pair? _%$%tl282237282274%_)
                                             (let ((_%$%hd282238282279%_
                                                    (##car _%$%tl282237282274%_))
                                                   (_%$%tl282239282281%_
                                                    (##cdr _%$%tl282237282274%_)))
                                               (let ((_%a282284%_
                                                      _%$%hd282238282279%_))
                                                 (if (pair? _%$%tl282239282281%_)
                                                     (let ((_%$%hd282240282286%_
                                                            (##car _%$%tl282239282281%_))
                                                           (_%$%tl282241282288%_
                                                            (##cdr _%$%tl282239282281%_)))
                                                       (let ((_%b282291%_
                                                              _%$%hd282240282286%_))
                                                         (if (pair? _%$%tl282241282288%_)
                                                             (let ((_%$%hd282242282293%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##car _%$%tl282241282288%_))
                           (_%$%tl282243282295%_ (##cdr _%$%tl282241282288%_)))
                       (let ((_%hi282298%_ _%$%hd282242282293%_))
                         (if (null? _%$%tl282243282295%_)
                             (let ()
                               (declare (not safe))
                               (_%$%K282233282262%_
                                _%hi282298%_
                                _%b282291%_
                                _%a282284%_
                                _%lo282277%_
                                _%op282270%_))
                             (let ()
                               (declare (not safe))
                               (_%$%E282232282248%_)))))
                     (let () (declare (not safe)) (_%$%E282232282248%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%E282232282248%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%E282232282248%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E282232282248%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%E282232282248%_))))))
                    (_%arity282307%_
                     (let ((_%val282304%_ _%arity282222%_)) _%val282304%_))
                    (_%test282315%_
                     (let ((_%val282312%_ _%test282300%_)) _%val282312%_)))
               (gxc#__make-inference-guard _%arity282307%_ _%test282315%_))))
        (##fast-call
         hash-put!
         _%ht282069%_
         'integer-result-in-range
         __tmp282799))
      _%ht282069%_))
  (define gxc#make-inference-rules
    (lambda ()
      (let ()
        (##fast-call
         make-hash-table__%
         '#f
         absent-value
         '0
         eq?
         symbolic-hash
         absent-value
         absent-value
         absent-value))))
  (define gxc#inference-variable?
    (lambda (_%x282064%_)
      (if (symbol? _%x282064%_)
          (let ((_%s282066%_ (##symbol->string _%x282064%_)))
            (if (##fxpositive? (##string-length _%s282066%_))
                (##char=? (##string-ref _%s282066%_ '0) '#\?)
                '#f))
          '#f)))
  (define gxc#__inference-add-rule!
    (lambda (_%rules281848%_ _%name281849%_ _%head281850%_ _%premises281851%_)
      (let ((_%rules281860%_ _%rules281848%_))
        (letrec ((_%atom?281872%_
                  (lambda (_%x282060%_)
                    (if (list? _%x282060%_)
                        (if (pair? _%x282060%_)
                            (if (symbol? (##car _%x282060%_))
                                (if (gxc#inference-variable?
                                     (##car _%x282060%_))
                                    '#f
                                    (let ((__tmp282801
                                           (lambda (_%term282062%_)
                                             (not (pair? _%term282062%_))))
                                          (__tmp282800 (##cdr _%x282060%_)))
                                      (##fast-call
                                       andmap__0
                                       __tmp282801
                                       __tmp282800)))
                                '#f)
                            '#f)
                        '#f)))
                 (_%grounded?281873%_
                  (lambda (_%terms282052%_ _%bound282053%_)
                    (let ((__tmp282802
                           (lambda (_%v282055%_)
                             (let ((_%$e282057%_
                                    (not (gxc#inference-variable?
                                          _%v282055%_))))
                               (if _%$e282057%_
                                   _%$e282057%_
                                   (memq _%v282055%_ _%bound282053%_))))))
                      (##fast-call andmap__0 __tmp282802 _%terms282052%_))))
                 (_%bindings-valid?281874%_
                  (lambda (_%rest281972%_ _%bound281973%_)
                    (let* ((_%$%rest281974281983%_ _%rest281972%_)
                           (_%$%E281977281987%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (error '"No clause matching"
                                       _%$%rest281974281983%_
                                       '([])
                                       '([premise . tail])))
                              '#!void)))
                      (let ((_%$%K281981282049%_
                             (lambda ()
                               (let ((__tmp282803 (cdr _%head281850%_)))
                                 (declare (not safe))
                                 (_%grounded?281873%_
                                  __tmp282803
                                  _%bound281973%_))))
                            (_%$%K281978282033%_
                             (lambda (_%tail281991%_ _%premise281992%_)
                               (let ((_%guard282030%_
                                      (let* ((_%h282004%_ gxc#inference-guards)
                                             (_%key282007%_
                                              (car _%premise281992%_))
                                             (_%key282028%_
                                              (let ((_%owner282020%_
                                                     _%h282004%_)
                                                    (_%candidate282022%_
                                                     _%key282007%_))
                                                _%candidate282022%_)))
                                        (##fast-call
                                         __hash-get
                                         _%h282004%_
                                         _%key282028%_)))
                                     (_%args282031%_ (cdr _%premise281992%_)))
                                 (if _%guard282030%_
                                     (if (##fx= (length _%args282031%_)
                                                (##direct-structure-ref
                                                 _%guard282030%_
                                                 '1
                                                 gxc#inference-guard::t
                                                 '#f))
                                         (if (let ()
                                               (declare (not safe))
                                               (_%grounded?281873%_
                                                _%args282031%_
                                                _%bound281973%_))
                                             (let ()
                                               (declare (not safe))
                                               (_%bindings-valid?281874%_
                                                _%tail281991%_
                                                _%bound281973%_))
                                             '#f)
                                         '#f)
                                     (let ((__tmp282804
                                            (append _%args282031%_
                                                    _%bound281973%_)))
                                       (declare (not safe))
                                       (_%bindings-valid?281874%_
                                        _%tail281991%_
                                        __tmp282804)))))))
                        (let ((_%$%try-match281976282045%_
                               (lambda ()
                                 (if (pair? _%$%rest281974281983%_)
                                     (let ((_%$%tl281980282038%_
                                            (##cdr _%$%rest281974281983%_))
                                           (_%$%hd281979282036%_
                                            (##car _%$%rest281974281983%_)))
                                       (let ((_%premise282041%_
                                              _%$%hd281979282036%_)
                                             (_%tail282043%_
                                              _%$%tl281980282038%_))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%K281978282033%_
                                            _%tail282043%_
                                            _%premise282041%_))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E281977281987%_))))))
                          (if (null? _%$%rest281974281983%_)
                              (let ()
                                (declare (not safe))
                                (_%$%K281981282049%_))
                              (let ()
                                (declare (not safe))
                                (_%$%try-match281976282045%_)))))))))
          (if (and (symbol? _%name281849%_)
                   (let ()
                     (declare (not safe))
                     (_%atom?281872%_ _%head281850%_))
                   (if (let* ((_%h281883%_ gxc#inference-guards)
                              (_%key281886%_ (car _%head281850%_))
                              (_%key281907%_
                               (let ((_%owner281899%_ _%h281883%_)
                                     (_%candidate281901%_ _%key281886%_))
                                 _%candidate281901%_)))
                         (##fast-call __hash-get _%h281883%_ _%key281907%_))
                       '#f
                       (and (list? _%premises281851%_)
                            (let ()
                              (##fast-call
                               andmap__0
                               _%atom?281872%_
                               _%premises281851%_))
                            (let ()
                              (declare (not safe))
                              (_%bindings-valid?281874%_
                               _%premises281851%_
                               '())))))
              '#!void
              (let ()
                (declare (not safe))
                (error '"Malformed inference rule"
                       _%name281849%_
                       _%head281850%_
                       _%premises281851%_)))
          (let* ((_%h281916%_ _%rules281860%_)
                 (_%key281919%_ (car _%head281850%_))
                 (_%update281926%_
                  (lambda (_%$%g281921281923%_)
                    (cons (cons _%name281849%_
                                (cons _%head281850%_
                                      (cons _%premises281851%_ '())))
                          _%$%g281921281923%_)))
                 (_%default281929%_ '())
                 (_%key281954%_
                  (let ((_%owner281946%_ _%h281916%_)
                        (_%candidate281948%_ _%key281919%_))
                    _%candidate281948%_))
                 (_%update281970%_
                  (let ((_%owner281956%_ _%h281916%_)
                        (_%candidate281958%_ _%update281926%_))
                    _%candidate281958%_)))
            (##fast-call
             __hash-update!__case1
             _%h281916%_
             _%key281954%_
             _%update281970%_
             _%default281929%_))))))
  (define gxc#inference-add-rule!
    (lambda (_%rules281824%_ _%name281825%_ _%head281826%_ _%premises281827%_)
      (let ((_%rules281836%_
             (let ((_g282783_ _%rules281824%_))
               (if (##structure-direct-instance-of? _g282783_ 'HashTable::t)
                   _g282783_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g282783_))))))
        (gxc#__inference-add-rule!
         _%rules281836%_
         _%name281825%_
         _%head281826%_
         _%premises281827%_))))
  (define gxc#inference-match
    (lambda (_%pattern281807%_ _%actual281808%_ _%env281809%_)
      (if (null? _%pattern281807%_)
          (if (null? _%actual281808%_) _%env281809%_ '#f)
          (if (null? _%actual281808%_)
              '#f
              (let ((_%p281814%_ (car _%pattern281807%_))
                    (_%v281815%_ (car _%actual281808%_)))
                (if (gxc#inference-variable? _%p281814%_)
                    (let ((_%$e281818%_ (assq _%p281814%_ _%env281809%_)))
                      (if _%$e281818%_
                          (let ((_%binding281821%_ _%$e281818%_))
                            (if (equal? (##cdr _%binding281821%_) _%v281815%_)
                                (gxc#inference-match
                                 (cdr _%pattern281807%_)
                                 (cdr _%actual281808%_)
                                 _%env281809%_)
                                '#f))
                          (gxc#inference-match
                           (cdr _%pattern281807%_)
                           (cdr _%actual281808%_)
                           (cons (cons _%p281814%_ _%v281815%_)
                                 _%env281809%_))))
                    (if (equal? _%p281814%_ _%v281815%_)
                        (gxc#inference-match
                         (cdr _%pattern281807%_)
                         (cdr _%actual281808%_)
                         _%env281809%_)
                        '#f)))))))
  (define gxc#inference-substitute
    (lambda (_%atom281802%_ _%env281803%_)
      (map (lambda (_%x281805%_)
             (let ()
               (##fast-call
                agetq__case1
                _%x281805%_
                _%env281803%_
                _%x281805%_)))
           _%atom281802%_)))
  (define gxc#__inference-obligations
    (lambda (_%rules281731%_ _%goal281732%_)
      (let ((_%rules281741%_ _%rules281731%_))
        (let ((__tmp282806
               (lambda (_%rule281753%_)
                 (let ((_%$%env281754281756%_
                        (gxc#inference-match
                         (cadr _%rule281753%_)
                         _%goal281732%_
                         '())))
                   (if _%$%env281754281756%_
                       (let ((_%env281758%_ _%$%env281754281756%_))
                         (map (lambda (_%$%g281759281761%_)
                                (gxc#inference-substitute
                                 _%$%g281759281761%_
                                 _%env281758%_))
                              (caddr _%rule281753%_)))
                       '#f))))
              (__tmp282805
               (let* ((_%h281772%_ _%rules281741%_)
                      (_%key281775%_ (car _%goal281732%_))
                      (_%default281778%_ '())
                      (_%key281800%_
                       (let ((_%owner281792%_ _%h281772%_)
                             (_%candidate281794%_ _%key281775%_))
                         _%candidate281794%_)))
                 (##fast-call
                  __hash-ref__case1
                  _%h281772%_
                  _%key281800%_
                  _%default281778%_))))
          (##fast-call ormap__0 __tmp282806 __tmp282805)))))
  (define gxc#inference-obligations
    (lambda (_%rules281709%_ _%goal281710%_)
      (let ((_%rules281719%_
             (let ((_g282784_ _%rules281709%_))
               (if (##structure-direct-instance-of? _g282784_ 'HashTable::t)
                   _g282784_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g282784_))))))
        (gxc#__inference-obligations _%rules281719%_ _%goal281710%_))))
  (define gxc#inference-consequences__%
    (lambda (_%rules281663%_
             _%facts281664%_
             _%relation281665%_
             _%limit281666%_)
      (let* ((_%rules281668%_ _%rules281663%_)
             (_%facts281671%_ _%facts281664%_)
             (_%relation281674%_ _%relation281665%_)
             (_%goal281677%_ '#f)
             (_%budget281680%_ _%limit281666%_)
             (_%rules281684%_
              (let ((_g282785_ _%rules281668%_))
                (if (##structure-direct-instance-of? _g282785_ 'HashTable::t)
                    _g282785_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g282785_))))))
        (gxc#__inference-search
         _%rules281684%_
         _%facts281671%_
         _%relation281674%_
         _%goal281677%_
         _%budget281680%_))))
  (define gxc#inference-consequences__0
    (lambda (_%rules281698%_ _%facts281699%_ _%relation281700%_)
      (let ((_%limit281702%_
             (##unchecked-structure-ref
              (let () (declare (not safe)) (gxc#current-compile-budgets))
              '2
              '#f
              '#f)))
        (gxc#inference-consequences__%
         _%rules281698%_
         _%facts281699%_
         _%relation281700%_
         _%limit281702%_))))
  (define gxc#inference-consequences
    (lambda (_g282807_
             _g282808_
             _g282809_
             #!optional
             (_g282810_ '#!missing-argument))
      (cond ((##eq? _g282810_ '#!missing-argument)
             (gxc#inference-consequences__0 _g282807_ _g282808_ _g282809_))
            (else
             (gxc#inference-consequences__%
              _g282807_
              _g282808_
              _g282809_
              _g282810_)))))
  (define gxc#inference-query__%
    (lambda (_%rules281616%_ _%facts281617%_ _%goal281618%_ _%limit281619%_)
      (let* ((_%rules281621%_ _%rules281616%_)
             (_%facts281624%_ _%facts281617%_)
             (_%relation281627%_ (car _%goal281618%_))
             (_%goal281630%_ _%goal281618%_)
             (_%budget281633%_ _%limit281619%_)
             (_%rules281637%_
              (let ((_g282786_ _%rules281621%_))
                (if (##structure-direct-instance-of? _g282786_ 'HashTable::t)
                    _g282786_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g282786_))))))
        (gxc#__inference-search
         _%rules281637%_
         _%facts281624%_
         _%relation281627%_
         _%goal281630%_
         _%budget281633%_))))
  (define gxc#inference-query__0
    (lambda (_%rules281651%_ _%facts281652%_ _%goal281653%_)
      (let ((_%limit281655%_
             (##unchecked-structure-ref
              (let () (declare (not safe)) (gxc#current-compile-budgets))
              '2
              '#f
              '#f)))
        (gxc#inference-query__%
         _%rules281651%_
         _%facts281652%_
         _%goal281653%_
         _%limit281655%_))))
  (define gxc#inference-query
    (lambda (_g282811_
             _g282812_
             _g282813_
             #!optional
             (_g282814_ '#!missing-argument))
      (cond ((##eq? _g282814_ '#!missing-argument)
             (gxc#inference-query__0 _g282811_ _g282812_ _g282813_))
            (else
             (gxc#inference-query__%
              _g282811_
              _g282812_
              _g282813_
              _g282814_)))))
  (define gxc#__inference-search
    (lambda (_%rules280842%_
             _%facts280843%_
             _%relation280844%_
             _%goal280845%_
             _%budget280846%_)
      (let ((_%rules280855%_ _%rules280842%_))
        (letrec* ((_%limit280867%_ _%budget280846%_)
                  (_%exhausted?280870%_ '#f)
                  (_%known280871%_
                   (let ()
                     (##fast-call
                      make-hash-table__%
                      '#f
                      absent-value
                      absent-value
                      absent-value
                      absent-value
                      absent-value
                      absent-value
                      absent-value)))
                  (_%by-relation280872%_
                   (let () (declare (not safe)) (make-hash-table-eq)))
                  (_%by-operand280873%_
                   (let () (declare (not safe)) (make-hash-table-eq)))
                  (_%matching-facts280874%_
                   (lambda (_%pattern281541%_ _%env281542%_)
                     (let* ((_%first281544%_
                             (if (pair? (cdr _%pattern281541%_))
                                 (cadr _%pattern281541%_)
                                 '#f))
                            (_%key281546%_
                             (if (gxc#inference-variable? _%first281544%_)
                                 (let ()
                                   (##fast-call
                                    agetq__0
                                    _%first281544%_
                                    _%env281542%_))
                                 _%first281544%_)))
                       (if (symbol? _%key281546%_)
                           (let* ((_%h281558%_ _%by-operand280873%_)
                                  (_%key281561%_ _%key281546%_)
                                  (_%key281582%_
                                   (let ((_%owner281574%_ _%h281558%_)
                                         (_%candidate281576%_ _%key281561%_))
                                     _%candidate281576%_)))
                             (##fast-call
                              __hash-get
                              _%h281558%_
                              _%key281582%_))
                           (let* ((_%h281589%_ _%by-relation280872%_)
                                  (_%key281592%_ (car _%pattern281541%_))
                                  (_%key281613%_
                                   (let ((_%owner281605%_ _%h281589%_)
                                         (_%candidate281607%_ _%key281592%_))
                                     _%candidate281607%_)))
                             (##fast-call
                              __hash-get
                              _%h281589%_
                              _%key281613%_))))))
                  (_%selected280875%_ '())
                  (_%seen280876%_ '())
                  (_%changed280877%_ '())
                  (_%contrary280878%_
                   (if _%goal280845%_ (cons 'refutes _%goal280845%_) '#f))
                  (_%select!280879%_
                   (lambda (_%relation281462%_)
                     (if (or (memq _%relation281462%_ _%seen280876%_)
                             (let* ((_%h281474%_ gxc#inference-guards)
                                    (_%key281477%_ _%relation281462%_)
                                    (_%key281498%_
                                     (let ((_%owner281490%_ _%h281474%_)
                                           (_%candidate281492%_ _%key281477%_))
                                       _%candidate281492%_)))
                               (##fast-call
                                __hash-get
                                _%h281474%_
                                _%key281498%_)))
                         '#!void
                         (begin
                           (set! _%seen280876%_
                                 (cons _%relation281462%_ _%seen280876%_))
                           (for-each
                            (lambda (_%rule281500%_)
                              (set! _%selected280875%_
                                    (cons _%rule281500%_ _%selected280875%_))
                              (for-each
                               (lambda (_%atom281502%_)
                                 (let ((__tmp282815 (car _%atom281502%_)))
                                   (declare (not safe))
                                   (_%select!280879%_ __tmp282815)))
                               (caddr _%rule281500%_)))
                            (let* ((_%h281511%_ _%rules280855%_)
                                   (_%key281514%_ _%relation281462%_)
                                   (_%default281517%_ '())
                                   (_%key281539%_
                                    (let ((_%owner281531%_ _%h281511%_)
                                          (_%candidate281533%_ _%key281514%_))
                                      _%candidate281533%_)))
                              (##fast-call
                               __hash-ref__case1
                               _%h281511%_
                               _%key281539%_
                               _%default281517%_)))))))
                  (_%record!280880%_
                   (lambda (_%proof281254%_)
                     (let ((_%atom281256%_
                            (##direct-structure-ref
                             _%proof281254%_
                             '1
                             gxc#inference-proof::t
                             '#f)))
                       (if (let* ((_%h281265%_ _%known280871%_)
                                  (_%key281268%_ _%atom281256%_)
                                  (_%key281289%_
                                   (let ((_%owner281281%_ _%h281265%_)
                                         (_%candidate281283%_ _%key281268%_))
                                     _%candidate281283%_)))
                             (##fast-call
                              __hash-get
                              _%h281265%_
                              _%key281289%_))
                           '#!void
                           (begin
                             (let* ((_%h281296%_ _%known280871%_)
                                    (_%key281299%_ _%atom281256%_)
                                    (_%value281302%_ _%proof281254%_)
                                    (_%key281324%_
                                     (let ((_%owner281316%_ _%h281296%_)
                                           (_%candidate281318%_ _%key281299%_))
                                       _%candidate281318%_))
                                    (_%value281334%_
                                     (let ((_%owner281326%_ _%h281296%_)
                                           (_%candidate281328%_
                                            _%value281302%_))
                                       _%candidate281328%_)))
                               (##fast-call
                                __hash-put!
                                _%h281296%_
                                _%key281324%_
                                _%value281334%_))
                             (let* ((_%h281343%_ _%by-relation280872%_)
                                    (_%key281346%_ (car _%atom281256%_))
                                    (_%update281353%_
                                     (lambda (_%$%g281348281350%_)
                                       (cons _%proof281254%_
                                             _%$%g281348281350%_)))
                                    (_%default281356%_ '())
                                    (_%key281381%_
                                     (let ((_%owner281373%_ _%h281343%_)
                                           (_%candidate281375%_ _%key281346%_))
                                       _%candidate281375%_))
                                    (_%update281397%_
                                     (let ((_%owner281383%_ _%h281343%_)
                                           (_%candidate281385%_
                                            _%update281353%_))
                                       _%candidate281385%_)))
                               (##fast-call
                                __hash-update!__case1
                                _%h281343%_
                                _%key281381%_
                                _%update281397%_
                                _%default281356%_))
                             (if (and (pair? (cdr _%atom281256%_))
                                      (symbol? (cadr _%atom281256%_)))
                                 (let* ((_%h281406%_ _%by-operand280873%_)
                                        (_%key281409%_ (cadr _%atom281256%_))
                                        (_%update281416%_
                                         (lambda (_%$%g281411281413%_)
                                           (cons _%proof281254%_
                                                 _%$%g281411281413%_)))
                                        (_%default281419%_ '())
                                        (_%key281444%_
                                         (let ((_%owner281436%_ _%h281406%_)
                                               (_%candidate281438%_
                                                _%key281409%_))
                                           _%candidate281438%_))
                                        (_%update281460%_
                                         (let ((_%owner281446%_ _%h281406%_)
                                               (_%candidate281448%_
                                                _%update281416%_))
                                           _%candidate281448%_)))
                                   (##fast-call
                                    __hash-update!__case1
                                    _%h281406%_
                                    _%key281444%_
                                    _%update281460%_
                                    _%default281419%_))
                                 '#!void)
                             (if (memq (car _%atom281256%_) _%changed280877%_)
                                 '#!void
                                 (set! _%changed280877%_
                                       (cons (car _%atom281256%_)
                                             _%changed280877%_))))))))
                  (_%apply-rule!280881%_
                   (lambda (_%rule281103%_)
                     (let* ((_%$%rule281104281115%_ _%rule281103%_)
                            (_%$%E281106281119%_
                             (lambda ()
                               (let ()
                                 (declare (not safe))
                                 (error '"No clause matching"
                                        _%$%rule281104281115%_
                                        '([name head premises])))
                               '#!void))
                            (_%$%K281107281230%_
                             (lambda (_%premises281122%_
                                      _%head281123%_
                                      _%name281124%_)
                               (let _%join281126%_ ((_%rest281128%_
                                                     _%premises281122%_)
                                                    (_%env281129%_ '())
                                                    (_%proofs281130%_ '()))
                                 (if _%exhausted?280870%_
                                     '#!void
                                     (if (null? _%rest281128%_)
                                         (let ((_%goal281134%_
                                                (gxc#inference-substitute
                                                 _%head281123%_
                                                 _%env281129%_)))
                                           (if (let* ((_%h281149%_
                                                       _%known280871%_)
                                                      (_%key281152%_
                                                       _%goal281134%_)
                                                      (_%key281173%_
                                                       (let ((_%owner281165%_
                                                              _%h281149%_)
                                                             (_%candidate281167%_
                                                              _%key281152%_))
                                                         _%candidate281167%_)))
                                                 (##fast-call
                                                  __hash-get
                                                  _%h281149%_
                                                  _%key281173%_))
                                               '#!void
                                               (let ((__tmp282816
                                                      (##structure
                                                       gxc#inference-proof::t
                                                       _%goal281134%_
                                                       _%name281124%_
                                                       (reverse _%proofs281130%_))))
                                                 (declare (not safe))
                                                 (_%record!280880%_
                                                  __tmp282816))))
                                         (let ((_%$e281206%_
                                                (let* ((_%h281180%_
                                                        gxc#inference-guards)
                                                       (_%key281183%_
                                                        (caar _%rest281128%_))
                                                       (_%key281204%_
                                                        (let ((_%owner281196%_
                                                               _%h281180%_)
                                                              (_%candidate281198%_
                                                               _%key281183%_))
                                                          _%candidate281198%_)))
                                                  (##fast-call
                                                   __hash-get
                                                   _%h281180%_
                                                   _%key281204%_))))
                                           (if _%$e281206%_
                                               (let* ((_%guard281209%_
                                                       _%$e281206%_)
                                                      (_%premise281211%_
                                                       (gxc#inference-substitute
                                                        (car _%rest281128%_)
                                                        _%env281129%_)))
                                                 (if (let ((__tmp282818
                                                            (##direct-structure-ref
                                                             _%guard281209%_
                                                             '2
                                                             gxc#inference-guard::t
                                                             '#f))
                                                           (__tmp282817
                                                            (cdr _%premise281211%_)))
                                                       (declare (not safe))
                                                       (__tmp282818
                                                        __tmp282817))
                                                     (let ((__tmp282820
                                                            (cdr _%rest281128%_))
                                                           (__tmp282819
                                                            (cons (##structure
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           gxc#inference-proof::t
                           _%premise281211%_
                           (car _%premise281211%_)
                           '())
                          _%proofs281130%_)))
               (declare (not safe))
               (_%join281126%_ __tmp282820 _%env281129%_ __tmp282819))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '#!void))
                                               (let ((_%pattern281214%_
                                                      (car _%rest281128%_)))
                                                 (let _%scan281216%_ ((_%candidates281218%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (let ()
                                 (declare (not safe))
                                 (_%matching-facts280874%_
                                  _%pattern281214%_
                                  _%env281129%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (if (pair? _%candidates281218%_)
                                                       (if (zero? _%limit280867%_)
                                                           (set! _%exhausted?280870%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#t)
                   (let ()
                     (set! _%limit280867%_ (fx- _%limit280867%_ '1))
                     (let* ((_%proof281223%_ (##car _%candidates281218%_))
                            (_%$%extended281224281226%_
                             (gxc#inference-match
                              _%pattern281214%_
                              (##direct-structure-ref
                               _%proof281223%_
                               '1
                               gxc#inference-proof::t
                               '#f)
                              _%env281129%_)))
                       (if _%$%extended281224281226%_
                           (let ((_%extended281228%_
                                  _%$%extended281224281226%_))
                             (let ((__tmp282822 (cdr _%rest281128%_))
                                   (__tmp282821
                                    (cons _%proof281223%_ _%proofs281130%_)))
                               (declare (not safe))
                               (_%join281126%_
                                __tmp282822
                                _%extended281228%_
                                __tmp282821)))
                           '#f))
                     (let ((__tmp282823 (##cdr _%candidates281218%_)))
                       (declare (not safe))
                       (_%scan281216%_ __tmp282823))))
               '#!void)))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                       (if (pair? _%$%rule281104281115%_)
                           (let ((_%$%hd281108281233%_
                                  (##car _%$%rule281104281115%_))
                                 (_%$%tl281109281235%_
                                  (##cdr _%$%rule281104281115%_)))
                             (let ((_%name281238%_ _%$%hd281108281233%_))
                               (if (pair? _%$%tl281109281235%_)
                                   (let ((_%$%hd281110281240%_
                                          (##car _%$%tl281109281235%_))
                                         (_%$%tl281111281242%_
                                          (##cdr _%$%tl281109281235%_)))
                                     (let ((_%head281245%_
                                            _%$%hd281110281240%_))
                                       (if (pair? _%$%tl281111281242%_)
                                           (let ((_%$%hd281112281247%_
                                                  (##car _%$%tl281111281242%_))
                                                 (_%$%tl281113281249%_
                                                  (##cdr _%$%tl281111281242%_)))
                                             (let ((_%premises281252%_
                                                    _%$%hd281112281247%_))
                                               (if (null? _%$%tl281113281249%_)
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%K281107281230%_
                                                      _%premises281252%_
                                                      _%head281245%_
                                                      _%name281238%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%E281106281119%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E281106281119%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E281106281119%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E281106281119%_)))))))
          (let () (declare (not safe)) (_%select!280879%_ _%relation280844%_))
          (if _%goal280845%_
              (let () (declare (not safe)) (_%select!280879%_ 'refutes))
              '#!void)
          (for-each _%record!280880%_ _%facts280843%_)
          (let _%saturate280883%_ ((_%dirty280885%_ '#f))
            (let ((_%$e280920%_
                   (if _%goal280845%_
                       (let* ((_%h280894%_ _%known280871%_)
                              (_%key280897%_ _%goal280845%_)
                              (_%key280918%_
                               (let ((_%owner280910%_ _%h280894%_)
                                     (_%candidate280912%_ _%key280897%_))
                                 _%candidate280912%_)))
                         (##fast-call __hash-get _%h280894%_ _%key280918%_))
                       '#f)))
              (if _%$e280920%_
                  (let* ((_%status280927%_ 'proven)
                         (_%proof280930%_ _%$e280920%_)
                         (_%status280937%_
                          (let ((_%val280934%_ _%status280927%_))
                            _%val280934%_))
                         (_%proof280953%_
                          (let ((_%val280945%_ _%proof280930%_))
                            (if (or (not _%val280945%_)
                                    (##structure-direct-instance-of?
                                     _%val280945%_
                                     'gxc#inference-proof::t))
                                _%val280945%_
                                (begin
                                  (let ()
                                    (declare (not safe))
                                    (raise-contract-violation-error
                                     '"contract violation"
                                     'context:
                                     'gerbil/compiler/inference
                                     'contract:
                                     '((lambda (val)
                                         (or (not val) (inference-proof? val)))
                                       val)
                                     'value:
                                     _%val280945%_))
                                  '#!void)))))
                    (gxc#__make-inference-answer
                     _%status280937%_
                     _%proof280953%_))
                  (let ((_%$e280988%_
                         (if _%contrary280878%_
                             (let* ((_%h280962%_ _%known280871%_)
                                    (_%key280965%_ _%contrary280878%_)
                                    (_%key280986%_
                                     (let ((_%owner280978%_ _%h280962%_)
                                           (_%candidate280980%_ _%key280965%_))
                                       _%candidate280980%_)))
                               (##fast-call
                                __hash-get
                                _%h280962%_
                                _%key280986%_))
                             '#f)))
                    (if _%$e280988%_
                        (let* ((_%status280995%_ 'refuted)
                               (_%proof280998%_ _%$e280988%_)
                               (_%status281005%_
                                (let ((_%val281002%_ _%status280995%_))
                                  _%val281002%_))
                               (_%proof281021%_
                                (let ((_%val281013%_ _%proof280998%_))
                                  (if (or (not _%val281013%_)
                                          (##structure-direct-instance-of?
                                           _%val281013%_
                                           'gxc#inference-proof::t))
                                      _%val281013%_
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (raise-contract-violation-error
                                           '"contract violation"
                                           'context:
                                           'gerbil/compiler/inference
                                           'contract:
                                           '((lambda (val)
                                               (or (not val)
                                                   (inference-proof? val)))
                                             val)
                                           'value:
                                           _%val281013%_))
                                        '#!void)))))
                          (gxc#__make-inference-answer
                           _%status281005%_
                           _%proof281021%_))
                        (if (or (null? _%dirty280885%_) _%exhausted?280870%_)
                            (let ()
                              (if _%exhausted?280870%_
                                  (let ((__tmp282824
                                         (if _%goal280845%_
                                             '"could not settle query for"
                                             '"partial results for")))
                                    (declare (not safe))
                                    (gxc#warn-budget-exhausted
                                     'inference
                                     _%budget280846%_
                                     '#f
                                     __tmp282824
                                     _%relation280844%_))
                                  '#!void)
                              (if _%goal280845%_
                                  (let* ((_%status281029%_ 'unknown)
                                         (_%proof281032%_ '#f)
                                         (_%status281039%_
                                          (let ((_%val281036%_
                                                 _%status281029%_))
                                            _%val281036%_))
                                         (_%proof281054%_ _%proof281032%_))
                                    (gxc#__make-inference-answer
                                     _%status281039%_
                                     _%proof281054%_))
                                  (let* ((_%h281065%_ _%by-relation280872%_)
                                         (_%key281068%_ _%relation280844%_)
                                         (_%default281071%_ '())
                                         (_%key281093%_
                                          (let ((_%owner281085%_ _%h281065%_)
                                                (_%candidate281087%_
                                                 _%key281068%_))
                                            _%candidate281087%_)))
                                    (##fast-call
                                     __hash-ref__case1
                                     _%h281065%_
                                     _%key281093%_
                                     _%default281071%_))))
                            (let ()
                              (set! _%changed280877%_ '())
                              (for-each
                               (lambda (_%rule281096%_)
                                 (if (or (not _%dirty280885%_)
                                         (let ((__tmp282826
                                                (lambda (_%atom281101%_)
                                                  (memq (car _%atom281101%_)
                                                        _%dirty280885%_)))
                                               (__tmp282825
                                                (caddr _%rule281096%_)))
                                           (##fast-call
                                            ormap__0
                                            __tmp282826
                                            __tmp282825)))
                                     (let ()
                                       (declare (not safe))
                                       (_%apply-rule!280881%_ _%rule281096%_))
                                     '#!void))
                               _%selected280875%_)
                              (let ()
                                (declare (not safe))
                                (_%saturate280883%_
                                 _%changed280877%_)))))))))))))
  (define gxc#inference-search
    (lambda (_%rules280817%_
             _%facts280818%_
             _%relation280819%_
             _%goal280820%_
             _%budget280821%_)
      (let ((_%rules280830%_
             (let ((_g282787_ _%rules280817%_))
               (if (##structure-direct-instance-of? _g282787_ 'HashTable::t)
                   _g282787_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g282787_))))))
        (gxc#__inference-search
         _%rules280830%_
         _%facts280818%_
         _%relation280819%_
         _%goal280820%_
         _%budget280821%_)))))
