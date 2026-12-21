(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#flow-graph::t
    (let ((__tmp304989 (list))
          (__tmp304988
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-graph::t
       'flow-graph
       __tmp304989
       '(entry blocks)
       __tmp304988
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
    (lambda (_%entry304788%_ _%blocks304789%_)
      (let* ((_%entry304798%_ _%entry304788%_)
             (_%blocks304803%_ _%blocks304789%_))
        (##structure gxc#flow-graph::t _%entry304798%_ _%blocks304803%_))))
  (define gxc#make-flow-graph
    (lambda (_%entry304755%_ _%blocks304756%_)
      (let* ((_%entry304768%_
              (let ((_%val304765%_ _%entry304755%_))
                (if (fixnum? _%val304765%_)
                    _%val304765%_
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
                         _%val304765%_))
                      '#!void))))
             (_%blocks304778%_
              (let ((_%val304773%_ _%blocks304756%_))
                (if (let () (##fast-call list-of?__1 true _%val304773%_))
                    _%val304773%_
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
                         _%val304773%_))
                      '#!void)))))
        (gxc#__make-flow-graph _%entry304768%_ _%blocks304778%_))))
  (define gxc#__flow-graph-entry-set!
    (lambda (_%$obj304730%_ _%entry304731%_)
      (let* ((_%$obj304740%_ _%$obj304730%_) (_%entry304745%_ _%entry304731%_))
        (##unchecked-structure-set!
         _%$obj304740%_
         _%entry304745%_
         '1
         '#f
         '#f))))
  (define gxc#flow-graph-entry-set!
    (lambda (_%$obj304698%_ _%entry304699%_)
      (let* ((_%$obj304712%_
              (let ((_%val304709%_ _%$obj304698%_))
                (if (##structure-direct-instance-of?
                     _%val304709%_
                     'gxc#flow-graph::t)
                    _%val304709%_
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
                         _%val304709%_))
                      '#!void))))
             (_%entry304720%_
              (let ((_%val304717%_ _%entry304699%_))
                (if (fixnum? _%val304717%_)
                    _%val304717%_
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
                         _%val304717%_))
                      '#!void)))))
        (gxc#__flow-graph-entry-set! _%$obj304712%_ _%entry304720%_))))
  (define gxc#__flow-graph-blocks-set!
    (lambda (_%$obj304673%_ _%blocks304674%_)
      (let* ((_%$obj304683%_ _%$obj304673%_)
             (_%blocks304688%_ _%blocks304674%_))
        (##unchecked-structure-set!
         _%$obj304683%_
         _%blocks304688%_
         '2
         '#f
         '#f))))
  (define gxc#flow-graph-blocks-set!
    (lambda (_%$obj304638%_ _%blocks304640%_)
      (let* ((_%$obj304653%_
              (let ((_%val304650%_ _%$obj304638%_))
                (if (##structure-direct-instance-of?
                     _%val304650%_
                     'gxc#flow-graph::t)
                    _%val304650%_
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
                         _%val304650%_))
                      '#!void))))
             (_%blocks304663%_
              (let ((_%val304658%_ _%blocks304640%_))
                (if (let () (##fast-call list-of?__1 true _%val304658%_))
                    _%val304658%_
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
                         _%val304658%_))
                      '#!void)))))
        (gxc#__flow-graph-blocks-set! _%$obj304653%_ _%blocks304663%_))))
  (define gxc#flow-block::t
    (let ((__tmp304991 (list))
          (__tmp304990
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-block::t
       'flow-block
       __tmp304991
       '(id expression exit source)
       __tmp304990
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
    (lambda (_%id304614%_ _%expression304615%_ _%exit304616%_ _%source304617%_)
      (let ((_%id304626%_ _%id304614%_))
        (##structure
         gxc#flow-block::t
         _%id304626%_
         _%expression304615%_
         _%exit304616%_
         _%source304617%_))))
  (define gxc#make-flow-block
    (lambda (_%id304584%_ _%expression304585%_ _%exit304587%_ _%source304589%_)
      (let ((_%id304602%_
             (let ((_%val304599%_ _%id304584%_))
               (if (fixnum? _%val304599%_)
                   _%val304599%_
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
                        _%val304599%_))
                     '#!void)))))
        (gxc#__make-flow-block
         _%id304602%_
         _%expression304585%_
         _%exit304587%_
         _%source304589%_))))
  (define gxc#__flow-block-id-set!
    (lambda (_%$obj304559%_ _%id304560%_)
      (let* ((_%$obj304569%_ _%$obj304559%_) (_%id304574%_ _%id304560%_))
        (##unchecked-structure-set! _%$obj304569%_ _%id304574%_ '1 '#f '#f))))
  (define gxc#flow-block-id-set!
    (lambda (_%$obj304526%_ _%id304528%_)
      (let* ((_%$obj304541%_
              (let ((_%val304538%_ _%$obj304526%_))
                (if (##structure-direct-instance-of?
                     _%val304538%_
                     'gxc#flow-block::t)
                    _%val304538%_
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
                         _%val304538%_))
                      '#!void))))
             (_%id304549%_
              (let ((_%val304546%_ _%id304528%_))
                (if (fixnum? _%val304546%_)
                    _%val304546%_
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
                         _%val304546%_))
                      '#!void)))))
        (gxc#__flow-block-id-set! _%$obj304541%_ _%id304549%_))))
  (define gxc#flow-return::t
    (let ((__tmp304993 (list))
          (__tmp304992
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-return::t
       'flow-return
       __tmp304993
       '()
       __tmp304992
       '#f)))
  (define gxc#flow-return?
    (let () (##fast-call __make-class-predicate gxc#flow-return::t)))
  (define gxc#make-flow-return
    (lambda _%$args304523%_
      (##apply make-instance gxc#flow-return::t _%$args304523%_)))
  (define gxc#flow-next::t
    (let ((__tmp304995 (list))
          (__tmp304994
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-next::t
       'flow-next
       __tmp304995
       '(target)
       __tmp304994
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
    (lambda (_%target304502%_)
      (let ((_%target304511%_ _%target304502%_))
        (##structure gxc#flow-next::t _%target304511%_))))
  (define gxc#make-flow-next
    (lambda (_%target304478%_)
      (let ((_%target304490%_
             (let ((_%val304487%_ _%target304478%_))
               (if (fixnum? _%val304487%_)
                   _%val304487%_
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
                        _%val304487%_))
                     '#!void)))))
        (gxc#__make-flow-next _%target304490%_))))
  (define gxc#__flow-next-target-set!
    (lambda (_%$obj304453%_ _%target304454%_)
      (let* ((_%$obj304463%_ _%$obj304453%_)
             (_%target304468%_ _%target304454%_))
        (##unchecked-structure-set!
         _%$obj304463%_
         _%target304468%_
         '1
         '#f
         '#f))))
  (define gxc#flow-next-target-set!
    (lambda (_%$obj304420%_ _%target304422%_)
      (let* ((_%$obj304435%_
              (let ((_%val304432%_ _%$obj304420%_))
                (if (##structure-direct-instance-of?
                     _%val304432%_
                     'gxc#flow-next::t)
                    _%val304432%_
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
                         _%val304432%_))
                      '#!void))))
             (_%target304443%_
              (let ((_%val304440%_ _%target304422%_))
                (if (fixnum? _%val304440%_)
                    _%val304440%_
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
                         _%val304440%_))
                      '#!void)))))
        (gxc#__flow-next-target-set! _%$obj304435%_ _%target304443%_))))
  (define gxc#flow-branch::t
    (let ((__tmp304997 (list))
          (__tmp304996
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-branch::t
       'flow-branch
       __tmp304997
       '(test consequent alternate join)
       __tmp304996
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
    (lambda (_%test304390%_
             _%consequent304391%_
             _%alternate304392%_
             _%join304393%_)
      (let* ((_%consequent304402%_ _%consequent304391%_)
             (_%alternate304407%_ _%alternate304392%_)
             (_%join304410%_ _%join304393%_))
        (##structure
         gxc#flow-branch::t
         _%test304390%_
         _%consequent304402%_
         _%alternate304407%_
         _%join304410%_))))
  (define gxc#make-flow-branch
    (lambda (_%test304345%_
             _%consequent304347%_
             _%alternate304348%_
             _%join304349%_)
      (let* ((_%consequent304361%_
              (let ((_%val304358%_ _%consequent304347%_))
                (if (fixnum? _%val304358%_)
                    _%val304358%_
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
                         _%val304358%_))
                      '#!void))))
             (_%alternate304369%_
              (let ((_%val304366%_ _%alternate304348%_))
                (if (fixnum? _%val304366%_)
                    _%val304366%_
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
                         _%val304366%_))
                      '#!void))))
             (_%join304380%_
              (let ((_%val304372%_ _%join304349%_))
                (if (or (not _%val304372%_) (fixnum? _%val304372%_))
                    _%val304372%_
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
                         _%val304372%_))
                      '#!void)))))
        (gxc#__make-flow-branch
         _%test304345%_
         _%consequent304361%_
         _%alternate304369%_
         _%join304380%_))))
  (define gxc#__flow-branch-consequent-set!
    (lambda (_%$obj304320%_ _%consequent304321%_)
      (let* ((_%$obj304330%_ _%$obj304320%_)
             (_%consequent304335%_ _%consequent304321%_))
        (##unchecked-structure-set!
         _%$obj304330%_
         _%consequent304335%_
         '2
         '#f
         '#f))))
  (define gxc#flow-branch-consequent-set!
    (lambda (_%$obj304288%_ _%consequent304289%_)
      (let* ((_%$obj304302%_
              (let ((_%val304299%_ _%$obj304288%_))
                (if (##structure-direct-instance-of?
                     _%val304299%_
                     'gxc#flow-branch::t)
                    _%val304299%_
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
                         _%val304299%_))
                      '#!void))))
             (_%consequent304310%_
              (let ((_%val304307%_ _%consequent304289%_))
                (if (fixnum? _%val304307%_)
                    _%val304307%_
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
                         _%val304307%_))
                      '#!void)))))
        (gxc#__flow-branch-consequent-set!
         _%$obj304302%_
         _%consequent304310%_))))
  (define gxc#__flow-branch-alternate-set!
    (lambda (_%$obj304263%_ _%alternate304264%_)
      (let* ((_%$obj304273%_ _%$obj304263%_)
             (_%alternate304278%_ _%alternate304264%_))
        (##unchecked-structure-set!
         _%$obj304273%_
         _%alternate304278%_
         '3
         '#f
         '#f))))
  (define gxc#flow-branch-alternate-set!
    (lambda (_%$obj304231%_ _%alternate304232%_)
      (let* ((_%$obj304245%_
              (let ((_%val304242%_ _%$obj304231%_))
                (if (##structure-direct-instance-of?
                     _%val304242%_
                     'gxc#flow-branch::t)
                    _%val304242%_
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
                         _%val304242%_))
                      '#!void))))
             (_%alternate304253%_
              (let ((_%val304250%_ _%alternate304232%_))
                (if (fixnum? _%val304250%_)
                    _%val304250%_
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
                         _%val304250%_))
                      '#!void)))))
        (gxc#__flow-branch-alternate-set!
         _%$obj304245%_
         _%alternate304253%_))))
  (define gxc#__flow-branch-join-set!
    (lambda (_%$obj304206%_ _%join304207%_)
      (let* ((_%$obj304216%_ _%$obj304206%_) (_%join304221%_ _%join304207%_))
        (##unchecked-structure-set!
         _%$obj304216%_
         _%join304221%_
         '4
         '#f
         '#f))))
  (define gxc#flow-branch-join-set!
    (lambda (_%$obj304168%_ _%join304170%_)
      (let* ((_%$obj304183%_
              (let ((_%val304180%_ _%$obj304168%_))
                (if (##structure-direct-instance-of?
                     _%val304180%_
                     'gxc#flow-branch::t)
                    _%val304180%_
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
                         _%val304180%_))
                      '#!void))))
             (_%join304196%_
              (let ((_%val304188%_ _%join304170%_))
                (if (or (not _%val304188%_) (fixnum? _%val304188%_))
                    _%val304188%_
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
                         _%val304188%_))
                      '#!void)))))
        (gxc#__flow-branch-join-set! _%$obj304183%_ _%join304196%_))))
  (define gxc#flow-abort::t
    (let ((__tmp304999 (list))
          (__tmp304998
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-abort::t
       'flow-abort
       __tmp304999
       '(resume)
       __tmp304998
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
    (lambda (_%resume304147%_)
      (let ((_%resume304156%_ _%resume304147%_))
        (##structure gxc#flow-abort::t _%resume304156%_))))
  (define gxc#make-flow-abort
    (lambda (_%resume304118%_)
      (let ((_%resume304135%_
             (let ((_%val304127%_ _%resume304118%_))
               (if (or (not _%val304127%_) (fixnum? _%val304127%_))
                   _%val304127%_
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
                        _%val304127%_))
                     '#!void)))))
        (gxc#__make-flow-abort _%resume304135%_))))
  (define gxc#__flow-abort-resume-set!
    (lambda (_%$obj304093%_ _%resume304094%_)
      (let* ((_%$obj304103%_ _%$obj304093%_)
             (_%resume304108%_ _%resume304094%_))
        (##unchecked-structure-set!
         _%$obj304103%_
         _%resume304108%_
         '1
         '#f
         '#f))))
  (define gxc#flow-abort-resume-set!
    (lambda (_%$obj304055%_ _%resume304057%_)
      (let* ((_%$obj304070%_
              (let ((_%val304067%_ _%$obj304055%_))
                (if (##structure-direct-instance-of?
                     _%val304067%_
                     'gxc#flow-abort::t)
                    _%val304067%_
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
                         _%val304067%_))
                      '#!void))))
             (_%resume304083%_
              (let ((_%val304075%_ _%resume304057%_))
                (if (or (not _%val304075%_) (fixnum? _%val304075%_))
                    _%val304075%_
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
                         _%val304075%_))
                      '#!void)))))
        (gxc#__flow-abort-resume-set! _%$obj304070%_ _%resume304083%_))))
  (define gxc#lower-flow-graph
    (lambda (_%stx303506%_)
      (letrec* ((_%blocks303509%_ '())
                (_%serial303513%_ '0)
                (_%block303514%_
                 (lambda (_%expression304022%_ _%exit304023%_ _%source304024%_)
                   (let ((_%id304026%_ _%serial303513%_))
                     (set! _%serial303513%_ (+ _%serial303513%_ '1))
                     (set! _%blocks303509%_
                           (cons (let* ((_%id304028%_ _%id304026%_)
                                        (_%expression304031%_
                                         _%expression304022%_)
                                        (_%exit304034%_ _%exit304023%_)
                                        (_%source304037%_ _%source304024%_)
                                        (_%id304044%_
                                         (let ((_%val304041%_ _%id304028%_))
                                           (if (fixnum? _%val304041%_)
                                               _%val304041%_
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
                                                    _%val304041%_))
                                                 '#!void)))))
                                   (gxc#__make-flow-block
                                    _%id304044%_
                                    _%expression304031%_
                                    _%exit304034%_
                                    _%source304037%_))
                                 _%blocks303509%_))
                     _%id304026%_)))
                (_%__lower303516%_
                 (lambda (_%expr303599%_ _%next303600%_)
                   (let* ((_%next303609%_ _%next303600%_)
                          (_%__stx304819304820%_ _%expr303599%_)
                          (_%$%g303624303675%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx304819304820%_)))))
                     (let ((_%__kont304821304822%_
                            (lambda (_%$%g303626303965%_ _%$%g303627303966%_)
                              (let _%loop303982%_ ((_%rest303984%_
                                                    (reverse (cons _%$%g303627303966%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ((__tmp305002
                                  (lambda (_%$%g304011304014%_
                                           _%$%g304012304016%_)
                                    (cons _%$%g304011304014%_
                                          _%$%g304012304016%_))))
                             (##fast-call
                              foldr__0
                              __tmp305002
                              '()
                              _%$%g303626303965%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%next303985%_
                                                    _%next303609%_))
                                (if (null? _%rest303984%_)
                                    _%next303985%_
                                    (let ((__tmp305001 (cdr _%rest303984%_))
                                          (__tmp305000
                                           (let* ((_%expr303987%_
                                                   (car _%rest303984%_))
                                                  (_%next303990%_
                                                   _%next303985%_)
                                                  (_%next304002%_
                                                   (let ((_%val303994%_
                                                          _%next303990%_))
                                                     (if (or (not _%val303994%_)
                                                             (fixnum? _%val303994%_))
                                                         _%val303994%_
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
                      _%val303994%_))
                   '#!void)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (declare (not safe))
                                             (_%__lower303516%_
                                              _%expr303987%_
                                              _%next304002%_))))
                                      (declare (not safe))
                                      (_%loop303982%_
                                       __tmp305001
                                       __tmp305000))))))
                           (_%__kont304825304826%_
                            (lambda (_%$%g303643303808%_
                                     _%$%g303644303809%_
                                     _%$%g303645303810%_)
                              (let* ((_%K303850%_
                                      (let* ((_%expr303827%_
                                              _%$%g303644303809%_)
                                             (_%next303830%_ _%next303609%_)
                                             (_%next303842%_ _%next303830%_))
                                        (declare (not safe))
                                        (_%__lower303516%_
                                         _%expr303827%_
                                         _%next303842%_)))
                                     (_%E303875%_
                                      (let* ((_%expr303852%_
                                              _%$%g303643303808%_)
                                             (_%next303855%_ _%next303609%_)
                                             (_%next303867%_ _%next303855%_))
                                        (declare (not safe))
                                        (_%__lower303516%_
                                         _%expr303852%_
                                         _%next303867%_)))
                                     (__tmp305003
                                      (let* ((_%test303878%_
                                              _%$%g303645303810%_)
                                             (_%consequent303881%_ _%K303850%_)
                                             (_%alternate303884%_ _%E303875%_)
                                             (_%join303887%_ _%next303609%_)
                                             (_%consequent303894%_
                                              (let ((_%val303891%_
                                                     _%consequent303881%_))
                                                (if (fixnum? _%val303891%_)
                                                    _%val303891%_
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
                                                         _%val303891%_))
                                                      '#!void))))
                                             (_%alternate303907%_
                                              (let ((_%val303904%_
                                                     _%alternate303884%_))
                                                (if (fixnum? _%val303904%_)
                                                    _%val303904%_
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
                                                         _%val303904%_))
                                                      '#!void))))
                                             (_%join303918%_ _%join303887%_))
                                        (gxc#__make-flow-branch
                                         _%test303878%_
                                         _%consequent303894%_
                                         _%alternate303907%_
                                         _%join303918%_))))
                                (declare (not safe))
                                (_%block303514%_
                                 '#f
                                 __tmp305003
                                 _%expr303599%_))))
                           (_%__kont304827304828%_
                            (lambda (_%$%g303658303737%_)
                              (let ((__tmp305004
                                     (let* ((_%resume303752%_ _%next303609%_)
                                            (_%resume303764%_
                                             _%resume303752%_))
                                       (gxc#__make-flow-abort
                                        _%resume303764%_))))
                                (declare (not safe))
                                (_%block303514%_
                                 _%expr303599%_
                                 __tmp305004
                                 _%expr303599%_))))
                           (_%__kont304829304830%_
                            (lambda ()
                              (let ((__tmp305005
                                     (if _%next303609%_
                                         (let* ((_%target303682%_
                                                 _%next303609%_)
                                                (_%target303689%_
                                                 (let ((_%val303686%_
                                                        _%target303682%_))
                                                   _%val303686%_)))
                                           (gxc#__make-flow-next
                                            _%target303689%_))
                                         (##structure gxc#flow-return::t))))
                                (declare (not safe))
                                (_%block303514%_
                                 _%expr303599%_
                                 __tmp305005
                                 _%expr303599%_)))))
                       (let* ((_%__match304892304893%_
                               (lambda (_%$%e303659303705%_
                                        _%$%hd303660303708%_
                                        _%$%tl303661303710%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#begin-annotation
                                        _%$%hd303660303708%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl303661303710%_))
                                         (let ((_%$%e303662303713%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl303661303710%_))))
                                           (let ((_%$%tl303664303718%_
                                                  (##cdr _%$%e303662303713%_))
                                                 (_%$%hd303663303716%_
                                                  (##car _%$%e303662303713%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd303663303716%_))
                                                 (let ((_%$%e303665303721%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd303663303716%_))))
                                                   (let ((_%$%tl303667303726%_
                                                          (##cdr _%$%e303665303721%_))
                                                         (_%$%hd303666303724%_
                                                          (##car _%$%e303665303721%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#identifier?
                                                            _%$%hd303666303724%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-eq?
                                                                '@abort
                                                                _%$%hd303666303724%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-null? _%$%tl303667303726%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl303664303718%_))
                             (let ((_%$%e303668303729%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl303664303718%_))))
                               (let ((_%$%tl303670303734%_
                                      (##cdr _%$%e303668303729%_))
                                     (_%$%hd303669303732%_
                                      (##car _%$%e303668303729%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl303670303734%_))
                                     (_%__kont304827304828%_
                                      _%$%hd303669303732%_)
                                     (_%__kont304829304830%_))))
                             (_%__kont304829304830%_))
                         (_%__kont304829304830%_))
                     (_%__kont304829304830%_))
                 (_%__kont304829304830%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont304829304830%_))))
                                         (_%__kont304829304830%_))
                                     (_%__kont304829304830%_))))
                              (_%__match304862304863%_
                               (lambda (_%$%e303646303776%_
                                        _%$%hd303647303779%_
                                        _%$%tl303648303781%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#if
                                        _%$%hd303647303779%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl303648303781%_))
                                         (let ((_%$%e303649303784%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl303648303781%_))))
                                           (let ((_%$%tl303651303789%_
                                                  (##cdr _%$%e303649303784%_))
                                                 (_%$%hd303650303787%_
                                                  (##car _%$%e303649303784%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl303651303789%_))
                                                 (let ((_%$%e303652303792%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl303651303789%_))))
                                                   (let ((_%$%tl303654303797%_
                                                          (##cdr _%$%e303652303792%_))
                                                         (_%$%hd303653303795%_
                                                          (##car _%$%e303652303792%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%tl303654303797%_))
                                                         (let ((_%$%e303655303800%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%tl303654303797%_))))
                   (let ((_%$%tl303657303805%_ (##cdr _%$%e303655303800%_))
                         (_%$%hd303656303803%_ (##car _%$%e303655303800%_)))
                     (if (let ()
                           (##fast-call gx#stx-null? _%$%tl303657303805%_))
                         (_%__kont304825304826%_
                          _%$%hd303656303803%_
                          _%$%hd303653303795%_
                          _%$%hd303650303787%_)
                         (_%__kont304829304830%_))))
                 (_%__kont304829304830%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont304829304830%_))))
                                         (_%__kont304829304830%_))
                                     (_%__match304892304893%_
                                      _%$%e303646303776%_
                                      _%$%hd303647303779%_
                                      _%$%tl303648303781%_))))
                              (_%__match304854304855%_
                               (lambda (_%$%e303628303927%_
                                        _%$%hd303629303930%_
                                        _%$%tl303630303932%_
                                        _%$%e303631303935%_
                                        _%$%hd303632303938%_
                                        _%$%tl303633303940%_
                                        _%__splice304823304824%_
                                        _%$%target303634303943%_
                                        _%$%tl303636303945%_)
                                 (letrec ((_%$%loop303637303948%_
                                           (lambda (_%$%hd303635303951%_
                                                    _%$%rest303641303953%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd303635303951%_))
                                                 (let ((_%$%e303638303955%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd303635303951%_))))
                                                   (let ((_%$%lp-tl303640303960%_
                                                          (##cdr _%$%e303638303955%_))
                                                         (_%$%lp-hd303639303958%_
                                                          (##car _%$%e303638303955%_)))
                                                     (let ((__tmp305006
                                                            (cons _%$%lp-hd303639303958%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%rest303641303953%_)))
               (declare (not safe))
               (_%$%loop303637303948%_ _%$%lp-tl303640303960%_ __tmp305006))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%rest303642303963%_
                                                        (reverse _%$%rest303641303953%_)))
                                                   (_%__kont304821304822%_
                                                    _%$%rest303642303963%_
                                                    _%$%hd303632303938%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop303637303948%_
                                      _%$%target303634303943%_
                                      '()))))))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair?
                                _%__stx304819304820%_))
                             (let ((_%$%e303628303927%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%__stx304819304820%_))))
                               (let ((_%$%tl303630303932%_
                                      (##cdr _%$%e303628303927%_))
                                     (_%$%hd303629303930%_
                                      (##car _%$%e303628303927%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd303629303930%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#begin
                                            _%$%hd303629303930%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl303630303932%_))
                                             (let ((_%$%e303631303935%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl303630303932%_))))
                                               (let ((_%$%tl303633303940%_
                                                      (##cdr _%$%e303631303935%_))
                                                     (_%$%hd303632303938%_
                                                      (##car _%$%e303631303935%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair/null?
                                                        _%$%tl303633303940%_))
                                                     (let ((_%__splice304823304824%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#syntax-split-splice->vector
                                                               _%$%tl303633303940%_
                                                               '0))))
                                                       (let ((_%$%tl303636303945%_
                                                              (##vector-ref
                                                               _%__splice304823304824%_
                                                               '1))
                                                             (_%$%target303634303943%_
                                                              (##vector-ref
                                                               _%__splice304823304824%_
                                                               '0)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl303636303945%_))
                                                             (_%__match304854304855%_
                                                              _%$%e303628303927%_
                                                              _%$%hd303629303930%_
                                                              _%$%tl303630303932%_
                                                              _%$%e303631303935%_
                                                              _%$%hd303632303938%_
                                                              _%$%tl303633303940%_
                                                              _%__splice304823304824%_
                                                              _%$%target303634303943%_
                                                              _%$%tl303636303945%_)
                                                             (_%__kont304829304830%_))))
                                                     (_%__kont304829304830%_))))
                                             (_%__kont304829304830%_))
                                         (_%__match304862304863%_
                                          _%$%e303628303927%_
                                          _%$%hd303629303930%_
                                          _%$%tl303630303932%_))
                                     (_%__kont304829304830%_))))
                             (_%__kont304829304830%_)))))))
                (_%lower303517%_
                 (lambda (_%expr303569%_ _%next303570%_)
                   (let ((_%next303587%_
                          (let ((_%val303579%_ _%next303570%_))
                            (if (or (not _%val303579%_)
                                    (fixnum? _%val303579%_))
                                _%val303579%_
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
                                     _%val303579%_))
                                  '#!void)))))
                     (declare (not safe))
                     (_%__lower303516%_ _%expr303569%_ _%next303587%_)))))
        (let* ((_%entry303541%_
                (let* ((_%expr303519%_ _%stx303506%_)
                       (_%next303522%_ '#f)
                       (_%next303534%_ _%next303522%_))
                  (declare (not safe))
                  (_%__lower303516%_ _%expr303519%_ _%next303534%_)))
               (_%entry303543%_ _%entry303541%_)
               (_%blocks303546%_ (reverse! _%blocks303509%_))
               (_%entry303553%_
                (let ((_%val303550%_ _%entry303543%_))
                  (if (fixnum? _%val303550%_)
                      _%val303550%_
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
                           _%val303550%_))
                        '#!void))))
               (_%blocks303565%_ _%blocks303546%_))
          (gxc#__make-flow-graph _%entry303553%_ _%blocks303565%_)))))
  (define gxc#__flow-block-normal-successors
    (lambda (_%block303416%_)
      (let ((_%val303496%_
             (let* ((_%block303425%_ _%block303416%_)
                    (_%exit303437%_
                     (##unchecked-structure-ref _%block303425%_ '3 '#f '#f)))
               (if (##structure-direct-instance-of?
                    _%exit303437%_
                    'gxc#flow-next::t)
                   (let ((_%exit303443%_
                          (let ((_%val303440%_ _%exit303437%_))
                            _%val303440%_)))
                     (list (##unchecked-structure-ref
                            _%exit303443%_
                            '1
                            '#f
                            '#f)))
                   (if (##structure-direct-instance-of?
                        _%exit303437%_
                        'gxc#flow-branch::t)
                       (let ((_%exit303453%_
                              (let ((_%val303450%_ _%exit303437%_))
                                _%val303450%_)))
                         (list (##unchecked-structure-ref
                                _%exit303453%_
                                '2
                                '#f
                                '#f)
                               (##unchecked-structure-ref
                                _%exit303453%_
                                '3
                                '#f
                                '#f)))
                       (if (or (##structure-direct-instance-of?
                                _%exit303437%_
                                'gxc#flow-return::t)
                               (##structure-direct-instance-of?
                                _%exit303437%_
                                'gxc#flow-abort::t))
                           '()
                           (let* ((_%where303462%_
                                   '"\"gerbil/compiler/optimize-flow.ss\"@60.17-60.45")
                                  (_%origin303465%_
                                   'flow-block-normal-successors)
                                  (_%message303468%_ '"invalid flow exit")
                                  (_%irritants303471%_
                                   (cons _%exit303437%_ '()))
                                  (_%message303478%_
                                   (let ((_%val303475%_ _%message303468%_))
                                     _%val303475%_))
                                  (_%irritants303492%_ _%irritants303471%_))
                             (##fast-call
                              gxc#__raise-compiler-bug
                              _%where303462%_
                              _%origin303465%_
                              _%message303478%_
                              _%irritants303492%_))))))))
        (if (let () (##fast-call list-of?__1 true _%val303496%_))
            _%val303496%_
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
                 _%val303496%_))
              '#!void)))))
  (define gxc#flow-block-normal-successors
    (lambda (_%block303387%_)
      (let ((_%block303399%_
             (let ((_%val303396%_ _%block303387%_))
               (if (##structure-direct-instance-of?
                    _%val303396%_
                    'gxc#flow-block::t)
                   _%val303396%_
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
                        _%val303396%_))
                     '#!void)))))
        (gxc#__flow-block-normal-successors _%block303399%_))))
  (define gxc#__flow-graph->syntax
    (lambda (_%graph302175%_)
      (let ((_%graph302184%_ _%graph302175%_))
        (let ((_%blocks302196%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%seen302197%_
               (let () (declare (not safe)) (make-hash-table-eq))))
          (letrec ((_%__lookup302203%_
                    (lambda (_%id303294%_)
                      (let* ((_%id303303%_ _%id303294%_)
                             (_%val303384%_
                              (let ((_%$e303347%_
                                     (let* ((_%h303321%_ _%blocks302196%_)
                                            (_%key303324%_ _%id303303%_)
                                            (_%key303345%_
                                             (let ((_%owner303337%_
                                                    _%h303321%_)
                                                   (_%candidate303339%_
                                                    _%key303324%_))
                                               _%candidate303339%_)))
                                       (##fast-call
                                        __hash-get
                                        _%h303321%_
                                        _%key303345%_))))
                                (if _%$e303347%_
                                    _%$e303347%_
                                    (let* ((_%where303350%_
                                            '"\"gerbil/compiler/optimize-flow.ss\"@70.40-70.46")
                                           (_%origin303353%_ 'lookup)
                                           (_%message303356%_
                                            '"missing flow block")
                                           (_%irritants303359%_
                                            (cons _%id303303%_ '()))
                                           (_%message303366%_
                                            (let ((_%val303363%_
                                                   _%message303356%_))
                                              _%val303363%_))
                                           (_%irritants303380%_
                                            _%irritants303359%_))
                                      (##fast-call
                                       gxc#__raise-compiler-bug
                                       _%where303350%_
                                       _%origin303353%_
                                       _%message303366%_
                                       _%irritants303380%_))))))
                        (if (##structure-direct-instance-of?
                             _%val303384%_
                             'gxc#flow-block::t)
                            _%val303384%_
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
                                 _%val303384%_))
                              '#!void)))))
                   (_%lookup302204%_
                    (lambda (_%id303270%_)
                      (let ((_%id303282%_
                             (let ((_%val303279%_ _%id303270%_))
                               (if (fixnum? _%val303279%_)
                                   _%val303279%_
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
                                        _%val303279%_))
                                     '#!void)))))
                        (declare (not safe))
                        (_%__lookup302203%_ _%id303282%_))))
                   (_%wrap302205%_
                    (lambda (_%form303267%_ _%source303268%_)
                      (let ()
                        (##fast-call
                         gxc#xform-wrap-source
                         _%form303267%_
                         _%source303268%_))))
                   (_%__sequence302207%_
                    (lambda (_%expression303211%_
                             _%next303212%_
                             _%stop303213%_
                             _%source303214%_)
                      (let* ((_%next303223%_ _%next303212%_)
                             (_%stop303228%_ _%stop303213%_))
                        (if (eqv? _%next303223%_ _%stop303228%_)
                            _%expression303211%_
                            (let ((__tmp305007
                                   (cons '%#begin
                                         (cons _%expression303211%_
                                               (cons (let* ((_%id303238%_
                                                             _%next303223%_)
                                                            (_%stop303241%_
                                                             _%stop303228%_)
                                                            (_%id303248%_
                                                             (let ((_%val303245%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%id303238%_))
                       (if (fixnum? _%val303245%_)
                           _%val303245%_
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
                                _%val303245%_))
                             '#!void))))
                    (_%stop303263%_ _%stop303241%_))
               (declare (not safe))
               (_%__region302210%_ _%id303248%_ _%stop303263%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '())))))
                              (##fast-call
                               gxc#xform-wrap-source
                               __tmp305007
                               _%source303214%_))))))
                   (_%sequence302208%_
                    (lambda (_%expression303168%_
                             _%next303169%_
                             _%stop303170%_
                             _%source303171%_)
                      (let* ((_%next303188%_
                              (let ((_%val303180%_ _%next303169%_))
                                (if (or (not _%val303180%_)
                                        (fixnum? _%val303180%_))
                                    _%val303180%_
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
                                         _%val303180%_))
                                      '#!void))))
                             (_%stop303201%_
                              (let ((_%val303193%_ _%stop303170%_))
                                (if (or (not _%val303193%_)
                                        (fixnum? _%val303193%_))
                                    _%val303193%_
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
                                         _%val303193%_))
                                      '#!void)))))
                        (declare (not safe))
                        (_%__sequence302207%_
                         _%expression303168%_
                         _%next303188%_
                         _%stop303201%_
                         _%source303171%_))))
                   (_%__region302210%_
                    (lambda (_%id302517%_ _%stop302518%_)
                      (let* ((_%id302527%_ _%id302517%_)
                             (_%stop302532%_ _%stop302518%_))
                        (if (eqv? _%id302527%_ _%stop302532%_)
                            (let* ((_%where302542%_
                                    '"\"gerbil/compiler/optimize-flow.ss\"@78.14-78.20")
                                   (_%origin302545%_ 'region)
                                   (_%message302548%_ '"empty flow region")
                                   (_%irritants302551%_
                                    (cons _%id302527%_ '()))
                                   (_%message302558%_
                                    (let ((_%val302555%_ _%message302548%_))
                                      _%val302555%_))
                                   (_%irritants302572%_ _%irritants302551%_))
                              (##fast-call
                               gxc#__raise-compiler-bug
                               _%where302542%_
                               _%origin302545%_
                               _%message302558%_
                               _%irritants302572%_))
                            '#!void)
                        (let* ((_%block302589%_
                                (let* ((_%id302576%_ _%id302527%_)
                                       (_%id302583%_
                                        (let ((_%val302580%_ _%id302576%_))
                                          _%val302580%_)))
                                  (declare (not safe))
                                  (_%__lookup302203%_ _%id302583%_)))
                               (_%block302594%_
                                (let ((_%val302591%_ _%block302589%_))
                                  _%val302591%_)))
                          (let ((_%expression302598%_
                                 (##unchecked-structure-ref
                                  _%block302594%_
                                  '2
                                  '#f
                                  '#f))
                                (_%exit302599%_
                                 (##unchecked-structure-ref
                                  _%block302594%_
                                  '3
                                  '#f
                                  '#f))
                                (_%source302600%_
                                 (##unchecked-structure-ref
                                  _%block302594%_
                                  '4
                                  '#f
                                  '#f)))
                            (if (let* ((_%h302608%_ _%seen302197%_)
                                       (_%key302611%_ _%id302527%_)
                                       (_%key302632%_
                                        (let ((_%owner302624%_ _%h302608%_)
                                              (_%candidate302626%_
                                               _%key302611%_))
                                          _%candidate302626%_)))
                                  (##fast-call
                                   __hash-get
                                   _%h302608%_
                                   _%key302632%_))
                                (let* ((_%where302634%_
                                        '"\"gerbil/compiler/optimize-flow.ss\"@82.18-82.24")
                                       (_%origin302637%_ 'region)
                                       (_%message302640%_
                                        '"cyclic or shared flow region")
                                       (_%irritants302643%_
                                        (cons _%id302527%_ '()))
                                       (_%message302650%_
                                        (let ((_%val302647%_
                                               _%message302640%_))
                                          _%val302647%_))
                                       (_%irritants302663%_
                                        _%irritants302643%_))
                                  (##fast-call
                                   gxc#__raise-compiler-bug
                                   _%where302634%_
                                   _%origin302637%_
                                   _%message302650%_
                                   _%irritants302663%_))
                                '#!void)
                            (let* ((_%h302672%_ _%seen302197%_)
                                   (_%key302675%_ _%id302527%_)
                                   (_%value302678%_ '#t)
                                   (_%key302700%_
                                    (let ((_%owner302692%_ _%h302672%_)
                                          (_%candidate302694%_ _%key302675%_))
                                      _%candidate302694%_))
                                   (_%value302710%_
                                    (let ((_%owner302702%_ _%h302672%_)
                                          (_%candidate302704%_
                                           _%value302678%_))
                                      _%candidate302704%_)))
                              (##fast-call
                               __hash-put!
                               _%h302672%_
                               _%key302700%_
                               _%value302710%_))
                            (if (##structure-direct-instance-of?
                                 _%exit302599%_
                                 'gxc#flow-branch::t)
                                (let ()
                                  (if _%expression302598%_
                                      (let* ((_%where302713%_
                                              '"\"gerbil/compiler/optimize-flow.ss\"@86.35-86.41")
                                             (_%origin302716%_ 'region)
                                             (_%message302719%_
                                              '"branch block has an expression")
                                             (_%irritants302722%_
                                              (cons _%id302527%_ '()))
                                             (_%message302729%_
                                              (let ((_%val302726%_
                                                     _%message302719%_))
                                                _%val302726%_))
                                             (_%irritants302743%_
                                              _%irritants302722%_))
                                        (##fast-call
                                         gxc#__raise-compiler-bug
                                         _%where302713%_
                                         _%origin302716%_
                                         _%message302729%_
                                         _%irritants302743%_))
                                      '#!void)
                                  (let* ((_%exit302750%_
                                          (let ((_%val302747%_ _%exit302599%_))
                                            _%val302747%_))
                                         (_%join302753%_
                                          (##unchecked-structure-ref
                                           _%exit302750%_
                                           '4
                                           '#f
                                           '#f))
                                         (_%K302784%_
                                          (let* ((_%id302756%_
                                                  (##unchecked-structure-ref
                                                   _%exit302750%_
                                                   '2
                                                   '#f
                                                   '#f))
                                                 (_%stop302759%_
                                                  _%join302753%_)
                                                 (_%id302766%_
                                                  (let ((_%val302763%_
                                                         _%id302756%_))
                                                    _%val302763%_))
                                                 (_%stop302780%_
                                                  _%stop302759%_))
                                            (declare (not safe))
                                            (_%__region302210%_
                                             _%id302766%_
                                             _%stop302780%_)))
                                         (_%E302815%_
                                          (let* ((_%id302786%_
                                                  (##unchecked-structure-ref
                                                   _%exit302750%_
                                                   '3
                                                   '#f
                                                   '#f))
                                                 (_%stop302789%_
                                                  _%join302753%_)
                                                 (_%id302796%_
                                                  (let ((_%val302793%_
                                                         _%id302786%_))
                                                    _%val302793%_))
                                                 (_%stop302811%_
                                                  _%stop302789%_))
                                            (declare (not safe))
                                            (_%__region302210%_
                                             _%id302796%_
                                             _%stop302811%_)))
                                         (_%branch302817%_
                                          (let ((__tmp305008
                                                 (cons '%#if
                                                       (cons (##unchecked-structure-ref
                                                              _%exit302750%_
                                                              '1
                                                              '#f
                                                              '#f)
                                                             (cons _%K302784%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%E302815%_ '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (##fast-call
                                             gxc#xform-wrap-source
                                             __tmp305008
                                             _%source302600%_)))
                                         (_%expression302820%_
                                          _%branch302817%_)
                                         (_%next302823%_ _%join302753%_)
                                         (_%stop302826%_ _%stop302532%_)
                                         (_%source302829%_ _%source302600%_)
                                         (_%next302841%_ _%next302823%_)
                                         (_%stop302860%_ _%stop302826%_))
                                    (declare (not safe))
                                    (_%__sequence302207%_
                                     _%expression302820%_
                                     _%next302841%_
                                     _%stop302860%_
                                     _%source302829%_)))
                                (let ()
                                  (if _%expression302598%_
                                      '#!void
                                      (let* ((_%where302865%_
                                              '"\"gerbil/compiler/optimize-flow.ss\"@94.37-94.43")
                                             (_%origin302868%_ 'region)
                                             (_%message302871%_
                                              '"flow block has no expression")
                                             (_%irritants302874%_
                                              (cons _%id302527%_ '()))
                                             (_%message302881%_
                                              (let ((_%val302878%_
                                                     _%message302871%_))
                                                _%val302878%_))
                                             (_%irritants302895%_
                                              _%irritants302874%_))
                                        (##fast-call
                                         gxc#__raise-compiler-bug
                                         _%where302865%_
                                         _%origin302868%_
                                         _%message302881%_
                                         _%irritants302895%_)))
                                  (if (##structure-direct-instance-of?
                                       _%exit302599%_
                                       'gxc#flow-return::t)
                                      (let ()
                                        (if _%stop302532%_
                                            (let* ((_%where302900%_
                                                    '"\"gerbil/compiler/optimize-flow.ss\"@97.31-97.37")
                                                   (_%origin302903%_ 'region)
                                                   (_%message302906%_
                                                    '"return before flow join")
                                                   (_%irritants302909%_
                                                    (cons _%id302527%_
                                                          (cons _%stop302532%_
                                                                '())))
                                                   (_%message302916%_
                                                    (let ((_%val302913%_
                                                           _%message302906%_))
                                                      _%val302913%_))
                                                   (_%irritants302930%_
                                                    _%irritants302909%_))
                                              (##fast-call
                                               gxc#__raise-compiler-bug
                                               _%where302900%_
                                               _%origin302903%_
                                               _%message302916%_
                                               _%irritants302930%_))
                                            '#!void)
                                        _%expression302598%_)
                                      (if (##structure-direct-instance-of?
                                           _%exit302599%_
                                           'gxc#flow-next::t)
                                          (let* ((_%exit302938%_
                                                  (let ((_%val302935%_
                                                         _%exit302599%_))
                                                    _%val302935%_))
                                                 (_%expression302942%_
                                                  _%expression302598%_)
                                                 (_%next302945%_
                                                  (##unchecked-structure-ref
                                                   _%exit302938%_
                                                   '1
                                                   '#f
                                                   '#f))
                                                 (_%stop302948%_
                                                  _%stop302532%_)
                                                 (_%source302951%_
                                                  _%source302600%_)
                                                 (_%next302963%_
                                                  _%next302945%_)
                                                 (_%stop302979%_
                                                  _%stop302948%_))
                                            (declare (not safe))
                                            (_%__sequence302207%_
                                             _%expression302942%_
                                             _%next302963%_
                                             _%stop302979%_
                                             _%source302951%_))
                                          (if (##structure-direct-instance-of?
                                               _%exit302599%_
                                               'gxc#flow-abort::t)
                                              (let ()
                                                (if (let* ((_%__stx304923304924%_
                                                            _%expression302598%_)
                                                           (_%$%g302985303003%_
                                                            (lambda ()
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#raise-syntax-error
                         '#f
                         '"Bad syntax; invalid match target"
                         _%__stx304923304924%_)))))
              (let ((_%__kont304925304926%_ (lambda () '#t))
                    (_%__kont304927304928%_ (lambda () '#f)))
                (if (let () (##fast-call gx#stx-pair? _%__stx304923304924%_))
                    (let ((_%$%e302987303015%_
                           (let ()
                             (##fast-call gx#stx-e _%__stx304923304924%_))))
                      (let ((_%$%tl302989303020%_ (##cdr _%$%e302987303015%_))
                            (_%$%hd302988303018%_ (##car _%$%e302987303015%_)))
                        (if (let ()
                              (##fast-call
                               gx#identifier?
                               _%$%hd302988303018%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-eq?
                                   '%#begin-annotation
                                   _%$%hd302988303018%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl302989303020%_))
                                    (let ((_%$%e302990303023%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl302989303020%_))))
                                      (let ((_%$%tl302992303028%_
                                             (##cdr _%$%e302990303023%_))
                                            (_%$%hd302991303026%_
                                             (##car _%$%e302990303023%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd302991303026%_))
                                            (let ((_%$%e302993303031%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd302991303026%_))))
                                              (let ((_%$%tl302995303036%_
                                                     (##cdr _%$%e302993303031%_))
                                                    (_%$%hd302994303034%_
                                                     (##car _%$%e302993303031%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd302994303034%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '@abort
                                                           _%$%hd302994303034%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl302995303036%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl302992303028%_))
                        (let ((_%$%e302996303039%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl302992303028%_))))
                          (let ((_%$%tl302998303044%_
                                 (##cdr _%$%e302996303039%_))
                                (_%$%hd302997303042%_
                                 (##car _%$%e302996303039%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl302998303044%_))
                                (_%__kont304925304926%_)
                                (_%__kont304927304928%_))))
                        (_%__kont304927304928%_))
                    (_%__kont304927304928%_))
                (_%__kont304927304928%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont304927304928%_))))
                                            (_%__kont304927304928%_))))
                                    (_%__kont304927304928%_))
                                (_%__kont304927304928%_))
                            (_%__kont304927304928%_))))
                    (_%__kont304927304928%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#!void
                                                    (let* ((_%where303052%_
                                                            '"\"gerbil/compiler/optimize-flow.ss\"@106.22-106.28")
                                                           (_%origin303055%_
                                                            'region)
                                                           (_%message303058%_
                                                            '"flow abort lacks nonreturn evidence")
                                                           (_%irritants303061%_
                                                            (cons _%id302527%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
                   (_%message303068%_
                    (let ((_%val303065%_ _%message303058%_)) _%val303065%_))
                   (_%irritants303082%_ _%irritants303061%_))
              (##fast-call
               gxc#__raise-compiler-bug
               _%where303052%_
               _%origin303055%_
               _%message303068%_
               _%irritants303082%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let* ((_%exit303089%_
                                                        (let ((_%val303086%_
                                                               _%exit302599%_))
                                                          _%val303086%_))
                                                       (_%expression303092%_
                                                        _%expression302598%_)
                                                       (_%next303095%_
                                                        (##unchecked-structure-ref
                                                         _%exit303089%_
                                                         '1
                                                         '#f
                                                         '#f))
                                                       (_%stop303098%_
                                                        _%stop302532%_)
                                                       (_%source303101%_
                                                        _%source302600%_)
                                                       (_%next303113%_
                                                        _%next303095%_)
                                                       (_%stop303129%_
                                                        _%stop303098%_))
                                                  (declare (not safe))
                                                  (_%__sequence302207%_
                                                   _%expression303092%_
                                                   _%next303113%_
                                                   _%stop303129%_
                                                   _%source303101%_)))
                                              (let* ((_%where303134%_
                                                      '"\"gerbil/compiler/optimize-flow.ss\"@109.25-109.31")
                                                     (_%origin303137%_ 'region)
                                                     (_%message303140%_
                                                      '"invalid flow exit")
                                                     (_%irritants303143%_
                                                      (cons _%exit302599%_
                                                            '()))
                                                     (_%message303150%_
                                                      (let ((_%val303147%_
                                                             _%message303140%_))
                                                        _%val303147%_))
                                                     (_%irritants303164%_
                                                      _%irritants303143%_))
                                                (##fast-call
                                                 gxc#__raise-compiler-bug
                                                 _%where303134%_
                                                 _%origin303137%_
                                                 _%message303150%_
                                                 _%irritants303164%_))))))))))))
                   (_%region302211%_
                    (lambda (_%id302481%_ _%stop302482%_)
                      (let* ((_%id302494%_
                              (let ((_%val302491%_ _%id302481%_))
                                (if (fixnum? _%val302491%_)
                                    _%val302491%_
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
                                         _%val302491%_))
                                      '#!void))))
                             (_%stop302507%_
                              (let ((_%val302499%_ _%stop302482%_))
                                (if (or (not _%val302499%_)
                                        (fixnum? _%val302499%_))
                                    _%val302499%_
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
                                         _%val302499%_))
                                      '#!void)))))
                        (declare (not safe))
                        (_%__region302210%_ _%id302494%_ _%stop302507%_)))))
            (for-each
             (lambda (_%block302213%_)
               (let* ((_%block302225%_
                       (let ((_%val302222%_ _%block302213%_))
                         (if (##structure-direct-instance-of?
                              _%val302222%_
                              'gxc#flow-block::t)
                             _%val302222%_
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
                                  _%val302222%_))
                               '#!void))))
                      (_%id302237%_
                       (##unchecked-structure-ref _%block302225%_ '1 '#f '#f)))
                 (if (##fx< _%id302237%_ '0)
                     (let* ((_%where302241%_
                             '"\"gerbil/compiler/optimize-flow.ss\"@113.31-113.49")
                            (_%origin302244%_ 'flow-graph->syntax)
                            (_%message302247%_ '"invalid flow block id")
                            (_%irritants302250%_ (cons _%id302237%_ '()))
                            (_%message302257%_
                             (let ((_%val302254%_ _%message302247%_))
                               _%val302254%_))
                            (_%irritants302270%_ _%irritants302250%_))
                       (##fast-call
                        gxc#__raise-compiler-bug
                        _%where302241%_
                        _%origin302244%_
                        _%message302257%_
                        _%irritants302270%_))
                     '#!void)
                 (if (let* ((_%h302279%_ _%blocks302196%_)
                            (_%key302282%_ _%id302237%_)
                            (_%key302303%_
                             (let ((_%owner302295%_ _%h302279%_)
                                   (_%candidate302297%_ _%key302282%_))
                               _%candidate302297%_)))
                       (##fast-call __hash-get _%h302279%_ _%key302303%_))
                     (let* ((_%where302305%_
                             '"\"gerbil/compiler/optimize-flow.ss\"@114.43-114.61")
                            (_%origin302308%_ 'flow-graph->syntax)
                            (_%message302311%_ '"duplicate flow block")
                            (_%irritants302314%_ (cons _%id302237%_ '()))
                            (_%message302321%_
                             (let ((_%val302318%_ _%message302311%_))
                               _%val302318%_))
                            (_%irritants302334%_ _%irritants302314%_))
                       (##fast-call
                        gxc#__raise-compiler-bug
                        _%where302305%_
                        _%origin302308%_
                        _%message302321%_
                        _%irritants302334%_))
                     '#!void)
                 (let* ((_%h302343%_ _%blocks302196%_)
                        (_%key302346%_ _%id302237%_)
                        (_%value302349%_ _%block302225%_)
                        (_%key302371%_
                         (let ((_%owner302363%_ _%h302343%_)
                               (_%candidate302365%_ _%key302346%_))
                           _%candidate302365%_))
                        (_%value302381%_
                         (let ((_%owner302373%_ _%h302343%_)
                               (_%candidate302375%_ _%value302349%_))
                           _%candidate302375%_)))
                   (##fast-call
                    __hash-put!
                    _%h302343%_
                    _%key302371%_
                    _%value302381%_))))
             (##unchecked-structure-ref _%graph302184%_ '2 '#f '#f))
            (let ((_%result302411%_
                   (let* ((_%id302383%_
                           (##unchecked-structure-ref
                            _%graph302184%_
                            '1
                            '#f
                            '#f))
                          (_%stop302386%_ '#f)
                          (_%id302393%_
                           (let ((_%val302390%_ _%id302383%_)) _%val302390%_))
                          (_%stop302407%_ _%stop302386%_))
                     (declare (not safe))
                     (_%__region302210%_ _%id302393%_ _%stop302407%_))))
              (if (##fx= (let ((_%h302419%_ _%seen302197%_))
                           (##fast-call __hash-length _%h302419%_))
                         (let ((_%h302436%_ _%blocks302196%_))
                           (##fast-call __hash-length _%h302436%_)))
                  '#!void
                  (let* ((_%where302448%_
                          '"\"gerbil/compiler/optimize-flow.ss\"@119.14-119.32")
                         (_%origin302451%_ 'flow-graph->syntax)
                         (_%message302454%_ '"orphan flow blocks")
                         (_%irritants302457%_ (cons _%graph302184%_ '()))
                         (_%message302464%_
                          (let ((_%val302461%_ _%message302454%_))
                            _%val302461%_))
                         (_%irritants302477%_ _%irritants302457%_))
                    (##fast-call
                     gxc#__raise-compiler-bug
                     _%where302448%_
                     _%origin302451%_
                     _%message302464%_
                     _%irritants302477%_)))
              _%result302411%_))))))
  (define gxc#flow-graph->syntax
    (lambda (_%graph302151%_)
      (let ((_%graph302163%_
             (let ((_%val302160%_ _%graph302151%_))
               (if (##structure-direct-instance-of?
                    _%val302160%_
                    'gxc#flow-graph::t)
                   _%val302160%_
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
                        _%val302160%_))
                     '#!void)))))
        (gxc#__flow-graph->syntax _%graph302163%_))))
  (define gxc#__verify-flow-graph
    (lambda (_%graph302116%_)
      (let ((_%graph302125%_ _%graph302116%_))
        (let* ((_%graph302137%_ _%graph302125%_)
               (_%graph302144%_
                (let ((_%val302141%_ _%graph302137%_)) _%val302141%_)))
          (gxc#__flow-graph->syntax _%graph302144%_))
        '#t)))
  (define gxc#verify-flow-graph
    (lambda (_%graph302092%_)
      (let ((_%graph302104%_
             (let ((_%val302101%_ _%graph302092%_))
               (if (##structure-direct-instance-of?
                    _%val302101%_
                    'gxc#flow-graph::t)
                   _%val302101%_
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
                        _%val302101%_))
                     '#!void)))))
        (gxc#__verify-flow-graph _%graph302104%_))))
  (define gxc#flow-value::t
    (let ((__tmp305010 (list)) (__tmp305009 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#flow-value::t
       'flow-value
       __tmp305010
       '(id)
       __tmp305009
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
    (lambda (_%id302071%_)
      (let ((_%id302080%_ _%id302071%_))
        (##structure gxc#flow-value::t _%id302080%_))))
  (define gxc#make-flow-value
    (lambda (_%id302047%_)
      (let ((_%id302059%_
             (let ((_%val302056%_ _%id302047%_))
               (if (fixnum? _%val302056%_)
                   _%val302056%_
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
                        _%val302056%_))
                     '#!void)))))
        (gxc#__make-flow-value _%id302059%_))))
  (define gxc#__flow-value-id-set!
    (lambda (_%$obj302022%_ _%id302023%_)
      (let* ((_%$obj302032%_ _%$obj302022%_) (_%id302037%_ _%id302023%_))
        (##unchecked-structure-set! _%$obj302032%_ _%id302037%_ '1 '#f '#f))))
  (define gxc#flow-value-id-set!
    (lambda (_%$obj301989%_ _%id301991%_)
      (let* ((_%$obj302004%_
              (let ((_%val302001%_ _%$obj301989%_))
                (if (##structure-instance-of? _%val302001%_ 'gxc#flow-value::t)
                    _%val302001%_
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
                         _%val302001%_))
                      '#!void))))
             (_%id302012%_
              (let ((_%val302009%_ _%id301991%_))
                (if (fixnum? _%val302009%_)
                    _%val302009%_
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
                         _%val302009%_))
                      '#!void)))))
        (gxc#__flow-value-id-set! _%$obj302004%_ _%id302012%_))))
  (define gxc#flow-bundle::t
    (let ((__tmp305012 (list gxc#flow-value::t))
          (__tmp305011
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-bundle::t
       'flow-bundle
       __tmp305012
       '(block)
       __tmp305011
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
    (lambda (_%id301964%_ _%block301965%_)
      (let* ((_%id301974%_ _%id301964%_) (_%block301979%_ _%block301965%_))
        (##structure gxc#flow-bundle::t _%id301974%_ _%block301979%_))))
  (define gxc#make-flow-bundle
    (lambda (_%id301933%_ _%block301934%_)
      (let* ((_%id301946%_
              (let ((_%val301943%_ _%id301933%_))
                (if (fixnum? _%val301943%_)
                    _%val301943%_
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
                         _%val301943%_))
                      '#!void))))
             (_%block301954%_
              (let ((_%val301951%_ _%block301934%_))
                (if (fixnum? _%val301951%_)
                    _%val301951%_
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
                         _%val301951%_))
                      '#!void)))))
        (gxc#__make-flow-bundle _%id301946%_ _%block301954%_))))
  (define gxc#__flow-bundle-block-set!
    (lambda (_%$obj301908%_ _%block301909%_)
      (let* ((_%$obj301918%_ _%$obj301908%_) (_%block301923%_ _%block301909%_))
        (##unchecked-structure-set!
         _%$obj301918%_
         _%block301923%_
         '2
         '#f
         '#f))))
  (define gxc#flow-bundle-block-set!
    (lambda (_%$obj301876%_ _%block301877%_)
      (let* ((_%$obj301890%_
              (let ((_%val301887%_ _%$obj301876%_))
                (if (##structure-direct-instance-of?
                     _%val301887%_
                     'gxc#flow-bundle::t)
                    _%val301887%_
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
                         _%val301887%_))
                      '#!void))))
             (_%block301898%_
              (let ((_%val301895%_ _%block301877%_))
                (if (fixnum? _%val301895%_)
                    _%val301895%_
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
                         _%val301895%_))
                      '#!void)))))
        (gxc#__flow-bundle-block-set! _%$obj301890%_ _%block301898%_))))
  (define gxc#__flow-bundle-id-set!
    (lambda (_%$obj301851%_ _%id301852%_)
      (let* ((_%$obj301861%_ _%$obj301851%_) (_%id301866%_ _%id301852%_))
        (##unchecked-structure-set! _%$obj301861%_ _%id301866%_ '1 '#f '#f))))
  (define gxc#flow-bundle-id-set!
    (lambda (_%$obj301818%_ _%id301820%_)
      (let* ((_%$obj301833%_
              (let ((_%val301830%_ _%$obj301818%_))
                (if (##structure-direct-instance-of?
                     _%val301830%_
                     'gxc#flow-bundle::t)
                    _%val301830%_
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
                         _%val301830%_))
                      '#!void))))
             (_%id301841%_
              (let ((_%val301838%_ _%id301820%_))
                (if (fixnum? _%val301838%_)
                    _%val301838%_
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
                         _%val301838%_))
                      '#!void)))))
        (gxc#__flow-bundle-id-set! _%$obj301833%_ _%id301841%_))))
  (define gxc#flow-value-join::t
    (let ((__tmp305014 (list gxc#flow-value::t))
          (__tmp305013
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-value-join::t
       'flow-value-join
       __tmp305014
       '(branch inputs)
       __tmp305013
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
    (lambda (_%id301789%_ _%branch301790%_ _%inputs301791%_)
      (let* ((_%id301800%_ _%id301789%_)
             (_%branch301805%_ _%branch301790%_)
             (_%inputs301808%_ _%inputs301791%_))
        (##structure
         gxc#flow-value-join::t
         _%id301800%_
         _%branch301805%_
         _%inputs301808%_))))
  (define gxc#make-flow-value-join
    (lambda (_%id301749%_ _%branch301750%_ _%inputs301751%_)
      (let* ((_%id301763%_
              (let ((_%val301760%_ _%id301749%_))
                (if (fixnum? _%val301760%_)
                    _%val301760%_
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
                         _%val301760%_))
                      '#!void))))
             (_%branch301771%_
              (let ((_%val301768%_ _%branch301750%_))
                (if (fixnum? _%val301768%_)
                    _%val301768%_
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
                         _%val301768%_))
                      '#!void))))
             (_%inputs301779%_
              (let ((_%val301774%_ _%inputs301751%_))
                (if (let () (##fast-call list-of?__1 true _%val301774%_))
                    _%val301774%_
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
                         _%val301774%_))
                      '#!void)))))
        (gxc#__make-flow-value-join
         _%id301763%_
         _%branch301771%_
         _%inputs301779%_))))
  (define gxc#__flow-value-join-branch-set!
    (lambda (_%$obj301724%_ _%branch301725%_)
      (let* ((_%$obj301734%_ _%$obj301724%_)
             (_%branch301739%_ _%branch301725%_))
        (##unchecked-structure-set!
         _%$obj301734%_
         _%branch301739%_
         '2
         '#f
         '#f))))
  (define gxc#flow-value-join-branch-set!
    (lambda (_%$obj301692%_ _%branch301693%_)
      (let* ((_%$obj301706%_
              (let ((_%val301703%_ _%$obj301692%_))
                (if (##structure-direct-instance-of?
                     _%val301703%_
                     'gxc#flow-value-join::t)
                    _%val301703%_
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
                         _%val301703%_))
                      '#!void))))
             (_%branch301714%_
              (let ((_%val301711%_ _%branch301693%_))
                (if (fixnum? _%val301711%_)
                    _%val301711%_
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
                         _%val301711%_))
                      '#!void)))))
        (gxc#__flow-value-join-branch-set! _%$obj301706%_ _%branch301714%_))))
  (define gxc#__flow-value-join-inputs-set!
    (lambda (_%$obj301667%_ _%inputs301668%_)
      (let* ((_%$obj301677%_ _%$obj301667%_)
             (_%inputs301682%_ _%inputs301668%_))
        (##unchecked-structure-set!
         _%$obj301677%_
         _%inputs301682%_
         '3
         '#f
         '#f))))
  (define gxc#flow-value-join-inputs-set!
    (lambda (_%$obj301633%_ _%inputs301634%_)
      (let* ((_%$obj301647%_
              (let ((_%val301644%_ _%$obj301633%_))
                (if (##structure-direct-instance-of?
                     _%val301644%_
                     'gxc#flow-value-join::t)
                    _%val301644%_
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
                         _%val301644%_))
                      '#!void))))
             (_%inputs301657%_
              (let ((_%val301652%_ _%inputs301634%_))
                (if (let () (##fast-call list-of?__1 true _%val301652%_))
                    _%val301652%_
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
                         _%val301652%_))
                      '#!void)))))
        (gxc#__flow-value-join-inputs-set! _%$obj301647%_ _%inputs301657%_))))
  (define gxc#__flow-value-join-id-set!
    (lambda (_%$obj301608%_ _%id301609%_)
      (let* ((_%$obj301618%_ _%$obj301608%_) (_%id301623%_ _%id301609%_))
        (##unchecked-structure-set! _%$obj301618%_ _%id301623%_ '1 '#f '#f))))
  (define gxc#flow-value-join-id-set!
    (lambda (_%$obj301575%_ _%id301577%_)
      (let* ((_%$obj301590%_
              (let ((_%val301587%_ _%$obj301575%_))
                (if (##structure-direct-instance-of?
                     _%val301587%_
                     'gxc#flow-value-join::t)
                    _%val301587%_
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
                         _%val301587%_))
                      '#!void))))
             (_%id301598%_
              (let ((_%val301595%_ _%id301577%_))
                (if (fixnum? _%val301595%_)
                    _%val301595%_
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
                         _%val301595%_))
                      '#!void)))))
        (gxc#__flow-value-join-id-set! _%$obj301590%_ _%id301598%_))))
  (define gxc#flow-value-input::t
    (let ((__tmp305016 (list))
          (__tmp305015
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-value-input::t
       'flow-value-input
       __tmp305016
       '(arm value)
       __tmp305015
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
    (lambda (_%arm301550%_ _%value301551%_)
      (let* ((_%arm301560%_ _%arm301550%_) (_%value301565%_ _%value301551%_))
        (##structure gxc#flow-value-input::t _%arm301560%_ _%value301565%_))))
  (define gxc#make-flow-value-input
    (lambda (_%arm301519%_ _%value301520%_)
      (let* ((_%arm301532%_
              (let ((_%val301529%_ _%arm301519%_))
                (if (fixnum? _%val301529%_)
                    _%val301529%_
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
                         _%val301529%_))
                      '#!void))))
             (_%value301540%_
              (let ((_%val301537%_ _%value301520%_))
                (if (fixnum? _%val301537%_)
                    _%val301537%_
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
                         _%val301537%_))
                      '#!void)))))
        (gxc#__make-flow-value-input _%arm301532%_ _%value301540%_))))
  (define gxc#__flow-value-input-arm-set!
    (lambda (_%$obj301494%_ _%arm301495%_)
      (let* ((_%$obj301504%_ _%$obj301494%_) (_%arm301509%_ _%arm301495%_))
        (##unchecked-structure-set! _%$obj301504%_ _%arm301509%_ '1 '#f '#f))))
  (define gxc#flow-value-input-arm-set!
    (lambda (_%$obj301462%_ _%arm301463%_)
      (let* ((_%$obj301476%_
              (let ((_%val301473%_ _%$obj301462%_))
                (if (##structure-direct-instance-of?
                     _%val301473%_
                     'gxc#flow-value-input::t)
                    _%val301473%_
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
                         _%val301473%_))
                      '#!void))))
             (_%arm301484%_
              (let ((_%val301481%_ _%arm301463%_))
                (if (fixnum? _%val301481%_)
                    _%val301481%_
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
                         _%val301481%_))
                      '#!void)))))
        (gxc#__flow-value-input-arm-set! _%$obj301476%_ _%arm301484%_))))
  (define gxc#__flow-value-input-value-set!
    (lambda (_%$obj301437%_ _%value301438%_)
      (let* ((_%$obj301447%_ _%$obj301437%_) (_%value301452%_ _%value301438%_))
        (##unchecked-structure-set!
         _%$obj301447%_
         _%value301452%_
         '2
         '#f
         '#f))))
  (define gxc#flow-value-input-value-set!
    (lambda (_%$obj301404%_ _%value301406%_)
      (let* ((_%$obj301419%_
              (let ((_%val301416%_ _%$obj301404%_))
                (if (##structure-direct-instance-of?
                     _%val301416%_
                     'gxc#flow-value-input::t)
                    _%val301416%_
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
                         _%val301416%_))
                      '#!void))))
             (_%value301427%_
              (let ((_%val301424%_ _%value301406%_))
                (if (fixnum? _%val301424%_)
                    _%val301424%_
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
                         _%val301424%_))
                      '#!void)))))
        (gxc#__flow-value-input-value-set! _%$obj301419%_ _%value301427%_))))
  (define gxc#flow-discard::t
    (let ((__tmp305018 (list))
          (__tmp305017
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-discard::t
       'flow-discard
       __tmp305018
       '(value target)
       __tmp305017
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
    (lambda (_%value301379%_ _%target301380%_)
      (let* ((_%value301389%_ _%value301379%_)
             (_%target301394%_ _%target301380%_))
        (##structure gxc#flow-discard::t _%value301389%_ _%target301394%_))))
  (define gxc#make-flow-discard
    (lambda (_%value301348%_ _%target301349%_)
      (let* ((_%value301361%_
              (let ((_%val301358%_ _%value301348%_))
                (if (fixnum? _%val301358%_)
                    _%val301358%_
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
                         _%val301358%_))
                      '#!void))))
             (_%target301369%_
              (let ((_%val301366%_ _%target301349%_))
                (if (fixnum? _%val301366%_)
                    _%val301366%_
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
                         _%val301366%_))
                      '#!void)))))
        (gxc#__make-flow-discard _%value301361%_ _%target301369%_))))
  (define gxc#__flow-discard-value-set!
    (lambda (_%$obj301323%_ _%value301324%_)
      (let* ((_%$obj301333%_ _%$obj301323%_) (_%value301338%_ _%value301324%_))
        (##unchecked-structure-set!
         _%$obj301333%_
         _%value301338%_
         '1
         '#f
         '#f))))
  (define gxc#flow-discard-value-set!
    (lambda (_%$obj301291%_ _%value301292%_)
      (let* ((_%$obj301305%_
              (let ((_%val301302%_ _%$obj301291%_))
                (if (##structure-direct-instance-of?
                     _%val301302%_
                     'gxc#flow-discard::t)
                    _%val301302%_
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
                         _%val301302%_))
                      '#!void))))
             (_%value301313%_
              (let ((_%val301310%_ _%value301292%_))
                (if (fixnum? _%val301310%_)
                    _%val301310%_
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
                         _%val301310%_))
                      '#!void)))))
        (gxc#__flow-discard-value-set! _%$obj301305%_ _%value301313%_))))
  (define gxc#__flow-discard-target-set!
    (lambda (_%$obj301266%_ _%target301267%_)
      (let* ((_%$obj301276%_ _%$obj301266%_)
             (_%target301281%_ _%target301267%_))
        (##unchecked-structure-set!
         _%$obj301276%_
         _%target301281%_
         '2
         '#f
         '#f))))
  (define gxc#flow-discard-target-set!
    (lambda (_%$obj301233%_ _%target301235%_)
      (let* ((_%$obj301248%_
              (let ((_%val301245%_ _%$obj301233%_))
                (if (##structure-direct-instance-of?
                     _%val301245%_
                     'gxc#flow-discard::t)
                    _%val301245%_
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
                         _%val301245%_))
                      '#!void))))
             (_%target301256%_
              (let ((_%val301253%_ _%target301235%_))
                (if (fixnum? _%val301253%_)
                    _%val301253%_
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
                         _%val301253%_))
                      '#!void)))))
        (gxc#__flow-discard-target-set! _%$obj301248%_ _%target301256%_))))
  (define gxc#flow-values::t
    (let ((__tmp305020 (list))
          (__tmp305019
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-values::t
       'flow-values
       __tmp305020
       '(graph definitions discards result)
       __tmp305019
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
    (lambda (_%graph301200%_
             _%definitions301201%_
             _%discards301202%_
             _%result301203%_)
      (let* ((_%graph301212%_ _%graph301200%_)
             (_%definitions301217%_ _%definitions301201%_)
             (_%discards301220%_ _%discards301202%_)
             (_%result301223%_ _%result301203%_))
        (##structure
         gxc#flow-values::t
         _%graph301212%_
         _%definitions301217%_
         _%discards301220%_
         _%result301223%_))))
  (define gxc#make-flow-values
    (lambda (_%graph301146%_
             _%definitions301147%_
             _%discards301148%_
             _%result301149%_)
      (let* ((_%graph301161%_
              (let ((_%val301158%_ _%graph301146%_))
                (if (##structure-direct-instance-of?
                     _%val301158%_
                     'gxc#flow-graph::t)
                    _%val301158%_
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
                         _%val301158%_))
                      '#!void))))
             (_%definitions301171%_
              (let ((_%val301166%_ _%definitions301147%_))
                (if (let () (##fast-call list-of?__1 true _%val301166%_))
                    _%val301166%_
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
                         _%val301166%_))
                      '#!void))))
             (_%discards301179%_
              (let ((_%val301174%_ _%discards301148%_))
                (if (let () (##fast-call list-of?__1 true _%val301174%_))
                    _%val301174%_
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
                         _%val301174%_))
                      '#!void))))
             (_%result301190%_
              (let ((_%val301182%_ _%result301149%_))
                (if (or (not _%val301182%_) (fixnum? _%val301182%_))
                    _%val301182%_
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
                         _%val301182%_))
                      '#!void)))))
        (gxc#__make-flow-values
         _%graph301161%_
         _%definitions301171%_
         _%discards301179%_
         _%result301190%_))))
  (define gxc#__flow-values-graph-set!
    (lambda (_%$obj301121%_ _%graph301122%_)
      (let* ((_%$obj301131%_ _%$obj301121%_) (_%graph301136%_ _%graph301122%_))
        (##unchecked-structure-set!
         _%$obj301131%_
         _%graph301136%_
         '1
         '#f
         '#f))))
  (define gxc#flow-values-graph-set!
    (lambda (_%$obj301089%_ _%graph301090%_)
      (let* ((_%$obj301103%_
              (let ((_%val301100%_ _%$obj301089%_))
                (if (##structure-direct-instance-of?
                     _%val301100%_
                     'gxc#flow-values::t)
                    _%val301100%_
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
                         _%val301100%_))
                      '#!void))))
             (_%graph301111%_
              (let ((_%val301108%_ _%graph301090%_))
                (if (##structure-direct-instance-of?
                     _%val301108%_
                     'gxc#flow-graph::t)
                    _%val301108%_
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
                         _%val301108%_))
                      '#!void)))))
        (gxc#__flow-values-graph-set! _%$obj301103%_ _%graph301111%_))))
  (define gxc#__flow-values-definitions-set!
    (lambda (_%$obj301064%_ _%definitions301065%_)
      (let* ((_%$obj301074%_ _%$obj301064%_)
             (_%definitions301079%_ _%definitions301065%_))
        (##unchecked-structure-set!
         _%$obj301074%_
         _%definitions301079%_
         '2
         '#f
         '#f))))
  (define gxc#flow-values-definitions-set!
    (lambda (_%$obj301030%_ _%definitions301031%_)
      (let* ((_%$obj301044%_
              (let ((_%val301041%_ _%$obj301030%_))
                (if (##structure-direct-instance-of?
                     _%val301041%_
                     'gxc#flow-values::t)
                    _%val301041%_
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
                         _%val301041%_))
                      '#!void))))
             (_%definitions301054%_
              (let ((_%val301049%_ _%definitions301031%_))
                (if (let () (##fast-call list-of?__1 true _%val301049%_))
                    _%val301049%_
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
                         _%val301049%_))
                      '#!void)))))
        (gxc#__flow-values-definitions-set!
         _%$obj301044%_
         _%definitions301054%_))))
  (define gxc#__flow-values-discards-set!
    (lambda (_%$obj301005%_ _%discards301006%_)
      (let* ((_%$obj301015%_ _%$obj301005%_)
             (_%discards301020%_ _%discards301006%_))
        (##unchecked-structure-set!
         _%$obj301015%_
         _%discards301020%_
         '3
         '#f
         '#f))))
  (define gxc#flow-values-discards-set!
    (lambda (_%$obj300971%_ _%discards300972%_)
      (let* ((_%$obj300985%_
              (let ((_%val300982%_ _%$obj300971%_))
                (if (##structure-direct-instance-of?
                     _%val300982%_
                     'gxc#flow-values::t)
                    _%val300982%_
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
                         _%val300982%_))
                      '#!void))))
             (_%discards300995%_
              (let ((_%val300990%_ _%discards300972%_))
                (if (let () (##fast-call list-of?__1 true _%val300990%_))
                    _%val300990%_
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
                         _%val300990%_))
                      '#!void)))))
        (gxc#__flow-values-discards-set! _%$obj300985%_ _%discards300995%_))))
  (define gxc#__flow-values-result-set!
    (lambda (_%$obj300946%_ _%result300947%_)
      (let* ((_%$obj300956%_ _%$obj300946%_)
             (_%result300961%_ _%result300947%_))
        (##unchecked-structure-set!
         _%$obj300956%_
         _%result300961%_
         '4
         '#f
         '#f))))
  (define gxc#flow-values-result-set!
    (lambda (_%$obj300908%_ _%result300910%_)
      (let* ((_%$obj300923%_
              (let ((_%val300920%_ _%$obj300908%_))
                (if (##structure-direct-instance-of?
                     _%val300920%_
                     'gxc#flow-values::t)
                    _%val300920%_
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
                         _%val300920%_))
                      '#!void))))
             (_%result300936%_
              (let ((_%val300928%_ _%result300910%_))
                (if (or (not _%val300928%_) (fixnum? _%val300928%_))
                    _%val300928%_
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
                         _%val300928%_))
                      '#!void)))))
        (gxc#__flow-values-result-set! _%$obj300923%_ _%result300936%_))))
  (define gxc#__fold-flow-values
    (lambda (_%graph300135%_
             _%produce300136%_
             _%merge300137%_
             _%discard300138%_)
      (let* ((_%graph300147%_ _%graph300135%_)
             (_%produce300152%_ _%produce300136%_)
             (_%merge300155%_ _%merge300137%_)
             (_%discard300158%_ _%discard300138%_))
        (let* ((_%graph300168%_ _%graph300147%_)
               (_%graph300175%_
                (let ((_%val300172%_ _%graph300168%_)) _%val300172%_)))
          (gxc#__verify-flow-graph _%graph300175%_))
        (let ((_%blocks300182%_
               (let () (declare (not safe)) (make-hash-table-eq))))
          (letrec ((_%__lookup300187%_
                    (lambda (_%id300799%_)
                      (let* ((_%id300808%_ _%id300799%_)
                             (_%val300889%_
                              (let ((_%$e300852%_
                                     (let* ((_%h300826%_ _%blocks300182%_)
                                            (_%key300829%_ _%id300808%_)
                                            (_%key300850%_
                                             (let ((_%owner300842%_
                                                    _%h300826%_)
                                                   (_%candidate300844%_
                                                    _%key300829%_))
                                               _%candidate300844%_)))
                                       (##fast-call
                                        __hash-get
                                        _%h300826%_
                                        _%key300850%_))))
                                (if _%$e300852%_
                                    _%$e300852%_
                                    (let* ((_%where300855%_
                                            '"\"gerbil/compiler/optimize-flow.ss\"@149.40-149.46")
                                           (_%origin300858%_ 'lookup)
                                           (_%message300861%_
                                            '"missing value-flow block")
                                           (_%irritants300864%_
                                            (cons _%id300808%_ '()))
                                           (_%message300871%_
                                            (let ((_%val300868%_
                                                   _%message300861%_))
                                              _%val300868%_))
                                           (_%irritants300885%_
                                            _%irritants300864%_))
                                      (##fast-call
                                       gxc#__raise-compiler-bug
                                       _%where300855%_
                                       _%origin300858%_
                                       _%message300871%_
                                       _%irritants300885%_))))))
                        (if (##structure-direct-instance-of?
                             _%val300889%_
                             'gxc#flow-block::t)
                            _%val300889%_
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
                                 _%val300889%_))
                              '#!void)))))
                   (_%lookup300188%_
                    (lambda (_%id300775%_)
                      (let ((_%id300787%_
                             (let ((_%val300784%_ _%id300775%_))
                               (if (fixnum? _%val300784%_)
                                   _%val300784%_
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
                                        _%val300784%_))
                                     '#!void)))))
                        (declare (not safe))
                        (_%__lookup300187%_ _%id300787%_))))
                   (_%__finish300190%_
                    (lambda (_%value300670%_ _%next300671%_ _%stop300672%_)
                      (let* ((_%value300681%_ _%value300670%_)
                             (_%next300686%_ _%next300671%_)
                             (_%stop300689%_ _%stop300672%_))
                        (if _%value300681%_
                            (if (eqv? _%next300686%_ _%stop300689%_)
                                _%value300681%_
                                (let ((_%next300744%_
                                       (let ((_%val300741%_
                                              (let ((_%$e300702%_
                                                     _%next300686%_))
                                                (if _%$e300702%_
                                                    _%$e300702%_
                                                    (let* ((_%where300705%_
                                                            '"\"gerbil/compiler/optimize-flow.ss\"@155.37-155.43")
                                                           (_%origin300708%_
                                                            'finish)
                                                           (_%message300711%_
                                                            '"missing value continuation")
                                                           (_%irritants300714%_
                                                            (cons _%value300681%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%stop300689%_ '())))
                   (_%message300721%_
                    (let ((_%val300718%_ _%message300711%_)) _%val300718%_))
                   (_%irritants300737%_ _%irritants300714%_))
              (##fast-call
               gxc#__raise-compiler-bug
               _%where300705%_
               _%origin300708%_
               _%message300721%_
               _%irritants300737%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         _%val300741%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%discard300158%_
                                     _%value300681%_
                                     _%next300744%_))
                                  (let* ((_%id300747%_ _%next300744%_)
                                         (_%stop300750%_ _%stop300689%_)
                                         (_%id300757%_
                                          (let ((_%val300754%_ _%id300747%_))
                                            _%val300754%_))
                                         (_%stop300771%_ _%stop300750%_))
                                    (declare (not safe))
                                    (_%__walk300193%_
                                     _%id300757%_
                                     _%stop300771%_))))
                            '#f))))
                   (_%finish300191%_
                    (lambda (_%value300617%_ _%next300618%_ _%stop300619%_)
                      (let* ((_%value300636%_
                              (let ((_%val300628%_ _%value300617%_))
                                (if (or (not _%val300628%_)
                                        (fixnum? _%val300628%_))
                                    _%val300628%_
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
                                         _%val300628%_))
                                      '#!void))))
                             (_%next300649%_
                              (let ((_%val300641%_ _%next300618%_))
                                (if (or (not _%val300641%_)
                                        (fixnum? _%val300641%_))
                                    _%val300641%_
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
                                         _%val300641%_))
                                      '#!void))))
                             (_%stop300660%_
                              (let ((_%val300652%_ _%stop300619%_))
                                (if (or (not _%val300652%_)
                                        (fixnum? _%val300652%_))
                                    _%val300652%_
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
                                         _%val300652%_))
                                      '#!void)))))
                        (declare (not safe))
                        (_%__finish300190%_
                         _%value300636%_
                         _%next300649%_
                         _%stop300660%_))))
                   (_%__walk300193%_
                    (lambda (_%id300338%_ _%stop300339%_)
                      (let* ((_%id300348%_ _%id300338%_)
                             (_%stop300353%_ _%stop300339%_)
                             (_%block300377%_
                              (let* ((_%id300363%_ _%id300348%_)
                                     (_%id300370%_
                                      (let ((_%val300367%_ _%id300363%_))
                                        _%val300367%_)))
                                (declare (not safe))
                                (_%__lookup300187%_ _%id300370%_)))
                             (_%block300382%_
                              (let ((_%val300379%_ _%block300377%_))
                                _%val300379%_))
                             (_%exit300386%_
                              (##unchecked-structure-ref
                               _%block300382%_
                               '3
                               '#f
                               '#f)))
                        (if (##structure-direct-instance-of?
                             _%exit300386%_
                             'gxc#flow-abort::t)
                            '#f
                            (if (##structure-direct-instance-of?
                                 _%exit300386%_
                                 'gxc#flow-branch::t)
                                (let* ((_%exit300393%_
                                        (let ((_%val300390%_ _%exit300386%_))
                                          _%val300390%_))
                                       (_%K300426%_
                                        (let* ((_%id300398%_
                                                (##unchecked-structure-ref
                                                 _%exit300393%_
                                                 '2
                                                 '#f
                                                 '#f))
                                               (_%stop300401%_
                                                (##unchecked-structure-ref
                                                 _%exit300393%_
                                                 '4
                                                 '#f
                                                 '#f))
                                               (_%id300408%_
                                                (let ((_%val300405%_
                                                       _%id300398%_))
                                                  _%val300405%_))
                                               (_%stop300422%_ _%stop300401%_))
                                          (declare (not safe))
                                          (_%__walk300193%_
                                           _%id300408%_
                                           _%stop300422%_)))
                                       (_%E300457%_
                                        (let* ((_%id300428%_
                                                (##unchecked-structure-ref
                                                 _%exit300393%_
                                                 '3
                                                 '#f
                                                 '#f))
                                               (_%stop300431%_
                                                (##unchecked-structure-ref
                                                 _%exit300393%_
                                                 '4
                                                 '#f
                                                 '#f))
                                               (_%id300438%_
                                                (let ((_%val300435%_
                                                       _%id300428%_))
                                                  _%val300435%_))
                                               (_%stop300453%_ _%stop300431%_))
                                          (declare (not safe))
                                          (_%__walk300193%_
                                           _%id300438%_
                                           _%stop300453%_)))
                                       (_%value300465%_
                                        (if (or _%K300426%_ _%E300457%_)
                                            (let ((_%val300462%_
                                                   (let ((__tmp305023
                                                          (##unchecked-structure-ref
                                                           _%block300382%_
                                                           '1
                                                           '#f
                                                           '#f))
                                                         (__tmp305022
                                                          (##unchecked-structure-ref
                                                           _%exit300393%_
                                                           '2
                                                           '#f
                                                           '#f))
                                                         (__tmp305021
                                                          (##unchecked-structure-ref
                                                           _%exit300393%_
                                                           '3
                                                           '#f
                                                           '#f)))
                                                     (declare (not safe))
                                                     (_%merge300155%_
                                                      __tmp305023
                                                      __tmp305022
                                                      _%K300426%_
                                                      __tmp305021
                                                      _%E300457%_))))
                                              (if (fixnum? _%val300462%_)
                                                  _%val300462%_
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
                                                       _%val300462%_))
                                                    '#!void)))
                                            '#f))
                                       (_%value300468%_ _%value300465%_)
                                       (_%next300471%_
                                        (##unchecked-structure-ref
                                         _%exit300393%_
                                         '4
                                         '#f
                                         '#f))
                                       (_%stop300474%_ _%stop300353%_)
                                       (_%value300486%_ _%value300468%_)
                                       (_%next300504%_ _%next300471%_)
                                       (_%stop300515%_ _%stop300474%_))
                                  (declare (not safe))
                                  (_%__finish300190%_
                                   _%value300486%_
                                   _%next300504%_
                                   _%stop300515%_))
                                (if (##structure-direct-instance-of?
                                     _%exit300386%_
                                     'gxc#flow-return::t)
                                    (let ((_%val300520%_
                                           (let ((__tmp305024
                                                  (##unchecked-structure-ref
                                                   _%block300382%_
                                                   '1
                                                   '#f
                                                   '#f)))
                                             (declare (not safe))
                                             (_%produce300152%_ __tmp305024))))
                                      (if (fixnum? _%val300520%_)
                                          _%val300520%_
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
                                               _%val300520%_))
                                            '#!void)))
                                    (if (##structure-direct-instance-of?
                                         _%exit300386%_
                                         'gxc#flow-next::t)
                                        (let* ((_%exit300527%_
                                                (let ((_%val300524%_
                                                       _%exit300386%_))
                                                  _%val300524%_))
                                               (_%value300534%_
                                                (let ((_%val300531%_
                                                       (let ((__tmp305025
                                                              (##unchecked-structure-ref
                                                               _%block300382%_
                                                               '1
                                                               '#f
                                                               '#f)))
                                                         (declare (not safe))
                                                         (_%produce300152%_
                                                          __tmp305025))))
                                                  (if (fixnum? _%val300531%_)
                                                      _%val300531%_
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
                                                           _%val300531%_))
                                                        '#!void))))
                                               (_%next300537%_
                                                (##unchecked-structure-ref
                                                 _%exit300527%_
                                                 '1
                                                 '#f
                                                 '#f))
                                               (_%stop300540%_ _%stop300353%_)
                                               (_%value300552%_
                                                _%value300534%_)
                                               (_%next300567%_ _%next300537%_)
                                               (_%stop300578%_ _%stop300540%_))
                                          (declare (not safe))
                                          (_%__finish300190%_
                                           _%value300552%_
                                           _%next300567%_
                                           _%stop300578%_))
                                        (let* ((_%where300583%_
                                                '"\"gerbil/compiler/optimize-flow.ss\"@174.23-174.27")
                                               (_%origin300586%_ 'walk)
                                               (_%message300589%_
                                                '"invalid value-flow exit")
                                               (_%irritants300592%_
                                                (cons _%exit300386%_ '()))
                                               (_%message300599%_
                                                (let ((_%val300596%_
                                                       _%message300589%_))
                                                  _%val300596%_))
                                               (_%irritants300613%_
                                                _%irritants300592%_))
                                          (##fast-call
                                           gxc#__raise-compiler-bug
                                           _%where300583%_
                                           _%origin300586%_
                                           _%message300599%_
                                           _%irritants300613%_)))))))))
                   (_%walk300194%_
                    (lambda (_%id300302%_ _%stop300303%_)
                      (let* ((_%id300315%_
                              (let ((_%val300312%_ _%id300302%_))
                                (if (fixnum? _%val300312%_)
                                    _%val300312%_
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
                                         _%val300312%_))
                                      '#!void))))
                             (_%stop300328%_
                              (let ((_%val300320%_ _%stop300303%_))
                                (if (or (not _%val300320%_)
                                        (fixnum? _%val300320%_))
                                    _%val300320%_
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
                                         _%val300320%_))
                                      '#!void)))))
                        (declare (not safe))
                        (_%__walk300193%_ _%id300315%_ _%stop300328%_)))))
            (for-each
             (lambda (_%block300196%_)
               (let* ((_%block300208%_
                       (let ((_%val300205%_ _%block300196%_))
                         (if (##structure-direct-instance-of?
                              _%val300205%_
                              'gxc#flow-block::t)
                             _%val300205%_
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
                                  _%val300205%_))
                               '#!void))))
                      (_%h300226%_ _%blocks300182%_)
                      (_%key300229%_
                       (##unchecked-structure-ref _%block300208%_ '1 '#f '#f))
                      (_%value300232%_ _%block300208%_)
                      (_%key300254%_
                       (let ((_%owner300246%_ _%h300226%_)
                             (_%candidate300248%_ _%key300229%_))
                         _%candidate300248%_))
                      (_%value300264%_
                       (let ((_%owner300256%_ _%h300226%_)
                             (_%candidate300258%_ _%value300232%_))
                         _%candidate300258%_)))
                 (##fast-call
                  __hash-put!
                  _%h300226%_
                  _%key300254%_
                  _%value300264%_)))
             (##unchecked-structure-ref _%graph300147%_ '2 '#f '#f))
            (let* ((_%id300266%_
                    (##unchecked-structure-ref _%graph300147%_ '1 '#f '#f))
                   (_%stop300269%_ '#f)
                   (_%id300276%_
                    (let ((_%val300273%_ _%id300266%_)) _%val300273%_))
                   (_%stop300290%_ _%stop300269%_))
              (declare (not safe))
              (_%__walk300193%_ _%id300276%_ _%stop300290%_)))))))
  (define gxc#fold-flow-values
    (lambda (_%graph300082%_
             _%produce300083%_
             _%merge300084%_
             _%discard300085%_)
      (let* ((_%graph300097%_
              (let ((_%val300094%_ _%graph300082%_))
                (if (##structure-direct-instance-of?
                     _%val300094%_
                     'gxc#flow-graph::t)
                    _%val300094%_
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
                         _%val300094%_))
                      '#!void))))
             (_%produce300105%_
              (let ((_%val300102%_ _%produce300083%_))
                (if (procedure? _%val300102%_)
                    _%val300102%_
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
                         _%val300102%_))
                      '#!void))))
             (_%merge300111%_
              (let ((_%val300108%_ _%merge300084%_))
                (if (procedure? _%val300108%_)
                    _%val300108%_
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
                         _%val300108%_))
                      '#!void))))
             (_%discard300117%_
              (let ((_%val300114%_ _%discard300085%_))
                (if (procedure? _%val300114%_)
                    _%val300114%_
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
                         _%val300114%_))
                      '#!void)))))
        (gxc#__fold-flow-values
         _%graph300097%_
         _%produce300105%_
         _%merge300111%_
         _%discard300117%_))))
  (define gxc#__flow-value-inputs
    (lambda (_%K-arm299992%_ _%K299993%_ _%E-arm299994%_ _%E299995%_)
      (let ((_%val300072%_
             (let* ((_%K-arm300004%_ _%K-arm299992%_)
                    (_%K300009%_ _%K299993%_)
                    (_%E-arm300012%_ _%E-arm299994%_)
                    (_%E300015%_ _%E299995%_))
               (append (if _%K300009%_
                           (list (let* ((_%arm300025%_ _%K-arm300004%_)
                                        (_%value300028%_ _%K300009%_)
                                        (_%arm300035%_
                                         (let ((_%val300032%_ _%arm300025%_))
                                           _%val300032%_))
                                        (_%value300045%_
                                         (let ((_%val300042%_ _%value300028%_))
                                           _%val300042%_)))
                                   (gxc#__make-flow-value-input
                                    _%arm300035%_
                                    _%value300045%_)))
                           '())
                       (if _%E300015%_
                           (list (let* ((_%arm300049%_ _%E-arm300012%_)
                                        (_%value300052%_ _%E300015%_)
                                        (_%arm300059%_
                                         (let ((_%val300056%_ _%arm300049%_))
                                           _%val300056%_))
                                        (_%value300068%_
                                         (let ((_%val300065%_ _%value300052%_))
                                           _%val300065%_)))
                                   (gxc#__make-flow-value-input
                                    _%arm300059%_
                                    _%value300068%_)))
                           '())))))
        (if (let () (##fast-call list-of?__1 true _%val300072%_))
            _%val300072%_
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
                 _%val300072%_))
              '#!void)))))
  (define gxc#flow-value-inputs
    (lambda (_%K-arm299932%_ _%K299933%_ _%E-arm299934%_ _%E299935%_)
      (let* ((_%K-arm299947%_
              (let ((_%val299944%_ _%K-arm299932%_))
                (if (fixnum? _%val299944%_)
                    _%val299944%_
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
                         _%val299944%_))
                      '#!void))))
             (_%K299960%_
              (let ((_%val299952%_ _%K299933%_))
                (if (or (not _%val299952%_) (fixnum? _%val299952%_))
                    _%val299952%_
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
                         _%val299952%_))
                      '#!void))))
             (_%E-arm299966%_
              (let ((_%val299963%_ _%E-arm299934%_))
                (if (fixnum? _%val299963%_)
                    _%val299963%_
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
                         _%val299963%_))
                      '#!void))))
             (_%E299977%_
              (let ((_%val299969%_ _%E299935%_))
                (if (or (not _%val299969%_) (fixnum? _%val299969%_))
                    _%val299969%_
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
                         _%val299969%_))
                      '#!void)))))
        (gxc#__flow-value-inputs
         _%K-arm299947%_
         _%K299960%_
         _%E-arm299966%_
         _%E299977%_))))
  (define gxc#__flow-value-input-pairs
    (lambda (_%inputs299876%_)
      (let ((_%inputs299885%_ _%inputs299876%_))
        (map (lambda (_%input299897%_)
               (let ((_%input299910%_
                      (let ((_%val299907%_ _%input299897%_))
                        (if (##structure-direct-instance-of?
                             _%val299907%_
                             'gxc#flow-value-input::t)
                            _%val299907%_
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
                                 _%val299907%_))
                              '#!void)))))
                 (cons (##unchecked-structure-ref _%input299910%_ '1 '#f '#f)
                       (##unchecked-structure-ref
                        _%input299910%_
                        '2
                        '#f
                        '#f))))
             _%inputs299885%_))))
  (define gxc#flow-value-input-pairs
    (lambda (_%inputs299845%_)
      (let ((_%inputs299859%_
             (let ((_%val299854%_ _%inputs299845%_))
               (if (let () (##fast-call list-of?__1 true _%val299854%_))
                   _%val299854%_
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
                        _%val299854%_))
                     '#!void)))))
        (gxc#__flow-value-input-pairs _%inputs299859%_))))
  (define gxc#__flow-graph-values
    (lambda (_%graph299364%_)
      (let ((_%graph299373%_ _%graph299364%_))
        (letrec* ((_%serial299385%_ '0)
                  (_%definitions299386%_ '())
                  (_%discards299389%_ '())
                  (_%fresh299390%_
                   (lambda ()
                     (let ((_%id299843%_ _%serial299385%_))
                       (set! _%serial299385%_ (+ _%serial299385%_ '1))
                       _%id299843%_)))
                  (_%__produce299392%_
                   (lambda (_%block299794%_)
                     (let* ((_%block299803%_ _%block299794%_)
                            (_%id299815%_
                             (let () (declare (not safe)) (_%fresh299390%_))))
                       (set! _%definitions299386%_
                             (cons (let* ((_%id299817%_ _%id299815%_)
                                          (_%block299820%_ _%block299803%_)
                                          (_%id299827%_
                                           (let ((_%val299824%_ _%id299817%_))
                                             (if (fixnum? _%val299824%_)
                                                 _%val299824%_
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
                                                      _%val299824%_))
                                                   '#!void))))
                                          (_%block299838%_
                                           (let ((_%val299835%_
                                                  _%block299820%_))
                                             _%val299835%_)))
                                     (gxc#__make-flow-bundle
                                      _%id299827%_
                                      _%block299838%_))
                                   _%definitions299386%_))
                       _%id299815%_)))
                  (_%produce299393%_
                   (lambda (_%block299770%_)
                     (let ((_%block299782%_
                            (let ((_%val299779%_ _%block299770%_))
                              (if (fixnum? _%val299779%_)
                                  _%val299779%_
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
                                       _%val299779%_))
                                    '#!void)))))
                       (declare (not safe))
                       (_%__produce299392%_ _%block299782%_))))
                  (_%__merge299395%_
                   (lambda (_%branch299641%_
                            _%K-arm299642%_
                            _%K299643%_
                            _%E-arm299644%_
                            _%E299645%_)
                     (let* ((_%branch299654%_ _%branch299641%_)
                            (_%K-arm299659%_ _%K-arm299642%_)
                            (_%K299662%_ _%K299643%_)
                            (_%E-arm299665%_ _%E-arm299644%_)
                            (_%E299668%_ _%E299645%_)
                            (_%id299678%_
                             (let () (declare (not safe)) (_%fresh299390%_))))
                       (set! _%definitions299386%_
                             (cons (let* ((_%id299680%_ _%id299678%_)
                                          (_%branch299683%_ _%branch299654%_)
                                          (_%inputs299743%_
                                           (let* ((_%K-arm299686%_
                                                   _%K-arm299659%_)
                                                  (_%K299689%_ _%K299662%_)
                                                  (_%E-arm299692%_
                                                   _%E-arm299665%_)
                                                  (_%E299695%_ _%E299668%_)
                                                  (_%K-arm299702%_
                                                   (let ((_%val299699%_
                                                          _%K-arm299686%_))
                                                     _%val299699%_))
                                                  (_%K299722%_ _%K299689%_)
                                                  (_%E-arm299728%_
                                                   (let ((_%val299725%_
                                                          _%E-arm299692%_))
                                                     _%val299725%_))
                                                  (_%E299739%_ _%E299695%_))
                                             (gxc#__flow-value-inputs
                                              _%K-arm299702%_
                                              _%K299722%_
                                              _%E-arm299728%_
                                              _%E299739%_)))
                                          (_%id299750%_
                                           (let ((_%val299747%_ _%id299680%_))
                                             (if (fixnum? _%val299747%_)
                                                 _%val299747%_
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
                                                      _%val299747%_))
                                                   '#!void))))
                                          (_%branch299758%_
                                           (let ((_%val299755%_
                                                  _%branch299683%_))
                                             _%val299755%_))
                                          (_%inputs299766%_ _%inputs299743%_))
                                     (gxc#__make-flow-value-join
                                      _%id299750%_
                                      _%branch299758%_
                                      _%inputs299766%_))
                                   _%definitions299386%_))
                       _%id299678%_)))
                  (_%merge299396%_
                   (lambda (_%branch299579%_
                            _%K-arm299580%_
                            _%K299581%_
                            _%E-arm299582%_
                            _%E299583%_)
                     (let* ((_%branch299595%_
                             (let ((_%val299592%_ _%branch299579%_))
                               (if (fixnum? _%val299592%_)
                                   _%val299592%_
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
                                        _%val299592%_))
                                     '#!void))))
                            (_%K-arm299603%_
                             (let ((_%val299600%_ _%K-arm299580%_))
                               (if (fixnum? _%val299600%_)
                                   _%val299600%_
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
                                        _%val299600%_))
                                     '#!void))))
                            (_%K299614%_
                             (let ((_%val299606%_ _%K299581%_))
                               (if (or (not _%val299606%_)
                                       (fixnum? _%val299606%_))
                                   _%val299606%_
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
                                        _%val299606%_))
                                     '#!void))))
                            (_%E-arm299620%_
                             (let ((_%val299617%_ _%E-arm299582%_))
                               (if (fixnum? _%val299617%_)
                                   _%val299617%_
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
                                        _%val299617%_))
                                     '#!void))))
                            (_%E299631%_
                             (let ((_%val299623%_ _%E299583%_))
                               (if (or (not _%val299623%_)
                                       (fixnum? _%val299623%_))
                                   _%val299623%_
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
                                        _%val299623%_))
                                     '#!void)))))
                       (declare (not safe))
                       (_%__merge299395%_
                        _%branch299595%_
                        _%K-arm299603%_
                        _%K299614%_
                        _%E-arm299620%_
                        _%E299631%_))))
                  (_%__discard299398%_
                   (lambda (_%value299530%_ _%target299531%_)
                     (let* ((_%value299540%_ _%value299530%_)
                            (_%target299545%_ _%target299531%_))
                       (set! _%discards299389%_
                             (cons (let* ((_%value299555%_ _%value299540%_)
                                          (_%target299558%_ _%target299545%_)
                                          (_%value299565%_
                                           (let ((_%val299562%_
                                                  _%value299555%_))
                                             _%val299562%_))
                                          (_%target299575%_
                                           (let ((_%val299572%_
                                                  _%target299558%_))
                                             _%val299572%_)))
                                     (gxc#__make-flow-discard
                                      _%value299565%_
                                      _%target299575%_))
                                   _%discards299389%_)))))
                  (_%discard299399%_
                   (lambda (_%value299499%_ _%target299500%_)
                     (let* ((_%value299512%_
                             (let ((_%val299509%_ _%value299499%_))
                               (if (fixnum? _%val299509%_)
                                   _%val299509%_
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
                                        _%val299509%_))
                                     '#!void))))
                            (_%target299520%_
                             (let ((_%val299517%_ _%target299500%_))
                               (if (fixnum? _%val299517%_)
                                   _%val299517%_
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
                                        _%val299517%_))
                                     '#!void)))))
                       (declare (not safe))
                       (_%__discard299398%_
                        _%value299512%_
                        _%target299520%_)))))
          (let* ((_%result299444%_
                  (let* ((_%graph299401%_ _%graph299373%_)
                         (_%produce299404%_ _%produce299393%_)
                         (_%merge299407%_ _%merge299396%_)
                         (_%discard299410%_ _%discard299399%_)
                         (_%graph299417%_
                          (let ((_%val299414%_ _%graph299401%_))
                            _%val299414%_))
                         (_%produce299428%_
                          (let ((_%val299425%_ _%produce299404%_))
                            _%val299425%_))
                         (_%merge299434%_
                          (let ((_%val299431%_ _%merge299407%_))
                            _%val299431%_))
                         (_%discard299440%_
                          (let ((_%val299437%_ _%discard299410%_))
                            _%val299437%_)))
                    (gxc#__fold-flow-values
                     _%graph299417%_
                     _%produce299428%_
                     _%merge299434%_
                     _%discard299440%_)))
                 (_%graph299447%_ _%graph299373%_)
                 (_%definitions299450%_ (reverse! _%definitions299386%_))
                 (_%discards299453%_ (reverse! _%discards299389%_))
                 (_%result299456%_ _%result299444%_)
                 (_%graph299463%_
                  (let ((_%val299460%_ _%graph299447%_)) _%val299460%_))
                 (_%definitions299476%_
                  (let ((_%val299471%_ _%definitions299450%_))
                    (if (let () (##fast-call list-of?__1 true _%val299471%_))
                        _%val299471%_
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
                             _%val299471%_))
                          '#!void))))
                 (_%discards299484%_ _%discards299453%_)
                 (_%result299495%_ _%result299456%_))
            (gxc#__make-flow-values
             _%graph299463%_
             _%definitions299476%_
             _%discards299484%_
             _%result299495%_))))))
  (define gxc#flow-graph-values
    (lambda (_%graph299340%_)
      (let ((_%graph299352%_
             (let ((_%val299349%_ _%graph299340%_))
               (if (##structure-direct-instance-of?
                    _%val299349%_
                    'gxc#flow-graph::t)
                   _%val299349%_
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
                        _%val299349%_))
                     '#!void)))))
        (gxc#__flow-graph-values _%graph299352%_))))
  (define gxc#lower-flow-values
    (lambda (_%stx299322%_)
      (let* ((_%graph299325%_ (gxc#lower-flow-graph _%stx299322%_))
             (_%graph299332%_
              (let ((_%val299329%_ _%graph299325%_)) _%val299329%_)))
        (gxc#__flow-graph-values _%graph299332%_))))
  (define gxc#__verify-flow-values
    (lambda (_%view297857%_)
      (let ((_%view297866%_ _%view297857%_))
        (let ((_%definitions297878%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%producers297879%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%joins297880%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%discards297881%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%seen297882%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%seen-discards297883%_
               (let () (declare (not safe)) (make-hash-table-eq))))
          (letrec ((_%__register!297889%_
                    (lambda (_%table299189%_ _%key299190%_ _%value299191%_)
                      (let ((_%table299200%_ _%table299189%_))
                        (if (let* ((_%h299218%_ _%table299200%_)
                                   (_%key299221%_ _%key299190%_)
                                   (_%key299242%_
                                    (let ((_%owner299234%_ _%h299218%_)
                                          (_%candidate299236%_ _%key299221%_))
                                      _%candidate299236%_)))
                              (##fast-call
                               __hash-get
                               _%h299218%_
                               _%key299242%_))
                            (let* ((_%where299244%_
                                    '"\"gerbil/compiler/optimize-flow.ss\"@225.39-225.48")
                                   (_%origin299247%_ 'register!)
                                   (_%message299250%_
                                    '"duplicate value-flow definition")
                                   (_%irritants299253%_
                                    (cons _%key299190%_ '()))
                                   (_%message299260%_
                                    (let ((_%val299257%_ _%message299250%_))
                                      _%val299257%_))
                                   (_%irritants299273%_ _%irritants299253%_))
                              (##fast-call
                               gxc#__raise-compiler-bug
                               _%where299244%_
                               _%origin299247%_
                               _%message299260%_
                               _%irritants299273%_))
                            '#!void)
                        (let* ((_%h299282%_ _%table299200%_)
                               (_%key299285%_ _%key299190%_)
                               (_%value299288%_ _%value299191%_)
                               (_%key299310%_
                                (let ((_%owner299302%_ _%h299282%_)
                                      (_%candidate299304%_ _%key299285%_))
                                  _%candidate299304%_))
                               (_%value299320%_
                                (let ((_%owner299312%_ _%h299282%_)
                                      (_%candidate299314%_ _%value299288%_))
                                  _%candidate299314%_)))
                          (##fast-call
                           __hash-put!
                           _%h299282%_
                           _%key299310%_
                           _%value299320%_)))))
                   (_%register!297890%_
                    (lambda (_%table299166%_ _%key299167%_ _%value299168%_)
                      (let ((_%table299177%_
                             (let ((_g304978_ _%table299166%_))
                               (if (##structure-direct-instance-of?
                                    _g304978_
                                    'HashTable::t)
                                   _g304978_
                                   (let ()
                                     (##fast-call
                                      cast-adapt
                                      HashTable::interface
                                      _g304978_))))))
                        (declare (not safe))
                        (_%__register!297889%_
                         _%table299177%_
                         _%key299167%_
                         _%value299168%_))))
                   (_%__use297892%_
                    (lambda (_%value299035%_)
                      (let ((_%value299044%_ _%value299035%_))
                        (if (let* ((_%h299062%_ _%seen297882%_)
                                   (_%key299065%_
                                    (##unchecked-structure-ref
                                     _%value299044%_
                                     '1
                                     '#f
                                     '#f))
                                   (_%key299086%_
                                    (let ((_%owner299078%_ _%h299062%_)
                                          (_%candidate299080%_ _%key299065%_))
                                      _%candidate299080%_)))
                              (##fast-call
                               __hash-get
                               _%h299062%_
                               _%key299086%_))
                            (let* ((_%where299088%_
                                    '"\"gerbil/compiler/optimize-flow.ss\"@228.43-228.46")
                                   (_%origin299091%_ 'use)
                                   (_%message299094%_
                                    '"shared value-flow definition")
                                   (_%irritants299097%_
                                    (cons (##unchecked-structure-ref
                                           _%value299044%_
                                           '1
                                           '#f
                                           '#f)
                                          '()))
                                   (_%message299104%_
                                    (let ((_%val299101%_ _%message299094%_))
                                      _%val299101%_))
                                   (_%irritants299117%_ _%irritants299097%_))
                              (##fast-call
                               gxc#__raise-compiler-bug
                               _%where299088%_
                               _%origin299091%_
                               _%message299104%_
                               _%irritants299117%_))
                            '#!void)
                        (let* ((_%h299126%_ _%seen297882%_)
                               (_%key299129%_
                                (##unchecked-structure-ref
                                 _%value299044%_
                                 '1
                                 '#f
                                 '#f))
                               (_%value299132%_ '#t)
                               (_%key299154%_
                                (let ((_%owner299146%_ _%h299126%_)
                                      (_%candidate299148%_ _%key299129%_))
                                  _%candidate299148%_))
                               (_%value299164%_
                                (let ((_%owner299156%_ _%h299126%_)
                                      (_%candidate299158%_ _%value299132%_))
                                  _%candidate299158%_)))
                          (##fast-call
                           __hash-put!
                           _%h299126%_
                           _%key299154%_
                           _%value299164%_))
                        (##unchecked-structure-ref
                         _%value299044%_
                         '1
                         '#f
                         '#f))))
                   (_%use297893%_
                    (lambda (_%value299011%_)
                      (let ((_%value299023%_
                             (let ((_%val299020%_ _%value299011%_))
                               (if (##structure-instance-of?
                                    _%val299020%_
                                    'gxc#flow-value::t)
                                   _%val299020%_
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
                                        _%val299020%_))
                                     '#!void)))))
                        (declare (not safe))
                        (_%__use297892%_ _%value299023%_))))
                   (_%__produce297895%_
                    (lambda (_%block298905%_)
                      (let* ((_%block298914%_ _%block298905%_)
                             (_%value298998%_
                              (let ((_%val298995%_
                                     (let ((_%$e298958%_
                                            (let* ((_%h298932%_
                                                    _%producers297879%_)
                                                   (_%key298935%_
                                                    _%block298914%_)
                                                   (_%key298956%_
                                                    (let ((_%owner298948%_
                                                           _%h298932%_)
                                                          (_%candidate298950%_
                                                           _%key298935%_))
                                                      _%candidate298950%_)))
                                              (##fast-call
                                               __hash-get
                                               _%h298932%_
                                               _%key298956%_))))
                                       (if _%$e298958%_
                                           _%$e298958%_
                                           (let* ((_%where298961%_
                                                   '"\"gerbil/compiler/optimize-flow.ss\"@233.24-233.31")
                                                  (_%origin298964%_ 'produce)
                                                  (_%message298967%_
                                                   '"missing bundle producer")
                                                  (_%irritants298970%_
                                                   (cons _%block298914%_ '()))
                                                  (_%message298977%_
                                                   (let ((_%val298974%_
                                                          _%message298967%_))
                                                     _%val298974%_))
                                                  (_%irritants298991%_
                                                   _%irritants298970%_))
                                             (##fast-call
                                              gxc#__raise-compiler-bug
                                              _%where298961%_
                                              _%origin298964%_
                                              _%message298977%_
                                              _%irritants298991%_))))))
                                (if (##structure-direct-instance-of?
                                     _%val298995%_
                                     'gxc#flow-bundle::t)
                                    _%val298995%_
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
                                         _%val298995%_))
                                      '#!void))))
                             (_%value299005%_
                              (let ((_%val299002%_ _%value298998%_))
                                _%val299002%_)))
                        (declare (not safe))
                        (_%__use297892%_ _%value299005%_))))
                   (_%produce297896%_
                    (lambda (_%block298881%_)
                      (let ((_%block298893%_
                             (let ((_%val298890%_ _%block298881%_))
                               (if (fixnum? _%val298890%_)
                                   _%val298890%_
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
                                        _%val298890%_))
                                     '#!void)))))
                        (declare (not safe))
                        (_%__produce297895%_ _%block298893%_))))
                   (_%__merge297898%_
                    (lambda (_%branch298634%_
                             _%K-arm298635%_
                             _%K298636%_
                             _%E-arm298637%_
                             _%E298638%_)
                      (let* ((_%branch298647%_ _%branch298634%_)
                             (_%K-arm298652%_ _%K-arm298635%_)
                             (_%K298655%_ _%K298636%_)
                             (_%E-arm298658%_ _%E-arm298637%_)
                             (_%E298661%_ _%E298638%_)
                             (_%node298740%_
                              (let ((_%$e298703%_
                                     (let* ((_%h298677%_ _%joins297880%_)
                                            (_%key298680%_ _%branch298647%_)
                                            (_%key298701%_
                                             (let ((_%owner298693%_
                                                    _%h298677%_)
                                                   (_%candidate298695%_
                                                    _%key298680%_))
                                               _%candidate298695%_)))
                                       (##fast-call
                                        __hash-get
                                        _%h298677%_
                                        _%key298701%_))))
                                (if _%$e298703%_
                                    _%$e298703%_
                                    (let* ((_%where298706%_
                                            '"\"gerbil/compiler/optimize-flow.ss\"@237.28-237.33")
                                           (_%origin298709%_ 'merge)
                                           (_%message298712%_
                                            '"missing bundle join")
                                           (_%irritants298715%_
                                            (cons _%branch298647%_ '()))
                                           (_%message298722%_
                                            (let ((_%val298719%_
                                                   _%message298712%_))
                                              _%val298719%_))
                                           (_%irritants298736%_
                                            _%irritants298715%_))
                                      (##fast-call
                                       gxc#__raise-compiler-bug
                                       _%where298706%_
                                       _%origin298709%_
                                       _%message298722%_
                                       _%irritants298736%_)))))
                             (_%node298745%_
                              (let ((_%val298742%_ _%node298740%_))
                                (if (##structure-direct-instance-of?
                                     _%val298742%_
                                     'gxc#flow-value-join::t)
                                    _%val298742%_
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
                                         _%val298742%_))
                                      '#!void)))))
                        (let ((_%expected298817%_
                               (let* ((_%inputs298802%_
                                       (let* ((_%K-arm298749%_ _%K-arm298652%_)
                                              (_%K298752%_ _%K298655%_)
                                              (_%E-arm298755%_ _%E-arm298658%_)
                                              (_%E298758%_ _%E298661%_)
                                              (_%K-arm298765%_
                                               (let ((_%val298762%_
                                                      _%K-arm298749%_))
                                                 _%val298762%_))
                                              (_%K298781%_ _%K298752%_)
                                              (_%E-arm298787%_
                                               (let ((_%val298784%_
                                                      _%E-arm298755%_))
                                                 _%val298784%_))
                                              (_%E298798%_ _%E298758%_))
                                         (gxc#__flow-value-inputs
                                          _%K-arm298765%_
                                          _%K298781%_
                                          _%E-arm298787%_
                                          _%E298798%_)))
                                      (_%inputs298811%_ _%inputs298802%_))
                                 (gxc#__flow-value-input-pairs
                                  _%inputs298811%_))))
                          (if (equal? (let* ((_%inputs298820%_
                                              (##unchecked-structure-ref
                                               _%node298745%_
                                               '3
                                               '#f
                                               '#f))
                                             (_%inputs298829%_
                                              _%inputs298820%_))
                                        (gxc#__flow-value-input-pairs
                                         _%inputs298829%_))
                                      _%expected298817%_)
                              '#!void
                              (let* ((_%where298835%_
                                      '"\"gerbil/compiler/optimize-flow.ss\"@240.18-240.23")
                                     (_%origin298838%_ 'merge)
                                     (_%message298841%_
                                      '"invalid bundle join inputs")
                                     (_%irritants298844%_
                                      (cons _%node298745%_
                                            (cons _%expected298817%_ '())))
                                     (_%message298851%_
                                      (let ((_%val298848%_ _%message298841%_))
                                        _%val298848%_))
                                     (_%irritants298864%_ _%irritants298844%_))
                                (##fast-call
                                 gxc#__raise-compiler-bug
                                 _%where298835%_
                                 _%origin298838%_
                                 _%message298851%_
                                 _%irritants298864%_))))
                        (let* ((_%value298868%_ _%node298745%_)
                               (_%value298875%_
                                (let ((_%val298872%_ _%value298868%_))
                                  _%val298872%_)))
                          (declare (not safe))
                          (_%__use297892%_ _%value298875%_)))))
                   (_%merge297899%_
                    (lambda (_%branch298572%_
                             _%K-arm298573%_
                             _%K298574%_
                             _%E-arm298575%_
                             _%E298576%_)
                      (let* ((_%branch298588%_
                              (let ((_%val298585%_ _%branch298572%_))
                                (if (fixnum? _%val298585%_)
                                    _%val298585%_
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
                                         _%val298585%_))
                                      '#!void))))
                             (_%K-arm298596%_
                              (let ((_%val298593%_ _%K-arm298573%_))
                                (if (fixnum? _%val298593%_)
                                    _%val298593%_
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
                                         _%val298593%_))
                                      '#!void))))
                             (_%K298607%_
                              (let ((_%val298599%_ _%K298574%_))
                                (if (or (not _%val298599%_)
                                        (fixnum? _%val298599%_))
                                    _%val298599%_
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
                                         _%val298599%_))
                                      '#!void))))
                             (_%E-arm298613%_
                              (let ((_%val298610%_ _%E-arm298575%_))
                                (if (fixnum? _%val298610%_)
                                    _%val298610%_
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
                                         _%val298610%_))
                                      '#!void))))
                             (_%E298624%_
                              (let ((_%val298616%_ _%E298576%_))
                                (if (or (not _%val298616%_)
                                        (fixnum? _%val298616%_))
                                    _%val298616%_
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
                                         _%val298616%_))
                                      '#!void)))))
                        (declare (not safe))
                        (_%__merge297898%_
                         _%branch298588%_
                         _%K-arm298596%_
                         _%K298607%_
                         _%E-arm298613%_
                         _%E298624%_))))
                   (_%__discard297901%_
                    (lambda (_%value298418%_ _%target298419%_)
                      (let* ((_%value298428%_ _%value298418%_)
                             (_%target298433%_ _%target298419%_)
                             (_%node298512%_
                              (let ((_%$e298475%_
                                     (let* ((_%h298449%_ _%discards297881%_)
                                            (_%key298452%_ _%value298428%_)
                                            (_%key298473%_
                                             (let ((_%owner298465%_
                                                    _%h298449%_)
                                                   (_%candidate298467%_
                                                    _%key298452%_))
                                               _%candidate298467%_)))
                                       (##fast-call
                                        __hash-get
                                        _%h298449%_
                                        _%key298473%_))))
                                (if _%$e298475%_
                                    _%$e298475%_
                                    (let* ((_%where298478%_
                                            '"\"gerbil/compiler/optimize-flow.ss\"@244.28-244.35")
                                           (_%origin298481%_ 'discard)
                                           (_%message298484%_
                                            '"missing bundle discard")
                                           (_%irritants298487%_
                                            (cons _%value298428%_
                                                  (cons _%target298433%_ '())))
                                           (_%message298494%_
                                            (let ((_%val298491%_
                                                   _%message298484%_))
                                              _%val298491%_))
                                           (_%irritants298508%_
                                            _%irritants298487%_))
                                      (##fast-call
                                       gxc#__raise-compiler-bug
                                       _%where298478%_
                                       _%origin298481%_
                                       _%message298494%_
                                       _%irritants298508%_)))))
                             (_%node298517%_
                              (let ((_%val298514%_ _%node298512%_))
                                (if (##structure-direct-instance-of?
                                     _%val298514%_
                                     'gxc#flow-discard::t)
                                    _%val298514%_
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
                                         _%val298514%_))
                                      '#!void)))))
                        (if (eqv? (##unchecked-structure-ref
                                   _%node298517%_
                                   '2
                                   '#f
                                   '#f)
                                  _%target298433%_)
                            '#!void
                            (let* ((_%where298521%_
                                    '"\"gerbil/compiler/optimize-flow.ss\"@246.16-246.23")
                                   (_%origin298524%_ 'discard)
                                   (_%message298527%_
                                    '"invalid bundle discard target")
                                   (_%irritants298530%_
                                    (cons _%node298517%_
                                          (cons _%target298433%_ '())))
                                   (_%message298537%_
                                    (let ((_%val298534%_ _%message298527%_))
                                      _%val298534%_))
                                   (_%irritants298550%_ _%irritants298530%_))
                              (##fast-call
                               gxc#__raise-compiler-bug
                               _%where298521%_
                               _%origin298524%_
                               _%message298537%_
                               _%irritants298550%_)))
                        (let* ((_%table298554%_ _%seen-discards297883%_)
                               (_%key298557%_ _%value298428%_)
                               (_%value298560%_ '#t)
                               (_%table298564%_ _%table298554%_))
                          (declare (not safe))
                          (_%__register!297889%_
                           _%table298564%_
                           _%key298557%_
                           _%value298560%_)))))
                   (_%discard297902%_
                    (lambda (_%value298387%_ _%target298388%_)
                      (let* ((_%value298400%_
                              (let ((_%val298397%_ _%value298387%_))
                                (if (fixnum? _%val298397%_)
                                    _%val298397%_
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
                                         _%val298397%_))
                                      '#!void))))
                             (_%target298408%_
                              (let ((_%val298405%_ _%target298388%_))
                                (if (fixnum? _%val298405%_)
                                    _%val298405%_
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
                                         _%val298405%_))
                                      '#!void)))))
                        (declare (not safe))
                        (_%__discard297901%_
                         _%value298400%_
                         _%target298408%_)))))
            (for-each
             (lambda (_%node297904%_)
               (let ((_%node297916%_
                      (let ((_%val297913%_ _%node297904%_))
                        (if (##structure-instance-of?
                             _%val297913%_
                             'gxc#flow-value::t)
                            _%val297913%_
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
                                 _%val297913%_))
                              '#!void)))))
                 (if (##fx< (##unchecked-structure-ref
                             _%node297916%_
                             '1
                             '#f
                             '#f)
                            '0)
                     (let* ((_%where297928%_
                             '"\"gerbil/compiler/optimize-flow.ss\"@250.34-250.52")
                            (_%origin297931%_ 'verify-flow-values)
                            (_%message297934%_ '"negative value id")
                            (_%irritants297937%_
                             (cons (##unchecked-structure-ref
                                    _%node297916%_
                                    '1
                                    '#f
                                    '#f)
                                   '()))
                            (_%message297944%_
                             (let ((_%val297941%_ _%message297934%_))
                               _%val297941%_))
                            (_%irritants297958%_ _%irritants297937%_))
                       (##fast-call
                        gxc#__raise-compiler-bug
                        _%where297928%_
                        _%origin297931%_
                        _%message297944%_
                        _%irritants297958%_))
                     '#!void)
                 (let* ((_%table297962%_ _%definitions297878%_)
                        (_%key297965%_
                         (##unchecked-structure-ref _%node297916%_ '1 '#f '#f))
                        (_%value297968%_ _%node297916%_)
                        (_%table297972%_ _%table297962%_))
                   (declare (not safe))
                   (_%__register!297889%_
                    _%table297972%_
                    _%key297965%_
                    _%value297968%_))
                 (if (##structure-direct-instance-of?
                      _%node297916%_
                      'gxc#flow-bundle::t)
                     (let* ((_%node297984%_
                             (let ((_%val297981%_ _%node297916%_))
                               _%val297981%_))
                            (_%table297988%_ _%producers297879%_)
                            (_%key297991%_
                             (##unchecked-structure-ref
                              _%node297984%_
                              '2
                              '#f
                              '#f))
                            (_%value297994%_ _%node297984%_)
                            (_%table297998%_ _%table297988%_))
                       (declare (not safe))
                       (_%__register!297889%_
                        _%table297998%_
                        _%key297991%_
                        _%value297994%_))
                     (if (##structure-direct-instance-of?
                          _%node297916%_
                          'gxc#flow-value-join::t)
                         (let* ((_%node298010%_
                                 (let ((_%val298007%_ _%node297916%_))
                                   _%val298007%_))
                                (_%table298014%_ _%joins297880%_)
                                (_%key298017%_
                                 (##unchecked-structure-ref
                                  _%node298010%_
                                  '2
                                  '#f
                                  '#f))
                                (_%value298020%_ _%node298010%_)
                                (_%table298024%_ _%table298014%_))
                           (declare (not safe))
                           (_%__register!297889%_
                            _%table298024%_
                            _%key298017%_
                            _%value298020%_))
                         (let* ((_%where298033%_
                                 '"\"gerbil/compiler/optimize-flow.ss\"@257.21-257.39")
                                (_%origin298036%_ 'verify-flow-values)
                                (_%message298039%_
                                 '"invalid bundle definition")
                                (_%irritants298042%_ (cons _%node297916%_ '()))
                                (_%message298049%_
                                 (let ((_%val298046%_ _%message298039%_))
                                   _%val298046%_))
                                (_%irritants298063%_ _%irritants298042%_))
                           (##fast-call
                            gxc#__raise-compiler-bug
                            _%where298033%_
                            _%origin298036%_
                            _%message298049%_
                            _%irritants298063%_))))))
             (##unchecked-structure-ref _%view297866%_ '2 '#f '#f))
            (for-each
             (lambda (_%node298067%_)
               (let ((_%node298079%_
                      (let ((_%val298076%_ _%node298067%_))
                        (if (##structure-direct-instance-of?
                             _%val298076%_
                             'gxc#flow-discard::t)
                            _%val298076%_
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
                                 _%val298076%_))
                              '#!void)))))
                 (if (let* ((_%h298097%_ _%definitions297878%_)
                            (_%key298100%_
                             (##unchecked-structure-ref
                              _%node298079%_
                              '1
                              '#f
                              '#f))
                            (_%key298121%_
                             (let ((_%owner298113%_ _%h298097%_)
                                   (_%candidate298115%_ _%key298100%_))
                               _%candidate298115%_)))
                       (##fast-call __hash-get _%h298097%_ _%key298121%_))
                     '#!void
                     (let* ((_%where298123%_
                             '"\"gerbil/compiler/optimize-flow.ss\"@262.16-262.34")
                            (_%origin298126%_ 'verify-flow-values)
                            (_%message298129%_ '"undefined discarded bundle")
                            (_%irritants298132%_
                             (cons (##unchecked-structure-ref
                                    _%node298079%_
                                    '1
                                    '#f
                                    '#f)
                                   '()))
                            (_%message298139%_
                             (let ((_%val298136%_ _%message298129%_))
                               _%val298136%_))
                            (_%irritants298152%_ _%irritants298132%_))
                       (##fast-call
                        gxc#__raise-compiler-bug
                        _%where298123%_
                        _%origin298126%_
                        _%message298139%_
                        _%irritants298152%_)))
                 (let* ((_%table298156%_ _%discards297881%_)
                        (_%key298159%_
                         (##unchecked-structure-ref _%node298079%_ '1 '#f '#f))
                        (_%value298162%_ _%node298079%_)
                        (_%table298166%_ _%table298156%_))
                   (declare (not safe))
                   (_%__register!297889%_
                    _%table298166%_
                    _%key298159%_
                    _%value298162%_))))
             (##unchecked-structure-ref _%view297866%_ '3 '#f '#f))
            (let ((_%result298217%_
                   (let* ((_%graph298174%_
                           (##unchecked-structure-ref
                            _%view297866%_
                            '1
                            '#f
                            '#f))
                          (_%produce298177%_ _%produce297896%_)
                          (_%merge298180%_ _%merge297899%_)
                          (_%discard298183%_ _%discard297902%_)
                          (_%graph298190%_
                           (let ((_%val298187%_ _%graph298174%_))
                             _%val298187%_))
                          (_%produce298201%_
                           (let ((_%val298198%_ _%produce298177%_))
                             _%val298198%_))
                          (_%merge298207%_
                           (let ((_%val298204%_ _%merge298180%_))
                             _%val298204%_))
                          (_%discard298213%_
                           (let ((_%val298210%_ _%discard298183%_))
                             _%val298210%_)))
                     (gxc#__fold-flow-values
                      _%graph298190%_
                      _%produce298201%_
                      _%merge298207%_
                      _%discard298213%_))))
              (if (eqv? _%result298217%_
                        (##unchecked-structure-ref _%view297866%_ '4 '#f '#f))
                  '#!void
                  (let* ((_%where298220%_
                          '"\"gerbil/compiler/optimize-flow.ss\"@267.14-267.32")
                         (_%origin298223%_ 'verify-flow-values)
                         (_%message298226%_ '"invalid returned bundle")
                         (_%irritants298229%_
                          (cons (##unchecked-structure-ref
                                 _%view297866%_
                                 '4
                                 '#f
                                 '#f)
                                (cons _%result298217%_ '())))
                         (_%message298236%_
                          (let ((_%val298233%_ _%message298226%_))
                            _%val298233%_))
                         (_%irritants298249%_ _%irritants298229%_))
                    (##fast-call
                     gxc#__raise-compiler-bug
                     _%where298220%_
                     _%origin298223%_
                     _%message298236%_
                     _%irritants298249%_))))
            (if (##fx= (let ((_%h298258%_ _%definitions297878%_))
                         (##fast-call __hash-length _%h298258%_))
                       (let ((_%h298275%_ _%seen297882%_))
                         (##fast-call __hash-length _%h298275%_)))
                '#!void
                (let* ((_%where298287%_
                        '"\"gerbil/compiler/optimize-flow.ss\"@269.12-269.30")
                       (_%origin298290%_ 'verify-flow-values)
                       (_%message298293%_ '"orphan bundle definitions")
                       (_%irritants298296%_ (cons _%view297866%_ '()))
                       (_%message298303%_
                        (let ((_%val298300%_ _%message298293%_))
                          _%val298300%_))
                       (_%irritants298316%_ _%irritants298296%_))
                  (##fast-call
                   gxc#__raise-compiler-bug
                   _%where298287%_
                   _%origin298290%_
                   _%message298303%_
                   _%irritants298316%_)))
            (if (##fx= (let ((_%h298325%_ _%discards297881%_))
                         (##fast-call __hash-length _%h298325%_))
                       (let ((_%h298342%_ _%seen-discards297883%_))
                         (##fast-call __hash-length _%h298342%_)))
                '#!void
                (let* ((_%where298354%_
                        '"\"gerbil/compiler/optimize-flow.ss\"@271.12-271.30")
                       (_%origin298357%_ 'verify-flow-values)
                       (_%message298360%_ '"orphan bundle discards")
                       (_%irritants298363%_ (cons _%view297866%_ '()))
                       (_%message298370%_
                        (let ((_%val298367%_ _%message298360%_))
                          _%val298367%_))
                       (_%irritants298383%_ _%irritants298363%_))
                  (##fast-call
                   gxc#__raise-compiler-bug
                   _%where298354%_
                   _%origin298357%_
                   _%message298370%_
                   _%irritants298383%_)))
            '#t)))))
  (define gxc#verify-flow-values
    (lambda (_%view297833%_)
      (let ((_%view297845%_
             (let ((_%val297842%_ _%view297833%_))
               (if (##structure-direct-instance-of?
                    _%val297842%_
                    'gxc#flow-values::t)
                   _%val297842%_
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
                        _%val297842%_))
                     '#!void)))))
        (gxc#__verify-flow-values _%view297845%_))))
  (define gxc#__flow-values->syntax
    (lambda (_%view297785%_)
      (let ((_%view297794%_ _%view297785%_))
        (let* ((_%view297806%_ _%view297794%_)
               (_%view297813%_
                (let ((_%val297810%_ _%view297806%_)) _%val297810%_)))
          (gxc#__verify-flow-values _%view297813%_))
        (let* ((_%graph297820%_
                (##unchecked-structure-ref _%view297794%_ '1 '#f '#f))
               (_%graph297827%_
                (let ((_%val297824%_ _%graph297820%_)) _%val297824%_)))
          (gxc#__flow-graph->syntax _%graph297827%_)))))
  (define gxc#flow-values->syntax
    (lambda (_%view297761%_)
      (let ((_%view297773%_
             (let ((_%val297770%_ _%view297761%_))
               (if (##structure-direct-instance-of?
                    _%val297770%_
                    'gxc#flow-values::t)
                   _%val297770%_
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
                        _%val297770%_))
                     '#!void)))))
        (gxc#__flow-values->syntax _%view297773%_))))
  (define gxc#flow-analysis::t
    (let ((__tmp305027 (list))
          (__tmp305026
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-analysis::t
       'flow-analysis
       __tmp305027
       '(entries exits normal)
       __tmp305026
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
    (lambda (_%entries297732%_ _%exits297733%_ _%normal297734%_)
      (let* ((_%entries297743%_ _%entries297732%_)
             (_%exits297748%_ _%exits297733%_)
             (_%normal297751%_ _%normal297734%_))
        (##structure
         gxc#flow-analysis::t
         _%entries297743%_
         _%exits297748%_
         _%normal297751%_))))
  (define gxc#make-flow-analysis
    (lambda (_%entries297693%_ _%exits297694%_ _%normal297695%_)
      (let* ((_%entries297704%_
              (let ((_g304980_ _%entries297693%_))
                (if (##structure-direct-instance-of? _g304980_ 'HashTable::t)
                    _g304980_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g304980_)))))
             (_%exits297709%_
              (let ((_g304981_ _%exits297694%_))
                (if (##structure-direct-instance-of? _g304981_ 'HashTable::t)
                    _g304981_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g304981_)))))
             (_%normal297722%_
              (let ((_%val297712%_ _%normal297695%_))
                (if (or (not _%val297712%_)
                        (let () (##fast-call list-of?__1 true _%val297712%_)))
                    _%val297712%_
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
                         _%val297712%_))
                      '#!void)))))
        (gxc#__make-flow-analysis
         _%entries297704%_
         _%exits297709%_
         _%normal297722%_))))
  (define gxc#__flow-analysis-entries-set!
    (lambda (_%$obj297668%_ _%entries297669%_)
      (let* ((_%$obj297678%_ _%$obj297668%_)
             (_%entries297683%_ _%entries297669%_))
        (##unchecked-structure-set!
         _%$obj297678%_
         _%entries297683%_
         '1
         '#f
         '#f))))
  (define gxc#flow-analysis-entries-set!
    (lambda (_%$obj297639%_ _%entries297640%_)
      (let* ((_%$obj297653%_
              (let ((_%val297650%_ _%$obj297639%_))
                (if (##structure-direct-instance-of?
                     _%val297650%_
                     'gxc#flow-analysis::t)
                    _%val297650%_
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
                         _%val297650%_))
                      '#!void))))
             (_%entries297658%_
              (let ((_g304982_ _%entries297640%_))
                (if (##structure-direct-instance-of? _g304982_ 'HashTable::t)
                    _g304982_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g304982_))))))
        (gxc#__flow-analysis-entries-set! _%$obj297653%_ _%entries297658%_))))
  (define gxc#__flow-analysis-exits-set!
    (lambda (_%$obj297614%_ _%exits297615%_)
      (let* ((_%$obj297624%_ _%$obj297614%_) (_%exits297629%_ _%exits297615%_))
        (##unchecked-structure-set!
         _%$obj297624%_
         _%exits297629%_
         '2
         '#f
         '#f))))
  (define gxc#flow-analysis-exits-set!
    (lambda (_%$obj297585%_ _%exits297586%_)
      (let* ((_%$obj297599%_
              (let ((_%val297596%_ _%$obj297585%_))
                (if (##structure-direct-instance-of?
                     _%val297596%_
                     'gxc#flow-analysis::t)
                    _%val297596%_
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
                         _%val297596%_))
                      '#!void))))
             (_%exits297604%_
              (let ((_g304983_ _%exits297586%_))
                (if (##structure-direct-instance-of? _g304983_ 'HashTable::t)
                    _g304983_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g304983_))))))
        (gxc#__flow-analysis-exits-set! _%$obj297599%_ _%exits297604%_))))
  (define gxc#__flow-analysis-normal-set!
    (lambda (_%$obj297560%_ _%normal297561%_)
      (let* ((_%$obj297570%_ _%$obj297560%_)
             (_%normal297575%_ _%normal297561%_))
        (##unchecked-structure-set!
         _%$obj297570%_
         _%normal297575%_
         '3
         '#f
         '#f))))
  (define gxc#flow-analysis-normal-set!
    (lambda (_%$obj297520%_ _%normal297522%_)
      (let* ((_%$obj297535%_
              (let ((_%val297532%_ _%$obj297520%_))
                (if (##structure-direct-instance-of?
                     _%val297532%_
                     'gxc#flow-analysis::t)
                    _%val297532%_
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
                         _%val297532%_))
                      '#!void))))
             (_%normal297550%_
              (let ((_%val297540%_ _%normal297522%_))
                (if (or (not _%val297540%_)
                        (let () (##fast-call list-of?__1 true _%val297540%_)))
                    _%val297540%_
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
                         _%val297540%_))
                      '#!void)))))
        (gxc#__flow-analysis-normal-set! _%$obj297535%_ _%normal297550%_))))
  (define gxc#__analyze-flow-graph__%
    (lambda (_%graph296573%_
             _%incoming296574%_
             _%transfer296575%_
             _%split296576%_
             _%join296577%_
             _%visit296578%_)
      (let* ((_%graph296587%_ _%graph296573%_)
             (_%incoming296592%_ _%incoming296574%_)
             (_%transfer296595%_ _%transfer296575%_)
             (_%split296598%_ _%split296576%_)
             (_%join296601%_ _%join296577%_))
        (let* ((_%graph296611%_ _%graph296587%_)
               (_%graph296618%_
                (let ((_%val296615%_ _%graph296611%_)) _%val296615%_)))
          (gxc#__verify-flow-graph _%graph296618%_))
        (let ((_%blocks296625%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%entries296626%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%exits296627%_
               (let () (declare (not safe)) (make-hash-table-eq))))
          (letrec ((_%__lookup296632%_
                    (lambda (_%id297409%_)
                      (let* ((_%id297418%_ _%id297409%_)
                             (_%val297499%_
                              (let ((_%$e297462%_
                                     (let* ((_%h297436%_ _%blocks296625%_)
                                            (_%key297439%_ _%id297418%_)
                                            (_%key297460%_
                                             (let ((_%owner297452%_
                                                    _%h297436%_)
                                                   (_%candidate297454%_
                                                    _%key297439%_))
                                               _%candidate297454%_)))
                                       (##fast-call
                                        __hash-get
                                        _%h297436%_
                                        _%key297460%_))))
                                (if _%$e297462%_
                                    _%$e297462%_
                                    (let* ((_%where297465%_
                                            '"\"gerbil/compiler/optimize-flow.ss\"@301.40-301.46")
                                           (_%origin297468%_ 'lookup)
                                           (_%message297471%_
                                            '"missing flow block")
                                           (_%irritants297474%_
                                            (cons _%id297418%_ '()))
                                           (_%message297481%_
                                            (let ((_%val297478%_
                                                   _%message297471%_))
                                              _%val297478%_))
                                           (_%irritants297495%_
                                            _%irritants297474%_))
                                      (##fast-call
                                       gxc#__raise-compiler-bug
                                       _%where297465%_
                                       _%origin297468%_
                                       _%message297481%_
                                       _%irritants297495%_))))))
                        (if (##structure-direct-instance-of?
                             _%val297499%_
                             'gxc#flow-block::t)
                            _%val297499%_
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
                                 _%val297499%_))
                              '#!void)))))
                   (_%lookup296633%_
                    (lambda (_%id297385%_)
                      (let ((_%id297397%_
                             (let ((_%val297394%_ _%id297385%_))
                               (if (fixnum? _%val297394%_)
                                   _%val297394%_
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
                                        _%val297394%_))
                                     '#!void)))))
                        (declare (not safe))
                        (_%__lookup296632%_ _%id297397%_))))
                   (_%__walk296635%_
                    (lambda (_%id296847%_ _%stop296848%_ _%path296849%_)
                      (let* ((_%id296858%_ _%id296847%_)
                             (_%stop296863%_ _%stop296848%_)
                             (_%path296866%_ _%path296849%_))
                        (if _%path296866%_
                            (if (eqv? _%id296858%_ _%stop296863%_)
                                _%path296866%_
                                (let* ((_%block296894%_
                                        (let* ((_%id296879%_ _%id296858%_)
                                               (_%id296886%_
                                                (let ((_%val296883%_
                                                       _%id296879%_))
                                                  (if (fixnum? _%val296883%_)
                                                      _%val296883%_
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
                                                           _%val296883%_))
                                                        '#!void)))))
                                          (declare (not safe))
                                          (_%__lookup296632%_ _%id296886%_)))
                                       (_%block296899%_
                                        (let ((_%val296896%_ _%block296894%_))
                                          _%val296896%_)))
                                  (let* ((_%h296908%_ _%entries296626%_)
                                         (_%key296911%_ _%id296858%_)
                                         (_%value296914%_ _%path296866%_)
                                         (_%key296936%_
                                          (let ((_%owner296928%_ _%h296908%_)
                                                (_%candidate296930%_
                                                 _%key296911%_))
                                            _%candidate296930%_))
                                         (_%value296946%_
                                          (let ((_%owner296938%_ _%h296908%_)
                                                (_%candidate296940%_
                                                 _%value296914%_))
                                            _%candidate296940%_)))
                                    (##fast-call
                                     __hash-put!
                                     _%h296908%_
                                     _%key296936%_
                                     _%value296946%_))
                                  (let* ((_%exit296948%_
                                          (##unchecked-structure-ref
                                           _%block296899%_
                                           '3
                                           '#f
                                           '#f))
                                         (_%test296950%_
                                          (if (##structure-direct-instance-of?
                                               _%exit296948%_
                                               'gxc#flow-branch::t)
                                              (##unchecked-structure-ref
                                               _%exit296948%_
                                               '1
                                               '#f
                                               '#f)
                                              '#f)))
                                    (if _%visit296578%_
                                        (_%visit296578%_
                                         _%block296899%_
                                         _%path296866%_)
                                        '#!void)
                                    (if (##structure-direct-instance-of?
                                         _%exit296948%_
                                         'gxc#flow-abort::t)
                                        (let ()
                                          (let* ((_%h296963%_ _%exits296627%_)
                                                 (_%key296966%_ _%id296858%_)
                                                 (_%value296969%_ '#f)
                                                 (_%key296991%_
                                                  (let ((_%owner296983%_
                                                         _%h296963%_)
                                                        (_%candidate296985%_
                                                         _%key296966%_))
                                                    _%candidate296985%_))
                                                 (_%value297001%_
                                                  (let ((_%owner296993%_
                                                         _%h296963%_)
                                                        (_%candidate296995%_
                                                         _%value296969%_))
                                                    _%candidate296995%_)))
                                            (##fast-call
                                             __hash-put!
                                             _%h296963%_
                                             _%key296991%_
                                             _%value297001%_))
                                          '#f)
                                        (if (##structure-direct-instance-of?
                                             _%exit296948%_
                                             'gxc#flow-branch::t)
                                            (let* ((_%exit297007%_
                                                    (let ((_%val297004%_
                                                           _%exit296948%_))
                                                      _%val297004%_))
                                                   (_%out297021%_
                                                    (let ((_%val297011%_
                                                           (let ((__tmp305028
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##unchecked-structure-ref
                           _%exit297007%_
                           '1
                           '#f
                           '#f)))
                     (declare (not safe))
                     (_%transfer296595%_ __tmp305028 _%path296866%_))))
              (if (or (not _%val297011%_)
                      (let () (##fast-call list-of?__1 true _%val297011%_)))
                  _%val297011%_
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
                       _%val297011%_))
                    '#!void)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let* ((_%h297029%_
                                                      _%exits296627%_)
                                                     (_%key297032%_
                                                      _%id296858%_)
                                                     (_%value297035%_
                                                      _%out297021%_)
                                                     (_%key297057%_
                                                      (let ((_%owner297049%_
                                                             _%h297029%_)
                                                            (_%candidate297051%_
                                                             _%key297032%_))
                                                        _%candidate297051%_))
                                                     (_%value297067%_
                                                      (let ((_%owner297059%_
                                                             _%h297029%_)
                                                            (_%candidate297061%_
                                                             _%value297035%_))
                                                        _%candidate297061%_)))
                                                (##fast-call
                                                 __hash-put!
                                                 _%h297029%_
                                                 _%key297057%_
                                                 _%value297067%_))
                                              (if _%out297021%_
                                                  (let ((_g305029_
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%split296598%_
                                                            _%test296950%_
                                                            _%out297021%_))))
                                                    (begin
                                                      (let ((_g305030_
                                                             (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _g305029_)
                         (##values-length _g305029_)
                         1)))
                (if (not (##fx= _g305030_ 2))
                    (error "Context expects 2 values" _g305030_)))
              (let ((_%K297069%_ (##values-ref _g305029_ 0))
                    (_%E297070%_ (##values-ref _g305029_ 1)))
                (let* ((_%K-out297123%_
                        (let* ((_%id297072%_
                                (##unchecked-structure-ref
                                 _%exit297007%_
                                 '2
                                 '#f
                                 '#f))
                               (_%stop297075%_
                                (##unchecked-structure-ref
                                 _%exit297007%_
                                 '4
                                 '#f
                                 '#f))
                               (_%path297078%_ _%K297069%_)
                               (_%id297090%_ _%id297072%_)
                               (_%stop297106%_ _%stop297075%_)
                               (_%path297119%_
                                (let ((_%val297109%_ _%path297078%_))
                                  (if (or (not _%val297109%_)
                                          (let ()
                                            (##fast-call
                                             list-of?__1
                                             true
                                             _%val297109%_)))
                                      _%val297109%_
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
                                           _%val297109%_))
                                        '#!void)))))
                          (declare (not safe))
                          (_%__walk296635%_
                           _%id297090%_
                           _%stop297106%_
                           _%path297119%_)))
                       (_%E-out297176%_
                        (let* ((_%id297125%_
                                (##unchecked-structure-ref
                                 _%exit297007%_
                                 '3
                                 '#f
                                 '#f))
                               (_%stop297128%_
                                (##unchecked-structure-ref
                                 _%exit297007%_
                                 '4
                                 '#f
                                 '#f))
                               (_%path297131%_ _%E297070%_)
                               (_%id297143%_ _%id297125%_)
                               (_%stop297159%_ _%stop297128%_)
                               (_%path297172%_
                                (let ((_%val297162%_ _%path297131%_))
                                  (if (or (not _%val297162%_)
                                          (let ()
                                            (##fast-call
                                             list-of?__1
                                             true
                                             _%val297162%_)))
                                      _%val297162%_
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
                                           _%val297162%_))
                                        '#!void)))))
                          (declare (not safe))
                          (_%__walk296635%_
                           _%id297143%_
                           _%stop297159%_
                           _%path297172%_)))
                       (_%id297179%_
                        (##unchecked-structure-ref _%exit297007%_ '4 '#f '#f))
                       (_%stop297182%_ _%stop296863%_)
                       (_%path297185%_
                        (let ()
                          (declare (not safe))
                          (_%join296601%_ _%K-out297123%_ _%E-out297176%_)))
                       (_%id297197%_ _%id297179%_)
                       (_%stop297214%_ _%stop297182%_)
                       (_%path297227%_
                        (let ((_%val297217%_ _%path297185%_))
                          (if (or (not _%val297217%_)
                                  (let ()
                                    (##fast-call
                                     list-of?__1
                                     true
                                     _%val297217%_)))
                              _%val297217%_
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
                                   _%val297217%_))
                                '#!void)))))
                  (declare (not safe))
                  (_%__walk296635%_
                   _%id297197%_
                   _%stop297214%_
                   _%path297227%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '#f))
                                            (let ((_%out297242%_
                                                   (let ((_%val297232%_
                                                          (let ((__tmp305031
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##unchecked-structure-ref
                          _%block296899%_
                          '2
                          '#f
                          '#f)))
                    (declare (not safe))
                    (_%transfer296595%_ __tmp305031 _%path296866%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (or (not _%val297232%_)
                                                             (let ()
                                                               (##fast-call
                                                                list-of?__1
                                                                true
                                                                _%val297232%_)))
                                                         _%val297232%_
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
                      _%val297232%_))
                   '#!void)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let* ((_%h297251%_
                                                      _%exits296627%_)
                                                     (_%key297254%_
                                                      _%id296858%_)
                                                     (_%value297257%_
                                                      _%out297242%_)
                                                     (_%key297279%_
                                                      (let ((_%owner297271%_
                                                             _%h297251%_)
                                                            (_%candidate297273%_
                                                             _%key297254%_))
                                                        _%candidate297273%_))
                                                     (_%value297289%_
                                                      (let ((_%owner297281%_
                                                             _%h297251%_)
                                                            (_%candidate297283%_
                                                             _%value297257%_))
                                                        _%candidate297283%_)))
                                                (##fast-call
                                                 __hash-put!
                                                 _%h297251%_
                                                 _%key297279%_
                                                 _%value297289%_))
                                              (if (##structure-direct-instance-of?
                                                   _%exit296948%_
                                                   'gxc#flow-return::t)
                                                  _%out297242%_
                                                  (if (##structure-direct-instance-of?
                                                       _%exit296948%_
                                                       'gxc#flow-next::t)
                                                      (let* ((_%exit297296%_
                                                              (let ((_%val297293%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%exit296948%_))
                        _%val297293%_))
                     (_%id297300%_
                      (##unchecked-structure-ref _%exit297296%_ '1 '#f '#f))
                     (_%stop297303%_ _%stop296863%_)
                     (_%path297306%_ _%out297242%_)
                     (_%id297318%_ _%id297300%_)
                     (_%stop297333%_ _%stop297303%_)
                     (_%path297346%_ _%path297306%_))
                (declare (not safe))
                (_%__walk296635%_ _%id297318%_ _%stop297333%_ _%path297346%_))
              (let* ((_%where297351%_
                      '"\"gerbil/compiler/optimize-flow.ss\"@333.29-333.33")
                     (_%origin297354%_ 'walk)
                     (_%message297357%_ '"invalid flow exit")
                     (_%irritants297360%_ (cons _%exit296948%_ '()))
                     (_%message297367%_
                      (let ((_%val297364%_ _%message297357%_)) _%val297364%_))
                     (_%irritants297381%_ _%irritants297360%_))
                (##fast-call
                 gxc#__raise-compiler-bug
                 _%where297351%_
                 _%origin297354%_
                 _%message297367%_
                 _%irritants297381%_))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                            '#f))))
                   (_%walk296636%_
                    (lambda (_%id296792%_ _%stop296793%_ _%path296794%_)
                      (let* ((_%id296811%_
                              (let ((_%val296803%_ _%id296792%_))
                                (if (or (not _%val296803%_)
                                        (fixnum? _%val296803%_))
                                    _%val296803%_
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
                                         _%val296803%_))
                                      '#!void))))
                             (_%stop296824%_
                              (let ((_%val296816%_ _%stop296793%_))
                                (if (or (not _%val296816%_)
                                        (fixnum? _%val296816%_))
                                    _%val296816%_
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
                                         _%val296816%_))
                                      '#!void))))
                             (_%path296837%_
                              (let ((_%val296827%_ _%path296794%_))
                                (if (or (not _%val296827%_)
                                        (let ()
                                          (##fast-call
                                           list-of?__1
                                           true
                                           _%val296827%_)))
                                    _%val296827%_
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
                                         _%val296827%_))
                                      '#!void)))))
                        (declare (not safe))
                        (_%__walk296635%_
                         _%id296811%_
                         _%stop296824%_
                         _%path296837%_)))))
            (for-each
             (lambda (_%block296638%_)
               (let* ((_%block296650%_
                       (let ((_%val296647%_ _%block296638%_))
                         (if (##structure-direct-instance-of?
                              _%val296647%_
                              'gxc#flow-block::t)
                             _%val296647%_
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
                                  _%val296647%_))
                               '#!void))))
                      (_%h296668%_ _%blocks296625%_)
                      (_%key296671%_
                       (##unchecked-structure-ref _%block296650%_ '1 '#f '#f))
                      (_%value296674%_ _%block296650%_)
                      (_%key296696%_
                       (let ((_%owner296688%_ _%h296668%_)
                             (_%candidate296690%_ _%key296671%_))
                         _%candidate296690%_))
                      (_%value296706%_
                       (let ((_%owner296698%_ _%h296668%_)
                             (_%candidate296700%_ _%value296674%_))
                         _%candidate296700%_)))
                 (##fast-call
                  __hash-put!
                  _%h296668%_
                  _%key296696%_
                  _%value296706%_)))
             (##unchecked-structure-ref _%graph296587%_ '2 '#f '#f))
            (let* ((_%entries296708%_ _%entries296626%_)
                   (_%exits296711%_ _%exits296627%_)
                   (_%normal296766%_
                    (let* ((_%id296714%_
                            (##unchecked-structure-ref
                             _%graph296587%_
                             '1
                             '#f
                             '#f))
                           (_%stop296717%_ '#f)
                           (_%path296720%_ _%incoming296592%_)
                           (_%id296732%_ _%id296714%_)
                           (_%stop296749%_ _%stop296717%_)
                           (_%path296762%_ _%path296720%_))
                      (declare (not safe))
                      (_%__walk296635%_
                       _%id296732%_
                       _%stop296749%_
                       _%path296762%_)))
                   (_%entries296770%_ _%entries296708%_)
                   (_%exits296775%_ _%exits296711%_)
                   (_%normal296788%_ _%normal296766%_))
              (gxc#__make-flow-analysis
               _%entries296770%_
               _%exits296775%_
               _%normal296788%_)))))))
  (define gxc#__analyze-flow-graph__0
    (lambda (_%graph297505%_
             _%incoming297506%_
             _%transfer297507%_
             _%split297508%_
             _%join297509%_)
      (let ((_%visit297511%_ '#f))
        (gxc#__analyze-flow-graph__%
         _%graph297505%_
         _%incoming297506%_
         _%transfer297507%_
         _%split297508%_
         _%join297509%_
         _%visit297511%_))))
  (define gxc#__analyze-flow-graph
    (lambda (_g305032_
             _g305033_
             _g305034_
             _g305035_
             _g305036_
             #!optional
             (_g305037_ '#!missing-argument))
      (cond ((##eq? _g305037_ '#!missing-argument)
             (gxc#__analyze-flow-graph__0
              _g305032_
              _g305033_
              _g305034_
              _g305035_
              _g305036_))
            (else
             (gxc#__analyze-flow-graph__%
              _g305032_
              _g305033_
              _g305034_
              _g305035_
              _g305036_
              _g305037_)))))
  (define gxc#analyze-flow-graph__%
    (lambda (_%graph296494%_
             _%incoming296495%_
             _%transfer296496%_
             _%split296497%_
             _%join296498%_
             _%visit296499%_)
      (let* ((_%graph296511%_
              (let ((_%val296508%_ _%graph296494%_))
                (if (##structure-direct-instance-of?
                     _%val296508%_
                     'gxc#flow-graph::t)
                    _%val296508%_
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
                         _%val296508%_))
                      '#!void))))
             (_%incoming296526%_
              (let ((_%val296516%_ _%incoming296495%_))
                (if (or (not _%val296516%_)
                        (let () (##fast-call list-of?__1 true _%val296516%_)))
                    _%val296516%_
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
                         _%val296516%_))
                      '#!void))))
             (_%transfer296532%_
              (let ((_%val296529%_ _%transfer296496%_))
                (if (procedure? _%val296529%_)
                    _%val296529%_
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
                         _%val296529%_))
                      '#!void))))
             (_%split296538%_
              (let ((_%val296535%_ _%split296497%_))
                (if (procedure? _%val296535%_)
                    _%val296535%_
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
                         _%val296535%_))
                      '#!void))))
             (_%join296544%_
              (let ((_%val296541%_ _%join296498%_))
                (if (procedure? _%val296541%_)
                    _%val296541%_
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
                         _%val296541%_))
                      '#!void)))))
        (gxc#__analyze-flow-graph__%
         _%graph296511%_
         _%incoming296526%_
         _%transfer296532%_
         _%split296538%_
         _%join296544%_
         _%visit296499%_))))
  (define gxc#analyze-flow-graph__0
    (lambda (_%graph296557%_
             _%incoming296558%_
             _%transfer296559%_
             _%split296560%_
             _%join296561%_)
      (let ((_%visit296563%_ '#f))
        (gxc#analyze-flow-graph__%
         _%graph296557%_
         _%incoming296558%_
         _%transfer296559%_
         _%split296560%_
         _%join296561%_
         _%visit296563%_))))
  (define gxc#analyze-flow-graph
    (lambda (_g305038_
             _g305039_
             _g305040_
             _g305041_
             _g305042_
             #!optional
             (_g305043_ '#!missing-argument))
      (cond ((##eq? _g305043_ '#!missing-argument)
             (gxc#analyze-flow-graph__0
              _g305038_
              _g305039_
              _g305040_
              _g305041_
              _g305042_))
            (else
             (gxc#analyze-flow-graph__%
              _g305038_
              _g305039_
              _g305040_
              _g305041_
              _g305042_
              _g305043_)))))
  (define gxc#::flow-roundtrip::t
    (let ((__tmp305045 (list gxc#::basic-xform::t))
          (__tmp305044 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::flow-roundtrip::t
       '::flow-roundtrip
       __tmp305045
       '()
       __tmp305044
       '#f)))
  (define gxc#::flow-roundtrip?
    (let () (##fast-call __make-class-predicate gxc#::flow-roundtrip::t)))
  (define gxc#make-::flow-roundtrip
    (lambda _%$args296490%_
      (##apply make-instance gxc#::flow-roundtrip::t _%$args296490%_)))
  (define gxc#::flow-roundtrip-bind-methods!
    (let ((__tmp305046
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
      (##fast-call make-atomic-promise __tmp305046)))
  (define gxc#apply-flow-roundtrip
    (lambda (_%stx296480%_)
      (force gxc#::flow-roundtrip-bind-methods!)
      (let* ((_%self296483%_
              (let ((__obj304985 (##structure gxc#::flow-roundtrip::t)))
                __obj304985))
             (__tmp305047
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self296483%_
                   _%stx296480%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp305047
         gxc#current-compile-method
         _%self296483%_))))
  (define gxc#flow-roundtrip%
    (lambda (_%self296463%_ _%stx296464%_)
      (let* ((_%graph296466%_
              (gxc#lower-flow-graph
               (let ()
                 (##fast-call
                  gxc#xform-operands
                  _%self296463%_
                  _%stx296464%_))))
             (_%graph296473%_
              (let ((_%val296470%_ _%graph296466%_)) _%val296470%_)))
        (gxc#__flow-graph->syntax _%graph296473%_))))
  (define gxc#::flow-values-roundtrip::t
    (let ((__tmp305049 (list gxc#::basic-xform::t))
          (__tmp305048 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::flow-values-roundtrip::t
       '::flow-values-roundtrip
       __tmp305049
       '()
       __tmp305048
       '#f)))
  (define gxc#::flow-values-roundtrip?
    (let ()
      (##fast-call __make-class-predicate gxc#::flow-values-roundtrip::t)))
  (define gxc#make-::flow-values-roundtrip
    (lambda _%$args296460%_
      (##apply make-instance gxc#::flow-values-roundtrip::t _%$args296460%_)))
  (define gxc#::flow-values-roundtrip-bind-methods!
    (let ((__tmp305050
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
      (##fast-call make-atomic-promise __tmp305050)))
  (define gxc#apply-flow-values-roundtrip
    (lambda (_%stx296450%_)
      (force gxc#::flow-values-roundtrip-bind-methods!)
      (let* ((_%self296453%_
              (let ((__obj304987 (##structure gxc#::flow-values-roundtrip::t)))
                __obj304987))
             (__tmp305051
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self296453%_
                   _%stx296450%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp305051
         gxc#current-compile-method
         _%self296453%_))))
  (define gxc#flow-values-roundtrip%
    (lambda (_%self296433%_ _%stx296434%_)
      (let* ((_%view296436%_
              (gxc#lower-flow-values
               (let ()
                 (##fast-call
                  gxc#xform-operands
                  _%self296433%_
                  _%stx296434%_))))
             (_%view296443%_
              (let ((_%val296440%_ _%view296436%_)) _%val296440%_)))
        (gxc#__flow-values->syntax _%view296443%_)))))
