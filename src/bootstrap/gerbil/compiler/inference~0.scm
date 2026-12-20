(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#inference-proof::t
    (let ((__tmp282002 (list))
          (__tmp282001
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#inference-proof::t
       'inference-proof
       __tmp282002
       '(goal source premises)
       __tmp282001
       '#f)))
  (define gxc#inference-proof?
    (let () (##fast-call __make-class-predicate gxc#inference-proof::t)))
  (define gxc#make-inference-proof
    (lambda _%$args281971%_
      (##apply make-instance gxc#inference-proof::t _%$args281971%_)))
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
    (let ((__tmp282004 (list))
          (__tmp282003
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#inference-answer::t
       'inference-answer
       __tmp282004
       '(status proof)
       __tmp282003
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
    (lambda (_%status281946%_ _%proof281947%_)
      (let* ((_%status281956%_ _%status281946%_)
             (_%proof281961%_ _%proof281947%_))
        (##structure
         gxc#inference-answer::t
         _%status281956%_
         _%proof281961%_))))
  (define gxc#make-inference-answer
    (lambda (_%status281910%_ _%proof281911%_)
      (let* ((_%status281923%_
              (let ((_%val281920%_ _%status281910%_))
                (if (symbol? _%val281920%_)
                    _%val281920%_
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
                         _%val281920%_))
                      '#!void))))
             (_%proof281936%_
              (let ((_%val281928%_ _%proof281911%_))
                (if (or (not _%val281928%_)
                        (##structure-direct-instance-of?
                         _%val281928%_
                         'gxc#inference-proof::t))
                    _%val281928%_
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
                         _%val281928%_))
                      '#!void)))))
        (gxc#__make-inference-answer _%status281923%_ _%proof281936%_))))
  (define gxc#__inference-answer-status-set!
    (lambda (_%$obj281885%_ _%status281886%_)
      (let* ((_%$obj281895%_ _%$obj281885%_)
             (_%status281900%_ _%status281886%_))
        (##unchecked-structure-set!
         _%$obj281895%_
         _%status281900%_
         '1
         '#f
         '#f))))
  (define gxc#inference-answer-status-set!
    (lambda (_%$obj281853%_ _%status281854%_)
      (let* ((_%$obj281867%_
              (let ((_%val281864%_ _%$obj281853%_))
                (if (##structure-direct-instance-of?
                     _%val281864%_
                     'gxc#inference-answer::t)
                    _%val281864%_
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
                         _%val281864%_))
                      '#!void))))
             (_%status281875%_
              (let ((_%val281872%_ _%status281854%_))
                (if (symbol? _%val281872%_)
                    _%val281872%_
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
                         _%val281872%_))
                      '#!void)))))
        (gxc#__inference-answer-status-set! _%$obj281867%_ _%status281875%_))))
  (define gxc#__inference-answer-proof-set!
    (lambda (_%$obj281828%_ _%proof281829%_)
      (let* ((_%$obj281838%_ _%$obj281828%_) (_%proof281843%_ _%proof281829%_))
        (##unchecked-structure-set!
         _%$obj281838%_
         _%proof281843%_
         '2
         '#f
         '#f))))
  (define gxc#inference-answer-proof-set!
    (lambda (_%$obj281790%_ _%proof281792%_)
      (let* ((_%$obj281805%_
              (let ((_%val281802%_ _%$obj281790%_))
                (if (##structure-direct-instance-of?
                     _%val281802%_
                     'gxc#inference-answer::t)
                    _%val281802%_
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
                         _%val281802%_))
                      '#!void))))
             (_%proof281818%_
              (let ((_%val281810%_ _%proof281792%_))
                (if (or (not _%val281810%_)
                        (##structure-direct-instance-of?
                         _%val281810%_
                         'gxc#inference-proof::t))
                    _%val281810%_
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
                         _%val281810%_))
                      '#!void)))))
        (gxc#__inference-answer-proof-set! _%$obj281805%_ _%proof281818%_))))
  (define gxc#inference-guard::t
    (let ((__tmp282006 (list))
          (__tmp282005
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#inference-guard::t
       'inference-guard
       __tmp282006
       '(arity test)
       __tmp282005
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
    (lambda (_%arity281765%_ _%test281766%_)
      (let* ((_%arity281775%_ _%arity281765%_) (_%test281780%_ _%test281766%_))
        (##structure gxc#inference-guard::t _%arity281775%_ _%test281780%_))))
  (define gxc#make-inference-guard
    (lambda (_%arity281734%_ _%test281735%_)
      (let* ((_%arity281747%_
              (let ((_%val281744%_ _%arity281734%_))
                (if (fixnum? _%val281744%_)
                    _%val281744%_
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
                         _%val281744%_))
                      '#!void))))
             (_%test281755%_
              (let ((_%val281752%_ _%test281735%_))
                (if (procedure? _%val281752%_)
                    _%val281752%_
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
                         _%val281752%_))
                      '#!void)))))
        (gxc#__make-inference-guard _%arity281747%_ _%test281755%_))))
  (define gxc#__inference-guard-arity-set!
    (lambda (_%$obj281709%_ _%arity281710%_)
      (let* ((_%$obj281719%_ _%$obj281709%_) (_%arity281724%_ _%arity281710%_))
        (##unchecked-structure-set!
         _%$obj281719%_
         _%arity281724%_
         '1
         '#f
         '#f))))
  (define gxc#inference-guard-arity-set!
    (lambda (_%$obj281677%_ _%arity281678%_)
      (let* ((_%$obj281691%_
              (let ((_%val281688%_ _%$obj281677%_))
                (if (##structure-direct-instance-of?
                     _%val281688%_
                     'gxc#inference-guard::t)
                    _%val281688%_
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
                         _%val281688%_))
                      '#!void))))
             (_%arity281699%_
              (let ((_%val281696%_ _%arity281678%_))
                (if (fixnum? _%val281696%_)
                    _%val281696%_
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
                         _%val281696%_))
                      '#!void)))))
        (gxc#__inference-guard-arity-set! _%$obj281691%_ _%arity281699%_))))
  (define gxc#__inference-guard-test-set!
    (lambda (_%$obj281652%_ _%test281653%_)
      (let* ((_%$obj281662%_ _%$obj281652%_) (_%test281667%_ _%test281653%_))
        (##unchecked-structure-set!
         _%$obj281662%_
         _%test281667%_
         '2
         '#f
         '#f))))
  (define gxc#inference-guard-test-set!
    (lambda (_%$obj281619%_ _%test281621%_)
      (let* ((_%$obj281634%_
              (let ((_%val281631%_ _%$obj281619%_))
                (if (##structure-direct-instance-of?
                     _%val281631%_
                     'gxc#inference-guard::t)
                    _%val281631%_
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
                         _%val281631%_))
                      '#!void))))
             (_%test281642%_
              (let ((_%val281639%_ _%test281621%_))
                (if (procedure? _%val281639%_)
                    _%val281639%_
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
                         _%val281639%_))
                      '#!void)))))
        (gxc#__inference-guard-test-set! _%$obj281634%_ _%test281642%_))))
  (define gxc#integer-comparison
    (lambda (_%compare281585%_)
      (let* ((_%arity281587%_ '2)
             (_%test281600%_
              (lambda (_%operands281590%_)
                (let ((_%a281597%_ (car _%operands281590%_))
                      (_%b281598%_ (cadr _%operands281590%_)))
                  (if (exact-integer? _%a281597%_)
                      (if (exact-integer? _%b281598%_)
                          (_%compare281585%_ _%a281597%_ _%b281598%_)
                          '#f)
                      '#f))))
             (_%arity281607%_
              (let ((_%val281604%_ _%arity281587%_)) _%val281604%_))
             (_%test281615%_
              (let ((_%val281612%_ _%test281600%_)) _%val281612%_)))
        (gxc#__make-inference-guard _%arity281607%_ _%test281615%_))))
  (define gxc#integer-operations
    (let ((_%ht281579%_
           (let () (declare (not safe)) (make-hash-table-eq 'size: '4))))
      (let () (##fast-call hash-put! _%ht281579%_ '+ +))
      (let () (##fast-call hash-put! _%ht281579%_ '- -))
      (let () (##fast-call hash-put! _%ht281579%_ '* *))
      (let ((__tmp282007
             (lambda (_%x281582%_ _%y281583%_)
               (if (zero? _%y281583%_) '#f (/ _%x281582%_ _%y281583%_)))))
        (##fast-call hash-put! _%ht281579%_ '/ __tmp282007))
      _%ht281579%_))
  (define gxc#inference-integer-result
    (lambda (_%op281532%_ _%x281533%_ _%y281534%_)
      (if (exact-integer? _%x281533%_)
          (if (exact-integer? _%y281534%_)
              (let ((_%$%proc281535281569%_
                     (let* ((_%h281543%_ gxc#integer-operations)
                            (_%key281546%_ _%op281532%_)
                            (_%key281567%_
                             (let ((_%owner281559%_ _%h281543%_)
                                   (_%candidate281561%_ _%key281546%_))
                               _%candidate281561%_)))
                       (##fast-call __hash-get _%h281543%_ _%key281567%_))))
                (if _%$%proc281535281569%_
                    (let* ((_%proc281571%_ _%$%proc281535281569%_)
                           (_%$%n281572281574%_
                            (_%proc281571%_ _%x281533%_ _%y281534%_)))
                      (if _%$%n281572281574%_
                          (let ((_%n281576%_ _%$%n281572281574%_))
                            (if (exact-integer? _%n281576%_) _%n281576%_ '#f))
                          '#f))
                    '#f))
              '#f)
          '#f)))
  (define gxc#inference-guards
    (let ((_%ht281282%_
           (let () (declare (not safe)) (make-hash-table-eq 'size: '5))))
      (let ((__tmp282008 (gxc#integer-comparison <)))
        (##fast-call hash-put! _%ht281282%_ 'integer< __tmp282008))
      (let ((__tmp282009 (gxc#integer-comparison <=)))
        (##fast-call hash-put! _%ht281282%_ 'integer<= __tmp282009))
      (let ((__tmp282010
             (let* ((_%arity281285%_ '3)
                    (_%test281341%_
                     (lambda (_%args281288%_)
                       (let* ((_%$%args281294281305%_ _%args281288%_)
                              (_%$%E281296281308%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (error '"No clause matching"
                                          _%$%args281294281305%_
                                          '([lower upper greatest])))
                                 '#!void))
                              (_%$%K281297281317%_
                               (lambda (_%greatest281311%_
                                        _%upper281312%_
                                        _%lower281313%_)
                                 (if (let ()
                                       (##fast-call
                                        andmap__0
                                        exact-integer?
                                        _%args281288%_))
                                     (let ((_%digits281315%_
                                            (integer-length
                                             _%greatest281311%_)))
                                       (<= (- _%digits281315%_)
                                           _%lower281313%_
                                           _%upper281312%_
                                           _%digits281315%_))
                                     '#f))))
                         (if (pair? _%$%args281294281305%_)
                             (let ((_%$%hd281298281320%_
                                    (##car _%$%args281294281305%_))
                                   (_%$%tl281299281322%_
                                    (##cdr _%$%args281294281305%_)))
                               (let ((_%lower281325%_ _%$%hd281298281320%_))
                                 (if (pair? _%$%tl281299281322%_)
                                     (let ((_%$%hd281300281327%_
                                            (##car _%$%tl281299281322%_))
                                           (_%$%tl281301281329%_
                                            (##cdr _%$%tl281299281322%_)))
                                       (let ((_%upper281332%_
                                              _%$%hd281300281327%_))
                                         (if (pair? _%$%tl281301281329%_)
                                             (let ((_%$%hd281302281334%_
                                                    (##car _%$%tl281301281329%_))
                                                   (_%$%tl281303281336%_
                                                    (##cdr _%$%tl281301281329%_)))
                                               (let ((_%greatest281339%_
                                                      _%$%hd281302281334%_))
                                                 (if (null? _%$%tl281303281336%_)
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%K281297281317%_
                                                        _%greatest281339%_
                                                        _%upper281332%_
                                                        _%lower281325%_))
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%E281296281308%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%E281296281308%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E281296281308%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%E281296281308%_))))))
                    (_%arity281348%_
                     (let ((_%val281345%_ _%arity281285%_)) _%val281345%_))
                    (_%test281356%_
                     (let ((_%val281353%_ _%test281341%_)) _%val281353%_)))
               (gxc#__make-inference-guard _%arity281348%_ _%test281356%_))))
        (##fast-call hash-put! _%ht281282%_ 'shift-count-range __tmp282010))
      (let ((__tmp282011
             (let* ((_%arity281360%_ '3)
                    (_%test281416%_
                     (lambda (_%args281363%_)
                       (let* ((_%$%args281368281379%_ _%args281363%_)
                              (_%$%E281370281382%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (error '"No clause matching"
                                          _%$%args281368281379%_
                                          '([value count greatest])))
                                 '#!void))
                              (_%$%K281371281392%_
                               (lambda (_%greatest281385%_
                                        _%count281386%_
                                        _%value281387%_)
                                 (if (let ()
                                       (##fast-call
                                        andmap__0
                                        exact-integer?
                                        _%args281363%_))
                                     (if (>= _%count281386%_ '0)
                                         (let ((_%$e281389%_
                                                (zero? _%value281387%_)))
                                           (if _%$e281389%_
                                               _%$e281389%_
                                               (<= (+ (integer-length
                                                       _%value281387%_)
                                                      _%count281386%_)
                                                   (integer-length
                                                    _%greatest281385%_))))
                                         '#f)
                                     '#f))))
                         (if (pair? _%$%args281368281379%_)
                             (let ((_%$%hd281372281395%_
                                    (##car _%$%args281368281379%_))
                                   (_%$%tl281373281397%_
                                    (##cdr _%$%args281368281379%_)))
                               (let ((_%value281400%_ _%$%hd281372281395%_))
                                 (if (pair? _%$%tl281373281397%_)
                                     (let ((_%$%hd281374281402%_
                                            (##car _%$%tl281373281397%_))
                                           (_%$%tl281375281404%_
                                            (##cdr _%$%tl281373281397%_)))
                                       (let ((_%count281407%_
                                              _%$%hd281374281402%_))
                                         (if (pair? _%$%tl281375281404%_)
                                             (let ((_%$%hd281376281409%_
                                                    (##car _%$%tl281375281404%_))
                                                   (_%$%tl281377281411%_
                                                    (##cdr _%$%tl281375281404%_)))
                                               (let ((_%greatest281414%_
                                                      _%$%hd281376281409%_))
                                                 (if (null? _%$%tl281377281411%_)
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%K281371281392%_
                                                        _%greatest281414%_
                                                        _%count281407%_
                                                        _%value281400%_))
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%E281370281382%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%E281370281382%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E281370281382%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%E281370281382%_))))))
                    (_%arity281423%_
                     (let ((_%val281420%_ _%arity281360%_)) _%val281420%_))
                    (_%test281431%_
                     (let ((_%val281428%_ _%test281416%_)) _%val281428%_)))
               (gxc#__make-inference-guard _%arity281423%_ _%test281431%_))))
        (##fast-call hash-put! _%ht281282%_ 'left-shift-fits __tmp282011))
      (let ((__tmp282012
             (let* ((_%arity281435%_ '5)
                    (_%test281513%_
                     (lambda (_%args281438%_)
                       (let* ((_%$%args281443281458%_ _%args281438%_)
                              (_%$%E281445281461%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (error '"No clause matching"
                                          _%$%args281443281458%_
                                          '([op lo a b hi])))
                                 '#!void))
                              (_%$%K281446281475%_
                               (lambda (_%hi281464%_
                                        _%b281465%_
                                        _%a281466%_
                                        _%lo281467%_
                                        _%op281468%_)
                                 (if (exact-integer? _%lo281467%_)
                                     (if (exact-integer? _%hi281464%_)
                                         (let ((_%$%n281469281471%_
                                                (gxc#inference-integer-result
                                                 _%op281468%_
                                                 _%a281466%_
                                                 _%b281465%_)))
                                           (if _%$%n281469281471%_
                                               (let ((_%n281473%_
                                                      _%$%n281469281471%_))
                                                 (<= _%lo281467%_
                                                     _%n281473%_
                                                     _%hi281464%_))
                                               '#f))
                                         '#f)
                                     '#f))))
                         (if (pair? _%$%args281443281458%_)
                             (let ((_%$%hd281447281478%_
                                    (##car _%$%args281443281458%_))
                                   (_%$%tl281448281480%_
                                    (##cdr _%$%args281443281458%_)))
                               (let ((_%op281483%_ _%$%hd281447281478%_))
                                 (if (pair? _%$%tl281448281480%_)
                                     (let ((_%$%hd281449281485%_
                                            (##car _%$%tl281448281480%_))
                                           (_%$%tl281450281487%_
                                            (##cdr _%$%tl281448281480%_)))
                                       (let ((_%lo281490%_
                                              _%$%hd281449281485%_))
                                         (if (pair? _%$%tl281450281487%_)
                                             (let ((_%$%hd281451281492%_
                                                    (##car _%$%tl281450281487%_))
                                                   (_%$%tl281452281494%_
                                                    (##cdr _%$%tl281450281487%_)))
                                               (let ((_%a281497%_
                                                      _%$%hd281451281492%_))
                                                 (if (pair? _%$%tl281452281494%_)
                                                     (let ((_%$%hd281453281499%_
                                                            (##car _%$%tl281452281494%_))
                                                           (_%$%tl281454281501%_
                                                            (##cdr _%$%tl281452281494%_)))
                                                       (let ((_%b281504%_
                                                              _%$%hd281453281499%_))
                                                         (if (pair? _%$%tl281454281501%_)
                                                             (let ((_%$%hd281455281506%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##car _%$%tl281454281501%_))
                           (_%$%tl281456281508%_ (##cdr _%$%tl281454281501%_)))
                       (let ((_%hi281511%_ _%$%hd281455281506%_))
                         (if (null? _%$%tl281456281508%_)
                             (let ()
                               (declare (not safe))
                               (_%$%K281446281475%_
                                _%hi281511%_
                                _%b281504%_
                                _%a281497%_
                                _%lo281490%_
                                _%op281483%_))
                             (let ()
                               (declare (not safe))
                               (_%$%E281445281461%_)))))
                     (let () (declare (not safe)) (_%$%E281445281461%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%E281445281461%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%E281445281461%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E281445281461%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%E281445281461%_))))))
                    (_%arity281520%_
                     (let ((_%val281517%_ _%arity281435%_)) _%val281517%_))
                    (_%test281528%_
                     (let ((_%val281525%_ _%test281513%_)) _%val281525%_)))
               (gxc#__make-inference-guard _%arity281520%_ _%test281528%_))))
        (##fast-call
         hash-put!
         _%ht281282%_
         'integer-result-in-range
         __tmp282012))
      _%ht281282%_))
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
    (lambda (_%x281277%_)
      (if (symbol? _%x281277%_)
          (let ((_%s281279%_ (##symbol->string _%x281277%_)))
            (if (##fxpositive? (##string-length _%s281279%_))
                (##char=? (##string-ref _%s281279%_ '0) '#\?)
                '#f))
          '#f)))
  (define gxc#__inference-add-rule!
    (lambda (_%rules281061%_ _%name281062%_ _%head281063%_ _%premises281064%_)
      (let ((_%rules281073%_ _%rules281061%_))
        (letrec ((_%atom?281085%_
                  (lambda (_%x281273%_)
                    (if (list? _%x281273%_)
                        (if (pair? _%x281273%_)
                            (if (symbol? (##car _%x281273%_))
                                (if (gxc#inference-variable?
                                     (##car _%x281273%_))
                                    '#f
                                    (let ((__tmp282014
                                           (lambda (_%term281275%_)
                                             (not (pair? _%term281275%_))))
                                          (__tmp282013 (##cdr _%x281273%_)))
                                      (##fast-call
                                       andmap__0
                                       __tmp282014
                                       __tmp282013)))
                                '#f)
                            '#f)
                        '#f)))
                 (_%grounded?281086%_
                  (lambda (_%terms281265%_ _%bound281266%_)
                    (let ((__tmp282015
                           (lambda (_%v281268%_)
                             (let ((_%$e281270%_
                                    (not (gxc#inference-variable?
                                          _%v281268%_))))
                               (if _%$e281270%_
                                   _%$e281270%_
                                   (memq _%v281268%_ _%bound281266%_))))))
                      (##fast-call andmap__0 __tmp282015 _%terms281265%_))))
                 (_%bindings-valid?281087%_
                  (lambda (_%rest281185%_ _%bound281186%_)
                    (let* ((_%$%rest281187281196%_ _%rest281185%_)
                           (_%$%E281190281200%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (error '"No clause matching"
                                       _%$%rest281187281196%_
                                       '([])
                                       '([premise . tail])))
                              '#!void)))
                      (let ((_%$%K281194281262%_
                             (lambda ()
                               (let ((__tmp282016 (cdr _%head281063%_)))
                                 (declare (not safe))
                                 (_%grounded?281086%_
                                  __tmp282016
                                  _%bound281186%_))))
                            (_%$%K281191281246%_
                             (lambda (_%tail281204%_ _%premise281205%_)
                               (let ((_%guard281243%_
                                      (let* ((_%h281217%_ gxc#inference-guards)
                                             (_%key281220%_
                                              (car _%premise281205%_))
                                             (_%key281241%_
                                              (let ((_%owner281233%_
                                                     _%h281217%_)
                                                    (_%candidate281235%_
                                                     _%key281220%_))
                                                _%candidate281235%_)))
                                        (##fast-call
                                         __hash-get
                                         _%h281217%_
                                         _%key281241%_)))
                                     (_%args281244%_ (cdr _%premise281205%_)))
                                 (if _%guard281243%_
                                     (if (##fx= (length _%args281244%_)
                                                (##direct-structure-ref
                                                 _%guard281243%_
                                                 '1
                                                 gxc#inference-guard::t
                                                 '#f))
                                         (if (let ()
                                               (declare (not safe))
                                               (_%grounded?281086%_
                                                _%args281244%_
                                                _%bound281186%_))
                                             (let ()
                                               (declare (not safe))
                                               (_%bindings-valid?281087%_
                                                _%tail281204%_
                                                _%bound281186%_))
                                             '#f)
                                         '#f)
                                     (let ((__tmp282017
                                            (append _%args281244%_
                                                    _%bound281186%_)))
                                       (declare (not safe))
                                       (_%bindings-valid?281087%_
                                        _%tail281204%_
                                        __tmp282017)))))))
                        (let ((_%$%try-match281189281258%_
                               (lambda ()
                                 (if (pair? _%$%rest281187281196%_)
                                     (let ((_%$%tl281193281251%_
                                            (##cdr _%$%rest281187281196%_))
                                           (_%$%hd281192281249%_
                                            (##car _%$%rest281187281196%_)))
                                       (let ((_%premise281254%_
                                              _%$%hd281192281249%_)
                                             (_%tail281256%_
                                              _%$%tl281193281251%_))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%K281191281246%_
                                            _%tail281256%_
                                            _%premise281254%_))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E281190281200%_))))))
                          (if (null? _%$%rest281187281196%_)
                              (let ()
                                (declare (not safe))
                                (_%$%K281194281262%_))
                              (let ()
                                (declare (not safe))
                                (_%$%try-match281189281258%_)))))))))
          (if (and (symbol? _%name281062%_)
                   (let ()
                     (declare (not safe))
                     (_%atom?281085%_ _%head281063%_))
                   (if (let* ((_%h281096%_ gxc#inference-guards)
                              (_%key281099%_ (car _%head281063%_))
                              (_%key281120%_
                               (let ((_%owner281112%_ _%h281096%_)
                                     (_%candidate281114%_ _%key281099%_))
                                 _%candidate281114%_)))
                         (##fast-call __hash-get _%h281096%_ _%key281120%_))
                       '#f
                       (and (list? _%premises281064%_)
                            (let ()
                              (##fast-call
                               andmap__0
                               _%atom?281085%_
                               _%premises281064%_))
                            (let ()
                              (declare (not safe))
                              (_%bindings-valid?281087%_
                               _%premises281064%_
                               '())))))
              '#!void
              (let ()
                (declare (not safe))
                (error '"Malformed inference rule"
                       _%name281062%_
                       _%head281063%_
                       _%premises281064%_)))
          (let* ((_%h281129%_ _%rules281073%_)
                 (_%key281132%_ (car _%head281063%_))
                 (_%update281139%_
                  (lambda (_%$%g281134281136%_)
                    (cons (cons _%name281062%_
                                (cons _%head281063%_
                                      (cons _%premises281064%_ '())))
                          _%$%g281134281136%_)))
                 (_%default281142%_ '())
                 (_%key281167%_
                  (let ((_%owner281159%_ _%h281129%_)
                        (_%candidate281161%_ _%key281132%_))
                    _%candidate281161%_))
                 (_%update281183%_
                  (let ((_%owner281169%_ _%h281129%_)
                        (_%candidate281171%_ _%update281139%_))
                    _%candidate281171%_)))
            (##fast-call
             __hash-update!__case1
             _%h281129%_
             _%key281167%_
             _%update281183%_
             _%default281142%_))))))
  (define gxc#inference-add-rule!
    (lambda (_%rules281037%_ _%name281038%_ _%head281039%_ _%premises281040%_)
      (let ((_%rules281049%_
             (let ((_g281996_ _%rules281037%_))
               (if (##structure-direct-instance-of? _g281996_ 'HashTable::t)
                   _g281996_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g281996_))))))
        (gxc#__inference-add-rule!
         _%rules281049%_
         _%name281038%_
         _%head281039%_
         _%premises281040%_))))
  (define gxc#inference-match
    (lambda (_%pattern281020%_ _%actual281021%_ _%env281022%_)
      (if (null? _%pattern281020%_)
          (if (null? _%actual281021%_) _%env281022%_ '#f)
          (if (null? _%actual281021%_)
              '#f
              (let ((_%p281027%_ (car _%pattern281020%_))
                    (_%v281028%_ (car _%actual281021%_)))
                (if (gxc#inference-variable? _%p281027%_)
                    (let ((_%$e281031%_ (assq _%p281027%_ _%env281022%_)))
                      (if _%$e281031%_
                          (let ((_%binding281034%_ _%$e281031%_))
                            (if (equal? (##cdr _%binding281034%_) _%v281028%_)
                                (gxc#inference-match
                                 (cdr _%pattern281020%_)
                                 (cdr _%actual281021%_)
                                 _%env281022%_)
                                '#f))
                          (gxc#inference-match
                           (cdr _%pattern281020%_)
                           (cdr _%actual281021%_)
                           (cons (cons _%p281027%_ _%v281028%_)
                                 _%env281022%_))))
                    (if (equal? _%p281027%_ _%v281028%_)
                        (gxc#inference-match
                         (cdr _%pattern281020%_)
                         (cdr _%actual281021%_)
                         _%env281022%_)
                        '#f)))))))
  (define gxc#inference-substitute
    (lambda (_%atom281015%_ _%env281016%_)
      (map (lambda (_%x281018%_)
             (let ()
               (##fast-call
                agetq__case1
                _%x281018%_
                _%env281016%_
                _%x281018%_)))
           _%atom281015%_)))
  (define gxc#__inference-obligations
    (lambda (_%rules280944%_ _%goal280945%_)
      (let ((_%rules280954%_ _%rules280944%_))
        (let ((__tmp282019
               (lambda (_%rule280966%_)
                 (let ((_%$%env280967280969%_
                        (gxc#inference-match
                         (cadr _%rule280966%_)
                         _%goal280945%_
                         '())))
                   (if _%$%env280967280969%_
                       (let ((_%env280971%_ _%$%env280967280969%_))
                         (map (lambda (_%$%g280972280974%_)
                                (gxc#inference-substitute
                                 _%$%g280972280974%_
                                 _%env280971%_))
                              (caddr _%rule280966%_)))
                       '#f))))
              (__tmp282018
               (let* ((_%h280985%_ _%rules280954%_)
                      (_%key280988%_ (car _%goal280945%_))
                      (_%default280991%_ '())
                      (_%key281013%_
                       (let ((_%owner281005%_ _%h280985%_)
                             (_%candidate281007%_ _%key280988%_))
                         _%candidate281007%_)))
                 (##fast-call
                  __hash-ref__case1
                  _%h280985%_
                  _%key281013%_
                  _%default280991%_))))
          (##fast-call ormap__0 __tmp282019 __tmp282018)))))
  (define gxc#inference-obligations
    (lambda (_%rules280922%_ _%goal280923%_)
      (let ((_%rules280932%_
             (let ((_g281997_ _%rules280922%_))
               (if (##structure-direct-instance-of? _g281997_ 'HashTable::t)
                   _g281997_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g281997_))))))
        (gxc#__inference-obligations _%rules280932%_ _%goal280923%_))))
  (define gxc#inference-consequences__%
    (lambda (_%rules280876%_
             _%facts280877%_
             _%relation280878%_
             _%limit280879%_)
      (let* ((_%rules280881%_ _%rules280876%_)
             (_%facts280884%_ _%facts280877%_)
             (_%relation280887%_ _%relation280878%_)
             (_%goal280890%_ '#f)
             (_%budget280893%_ _%limit280879%_)
             (_%rules280897%_
              (let ((_g281998_ _%rules280881%_))
                (if (##structure-direct-instance-of? _g281998_ 'HashTable::t)
                    _g281998_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g281998_))))))
        (gxc#__inference-search
         _%rules280897%_
         _%facts280884%_
         _%relation280887%_
         _%goal280890%_
         _%budget280893%_))))
  (define gxc#inference-consequences__0
    (lambda (_%rules280911%_ _%facts280912%_ _%relation280913%_)
      (let ((_%limit280915%_
             (##unchecked-structure-ref
              (let () (declare (not safe)) (gxc#current-compile-budgets))
              '2
              '#f
              '#f)))
        (gxc#inference-consequences__%
         _%rules280911%_
         _%facts280912%_
         _%relation280913%_
         _%limit280915%_))))
  (define gxc#inference-consequences
    (lambda (_g282020_
             _g282021_
             _g282022_
             #!optional
             (_g282023_ '#!missing-argument))
      (cond ((##eq? _g282023_ '#!missing-argument)
             (gxc#inference-consequences__0 _g282020_ _g282021_ _g282022_))
            (else
             (gxc#inference-consequences__%
              _g282020_
              _g282021_
              _g282022_
              _g282023_)))))
  (define gxc#inference-query__%
    (lambda (_%rules280829%_ _%facts280830%_ _%goal280831%_ _%limit280832%_)
      (let* ((_%rules280834%_ _%rules280829%_)
             (_%facts280837%_ _%facts280830%_)
             (_%relation280840%_ (car _%goal280831%_))
             (_%goal280843%_ _%goal280831%_)
             (_%budget280846%_ _%limit280832%_)
             (_%rules280850%_
              (let ((_g281999_ _%rules280834%_))
                (if (##structure-direct-instance-of? _g281999_ 'HashTable::t)
                    _g281999_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g281999_))))))
        (gxc#__inference-search
         _%rules280850%_
         _%facts280837%_
         _%relation280840%_
         _%goal280843%_
         _%budget280846%_))))
  (define gxc#inference-query__0
    (lambda (_%rules280864%_ _%facts280865%_ _%goal280866%_)
      (let ((_%limit280868%_
             (##unchecked-structure-ref
              (let () (declare (not safe)) (gxc#current-compile-budgets))
              '2
              '#f
              '#f)))
        (gxc#inference-query__%
         _%rules280864%_
         _%facts280865%_
         _%goal280866%_
         _%limit280868%_))))
  (define gxc#inference-query
    (lambda (_g282024_
             _g282025_
             _g282026_
             #!optional
             (_g282027_ '#!missing-argument))
      (cond ((##eq? _g282027_ '#!missing-argument)
             (gxc#inference-query__0 _g282024_ _g282025_ _g282026_))
            (else
             (gxc#inference-query__%
              _g282024_
              _g282025_
              _g282026_
              _g282027_)))))
  (define gxc#__inference-search
    (lambda (_%rules280055%_
             _%facts280056%_
             _%relation280057%_
             _%goal280058%_
             _%budget280059%_)
      (let ((_%rules280068%_ _%rules280055%_))
        (letrec* ((_%limit280080%_ _%budget280059%_)
                  (_%exhausted?280083%_ '#f)
                  (_%known280084%_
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
                  (_%by-relation280085%_
                   (let () (declare (not safe)) (make-hash-table-eq)))
                  (_%by-operand280086%_
                   (let () (declare (not safe)) (make-hash-table-eq)))
                  (_%matching-facts280087%_
                   (lambda (_%pattern280754%_ _%env280755%_)
                     (let* ((_%first280757%_
                             (if (pair? (cdr _%pattern280754%_))
                                 (cadr _%pattern280754%_)
                                 '#f))
                            (_%key280759%_
                             (if (gxc#inference-variable? _%first280757%_)
                                 (let ()
                                   (##fast-call
                                    agetq__0
                                    _%first280757%_
                                    _%env280755%_))
                                 _%first280757%_)))
                       (if (symbol? _%key280759%_)
                           (let* ((_%h280771%_ _%by-operand280086%_)
                                  (_%key280774%_ _%key280759%_)
                                  (_%key280795%_
                                   (let ((_%owner280787%_ _%h280771%_)
                                         (_%candidate280789%_ _%key280774%_))
                                     _%candidate280789%_)))
                             (##fast-call
                              __hash-get
                              _%h280771%_
                              _%key280795%_))
                           (let* ((_%h280802%_ _%by-relation280085%_)
                                  (_%key280805%_ (car _%pattern280754%_))
                                  (_%key280826%_
                                   (let ((_%owner280818%_ _%h280802%_)
                                         (_%candidate280820%_ _%key280805%_))
                                     _%candidate280820%_)))
                             (##fast-call
                              __hash-get
                              _%h280802%_
                              _%key280826%_))))))
                  (_%selected280088%_ '())
                  (_%seen280089%_ '())
                  (_%changed280090%_ '())
                  (_%contrary280091%_
                   (if _%goal280058%_ (cons 'refutes _%goal280058%_) '#f))
                  (_%select!280092%_
                   (lambda (_%relation280675%_)
                     (if (or (memq _%relation280675%_ _%seen280089%_)
                             (let* ((_%h280687%_ gxc#inference-guards)
                                    (_%key280690%_ _%relation280675%_)
                                    (_%key280711%_
                                     (let ((_%owner280703%_ _%h280687%_)
                                           (_%candidate280705%_ _%key280690%_))
                                       _%candidate280705%_)))
                               (##fast-call
                                __hash-get
                                _%h280687%_
                                _%key280711%_)))
                         '#!void
                         (begin
                           (set! _%seen280089%_
                                 (cons _%relation280675%_ _%seen280089%_))
                           (for-each
                            (lambda (_%rule280713%_)
                              (set! _%selected280088%_
                                    (cons _%rule280713%_ _%selected280088%_))
                              (for-each
                               (lambda (_%atom280715%_)
                                 (let ((__tmp282028 (car _%atom280715%_)))
                                   (declare (not safe))
                                   (_%select!280092%_ __tmp282028)))
                               (caddr _%rule280713%_)))
                            (let* ((_%h280724%_ _%rules280068%_)
                                   (_%key280727%_ _%relation280675%_)
                                   (_%default280730%_ '())
                                   (_%key280752%_
                                    (let ((_%owner280744%_ _%h280724%_)
                                          (_%candidate280746%_ _%key280727%_))
                                      _%candidate280746%_)))
                              (##fast-call
                               __hash-ref__case1
                               _%h280724%_
                               _%key280752%_
                               _%default280730%_)))))))
                  (_%record!280093%_
                   (lambda (_%proof280467%_)
                     (let ((_%atom280469%_
                            (##direct-structure-ref
                             _%proof280467%_
                             '1
                             gxc#inference-proof::t
                             '#f)))
                       (if (let* ((_%h280478%_ _%known280084%_)
                                  (_%key280481%_ _%atom280469%_)
                                  (_%key280502%_
                                   (let ((_%owner280494%_ _%h280478%_)
                                         (_%candidate280496%_ _%key280481%_))
                                     _%candidate280496%_)))
                             (##fast-call
                              __hash-get
                              _%h280478%_
                              _%key280502%_))
                           '#!void
                           (begin
                             (let* ((_%h280509%_ _%known280084%_)
                                    (_%key280512%_ _%atom280469%_)
                                    (_%value280515%_ _%proof280467%_)
                                    (_%key280537%_
                                     (let ((_%owner280529%_ _%h280509%_)
                                           (_%candidate280531%_ _%key280512%_))
                                       _%candidate280531%_))
                                    (_%value280547%_
                                     (let ((_%owner280539%_ _%h280509%_)
                                           (_%candidate280541%_
                                            _%value280515%_))
                                       _%candidate280541%_)))
                               (##fast-call
                                __hash-put!
                                _%h280509%_
                                _%key280537%_
                                _%value280547%_))
                             (let* ((_%h280556%_ _%by-relation280085%_)
                                    (_%key280559%_ (car _%atom280469%_))
                                    (_%update280566%_
                                     (lambda (_%$%g280561280563%_)
                                       (cons _%proof280467%_
                                             _%$%g280561280563%_)))
                                    (_%default280569%_ '())
                                    (_%key280594%_
                                     (let ((_%owner280586%_ _%h280556%_)
                                           (_%candidate280588%_ _%key280559%_))
                                       _%candidate280588%_))
                                    (_%update280610%_
                                     (let ((_%owner280596%_ _%h280556%_)
                                           (_%candidate280598%_
                                            _%update280566%_))
                                       _%candidate280598%_)))
                               (##fast-call
                                __hash-update!__case1
                                _%h280556%_
                                _%key280594%_
                                _%update280610%_
                                _%default280569%_))
                             (if (and (pair? (cdr _%atom280469%_))
                                      (symbol? (cadr _%atom280469%_)))
                                 (let* ((_%h280619%_ _%by-operand280086%_)
                                        (_%key280622%_ (cadr _%atom280469%_))
                                        (_%update280629%_
                                         (lambda (_%$%g280624280626%_)
                                           (cons _%proof280467%_
                                                 _%$%g280624280626%_)))
                                        (_%default280632%_ '())
                                        (_%key280657%_
                                         (let ((_%owner280649%_ _%h280619%_)
                                               (_%candidate280651%_
                                                _%key280622%_))
                                           _%candidate280651%_))
                                        (_%update280673%_
                                         (let ((_%owner280659%_ _%h280619%_)
                                               (_%candidate280661%_
                                                _%update280629%_))
                                           _%candidate280661%_)))
                                   (##fast-call
                                    __hash-update!__case1
                                    _%h280619%_
                                    _%key280657%_
                                    _%update280673%_
                                    _%default280632%_))
                                 '#!void)
                             (if (memq (car _%atom280469%_) _%changed280090%_)
                                 '#!void
                                 (set! _%changed280090%_
                                       (cons (car _%atom280469%_)
                                             _%changed280090%_))))))))
                  (_%apply-rule!280094%_
                   (lambda (_%rule280316%_)
                     (let* ((_%$%rule280317280328%_ _%rule280316%_)
                            (_%$%E280319280332%_
                             (lambda ()
                               (let ()
                                 (declare (not safe))
                                 (error '"No clause matching"
                                        _%$%rule280317280328%_
                                        '([name head premises])))
                               '#!void))
                            (_%$%K280320280443%_
                             (lambda (_%premises280335%_
                                      _%head280336%_
                                      _%name280337%_)
                               (let _%join280339%_ ((_%rest280341%_
                                                     _%premises280335%_)
                                                    (_%env280342%_ '())
                                                    (_%proofs280343%_ '()))
                                 (if _%exhausted?280083%_
                                     '#!void
                                     (if (null? _%rest280341%_)
                                         (let ((_%goal280347%_
                                                (gxc#inference-substitute
                                                 _%head280336%_
                                                 _%env280342%_)))
                                           (if (let* ((_%h280362%_
                                                       _%known280084%_)
                                                      (_%key280365%_
                                                       _%goal280347%_)
                                                      (_%key280386%_
                                                       (let ((_%owner280378%_
                                                              _%h280362%_)
                                                             (_%candidate280380%_
                                                              _%key280365%_))
                                                         _%candidate280380%_)))
                                                 (##fast-call
                                                  __hash-get
                                                  _%h280362%_
                                                  _%key280386%_))
                                               '#!void
                                               (let ((__tmp282029
                                                      (##structure
                                                       gxc#inference-proof::t
                                                       _%goal280347%_
                                                       _%name280337%_
                                                       (reverse _%proofs280343%_))))
                                                 (declare (not safe))
                                                 (_%record!280093%_
                                                  __tmp282029))))
                                         (let ((_%$e280419%_
                                                (let* ((_%h280393%_
                                                        gxc#inference-guards)
                                                       (_%key280396%_
                                                        (caar _%rest280341%_))
                                                       (_%key280417%_
                                                        (let ((_%owner280409%_
                                                               _%h280393%_)
                                                              (_%candidate280411%_
                                                               _%key280396%_))
                                                          _%candidate280411%_)))
                                                  (##fast-call
                                                   __hash-get
                                                   _%h280393%_
                                                   _%key280417%_))))
                                           (if _%$e280419%_
                                               (let* ((_%guard280422%_
                                                       _%$e280419%_)
                                                      (_%premise280424%_
                                                       (gxc#inference-substitute
                                                        (car _%rest280341%_)
                                                        _%env280342%_)))
                                                 (if (let ((__tmp282031
                                                            (##direct-structure-ref
                                                             _%guard280422%_
                                                             '2
                                                             gxc#inference-guard::t
                                                             '#f))
                                                           (__tmp282030
                                                            (cdr _%premise280424%_)))
                                                       (declare (not safe))
                                                       (__tmp282031
                                                        __tmp282030))
                                                     (let ((__tmp282033
                                                            (cdr _%rest280341%_))
                                                           (__tmp282032
                                                            (cons (##structure
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           gxc#inference-proof::t
                           _%premise280424%_
                           (car _%premise280424%_)
                           '())
                          _%proofs280343%_)))
               (declare (not safe))
               (_%join280339%_ __tmp282033 _%env280342%_ __tmp282032))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '#!void))
                                               (let ((_%pattern280427%_
                                                      (car _%rest280341%_)))
                                                 (let _%scan280429%_ ((_%candidates280431%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (let ()
                                 (declare (not safe))
                                 (_%matching-facts280087%_
                                  _%pattern280427%_
                                  _%env280342%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (if (pair? _%candidates280431%_)
                                                       (if (zero? _%limit280080%_)
                                                           (set! _%exhausted?280083%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#t)
                   (let ()
                     (set! _%limit280080%_ (fx- _%limit280080%_ '1))
                     (let* ((_%proof280436%_ (##car _%candidates280431%_))
                            (_%$%extended280437280439%_
                             (gxc#inference-match
                              _%pattern280427%_
                              (##direct-structure-ref
                               _%proof280436%_
                               '1
                               gxc#inference-proof::t
                               '#f)
                              _%env280342%_)))
                       (if _%$%extended280437280439%_
                           (let ((_%extended280441%_
                                  _%$%extended280437280439%_))
                             (let ((__tmp282035 (cdr _%rest280341%_))
                                   (__tmp282034
                                    (cons _%proof280436%_ _%proofs280343%_)))
                               (declare (not safe))
                               (_%join280339%_
                                __tmp282035
                                _%extended280441%_
                                __tmp282034)))
                           '#f))
                     (let ((__tmp282036 (##cdr _%candidates280431%_)))
                       (declare (not safe))
                       (_%scan280429%_ __tmp282036))))
               '#!void)))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                       (if (pair? _%$%rule280317280328%_)
                           (let ((_%$%hd280321280446%_
                                  (##car _%$%rule280317280328%_))
                                 (_%$%tl280322280448%_
                                  (##cdr _%$%rule280317280328%_)))
                             (let ((_%name280451%_ _%$%hd280321280446%_))
                               (if (pair? _%$%tl280322280448%_)
                                   (let ((_%$%hd280323280453%_
                                          (##car _%$%tl280322280448%_))
                                         (_%$%tl280324280455%_
                                          (##cdr _%$%tl280322280448%_)))
                                     (let ((_%head280458%_
                                            _%$%hd280323280453%_))
                                       (if (pair? _%$%tl280324280455%_)
                                           (let ((_%$%hd280325280460%_
                                                  (##car _%$%tl280324280455%_))
                                                 (_%$%tl280326280462%_
                                                  (##cdr _%$%tl280324280455%_)))
                                             (let ((_%premises280465%_
                                                    _%$%hd280325280460%_))
                                               (if (null? _%$%tl280326280462%_)
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%K280320280443%_
                                                      _%premises280465%_
                                                      _%head280458%_
                                                      _%name280451%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%E280319280332%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E280319280332%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E280319280332%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E280319280332%_)))))))
          (let () (declare (not safe)) (_%select!280092%_ _%relation280057%_))
          (if _%goal280058%_
              (let () (declare (not safe)) (_%select!280092%_ 'refutes))
              '#!void)
          (for-each _%record!280093%_ _%facts280056%_)
          (let _%saturate280096%_ ((_%dirty280098%_ '#f))
            (let ((_%$e280133%_
                   (if _%goal280058%_
                       (let* ((_%h280107%_ _%known280084%_)
                              (_%key280110%_ _%goal280058%_)
                              (_%key280131%_
                               (let ((_%owner280123%_ _%h280107%_)
                                     (_%candidate280125%_ _%key280110%_))
                                 _%candidate280125%_)))
                         (##fast-call __hash-get _%h280107%_ _%key280131%_))
                       '#f)))
              (if _%$e280133%_
                  (let* ((_%status280140%_ 'proven)
                         (_%proof280143%_ _%$e280133%_)
                         (_%status280150%_
                          (let ((_%val280147%_ _%status280140%_))
                            _%val280147%_))
                         (_%proof280166%_
                          (let ((_%val280158%_ _%proof280143%_))
                            (if (or (not _%val280158%_)
                                    (##structure-direct-instance-of?
                                     _%val280158%_
                                     'gxc#inference-proof::t))
                                _%val280158%_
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
                                     _%val280158%_))
                                  '#!void)))))
                    (gxc#__make-inference-answer
                     _%status280150%_
                     _%proof280166%_))
                  (let ((_%$e280201%_
                         (if _%contrary280091%_
                             (let* ((_%h280175%_ _%known280084%_)
                                    (_%key280178%_ _%contrary280091%_)
                                    (_%key280199%_
                                     (let ((_%owner280191%_ _%h280175%_)
                                           (_%candidate280193%_ _%key280178%_))
                                       _%candidate280193%_)))
                               (##fast-call
                                __hash-get
                                _%h280175%_
                                _%key280199%_))
                             '#f)))
                    (if _%$e280201%_
                        (let* ((_%status280208%_ 'refuted)
                               (_%proof280211%_ _%$e280201%_)
                               (_%status280218%_
                                (let ((_%val280215%_ _%status280208%_))
                                  _%val280215%_))
                               (_%proof280234%_
                                (let ((_%val280226%_ _%proof280211%_))
                                  (if (or (not _%val280226%_)
                                          (##structure-direct-instance-of?
                                           _%val280226%_
                                           'gxc#inference-proof::t))
                                      _%val280226%_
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
                                           _%val280226%_))
                                        '#!void)))))
                          (gxc#__make-inference-answer
                           _%status280218%_
                           _%proof280234%_))
                        (if (or (null? _%dirty280098%_) _%exhausted?280083%_)
                            (let ()
                              (if _%exhausted?280083%_
                                  (let ((__tmp282037
                                         (if _%goal280058%_
                                             '"could not settle query for"
                                             '"partial results for")))
                                    (declare (not safe))
                                    (gxc#warn-budget-exhausted
                                     'inference
                                     _%budget280059%_
                                     '#f
                                     __tmp282037
                                     _%relation280057%_))
                                  '#!void)
                              (if _%goal280058%_
                                  (let* ((_%status280242%_ 'unknown)
                                         (_%proof280245%_ '#f)
                                         (_%status280252%_
                                          (let ((_%val280249%_
                                                 _%status280242%_))
                                            _%val280249%_))
                                         (_%proof280267%_ _%proof280245%_))
                                    (gxc#__make-inference-answer
                                     _%status280252%_
                                     _%proof280267%_))
                                  (let* ((_%h280278%_ _%by-relation280085%_)
                                         (_%key280281%_ _%relation280057%_)
                                         (_%default280284%_ '())
                                         (_%key280306%_
                                          (let ((_%owner280298%_ _%h280278%_)
                                                (_%candidate280300%_
                                                 _%key280281%_))
                                            _%candidate280300%_)))
                                    (##fast-call
                                     __hash-ref__case1
                                     _%h280278%_
                                     _%key280306%_
                                     _%default280284%_))))
                            (let ()
                              (set! _%changed280090%_ '())
                              (for-each
                               (lambda (_%rule280309%_)
                                 (if (or (not _%dirty280098%_)
                                         (let ((__tmp282039
                                                (lambda (_%atom280314%_)
                                                  (memq (car _%atom280314%_)
                                                        _%dirty280098%_)))
                                               (__tmp282038
                                                (caddr _%rule280309%_)))
                                           (##fast-call
                                            ormap__0
                                            __tmp282039
                                            __tmp282038)))
                                     (let ()
                                       (declare (not safe))
                                       (_%apply-rule!280094%_ _%rule280309%_))
                                     '#!void))
                               _%selected280088%_)
                              (let ()
                                (declare (not safe))
                                (_%saturate280096%_
                                 _%changed280090%_)))))))))))))
  (define gxc#inference-search
    (lambda (_%rules280030%_
             _%facts280031%_
             _%relation280032%_
             _%goal280033%_
             _%budget280034%_)
      (let ((_%rules280043%_
             (let ((_g282000_ _%rules280030%_))
               (if (##structure-direct-instance-of? _g282000_ 'HashTable::t)
                   _g282000_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g282000_))))))
        (gxc#__inference-search
         _%rules280043%_
         _%facts280031%_
         _%relation280032%_
         _%goal280033%_
         _%budget280034%_)))))
