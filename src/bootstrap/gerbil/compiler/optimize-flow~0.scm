(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#flow-graph::t
    (let ((__tmp304202 (list))
          (__tmp304201
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-graph::t
       'flow-graph
       __tmp304202
       '(entry blocks)
       __tmp304201
       '#f)))
  (define gxc#flow-graph?
    (let () (##fast-call __make-class-predicate gxc#flow-graph::t)))
  (define gxc#flow-graph-entry
    (let () (##fast-call __make-class-slot-accessor gxc#flow-graph::t 'entry)))
  (define gxc#flow-graph-blocks
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-graph::t 'blocks)))
  (define gxc#flow-graph-unchecked-entry-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-graph::t 'entry)))
  (define gxc#flow-graph-unchecked-blocks-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-graph::t 'blocks)))
  (define gxc#&flow-graph-entry
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-graph::t
       'entry)))
  (define gxc#&flow-graph-blocks
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-graph::t
       'blocks)))
  (define gxc#&flow-graph-unchecked-entry-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-graph::t
       'entry)))
  (define gxc#&flow-graph-unchecked-blocks-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-graph::t
       'blocks)))
  (define gxc#__make-flow-graph
    (lambda (_%entry304001%_ _%blocks304002%_)
      (let* ((_%entry304011%_ _%entry304001%_)
             (_%blocks304016%_ _%blocks304002%_))
        (##structure gxc#flow-graph::t _%entry304011%_ _%blocks304016%_))))
  (define gxc#make-flow-graph
    (lambda (_%entry303968%_ _%blocks303969%_)
      (let* ((_%entry303981%_
              (let ((_%val303978%_ _%entry303968%_))
                (if (fixnum? _%val303978%_)
                    _%val303978%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val303978%_))
                      '#!void))))
             (_%blocks303991%_
              (let ((_%val303986%_ _%blocks303969%_))
                (if (let () (##fast-call list-of?__1 true _%val303986%_))
                    _%val303986%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         'value:
                         _%val303986%_))
                      '#!void)))))
        (gxc#__make-flow-graph _%entry303981%_ _%blocks303991%_))))
  (define gxc#__flow-graph-entry-set!
    (lambda (_%$obj303943%_ _%entry303944%_)
      (let* ((_%$obj303953%_ _%$obj303943%_) (_%entry303958%_ _%entry303944%_))
        (##unchecked-structure-set!
         _%$obj303953%_
         _%entry303958%_
         '1
         '#f
         '#f))))
  (define gxc#flow-graph-entry-set!
    (lambda (_%$obj303911%_ _%entry303912%_)
      (let* ((_%$obj303925%_
              (let ((_%val303922%_ _%$obj303911%_))
                (if (##structure-direct-instance-of?
                     _%val303922%_
                     'gxc#flow-graph::t)
                    _%val303922%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-graph? val)
                         'value:
                         _%val303922%_))
                      '#!void))))
             (_%entry303933%_
              (let ((_%val303930%_ _%entry303912%_))
                (if (fixnum? _%val303930%_)
                    _%val303930%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val303930%_))
                      '#!void)))))
        (gxc#__flow-graph-entry-set! _%$obj303925%_ _%entry303933%_))))
  (define gxc#__flow-graph-blocks-set!
    (lambda (_%$obj303886%_ _%blocks303887%_)
      (let* ((_%$obj303896%_ _%$obj303886%_)
             (_%blocks303901%_ _%blocks303887%_))
        (##unchecked-structure-set!
         _%$obj303896%_
         _%blocks303901%_
         '2
         '#f
         '#f))))
  (define gxc#flow-graph-blocks-set!
    (lambda (_%$obj303851%_ _%blocks303853%_)
      (let* ((_%$obj303866%_
              (let ((_%val303863%_ _%$obj303851%_))
                (if (##structure-direct-instance-of?
                     _%val303863%_
                     'gxc#flow-graph::t)
                    _%val303863%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-graph? val)
                         'value:
                         _%val303863%_))
                      '#!void))))
             (_%blocks303876%_
              (let ((_%val303871%_ _%blocks303853%_))
                (if (let () (##fast-call list-of?__1 true _%val303871%_))
                    _%val303871%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         'value:
                         _%val303871%_))
                      '#!void)))))
        (gxc#__flow-graph-blocks-set! _%$obj303866%_ _%blocks303876%_))))
  (define gxc#flow-block::t
    (let ((__tmp304204 (list))
          (__tmp304203
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-block::t
       'flow-block
       __tmp304204
       '(id expression exit source)
       __tmp304203
       '#f)))
  (define gxc#flow-block?
    (let () (##fast-call __make-class-predicate gxc#flow-block::t)))
  (define gxc#flow-block-id
    (let () (##fast-call __make-class-slot-accessor gxc#flow-block::t 'id)))
  (define gxc#flow-block-expression
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-block::t 'expression)))
  (define gxc#flow-block-exit
    (let () (##fast-call __make-class-slot-accessor gxc#flow-block::t 'exit)))
  (define gxc#flow-block-source
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-block::t 'source)))
  (define gxc#flow-block-unchecked-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-block::t 'id)))
  (define gxc#flow-block-expression-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-block::t 'expression)))
  (define gxc#flow-block-exit-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-block::t 'exit)))
  (define gxc#flow-block-source-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-block::t 'source)))
  (define gxc#&flow-block-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-block::t
       'id)))
  (define gxc#&flow-block-expression
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-block::t
       'expression)))
  (define gxc#&flow-block-exit
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-block::t
       'exit)))
  (define gxc#&flow-block-source
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-block::t
       'source)))
  (define gxc#&flow-block-unchecked-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#flow-block::t 'id)))
  (define gxc#&flow-block-expression-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-block::t
       'expression)))
  (define gxc#&flow-block-exit-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-block::t
       'exit)))
  (define gxc#&flow-block-source-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-block::t
       'source)))
  (define gxc#__make-flow-block
    (lambda (_%id303827%_ _%expression303828%_ _%exit303829%_ _%source303830%_)
      (let ((_%id303839%_ _%id303827%_))
        (##structure
         gxc#flow-block::t
         _%id303839%_
         _%expression303828%_
         _%exit303829%_
         _%source303830%_))))
  (define gxc#make-flow-block
    (lambda (_%id303797%_ _%expression303798%_ _%exit303800%_ _%source303802%_)
      (let ((_%id303815%_
             (let ((_%val303812%_ _%id303797%_))
               (if (fixnum? _%val303812%_)
                   _%val303812%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        'gerbil/compiler/optimize-flow
                        'contract:
                        '(fixnum? val)
                        'value:
                        _%val303812%_))
                     '#!void)))))
        (gxc#__make-flow-block
         _%id303815%_
         _%expression303798%_
         _%exit303800%_
         _%source303802%_))))
  (define gxc#__flow-block-id-set!
    (lambda (_%$obj303772%_ _%id303773%_)
      (let* ((_%$obj303782%_ _%$obj303772%_) (_%id303787%_ _%id303773%_))
        (##unchecked-structure-set! _%$obj303782%_ _%id303787%_ '1 '#f '#f))))
  (define gxc#flow-block-id-set!
    (lambda (_%$obj303739%_ _%id303741%_)
      (let* ((_%$obj303754%_
              (let ((_%val303751%_ _%$obj303739%_))
                (if (##structure-direct-instance-of?
                     _%val303751%_
                     'gxc#flow-block::t)
                    _%val303751%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-block? val)
                         'value:
                         _%val303751%_))
                      '#!void))))
             (_%id303762%_
              (let ((_%val303759%_ _%id303741%_))
                (if (fixnum? _%val303759%_)
                    _%val303759%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val303759%_))
                      '#!void)))))
        (gxc#__flow-block-id-set! _%$obj303754%_ _%id303762%_))))
  (define gxc#flow-return::t
    (let ((__tmp304206 (list))
          (__tmp304205
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-return::t
       'flow-return
       __tmp304206
       '()
       __tmp304205
       '#f)))
  (define gxc#flow-return?
    (let () (##fast-call __make-class-predicate gxc#flow-return::t)))
  (define gxc#make-flow-return
    (lambda _%$args303736%_
      (##apply make-instance gxc#flow-return::t _%$args303736%_)))
  (define gxc#flow-next::t
    (let ((__tmp304208 (list))
          (__tmp304207
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-next::t
       'flow-next
       __tmp304208
       '(target)
       __tmp304207
       '#f)))
  (define gxc#flow-next?
    (let () (##fast-call __make-class-predicate gxc#flow-next::t)))
  (define gxc#flow-next-target
    (let () (##fast-call __make-class-slot-accessor gxc#flow-next::t 'target)))
  (define gxc#flow-next-unchecked-target-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-next::t 'target)))
  (define gxc#&flow-next-target
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-next::t
       'target)))
  (define gxc#&flow-next-unchecked-target-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-next::t
       'target)))
  (define gxc#__make-flow-next
    (lambda (_%target303715%_)
      (let ((_%target303724%_ _%target303715%_))
        (##structure gxc#flow-next::t _%target303724%_))))
  (define gxc#make-flow-next
    (lambda (_%target303691%_)
      (let ((_%target303703%_
             (let ((_%val303700%_ _%target303691%_))
               (if (fixnum? _%val303700%_)
                   _%val303700%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        'gerbil/compiler/optimize-flow
                        'contract:
                        '(fixnum? val)
                        'value:
                        _%val303700%_))
                     '#!void)))))
        (gxc#__make-flow-next _%target303703%_))))
  (define gxc#__flow-next-target-set!
    (lambda (_%$obj303666%_ _%target303667%_)
      (let* ((_%$obj303676%_ _%$obj303666%_)
             (_%target303681%_ _%target303667%_))
        (##unchecked-structure-set!
         _%$obj303676%_
         _%target303681%_
         '1
         '#f
         '#f))))
  (define gxc#flow-next-target-set!
    (lambda (_%$obj303633%_ _%target303635%_)
      (let* ((_%$obj303648%_
              (let ((_%val303645%_ _%$obj303633%_))
                (if (##structure-direct-instance-of?
                     _%val303645%_
                     'gxc#flow-next::t)
                    _%val303645%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-next? val)
                         'value:
                         _%val303645%_))
                      '#!void))))
             (_%target303656%_
              (let ((_%val303653%_ _%target303635%_))
                (if (fixnum? _%val303653%_)
                    _%val303653%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val303653%_))
                      '#!void)))))
        (gxc#__flow-next-target-set! _%$obj303648%_ _%target303656%_))))
  (define gxc#flow-branch::t
    (let ((__tmp304210 (list))
          (__tmp304209
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-branch::t
       'flow-branch
       __tmp304210
       '(test consequent alternate join)
       __tmp304209
       '#f)))
  (define gxc#flow-branch?
    (let () (##fast-call __make-class-predicate gxc#flow-branch::t)))
  (define gxc#flow-branch-test
    (let () (##fast-call __make-class-slot-accessor gxc#flow-branch::t 'test)))
  (define gxc#flow-branch-consequent
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-branch::t 'consequent)))
  (define gxc#flow-branch-alternate
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-branch::t 'alternate)))
  (define gxc#flow-branch-join
    (let () (##fast-call __make-class-slot-accessor gxc#flow-branch::t 'join)))
  (define gxc#flow-branch-test-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-branch::t 'test)))
  (define gxc#flow-branch-unchecked-consequent-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-branch::t 'consequent)))
  (define gxc#flow-branch-unchecked-alternate-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-branch::t 'alternate)))
  (define gxc#flow-branch-unchecked-join-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-branch::t 'join)))
  (define gxc#&flow-branch-test
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-branch::t
       'test)))
  (define gxc#&flow-branch-consequent
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-branch::t
       'consequent)))
  (define gxc#&flow-branch-alternate
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-branch::t
       'alternate)))
  (define gxc#&flow-branch-join
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-branch::t
       'join)))
  (define gxc#&flow-branch-test-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-branch::t
       'test)))
  (define gxc#&flow-branch-unchecked-consequent-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-branch::t
       'consequent)))
  (define gxc#&flow-branch-unchecked-alternate-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-branch::t
       'alternate)))
  (define gxc#&flow-branch-unchecked-join-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-branch::t
       'join)))
  (define gxc#__make-flow-branch
    (lambda (_%test303603%_
             _%consequent303604%_
             _%alternate303605%_
             _%join303606%_)
      (let* ((_%consequent303615%_ _%consequent303604%_)
             (_%alternate303620%_ _%alternate303605%_)
             (_%join303623%_ _%join303606%_))
        (##structure
         gxc#flow-branch::t
         _%test303603%_
         _%consequent303615%_
         _%alternate303620%_
         _%join303623%_))))
  (define gxc#make-flow-branch
    (lambda (_%test303558%_
             _%consequent303560%_
             _%alternate303561%_
             _%join303562%_)
      (let* ((_%consequent303574%_
              (let ((_%val303571%_ _%consequent303560%_))
                (if (fixnum? _%val303571%_)
                    _%val303571%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val303571%_))
                      '#!void))))
             (_%alternate303582%_
              (let ((_%val303579%_ _%alternate303561%_))
                (if (fixnum? _%val303579%_)
                    _%val303579%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val303579%_))
                      '#!void))))
             (_%join303593%_
              (let ((_%val303585%_ _%join303562%_))
                (if (or (not _%val303585%_) (fixnum? _%val303585%_))
                    _%val303585%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         'value:
                         _%val303585%_))
                      '#!void)))))
        (gxc#__make-flow-branch
         _%test303558%_
         _%consequent303574%_
         _%alternate303582%_
         _%join303593%_))))
  (define gxc#__flow-branch-consequent-set!
    (lambda (_%$obj303533%_ _%consequent303534%_)
      (let* ((_%$obj303543%_ _%$obj303533%_)
             (_%consequent303548%_ _%consequent303534%_))
        (##unchecked-structure-set!
         _%$obj303543%_
         _%consequent303548%_
         '2
         '#f
         '#f))))
  (define gxc#flow-branch-consequent-set!
    (lambda (_%$obj303501%_ _%consequent303502%_)
      (let* ((_%$obj303515%_
              (let ((_%val303512%_ _%$obj303501%_))
                (if (##structure-direct-instance-of?
                     _%val303512%_
                     'gxc#flow-branch::t)
                    _%val303512%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-branch? val)
                         'value:
                         _%val303512%_))
                      '#!void))))
             (_%consequent303523%_
              (let ((_%val303520%_ _%consequent303502%_))
                (if (fixnum? _%val303520%_)
                    _%val303520%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val303520%_))
                      '#!void)))))
        (gxc#__flow-branch-consequent-set!
         _%$obj303515%_
         _%consequent303523%_))))
  (define gxc#__flow-branch-alternate-set!
    (lambda (_%$obj303476%_ _%alternate303477%_)
      (let* ((_%$obj303486%_ _%$obj303476%_)
             (_%alternate303491%_ _%alternate303477%_))
        (##unchecked-structure-set!
         _%$obj303486%_
         _%alternate303491%_
         '3
         '#f
         '#f))))
  (define gxc#flow-branch-alternate-set!
    (lambda (_%$obj303444%_ _%alternate303445%_)
      (let* ((_%$obj303458%_
              (let ((_%val303455%_ _%$obj303444%_))
                (if (##structure-direct-instance-of?
                     _%val303455%_
                     'gxc#flow-branch::t)
                    _%val303455%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-branch? val)
                         'value:
                         _%val303455%_))
                      '#!void))))
             (_%alternate303466%_
              (let ((_%val303463%_ _%alternate303445%_))
                (if (fixnum? _%val303463%_)
                    _%val303463%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val303463%_))
                      '#!void)))))
        (gxc#__flow-branch-alternate-set!
         _%$obj303458%_
         _%alternate303466%_))))
  (define gxc#__flow-branch-join-set!
    (lambda (_%$obj303419%_ _%join303420%_)
      (let* ((_%$obj303429%_ _%$obj303419%_) (_%join303434%_ _%join303420%_))
        (##unchecked-structure-set!
         _%$obj303429%_
         _%join303434%_
         '4
         '#f
         '#f))))
  (define gxc#flow-branch-join-set!
    (lambda (_%$obj303381%_ _%join303383%_)
      (let* ((_%$obj303396%_
              (let ((_%val303393%_ _%$obj303381%_))
                (if (##structure-direct-instance-of?
                     _%val303393%_
                     'gxc#flow-branch::t)
                    _%val303393%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-branch? val)
                         'value:
                         _%val303393%_))
                      '#!void))))
             (_%join303409%_
              (let ((_%val303401%_ _%join303383%_))
                (if (or (not _%val303401%_) (fixnum? _%val303401%_))
                    _%val303401%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         'value:
                         _%val303401%_))
                      '#!void)))))
        (gxc#__flow-branch-join-set! _%$obj303396%_ _%join303409%_))))
  (define gxc#flow-abort::t
    (let ((__tmp304212 (list))
          (__tmp304211
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-abort::t
       'flow-abort
       __tmp304212
       '(resume)
       __tmp304211
       '#f)))
  (define gxc#flow-abort?
    (let () (##fast-call __make-class-predicate gxc#flow-abort::t)))
  (define gxc#flow-abort-resume
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-abort::t 'resume)))
  (define gxc#flow-abort-unchecked-resume-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-abort::t 'resume)))
  (define gxc#&flow-abort-resume
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-abort::t
       'resume)))
  (define gxc#&flow-abort-unchecked-resume-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-abort::t
       'resume)))
  (define gxc#__make-flow-abort
    (lambda (_%resume303360%_)
      (let ((_%resume303369%_ _%resume303360%_))
        (##structure gxc#flow-abort::t _%resume303369%_))))
  (define gxc#make-flow-abort
    (lambda (_%resume303331%_)
      (let ((_%resume303348%_
             (let ((_%val303340%_ _%resume303331%_))
               (if (or (not _%val303340%_) (fixnum? _%val303340%_))
                   _%val303340%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        'gerbil/compiler/optimize-flow
                        'contract:
                        '((lambda (val) (or (not val) (fixnum? val))) val)
                        'value:
                        _%val303340%_))
                     '#!void)))))
        (gxc#__make-flow-abort _%resume303348%_))))
  (define gxc#__flow-abort-resume-set!
    (lambda (_%$obj303306%_ _%resume303307%_)
      (let* ((_%$obj303316%_ _%$obj303306%_)
             (_%resume303321%_ _%resume303307%_))
        (##unchecked-structure-set!
         _%$obj303316%_
         _%resume303321%_
         '1
         '#f
         '#f))))
  (define gxc#flow-abort-resume-set!
    (lambda (_%$obj303268%_ _%resume303270%_)
      (let* ((_%$obj303283%_
              (let ((_%val303280%_ _%$obj303268%_))
                (if (##structure-direct-instance-of?
                     _%val303280%_
                     'gxc#flow-abort::t)
                    _%val303280%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-abort? val)
                         'value:
                         _%val303280%_))
                      '#!void))))
             (_%resume303296%_
              (let ((_%val303288%_ _%resume303270%_))
                (if (or (not _%val303288%_) (fixnum? _%val303288%_))
                    _%val303288%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         'value:
                         _%val303288%_))
                      '#!void)))))
        (gxc#__flow-abort-resume-set! _%$obj303283%_ _%resume303296%_))))
  (define gxc#lower-flow-graph
    (lambda (_%stx302719%_)
      (letrec* ((_%blocks302722%_ '())
                (_%serial302726%_ '0)
                (_%block302727%_
                 (lambda (_%expression303235%_ _%exit303236%_ _%source303237%_)
                   (let ((_%id303239%_ _%serial302726%_))
                     (set! _%serial302726%_ (+ _%serial302726%_ '1))
                     (set! _%blocks302722%_
                           (cons (let* ((_%id303241%_ _%id303239%_)
                                        (_%expression303244%_
                                         _%expression303235%_)
                                        (_%exit303247%_ _%exit303236%_)
                                        (_%source303250%_ _%source303237%_)
                                        (_%id303257%_
                                         (let ((_%val303254%_ _%id303241%_))
                                           (if (fixnum? _%val303254%_)
                                               _%val303254%_
                                               (begin
                                                 (let ()
                                                   (declare (not safe))
                                                   (raise-contract-violation-error
                                                    '"contract violation"
                                                    'context:
                                                    'gerbil/compiler/optimize-flow
                                                    'contract:
                                                    '(fixnum? val)
                                                    'value:
                                                    _%val303254%_))
                                                 '#!void)))))
                                   (gxc#__make-flow-block
                                    _%id303257%_
                                    _%expression303244%_
                                    _%exit303247%_
                                    _%source303250%_))
                                 _%blocks302722%_))
                     _%id303239%_)))
                (_%__lower302729%_
                 (lambda (_%expr302812%_ _%next302813%_)
                   (let* ((_%next302822%_ _%next302813%_)
                          (_%__stx304032304033%_ _%expr302812%_)
                          (_%$%g302837302888%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx304032304033%_)))))
                     (let ((_%__kont304034304035%_
                            (lambda (_%$%g302839303178%_ _%$%g302840303179%_)
                              (let _%loop303195%_ ((_%rest303197%_
                                                    (reverse (cons _%$%g302840303179%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ((__tmp304215
                                  (lambda (_%$%g303224303227%_
                                           _%$%g303225303229%_)
                                    (cons _%$%g303224303227%_
                                          _%$%g303225303229%_))))
                             (##fast-call
                              foldr__0
                              __tmp304215
                              '()
                              _%$%g302839303178%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%next303198%_
                                                    _%next302822%_))
                                (if (null? _%rest303197%_)
                                    _%next303198%_
                                    (let ((__tmp304214 (cdr _%rest303197%_))
                                          (__tmp304213
                                           (let* ((_%expr303200%_
                                                   (car _%rest303197%_))
                                                  (_%next303203%_
                                                   _%next303198%_)
                                                  (_%next303215%_
                                                   (let ((_%val303207%_
                                                          _%next303203%_))
                                                     (if (or (not _%val303207%_)
                                                             (fixnum? _%val303207%_))
                                                         _%val303207%_
                                                         (begin
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (raise-contract-violation-error
                                                              '"contract violation"
                                                              'context:
                                                              'gerbil/compiler/optimize-flow
                                                              'contract:
                                                              '((lambda (val)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (or (not val) (fixnum? val)))
                        val)
                      'value:
                      _%val303207%_))
                   '#!void)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (declare (not safe))
                                             (_%__lower302729%_
                                              _%expr303200%_
                                              _%next303215%_))))
                                      (declare (not safe))
                                      (_%loop303195%_
                                       __tmp304214
                                       __tmp304213))))))
                           (_%__kont304038304039%_
                            (lambda (_%$%g302856303021%_
                                     _%$%g302857303022%_
                                     _%$%g302858303023%_)
                              (let* ((_%K303063%_
                                      (let* ((_%expr303040%_
                                              _%$%g302857303022%_)
                                             (_%next303043%_ _%next302822%_)
                                             (_%next303055%_ _%next303043%_))
                                        (declare (not safe))
                                        (_%__lower302729%_
                                         _%expr303040%_
                                         _%next303055%_)))
                                     (_%E303088%_
                                      (let* ((_%expr303065%_
                                              _%$%g302856303021%_)
                                             (_%next303068%_ _%next302822%_)
                                             (_%next303080%_ _%next303068%_))
                                        (declare (not safe))
                                        (_%__lower302729%_
                                         _%expr303065%_
                                         _%next303080%_)))
                                     (__tmp304216
                                      (let* ((_%test303091%_
                                              _%$%g302858303023%_)
                                             (_%consequent303094%_ _%K303063%_)
                                             (_%alternate303097%_ _%E303088%_)
                                             (_%join303100%_ _%next302822%_)
                                             (_%consequent303107%_
                                              (let ((_%val303104%_
                                                     _%consequent303094%_))
                                                (if (fixnum? _%val303104%_)
                                                    _%val303104%_
                                                    (begin
                                                      (let ()
                                                        (declare (not safe))
                                                        (raise-contract-violation-error
                                                         '"contract violation"
                                                         'context:
                                                         'gerbil/compiler/optimize-flow
                                                         'contract:
                                                         '(fixnum? val)
                                                         'value:
                                                         _%val303104%_))
                                                      '#!void))))
                                             (_%alternate303120%_
                                              (let ((_%val303117%_
                                                     _%alternate303097%_))
                                                (if (fixnum? _%val303117%_)
                                                    _%val303117%_
                                                    (begin
                                                      (let ()
                                                        (declare (not safe))
                                                        (raise-contract-violation-error
                                                         '"contract violation"
                                                         'context:
                                                         'gerbil/compiler/optimize-flow
                                                         'contract:
                                                         '(fixnum? val)
                                                         'value:
                                                         _%val303117%_))
                                                      '#!void))))
                                             (_%join303131%_ _%join303100%_))
                                        (gxc#__make-flow-branch
                                         _%test303091%_
                                         _%consequent303107%_
                                         _%alternate303120%_
                                         _%join303131%_))))
                                (declare (not safe))
                                (_%block302727%_
                                 '#f
                                 __tmp304216
                                 _%expr302812%_))))
                           (_%__kont304040304041%_
                            (lambda (_%$%g302871302950%_)
                              (let ((__tmp304217
                                     (let* ((_%resume302965%_ _%next302822%_)
                                            (_%resume302977%_
                                             _%resume302965%_))
                                       (gxc#__make-flow-abort
                                        _%resume302977%_))))
                                (declare (not safe))
                                (_%block302727%_
                                 _%expr302812%_
                                 __tmp304217
                                 _%expr302812%_))))
                           (_%__kont304042304043%_
                            (lambda ()
                              (let ((__tmp304218
                                     (if _%next302822%_
                                         (let* ((_%target302895%_
                                                 _%next302822%_)
                                                (_%target302902%_
                                                 (let ((_%val302899%_
                                                        _%target302895%_))
                                                   _%val302899%_)))
                                           (gxc#__make-flow-next
                                            _%target302902%_))
                                         (##structure gxc#flow-return::t))))
                                (declare (not safe))
                                (_%block302727%_
                                 _%expr302812%_
                                 __tmp304218
                                 _%expr302812%_)))))
                       (let* ((_%__match304105304106%_
                               (lambda (_%$%e302872302918%_
                                        _%$%hd302873302921%_
                                        _%$%tl302874302923%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#begin-annotation
                                        _%$%hd302873302921%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl302874302923%_))
                                         (let ((_%$%e302875302926%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl302874302923%_))))
                                           (let ((_%$%tl302877302931%_
                                                  (##cdr _%$%e302875302926%_))
                                                 (_%$%hd302876302929%_
                                                  (##car _%$%e302875302926%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd302876302929%_))
                                                 (let ((_%$%e302878302934%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd302876302929%_))))
                                                   (let ((_%$%tl302880302939%_
                                                          (##cdr _%$%e302878302934%_))
                                                         (_%$%hd302879302937%_
                                                          (##car _%$%e302878302934%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#identifier?
                                                            _%$%hd302879302937%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-eq?
                                                                '@abort
                                                                _%$%hd302879302937%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-null? _%$%tl302880302939%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl302877302931%_))
                             (let ((_%$%e302881302942%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl302877302931%_))))
                               (let ((_%$%tl302883302947%_
                                      (##cdr _%$%e302881302942%_))
                                     (_%$%hd302882302945%_
                                      (##car _%$%e302881302942%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl302883302947%_))
                                     (_%__kont304040304041%_
                                      _%$%hd302882302945%_)
                                     (_%__kont304042304043%_))))
                             (_%__kont304042304043%_))
                         (_%__kont304042304043%_))
                     (_%__kont304042304043%_))
                 (_%__kont304042304043%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont304042304043%_))))
                                         (_%__kont304042304043%_))
                                     (_%__kont304042304043%_))))
                              (_%__match304075304076%_
                               (lambda (_%$%e302859302989%_
                                        _%$%hd302860302992%_
                                        _%$%tl302861302994%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#if
                                        _%$%hd302860302992%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl302861302994%_))
                                         (let ((_%$%e302862302997%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl302861302994%_))))
                                           (let ((_%$%tl302864303002%_
                                                  (##cdr _%$%e302862302997%_))
                                                 (_%$%hd302863303000%_
                                                  (##car _%$%e302862302997%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl302864303002%_))
                                                 (let ((_%$%e302865303005%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl302864303002%_))))
                                                   (let ((_%$%tl302867303010%_
                                                          (##cdr _%$%e302865303005%_))
                                                         (_%$%hd302866303008%_
                                                          (##car _%$%e302865303005%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%tl302867303010%_))
                                                         (let ((_%$%e302868303013%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%tl302867303010%_))))
                   (let ((_%$%tl302870303018%_ (##cdr _%$%e302868303013%_))
                         (_%$%hd302869303016%_ (##car _%$%e302868303013%_)))
                     (if (let ()
                           (##fast-call gx#stx-null? _%$%tl302870303018%_))
                         (_%__kont304038304039%_
                          _%$%hd302869303016%_
                          _%$%hd302866303008%_
                          _%$%hd302863303000%_)
                         (_%__kont304042304043%_))))
                 (_%__kont304042304043%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont304042304043%_))))
                                         (_%__kont304042304043%_))
                                     (_%__match304105304106%_
                                      _%$%e302859302989%_
                                      _%$%hd302860302992%_
                                      _%$%tl302861302994%_))))
                              (_%__match304067304068%_
                               (lambda (_%$%e302841303140%_
                                        _%$%hd302842303143%_
                                        _%$%tl302843303145%_
                                        _%$%e302844303148%_
                                        _%$%hd302845303151%_
                                        _%$%tl302846303153%_
                                        _%__splice304036304037%_
                                        _%$%target302847303156%_
                                        _%$%tl302849303158%_)
                                 (letrec ((_%$%loop302850303161%_
                                           (lambda (_%$%hd302848303164%_
                                                    _%$%rest302854303166%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd302848303164%_))
                                                 (let ((_%$%e302851303168%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd302848303164%_))))
                                                   (let ((_%$%lp-tl302853303173%_
                                                          (##cdr _%$%e302851303168%_))
                                                         (_%$%lp-hd302852303171%_
                                                          (##car _%$%e302851303168%_)))
                                                     (let ((__tmp304219
                                                            (cons _%$%lp-hd302852303171%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%rest302854303166%_)))
               (declare (not safe))
               (_%$%loop302850303161%_ _%$%lp-tl302853303173%_ __tmp304219))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%rest302855303176%_
                                                        (reverse _%$%rest302854303166%_)))
                                                   (_%__kont304034304035%_
                                                    _%$%rest302855303176%_
                                                    _%$%hd302845303151%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop302850303161%_
                                      _%$%target302847303156%_
                                      '()))))))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair?
                                _%__stx304032304033%_))
                             (let ((_%$%e302841303140%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%__stx304032304033%_))))
                               (let ((_%$%tl302843303145%_
                                      (##cdr _%$%e302841303140%_))
                                     (_%$%hd302842303143%_
                                      (##car _%$%e302841303140%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd302842303143%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#begin
                                            _%$%hd302842303143%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl302843303145%_))
                                             (let ((_%$%e302844303148%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl302843303145%_))))
                                               (let ((_%$%tl302846303153%_
                                                      (##cdr _%$%e302844303148%_))
                                                     (_%$%hd302845303151%_
                                                      (##car _%$%e302844303148%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair/null?
                                                        _%$%tl302846303153%_))
                                                     (let ((_%__splice304036304037%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#syntax-split-splice->vector
                                                               _%$%tl302846303153%_
                                                               '0))))
                                                       (let ((_%$%tl302849303158%_
                                                              (##vector-ref
                                                               _%__splice304036304037%_
                                                               '1))
                                                             (_%$%target302847303156%_
                                                              (##vector-ref
                                                               _%__splice304036304037%_
                                                               '0)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl302849303158%_))
                                                             (_%__match304067304068%_
                                                              _%$%e302841303140%_
                                                              _%$%hd302842303143%_
                                                              _%$%tl302843303145%_
                                                              _%$%e302844303148%_
                                                              _%$%hd302845303151%_
                                                              _%$%tl302846303153%_
                                                              _%__splice304036304037%_
                                                              _%$%target302847303156%_
                                                              _%$%tl302849303158%_)
                                                             (_%__kont304042304043%_))))
                                                     (_%__kont304042304043%_))))
                                             (_%__kont304042304043%_))
                                         (_%__match304075304076%_
                                          _%$%e302841303140%_
                                          _%$%hd302842303143%_
                                          _%$%tl302843303145%_))
                                     (_%__kont304042304043%_))))
                             (_%__kont304042304043%_)))))))
                (_%lower302730%_
                 (lambda (_%expr302782%_ _%next302783%_)
                   (let ((_%next302800%_
                          (let ((_%val302792%_ _%next302783%_))
                            (if (or (not _%val302792%_)
                                    (fixnum? _%val302792%_))
                                _%val302792%_
                                (begin
                                  (let ()
                                    (declare (not safe))
                                    (raise-contract-violation-error
                                     '"contract violation"
                                     'context:
                                     '"\"gerbil/compiler/optimize-flow.ss\"@35.21-35.25"
                                     'contract:
                                     '((lambda (val)
                                         (or (not val) (fixnum? val)))
                                       val)
                                     'value:
                                     _%val302792%_))
                                  '#!void)))))
                     (declare (not safe))
                     (_%__lower302729%_ _%expr302782%_ _%next302800%_)))))
        (let* ((_%entry302754%_
                (let* ((_%expr302732%_ _%stx302719%_)
                       (_%next302735%_ '#f)
                       (_%next302747%_ _%next302735%_))
                  (declare (not safe))
                  (_%__lower302729%_ _%expr302732%_ _%next302747%_)))
               (_%entry302756%_ _%entry302754%_)
               (_%blocks302759%_ (reverse! _%blocks302722%_))
               (_%entry302766%_
                (let ((_%val302763%_ _%entry302756%_))
                  (if (fixnum? _%val302763%_)
                      _%val302763%_
                      (begin
                        (let ()
                          (declare (not safe))
                          (raise-contract-violation-error
                           '"contract violation"
                           'context:
                           'gerbil/compiler/optimize-flow
                           'contract:
                           '(fixnum? val)
                           'value:
                           _%val302763%_))
                        '#!void))))
               (_%blocks302778%_ _%blocks302759%_))
          (gxc#__make-flow-graph _%entry302766%_ _%blocks302778%_)))))
  (define gxc#__flow-block-normal-successors
    (lambda (_%block302629%_)
      (let ((_%val302709%_
             (let* ((_%block302638%_ _%block302629%_)
                    (_%exit302650%_
                     (##unchecked-structure-ref _%block302638%_ '3 '#f '#f)))
               (if (##structure-direct-instance-of?
                    _%exit302650%_
                    'gxc#flow-next::t)
                   (let ((_%exit302656%_
                          (let ((_%val302653%_ _%exit302650%_))
                            _%val302653%_)))
                     (list (##unchecked-structure-ref
                            _%exit302656%_
                            '1
                            '#f
                            '#f)))
                   (if (##structure-direct-instance-of?
                        _%exit302650%_
                        'gxc#flow-branch::t)
                       (let ((_%exit302666%_
                              (let ((_%val302663%_ _%exit302650%_))
                                _%val302663%_)))
                         (list (##unchecked-structure-ref
                                _%exit302666%_
                                '2
                                '#f
                                '#f)
                               (##unchecked-structure-ref
                                _%exit302666%_
                                '3
                                '#f
                                '#f)))
                       (if (or (##structure-direct-instance-of?
                                _%exit302650%_
                                'gxc#flow-return::t)
                               (##structure-direct-instance-of?
                                _%exit302650%_
                                'gxc#flow-abort::t))
                           '()
                           (let* ((_%where302675%_
                                   '"\"gerbil/compiler/optimize-flow.ss\"@60.17-60.45")
                                  (_%origin302678%_
                                   'flow-block-normal-successors)
                                  (_%message302681%_ '"invalid flow exit")
                                  (_%irritants302684%_
                                   (cons _%exit302650%_ '()))
                                  (_%message302691%_
                                   (let ((_%val302688%_ _%message302681%_))
                                     _%val302688%_))
                                  (_%irritants302705%_ _%irritants302684%_))
                             (##fast-call
                              gxc#__raise-compiler-bug
                              _%where302675%_
                              _%origin302678%_
                              _%message302691%_
                              _%irritants302705%_))))))))
        (if (let () (##fast-call list-of?__1 true _%val302709%_))
            _%val302709%_
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/compiler/optimize-flow
                 'contract:
                 '((lambda (val) (and (true val) (list-of? true val))) val)
                 'value:
                 _%val302709%_))
              '#!void)))))
  (define gxc#flow-block-normal-successors
    (lambda (_%block302600%_)
      (let ((_%block302612%_
             (let ((_%val302609%_ _%block302600%_))
               (if (##structure-direct-instance-of?
                    _%val302609%_
                    'gxc#flow-block::t)
                   _%val302609%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/optimize-flow.ss\"@52.37-52.42"
                        'contract:
                        '(flow-block? val)
                        'value:
                        _%val302609%_))
                     '#!void)))))
        (gxc#__flow-block-normal-successors _%block302612%_))))
  (define gxc#__flow-graph->syntax
    (lambda (_%graph301388%_)
      (let ((_%graph301397%_ _%graph301388%_))
        (let ((_%blocks301409%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%seen301410%_
               (let () (declare (not safe)) (make-hash-table-eq))))
          (letrec ((_%__lookup301416%_
                    (lambda (_%id302507%_)
                      (let* ((_%id302516%_ _%id302507%_)
                             (_%val302597%_
                              (let ((_%$e302560%_
                                     (let* ((_%h302534%_ _%blocks301409%_)
                                            (_%key302537%_ _%id302516%_)
                                            (_%key302558%_
                                             (let ((_%owner302550%_
                                                    _%h302534%_)
                                                   (_%candidate302552%_
                                                    _%key302537%_))
                                               _%candidate302552%_)))
                                       (##fast-call
                                        __hash-get
                                        _%h302534%_
                                        _%key302558%_))))
                                (if _%$e302560%_
                                    _%$e302560%_
                                    (let* ((_%where302563%_
                                            '"\"gerbil/compiler/optimize-flow.ss\"@70.40-70.46")
                                           (_%origin302566%_ 'lookup)
                                           (_%message302569%_
                                            '"missing flow block")
                                           (_%irritants302572%_
                                            (cons _%id302516%_ '()))
                                           (_%message302579%_
                                            (let ((_%val302576%_
                                                   _%message302569%_))
                                              _%val302576%_))
                                           (_%irritants302593%_
                                            _%irritants302572%_))
                                      (##fast-call
                                       gxc#__raise-compiler-bug
                                       _%where302563%_
                                       _%origin302566%_
                                       _%message302579%_
                                       _%irritants302593%_))))))
                        (if (##structure-direct-instance-of?
                             _%val302597%_
                             'gxc#flow-block::t)
                            _%val302597%_
                            (begin
                              (let ()
                                (declare (not safe))
                                (raise-contract-violation-error
                                 '"contract violation"
                                 'context:
                                 '"\"gerbil/compiler/optimize-flow.ss\"@70.10-70.72"
                                 'contract:
                                 '(flow-block? val)
                                 'value:
                                 _%val302597%_))
                              '#!void)))))
                   (_%lookup301417%_
                    (lambda (_%id302483%_)
                      (let ((_%id302495%_
                             (let ((_%val302492%_ _%id302483%_))
                               (if (fixnum? _%val302492%_)
                                   _%val302492%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (raise-contract-violation-error
                                        '"contract violation"
                                        'context:
                                        '"\"gerbil/compiler/optimize-flow.ss\"@69.19-69.21"
                                        'contract:
                                        '(fixnum? val)
                                        'value:
                                        _%val302492%_))
                                     '#!void)))))
                        (declare (not safe))
                        (_%__lookup301416%_ _%id302495%_))))
                   (_%wrap301418%_
                    (lambda (_%form302480%_ _%source302481%_)
                      (let ()
                        (##fast-call
                         gxc#xform-wrap-source
                         _%form302480%_
                         _%source302481%_))))
                   (_%__sequence301420%_
                    (lambda (_%expression302424%_
                             _%next302425%_
                             _%stop302426%_
                             _%source302427%_)
                      (let* ((_%next302436%_ _%next302425%_)
                             (_%stop302441%_ _%stop302426%_))
                        (if (eqv? _%next302436%_ _%stop302441%_)
                            _%expression302424%_
                            (let ((__tmp304220
                                   (cons '%#begin
                                         (cons _%expression302424%_
                                               (cons (let* ((_%id302451%_
                                                             _%next302436%_)
                                                            (_%stop302454%_
                                                             _%stop302441%_)
                                                            (_%id302461%_
                                                             (let ((_%val302458%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%id302451%_))
                       (if (fixnum? _%val302458%_)
                           _%val302458%_
                           (begin
                             (let ()
                               (declare (not safe))
                               (raise-contract-violation-error
                                '"contract violation"
                                'context:
                                'gerbil/compiler/optimize-flow
                                'contract:
                                '(fixnum? val)
                                'value:
                                _%val302458%_))
                             '#!void))))
                    (_%stop302476%_ _%stop302454%_))
               (declare (not safe))
               (_%__region301423%_ _%id302461%_ _%stop302476%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '())))))
                              (##fast-call
                               gxc#xform-wrap-source
                               __tmp304220
                               _%source302427%_))))))
                   (_%sequence301421%_
                    (lambda (_%expression302381%_
                             _%next302382%_
                             _%stop302383%_
                             _%source302384%_)
                      (let* ((_%next302401%_
                              (let ((_%val302393%_ _%next302382%_))
                                (if (or (not _%val302393%_)
                                        (fixnum? _%val302393%_))
                                    _%val302393%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@72.32-72.36"
                                         'contract:
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         'value:
                                         _%val302393%_))
                                      '#!void))))
                             (_%stop302414%_
                              (let ((_%val302406%_ _%stop302383%_))
                                (if (or (not _%val302406%_)
                                        (fixnum? _%val302406%_))
                                    _%val302406%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@72.50-72.54"
                                         'contract:
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         'value:
                                         _%val302406%_))
                                      '#!void)))))
                        (declare (not safe))
                        (_%__sequence301420%_
                         _%expression302381%_
                         _%next302401%_
                         _%stop302414%_
                         _%source302384%_))))
                   (_%__region301423%_
                    (lambda (_%id301730%_ _%stop301731%_)
                      (let* ((_%id301740%_ _%id301730%_)
                             (_%stop301745%_ _%stop301731%_))
                        (if (eqv? _%id301740%_ _%stop301745%_)
                            (let* ((_%where301755%_
                                    '"\"gerbil/compiler/optimize-flow.ss\"@78.14-78.20")
                                   (_%origin301758%_ 'region)
                                   (_%message301761%_ '"empty flow region")
                                   (_%irritants301764%_
                                    (cons _%id301740%_ '()))
                                   (_%message301771%_
                                    (let ((_%val301768%_ _%message301761%_))
                                      _%val301768%_))
                                   (_%irritants301785%_ _%irritants301764%_))
                              (##fast-call
                               gxc#__raise-compiler-bug
                               _%where301755%_
                               _%origin301758%_
                               _%message301771%_
                               _%irritants301785%_))
                            '#!void)
                        (let* ((_%block301802%_
                                (let* ((_%id301789%_ _%id301740%_)
                                       (_%id301796%_
                                        (let ((_%val301793%_ _%id301789%_))
                                          _%val301793%_)))
                                  (declare (not safe))
                                  (_%__lookup301416%_ _%id301796%_)))
                               (_%block301807%_
                                (let ((_%val301804%_ _%block301802%_))
                                  _%val301804%_)))
                          (let ((_%expression301811%_
                                 (##unchecked-structure-ref
                                  _%block301807%_
                                  '2
                                  '#f
                                  '#f))
                                (_%exit301812%_
                                 (##unchecked-structure-ref
                                  _%block301807%_
                                  '3
                                  '#f
                                  '#f))
                                (_%source301813%_
                                 (##unchecked-structure-ref
                                  _%block301807%_
                                  '4
                                  '#f
                                  '#f)))
                            (if (let* ((_%h301821%_ _%seen301410%_)
                                       (_%key301824%_ _%id301740%_)
                                       (_%key301845%_
                                        (let ((_%owner301837%_ _%h301821%_)
                                              (_%candidate301839%_
                                               _%key301824%_))
                                          _%candidate301839%_)))
                                  (##fast-call
                                   __hash-get
                                   _%h301821%_
                                   _%key301845%_))
                                (let* ((_%where301847%_
                                        '"\"gerbil/compiler/optimize-flow.ss\"@82.18-82.24")
                                       (_%origin301850%_ 'region)
                                       (_%message301853%_
                                        '"cyclic or shared flow region")
                                       (_%irritants301856%_
                                        (cons _%id301740%_ '()))
                                       (_%message301863%_
                                        (let ((_%val301860%_
                                               _%message301853%_))
                                          _%val301860%_))
                                       (_%irritants301876%_
                                        _%irritants301856%_))
                                  (##fast-call
                                   gxc#__raise-compiler-bug
                                   _%where301847%_
                                   _%origin301850%_
                                   _%message301863%_
                                   _%irritants301876%_))
                                '#!void)
                            (let* ((_%h301885%_ _%seen301410%_)
                                   (_%key301888%_ _%id301740%_)
                                   (_%value301891%_ '#t)
                                   (_%key301913%_
                                    (let ((_%owner301905%_ _%h301885%_)
                                          (_%candidate301907%_ _%key301888%_))
                                      _%candidate301907%_))
                                   (_%value301923%_
                                    (let ((_%owner301915%_ _%h301885%_)
                                          (_%candidate301917%_
                                           _%value301891%_))
                                      _%candidate301917%_)))
                              (##fast-call
                               __hash-put!
                               _%h301885%_
                               _%key301913%_
                               _%value301923%_))
                            (if (##structure-direct-instance-of?
                                 _%exit301812%_
                                 'gxc#flow-branch::t)
                                (let ()
                                  (if _%expression301811%_
                                      (let* ((_%where301926%_
                                              '"\"gerbil/compiler/optimize-flow.ss\"@86.35-86.41")
                                             (_%origin301929%_ 'region)
                                             (_%message301932%_
                                              '"branch block has an expression")
                                             (_%irritants301935%_
                                              (cons _%id301740%_ '()))
                                             (_%message301942%_
                                              (let ((_%val301939%_
                                                     _%message301932%_))
                                                _%val301939%_))
                                             (_%irritants301956%_
                                              _%irritants301935%_))
                                        (##fast-call
                                         gxc#__raise-compiler-bug
                                         _%where301926%_
                                         _%origin301929%_
                                         _%message301942%_
                                         _%irritants301956%_))
                                      '#!void)
                                  (let* ((_%exit301963%_
                                          (let ((_%val301960%_ _%exit301812%_))
                                            _%val301960%_))
                                         (_%join301966%_
                                          (##unchecked-structure-ref
                                           _%exit301963%_
                                           '4
                                           '#f
                                           '#f))
                                         (_%K301997%_
                                          (let* ((_%id301969%_
                                                  (##unchecked-structure-ref
                                                   _%exit301963%_
                                                   '2
                                                   '#f
                                                   '#f))
                                                 (_%stop301972%_
                                                  _%join301966%_)
                                                 (_%id301979%_
                                                  (let ((_%val301976%_
                                                         _%id301969%_))
                                                    _%val301976%_))
                                                 (_%stop301993%_
                                                  _%stop301972%_))
                                            (declare (not safe))
                                            (_%__region301423%_
                                             _%id301979%_
                                             _%stop301993%_)))
                                         (_%E302028%_
                                          (let* ((_%id301999%_
                                                  (##unchecked-structure-ref
                                                   _%exit301963%_
                                                   '3
                                                   '#f
                                                   '#f))
                                                 (_%stop302002%_
                                                  _%join301966%_)
                                                 (_%id302009%_
                                                  (let ((_%val302006%_
                                                         _%id301999%_))
                                                    _%val302006%_))
                                                 (_%stop302024%_
                                                  _%stop302002%_))
                                            (declare (not safe))
                                            (_%__region301423%_
                                             _%id302009%_
                                             _%stop302024%_)))
                                         (_%branch302030%_
                                          (let ((__tmp304221
                                                 (cons '%#if
                                                       (cons (##unchecked-structure-ref
                                                              _%exit301963%_
                                                              '1
                                                              '#f
                                                              '#f)
                                                             (cons _%K301997%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%E302028%_ '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (##fast-call
                                             gxc#xform-wrap-source
                                             __tmp304221
                                             _%source301813%_)))
                                         (_%expression302033%_
                                          _%branch302030%_)
                                         (_%next302036%_ _%join301966%_)
                                         (_%stop302039%_ _%stop301745%_)
                                         (_%source302042%_ _%source301813%_)
                                         (_%next302054%_ _%next302036%_)
                                         (_%stop302073%_ _%stop302039%_))
                                    (declare (not safe))
                                    (_%__sequence301420%_
                                     _%expression302033%_
                                     _%next302054%_
                                     _%stop302073%_
                                     _%source302042%_)))
                                (let ()
                                  (if _%expression301811%_
                                      '#!void
                                      (let* ((_%where302078%_
                                              '"\"gerbil/compiler/optimize-flow.ss\"@94.37-94.43")
                                             (_%origin302081%_ 'region)
                                             (_%message302084%_
                                              '"flow block has no expression")
                                             (_%irritants302087%_
                                              (cons _%id301740%_ '()))
                                             (_%message302094%_
                                              (let ((_%val302091%_
                                                     _%message302084%_))
                                                _%val302091%_))
                                             (_%irritants302108%_
                                              _%irritants302087%_))
                                        (##fast-call
                                         gxc#__raise-compiler-bug
                                         _%where302078%_
                                         _%origin302081%_
                                         _%message302094%_
                                         _%irritants302108%_)))
                                  (if (##structure-direct-instance-of?
                                       _%exit301812%_
                                       'gxc#flow-return::t)
                                      (let ()
                                        (if _%stop301745%_
                                            (let* ((_%where302113%_
                                                    '"\"gerbil/compiler/optimize-flow.ss\"@97.31-97.37")
                                                   (_%origin302116%_ 'region)
                                                   (_%message302119%_
                                                    '"return before flow join")
                                                   (_%irritants302122%_
                                                    (cons _%id301740%_
                                                          (cons _%stop301745%_
                                                                '())))
                                                   (_%message302129%_
                                                    (let ((_%val302126%_
                                                           _%message302119%_))
                                                      _%val302126%_))
                                                   (_%irritants302143%_
                                                    _%irritants302122%_))
                                              (##fast-call
                                               gxc#__raise-compiler-bug
                                               _%where302113%_
                                               _%origin302116%_
                                               _%message302129%_
                                               _%irritants302143%_))
                                            '#!void)
                                        _%expression301811%_)
                                      (if (##structure-direct-instance-of?
                                           _%exit301812%_
                                           'gxc#flow-next::t)
                                          (let* ((_%exit302151%_
                                                  (let ((_%val302148%_
                                                         _%exit301812%_))
                                                    _%val302148%_))
                                                 (_%expression302155%_
                                                  _%expression301811%_)
                                                 (_%next302158%_
                                                  (##unchecked-structure-ref
                                                   _%exit302151%_
                                                   '1
                                                   '#f
                                                   '#f))
                                                 (_%stop302161%_
                                                  _%stop301745%_)
                                                 (_%source302164%_
                                                  _%source301813%_)
                                                 (_%next302176%_
                                                  _%next302158%_)
                                                 (_%stop302192%_
                                                  _%stop302161%_))
                                            (declare (not safe))
                                            (_%__sequence301420%_
                                             _%expression302155%_
                                             _%next302176%_
                                             _%stop302192%_
                                             _%source302164%_))
                                          (if (##structure-direct-instance-of?
                                               _%exit301812%_
                                               'gxc#flow-abort::t)
                                              (let ()
                                                (if (let* ((_%__stx304136304137%_
                                                            _%expression301811%_)
                                                           (_%$%g302198302216%_
                                                            (lambda ()
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#raise-syntax-error
                         '#f
                         '"Bad syntax; invalid match target"
                         _%__stx304136304137%_)))))
              (let ((_%__kont304138304139%_ (lambda () '#t))
                    (_%__kont304140304141%_ (lambda () '#f)))
                (if (let () (##fast-call gx#stx-pair? _%__stx304136304137%_))
                    (let ((_%$%e302200302228%_
                           (let ()
                             (##fast-call gx#stx-e _%__stx304136304137%_))))
                      (let ((_%$%tl302202302233%_ (##cdr _%$%e302200302228%_))
                            (_%$%hd302201302231%_ (##car _%$%e302200302228%_)))
                        (if (let ()
                              (##fast-call
                               gx#identifier?
                               _%$%hd302201302231%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-eq?
                                   '%#begin-annotation
                                   _%$%hd302201302231%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl302202302233%_))
                                    (let ((_%$%e302203302236%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl302202302233%_))))
                                      (let ((_%$%tl302205302241%_
                                             (##cdr _%$%e302203302236%_))
                                            (_%$%hd302204302239%_
                                             (##car _%$%e302203302236%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd302204302239%_))
                                            (let ((_%$%e302206302244%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd302204302239%_))))
                                              (let ((_%$%tl302208302249%_
                                                     (##cdr _%$%e302206302244%_))
                                                    (_%$%hd302207302247%_
                                                     (##car _%$%e302206302244%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd302207302247%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '@abort
                                                           _%$%hd302207302247%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl302208302249%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl302205302241%_))
                        (let ((_%$%e302209302252%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl302205302241%_))))
                          (let ((_%$%tl302211302257%_
                                 (##cdr _%$%e302209302252%_))
                                (_%$%hd302210302255%_
                                 (##car _%$%e302209302252%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl302211302257%_))
                                (_%__kont304138304139%_)
                                (_%__kont304140304141%_))))
                        (_%__kont304140304141%_))
                    (_%__kont304140304141%_))
                (_%__kont304140304141%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont304140304141%_))))
                                            (_%__kont304140304141%_))))
                                    (_%__kont304140304141%_))
                                (_%__kont304140304141%_))
                            (_%__kont304140304141%_))))
                    (_%__kont304140304141%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#!void
                                                    (let* ((_%where302265%_
                                                            '"\"gerbil/compiler/optimize-flow.ss\"@106.22-106.28")
                                                           (_%origin302268%_
                                                            'region)
                                                           (_%message302271%_
                                                            '"flow abort lacks nonreturn evidence")
                                                           (_%irritants302274%_
                                                            (cons _%id301740%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
                   (_%message302281%_
                    (let ((_%val302278%_ _%message302271%_)) _%val302278%_))
                   (_%irritants302295%_ _%irritants302274%_))
              (##fast-call
               gxc#__raise-compiler-bug
               _%where302265%_
               _%origin302268%_
               _%message302281%_
               _%irritants302295%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let* ((_%exit302302%_
                                                        (let ((_%val302299%_
                                                               _%exit301812%_))
                                                          _%val302299%_))
                                                       (_%expression302305%_
                                                        _%expression301811%_)
                                                       (_%next302308%_
                                                        (##unchecked-structure-ref
                                                         _%exit302302%_
                                                         '1
                                                         '#f
                                                         '#f))
                                                       (_%stop302311%_
                                                        _%stop301745%_)
                                                       (_%source302314%_
                                                        _%source301813%_)
                                                       (_%next302326%_
                                                        _%next302308%_)
                                                       (_%stop302342%_
                                                        _%stop302311%_))
                                                  (declare (not safe))
                                                  (_%__sequence301420%_
                                                   _%expression302305%_
                                                   _%next302326%_
                                                   _%stop302342%_
                                                   _%source302314%_)))
                                              (let* ((_%where302347%_
                                                      '"\"gerbil/compiler/optimize-flow.ss\"@109.25-109.31")
                                                     (_%origin302350%_ 'region)
                                                     (_%message302353%_
                                                      '"invalid flow exit")
                                                     (_%irritants302356%_
                                                      (cons _%exit301812%_
                                                            '()))
                                                     (_%message302363%_
                                                      (let ((_%val302360%_
                                                             _%message302353%_))
                                                        _%val302360%_))
                                                     (_%irritants302377%_
                                                      _%irritants302356%_))
                                                (##fast-call
                                                 gxc#__raise-compiler-bug
                                                 _%where302347%_
                                                 _%origin302350%_
                                                 _%message302363%_
                                                 _%irritants302377%_))))))))))))
                   (_%region301424%_
                    (lambda (_%id301694%_ _%stop301695%_)
                      (let* ((_%id301707%_
                              (let ((_%val301704%_ _%id301694%_))
                                (if (fixnum? _%val301704%_)
                                    _%val301704%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@76.19-76.21"
                                         'contract:
                                         '(fixnum? val)
                                         'value:
                                         _%val301704%_))
                                      '#!void))))
                             (_%stop301720%_
                              (let ((_%val301712%_ _%stop301695%_))
                                (if (or (not _%val301712%_)
                                        (fixnum? _%val301712%_))
                                    _%val301712%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@76.34-76.38"
                                         'contract:
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         'value:
                                         _%val301712%_))
                                      '#!void)))))
                        (declare (not safe))
                        (_%__region301423%_ _%id301707%_ _%stop301720%_)))))
            (for-each
             (lambda (_%block301426%_)
               (let* ((_%block301438%_
                       (let ((_%val301435%_ _%block301426%_))
                         (if (##structure-direct-instance-of?
                              _%val301435%_
                              'gxc#flow-block::t)
                             _%val301435%_
                             (begin
                               (let ()
                                 (declare (not safe))
                                 (raise-contract-violation-error
                                  '"contract violation"
                                  'context:
                                  '"\"gerbil/compiler/optimize-flow.ss\"@111.17-111.22"
                                  'contract:
                                  '(flow-block? val)
                                  'value:
                                  _%val301435%_))
                               '#!void))))
                      (_%id301450%_
                       (##unchecked-structure-ref _%block301438%_ '1 '#f '#f)))
                 (if (##fx< _%id301450%_ '0)
                     (let* ((_%where301454%_
                             '"\"gerbil/compiler/optimize-flow.ss\"@113.31-113.49")
                            (_%origin301457%_ 'flow-graph->syntax)
                            (_%message301460%_ '"invalid flow block id")
                            (_%irritants301463%_ (cons _%id301450%_ '()))
                            (_%message301470%_
                             (let ((_%val301467%_ _%message301460%_))
                               _%val301467%_))
                            (_%irritants301483%_ _%irritants301463%_))
                       (##fast-call
                        gxc#__raise-compiler-bug
                        _%where301454%_
                        _%origin301457%_
                        _%message301470%_
                        _%irritants301483%_))
                     '#!void)
                 (if (let* ((_%h301492%_ _%blocks301409%_)
                            (_%key301495%_ _%id301450%_)
                            (_%key301516%_
                             (let ((_%owner301508%_ _%h301492%_)
                                   (_%candidate301510%_ _%key301495%_))
                               _%candidate301510%_)))
                       (##fast-call __hash-get _%h301492%_ _%key301516%_))
                     (let* ((_%where301518%_
                             '"\"gerbil/compiler/optimize-flow.ss\"@114.43-114.61")
                            (_%origin301521%_ 'flow-graph->syntax)
                            (_%message301524%_ '"duplicate flow block")
                            (_%irritants301527%_ (cons _%id301450%_ '()))
                            (_%message301534%_
                             (let ((_%val301531%_ _%message301524%_))
                               _%val301531%_))
                            (_%irritants301547%_ _%irritants301527%_))
                       (##fast-call
                        gxc#__raise-compiler-bug
                        _%where301518%_
                        _%origin301521%_
                        _%message301534%_
                        _%irritants301547%_))
                     '#!void)
                 (let* ((_%h301556%_ _%blocks301409%_)
                        (_%key301559%_ _%id301450%_)
                        (_%value301562%_ _%block301438%_)
                        (_%key301584%_
                         (let ((_%owner301576%_ _%h301556%_)
                               (_%candidate301578%_ _%key301559%_))
                           _%candidate301578%_))
                        (_%value301594%_
                         (let ((_%owner301586%_ _%h301556%_)
                               (_%candidate301588%_ _%value301562%_))
                           _%candidate301588%_)))
                   (##fast-call
                    __hash-put!
                    _%h301556%_
                    _%key301584%_
                    _%value301594%_))))
             (##unchecked-structure-ref _%graph301397%_ '2 '#f '#f))
            (let ((_%result301624%_
                   (let* ((_%id301596%_
                           (##unchecked-structure-ref
                            _%graph301397%_
                            '1
                            '#f
                            '#f))
                          (_%stop301599%_ '#f)
                          (_%id301606%_
                           (let ((_%val301603%_ _%id301596%_)) _%val301603%_))
                          (_%stop301620%_ _%stop301599%_))
                     (declare (not safe))
                     (_%__region301423%_ _%id301606%_ _%stop301620%_))))
              (if (##fx= (let ((_%h301632%_ _%seen301410%_))
                           (##fast-call __hash-length _%h301632%_))
                         (let ((_%h301649%_ _%blocks301409%_))
                           (##fast-call __hash-length _%h301649%_)))
                  '#!void
                  (let* ((_%where301661%_
                          '"\"gerbil/compiler/optimize-flow.ss\"@119.14-119.32")
                         (_%origin301664%_ 'flow-graph->syntax)
                         (_%message301667%_ '"orphan flow blocks")
                         (_%irritants301670%_ (cons _%graph301397%_ '()))
                         (_%message301677%_
                          (let ((_%val301674%_ _%message301667%_))
                            _%val301674%_))
                         (_%irritants301690%_ _%irritants301670%_))
                    (##fast-call
                     gxc#__raise-compiler-bug
                     _%where301661%_
                     _%origin301664%_
                     _%message301677%_
                     _%irritants301690%_)))
              _%result301624%_))))))
  (define gxc#flow-graph->syntax
    (lambda (_%graph301364%_)
      (let ((_%graph301376%_
             (let ((_%val301373%_ _%graph301364%_))
               (if (##structure-direct-instance-of?
                    _%val301373%_
                    'gxc#flow-graph::t)
                   _%val301373%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/optimize-flow.ss\"@67.27-67.32"
                        'contract:
                        '(flow-graph? val)
                        'value:
                        _%val301373%_))
                     '#!void)))))
        (gxc#__flow-graph->syntax _%graph301376%_))))
  (define gxc#__verify-flow-graph
    (lambda (_%graph301329%_)
      (let ((_%graph301338%_ _%graph301329%_))
        (let* ((_%graph301350%_ _%graph301338%_)
               (_%graph301357%_
                (let ((_%val301354%_ _%graph301350%_)) _%val301354%_)))
          (gxc#__flow-graph->syntax _%graph301357%_))
        '#t)))
  (define gxc#verify-flow-graph
    (lambda (_%graph301305%_)
      (let ((_%graph301317%_
             (let ((_%val301314%_ _%graph301305%_))
               (if (##structure-direct-instance-of?
                    _%val301314%_
                    'gxc#flow-graph::t)
                   _%val301314%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/optimize-flow.ss\"@122.26-122.31"
                        'contract:
                        '(flow-graph? val)
                        'value:
                        _%val301314%_))
                     '#!void)))))
        (gxc#__verify-flow-graph _%graph301317%_))))
  (define gxc#flow-value::t
    (let ((__tmp304223 (list)) (__tmp304222 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#flow-value::t
       'flow-value
       __tmp304223
       '(id)
       __tmp304222
       '#f)))
  (define gxc#flow-value?
    (let () (##fast-call __make-class-predicate gxc#flow-value::t)))
  (define gxc#flow-value-id
    (let () (##fast-call __make-class-slot-accessor gxc#flow-value::t 'id)))
  (define gxc#flow-value-unchecked-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-value::t 'id)))
  (define gxc#&flow-value-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-value::t
       'id)))
  (define gxc#&flow-value-unchecked-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#flow-value::t 'id)))
  (define gxc#__make-flow-value
    (lambda (_%id301284%_)
      (let ((_%id301293%_ _%id301284%_))
        (##structure gxc#flow-value::t _%id301293%_))))
  (define gxc#make-flow-value
    (lambda (_%id301260%_)
      (let ((_%id301272%_
             (let ((_%val301269%_ _%id301260%_))
               (if (fixnum? _%val301269%_)
                   _%val301269%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        'gerbil/compiler/optimize-flow
                        'contract:
                        '(fixnum? val)
                        'value:
                        _%val301269%_))
                     '#!void)))))
        (gxc#__make-flow-value _%id301272%_))))
  (define gxc#__flow-value-id-set!
    (lambda (_%$obj301235%_ _%id301236%_)
      (let* ((_%$obj301245%_ _%$obj301235%_) (_%id301250%_ _%id301236%_))
        (##unchecked-structure-set! _%$obj301245%_ _%id301250%_ '1 '#f '#f))))
  (define gxc#flow-value-id-set!
    (lambda (_%$obj301202%_ _%id301204%_)
      (let* ((_%$obj301217%_
              (let ((_%val301214%_ _%$obj301202%_))
                (if (##structure-instance-of? _%val301214%_ 'gxc#flow-value::t)
                    _%val301214%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-value? val)
                         'value:
                         _%val301214%_))
                      '#!void))))
             (_%id301225%_
              (let ((_%val301222%_ _%id301204%_))
                (if (fixnum? _%val301222%_)
                    _%val301222%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val301222%_))
                      '#!void)))))
        (gxc#__flow-value-id-set! _%$obj301217%_ _%id301225%_))))
  (define gxc#flow-bundle::t
    (let ((__tmp304225 (list gxc#flow-value::t))
          (__tmp304224
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-bundle::t
       'flow-bundle
       __tmp304225
       '(block)
       __tmp304224
       '#f)))
  (define gxc#flow-bundle?
    (let () (##fast-call __make-class-predicate gxc#flow-bundle::t)))
  (define gxc#flow-bundle-block
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-bundle::t 'block)))
  (define gxc#flow-bundle-id
    (let () (##fast-call __make-class-slot-accessor gxc#flow-bundle::t 'id)))
  (define gxc#flow-bundle-unchecked-block-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-bundle::t 'block)))
  (define gxc#flow-bundle-unchecked-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-bundle::t 'id)))
  (define gxc#&flow-bundle-block
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-bundle::t
       'block)))
  (define gxc#&flow-bundle-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-bundle::t
       'id)))
  (define gxc#&flow-bundle-unchecked-block-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-bundle::t
       'block)))
  (define gxc#&flow-bundle-unchecked-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-bundle::t
       'id)))
  (define gxc#__make-flow-bundle
    (lambda (_%id301177%_ _%block301178%_)
      (let* ((_%id301187%_ _%id301177%_) (_%block301192%_ _%block301178%_))
        (##structure gxc#flow-bundle::t _%id301187%_ _%block301192%_))))
  (define gxc#make-flow-bundle
    (lambda (_%id301146%_ _%block301147%_)
      (let* ((_%id301159%_
              (let ((_%val301156%_ _%id301146%_))
                (if (fixnum? _%val301156%_)
                    _%val301156%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val301156%_))
                      '#!void))))
             (_%block301167%_
              (let ((_%val301164%_ _%block301147%_))
                (if (fixnum? _%val301164%_)
                    _%val301164%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val301164%_))
                      '#!void)))))
        (gxc#__make-flow-bundle _%id301159%_ _%block301167%_))))
  (define gxc#__flow-bundle-block-set!
    (lambda (_%$obj301121%_ _%block301122%_)
      (let* ((_%$obj301131%_ _%$obj301121%_) (_%block301136%_ _%block301122%_))
        (##unchecked-structure-set!
         _%$obj301131%_
         _%block301136%_
         '2
         '#f
         '#f))))
  (define gxc#flow-bundle-block-set!
    (lambda (_%$obj301089%_ _%block301090%_)
      (let* ((_%$obj301103%_
              (let ((_%val301100%_ _%$obj301089%_))
                (if (##structure-direct-instance-of?
                     _%val301100%_
                     'gxc#flow-bundle::t)
                    _%val301100%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-bundle? val)
                         'value:
                         _%val301100%_))
                      '#!void))))
             (_%block301111%_
              (let ((_%val301108%_ _%block301090%_))
                (if (fixnum? _%val301108%_)
                    _%val301108%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val301108%_))
                      '#!void)))))
        (gxc#__flow-bundle-block-set! _%$obj301103%_ _%block301111%_))))
  (define gxc#__flow-bundle-id-set!
    (lambda (_%$obj301064%_ _%id301065%_)
      (let* ((_%$obj301074%_ _%$obj301064%_) (_%id301079%_ _%id301065%_))
        (##unchecked-structure-set! _%$obj301074%_ _%id301079%_ '1 '#f '#f))))
  (define gxc#flow-bundle-id-set!
    (lambda (_%$obj301031%_ _%id301033%_)
      (let* ((_%$obj301046%_
              (let ((_%val301043%_ _%$obj301031%_))
                (if (##structure-direct-instance-of?
                     _%val301043%_
                     'gxc#flow-bundle::t)
                    _%val301043%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-bundle? val)
                         'value:
                         _%val301043%_))
                      '#!void))))
             (_%id301054%_
              (let ((_%val301051%_ _%id301033%_))
                (if (fixnum? _%val301051%_)
                    _%val301051%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val301051%_))
                      '#!void)))))
        (gxc#__flow-bundle-id-set! _%$obj301046%_ _%id301054%_))))
  (define gxc#flow-value-join::t
    (let ((__tmp304227 (list gxc#flow-value::t))
          (__tmp304226
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-value-join::t
       'flow-value-join
       __tmp304227
       '(branch inputs)
       __tmp304226
       '#f)))
  (define gxc#flow-value-join?
    (let () (##fast-call __make-class-predicate gxc#flow-value-join::t)))
  (define gxc#flow-value-join-branch
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-value-join::t 'branch)))
  (define gxc#flow-value-join-inputs
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-value-join::t 'inputs)))
  (define gxc#flow-value-join-id
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-value-join::t 'id)))
  (define gxc#flow-value-join-unchecked-branch-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-value-join::t 'branch)))
  (define gxc#flow-value-join-unchecked-inputs-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-value-join::t 'inputs)))
  (define gxc#flow-value-join-unchecked-id-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-value-join::t 'id)))
  (define gxc#&flow-value-join-branch
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-value-join::t
       'branch)))
  (define gxc#&flow-value-join-inputs
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-value-join::t
       'inputs)))
  (define gxc#&flow-value-join-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-value-join::t
       'id)))
  (define gxc#&flow-value-join-unchecked-branch-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-value-join::t
       'branch)))
  (define gxc#&flow-value-join-unchecked-inputs-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-value-join::t
       'inputs)))
  (define gxc#&flow-value-join-unchecked-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-value-join::t
       'id)))
  (define gxc#__make-flow-value-join
    (lambda (_%id301002%_ _%branch301003%_ _%inputs301004%_)
      (let* ((_%id301013%_ _%id301002%_)
             (_%branch301018%_ _%branch301003%_)
             (_%inputs301021%_ _%inputs301004%_))
        (##structure
         gxc#flow-value-join::t
         _%id301013%_
         _%branch301018%_
         _%inputs301021%_))))
  (define gxc#make-flow-value-join
    (lambda (_%id300962%_ _%branch300963%_ _%inputs300964%_)
      (let* ((_%id300976%_
              (let ((_%val300973%_ _%id300962%_))
                (if (fixnum? _%val300973%_)
                    _%val300973%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val300973%_))
                      '#!void))))
             (_%branch300984%_
              (let ((_%val300981%_ _%branch300963%_))
                (if (fixnum? _%val300981%_)
                    _%val300981%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val300981%_))
                      '#!void))))
             (_%inputs300992%_
              (let ((_%val300987%_ _%inputs300964%_))
                (if (let () (##fast-call list-of?__1 true _%val300987%_))
                    _%val300987%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         'value:
                         _%val300987%_))
                      '#!void)))))
        (gxc#__make-flow-value-join
         _%id300976%_
         _%branch300984%_
         _%inputs300992%_))))
  (define gxc#__flow-value-join-branch-set!
    (lambda (_%$obj300937%_ _%branch300938%_)
      (let* ((_%$obj300947%_ _%$obj300937%_)
             (_%branch300952%_ _%branch300938%_))
        (##unchecked-structure-set!
         _%$obj300947%_
         _%branch300952%_
         '2
         '#f
         '#f))))
  (define gxc#flow-value-join-branch-set!
    (lambda (_%$obj300905%_ _%branch300906%_)
      (let* ((_%$obj300919%_
              (let ((_%val300916%_ _%$obj300905%_))
                (if (##structure-direct-instance-of?
                     _%val300916%_
                     'gxc#flow-value-join::t)
                    _%val300916%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-value-join? val)
                         'value:
                         _%val300916%_))
                      '#!void))))
             (_%branch300927%_
              (let ((_%val300924%_ _%branch300906%_))
                (if (fixnum? _%val300924%_)
                    _%val300924%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val300924%_))
                      '#!void)))))
        (gxc#__flow-value-join-branch-set! _%$obj300919%_ _%branch300927%_))))
  (define gxc#__flow-value-join-inputs-set!
    (lambda (_%$obj300880%_ _%inputs300881%_)
      (let* ((_%$obj300890%_ _%$obj300880%_)
             (_%inputs300895%_ _%inputs300881%_))
        (##unchecked-structure-set!
         _%$obj300890%_
         _%inputs300895%_
         '3
         '#f
         '#f))))
  (define gxc#flow-value-join-inputs-set!
    (lambda (_%$obj300846%_ _%inputs300847%_)
      (let* ((_%$obj300860%_
              (let ((_%val300857%_ _%$obj300846%_))
                (if (##structure-direct-instance-of?
                     _%val300857%_
                     'gxc#flow-value-join::t)
                    _%val300857%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-value-join? val)
                         'value:
                         _%val300857%_))
                      '#!void))))
             (_%inputs300870%_
              (let ((_%val300865%_ _%inputs300847%_))
                (if (let () (##fast-call list-of?__1 true _%val300865%_))
                    _%val300865%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         'value:
                         _%val300865%_))
                      '#!void)))))
        (gxc#__flow-value-join-inputs-set! _%$obj300860%_ _%inputs300870%_))))
  (define gxc#__flow-value-join-id-set!
    (lambda (_%$obj300821%_ _%id300822%_)
      (let* ((_%$obj300831%_ _%$obj300821%_) (_%id300836%_ _%id300822%_))
        (##unchecked-structure-set! _%$obj300831%_ _%id300836%_ '1 '#f '#f))))
  (define gxc#flow-value-join-id-set!
    (lambda (_%$obj300788%_ _%id300790%_)
      (let* ((_%$obj300803%_
              (let ((_%val300800%_ _%$obj300788%_))
                (if (##structure-direct-instance-of?
                     _%val300800%_
                     'gxc#flow-value-join::t)
                    _%val300800%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-value-join? val)
                         'value:
                         _%val300800%_))
                      '#!void))))
             (_%id300811%_
              (let ((_%val300808%_ _%id300790%_))
                (if (fixnum? _%val300808%_)
                    _%val300808%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val300808%_))
                      '#!void)))))
        (gxc#__flow-value-join-id-set! _%$obj300803%_ _%id300811%_))))
  (define gxc#flow-value-input::t
    (let ((__tmp304229 (list))
          (__tmp304228
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-value-input::t
       'flow-value-input
       __tmp304229
       '(arm value)
       __tmp304228
       '#f)))
  (define gxc#flow-value-input?
    (let () (##fast-call __make-class-predicate gxc#flow-value-input::t)))
  (define gxc#flow-value-input-arm
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-value-input::t 'arm)))
  (define gxc#flow-value-input-value
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-value-input::t 'value)))
  (define gxc#flow-value-input-unchecked-arm-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-value-input::t 'arm)))
  (define gxc#flow-value-input-unchecked-value-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-value-input::t 'value)))
  (define gxc#&flow-value-input-arm
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-value-input::t
       'arm)))
  (define gxc#&flow-value-input-value
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-value-input::t
       'value)))
  (define gxc#&flow-value-input-unchecked-arm-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-value-input::t
       'arm)))
  (define gxc#&flow-value-input-unchecked-value-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-value-input::t
       'value)))
  (define gxc#__make-flow-value-input
    (lambda (_%arm300763%_ _%value300764%_)
      (let* ((_%arm300773%_ _%arm300763%_) (_%value300778%_ _%value300764%_))
        (##structure gxc#flow-value-input::t _%arm300773%_ _%value300778%_))))
  (define gxc#make-flow-value-input
    (lambda (_%arm300732%_ _%value300733%_)
      (let* ((_%arm300745%_
              (let ((_%val300742%_ _%arm300732%_))
                (if (fixnum? _%val300742%_)
                    _%val300742%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val300742%_))
                      '#!void))))
             (_%value300753%_
              (let ((_%val300750%_ _%value300733%_))
                (if (fixnum? _%val300750%_)
                    _%val300750%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val300750%_))
                      '#!void)))))
        (gxc#__make-flow-value-input _%arm300745%_ _%value300753%_))))
  (define gxc#__flow-value-input-arm-set!
    (lambda (_%$obj300707%_ _%arm300708%_)
      (let* ((_%$obj300717%_ _%$obj300707%_) (_%arm300722%_ _%arm300708%_))
        (##unchecked-structure-set! _%$obj300717%_ _%arm300722%_ '1 '#f '#f))))
  (define gxc#flow-value-input-arm-set!
    (lambda (_%$obj300675%_ _%arm300676%_)
      (let* ((_%$obj300689%_
              (let ((_%val300686%_ _%$obj300675%_))
                (if (##structure-direct-instance-of?
                     _%val300686%_
                     'gxc#flow-value-input::t)
                    _%val300686%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-value-input? val)
                         'value:
                         _%val300686%_))
                      '#!void))))
             (_%arm300697%_
              (let ((_%val300694%_ _%arm300676%_))
                (if (fixnum? _%val300694%_)
                    _%val300694%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val300694%_))
                      '#!void)))))
        (gxc#__flow-value-input-arm-set! _%$obj300689%_ _%arm300697%_))))
  (define gxc#__flow-value-input-value-set!
    (lambda (_%$obj300650%_ _%value300651%_)
      (let* ((_%$obj300660%_ _%$obj300650%_) (_%value300665%_ _%value300651%_))
        (##unchecked-structure-set!
         _%$obj300660%_
         _%value300665%_
         '2
         '#f
         '#f))))
  (define gxc#flow-value-input-value-set!
    (lambda (_%$obj300617%_ _%value300619%_)
      (let* ((_%$obj300632%_
              (let ((_%val300629%_ _%$obj300617%_))
                (if (##structure-direct-instance-of?
                     _%val300629%_
                     'gxc#flow-value-input::t)
                    _%val300629%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-value-input? val)
                         'value:
                         _%val300629%_))
                      '#!void))))
             (_%value300640%_
              (let ((_%val300637%_ _%value300619%_))
                (if (fixnum? _%val300637%_)
                    _%val300637%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val300637%_))
                      '#!void)))))
        (gxc#__flow-value-input-value-set! _%$obj300632%_ _%value300640%_))))
  (define gxc#flow-discard::t
    (let ((__tmp304231 (list))
          (__tmp304230
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-discard::t
       'flow-discard
       __tmp304231
       '(value target)
       __tmp304230
       '#f)))
  (define gxc#flow-discard?
    (let () (##fast-call __make-class-predicate gxc#flow-discard::t)))
  (define gxc#flow-discard-value
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-discard::t 'value)))
  (define gxc#flow-discard-target
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-discard::t 'target)))
  (define gxc#flow-discard-unchecked-value-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-discard::t 'value)))
  (define gxc#flow-discard-unchecked-target-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-discard::t 'target)))
  (define gxc#&flow-discard-value
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-discard::t
       'value)))
  (define gxc#&flow-discard-target
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-discard::t
       'target)))
  (define gxc#&flow-discard-unchecked-value-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-discard::t
       'value)))
  (define gxc#&flow-discard-unchecked-target-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-discard::t
       'target)))
  (define gxc#__make-flow-discard
    (lambda (_%value300592%_ _%target300593%_)
      (let* ((_%value300602%_ _%value300592%_)
             (_%target300607%_ _%target300593%_))
        (##structure gxc#flow-discard::t _%value300602%_ _%target300607%_))))
  (define gxc#make-flow-discard
    (lambda (_%value300561%_ _%target300562%_)
      (let* ((_%value300574%_
              (let ((_%val300571%_ _%value300561%_))
                (if (fixnum? _%val300571%_)
                    _%val300571%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val300571%_))
                      '#!void))))
             (_%target300582%_
              (let ((_%val300579%_ _%target300562%_))
                (if (fixnum? _%val300579%_)
                    _%val300579%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val300579%_))
                      '#!void)))))
        (gxc#__make-flow-discard _%value300574%_ _%target300582%_))))
  (define gxc#__flow-discard-value-set!
    (lambda (_%$obj300536%_ _%value300537%_)
      (let* ((_%$obj300546%_ _%$obj300536%_) (_%value300551%_ _%value300537%_))
        (##unchecked-structure-set!
         _%$obj300546%_
         _%value300551%_
         '1
         '#f
         '#f))))
  (define gxc#flow-discard-value-set!
    (lambda (_%$obj300504%_ _%value300505%_)
      (let* ((_%$obj300518%_
              (let ((_%val300515%_ _%$obj300504%_))
                (if (##structure-direct-instance-of?
                     _%val300515%_
                     'gxc#flow-discard::t)
                    _%val300515%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-discard? val)
                         'value:
                         _%val300515%_))
                      '#!void))))
             (_%value300526%_
              (let ((_%val300523%_ _%value300505%_))
                (if (fixnum? _%val300523%_)
                    _%val300523%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val300523%_))
                      '#!void)))))
        (gxc#__flow-discard-value-set! _%$obj300518%_ _%value300526%_))))
  (define gxc#__flow-discard-target-set!
    (lambda (_%$obj300479%_ _%target300480%_)
      (let* ((_%$obj300489%_ _%$obj300479%_)
             (_%target300494%_ _%target300480%_))
        (##unchecked-structure-set!
         _%$obj300489%_
         _%target300494%_
         '2
         '#f
         '#f))))
  (define gxc#flow-discard-target-set!
    (lambda (_%$obj300446%_ _%target300448%_)
      (let* ((_%$obj300461%_
              (let ((_%val300458%_ _%$obj300446%_))
                (if (##structure-direct-instance-of?
                     _%val300458%_
                     'gxc#flow-discard::t)
                    _%val300458%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-discard? val)
                         'value:
                         _%val300458%_))
                      '#!void))))
             (_%target300469%_
              (let ((_%val300466%_ _%target300448%_))
                (if (fixnum? _%val300466%_)
                    _%val300466%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val300466%_))
                      '#!void)))))
        (gxc#__flow-discard-target-set! _%$obj300461%_ _%target300469%_))))
  (define gxc#flow-values::t
    (let ((__tmp304233 (list))
          (__tmp304232
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-values::t
       'flow-values
       __tmp304233
       '(graph definitions discards result)
       __tmp304232
       '#f)))
  (define gxc#flow-values?
    (let () (##fast-call __make-class-predicate gxc#flow-values::t)))
  (define gxc#flow-values-graph
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-values::t 'graph)))
  (define gxc#flow-values-definitions
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#flow-values::t
       'definitions)))
  (define gxc#flow-values-discards
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-values::t 'discards)))
  (define gxc#flow-values-result
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-values::t 'result)))
  (define gxc#flow-values-unchecked-graph-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-values::t 'graph)))
  (define gxc#flow-values-unchecked-definitions-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-values::t 'definitions)))
  (define gxc#flow-values-unchecked-discards-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-values::t 'discards)))
  (define gxc#flow-values-unchecked-result-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-values::t 'result)))
  (define gxc#&flow-values-graph
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-values::t
       'graph)))
  (define gxc#&flow-values-definitions
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-values::t
       'definitions)))
  (define gxc#&flow-values-discards
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-values::t
       'discards)))
  (define gxc#&flow-values-result
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-values::t
       'result)))
  (define gxc#&flow-values-unchecked-graph-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-values::t
       'graph)))
  (define gxc#&flow-values-unchecked-definitions-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-values::t
       'definitions)))
  (define gxc#&flow-values-unchecked-discards-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-values::t
       'discards)))
  (define gxc#&flow-values-unchecked-result-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-values::t
       'result)))
  (define gxc#__make-flow-values
    (lambda (_%graph300413%_
             _%definitions300414%_
             _%discards300415%_
             _%result300416%_)
      (let* ((_%graph300425%_ _%graph300413%_)
             (_%definitions300430%_ _%definitions300414%_)
             (_%discards300433%_ _%discards300415%_)
             (_%result300436%_ _%result300416%_))
        (##structure
         gxc#flow-values::t
         _%graph300425%_
         _%definitions300430%_
         _%discards300433%_
         _%result300436%_))))
  (define gxc#make-flow-values
    (lambda (_%graph300359%_
             _%definitions300360%_
             _%discards300361%_
             _%result300362%_)
      (let* ((_%graph300374%_
              (let ((_%val300371%_ _%graph300359%_))
                (if (##structure-direct-instance-of?
                     _%val300371%_
                     'gxc#flow-graph::t)
                    _%val300371%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-graph? val)
                         'value:
                         _%val300371%_))
                      '#!void))))
             (_%definitions300384%_
              (let ((_%val300379%_ _%definitions300360%_))
                (if (let () (##fast-call list-of?__1 true _%val300379%_))
                    _%val300379%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         'value:
                         _%val300379%_))
                      '#!void))))
             (_%discards300392%_
              (let ((_%val300387%_ _%discards300361%_))
                (if (let () (##fast-call list-of?__1 true _%val300387%_))
                    _%val300387%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         'value:
                         _%val300387%_))
                      '#!void))))
             (_%result300403%_
              (let ((_%val300395%_ _%result300362%_))
                (if (or (not _%val300395%_) (fixnum? _%val300395%_))
                    _%val300395%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         'value:
                         _%val300395%_))
                      '#!void)))))
        (gxc#__make-flow-values
         _%graph300374%_
         _%definitions300384%_
         _%discards300392%_
         _%result300403%_))))
  (define gxc#__flow-values-graph-set!
    (lambda (_%$obj300334%_ _%graph300335%_)
      (let* ((_%$obj300344%_ _%$obj300334%_) (_%graph300349%_ _%graph300335%_))
        (##unchecked-structure-set!
         _%$obj300344%_
         _%graph300349%_
         '1
         '#f
         '#f))))
  (define gxc#flow-values-graph-set!
    (lambda (_%$obj300302%_ _%graph300303%_)
      (let* ((_%$obj300316%_
              (let ((_%val300313%_ _%$obj300302%_))
                (if (##structure-direct-instance-of?
                     _%val300313%_
                     'gxc#flow-values::t)
                    _%val300313%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-values? val)
                         'value:
                         _%val300313%_))
                      '#!void))))
             (_%graph300324%_
              (let ((_%val300321%_ _%graph300303%_))
                (if (##structure-direct-instance-of?
                     _%val300321%_
                     'gxc#flow-graph::t)
                    _%val300321%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-graph? val)
                         'value:
                         _%val300321%_))
                      '#!void)))))
        (gxc#__flow-values-graph-set! _%$obj300316%_ _%graph300324%_))))
  (define gxc#__flow-values-definitions-set!
    (lambda (_%$obj300277%_ _%definitions300278%_)
      (let* ((_%$obj300287%_ _%$obj300277%_)
             (_%definitions300292%_ _%definitions300278%_))
        (##unchecked-structure-set!
         _%$obj300287%_
         _%definitions300292%_
         '2
         '#f
         '#f))))
  (define gxc#flow-values-definitions-set!
    (lambda (_%$obj300243%_ _%definitions300244%_)
      (let* ((_%$obj300257%_
              (let ((_%val300254%_ _%$obj300243%_))
                (if (##structure-direct-instance-of?
                     _%val300254%_
                     'gxc#flow-values::t)
                    _%val300254%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-values? val)
                         'value:
                         _%val300254%_))
                      '#!void))))
             (_%definitions300267%_
              (let ((_%val300262%_ _%definitions300244%_))
                (if (let () (##fast-call list-of?__1 true _%val300262%_))
                    _%val300262%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         'value:
                         _%val300262%_))
                      '#!void)))))
        (gxc#__flow-values-definitions-set!
         _%$obj300257%_
         _%definitions300267%_))))
  (define gxc#__flow-values-discards-set!
    (lambda (_%$obj300218%_ _%discards300219%_)
      (let* ((_%$obj300228%_ _%$obj300218%_)
             (_%discards300233%_ _%discards300219%_))
        (##unchecked-structure-set!
         _%$obj300228%_
         _%discards300233%_
         '3
         '#f
         '#f))))
  (define gxc#flow-values-discards-set!
    (lambda (_%$obj300184%_ _%discards300185%_)
      (let* ((_%$obj300198%_
              (let ((_%val300195%_ _%$obj300184%_))
                (if (##structure-direct-instance-of?
                     _%val300195%_
                     'gxc#flow-values::t)
                    _%val300195%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-values? val)
                         'value:
                         _%val300195%_))
                      '#!void))))
             (_%discards300208%_
              (let ((_%val300203%_ _%discards300185%_))
                (if (let () (##fast-call list-of?__1 true _%val300203%_))
                    _%val300203%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         'value:
                         _%val300203%_))
                      '#!void)))))
        (gxc#__flow-values-discards-set! _%$obj300198%_ _%discards300208%_))))
  (define gxc#__flow-values-result-set!
    (lambda (_%$obj300159%_ _%result300160%_)
      (let* ((_%$obj300169%_ _%$obj300159%_)
             (_%result300174%_ _%result300160%_))
        (##unchecked-structure-set!
         _%$obj300169%_
         _%result300174%_
         '4
         '#f
         '#f))))
  (define gxc#flow-values-result-set!
    (lambda (_%$obj300121%_ _%result300123%_)
      (let* ((_%$obj300136%_
              (let ((_%val300133%_ _%$obj300121%_))
                (if (##structure-direct-instance-of?
                     _%val300133%_
                     'gxc#flow-values::t)
                    _%val300133%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-values? val)
                         'value:
                         _%val300133%_))
                      '#!void))))
             (_%result300149%_
              (let ((_%val300141%_ _%result300123%_))
                (if (or (not _%val300141%_) (fixnum? _%val300141%_))
                    _%val300141%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         'value:
                         _%val300141%_))
                      '#!void)))))
        (gxc#__flow-values-result-set! _%$obj300136%_ _%result300149%_))))
  (define gxc#__fold-flow-values
    (lambda (_%graph299348%_
             _%produce299349%_
             _%merge299350%_
             _%discard299351%_)
      (let* ((_%graph299360%_ _%graph299348%_)
             (_%produce299365%_ _%produce299349%_)
             (_%merge299368%_ _%merge299350%_)
             (_%discard299371%_ _%discard299351%_))
        (let* ((_%graph299381%_ _%graph299360%_)
               (_%graph299388%_
                (let ((_%val299385%_ _%graph299381%_)) _%val299385%_)))
          (gxc#__verify-flow-graph _%graph299388%_))
        (let ((_%blocks299395%_
               (let () (declare (not safe)) (make-hash-table-eq))))
          (letrec ((_%__lookup299400%_
                    (lambda (_%id300012%_)
                      (let* ((_%id300021%_ _%id300012%_)
                             (_%val300102%_
                              (let ((_%$e300065%_
                                     (let* ((_%h300039%_ _%blocks299395%_)
                                            (_%key300042%_ _%id300021%_)
                                            (_%key300063%_
                                             (let ((_%owner300055%_
                                                    _%h300039%_)
                                                   (_%candidate300057%_
                                                    _%key300042%_))
                                               _%candidate300057%_)))
                                       (##fast-call
                                        __hash-get
                                        _%h300039%_
                                        _%key300063%_))))
                                (if _%$e300065%_
                                    _%$e300065%_
                                    (let* ((_%where300068%_
                                            '"\"gerbil/compiler/optimize-flow.ss\"@149.40-149.46")
                                           (_%origin300071%_ 'lookup)
                                           (_%message300074%_
                                            '"missing value-flow block")
                                           (_%irritants300077%_
                                            (cons _%id300021%_ '()))
                                           (_%message300084%_
                                            (let ((_%val300081%_
                                                   _%message300074%_))
                                              _%val300081%_))
                                           (_%irritants300098%_
                                            _%irritants300077%_))
                                      (##fast-call
                                       gxc#__raise-compiler-bug
                                       _%where300068%_
                                       _%origin300071%_
                                       _%message300084%_
                                       _%irritants300098%_))))))
                        (if (##structure-direct-instance-of?
                             _%val300102%_
                             'gxc#flow-block::t)
                            _%val300102%_
                            (begin
                              (let ()
                                (declare (not safe))
                                (raise-contract-violation-error
                                 '"contract violation"
                                 'context:
                                 '"\"gerbil/compiler/optimize-flow.ss\"@149.10-149.78"
                                 'contract:
                                 '(flow-block? val)
                                 'value:
                                 _%val300102%_))
                              '#!void)))))
                   (_%lookup299401%_
                    (lambda (_%id299988%_)
                      (let ((_%id300000%_
                             (let ((_%val299997%_ _%id299988%_))
                               (if (fixnum? _%val299997%_)
                                   _%val299997%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (raise-contract-violation-error
                                        '"contract violation"
                                        'context:
                                        '"\"gerbil/compiler/optimize-flow.ss\"@148.19-148.21"
                                        'contract:
                                        '(fixnum? val)
                                        'value:
                                        _%val299997%_))
                                     '#!void)))))
                        (declare (not safe))
                        (_%__lookup299400%_ _%id300000%_))))
                   (_%__finish299403%_
                    (lambda (_%value299883%_ _%next299884%_ _%stop299885%_)
                      (let* ((_%value299894%_ _%value299883%_)
                             (_%next299899%_ _%next299884%_)
                             (_%stop299902%_ _%stop299885%_))
                        (if _%value299894%_
                            (if (eqv? _%next299899%_ _%stop299902%_)
                                _%value299894%_
                                (let ((_%next299957%_
                                       (let ((_%val299954%_
                                              (let ((_%$e299915%_
                                                     _%next299899%_))
                                                (if _%$e299915%_
                                                    _%$e299915%_
                                                    (let* ((_%where299918%_
                                                            '"\"gerbil/compiler/optimize-flow.ss\"@155.37-155.43")
                                                           (_%origin299921%_
                                                            'finish)
                                                           (_%message299924%_
                                                            '"missing value continuation")
                                                           (_%irritants299927%_
                                                            (cons _%value299894%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%stop299902%_ '())))
                   (_%message299934%_
                    (let ((_%val299931%_ _%message299924%_)) _%val299931%_))
                   (_%irritants299950%_ _%irritants299927%_))
              (##fast-call
               gxc#__raise-compiler-bug
               _%where299918%_
               _%origin299921%_
               _%message299934%_
               _%irritants299950%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         _%val299954%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%discard299371%_
                                     _%value299894%_
                                     _%next299957%_))
                                  (let* ((_%id299960%_ _%next299957%_)
                                         (_%stop299963%_ _%stop299902%_)
                                         (_%id299970%_
                                          (let ((_%val299967%_ _%id299960%_))
                                            _%val299967%_))
                                         (_%stop299984%_ _%stop299963%_))
                                    (declare (not safe))
                                    (_%__walk299406%_
                                     _%id299970%_
                                     _%stop299984%_))))
                            '#f))))
                   (_%finish299404%_
                    (lambda (_%value299830%_ _%next299831%_ _%stop299832%_)
                      (let* ((_%value299849%_
                              (let ((_%val299841%_ _%value299830%_))
                                (if (or (not _%val299841%_)
                                        (fixnum? _%val299841%_))
                                    _%val299841%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@150.19-150.24"
                                         'contract:
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         'value:
                                         _%val299841%_))
                                      '#!void))))
                             (_%next299862%_
                              (let ((_%val299854%_ _%next299831%_))
                                (if (or (not _%val299854%_)
                                        (fixnum? _%val299854%_))
                                    _%val299854%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@150.38-150.42"
                                         'contract:
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         'value:
                                         _%val299854%_))
                                      '#!void))))
                             (_%stop299873%_
                              (let ((_%val299865%_ _%stop299832%_))
                                (if (or (not _%val299865%_)
                                        (fixnum? _%val299865%_))
                                    _%val299865%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@150.56-150.60"
                                         'contract:
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         'value:
                                         _%val299865%_))
                                      '#!void)))))
                        (declare (not safe))
                        (_%__finish299403%_
                         _%value299849%_
                         _%next299862%_
                         _%stop299873%_))))
                   (_%__walk299406%_
                    (lambda (_%id299551%_ _%stop299552%_)
                      (let* ((_%id299561%_ _%id299551%_)
                             (_%stop299566%_ _%stop299552%_)
                             (_%block299590%_
                              (let* ((_%id299576%_ _%id299561%_)
                                     (_%id299583%_
                                      (let ((_%val299580%_ _%id299576%_))
                                        _%val299580%_)))
                                (declare (not safe))
                                (_%__lookup299400%_ _%id299583%_)))
                             (_%block299595%_
                              (let ((_%val299592%_ _%block299590%_))
                                _%val299592%_))
                             (_%exit299599%_
                              (##unchecked-structure-ref
                               _%block299595%_
                               '3
                               '#f
                               '#f)))
                        (if (##structure-direct-instance-of?
                             _%exit299599%_
                             'gxc#flow-abort::t)
                            '#f
                            (if (##structure-direct-instance-of?
                                 _%exit299599%_
                                 'gxc#flow-branch::t)
                                (let* ((_%exit299606%_
                                        (let ((_%val299603%_ _%exit299599%_))
                                          _%val299603%_))
                                       (_%K299639%_
                                        (let* ((_%id299611%_
                                                (##unchecked-structure-ref
                                                 _%exit299606%_
                                                 '2
                                                 '#f
                                                 '#f))
                                               (_%stop299614%_
                                                (##unchecked-structure-ref
                                                 _%exit299606%_
                                                 '4
                                                 '#f
                                                 '#f))
                                               (_%id299621%_
                                                (let ((_%val299618%_
                                                       _%id299611%_))
                                                  _%val299618%_))
                                               (_%stop299635%_ _%stop299614%_))
                                          (declare (not safe))
                                          (_%__walk299406%_
                                           _%id299621%_
                                           _%stop299635%_)))
                                       (_%E299670%_
                                        (let* ((_%id299641%_
                                                (##unchecked-structure-ref
                                                 _%exit299606%_
                                                 '3
                                                 '#f
                                                 '#f))
                                               (_%stop299644%_
                                                (##unchecked-structure-ref
                                                 _%exit299606%_
                                                 '4
                                                 '#f
                                                 '#f))
                                               (_%id299651%_
                                                (let ((_%val299648%_
                                                       _%id299641%_))
                                                  _%val299648%_))
                                               (_%stop299666%_ _%stop299644%_))
                                          (declare (not safe))
                                          (_%__walk299406%_
                                           _%id299651%_
                                           _%stop299666%_)))
                                       (_%value299678%_
                                        (if (or _%K299639%_ _%E299670%_)
                                            (let ((_%val299675%_
                                                   (let ((__tmp304236
                                                          (##unchecked-structure-ref
                                                           _%block299595%_
                                                           '1
                                                           '#f
                                                           '#f))
                                                         (__tmp304235
                                                          (##unchecked-structure-ref
                                                           _%exit299606%_
                                                           '2
                                                           '#f
                                                           '#f))
                                                         (__tmp304234
                                                          (##unchecked-structure-ref
                                                           _%exit299606%_
                                                           '3
                                                           '#f
                                                           '#f)))
                                                     (declare (not safe))
                                                     (_%merge299368%_
                                                      __tmp304236
                                                      __tmp304235
                                                      _%K299639%_
                                                      __tmp304234
                                                      _%E299670%_))))
                                              (if (fixnum? _%val299675%_)
                                                  _%val299675%_
                                                  (begin
                                                    (let ()
                                                      (declare (not safe))
                                                      (raise-contract-violation-error
                                                       '"contract violation"
                                                       'context:
                                                       '"\"gerbil/compiler/optimize-flow.ss\"@168.37-168.88"
                                                       'contract:
                                                       '(fixnum? val)
                                                       'value:
                                                       _%val299675%_))
                                                    '#!void)))
                                            '#f))
                                       (_%value299681%_ _%value299678%_)
                                       (_%next299684%_
                                        (##unchecked-structure-ref
                                         _%exit299606%_
                                         '4
                                         '#f
                                         '#f))
                                       (_%stop299687%_ _%stop299566%_)
                                       (_%value299699%_ _%value299681%_)
                                       (_%next299717%_ _%next299684%_)
                                       (_%stop299728%_ _%stop299687%_))
                                  (declare (not safe))
                                  (_%__finish299403%_
                                   _%value299699%_
                                   _%next299717%_
                                   _%stop299728%_))
                                (if (##structure-direct-instance-of?
                                     _%exit299599%_
                                     'gxc#flow-return::t)
                                    (let ((_%val299733%_
                                           (let ((__tmp304237
                                                  (##unchecked-structure-ref
                                                   _%block299595%_
                                                   '1
                                                   '#f
                                                   '#f)))
                                             (declare (not safe))
                                             (_%produce299365%_ __tmp304237))))
                                      (if (fixnum? _%val299733%_)
                                          _%val299733%_
                                          (begin
                                            (let ()
                                              (declare (not safe))
                                              (raise-contract-violation-error
                                               '"contract violation"
                                               'context:
                                               '"\"gerbil/compiler/optimize-flow.ss\"@170.36-170.54"
                                               'contract:
                                               '(fixnum? val)
                                               'value:
                                               _%val299733%_))
                                            '#!void)))
                                    (if (##structure-direct-instance-of?
                                         _%exit299599%_
                                         'gxc#flow-next::t)
                                        (let* ((_%exit299740%_
                                                (let ((_%val299737%_
                                                       _%exit299599%_))
                                                  _%val299737%_))
                                               (_%value299747%_
                                                (let ((_%val299744%_
                                                       (let ((__tmp304238
                                                              (##unchecked-structure-ref
                                                               _%block299595%_
                                                               '1
                                                               '#f
                                                               '#f)))
                                                         (declare (not safe))
                                                         (_%produce299365%_
                                                          __tmp304238))))
                                                  (if (fixnum? _%val299744%_)
                                                      _%val299744%_
                                                      (begin
                                                        (let ()
                                                          (declare (not safe))
                                                          (raise-contract-violation-error
                                                           '"contract violation"
                                                           'context:
                                                           '"\"gerbil/compiler/optimize-flow.ss\"@173.26-173.44"
                                                           'contract:
                                                           '(fixnum? val)
                                                           'value:
                                                           _%val299744%_))
                                                        '#!void))))
                                               (_%next299750%_
                                                (##unchecked-structure-ref
                                                 _%exit299740%_
                                                 '1
                                                 '#f
                                                 '#f))
                                               (_%stop299753%_ _%stop299566%_)
                                               (_%value299765%_
                                                _%value299747%_)
                                               (_%next299780%_ _%next299750%_)
                                               (_%stop299791%_ _%stop299753%_))
                                          (declare (not safe))
                                          (_%__finish299403%_
                                           _%value299765%_
                                           _%next299780%_
                                           _%stop299791%_))
                                        (let* ((_%where299796%_
                                                '"\"gerbil/compiler/optimize-flow.ss\"@174.23-174.27")
                                               (_%origin299799%_ 'walk)
                                               (_%message299802%_
                                                '"invalid value-flow exit")
                                               (_%irritants299805%_
                                                (cons _%exit299599%_ '()))
                                               (_%message299812%_
                                                (let ((_%val299809%_
                                                       _%message299802%_))
                                                  _%val299809%_))
                                               (_%irritants299826%_
                                                _%irritants299805%_))
                                          (##fast-call
                                           gxc#__raise-compiler-bug
                                           _%where299796%_
                                           _%origin299799%_
                                           _%message299812%_
                                           _%irritants299826%_)))))))))
                   (_%walk299407%_
                    (lambda (_%id299515%_ _%stop299516%_)
                      (let* ((_%id299528%_
                              (let ((_%val299525%_ _%id299515%_))
                                (if (fixnum? _%val299525%_)
                                    _%val299525%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@158.17-158.19"
                                         'contract:
                                         '(fixnum? val)
                                         'value:
                                         _%val299525%_))
                                      '#!void))))
                             (_%stop299541%_
                              (let ((_%val299533%_ _%stop299516%_))
                                (if (or (not _%val299533%_)
                                        (fixnum? _%val299533%_))
                                    _%val299533%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@158.32-158.36"
                                         'contract:
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         'value:
                                         _%val299533%_))
                                      '#!void)))))
                        (declare (not safe))
                        (_%__walk299406%_ _%id299528%_ _%stop299541%_)))))
            (for-each
             (lambda (_%block299409%_)
               (let* ((_%block299421%_
                       (let ((_%val299418%_ _%block299409%_))
                         (if (##structure-direct-instance-of?
                              _%val299418%_
                              'gxc#flow-block::t)
                             _%val299418%_
                             (begin
                               (let ()
                                 (declare (not safe))
                                 (raise-contract-violation-error
                                  '"contract violation"
                                  'context:
                                  '"\"gerbil/compiler/optimize-flow.ss\"@176.17-176.22"
                                  'contract:
                                  '(flow-block? val)
                                  'value:
                                  _%val299418%_))
                               '#!void))))
                      (_%h299439%_ _%blocks299395%_)
                      (_%key299442%_
                       (##unchecked-structure-ref _%block299421%_ '1 '#f '#f))
                      (_%value299445%_ _%block299421%_)
                      (_%key299467%_
                       (let ((_%owner299459%_ _%h299439%_)
                             (_%candidate299461%_ _%key299442%_))
                         _%candidate299461%_))
                      (_%value299477%_
                       (let ((_%owner299469%_ _%h299439%_)
                             (_%candidate299471%_ _%value299445%_))
                         _%candidate299471%_)))
                 (##fast-call
                  __hash-put!
                  _%h299439%_
                  _%key299467%_
                  _%value299477%_)))
             (##unchecked-structure-ref _%graph299360%_ '2 '#f '#f))
            (let* ((_%id299479%_
                    (##unchecked-structure-ref _%graph299360%_ '1 '#f '#f))
                   (_%stop299482%_ '#f)
                   (_%id299489%_
                    (let ((_%val299486%_ _%id299479%_)) _%val299486%_))
                   (_%stop299503%_ _%stop299482%_))
              (declare (not safe))
              (_%__walk299406%_ _%id299489%_ _%stop299503%_)))))))
  (define gxc#fold-flow-values
    (lambda (_%graph299295%_
             _%produce299296%_
             _%merge299297%_
             _%discard299298%_)
      (let* ((_%graph299310%_
              (let ((_%val299307%_ _%graph299295%_))
                (if (##structure-direct-instance-of?
                     _%val299307%_
                     'gxc#flow-graph::t)
                    _%val299307%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-flow.ss\"@144.25-144.30"
                         'contract:
                         '(flow-graph? val)
                         'value:
                         _%val299307%_))
                      '#!void))))
             (_%produce299318%_
              (let ((_%val299315%_ _%produce299296%_))
                (if (procedure? _%val299315%_)
                    _%val299315%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-flow.ss\"@144.46-144.53"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val299315%_))
                      '#!void))))
             (_%merge299324%_
              (let ((_%val299321%_ _%merge299297%_))
                (if (procedure? _%val299321%_)
                    _%val299321%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-flow.ss\"@145.25-145.30"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val299321%_))
                      '#!void))))
             (_%discard299330%_
              (let ((_%val299327%_ _%discard299298%_))
                (if (procedure? _%val299327%_)
                    _%val299327%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-flow.ss\"@145.46-145.53"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val299327%_))
                      '#!void)))))
        (gxc#__fold-flow-values
         _%graph299310%_
         _%produce299318%_
         _%merge299324%_
         _%discard299330%_))))
  (define gxc#__flow-value-inputs
    (lambda (_%K-arm299205%_ _%K299206%_ _%E-arm299207%_ _%E299208%_)
      (let ((_%val299285%_
             (let* ((_%K-arm299217%_ _%K-arm299205%_)
                    (_%K299222%_ _%K299206%_)
                    (_%E-arm299225%_ _%E-arm299207%_)
                    (_%E299228%_ _%E299208%_))
               (append (if _%K299222%_
                           (list (let* ((_%arm299238%_ _%K-arm299217%_)
                                        (_%value299241%_ _%K299222%_)
                                        (_%arm299248%_
                                         (let ((_%val299245%_ _%arm299238%_))
                                           _%val299245%_))
                                        (_%value299258%_
                                         (let ((_%val299255%_ _%value299241%_))
                                           _%val299255%_)))
                                   (gxc#__make-flow-value-input
                                    _%arm299248%_
                                    _%value299258%_)))
                           '())
                       (if _%E299228%_
                           (list (let* ((_%arm299262%_ _%E-arm299225%_)
                                        (_%value299265%_ _%E299228%_)
                                        (_%arm299272%_
                                         (let ((_%val299269%_ _%arm299262%_))
                                           _%val299269%_))
                                        (_%value299281%_
                                         (let ((_%val299278%_ _%value299265%_))
                                           _%val299278%_)))
                                   (gxc#__make-flow-value-input
                                    _%arm299272%_
                                    _%value299281%_)))
                           '())))))
        (if (let () (##fast-call list-of?__1 true _%val299285%_))
            _%val299285%_
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/compiler/optimize-flow
                 'contract:
                 '((lambda (val) (and (true val) (list-of? true val))) val)
                 'value:
                 _%val299285%_))
              '#!void)))))
  (define gxc#flow-value-inputs
    (lambda (_%K-arm299145%_ _%K299146%_ _%E-arm299147%_ _%E299148%_)
      (let* ((_%K-arm299160%_
              (let ((_%val299157%_ _%K-arm299145%_))
                (if (fixnum? _%val299157%_)
                    _%val299157%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-flow.ss\"@180.26-180.31"
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val299157%_))
                      '#!void))))
             (_%K299173%_
              (let ((_%val299165%_ _%K299146%_))
                (if (or (not _%val299165%_) (fixnum? _%val299165%_))
                    _%val299165%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-flow.ss\"@180.44-180.45"
                         'contract:
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         'value:
                         _%val299165%_))
                      '#!void))))
             (_%E-arm299179%_
              (let ((_%val299176%_ _%E-arm299147%_))
                (if (fixnum? _%val299176%_)
                    _%val299176%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-flow.ss\"@181.25-181.30"
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val299176%_))
                      '#!void))))
             (_%E299190%_
              (let ((_%val299182%_ _%E299148%_))
                (if (or (not _%val299182%_) (fixnum? _%val299182%_))
                    _%val299182%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-flow.ss\"@181.43-181.44"
                         'contract:
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         'value:
                         _%val299182%_))
                      '#!void)))))
        (gxc#__flow-value-inputs
         _%K-arm299160%_
         _%K299173%_
         _%E-arm299179%_
         _%E299190%_))))
  (define gxc#__flow-value-input-pairs
    (lambda (_%inputs299089%_)
      (let ((_%inputs299098%_ _%inputs299089%_))
        (map (lambda (_%input299110%_)
               (let ((_%input299123%_
                      (let ((_%val299120%_ _%input299110%_))
                        (if (##structure-direct-instance-of?
                             _%val299120%_
                             'gxc#flow-value-input::t)
                            _%val299120%_
                            (begin
                              (let ()
                                (declare (not safe))
                                (raise-contract-violation-error
                                 '"contract violation"
                                 'context:
                                 '"\"gerbil/compiler/optimize-flow.ss\"@186.18-186.23"
                                 'contract:
                                 '(flow-value-input? val)
                                 'value:
                                 _%val299120%_))
                              '#!void)))))
                 (cons (##unchecked-structure-ref _%input299123%_ '1 '#f '#f)
                       (##unchecked-structure-ref
                        _%input299123%_
                        '2
                        '#f
                        '#f))))
             _%inputs299098%_))))
  (define gxc#flow-value-input-pairs
    (lambda (_%inputs299058%_)
      (let ((_%inputs299072%_
             (let ((_%val299067%_ _%inputs299058%_))
               (if (let () (##fast-call list-of?__1 true _%val299067%_))
                   _%val299067%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/optimize-flow.ss\"@185.31-185.37"
                        'contract:
                        '((lambda (val) (and (true val) (list-of? true val)))
                          val)
                        'value:
                        _%val299067%_))
                     '#!void)))))
        (gxc#__flow-value-input-pairs _%inputs299072%_))))
  (define gxc#__flow-graph-values
    (lambda (_%graph298577%_)
      (let ((_%graph298586%_ _%graph298577%_))
        (letrec* ((_%serial298598%_ '0)
                  (_%definitions298599%_ '())
                  (_%discards298602%_ '())
                  (_%fresh298603%_
                   (lambda ()
                     (let ((_%id299056%_ _%serial298598%_))
                       (set! _%serial298598%_ (+ _%serial298598%_ '1))
                       _%id299056%_)))
                  (_%__produce298605%_
                   (lambda (_%block299007%_)
                     (let* ((_%block299016%_ _%block299007%_)
                            (_%id299028%_
                             (let () (declare (not safe)) (_%fresh298603%_))))
                       (set! _%definitions298599%_
                             (cons (let* ((_%id299030%_ _%id299028%_)
                                          (_%block299033%_ _%block299016%_)
                                          (_%id299040%_
                                           (let ((_%val299037%_ _%id299030%_))
                                             (if (fixnum? _%val299037%_)
                                                 _%val299037%_
                                                 (begin
                                                   (let ()
                                                     (declare (not safe))
                                                     (raise-contract-violation-error
                                                      '"contract violation"
                                                      'context:
                                                      'gerbil/compiler/optimize-flow
                                                      'contract:
                                                      '(fixnum? val)
                                                      'value:
                                                      _%val299037%_))
                                                   '#!void))))
                                          (_%block299051%_
                                           (let ((_%val299048%_
                                                  _%block299033%_))
                                             _%val299048%_)))
                                     (gxc#__make-flow-bundle
                                      _%id299040%_
                                      _%block299051%_))
                                   _%definitions298599%_))
                       _%id299028%_)))
                  (_%produce298606%_
                   (lambda (_%block298983%_)
                     (let ((_%block298995%_
                            (let ((_%val298992%_ _%block298983%_))
                              (if (fixnum? _%val298992%_)
                                  _%val298992%_
                                  (begin
                                    (let ()
                                      (declare (not safe))
                                      (raise-contract-violation-error
                                       '"contract violation"
                                       'context:
                                       '"\"gerbil/compiler/optimize-flow.ss\"@194.18-194.23"
                                       'contract:
                                       '(fixnum? val)
                                       'value:
                                       _%val298992%_))
                                    '#!void)))))
                       (declare (not safe))
                       (_%__produce298605%_ _%block298995%_))))
                  (_%__merge298608%_
                   (lambda (_%branch298854%_
                            _%K-arm298855%_
                            _%K298856%_
                            _%E-arm298857%_
                            _%E298858%_)
                     (let* ((_%branch298867%_ _%branch298854%_)
                            (_%K-arm298872%_ _%K-arm298855%_)
                            (_%K298875%_ _%K298856%_)
                            (_%E-arm298878%_ _%E-arm298857%_)
                            (_%E298881%_ _%E298858%_)
                            (_%id298891%_
                             (let () (declare (not safe)) (_%fresh298603%_))))
                       (set! _%definitions298599%_
                             (cons (let* ((_%id298893%_ _%id298891%_)
                                          (_%branch298896%_ _%branch298867%_)
                                          (_%inputs298956%_
                                           (let* ((_%K-arm298899%_
                                                   _%K-arm298872%_)
                                                  (_%K298902%_ _%K298875%_)
                                                  (_%E-arm298905%_
                                                   _%E-arm298878%_)
                                                  (_%E298908%_ _%E298881%_)
                                                  (_%K-arm298915%_
                                                   (let ((_%val298912%_
                                                          _%K-arm298899%_))
                                                     _%val298912%_))
                                                  (_%K298935%_ _%K298902%_)
                                                  (_%E-arm298941%_
                                                   (let ((_%val298938%_
                                                          _%E-arm298905%_))
                                                     _%val298938%_))
                                                  (_%E298952%_ _%E298908%_))
                                             (gxc#__flow-value-inputs
                                              _%K-arm298915%_
                                              _%K298935%_
                                              _%E-arm298941%_
                                              _%E298952%_)))
                                          (_%id298963%_
                                           (let ((_%val298960%_ _%id298893%_))
                                             (if (fixnum? _%val298960%_)
                                                 _%val298960%_
                                                 (begin
                                                   (let ()
                                                     (declare (not safe))
                                                     (raise-contract-violation-error
                                                      '"contract violation"
                                                      'context:
                                                      'gerbil/compiler/optimize-flow
                                                      'contract:
                                                      '(fixnum? val)
                                                      'value:
                                                      _%val298960%_))
                                                   '#!void))))
                                          (_%branch298971%_
                                           (let ((_%val298968%_
                                                  _%branch298896%_))
                                             _%val298968%_))
                                          (_%inputs298979%_ _%inputs298956%_))
                                     (gxc#__make-flow-value-join
                                      _%id298963%_
                                      _%branch298971%_
                                      _%inputs298979%_))
                                   _%definitions298599%_))
                       _%id298891%_)))
                  (_%merge298609%_
                   (lambda (_%branch298792%_
                            _%K-arm298793%_
                            _%K298794%_
                            _%E-arm298795%_
                            _%E298796%_)
                     (let* ((_%branch298808%_
                             (let ((_%val298805%_ _%branch298792%_))
                               (if (fixnum? _%val298805%_)
                                   _%val298805%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (raise-contract-violation-error
                                        '"contract violation"
                                        'context:
                                        '"\"gerbil/compiler/optimize-flow.ss\"@198.16-198.22"
                                        'contract:
                                        '(fixnum? val)
                                        'value:
                                        _%val298805%_))
                                     '#!void))))
                            (_%K-arm298816%_
                             (let ((_%val298813%_ _%K-arm298793%_))
                               (if (fixnum? _%val298813%_)
                                   _%val298813%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (raise-contract-violation-error
                                        '"contract violation"
                                        'context:
                                        '"\"gerbil/compiler/optimize-flow.ss\"@198.35-198.40"
                                        'contract:
                                        '(fixnum? val)
                                        'value:
                                        _%val298813%_))
                                     '#!void))))
                            (_%K298827%_
                             (let ((_%val298819%_ _%K298794%_))
                               (if (or (not _%val298819%_)
                                       (fixnum? _%val298819%_))
                                   _%val298819%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (raise-contract-violation-error
                                        '"contract violation"
                                        'context:
                                        '"\"gerbil/compiler/optimize-flow.ss\"@198.53-198.54"
                                        'contract:
                                        '((lambda (val)
                                            (or (not val) (fixnum? val)))
                                          val)
                                        'value:
                                        _%val298819%_))
                                     '#!void))))
                            (_%E-arm298833%_
                             (let ((_%val298830%_ _%E-arm298795%_))
                               (if (fixnum? _%val298830%_)
                                   _%val298830%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (raise-contract-violation-error
                                        '"contract violation"
                                        'context:
                                        '"\"gerbil/compiler/optimize-flow.ss\"@199.16-199.21"
                                        'contract:
                                        '(fixnum? val)
                                        'value:
                                        _%val298830%_))
                                     '#!void))))
                            (_%E298844%_
                             (let ((_%val298836%_ _%E298796%_))
                               (if (or (not _%val298836%_)
                                       (fixnum? _%val298836%_))
                                   _%val298836%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (raise-contract-violation-error
                                        '"contract violation"
                                        'context:
                                        '"\"gerbil/compiler/optimize-flow.ss\"@199.34-199.35"
                                        'contract:
                                        '((lambda (val)
                                            (or (not val) (fixnum? val)))
                                          val)
                                        'value:
                                        _%val298836%_))
                                     '#!void)))))
                       (declare (not safe))
                       (_%__merge298608%_
                        _%branch298808%_
                        _%K-arm298816%_
                        _%K298827%_
                        _%E-arm298833%_
                        _%E298844%_))))
                  (_%__discard298611%_
                   (lambda (_%value298743%_ _%target298744%_)
                     (let* ((_%value298753%_ _%value298743%_)
                            (_%target298758%_ _%target298744%_))
                       (set! _%discards298602%_
                             (cons (let* ((_%value298768%_ _%value298753%_)
                                          (_%target298771%_ _%target298758%_)
                                          (_%value298778%_
                                           (let ((_%val298775%_
                                                  _%value298768%_))
                                             _%val298775%_))
                                          (_%target298788%_
                                           (let ((_%val298785%_
                                                  _%target298771%_))
                                             _%val298785%_)))
                                     (gxc#__make-flow-discard
                                      _%value298778%_
                                      _%target298788%_))
                                   _%discards298602%_)))))
                  (_%discard298612%_
                   (lambda (_%value298712%_ _%target298713%_)
                     (let* ((_%value298725%_
                             (let ((_%val298722%_ _%value298712%_))
                               (if (fixnum? _%val298722%_)
                                   _%val298722%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (raise-contract-violation-error
                                        '"contract violation"
                                        'context:
                                        '"\"gerbil/compiler/optimize-flow.ss\"@205.18-205.23"
                                        'contract:
                                        '(fixnum? val)
                                        'value:
                                        _%val298722%_))
                                     '#!void))))
                            (_%target298733%_
                             (let ((_%val298730%_ _%target298713%_))
                               (if (fixnum? _%val298730%_)
                                   _%val298730%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (raise-contract-violation-error
                                        '"contract violation"
                                        'context:
                                        '"\"gerbil/compiler/optimize-flow.ss\"@205.36-205.42"
                                        'contract:
                                        '(fixnum? val)
                                        'value:
                                        _%val298730%_))
                                     '#!void)))))
                       (declare (not safe))
                       (_%__discard298611%_
                        _%value298725%_
                        _%target298733%_)))))
          (let* ((_%result298657%_
                  (let* ((_%graph298614%_ _%graph298586%_)
                         (_%produce298617%_ _%produce298606%_)
                         (_%merge298620%_ _%merge298609%_)
                         (_%discard298623%_ _%discard298612%_)
                         (_%graph298630%_
                          (let ((_%val298627%_ _%graph298614%_))
                            _%val298627%_))
                         (_%produce298641%_
                          (let ((_%val298638%_ _%produce298617%_))
                            _%val298638%_))
                         (_%merge298647%_
                          (let ((_%val298644%_ _%merge298620%_))
                            _%val298644%_))
                         (_%discard298653%_
                          (let ((_%val298650%_ _%discard298623%_))
                            _%val298650%_)))
                    (gxc#__fold-flow-values
                     _%graph298630%_
                     _%produce298641%_
                     _%merge298647%_
                     _%discard298653%_)))
                 (_%graph298660%_ _%graph298586%_)
                 (_%definitions298663%_ (reverse! _%definitions298599%_))
                 (_%discards298666%_ (reverse! _%discards298602%_))
                 (_%result298669%_ _%result298657%_)
                 (_%graph298676%_
                  (let ((_%val298673%_ _%graph298660%_)) _%val298673%_))
                 (_%definitions298689%_
                  (let ((_%val298684%_ _%definitions298663%_))
                    (if (let () (##fast-call list-of?__1 true _%val298684%_))
                        _%val298684%_
                        (begin
                          (let ()
                            (declare (not safe))
                            (raise-contract-violation-error
                             '"contract violation"
                             'context:
                             'gerbil/compiler/optimize-flow
                             'contract:
                             '((lambda (val)
                                 (and (true val) (list-of? true val)))
                               val)
                             'value:
                             _%val298684%_))
                          '#!void))))
                 (_%discards298697%_ _%discards298666%_)
                 (_%result298708%_ _%result298669%_))
            (gxc#__make-flow-values
             _%graph298676%_
             _%definitions298689%_
             _%discards298697%_
             _%result298708%_))))))
  (define gxc#flow-graph-values
    (lambda (_%graph298553%_)
      (let ((_%graph298565%_
             (let ((_%val298562%_ _%graph298553%_))
               (if (##structure-direct-instance-of?
                    _%val298562%_
                    'gxc#flow-graph::t)
                   _%val298562%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/optimize-flow.ss\"@188.26-188.31"
                        'contract:
                        '(flow-graph? val)
                        'value:
                        _%val298562%_))
                     '#!void)))))
        (gxc#__flow-graph-values _%graph298565%_))))
  (define gxc#lower-flow-values
    (lambda (_%stx298535%_)
      (let* ((_%graph298538%_ (gxc#lower-flow-graph _%stx298535%_))
             (_%graph298545%_
              (let ((_%val298542%_ _%graph298538%_)) _%val298542%_)))
        (gxc#__flow-graph-values _%graph298545%_))))
  (define gxc#__verify-flow-values
    (lambda (_%view297070%_)
      (let ((_%view297079%_ _%view297070%_))
        (let ((_%definitions297091%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%producers297092%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%joins297093%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%discards297094%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%seen297095%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%seen-discards297096%_
               (let () (declare (not safe)) (make-hash-table-eq))))
          (letrec ((_%__register!297102%_
                    (lambda (_%table298402%_ _%key298403%_ _%value298404%_)
                      (let ((_%table298413%_ _%table298402%_))
                        (if (let* ((_%h298431%_ _%table298413%_)
                                   (_%key298434%_ _%key298403%_)
                                   (_%key298455%_
                                    (let ((_%owner298447%_ _%h298431%_)
                                          (_%candidate298449%_ _%key298434%_))
                                      _%candidate298449%_)))
                              (##fast-call
                               __hash-get
                               _%h298431%_
                               _%key298455%_))
                            (let* ((_%where298457%_
                                    '"\"gerbil/compiler/optimize-flow.ss\"@225.39-225.48")
                                   (_%origin298460%_ 'register!)
                                   (_%message298463%_
                                    '"duplicate value-flow definition")
                                   (_%irritants298466%_
                                    (cons _%key298403%_ '()))
                                   (_%message298473%_
                                    (let ((_%val298470%_ _%message298463%_))
                                      _%val298470%_))
                                   (_%irritants298486%_ _%irritants298466%_))
                              (##fast-call
                               gxc#__raise-compiler-bug
                               _%where298457%_
                               _%origin298460%_
                               _%message298473%_
                               _%irritants298486%_))
                            '#!void)
                        (let* ((_%h298495%_ _%table298413%_)
                               (_%key298498%_ _%key298403%_)
                               (_%value298501%_ _%value298404%_)
                               (_%key298523%_
                                (let ((_%owner298515%_ _%h298495%_)
                                      (_%candidate298517%_ _%key298498%_))
                                  _%candidate298517%_))
                               (_%value298533%_
                                (let ((_%owner298525%_ _%h298495%_)
                                      (_%candidate298527%_ _%value298501%_))
                                  _%candidate298527%_)))
                          (##fast-call
                           __hash-put!
                           _%h298495%_
                           _%key298523%_
                           _%value298533%_)))))
                   (_%register!297103%_
                    (lambda (_%table298379%_ _%key298380%_ _%value298381%_)
                      (let ((_%table298390%_
                             (let ((_g304191_ _%table298379%_))
                               (if (##structure-direct-instance-of?
                                    _g304191_
                                    'HashTable::t)
                                   _g304191_
                                   (let ()
                                     (##fast-call
                                      cast-adapt
                                      HashTable::interface
                                      _g304191_))))))
                        (declare (not safe))
                        (_%__register!297102%_
                         _%table298390%_
                         _%key298380%_
                         _%value298381%_))))
                   (_%__use297105%_
                    (lambda (_%value298248%_)
                      (let ((_%value298257%_ _%value298248%_))
                        (if (let* ((_%h298275%_ _%seen297095%_)
                                   (_%key298278%_
                                    (##unchecked-structure-ref
                                     _%value298257%_
                                     '1
                                     '#f
                                     '#f))
                                   (_%key298299%_
                                    (let ((_%owner298291%_ _%h298275%_)
                                          (_%candidate298293%_ _%key298278%_))
                                      _%candidate298293%_)))
                              (##fast-call
                               __hash-get
                               _%h298275%_
                               _%key298299%_))
                            (let* ((_%where298301%_
                                    '"\"gerbil/compiler/optimize-flow.ss\"@228.43-228.46")
                                   (_%origin298304%_ 'use)
                                   (_%message298307%_
                                    '"shared value-flow definition")
                                   (_%irritants298310%_
                                    (cons (##unchecked-structure-ref
                                           _%value298257%_
                                           '1
                                           '#f
                                           '#f)
                                          '()))
                                   (_%message298317%_
                                    (let ((_%val298314%_ _%message298307%_))
                                      _%val298314%_))
                                   (_%irritants298330%_ _%irritants298310%_))
                              (##fast-call
                               gxc#__raise-compiler-bug
                               _%where298301%_
                               _%origin298304%_
                               _%message298317%_
                               _%irritants298330%_))
                            '#!void)
                        (let* ((_%h298339%_ _%seen297095%_)
                               (_%key298342%_
                                (##unchecked-structure-ref
                                 _%value298257%_
                                 '1
                                 '#f
                                 '#f))
                               (_%value298345%_ '#t)
                               (_%key298367%_
                                (let ((_%owner298359%_ _%h298339%_)
                                      (_%candidate298361%_ _%key298342%_))
                                  _%candidate298361%_))
                               (_%value298377%_
                                (let ((_%owner298369%_ _%h298339%_)
                                      (_%candidate298371%_ _%value298345%_))
                                  _%candidate298371%_)))
                          (##fast-call
                           __hash-put!
                           _%h298339%_
                           _%key298367%_
                           _%value298377%_))
                        (##unchecked-structure-ref
                         _%value298257%_
                         '1
                         '#f
                         '#f))))
                   (_%use297106%_
                    (lambda (_%value298224%_)
                      (let ((_%value298236%_
                             (let ((_%val298233%_ _%value298224%_))
                               (if (##structure-instance-of?
                                    _%val298233%_
                                    'gxc#flow-value::t)
                                   _%val298233%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (raise-contract-violation-error
                                        '"contract violation"
                                        'context:
                                        '"\"gerbil/compiler/optimize-flow.ss\"@227.16-227.21"
                                        'contract:
                                        '(flow-value? val)
                                        'value:
                                        _%val298233%_))
                                     '#!void)))))
                        (declare (not safe))
                        (_%__use297105%_ _%value298236%_))))
                   (_%__produce297108%_
                    (lambda (_%block298118%_)
                      (let* ((_%block298127%_ _%block298118%_)
                             (_%value298211%_
                              (let ((_%val298208%_
                                     (let ((_%$e298171%_
                                            (let* ((_%h298145%_
                                                    _%producers297092%_)
                                                   (_%key298148%_
                                                    _%block298127%_)
                                                   (_%key298169%_
                                                    (let ((_%owner298161%_
                                                           _%h298145%_)
                                                          (_%candidate298163%_
                                                           _%key298148%_))
                                                      _%candidate298163%_)))
                                              (##fast-call
                                               __hash-get
                                               _%h298145%_
                                               _%key298169%_))))
                                       (if _%$e298171%_
                                           _%$e298171%_
                                           (let* ((_%where298174%_
                                                   '"\"gerbil/compiler/optimize-flow.ss\"@233.24-233.31")
                                                  (_%origin298177%_ 'produce)
                                                  (_%message298180%_
                                                   '"missing bundle producer")
                                                  (_%irritants298183%_
                                                   (cons _%block298127%_ '()))
                                                  (_%message298190%_
                                                   (let ((_%val298187%_
                                                          _%message298180%_))
                                                     _%val298187%_))
                                                  (_%irritants298204%_
                                                   _%irritants298183%_))
                                             (##fast-call
                                              gxc#__raise-compiler-bug
                                              _%where298174%_
                                              _%origin298177%_
                                              _%message298190%_
                                              _%irritants298204%_))))))
                                (if (##structure-direct-instance-of?
                                     _%val298208%_
                                     'gxc#flow-bundle::t)
                                    _%val298208%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@232.15-233.65"
                                         'contract:
                                         '(flow-bundle? val)
                                         'value:
                                         _%val298208%_))
                                      '#!void))))
                             (_%value298218%_
                              (let ((_%val298215%_ _%value298211%_))
                                _%val298215%_)))
                        (declare (not safe))
                        (_%__use297105%_ _%value298218%_))))
                   (_%produce297109%_
                    (lambda (_%block298094%_)
                      (let ((_%block298106%_
                             (let ((_%val298103%_ _%block298094%_))
                               (if (fixnum? _%val298103%_)
                                   _%val298103%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (raise-contract-violation-error
                                        '"contract violation"
                                        'context:
                                        '"\"gerbil/compiler/optimize-flow.ss\"@231.20-231.25"
                                        'contract:
                                        '(fixnum? val)
                                        'value:
                                        _%val298103%_))
                                     '#!void)))))
                        (declare (not safe))
                        (_%__produce297108%_ _%block298106%_))))
                   (_%__merge297111%_
                    (lambda (_%branch297847%_
                             _%K-arm297848%_
                             _%K297849%_
                             _%E-arm297850%_
                             _%E297851%_)
                      (let* ((_%branch297860%_ _%branch297847%_)
                             (_%K-arm297865%_ _%K-arm297848%_)
                             (_%K297868%_ _%K297849%_)
                             (_%E-arm297871%_ _%E-arm297850%_)
                             (_%E297874%_ _%E297851%_)
                             (_%node297953%_
                              (let ((_%$e297916%_
                                     (let* ((_%h297890%_ _%joins297093%_)
                                            (_%key297893%_ _%branch297860%_)
                                            (_%key297914%_
                                             (let ((_%owner297906%_
                                                    _%h297890%_)
                                                   (_%candidate297908%_
                                                    _%key297893%_))
                                               _%candidate297908%_)))
                                       (##fast-call
                                        __hash-get
                                        _%h297890%_
                                        _%key297914%_))))
                                (if _%$e297916%_
                                    _%$e297916%_
                                    (let* ((_%where297919%_
                                            '"\"gerbil/compiler/optimize-flow.ss\"@237.28-237.33")
                                           (_%origin297922%_ 'merge)
                                           (_%message297925%_
                                            '"missing bundle join")
                                           (_%irritants297928%_
                                            (cons _%branch297860%_ '()))
                                           (_%message297935%_
                                            (let ((_%val297932%_
                                                   _%message297925%_))
                                              _%val297932%_))
                                           (_%irritants297949%_
                                            _%irritants297928%_))
                                      (##fast-call
                                       gxc#__raise-compiler-bug
                                       _%where297919%_
                                       _%origin297922%_
                                       _%message297935%_
                                       _%irritants297949%_)))))
                             (_%node297958%_
                              (let ((_%val297955%_ _%node297953%_))
                                (if (##structure-direct-instance-of?
                                     _%val297955%_
                                     'gxc#flow-value-join::t)
                                    _%val297955%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@236.15-236.19"
                                         'contract:
                                         '(flow-value-join? val)
                                         'value:
                                         _%val297955%_))
                                      '#!void)))))
                        (let ((_%expected298030%_
                               (let* ((_%inputs298015%_
                                       (let* ((_%K-arm297962%_ _%K-arm297865%_)
                                              (_%K297965%_ _%K297868%_)
                                              (_%E-arm297968%_ _%E-arm297871%_)
                                              (_%E297971%_ _%E297874%_)
                                              (_%K-arm297978%_
                                               (let ((_%val297975%_
                                                      _%K-arm297962%_))
                                                 _%val297975%_))
                                              (_%K297994%_ _%K297965%_)
                                              (_%E-arm298000%_
                                               (let ((_%val297997%_
                                                      _%E-arm297968%_))
                                                 _%val297997%_))
                                              (_%E298011%_ _%E297971%_))
                                         (gxc#__flow-value-inputs
                                          _%K-arm297978%_
                                          _%K297994%_
                                          _%E-arm298000%_
                                          _%E298011%_)))
                                      (_%inputs298024%_ _%inputs298015%_))
                                 (gxc#__flow-value-input-pairs
                                  _%inputs298024%_))))
                          (if (equal? (let* ((_%inputs298033%_
                                              (##unchecked-structure-ref
                                               _%node297958%_
                                               '3
                                               '#f
                                               '#f))
                                             (_%inputs298042%_
                                              _%inputs298033%_))
                                        (gxc#__flow-value-input-pairs
                                         _%inputs298042%_))
                                      _%expected298030%_)
                              '#!void
                              (let* ((_%where298048%_
                                      '"\"gerbil/compiler/optimize-flow.ss\"@240.18-240.23")
                                     (_%origin298051%_ 'merge)
                                     (_%message298054%_
                                      '"invalid bundle join inputs")
                                     (_%irritants298057%_
                                      (cons _%node297958%_
                                            (cons _%expected298030%_ '())))
                                     (_%message298064%_
                                      (let ((_%val298061%_ _%message298054%_))
                                        _%val298061%_))
                                     (_%irritants298077%_ _%irritants298057%_))
                                (##fast-call
                                 gxc#__raise-compiler-bug
                                 _%where298048%_
                                 _%origin298051%_
                                 _%message298064%_
                                 _%irritants298077%_))))
                        (let* ((_%value298081%_ _%node297958%_)
                               (_%value298088%_
                                (let ((_%val298085%_ _%value298081%_))
                                  _%val298085%_)))
                          (declare (not safe))
                          (_%__use297105%_ _%value298088%_)))))
                   (_%merge297112%_
                    (lambda (_%branch297785%_
                             _%K-arm297786%_
                             _%K297787%_
                             _%E-arm297788%_
                             _%E297789%_)
                      (let* ((_%branch297801%_
                              (let ((_%val297798%_ _%branch297785%_))
                                (if (fixnum? _%val297798%_)
                                    _%val297798%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@234.18-234.24"
                                         'contract:
                                         '(fixnum? val)
                                         'value:
                                         _%val297798%_))
                                      '#!void))))
                             (_%K-arm297809%_
                              (let ((_%val297806%_ _%K-arm297786%_))
                                (if (fixnum? _%val297806%_)
                                    _%val297806%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@234.37-234.42"
                                         'contract:
                                         '(fixnum? val)
                                         'value:
                                         _%val297806%_))
                                      '#!void))))
                             (_%K297820%_
                              (let ((_%val297812%_ _%K297787%_))
                                (if (or (not _%val297812%_)
                                        (fixnum? _%val297812%_))
                                    _%val297812%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@234.55-234.56"
                                         'contract:
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         'value:
                                         _%val297812%_))
                                      '#!void))))
                             (_%E-arm297826%_
                              (let ((_%val297823%_ _%E-arm297788%_))
                                (if (fixnum? _%val297823%_)
                                    _%val297823%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@235.18-235.23"
                                         'contract:
                                         '(fixnum? val)
                                         'value:
                                         _%val297823%_))
                                      '#!void))))
                             (_%E297837%_
                              (let ((_%val297829%_ _%E297789%_))
                                (if (or (not _%val297829%_)
                                        (fixnum? _%val297829%_))
                                    _%val297829%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@235.36-235.37"
                                         'contract:
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         'value:
                                         _%val297829%_))
                                      '#!void)))))
                        (declare (not safe))
                        (_%__merge297111%_
                         _%branch297801%_
                         _%K-arm297809%_
                         _%K297820%_
                         _%E-arm297826%_
                         _%E297837%_))))
                   (_%__discard297114%_
                    (lambda (_%value297631%_ _%target297632%_)
                      (let* ((_%value297641%_ _%value297631%_)
                             (_%target297646%_ _%target297632%_)
                             (_%node297725%_
                              (let ((_%$e297688%_
                                     (let* ((_%h297662%_ _%discards297094%_)
                                            (_%key297665%_ _%value297641%_)
                                            (_%key297686%_
                                             (let ((_%owner297678%_
                                                    _%h297662%_)
                                                   (_%candidate297680%_
                                                    _%key297665%_))
                                               _%candidate297680%_)))
                                       (##fast-call
                                        __hash-get
                                        _%h297662%_
                                        _%key297686%_))))
                                (if _%$e297688%_
                                    _%$e297688%_
                                    (let* ((_%where297691%_
                                            '"\"gerbil/compiler/optimize-flow.ss\"@244.28-244.35")
                                           (_%origin297694%_ 'discard)
                                           (_%message297697%_
                                            '"missing bundle discard")
                                           (_%irritants297700%_
                                            (cons _%value297641%_
                                                  (cons _%target297646%_ '())))
                                           (_%message297707%_
                                            (let ((_%val297704%_
                                                   _%message297697%_))
                                              _%val297704%_))
                                           (_%irritants297721%_
                                            _%irritants297700%_))
                                      (##fast-call
                                       gxc#__raise-compiler-bug
                                       _%where297691%_
                                       _%origin297694%_
                                       _%message297707%_
                                       _%irritants297721%_)))))
                             (_%node297730%_
                              (let ((_%val297727%_ _%node297725%_))
                                (if (##structure-direct-instance-of?
                                     _%val297727%_
                                     'gxc#flow-discard::t)
                                    _%val297727%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@243.15-243.19"
                                         'contract:
                                         '(flow-discard? val)
                                         'value:
                                         _%val297727%_))
                                      '#!void)))))
                        (if (eqv? (##unchecked-structure-ref
                                   _%node297730%_
                                   '2
                                   '#f
                                   '#f)
                                  _%target297646%_)
                            '#!void
                            (let* ((_%where297734%_
                                    '"\"gerbil/compiler/optimize-flow.ss\"@246.16-246.23")
                                   (_%origin297737%_ 'discard)
                                   (_%message297740%_
                                    '"invalid bundle discard target")
                                   (_%irritants297743%_
                                    (cons _%node297730%_
                                          (cons _%target297646%_ '())))
                                   (_%message297750%_
                                    (let ((_%val297747%_ _%message297740%_))
                                      _%val297747%_))
                                   (_%irritants297763%_ _%irritants297743%_))
                              (##fast-call
                               gxc#__raise-compiler-bug
                               _%where297734%_
                               _%origin297737%_
                               _%message297750%_
                               _%irritants297763%_)))
                        (let* ((_%table297767%_ _%seen-discards297096%_)
                               (_%key297770%_ _%value297641%_)
                               (_%value297773%_ '#t)
                               (_%table297777%_ _%table297767%_))
                          (declare (not safe))
                          (_%__register!297102%_
                           _%table297777%_
                           _%key297770%_
                           _%value297773%_)))))
                   (_%discard297115%_
                    (lambda (_%value297600%_ _%target297601%_)
                      (let* ((_%value297613%_
                              (let ((_%val297610%_ _%value297600%_))
                                (if (fixnum? _%val297610%_)
                                    _%val297610%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@242.20-242.25"
                                         'contract:
                                         '(fixnum? val)
                                         'value:
                                         _%val297610%_))
                                      '#!void))))
                             (_%target297621%_
                              (let ((_%val297618%_ _%target297601%_))
                                (if (fixnum? _%val297618%_)
                                    _%val297618%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@242.38-242.44"
                                         'contract:
                                         '(fixnum? val)
                                         'value:
                                         _%val297618%_))
                                      '#!void)))))
                        (declare (not safe))
                        (_%__discard297114%_
                         _%value297613%_
                         _%target297621%_)))))
            (for-each
             (lambda (_%node297117%_)
               (let ((_%node297129%_
                      (let ((_%val297126%_ _%node297117%_))
                        (if (##structure-instance-of?
                             _%val297126%_
                             'gxc#flow-value::t)
                            _%val297126%_
                            (begin
                              (let ()
                                (declare (not safe))
                                (raise-contract-violation-error
                                 '"contract violation"
                                 'context:
                                 '"\"gerbil/compiler/optimize-flow.ss\"@249.17-249.21"
                                 'contract:
                                 '(flow-value? val)
                                 'value:
                                 _%val297126%_))
                              '#!void)))))
                 (if (##fx< (##unchecked-structure-ref
                             _%node297129%_
                             '1
                             '#f
                             '#f)
                            '0)
                     (let* ((_%where297141%_
                             '"\"gerbil/compiler/optimize-flow.ss\"@250.34-250.52")
                            (_%origin297144%_ 'verify-flow-values)
                            (_%message297147%_ '"negative value id")
                            (_%irritants297150%_
                             (cons (##unchecked-structure-ref
                                    _%node297129%_
                                    '1
                                    '#f
                                    '#f)
                                   '()))
                            (_%message297157%_
                             (let ((_%val297154%_ _%message297147%_))
                               _%val297154%_))
                            (_%irritants297171%_ _%irritants297150%_))
                       (##fast-call
                        gxc#__raise-compiler-bug
                        _%where297141%_
                        _%origin297144%_
                        _%message297157%_
                        _%irritants297171%_))
                     '#!void)
                 (let* ((_%table297175%_ _%definitions297091%_)
                        (_%key297178%_
                         (##unchecked-structure-ref _%node297129%_ '1 '#f '#f))
                        (_%value297181%_ _%node297129%_)
                        (_%table297185%_ _%table297175%_))
                   (declare (not safe))
                   (_%__register!297102%_
                    _%table297185%_
                    _%key297178%_
                    _%value297181%_))
                 (if (##structure-direct-instance-of?
                      _%node297129%_
                      'gxc#flow-bundle::t)
                     (let* ((_%node297197%_
                             (let ((_%val297194%_ _%node297129%_))
                               _%val297194%_))
                            (_%table297201%_ _%producers297092%_)
                            (_%key297204%_
                             (##unchecked-structure-ref
                              _%node297197%_
                              '2
                              '#f
                              '#f))
                            (_%value297207%_ _%node297197%_)
                            (_%table297211%_ _%table297201%_))
                       (declare (not safe))
                       (_%__register!297102%_
                        _%table297211%_
                        _%key297204%_
                        _%value297207%_))
                     (if (##structure-direct-instance-of?
                          _%node297129%_
                          'gxc#flow-value-join::t)
                         (let* ((_%node297223%_
                                 (let ((_%val297220%_ _%node297129%_))
                                   _%val297220%_))
                                (_%table297227%_ _%joins297093%_)
                                (_%key297230%_
                                 (##unchecked-structure-ref
                                  _%node297223%_
                                  '2
                                  '#f
                                  '#f))
                                (_%value297233%_ _%node297223%_)
                                (_%table297237%_ _%table297227%_))
                           (declare (not safe))
                           (_%__register!297102%_
                            _%table297237%_
                            _%key297230%_
                            _%value297233%_))
                         (let* ((_%where297246%_
                                 '"\"gerbil/compiler/optimize-flow.ss\"@257.21-257.39")
                                (_%origin297249%_ 'verify-flow-values)
                                (_%message297252%_
                                 '"invalid bundle definition")
                                (_%irritants297255%_ (cons _%node297129%_ '()))
                                (_%message297262%_
                                 (let ((_%val297259%_ _%message297252%_))
                                   _%val297259%_))
                                (_%irritants297276%_ _%irritants297255%_))
                           (##fast-call
                            gxc#__raise-compiler-bug
                            _%where297246%_
                            _%origin297249%_
                            _%message297262%_
                            _%irritants297276%_))))))
             (##unchecked-structure-ref _%view297079%_ '2 '#f '#f))
            (for-each
             (lambda (_%node297280%_)
               (let ((_%node297292%_
                      (let ((_%val297289%_ _%node297280%_))
                        (if (##structure-direct-instance-of?
                             _%val297289%_
                             'gxc#flow-discard::t)
                            _%val297289%_
                            (begin
                              (let ()
                                (declare (not safe))
                                (raise-contract-violation-error
                                 '"contract violation"
                                 'context:
                                 '"\"gerbil/compiler/optimize-flow.ss\"@260.17-260.21"
                                 'contract:
                                 '(flow-discard? val)
                                 'value:
                                 _%val297289%_))
                              '#!void)))))
                 (if (let* ((_%h297310%_ _%definitions297091%_)
                            (_%key297313%_
                             (##unchecked-structure-ref
                              _%node297292%_
                              '1
                              '#f
                              '#f))
                            (_%key297334%_
                             (let ((_%owner297326%_ _%h297310%_)
                                   (_%candidate297328%_ _%key297313%_))
                               _%candidate297328%_)))
                       (##fast-call __hash-get _%h297310%_ _%key297334%_))
                     '#!void
                     (let* ((_%where297336%_
                             '"\"gerbil/compiler/optimize-flow.ss\"@262.16-262.34")
                            (_%origin297339%_ 'verify-flow-values)
                            (_%message297342%_ '"undefined discarded bundle")
                            (_%irritants297345%_
                             (cons (##unchecked-structure-ref
                                    _%node297292%_
                                    '1
                                    '#f
                                    '#f)
                                   '()))
                            (_%message297352%_
                             (let ((_%val297349%_ _%message297342%_))
                               _%val297349%_))
                            (_%irritants297365%_ _%irritants297345%_))
                       (##fast-call
                        gxc#__raise-compiler-bug
                        _%where297336%_
                        _%origin297339%_
                        _%message297352%_
                        _%irritants297365%_)))
                 (let* ((_%table297369%_ _%discards297094%_)
                        (_%key297372%_
                         (##unchecked-structure-ref _%node297292%_ '1 '#f '#f))
                        (_%value297375%_ _%node297292%_)
                        (_%table297379%_ _%table297369%_))
                   (declare (not safe))
                   (_%__register!297102%_
                    _%table297379%_
                    _%key297372%_
                    _%value297375%_))))
             (##unchecked-structure-ref _%view297079%_ '3 '#f '#f))
            (let ((_%result297430%_
                   (let* ((_%graph297387%_
                           (##unchecked-structure-ref
                            _%view297079%_
                            '1
                            '#f
                            '#f))
                          (_%produce297390%_ _%produce297109%_)
                          (_%merge297393%_ _%merge297112%_)
                          (_%discard297396%_ _%discard297115%_)
                          (_%graph297403%_
                           (let ((_%val297400%_ _%graph297387%_))
                             _%val297400%_))
                          (_%produce297414%_
                           (let ((_%val297411%_ _%produce297390%_))
                             _%val297411%_))
                          (_%merge297420%_
                           (let ((_%val297417%_ _%merge297393%_))
                             _%val297417%_))
                          (_%discard297426%_
                           (let ((_%val297423%_ _%discard297396%_))
                             _%val297423%_)))
                     (gxc#__fold-flow-values
                      _%graph297403%_
                      _%produce297414%_
                      _%merge297420%_
                      _%discard297426%_))))
              (if (eqv? _%result297430%_
                        (##unchecked-structure-ref _%view297079%_ '4 '#f '#f))
                  '#!void
                  (let* ((_%where297433%_
                          '"\"gerbil/compiler/optimize-flow.ss\"@267.14-267.32")
                         (_%origin297436%_ 'verify-flow-values)
                         (_%message297439%_ '"invalid returned bundle")
                         (_%irritants297442%_
                          (cons (##unchecked-structure-ref
                                 _%view297079%_
                                 '4
                                 '#f
                                 '#f)
                                (cons _%result297430%_ '())))
                         (_%message297449%_
                          (let ((_%val297446%_ _%message297439%_))
                            _%val297446%_))
                         (_%irritants297462%_ _%irritants297442%_))
                    (##fast-call
                     gxc#__raise-compiler-bug
                     _%where297433%_
                     _%origin297436%_
                     _%message297449%_
                     _%irritants297462%_))))
            (if (##fx= (let ((_%h297471%_ _%definitions297091%_))
                         (##fast-call __hash-length _%h297471%_))
                       (let ((_%h297488%_ _%seen297095%_))
                         (##fast-call __hash-length _%h297488%_)))
                '#!void
                (let* ((_%where297500%_
                        '"\"gerbil/compiler/optimize-flow.ss\"@269.12-269.30")
                       (_%origin297503%_ 'verify-flow-values)
                       (_%message297506%_ '"orphan bundle definitions")
                       (_%irritants297509%_ (cons _%view297079%_ '()))
                       (_%message297516%_
                        (let ((_%val297513%_ _%message297506%_))
                          _%val297513%_))
                       (_%irritants297529%_ _%irritants297509%_))
                  (##fast-call
                   gxc#__raise-compiler-bug
                   _%where297500%_
                   _%origin297503%_
                   _%message297516%_
                   _%irritants297529%_)))
            (if (##fx= (let ((_%h297538%_ _%discards297094%_))
                         (##fast-call __hash-length _%h297538%_))
                       (let ((_%h297555%_ _%seen-discards297096%_))
                         (##fast-call __hash-length _%h297555%_)))
                '#!void
                (let* ((_%where297567%_
                        '"\"gerbil/compiler/optimize-flow.ss\"@271.12-271.30")
                       (_%origin297570%_ 'verify-flow-values)
                       (_%message297573%_ '"orphan bundle discards")
                       (_%irritants297576%_ (cons _%view297079%_ '()))
                       (_%message297583%_
                        (let ((_%val297580%_ _%message297573%_))
                          _%val297580%_))
                       (_%irritants297596%_ _%irritants297576%_))
                  (##fast-call
                   gxc#__raise-compiler-bug
                   _%where297567%_
                   _%origin297570%_
                   _%message297583%_
                   _%irritants297596%_)))
            '#t)))))
  (define gxc#verify-flow-values
    (lambda (_%view297046%_)
      (let ((_%view297058%_
             (let ((_%val297055%_ _%view297046%_))
               (if (##structure-direct-instance-of?
                    _%val297055%_
                    'gxc#flow-values::t)
                   _%val297055%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/optimize-flow.ss\"@217.27-217.31"
                        'contract:
                        '(flow-values? val)
                        'value:
                        _%val297055%_))
                     '#!void)))))
        (gxc#__verify-flow-values _%view297058%_))))
  (define gxc#__flow-values->syntax
    (lambda (_%view296998%_)
      (let ((_%view297007%_ _%view296998%_))
        (let* ((_%view297019%_ _%view297007%_)
               (_%view297026%_
                (let ((_%val297023%_ _%view297019%_)) _%val297023%_)))
          (gxc#__verify-flow-values _%view297026%_))
        (let* ((_%graph297033%_
                (##unchecked-structure-ref _%view297007%_ '1 '#f '#f))
               (_%graph297040%_
                (let ((_%val297037%_ _%graph297033%_)) _%val297037%_)))
          (gxc#__flow-graph->syntax _%graph297040%_)))))
  (define gxc#flow-values->syntax
    (lambda (_%view296974%_)
      (let ((_%view296986%_
             (let ((_%val296983%_ _%view296974%_))
               (if (##structure-direct-instance-of?
                    _%val296983%_
                    'gxc#flow-values::t)
                   _%val296983%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/optimize-flow.ss\"@274.28-274.32"
                        'contract:
                        '(flow-values? val)
                        'value:
                        _%val296983%_))
                     '#!void)))))
        (gxc#__flow-values->syntax _%view296986%_))))
  (define gxc#flow-analysis::t
    (let ((__tmp304240 (list))
          (__tmp304239
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-analysis::t
       'flow-analysis
       __tmp304240
       '(entries exits normal)
       __tmp304239
       '#f)))
  (define gxc#flow-analysis?
    (let () (##fast-call __make-class-predicate gxc#flow-analysis::t)))
  (define gxc#flow-analysis-entries
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-analysis::t 'entries)))
  (define gxc#flow-analysis-exits
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-analysis::t 'exits)))
  (define gxc#flow-analysis-normal
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-analysis::t 'normal)))
  (define gxc#flow-analysis-unchecked-entries-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-analysis::t 'entries)))
  (define gxc#flow-analysis-unchecked-exits-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-analysis::t 'exits)))
  (define gxc#flow-analysis-unchecked-normal-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-analysis::t 'normal)))
  (define gxc#&flow-analysis-entries
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-analysis::t
       'entries)))
  (define gxc#&flow-analysis-exits
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-analysis::t
       'exits)))
  (define gxc#&flow-analysis-normal
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-analysis::t
       'normal)))
  (define gxc#&flow-analysis-unchecked-entries-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-analysis::t
       'entries)))
  (define gxc#&flow-analysis-unchecked-exits-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-analysis::t
       'exits)))
  (define gxc#&flow-analysis-unchecked-normal-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-analysis::t
       'normal)))
  (define gxc#__make-flow-analysis
    (lambda (_%entries296945%_ _%exits296946%_ _%normal296947%_)
      (let* ((_%entries296956%_ _%entries296945%_)
             (_%exits296961%_ _%exits296946%_)
             (_%normal296964%_ _%normal296947%_))
        (##structure
         gxc#flow-analysis::t
         _%entries296956%_
         _%exits296961%_
         _%normal296964%_))))
  (define gxc#make-flow-analysis
    (lambda (_%entries296906%_ _%exits296907%_ _%normal296908%_)
      (let* ((_%entries296917%_
              (let ((_g304193_ _%entries296906%_))
                (if (##structure-direct-instance-of? _g304193_ 'HashTable::t)
                    _g304193_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g304193_)))))
             (_%exits296922%_
              (let ((_g304194_ _%exits296907%_))
                (if (##structure-direct-instance-of? _g304194_ 'HashTable::t)
                    _g304194_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g304194_)))))
             (_%normal296935%_
              (let ((_%val296925%_ _%normal296908%_))
                (if (or (not _%val296925%_)
                        (let () (##fast-call list-of?__1 true _%val296925%_)))
                    _%val296925%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '((lambda (val)
                             (or (not val)
                                 ((lambda (val)
                                    (and (true val) (list-of? true val)))
                                  val)))
                           val)
                         'value:
                         _%val296925%_))
                      '#!void)))))
        (gxc#__make-flow-analysis
         _%entries296917%_
         _%exits296922%_
         _%normal296935%_))))
  (define gxc#__flow-analysis-entries-set!
    (lambda (_%$obj296881%_ _%entries296882%_)
      (let* ((_%$obj296891%_ _%$obj296881%_)
             (_%entries296896%_ _%entries296882%_))
        (##unchecked-structure-set!
         _%$obj296891%_
         _%entries296896%_
         '1
         '#f
         '#f))))
  (define gxc#flow-analysis-entries-set!
    (lambda (_%$obj296852%_ _%entries296853%_)
      (let* ((_%$obj296866%_
              (let ((_%val296863%_ _%$obj296852%_))
                (if (##structure-direct-instance-of?
                     _%val296863%_
                     'gxc#flow-analysis::t)
                    _%val296863%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-analysis? val)
                         'value:
                         _%val296863%_))
                      '#!void))))
             (_%entries296871%_
              (let ((_g304195_ _%entries296853%_))
                (if (##structure-direct-instance-of? _g304195_ 'HashTable::t)
                    _g304195_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g304195_))))))
        (gxc#__flow-analysis-entries-set! _%$obj296866%_ _%entries296871%_))))
  (define gxc#__flow-analysis-exits-set!
    (lambda (_%$obj296827%_ _%exits296828%_)
      (let* ((_%$obj296837%_ _%$obj296827%_) (_%exits296842%_ _%exits296828%_))
        (##unchecked-structure-set!
         _%$obj296837%_
         _%exits296842%_
         '2
         '#f
         '#f))))
  (define gxc#flow-analysis-exits-set!
    (lambda (_%$obj296798%_ _%exits296799%_)
      (let* ((_%$obj296812%_
              (let ((_%val296809%_ _%$obj296798%_))
                (if (##structure-direct-instance-of?
                     _%val296809%_
                     'gxc#flow-analysis::t)
                    _%val296809%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-analysis? val)
                         'value:
                         _%val296809%_))
                      '#!void))))
             (_%exits296817%_
              (let ((_g304196_ _%exits296799%_))
                (if (##structure-direct-instance-of? _g304196_ 'HashTable::t)
                    _g304196_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g304196_))))))
        (gxc#__flow-analysis-exits-set! _%$obj296812%_ _%exits296817%_))))
  (define gxc#__flow-analysis-normal-set!
    (lambda (_%$obj296773%_ _%normal296774%_)
      (let* ((_%$obj296783%_ _%$obj296773%_)
             (_%normal296788%_ _%normal296774%_))
        (##unchecked-structure-set!
         _%$obj296783%_
         _%normal296788%_
         '3
         '#f
         '#f))))
  (define gxc#flow-analysis-normal-set!
    (lambda (_%$obj296733%_ _%normal296735%_)
      (let* ((_%$obj296748%_
              (let ((_%val296745%_ _%$obj296733%_))
                (if (##structure-direct-instance-of?
                     _%val296745%_
                     'gxc#flow-analysis::t)
                    _%val296745%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-analysis? val)
                         'value:
                         _%val296745%_))
                      '#!void))))
             (_%normal296763%_
              (let ((_%val296753%_ _%normal296735%_))
                (if (or (not _%val296753%_)
                        (let () (##fast-call list-of?__1 true _%val296753%_)))
                    _%val296753%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '((lambda (val)
                             (or (not val)
                                 ((lambda (val)
                                    (and (true val) (list-of? true val)))
                                  val)))
                           val)
                         'value:
                         _%val296753%_))
                      '#!void)))))
        (gxc#__flow-analysis-normal-set! _%$obj296748%_ _%normal296763%_))))
  (define gxc#__analyze-flow-graph__%
    (lambda (_%graph295786%_
             _%incoming295787%_
             _%transfer295788%_
             _%split295789%_
             _%join295790%_
             _%visit295791%_)
      (let* ((_%graph295800%_ _%graph295786%_)
             (_%incoming295805%_ _%incoming295787%_)
             (_%transfer295808%_ _%transfer295788%_)
             (_%split295811%_ _%split295789%_)
             (_%join295814%_ _%join295790%_))
        (let* ((_%graph295824%_ _%graph295800%_)
               (_%graph295831%_
                (let ((_%val295828%_ _%graph295824%_)) _%val295828%_)))
          (gxc#__verify-flow-graph _%graph295831%_))
        (let ((_%blocks295838%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%entries295839%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%exits295840%_
               (let () (declare (not safe)) (make-hash-table-eq))))
          (letrec ((_%__lookup295845%_
                    (lambda (_%id296622%_)
                      (let* ((_%id296631%_ _%id296622%_)
                             (_%val296712%_
                              (let ((_%$e296675%_
                                     (let* ((_%h296649%_ _%blocks295838%_)
                                            (_%key296652%_ _%id296631%_)
                                            (_%key296673%_
                                             (let ((_%owner296665%_
                                                    _%h296649%_)
                                                   (_%candidate296667%_
                                                    _%key296652%_))
                                               _%candidate296667%_)))
                                       (##fast-call
                                        __hash-get
                                        _%h296649%_
                                        _%key296673%_))))
                                (if _%$e296675%_
                                    _%$e296675%_
                                    (let* ((_%where296678%_
                                            '"\"gerbil/compiler/optimize-flow.ss\"@301.40-301.46")
                                           (_%origin296681%_ 'lookup)
                                           (_%message296684%_
                                            '"missing flow block")
                                           (_%irritants296687%_
                                            (cons _%id296631%_ '()))
                                           (_%message296694%_
                                            (let ((_%val296691%_
                                                   _%message296684%_))
                                              _%val296691%_))
                                           (_%irritants296708%_
                                            _%irritants296687%_))
                                      (##fast-call
                                       gxc#__raise-compiler-bug
                                       _%where296678%_
                                       _%origin296681%_
                                       _%message296694%_
                                       _%irritants296708%_))))))
                        (if (##structure-direct-instance-of?
                             _%val296712%_
                             'gxc#flow-block::t)
                            _%val296712%_
                            (begin
                              (let ()
                                (declare (not safe))
                                (raise-contract-violation-error
                                 '"contract violation"
                                 'context:
                                 '"\"gerbil/compiler/optimize-flow.ss\"@301.10-301.72"
                                 'contract:
                                 '(flow-block? val)
                                 'value:
                                 _%val296712%_))
                              '#!void)))))
                   (_%lookup295846%_
                    (lambda (_%id296598%_)
                      (let ((_%id296610%_
                             (let ((_%val296607%_ _%id296598%_))
                               (if (fixnum? _%val296607%_)
                                   _%val296607%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (raise-contract-violation-error
                                        '"contract violation"
                                        'context:
                                        '"\"gerbil/compiler/optimize-flow.ss\"@300.19-300.21"
                                        'contract:
                                        '(fixnum? val)
                                        'value:
                                        _%val296607%_))
                                     '#!void)))))
                        (declare (not safe))
                        (_%__lookup295845%_ _%id296610%_))))
                   (_%__walk295848%_
                    (lambda (_%id296060%_ _%stop296061%_ _%path296062%_)
                      (let* ((_%id296071%_ _%id296060%_)
                             (_%stop296076%_ _%stop296061%_)
                             (_%path296079%_ _%path296062%_))
                        (if _%path296079%_
                            (if (eqv? _%id296071%_ _%stop296076%_)
                                _%path296079%_
                                (let* ((_%block296107%_
                                        (let* ((_%id296092%_ _%id296071%_)
                                               (_%id296099%_
                                                (let ((_%val296096%_
                                                       _%id296092%_))
                                                  (if (fixnum? _%val296096%_)
                                                      _%val296096%_
                                                      (begin
                                                        (let ()
                                                          (declare (not safe))
                                                          (raise-contract-violation-error
                                                           '"contract violation"
                                                           'context:
                                                           'gerbil/compiler/optimize-flow
                                                           'contract:
                                                           '(fixnum? val)
                                                           'value:
                                                           _%val296096%_))
                                                        '#!void)))))
                                          (declare (not safe))
                                          (_%__lookup295845%_ _%id296099%_)))
                                       (_%block296112%_
                                        (let ((_%val296109%_ _%block296107%_))
                                          _%val296109%_)))
                                  (let* ((_%h296121%_ _%entries295839%_)
                                         (_%key296124%_ _%id296071%_)
                                         (_%value296127%_ _%path296079%_)
                                         (_%key296149%_
                                          (let ((_%owner296141%_ _%h296121%_)
                                                (_%candidate296143%_
                                                 _%key296124%_))
                                            _%candidate296143%_))
                                         (_%value296159%_
                                          (let ((_%owner296151%_ _%h296121%_)
                                                (_%candidate296153%_
                                                 _%value296127%_))
                                            _%candidate296153%_)))
                                    (##fast-call
                                     __hash-put!
                                     _%h296121%_
                                     _%key296149%_
                                     _%value296159%_))
                                  (let* ((_%exit296161%_
                                          (##unchecked-structure-ref
                                           _%block296112%_
                                           '3
                                           '#f
                                           '#f))
                                         (_%test296163%_
                                          (if (##structure-direct-instance-of?
                                               _%exit296161%_
                                               'gxc#flow-branch::t)
                                              (##unchecked-structure-ref
                                               _%exit296161%_
                                               '1
                                               '#f
                                               '#f)
                                              '#f)))
                                    (if _%visit295791%_
                                        (_%visit295791%_
                                         _%block296112%_
                                         _%path296079%_)
                                        '#!void)
                                    (if (##structure-direct-instance-of?
                                         _%exit296161%_
                                         'gxc#flow-abort::t)
                                        (let ()
                                          (let* ((_%h296176%_ _%exits295840%_)
                                                 (_%key296179%_ _%id296071%_)
                                                 (_%value296182%_ '#f)
                                                 (_%key296204%_
                                                  (let ((_%owner296196%_
                                                         _%h296176%_)
                                                        (_%candidate296198%_
                                                         _%key296179%_))
                                                    _%candidate296198%_))
                                                 (_%value296214%_
                                                  (let ((_%owner296206%_
                                                         _%h296176%_)
                                                        (_%candidate296208%_
                                                         _%value296182%_))
                                                    _%candidate296208%_)))
                                            (##fast-call
                                             __hash-put!
                                             _%h296176%_
                                             _%key296204%_
                                             _%value296214%_))
                                          '#f)
                                        (if (##structure-direct-instance-of?
                                             _%exit296161%_
                                             'gxc#flow-branch::t)
                                            (let* ((_%exit296220%_
                                                    (let ((_%val296217%_
                                                           _%exit296161%_))
                                                      _%val296217%_))
                                                   (_%out296234%_
                                                    (let ((_%val296224%_
                                                           (let ((__tmp304241
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##unchecked-structure-ref
                           _%exit296220%_
                           '1
                           '#f
                           '#f)))
                     (declare (not safe))
                     (_%transfer295808%_ __tmp304241 _%path296079%_))))
              (if (or (not _%val296224%_)
                      (let () (##fast-call list-of?__1 true _%val296224%_)))
                  _%val296224%_
                  (begin
                    (let ()
                      (declare (not safe))
                      (raise-contract-violation-error
                       '"contract violation"
                       'context:
                       '"\"gerbil/compiler/optimize-flow.ss\"@319.31-319.56"
                       'contract:
                       '((lambda (val)
                           (or (not val)
                               ((lambda (val)
                                  (and (true val) (list-of? true val)))
                                val)))
                         val)
                       'value:
                       _%val296224%_))
                    '#!void)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let* ((_%h296242%_
                                                      _%exits295840%_)
                                                     (_%key296245%_
                                                      _%id296071%_)
                                                     (_%value296248%_
                                                      _%out296234%_)
                                                     (_%key296270%_
                                                      (let ((_%owner296262%_
                                                             _%h296242%_)
                                                            (_%candidate296264%_
                                                             _%key296245%_))
                                                        _%candidate296264%_))
                                                     (_%value296280%_
                                                      (let ((_%owner296272%_
                                                             _%h296242%_)
                                                            (_%candidate296274%_
                                                             _%value296248%_))
                                                        _%candidate296274%_)))
                                                (##fast-call
                                                 __hash-put!
                                                 _%h296242%_
                                                 _%key296270%_
                                                 _%value296280%_))
                                              (if _%out296234%_
                                                  (let ((_g304242_
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%split295811%_
                                                            _%test296163%_
                                                            _%out296234%_))))
                                                    (begin
                                                      (let ((_g304243_
                                                             (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _g304242_)
                         (##values-length _g304242_)
                         1)))
                (if (not (##fx= _g304243_ 2))
                    (error "Context expects 2 values" _g304243_)))
              (let ((_%K296282%_ (##values-ref _g304242_ 0))
                    (_%E296283%_ (##values-ref _g304242_ 1)))
                (let* ((_%K-out296336%_
                        (let* ((_%id296285%_
                                (##unchecked-structure-ref
                                 _%exit296220%_
                                 '2
                                 '#f
                                 '#f))
                               (_%stop296288%_
                                (##unchecked-structure-ref
                                 _%exit296220%_
                                 '4
                                 '#f
                                 '#f))
                               (_%path296291%_ _%K296282%_)
                               (_%id296303%_ _%id296285%_)
                               (_%stop296319%_ _%stop296288%_)
                               (_%path296332%_
                                (let ((_%val296322%_ _%path296291%_))
                                  (if (or (not _%val296322%_)
                                          (let ()
                                            (##fast-call
                                             list-of?__1
                                             true
                                             _%val296322%_)))
                                      _%val296322%_
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (raise-contract-violation-error
                                           '"contract violation"
                                           'context:
                                           'gerbil/compiler/optimize-flow
                                           'contract:
                                           '((lambda (val)
                                               (or (not val)
                                                   ((lambda (val)
                                                      (and (true val)
                                                           (list-of?
                                                            true
                                                            val)))
                                                    val)))
                                             val)
                                           'value:
                                           _%val296322%_))
                                        '#!void)))))
                          (declare (not safe))
                          (_%__walk295848%_
                           _%id296303%_
                           _%stop296319%_
                           _%path296332%_)))
                       (_%E-out296389%_
                        (let* ((_%id296338%_
                                (##unchecked-structure-ref
                                 _%exit296220%_
                                 '3
                                 '#f
                                 '#f))
                               (_%stop296341%_
                                (##unchecked-structure-ref
                                 _%exit296220%_
                                 '4
                                 '#f
                                 '#f))
                               (_%path296344%_ _%E296283%_)
                               (_%id296356%_ _%id296338%_)
                               (_%stop296372%_ _%stop296341%_)
                               (_%path296385%_
                                (let ((_%val296375%_ _%path296344%_))
                                  (if (or (not _%val296375%_)
                                          (let ()
                                            (##fast-call
                                             list-of?__1
                                             true
                                             _%val296375%_)))
                                      _%val296375%_
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (raise-contract-violation-error
                                           '"contract violation"
                                           'context:
                                           'gerbil/compiler/optimize-flow
                                           'contract:
                                           '((lambda (val)
                                               (or (not val)
                                                   ((lambda (val)
                                                      (and (true val)
                                                           (list-of?
                                                            true
                                                            val)))
                                                    val)))
                                             val)
                                           'value:
                                           _%val296375%_))
                                        '#!void)))))
                          (declare (not safe))
                          (_%__walk295848%_
                           _%id296356%_
                           _%stop296372%_
                           _%path296385%_)))
                       (_%id296392%_
                        (##unchecked-structure-ref _%exit296220%_ '4 '#f '#f))
                       (_%stop296395%_ _%stop296076%_)
                       (_%path296398%_
                        (let ()
                          (declare (not safe))
                          (_%join295814%_ _%K-out296336%_ _%E-out296389%_)))
                       (_%id296410%_ _%id296392%_)
                       (_%stop296427%_ _%stop296395%_)
                       (_%path296440%_
                        (let ((_%val296430%_ _%path296398%_))
                          (if (or (not _%val296430%_)
                                  (let ()
                                    (##fast-call
                                     list-of?__1
                                     true
                                     _%val296430%_)))
                              _%val296430%_
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"contract violation"
                                   'context:
                                   'gerbil/compiler/optimize-flow
                                   'contract:
                                   '((lambda (val)
                                       (or (not val)
                                           ((lambda (val)
                                              (and (true val)
                                                   (list-of? true val)))
                                            val)))
                                     val)
                                   'value:
                                   _%val296430%_))
                                '#!void)))))
                  (declare (not safe))
                  (_%__walk295848%_
                   _%id296410%_
                   _%stop296427%_
                   _%path296440%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '#f))
                                            (let ((_%out296455%_
                                                   (let ((_%val296445%_
                                                          (let ((__tmp304244
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##unchecked-structure-ref
                          _%block296112%_
                          '2
                          '#f
                          '#f)))
                    (declare (not safe))
                    (_%transfer295808%_ __tmp304244 _%path296079%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (or (not _%val296445%_)
                                                             (let ()
                                                               (##fast-call
                                                                list-of?__1
                                                                true
                                                                _%val296445%_)))
                                                         _%val296445%_
                                                         (begin
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (raise-contract-violation-error
                                                              '"contract violation"
                                                              'context:
                                                              '"\"gerbil/compiler/optimize-flow.ss\"@327.29-327.61"
                                                              'contract:
                                                              '((lambda (val)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (or (not val)
                              ((lambda (val)
                                 (and (true val) (list-of? true val)))
                               val)))
                        val)
                      'value:
                      _%val296445%_))
                   '#!void)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let* ((_%h296464%_
                                                      _%exits295840%_)
                                                     (_%key296467%_
                                                      _%id296071%_)
                                                     (_%value296470%_
                                                      _%out296455%_)
                                                     (_%key296492%_
                                                      (let ((_%owner296484%_
                                                             _%h296464%_)
                                                            (_%candidate296486%_
                                                             _%key296467%_))
                                                        _%candidate296486%_))
                                                     (_%value296502%_
                                                      (let ((_%owner296494%_
                                                             _%h296464%_)
                                                            (_%candidate296496%_
                                                             _%value296470%_))
                                                        _%candidate296496%_)))
                                                (##fast-call
                                                 __hash-put!
                                                 _%h296464%_
                                                 _%key296492%_
                                                 _%value296502%_))
                                              (if (##structure-direct-instance-of?
                                                   _%exit296161%_
                                                   'gxc#flow-return::t)
                                                  _%out296455%_
                                                  (if (##structure-direct-instance-of?
                                                       _%exit296161%_
                                                       'gxc#flow-next::t)
                                                      (let* ((_%exit296509%_
                                                              (let ((_%val296506%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%exit296161%_))
                        _%val296506%_))
                     (_%id296513%_
                      (##unchecked-structure-ref _%exit296509%_ '1 '#f '#f))
                     (_%stop296516%_ _%stop296076%_)
                     (_%path296519%_ _%out296455%_)
                     (_%id296531%_ _%id296513%_)
                     (_%stop296546%_ _%stop296516%_)
                     (_%path296559%_ _%path296519%_))
                (declare (not safe))
                (_%__walk295848%_ _%id296531%_ _%stop296546%_ _%path296559%_))
              (let* ((_%where296564%_
                      '"\"gerbil/compiler/optimize-flow.ss\"@333.29-333.33")
                     (_%origin296567%_ 'walk)
                     (_%message296570%_ '"invalid flow exit")
                     (_%irritants296573%_ (cons _%exit296161%_ '()))
                     (_%message296580%_
                      (let ((_%val296577%_ _%message296570%_)) _%val296577%_))
                     (_%irritants296594%_ _%irritants296573%_))
                (##fast-call
                 gxc#__raise-compiler-bug
                 _%where296564%_
                 _%origin296567%_
                 _%message296580%_
                 _%irritants296594%_))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                            '#f))))
                   (_%walk295849%_
                    (lambda (_%id296005%_ _%stop296006%_ _%path296007%_)
                      (let* ((_%id296024%_
                              (let ((_%val296016%_ _%id296005%_))
                                (if (or (not _%val296016%_)
                                        (fixnum? _%val296016%_))
                                    _%val296016%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@302.17-302.19"
                                         'contract:
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         'value:
                                         _%val296016%_))
                                      '#!void))))
                             (_%stop296037%_
                              (let ((_%val296029%_ _%stop296006%_))
                                (if (or (not _%val296029%_)
                                        (fixnum? _%val296029%_))
                                    _%val296029%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@302.33-302.37"
                                         'contract:
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         'value:
                                         _%val296029%_))
                                      '#!void))))
                             (_%path296050%_
                              (let ((_%val296040%_ _%path296007%_))
                                (if (or (not _%val296040%_)
                                        (let ()
                                          (##fast-call
                                           list-of?__1
                                           true
                                           _%val296040%_)))
                                    _%val296040%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@302.51-302.55"
                                         'contract:
                                         '((lambda (val)
                                             (or (not val)
                                                 ((lambda (val)
                                                    (and (true val)
                                                         (list-of? true val)))
                                                  val)))
                                           val)
                                         'value:
                                         _%val296040%_))
                                      '#!void)))))
                        (declare (not safe))
                        (_%__walk295848%_
                         _%id296024%_
                         _%stop296037%_
                         _%path296050%_)))))
            (for-each
             (lambda (_%block295851%_)
               (let* ((_%block295863%_
                       (let ((_%val295860%_ _%block295851%_))
                         (if (##structure-direct-instance-of?
                              _%val295860%_
                              'gxc#flow-block::t)
                             _%val295860%_
                             (begin
                               (let ()
                                 (declare (not safe))
                                 (raise-contract-violation-error
                                  '"contract violation"
                                  'context:
                                  '"\"gerbil/compiler/optimize-flow.ss\"@335.17-335.22"
                                  'contract:
                                  '(flow-block? val)
                                  'value:
                                  _%val295860%_))
                               '#!void))))
                      (_%h295881%_ _%blocks295838%_)
                      (_%key295884%_
                       (##unchecked-structure-ref _%block295863%_ '1 '#f '#f))
                      (_%value295887%_ _%block295863%_)
                      (_%key295909%_
                       (let ((_%owner295901%_ _%h295881%_)
                             (_%candidate295903%_ _%key295884%_))
                         _%candidate295903%_))
                      (_%value295919%_
                       (let ((_%owner295911%_ _%h295881%_)
                             (_%candidate295913%_ _%value295887%_))
                         _%candidate295913%_)))
                 (##fast-call
                  __hash-put!
                  _%h295881%_
                  _%key295909%_
                  _%value295919%_)))
             (##unchecked-structure-ref _%graph295800%_ '2 '#f '#f))
            (let* ((_%entries295921%_ _%entries295839%_)
                   (_%exits295924%_ _%exits295840%_)
                   (_%normal295979%_
                    (let* ((_%id295927%_
                            (##unchecked-structure-ref
                             _%graph295800%_
                             '1
                             '#f
                             '#f))
                           (_%stop295930%_ '#f)
                           (_%path295933%_ _%incoming295805%_)
                           (_%id295945%_ _%id295927%_)
                           (_%stop295962%_ _%stop295930%_)
                           (_%path295975%_ _%path295933%_))
                      (declare (not safe))
                      (_%__walk295848%_
                       _%id295945%_
                       _%stop295962%_
                       _%path295975%_)))
                   (_%entries295983%_ _%entries295921%_)
                   (_%exits295988%_ _%exits295924%_)
                   (_%normal296001%_ _%normal295979%_))
              (gxc#__make-flow-analysis
               _%entries295983%_
               _%exits295988%_
               _%normal296001%_)))))))
  (define gxc#__analyze-flow-graph__0
    (lambda (_%graph296718%_
             _%incoming296719%_
             _%transfer296720%_
             _%split296721%_
             _%join296722%_)
      (let ((_%visit296724%_ '#f))
        (gxc#__analyze-flow-graph__%
         _%graph296718%_
         _%incoming296719%_
         _%transfer296720%_
         _%split296721%_
         _%join296722%_
         _%visit296724%_))))
  (define gxc#__analyze-flow-graph
    (lambda (_g304245_
             _g304246_
             _g304247_
             _g304248_
             _g304249_
             #!optional
             (_g304250_ '#!missing-argument))
      (cond ((##eq? _g304250_ '#!missing-argument)
             (gxc#__analyze-flow-graph__0
              _g304245_
              _g304246_
              _g304247_
              _g304248_
              _g304249_))
            (else
             (gxc#__analyze-flow-graph__%
              _g304245_
              _g304246_
              _g304247_
              _g304248_
              _g304249_
              _g304250_)))))
  (define gxc#analyze-flow-graph__%
    (lambda (_%graph295707%_
             _%incoming295708%_
             _%transfer295709%_
             _%split295710%_
             _%join295711%_
             _%visit295712%_)
      (let* ((_%graph295724%_
              (let ((_%val295721%_ _%graph295707%_))
                (if (##structure-direct-instance-of?
                     _%val295721%_
                     'gxc#flow-graph::t)
                    _%val295721%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-flow.ss\"@293.27-293.32"
                         'contract:
                         '(flow-graph? val)
                         'value:
                         _%val295721%_))
                      '#!void))))
             (_%incoming295739%_
              (let ((_%val295729%_ _%incoming295708%_))
                (if (or (not _%val295729%_)
                        (let () (##fast-call list-of?__1 true _%val295729%_)))
                    _%val295729%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-flow.ss\"@293.48-293.56"
                         'contract:
                         '((lambda (val)
                             (or (not val)
                                 ((lambda (val)
                                    (and (true val) (list-of? true val)))
                                  val)))
                           val)
                         'value:
                         _%val295729%_))
                      '#!void))))
             (_%transfer295745%_
              (let ((_%val295742%_ _%transfer295709%_))
                (if (procedure? _%val295742%_)
                    _%val295742%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-flow.ss\"@294.27-294.35"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val295742%_))
                      '#!void))))
             (_%split295751%_
              (let ((_%val295748%_ _%split295710%_))
                (if (procedure? _%val295748%_)
                    _%val295748%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-flow.ss\"@294.51-294.56"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val295748%_))
                      '#!void))))
             (_%join295757%_
              (let ((_%val295754%_ _%join295711%_))
                (if (procedure? _%val295754%_)
                    _%val295754%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-flow.ss\"@295.27-295.31"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val295754%_))
                      '#!void)))))
        (gxc#__analyze-flow-graph__%
         _%graph295724%_
         _%incoming295739%_
         _%transfer295745%_
         _%split295751%_
         _%join295757%_
         _%visit295712%_))))
  (define gxc#analyze-flow-graph__0
    (lambda (_%graph295770%_
             _%incoming295771%_
             _%transfer295772%_
             _%split295773%_
             _%join295774%_)
      (let ((_%visit295776%_ '#f))
        (gxc#analyze-flow-graph__%
         _%graph295770%_
         _%incoming295771%_
         _%transfer295772%_
         _%split295773%_
         _%join295774%_
         _%visit295776%_))))
  (define gxc#analyze-flow-graph
    (lambda (_g304251_
             _g304252_
             _g304253_
             _g304254_
             _g304255_
             #!optional
             (_g304256_ '#!missing-argument))
      (cond ((##eq? _g304256_ '#!missing-argument)
             (gxc#analyze-flow-graph__0
              _g304251_
              _g304252_
              _g304253_
              _g304254_
              _g304255_))
            (else
             (gxc#analyze-flow-graph__%
              _g304251_
              _g304252_
              _g304253_
              _g304254_
              _g304255_
              _g304256_)))))
  (define gxc#::flow-roundtrip::t
    (let ((__tmp304258 (list gxc#::basic-xform::t))
          (__tmp304257 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::flow-roundtrip::t
       '::flow-roundtrip
       __tmp304258
       '()
       __tmp304257
       '#f)))
  (define gxc#::flow-roundtrip?
    (let () (##fast-call __make-class-predicate gxc#::flow-roundtrip::t)))
  (define gxc#make-::flow-roundtrip
    (lambda _%$args295703%_
      (##apply make-instance gxc#::flow-roundtrip::t _%$args295703%_)))
  (define gxc#::flow-roundtrip-bind-methods!
    (let ((__tmp304259
           (lambda ()
             (force gxc#::basic-xform-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::flow-roundtrip::t
                '%#begin
                gxc#flow-roundtrip%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::flow-roundtrip::t
                '%#if
                gxc#flow-roundtrip%))
             (let () (##fast-call __seal-class! gxc#::flow-roundtrip::t)))))
      (##fast-call make-atomic-promise __tmp304259)))
  (define gxc#apply-flow-roundtrip
    (lambda (_%stx295693%_)
      (force gxc#::flow-roundtrip-bind-methods!)
      (let* ((_%self295696%_
              (let ((__obj304198 (##structure gxc#::flow-roundtrip::t)))
                __obj304198))
             (__tmp304260
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self295696%_
                   _%stx295693%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp304260
         gxc#current-compile-method
         _%self295696%_))))
  (define gxc#flow-roundtrip%
    (lambda (_%self295676%_ _%stx295677%_)
      (let* ((_%graph295679%_
              (gxc#lower-flow-graph
               (let ()
                 (##fast-call
                  gxc#xform-operands
                  _%self295676%_
                  _%stx295677%_))))
             (_%graph295686%_
              (let ((_%val295683%_ _%graph295679%_)) _%val295683%_)))
        (gxc#__flow-graph->syntax _%graph295686%_))))
  (define gxc#::flow-values-roundtrip::t
    (let ((__tmp304262 (list gxc#::basic-xform::t))
          (__tmp304261 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::flow-values-roundtrip::t
       '::flow-values-roundtrip
       __tmp304262
       '()
       __tmp304261
       '#f)))
  (define gxc#::flow-values-roundtrip?
    (let ()
      (##fast-call __make-class-predicate gxc#::flow-values-roundtrip::t)))
  (define gxc#make-::flow-values-roundtrip
    (lambda _%$args295673%_
      (##apply make-instance gxc#::flow-values-roundtrip::t _%$args295673%_)))
  (define gxc#::flow-values-roundtrip-bind-methods!
    (let ((__tmp304263
           (lambda ()
             (force gxc#::basic-xform-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::flow-values-roundtrip::t
                '%#begin
                gxc#flow-values-roundtrip%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::flow-values-roundtrip::t
                '%#if
                gxc#flow-values-roundtrip%))
             (let ()
               (##fast-call __seal-class! gxc#::flow-values-roundtrip::t)))))
      (##fast-call make-atomic-promise __tmp304263)))
  (define gxc#apply-flow-values-roundtrip
    (lambda (_%stx295663%_)
      (force gxc#::flow-values-roundtrip-bind-methods!)
      (let* ((_%self295666%_
              (let ((__obj304200 (##structure gxc#::flow-values-roundtrip::t)))
                __obj304200))
             (__tmp304264
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self295666%_
                   _%stx295663%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp304264
         gxc#current-compile-method
         _%self295666%_))))
  (define gxc#flow-values-roundtrip%
    (lambda (_%self295646%_ _%stx295647%_)
      (let* ((_%view295649%_
              (gxc#lower-flow-values
               (let ()
                 (##fast-call
                  gxc#xform-operands
                  _%self295646%_
                  _%stx295647%_))))
             (_%view295656%_
              (let ((_%val295653%_ _%view295649%_)) _%val295653%_)))
        (gxc#__flow-values->syntax _%view295656%_)))))
