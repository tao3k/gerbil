(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#indexed-literal-folders
    (cons (cons 'vector-length (cons vector? (cons vector-length '())))
          (cons (cons 'string-length (cons string? (cons string-length '())))
                (cons (cons 'u8vector-length
                            (cons u8vector? (cons u8vector-length '())))
                      (cons (cons 's8vector-length
                                  (cons s8vector? (cons s8vector-length '())))
                            (cons (cons 'u16vector-length
                                        (cons u16vector?
                                              (cons u16vector-length '())))
                                  (cons (cons 's16vector-length
                                              (cons s16vector?
                                                    (cons s16vector-length
                                                          '())))
                                        (cons (cons 'u32vector-length
                                                    (cons u32vector?
                                                          (cons u32vector-length
                                                                '())))
                                              (cons (cons 's32vector-length
                                                          (cons s32vector?
                                                                (cons s32vector-length
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons 'u64vector-length
                                                                (cons u64vector?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons u64vector-length '())))
                  (cons (cons 's64vector-length
                              (cons s64vector? (cons s64vector-length '())))
                        (cons (cons 'f32vector-length
                                    (cons f32vector?
                                          (cons f32vector-length '())))
                              (cons (cons 'f64vector-length
                                          (cons f64vector?
                                                (cons f64vector-length '())))
                                    '())))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
  (define gxc#indexed-family::t
    (let ((__tmp387527 (list))
          (__tmp387526
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#indexed-family::t
       'indexed-family
       __tmp387527
       '(length kind predicate element literal-folder)
       __tmp387526
       '#f)))
  (define gxc#indexed-family?
    (let () (##fast-call __make-class-predicate gxc#indexed-family::t)))
  (define gxc#indexed-family-length
    (let ()
      (##fast-call __make-class-slot-accessor gxc#indexed-family::t 'length)))
  (define gxc#indexed-family-kind
    (let ()
      (##fast-call __make-class-slot-accessor gxc#indexed-family::t 'kind)))
  (define gxc#indexed-family-predicate
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-family::t
       'predicate)))
  (define gxc#indexed-family-element
    (let ()
      (##fast-call __make-class-slot-accessor gxc#indexed-family::t 'element)))
  (define gxc#indexed-family-literal-folder
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-family::t
       'literal-folder)))
  (define gxc#indexed-family-unchecked-length-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#indexed-family::t 'length)))
  (define gxc#indexed-family-unchecked-kind-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#indexed-family::t 'kind)))
  (define gxc#indexed-family-unchecked-predicate-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-family::t
       'predicate)))
  (define gxc#indexed-family-unchecked-element-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#indexed-family::t 'element)))
  (define gxc#indexed-family-literal-folder-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-family::t
       'literal-folder)))
  (define gxc#&indexed-family-length
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-family::t
       'length)))
  (define gxc#&indexed-family-kind
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-family::t
       'kind)))
  (define gxc#&indexed-family-predicate
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-family::t
       'predicate)))
  (define gxc#&indexed-family-element
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-family::t
       'element)))
  (define gxc#&indexed-family-literal-folder
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-family::t
       'literal-folder)))
  (define gxc#&indexed-family-unchecked-length-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-family::t
       'length)))
  (define gxc#&indexed-family-unchecked-kind-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-family::t
       'kind)))
  (define gxc#&indexed-family-unchecked-predicate-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-family::t
       'predicate)))
  (define gxc#&indexed-family-unchecked-element-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-family::t
       'element)))
  (define gxc#&indexed-family-literal-folder-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-family::t
       'literal-folder)))
  (define gxc#__make-indexed-family
    (lambda (_%length386057%_
             _%kind386058%_
             _%predicate386059%_
             _%element386060%_
             _%literal-folder386061%_)
      (let* ((_%length386070%_ _%length386057%_)
             (_%kind386075%_ _%kind386058%_)
             (_%predicate386078%_ _%predicate386059%_)
             (_%element386081%_ _%element386060%_))
        (##structure
         gxc#indexed-family::t
         _%length386070%_
         _%kind386075%_
         _%predicate386078%_
         _%element386081%_
         _%literal-folder386061%_))))
  (define gxc#make-indexed-family
    (lambda (_%length386000%_
             _%kind386001%_
             _%predicate386002%_
             _%element386003%_
             _%literal-folder386004%_)
      (let* ((_%length386017%_
              (let ((_%val386014%_ _%length386000%_))
                (if (symbol? _%val386014%_)
                    _%val386014%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val386014%_))
                      '#!void))))
             (_%kind386025%_
              (let ((_%val386022%_ _%kind386001%_))
                (if (symbol? _%val386022%_)
                    _%val386022%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val386022%_))
                      '#!void))))
             (_%predicate386036%_
              (let ((_%val386028%_ _%predicate386002%_))
                (if (or (not _%val386028%_) (symbol? _%val386028%_))
                    _%val386028%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '((lambda (val) (or (not val) (symbol? val))) val)
                         'value:
                         _%val386028%_))
                      '#!void))))
             (_%element386047%_
              (let ((_%val386039%_ _%element386003%_))
                (if (or (not _%val386039%_) (symbol? _%val386039%_))
                    _%val386039%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '((lambda (val) (or (not val) (symbol? val))) val)
                         'value:
                         _%val386039%_))
                      '#!void)))))
        (gxc#__make-indexed-family
         _%length386017%_
         _%kind386025%_
         _%predicate386036%_
         _%element386047%_
         _%literal-folder386004%_))))
  (define gxc#__indexed-family-length-set!
    (lambda (_%$obj385975%_ _%length385976%_)
      (let* ((_%$obj385985%_ _%$obj385975%_)
             (_%length385990%_ _%length385976%_))
        (##unchecked-structure-set!
         _%$obj385985%_
         _%length385990%_
         '1
         '#f
         '#f))))
  (define gxc#indexed-family-length-set!
    (lambda (_%$obj385943%_ _%length385944%_)
      (let* ((_%$obj385957%_
              (let ((_%val385954%_ _%$obj385943%_))
                (if (##structure-direct-instance-of?
                     _%val385954%_
                     'gxc#indexed-family::t)
                    _%val385954%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-family? val)
                         'value:
                         _%val385954%_))
                      '#!void))))
             (_%length385965%_
              (let ((_%val385962%_ _%length385944%_))
                (if (symbol? _%val385962%_)
                    _%val385962%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val385962%_))
                      '#!void)))))
        (gxc#__indexed-family-length-set! _%$obj385957%_ _%length385965%_))))
  (define gxc#__indexed-family-kind-set!
    (lambda (_%$obj385918%_ _%kind385919%_)
      (let* ((_%$obj385928%_ _%$obj385918%_) (_%kind385933%_ _%kind385919%_))
        (##unchecked-structure-set!
         _%$obj385928%_
         _%kind385933%_
         '2
         '#f
         '#f))))
  (define gxc#indexed-family-kind-set!
    (lambda (_%$obj385886%_ _%kind385887%_)
      (let* ((_%$obj385900%_
              (let ((_%val385897%_ _%$obj385886%_))
                (if (##structure-direct-instance-of?
                     _%val385897%_
                     'gxc#indexed-family::t)
                    _%val385897%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-family? val)
                         'value:
                         _%val385897%_))
                      '#!void))))
             (_%kind385908%_
              (let ((_%val385905%_ _%kind385887%_))
                (if (symbol? _%val385905%_)
                    _%val385905%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val385905%_))
                      '#!void)))))
        (gxc#__indexed-family-kind-set! _%$obj385900%_ _%kind385908%_))))
  (define gxc#__indexed-family-predicate-set!
    (lambda (_%$obj385861%_ _%predicate385862%_)
      (let* ((_%$obj385871%_ _%$obj385861%_)
             (_%predicate385876%_ _%predicate385862%_))
        (##unchecked-structure-set!
         _%$obj385871%_
         _%predicate385876%_
         '3
         '#f
         '#f))))
  (define gxc#indexed-family-predicate-set!
    (lambda (_%$obj385824%_ _%predicate385825%_)
      (let* ((_%$obj385838%_
              (let ((_%val385835%_ _%$obj385824%_))
                (if (##structure-direct-instance-of?
                     _%val385835%_
                     'gxc#indexed-family::t)
                    _%val385835%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-family? val)
                         'value:
                         _%val385835%_))
                      '#!void))))
             (_%predicate385851%_
              (let ((_%val385843%_ _%predicate385825%_))
                (if (or (not _%val385843%_) (symbol? _%val385843%_))
                    _%val385843%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '((lambda (val) (or (not val) (symbol? val))) val)
                         'value:
                         _%val385843%_))
                      '#!void)))))
        (gxc#__indexed-family-predicate-set!
         _%$obj385838%_
         _%predicate385851%_))))
  (define gxc#__indexed-family-element-set!
    (lambda (_%$obj385799%_ _%element385800%_)
      (let* ((_%$obj385809%_ _%$obj385799%_)
             (_%element385814%_ _%element385800%_))
        (##unchecked-structure-set!
         _%$obj385809%_
         _%element385814%_
         '4
         '#f
         '#f))))
  (define gxc#indexed-family-element-set!
    (lambda (_%$obj385761%_ _%element385763%_)
      (let* ((_%$obj385776%_
              (let ((_%val385773%_ _%$obj385761%_))
                (if (##structure-direct-instance-of?
                     _%val385773%_
                     'gxc#indexed-family::t)
                    _%val385773%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-family? val)
                         'value:
                         _%val385773%_))
                      '#!void))))
             (_%element385789%_
              (let ((_%val385781%_ _%element385763%_))
                (if (or (not _%val385781%_) (symbol? _%val385781%_))
                    _%val385781%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '((lambda (val) (or (not val) (symbol? val))) val)
                         'value:
                         _%val385781%_))
                      '#!void)))))
        (gxc#__indexed-family-element-set! _%$obj385776%_ _%element385789%_))))
  (define gxc#indexed-operation::t
    (let ((__tmp387529 (list))
          (__tmp387528
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#indexed-operation::t
       'indexed-operation
       __tmp387529
       '(unchecked family setter?)
       __tmp387528
       '#f)))
  (define gxc#indexed-operation?
    (let () (##fast-call __make-class-predicate gxc#indexed-operation::t)))
  (define gxc#indexed-operation-unchecked
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operation::t
       'unchecked)))
  (define gxc#indexed-operation-family
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operation::t
       'family)))
  (define gxc#indexed-operation-setter?
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operation::t
       'setter?)))
  (define gxc#indexed-operation-unchecked-unchecked-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operation::t
       'unchecked)))
  (define gxc#indexed-operation-unchecked-family-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operation::t
       'family)))
  (define gxc#indexed-operation-unchecked-setter?-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operation::t
       'setter?)))
  (define gxc#&indexed-operation-unchecked
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operation::t
       'unchecked)))
  (define gxc#&indexed-operation-family
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operation::t
       'family)))
  (define gxc#&indexed-operation-setter?
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operation::t
       'setter?)))
  (define gxc#&indexed-operation-unchecked-unchecked-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operation::t
       'unchecked)))
  (define gxc#&indexed-operation-unchecked-family-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operation::t
       'family)))
  (define gxc#&indexed-operation-unchecked-setter?-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operation::t
       'setter?)))
  (define gxc#__make-indexed-operation
    (lambda (_%unchecked385732%_ _%family385733%_ _%setter?385734%_)
      (let* ((_%unchecked385743%_ _%unchecked385732%_)
             (_%family385748%_ _%family385733%_)
             (_%setter?385751%_ _%setter?385734%_))
        (##structure
         gxc#indexed-operation::t
         _%unchecked385743%_
         _%family385748%_
         _%setter?385751%_))))
  (define gxc#make-indexed-operation
    (lambda (_%unchecked385694%_ _%family385695%_ _%setter?385696%_)
      (let* ((_%unchecked385708%_
              (let ((_%val385705%_ _%unchecked385694%_))
                (if (symbol? _%val385705%_)
                    _%val385705%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val385705%_))
                      '#!void))))
             (_%family385716%_
              (let ((_%val385713%_ _%family385695%_))
                (if (##structure-direct-instance-of?
                     _%val385713%_
                     'gxc#indexed-family::t)
                    _%val385713%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-family? val)
                         'value:
                         _%val385713%_))
                      '#!void))))
             (_%setter?385722%_
              (let ((_%val385719%_ _%setter?385696%_))
                (if (boolean? _%val385719%_)
                    _%val385719%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(boolean? val)
                         'value:
                         _%val385719%_))
                      '#!void)))))
        (gxc#__make-indexed-operation
         _%unchecked385708%_
         _%family385716%_
         _%setter?385722%_))))
  (define gxc#__indexed-operation-unchecked-set!
    (lambda (_%$obj385669%_ _%unchecked385670%_)
      (let* ((_%$obj385679%_ _%$obj385669%_)
             (_%unchecked385684%_ _%unchecked385670%_))
        (##unchecked-structure-set!
         _%$obj385679%_
         _%unchecked385684%_
         '1
         '#f
         '#f))))
  (define gxc#indexed-operation-unchecked-set!
    (lambda (_%$obj385637%_ _%unchecked385638%_)
      (let* ((_%$obj385651%_
              (let ((_%val385648%_ _%$obj385637%_))
                (if (##structure-direct-instance-of?
                     _%val385648%_
                     'gxc#indexed-operation::t)
                    _%val385648%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-operation? val)
                         'value:
                         _%val385648%_))
                      '#!void))))
             (_%unchecked385659%_
              (let ((_%val385656%_ _%unchecked385638%_))
                (if (symbol? _%val385656%_)
                    _%val385656%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val385656%_))
                      '#!void)))))
        (gxc#__indexed-operation-unchecked-set!
         _%$obj385651%_
         _%unchecked385659%_))))
  (define gxc#__indexed-operation-family-set!
    (lambda (_%$obj385612%_ _%family385613%_)
      (let* ((_%$obj385622%_ _%$obj385612%_)
             (_%family385627%_ _%family385613%_))
        (##unchecked-structure-set!
         _%$obj385622%_
         _%family385627%_
         '2
         '#f
         '#f))))
  (define gxc#indexed-operation-family-set!
    (lambda (_%$obj385580%_ _%family385581%_)
      (let* ((_%$obj385594%_
              (let ((_%val385591%_ _%$obj385580%_))
                (if (##structure-direct-instance-of?
                     _%val385591%_
                     'gxc#indexed-operation::t)
                    _%val385591%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-operation? val)
                         'value:
                         _%val385591%_))
                      '#!void))))
             (_%family385602%_
              (let ((_%val385599%_ _%family385581%_))
                (if (##structure-direct-instance-of?
                     _%val385599%_
                     'gxc#indexed-family::t)
                    _%val385599%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-family? val)
                         'value:
                         _%val385599%_))
                      '#!void)))))
        (gxc#__indexed-operation-family-set!
         _%$obj385594%_
         _%family385602%_))))
  (define gxc#__indexed-operation-setter?-set!
    (lambda (_%$obj385555%_ _%setter?385556%_)
      (let* ((_%$obj385565%_ _%$obj385555%_)
             (_%setter?385570%_ _%setter?385556%_))
        (##unchecked-structure-set!
         _%$obj385565%_
         _%setter?385570%_
         '3
         '#f
         '#f))))
  (define gxc#indexed-operation-setter?-set!
    (lambda (_%$obj385522%_ _%setter?385524%_)
      (let* ((_%$obj385537%_
              (let ((_%val385534%_ _%$obj385522%_))
                (if (##structure-direct-instance-of?
                     _%val385534%_
                     'gxc#indexed-operation::t)
                    _%val385534%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-operation? val)
                         'value:
                         _%val385534%_))
                      '#!void))))
             (_%setter?385545%_
              (let ((_%val385542%_ _%setter?385524%_))
                (if (boolean? _%val385542%_)
                    _%val385542%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(boolean? val)
                         'value:
                         _%val385542%_))
                      '#!void)))))
        (gxc#__indexed-operation-setter?-set!
         _%$obj385537%_
         _%setter?385545%_))))
  (define gxc#indexed-operations::t
    (let ((__tmp387531 (list))
          (__tmp387530
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#indexed-operations::t
       'indexed-operations
       __tmp387531
       '(calls lengths
               constructors
               results
               arguments
               stores
               store-relations
               queries
               result-operations)
       __tmp387530
       '#f)))
  (define gxc#indexed-operations?
    (let () (##fast-call __make-class-predicate gxc#indexed-operations::t)))
  (define gxc#indexed-operations-calls
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operations::t
       'calls)))
  (define gxc#indexed-operations-lengths
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operations::t
       'lengths)))
  (define gxc#indexed-operations-constructors
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operations::t
       'constructors)))
  (define gxc#indexed-operations-results
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operations::t
       'results)))
  (define gxc#indexed-operations-arguments
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operations::t
       'arguments)))
  (define gxc#indexed-operations-stores
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operations::t
       'stores)))
  (define gxc#indexed-operations-store-relations
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operations::t
       'store-relations)))
  (define gxc#indexed-operations-queries
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operations::t
       'queries)))
  (define gxc#indexed-operations-result-operations
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operations::t
       'result-operations)))
  (define gxc#indexed-operations-unchecked-calls-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operations::t
       'calls)))
  (define gxc#indexed-operations-unchecked-lengths-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operations::t
       'lengths)))
  (define gxc#indexed-operations-unchecked-constructors-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operations::t
       'constructors)))
  (define gxc#indexed-operations-unchecked-results-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operations::t
       'results)))
  (define gxc#indexed-operations-unchecked-arguments-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operations::t
       'arguments)))
  (define gxc#indexed-operations-unchecked-stores-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operations::t
       'stores)))
  (define gxc#indexed-operations-store-relations-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operations::t
       'store-relations)))
  (define gxc#indexed-operations-unchecked-queries-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operations::t
       'queries)))
  (define gxc#indexed-operations-unchecked-result-operations-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operations::t
       'result-operations)))
  (define gxc#&indexed-operations-calls
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operations::t
       'calls)))
  (define gxc#&indexed-operations-lengths
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operations::t
       'lengths)))
  (define gxc#&indexed-operations-constructors
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operations::t
       'constructors)))
  (define gxc#&indexed-operations-results
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operations::t
       'results)))
  (define gxc#&indexed-operations-arguments
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operations::t
       'arguments)))
  (define gxc#&indexed-operations-stores
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operations::t
       'stores)))
  (define gxc#&indexed-operations-store-relations
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operations::t
       'store-relations)))
  (define gxc#&indexed-operations-queries
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operations::t
       'queries)))
  (define gxc#&indexed-operations-result-operations
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operations::t
       'result-operations)))
  (define gxc#&indexed-operations-unchecked-calls-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operations::t
       'calls)))
  (define gxc#&indexed-operations-unchecked-lengths-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operations::t
       'lengths)))
  (define gxc#&indexed-operations-unchecked-constructors-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operations::t
       'constructors)))
  (define gxc#&indexed-operations-unchecked-results-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operations::t
       'results)))
  (define gxc#&indexed-operations-unchecked-arguments-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operations::t
       'arguments)))
  (define gxc#&indexed-operations-unchecked-stores-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operations::t
       'stores)))
  (define gxc#&indexed-operations-store-relations-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operations::t
       'store-relations)))
  (define gxc#&indexed-operations-unchecked-queries-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operations::t
       'queries)))
  (define gxc#&indexed-operations-unchecked-result-operations-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operations::t
       'result-operations)))
  (define gxc#__make-indexed-operations
    (lambda (_%calls385472%_
             _%lengths385473%_
             _%constructors385474%_
             _%results385475%_
             _%arguments385476%_
             _%stores385477%_
             _%store-relations385478%_
             _%queries385479%_
             _%result-operations385480%_)
      (let* ((_%calls385489%_ _%calls385472%_)
             (_%lengths385494%_ _%lengths385473%_)
             (_%constructors385497%_ _%constructors385474%_)
             (_%results385500%_ _%results385475%_)
             (_%arguments385503%_ _%arguments385476%_)
             (_%stores385506%_ _%stores385477%_)
             (_%queries385509%_ _%queries385479%_)
             (_%result-operations385512%_ _%result-operations385480%_))
        (##structure
         gxc#indexed-operations::t
         _%calls385489%_
         _%lengths385494%_
         _%constructors385497%_
         _%results385500%_
         _%arguments385503%_
         _%stores385506%_
         _%store-relations385478%_
         _%queries385509%_
         _%result-operations385512%_))))
  (define gxc#make-indexed-operations
    (lambda (_%calls385421%_
             _%lengths385422%_
             _%constructors385423%_
             _%results385424%_
             _%arguments385425%_
             _%stores385426%_
             _%store-relations385427%_
             _%queries385429%_
             _%result-operations385430%_)
      (let* ((_%calls385439%_
              (let ((_g387483_ _%calls385421%_))
                (if (##structure-direct-instance-of? _g387483_ 'HashTable::t)
                    _g387483_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387483_)))))
             (_%lengths385444%_
              (let ((_g387484_ _%lengths385422%_))
                (if (##structure-direct-instance-of? _g387484_ 'HashTable::t)
                    _g387484_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387484_)))))
             (_%constructors385447%_
              (let ((_g387485_ _%constructors385423%_))
                (if (##structure-direct-instance-of? _g387485_ 'HashTable::t)
                    _g387485_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387485_)))))
             (_%results385450%_
              (let ((_g387486_ _%results385424%_))
                (if (##structure-direct-instance-of? _g387486_ 'HashTable::t)
                    _g387486_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387486_)))))
             (_%arguments385453%_
              (let ((_g387487_ _%arguments385425%_))
                (if (##structure-direct-instance-of? _g387487_ 'HashTable::t)
                    _g387487_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387487_)))))
             (_%stores385456%_
              (let ((_g387488_ _%stores385426%_))
                (if (##structure-direct-instance-of? _g387488_ 'HashTable::t)
                    _g387488_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387488_)))))
             (_%queries385459%_
              (let ((_g387489_ _%queries385429%_))
                (if (##structure-direct-instance-of? _g387489_ 'HashTable::t)
                    _g387489_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387489_)))))
             (_%result-operations385462%_
              (let ((_g387490_ _%result-operations385430%_))
                (if (##structure-direct-instance-of? _g387490_ 'HashTable::t)
                    _g387490_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387490_))))))
        (gxc#__make-indexed-operations
         _%calls385439%_
         _%lengths385444%_
         _%constructors385447%_
         _%results385450%_
         _%arguments385453%_
         _%stores385456%_
         _%store-relations385427%_
         _%queries385459%_
         _%result-operations385462%_))))
  (define gxc#__indexed-operations-calls-set!
    (lambda (_%$obj385396%_ _%calls385397%_)
      (let* ((_%$obj385406%_ _%$obj385396%_) (_%calls385411%_ _%calls385397%_))
        (##unchecked-structure-set!
         _%$obj385406%_
         _%calls385411%_
         '1
         '#f
         '#f))))
  (define gxc#indexed-operations-calls-set!
    (lambda (_%$obj385367%_ _%calls385368%_)
      (let* ((_%$obj385381%_
              (let ((_%val385378%_ _%$obj385367%_))
                (if (##structure-direct-instance-of?
                     _%val385378%_
                     'gxc#indexed-operations::t)
                    _%val385378%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-operations? val)
                         'value:
                         _%val385378%_))
                      '#!void))))
             (_%calls385386%_
              (let ((_g387491_ _%calls385368%_))
                (if (##structure-direct-instance-of? _g387491_ 'HashTable::t)
                    _g387491_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387491_))))))
        (gxc#__indexed-operations-calls-set! _%$obj385381%_ _%calls385386%_))))
  (define gxc#__indexed-operations-lengths-set!
    (lambda (_%$obj385342%_ _%lengths385343%_)
      (let* ((_%$obj385352%_ _%$obj385342%_)
             (_%lengths385357%_ _%lengths385343%_))
        (##unchecked-structure-set!
         _%$obj385352%_
         _%lengths385357%_
         '2
         '#f
         '#f))))
  (define gxc#indexed-operations-lengths-set!
    (lambda (_%$obj385313%_ _%lengths385314%_)
      (let* ((_%$obj385327%_
              (let ((_%val385324%_ _%$obj385313%_))
                (if (##structure-direct-instance-of?
                     _%val385324%_
                     'gxc#indexed-operations::t)
                    _%val385324%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-operations? val)
                         'value:
                         _%val385324%_))
                      '#!void))))
             (_%lengths385332%_
              (let ((_g387492_ _%lengths385314%_))
                (if (##structure-direct-instance-of? _g387492_ 'HashTable::t)
                    _g387492_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387492_))))))
        (gxc#__indexed-operations-lengths-set!
         _%$obj385327%_
         _%lengths385332%_))))
  (define gxc#__indexed-operations-constructors-set!
    (lambda (_%$obj385288%_ _%constructors385289%_)
      (let* ((_%$obj385298%_ _%$obj385288%_)
             (_%constructors385303%_ _%constructors385289%_))
        (##unchecked-structure-set!
         _%$obj385298%_
         _%constructors385303%_
         '3
         '#f
         '#f))))
  (define gxc#indexed-operations-constructors-set!
    (lambda (_%$obj385259%_ _%constructors385260%_)
      (let* ((_%$obj385273%_
              (let ((_%val385270%_ _%$obj385259%_))
                (if (##structure-direct-instance-of?
                     _%val385270%_
                     'gxc#indexed-operations::t)
                    _%val385270%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-operations? val)
                         'value:
                         _%val385270%_))
                      '#!void))))
             (_%constructors385278%_
              (let ((_g387493_ _%constructors385260%_))
                (if (##structure-direct-instance-of? _g387493_ 'HashTable::t)
                    _g387493_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387493_))))))
        (gxc#__indexed-operations-constructors-set!
         _%$obj385273%_
         _%constructors385278%_))))
  (define gxc#__indexed-operations-results-set!
    (lambda (_%$obj385234%_ _%results385235%_)
      (let* ((_%$obj385244%_ _%$obj385234%_)
             (_%results385249%_ _%results385235%_))
        (##unchecked-structure-set!
         _%$obj385244%_
         _%results385249%_
         '4
         '#f
         '#f))))
  (define gxc#indexed-operations-results-set!
    (lambda (_%$obj385205%_ _%results385206%_)
      (let* ((_%$obj385219%_
              (let ((_%val385216%_ _%$obj385205%_))
                (if (##structure-direct-instance-of?
                     _%val385216%_
                     'gxc#indexed-operations::t)
                    _%val385216%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-operations? val)
                         'value:
                         _%val385216%_))
                      '#!void))))
             (_%results385224%_
              (let ((_g387494_ _%results385206%_))
                (if (##structure-direct-instance-of? _g387494_ 'HashTable::t)
                    _g387494_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387494_))))))
        (gxc#__indexed-operations-results-set!
         _%$obj385219%_
         _%results385224%_))))
  (define gxc#__indexed-operations-arguments-set!
    (lambda (_%$obj385180%_ _%arguments385181%_)
      (let* ((_%$obj385190%_ _%$obj385180%_)
             (_%arguments385195%_ _%arguments385181%_))
        (##unchecked-structure-set!
         _%$obj385190%_
         _%arguments385195%_
         '5
         '#f
         '#f))))
  (define gxc#indexed-operations-arguments-set!
    (lambda (_%$obj385151%_ _%arguments385152%_)
      (let* ((_%$obj385165%_
              (let ((_%val385162%_ _%$obj385151%_))
                (if (##structure-direct-instance-of?
                     _%val385162%_
                     'gxc#indexed-operations::t)
                    _%val385162%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-operations? val)
                         'value:
                         _%val385162%_))
                      '#!void))))
             (_%arguments385170%_
              (let ((_g387495_ _%arguments385152%_))
                (if (##structure-direct-instance-of? _g387495_ 'HashTable::t)
                    _g387495_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387495_))))))
        (gxc#__indexed-operations-arguments-set!
         _%$obj385165%_
         _%arguments385170%_))))
  (define gxc#__indexed-operations-stores-set!
    (lambda (_%$obj385126%_ _%stores385127%_)
      (let* ((_%$obj385136%_ _%$obj385126%_)
             (_%stores385141%_ _%stores385127%_))
        (##unchecked-structure-set!
         _%$obj385136%_
         _%stores385141%_
         '6
         '#f
         '#f))))
  (define gxc#indexed-operations-stores-set!
    (lambda (_%$obj385097%_ _%stores385098%_)
      (let* ((_%$obj385111%_
              (let ((_%val385108%_ _%$obj385097%_))
                (if (##structure-direct-instance-of?
                     _%val385108%_
                     'gxc#indexed-operations::t)
                    _%val385108%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-operations? val)
                         'value:
                         _%val385108%_))
                      '#!void))))
             (_%stores385116%_
              (let ((_g387496_ _%stores385098%_))
                (if (##structure-direct-instance-of? _g387496_ 'HashTable::t)
                    _g387496_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387496_))))))
        (gxc#__indexed-operations-stores-set!
         _%$obj385111%_
         _%stores385116%_))))
  (define gxc#__indexed-operations-queries-set!
    (lambda (_%$obj385072%_ _%queries385073%_)
      (let* ((_%$obj385082%_ _%$obj385072%_)
             (_%queries385087%_ _%queries385073%_))
        (##unchecked-structure-set!
         _%$obj385082%_
         _%queries385087%_
         '8
         '#f
         '#f))))
  (define gxc#indexed-operations-queries-set!
    (lambda (_%$obj385043%_ _%queries385044%_)
      (let* ((_%$obj385057%_
              (let ((_%val385054%_ _%$obj385043%_))
                (if (##structure-direct-instance-of?
                     _%val385054%_
                     'gxc#indexed-operations::t)
                    _%val385054%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-operations? val)
                         'value:
                         _%val385054%_))
                      '#!void))))
             (_%queries385062%_
              (let ((_g387497_ _%queries385044%_))
                (if (##structure-direct-instance-of? _g387497_ 'HashTable::t)
                    _g387497_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387497_))))))
        (gxc#__indexed-operations-queries-set!
         _%$obj385057%_
         _%queries385062%_))))
  (define gxc#__indexed-operations-result-operations-set!
    (lambda (_%$obj385018%_ _%result-operations385019%_)
      (let* ((_%$obj385028%_ _%$obj385018%_)
             (_%result-operations385033%_ _%result-operations385019%_))
        (##unchecked-structure-set!
         _%$obj385028%_
         _%result-operations385033%_
         '9
         '#f
         '#f))))
  (define gxc#indexed-operations-result-operations-set!
    (lambda (_%$obj384988%_ _%result-operations384990%_)
      (let* ((_%$obj385003%_
              (let ((_%val385000%_ _%$obj384988%_))
                (if (##structure-direct-instance-of?
                     _%val385000%_
                     'gxc#indexed-operations::t)
                    _%val385000%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-operations? val)
                         'value:
                         _%val385000%_))
                      '#!void))))
             (_%result-operations385008%_
              (let ((_g387498_ _%result-operations384990%_))
                (if (##structure-direct-instance-of? _g387498_ 'HashTable::t)
                    _g387498_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387498_))))))
        (gxc#__indexed-operations-result-operations-set!
         _%$obj385003%_
         _%result-operations385008%_))))
  (define gxc#__collect-indexed-operations
    (lambda (_%rules383304%_)
      (let ((_%rules383313%_ _%rules383304%_))
        (let ((_%calls383325%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%lengths383326%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%elements383327%_
               (let () (declare (not safe)) (make-hash-table-eq))))
          (for-each
           (lambda (_%rule383329%_)
             (let* ((_%$%rule383330383350%_ _%rule383329%_)
                    (_%$%else383332383358%_ (lambda () '#!void))
                    (_%$%K383334383417%_
                     (lambda (_%element383361%_ _%pred383362%_ _%kind383363%_)
                       (let* ((_%h383377%_ _%elements383327%_)
                              (_%key383380%_ _%kind383363%_)
                              (_%value383383%_
                               (cons _%pred383362%_
                                     (cons _%element383361%_ '())))
                              (_%key383405%_
                               (let ((_%owner383397%_ _%h383377%_)
                                     (_%candidate383399%_ _%key383380%_))
                                 _%candidate383399%_))
                              (_%value383415%_
                               (let ((_%owner383407%_ _%h383377%_)
                                     (_%candidate383409%_ _%value383383%_))
                                 _%candidate383409%_)))
                         (##fast-call
                          __hash-put!
                          _%h383377%_
                          _%key383405%_
                          _%value383415%_)))))
               (if (pair? _%$%rule383330383350%_)
                   (let ((_%$%tl383336383420%_ (##cdr _%$%rule383330383350%_)))
                     (if (pair? _%$%tl383336383420%_)
                         (let ((_%$%hd383337383423%_
                                (##car _%$%tl383336383420%_))
                               (_%$%tl383338383425%_
                                (##cdr _%$%tl383336383420%_)))
                           (if (pair? _%$%hd383337383423%_)
                               (let ((_%$%hd383341383428%_
                                      (##car _%$%hd383337383423%_))
                                     (_%$%tl383342383430%_
                                      (##cdr _%$%hd383337383423%_)))
                                 (if (##eq? _%$%hd383341383428%_
                                            'indexed-elements)
                                     (if (pair? _%$%tl383342383430%_)
                                         (let ((_%$%hd383343383433%_
                                                (##car _%$%tl383342383430%_))
                                               (_%$%tl383344383435%_
                                                (##cdr _%$%tl383342383430%_)))
                                           (let ((_%kind383438%_
                                                  _%$%hd383343383433%_))
                                             (if (pair? _%$%tl383344383435%_)
                                                 (let ((_%$%hd383345383440%_
                                                        (##car _%$%tl383344383435%_))
                                                       (_%$%tl383346383442%_
                                                        (##cdr _%$%tl383344383435%_)))
                                                   (let ((_%pred383445%_
                                                          _%$%hd383345383440%_))
                                                     (if (pair? _%$%tl383346383442%_)
                                                         (let ((_%$%hd383347383447%_
                                                                (##car _%$%tl383346383442%_))
                                                               (_%$%tl383348383449%_
                                                                (##cdr _%$%tl383346383442%_)))
                                                           (let ((_%element383452%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd383347383447%_))
                     (if (null? _%$%tl383348383449%_)
                         (if (pair? _%$%tl383338383425%_)
                             (let ((_%$%hd383339383454%_
                                    (##car _%$%tl383338383425%_))
                                   (_%$%tl383340383456%_
                                    (##cdr _%$%tl383338383425%_)))
                               (if (null? _%$%hd383339383454%_)
                                   (if (null? _%$%tl383340383456%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K383334383417%_
                                          _%element383452%_
                                          _%pred383445%_
                                          _%kind383438%_))
                                       '#!void)
                                   '#!void))
                             '#!void)
                         '#!void)))
                 '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '#!void)))
                                         '#!void)
                                     '#!void))
                               '#!void))
                         '#!void))
                   '#!void)))
           (let* ((_%h383466%_ _%rules383313%_)
                  (_%key383469%_ 'indexed-elements)
                  (_%default383472%_ '())
                  (_%key383494%_
                   (let ((_%owner383486%_ _%h383466%_)
                         (_%candidate383488%_ _%key383469%_))
                     _%candidate383488%_)))
             (##fast-call
              __hash-ref__case1
              _%h383466%_
              _%key383494%_
              _%default383472%_)))
          (for-each
           (lambda (_%rule383496%_)
             (let* ((_%$%rule383497383517%_ _%rule383496%_)
                    (_%$%else383499383525%_ (lambda () '#!void))
                    (_%$%K383501383673%_
                     (lambda (_%kind383528%_
                              _%unchecked383529%_
                              _%name383530%_)
                       (let* ((_%spec383568%_
                               (let* ((_%h383542%_ _%elements383327%_)
                                      (_%key383545%_ _%kind383528%_)
                                      (_%key383566%_
                                       (let ((_%owner383558%_ _%h383542%_)
                                             (_%candidate383560%_
                                              _%key383545%_))
                                         _%candidate383560%_)))
                                 (##fast-call
                                  __hash-get
                                  _%h383542%_
                                  _%key383566%_)))
                              (_%h383576%_ _%lengths383326%_)
                              (_%key383579%_ _%name383530%_)
                              (_%value383642%_
                               (let* ((_%length383582%_ _%unchecked383529%_)
                                      (_%kind383585%_ _%kind383528%_)
                                      (_%predicate383588%_
                                       (if _%spec383568%_
                                           (car _%spec383568%_)
                                           '#f))
                                      (_%element383591%_
                                       (if _%spec383568%_
                                           (cadr _%spec383568%_)
                                           '#f))
                                      (_%literal-folder383594%_
                                       (let ()
                                         (##fast-call
                                          agetq__0
                                          _%name383530%_
                                          gxc#indexed-literal-folders)))
                                      (_%length383601%_
                                       (let ((_%val383598%_ _%length383582%_))
                                         (if (symbol? _%val383598%_)
                                             _%val383598%_
                                             (begin
                                               (let ()
                                                 (declare (not safe))
                                                 (raise-contract-violation-error
                                                  '"contract violation"
                                                  'context:
                                                  'gerbil/compiler/optimize-proof
                                                  'contract:
                                                  '(symbol? val)
                                                  'value:
                                                  _%val383598%_))
                                               '#!void))))
                                      (_%kind383616%_
                                       (let ((_%val383613%_ _%kind383585%_))
                                         (if (symbol? _%val383613%_)
                                             _%val383613%_
                                             (begin
                                               (let ()
                                                 (declare (not safe))
                                                 (raise-contract-violation-error
                                                  '"contract violation"
                                                  'context:
                                                  'gerbil/compiler/optimize-proof
                                                  'contract:
                                                  '(symbol? val)
                                                  'value:
                                                  _%val383613%_))
                                               '#!void))))
                                      (_%predicate383627%_
                                       (let ((_%val383619%_
                                              _%predicate383588%_))
                                         (if (or (not _%val383619%_)
                                                 (symbol? _%val383619%_))
                                             _%val383619%_
                                             (begin
                                               (let ()
                                                 (declare (not safe))
                                                 (raise-contract-violation-error
                                                  '"contract violation"
                                                  'context:
                                                  'gerbil/compiler/optimize-proof
                                                  'contract:
                                                  '((lambda (val)
                                                      (or (not val)
                                                          (symbol? val)))
                                                    val)
                                                  'value:
                                                  _%val383619%_))
                                               '#!void))))
                                      (_%element383638%_
                                       (let ((_%val383630%_ _%element383591%_))
                                         (if (or (not _%val383630%_)
                                                 (symbol? _%val383630%_))
                                             _%val383630%_
                                             (begin
                                               (let ()
                                                 (declare (not safe))
                                                 (raise-contract-violation-error
                                                  '"contract violation"
                                                  'context:
                                                  'gerbil/compiler/optimize-proof
                                                  'contract:
                                                  '((lambda (val)
                                                      (or (not val)
                                                          (symbol? val)))
                                                    val)
                                                  'value:
                                                  _%val383630%_))
                                               '#!void)))))
                                 (gxc#__make-indexed-family
                                  _%length383601%_
                                  _%kind383616%_
                                  _%predicate383627%_
                                  _%element383638%_
                                  _%literal-folder383594%_)))
                              (_%key383661%_
                               (let ((_%owner383653%_ _%h383576%_)
                                     (_%candidate383655%_ _%key383579%_))
                                 _%candidate383655%_))
                              (_%value383671%_
                               (let ((_%owner383663%_ _%h383576%_)
                                     (_%candidate383665%_ _%value383642%_))
                                 _%candidate383665%_)))
                         (##fast-call
                          __hash-put!
                          _%h383576%_
                          _%key383661%_
                          _%value383671%_)))))
               (if (pair? _%$%rule383497383517%_)
                   (let ((_%$%tl383503383676%_ (##cdr _%$%rule383497383517%_)))
                     (if (pair? _%$%tl383503383676%_)
                         (let ((_%$%hd383504383679%_
                                (##car _%$%tl383503383676%_))
                               (_%$%tl383505383681%_
                                (##cdr _%$%tl383503383676%_)))
                           (if (pair? _%$%hd383504383679%_)
                               (let ((_%$%hd383508383684%_
                                      (##car _%$%hd383504383679%_))
                                     (_%$%tl383509383686%_
                                      (##cdr _%$%hd383504383679%_)))
                                 (if (##eq? _%$%hd383508383684%_
                                            'indexed-length)
                                     (if (pair? _%$%tl383509383686%_)
                                         (let ((_%$%hd383510383689%_
                                                (##car _%$%tl383509383686%_))
                                               (_%$%tl383511383691%_
                                                (##cdr _%$%tl383509383686%_)))
                                           (let ((_%name383694%_
                                                  _%$%hd383510383689%_))
                                             (if (pair? _%$%tl383511383691%_)
                                                 (let ((_%$%hd383512383696%_
                                                        (##car _%$%tl383511383691%_))
                                                       (_%$%tl383513383698%_
                                                        (##cdr _%$%tl383511383691%_)))
                                                   (let ((_%unchecked383701%_
                                                          _%$%hd383512383696%_))
                                                     (if (pair? _%$%tl383513383698%_)
                                                         (let ((_%$%hd383514383703%_
                                                                (##car _%$%tl383513383698%_))
                                                               (_%$%tl383515383705%_
                                                                (##cdr _%$%tl383513383698%_)))
                                                           (let ((_%kind383708%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd383514383703%_))
                     (if (null? _%$%tl383515383705%_)
                         (if (pair? _%$%tl383505383681%_)
                             (let ((_%$%hd383506383710%_
                                    (##car _%$%tl383505383681%_))
                                   (_%$%tl383507383712%_
                                    (##cdr _%$%tl383505383681%_)))
                               (if (null? _%$%hd383506383710%_)
                                   (if (null? _%$%tl383507383712%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K383501383673%_
                                          _%kind383708%_
                                          _%unchecked383701%_
                                          _%name383694%_))
                                       '#!void)
                                   '#!void))
                             '#!void)
                         '#!void)))
                 '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '#!void)))
                                         '#!void)
                                     '#!void))
                               '#!void))
                         '#!void))
                   '#!void)))
           (let* ((_%h383722%_ _%rules383313%_)
                  (_%key383725%_ 'indexed-length)
                  (_%default383728%_ '())
                  (_%key383750%_
                   (let ((_%owner383742%_ _%h383722%_)
                         (_%candidate383744%_ _%key383725%_))
                     _%candidate383744%_)))
             (##fast-call
              __hash-ref__case1
              _%h383722%_
              _%key383750%_
              _%default383728%_)))
          (for-each
           (lambda (_%rule383752%_)
             (let* ((_%$%rule383753383775%_ _%rule383752%_)
                    (_%$%else383755383783%_ (lambda () '#!void))
                    (_%$%K383757383912%_
                     (lambda (_%mode383786%_
                              _%length383787%_
                              _%unchecked383788%_
                              _%name383789%_)
                       (let ((_%$%family383790383828%_
                              (let* ((_%h383802%_ _%lengths383326%_)
                                     (_%key383805%_ _%length383787%_)
                                     (_%key383826%_
                                      (let ((_%owner383818%_ _%h383802%_)
                                            (_%candidate383820%_
                                             _%key383805%_))
                                        _%candidate383820%_)))
                                (##fast-call
                                 __hash-get
                                 _%h383802%_
                                 _%key383826%_))))
                         (if _%$%family383790383828%_
                             (let ((_%family383830%_ _%$%family383790383828%_))
                               (if (memq _%mode383786%_ '(ref set!))
                                   (let* ((_%h383839%_ _%calls383325%_)
                                          (_%key383842%_ _%name383789%_)
                                          (_%value383881%_
                                           (let* ((_%unchecked383845%_
                                                   _%unchecked383788%_)
                                                  (_%family383848%_
                                                   _%family383830%_)
                                                  (_%setter?383851%_
                                                   (eq? _%mode383786%_ 'set!))
                                                  (_%unchecked383858%_
                                                   (let ((_%val383855%_
                                                          _%unchecked383845%_))
                                                     (if (symbol? _%val383855%_)
                                                         _%val383855%_
                                                         (begin
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (raise-contract-violation-error
                                                              '"contract violation"
                                                              'context:
                                                              'gerbil/compiler/optimize-proof
                                                              'contract:
                                                              '(symbol? val)
                                                              'value:
                                                              _%val383855%_))
                                                           '#!void))))
                                                  (_%family383871%_
                                                   (let ((_%val383868%_
                                                          _%family383848%_))
                                                     (if (##structure-direct-instance-of?
                                                          _%val383868%_
                                                          'gxc#indexed-family::t)
                                                         _%val383868%_
                                                         (begin
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (raise-contract-violation-error
                                                              '"contract violation"
                                                              'context:
                                                              'gerbil/compiler/optimize-proof
                                                              'contract:
                                                              '(indexed-family?
                                                                val)
                                                              'value:
                                                              _%val383868%_))
                                                           '#!void))))
                                                  (_%setter?383877%_
                                                   (let ((_%val383874%_
                                                          _%setter?383851%_))
                                                     _%val383874%_)))
                                             (gxc#__make-indexed-operation
                                              _%unchecked383858%_
                                              _%family383871%_
                                              _%setter?383877%_)))
                                          (_%key383900%_
                                           (let ((_%owner383892%_ _%h383839%_)
                                                 (_%candidate383894%_
                                                  _%key383842%_))
                                             _%candidate383894%_))
                                          (_%value383910%_
                                           (let ((_%owner383902%_ _%h383839%_)
                                                 (_%candidate383904%_
                                                  _%value383881%_))
                                             _%candidate383904%_)))
                                     (##fast-call
                                      __hash-put!
                                      _%h383839%_
                                      _%key383900%_
                                      _%value383910%_))
                                   '#!void))
                             '#f)))))
               (if (pair? _%$%rule383753383775%_)
                   (let ((_%$%tl383759383915%_ (##cdr _%$%rule383753383775%_)))
                     (if (pair? _%$%tl383759383915%_)
                         (let ((_%$%hd383760383918%_
                                (##car _%$%tl383759383915%_))
                               (_%$%tl383761383920%_
                                (##cdr _%$%tl383759383915%_)))
                           (if (pair? _%$%hd383760383918%_)
                               (let ((_%$%hd383764383923%_
                                      (##car _%$%hd383760383918%_))
                                     (_%$%tl383765383925%_
                                      (##cdr _%$%hd383760383918%_)))
                                 (if (##eq? _%$%hd383764383923%_
                                            'indexed-operation)
                                     (if (pair? _%$%tl383765383925%_)
                                         (let ((_%$%hd383766383928%_
                                                (##car _%$%tl383765383925%_))
                                               (_%$%tl383767383930%_
                                                (##cdr _%$%tl383765383925%_)))
                                           (let ((_%name383933%_
                                                  _%$%hd383766383928%_))
                                             (if (pair? _%$%tl383767383930%_)
                                                 (let ((_%$%hd383768383935%_
                                                        (##car _%$%tl383767383930%_))
                                                       (_%$%tl383769383937%_
                                                        (##cdr _%$%tl383767383930%_)))
                                                   (let ((_%unchecked383940%_
                                                          _%$%hd383768383935%_))
                                                     (if (pair? _%$%tl383769383937%_)
                                                         (let ((_%$%hd383770383942%_
                                                                (##car _%$%tl383769383937%_))
                                                               (_%$%tl383771383944%_
                                                                (##cdr _%$%tl383769383937%_)))
                                                           (let ((_%length383947%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd383770383942%_))
                     (if (pair? _%$%tl383771383944%_)
                         (let ((_%$%hd383772383949%_
                                (##car _%$%tl383771383944%_))
                               (_%$%tl383773383951%_
                                (##cdr _%$%tl383771383944%_)))
                           (let ((_%mode383954%_ _%$%hd383772383949%_))
                             (if (null? _%$%tl383773383951%_)
                                 (if (pair? _%$%tl383761383920%_)
                                     (let ((_%$%hd383762383956%_
                                            (##car _%$%tl383761383920%_))
                                           (_%$%tl383763383958%_
                                            (##cdr _%$%tl383761383920%_)))
                                       (if (null? _%$%hd383762383956%_)
                                           (if (null? _%$%tl383763383958%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%K383757383912%_
                                                  _%mode383954%_
                                                  _%length383947%_
                                                  _%unchecked383940%_
                                                  _%name383933%_))
                                               '#!void)
                                           '#!void))
                                     '#!void)
                                 '#!void)))
                         '#!void)))
                 '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '#!void)))
                                         '#!void)
                                     '#!void))
                               '#!void))
                         '#!void))
                   '#!void)))
           (let* ((_%h383968%_ _%rules383313%_)
                  (_%key383971%_ 'indexed-operation)
                  (_%default383974%_ '())
                  (_%key383996%_
                   (let ((_%owner383988%_ _%h383968%_)
                         (_%candidate383990%_ _%key383971%_))
                     _%candidate383990%_)))
             (##fast-call
              __hash-ref__case1
              _%h383968%_
              _%key383996%_
              _%default383974%_)))
          (let ((_%constructors383998%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%results383999%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%arguments384000%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%stores384001%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%store-relations384002%_ '())
                (_%queries384003%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%result-operations384004%_
                 (let () (declare (not safe)) (make-hash-table-eq))))
            (for-each
             (lambda (_%rule384006%_)
               (let* ((_%$%g384007384018%_ (cadr _%rule384006%_))
                      (_%$%E384009384022%_
                       (lambda ()
                         (let ()
                           (declare (not safe))
                           (error '"No clause matching"
                                  _%$%g384007384018%_
                                  '([_ op kind])))
                         '#!void))
                      (_%$%K384010384078%_
                       (lambda (_%kind384025%_ _%op384026%_)
                         (let* ((_%h384038%_ _%constructors383998%_)
                                (_%key384041%_ _%op384026%_)
                                (_%value384044%_ _%kind384025%_)
                                (_%key384066%_
                                 (let ((_%owner384058%_ _%h384038%_)
                                       (_%candidate384060%_ _%key384041%_))
                                   _%candidate384060%_))
                                (_%value384076%_
                                 (let ((_%owner384068%_ _%h384038%_)
                                       (_%candidate384070%_ _%value384044%_))
                                   _%candidate384070%_)))
                           (##fast-call
                            __hash-put!
                            _%h384038%_
                            _%key384066%_
                            _%value384076%_)))))
                 (if (pair? _%$%g384007384018%_)
                     (let ((_%$%tl384012384081%_ (##cdr _%$%g384007384018%_)))
                       (if (pair? _%$%tl384012384081%_)
                           (let ((_%$%hd384013384084%_
                                  (##car _%$%tl384012384081%_))
                                 (_%$%tl384014384086%_
                                  (##cdr _%$%tl384012384081%_)))
                             (let ((_%op384089%_ _%$%hd384013384084%_))
                               (if (pair? _%$%tl384014384086%_)
                                   (let ((_%$%hd384015384091%_
                                          (##car _%$%tl384014384086%_))
                                         (_%$%tl384016384093%_
                                          (##cdr _%$%tl384014384086%_)))
                                     (let ((_%kind384096%_
                                            _%$%hd384015384091%_))
                                       (if (null? _%$%tl384016384093%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%$%K384010384078%_
                                              _%kind384096%_
                                              _%op384089%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E384009384022%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E384009384022%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E384009384022%_))))
                     (let () (declare (not safe)) (_%$%E384009384022%_)))))
             (let* ((_%h384105%_ _%rules383313%_)
                    (_%key384108%_ 'indexed-constructor)
                    (_%default384111%_ '())
                    (_%key384133%_
                     (let ((_%owner384125%_ _%h384105%_)
                           (_%candidate384127%_ _%key384108%_))
                       _%candidate384127%_)))
               (##fast-call
                __hash-ref__case1
                _%h384105%_
                _%key384133%_
                _%default384111%_)))
            (for-each
             (lambda (_%rule384135%_)
               (let* ((_%$%g384136384147%_ (cadr _%rule384135%_))
                      (_%$%E384138384151%_
                       (lambda ()
                         (let ()
                           (declare (not safe))
                           (error '"No clause matching"
                                  _%$%g384136384147%_
                                  '([_ op relation])))
                         '#!void))
                      (_%$%K384139384206%_
                       (lambda (_%relation384154%_ _%op384155%_)
                         (let* ((_%h384166%_ _%result-operations384004%_)
                                (_%key384169%_ _%op384155%_)
                                (_%value384172%_ _%relation384154%_)
                                (_%key384194%_
                                 (let ((_%owner384186%_ _%h384166%_)
                                       (_%candidate384188%_ _%key384169%_))
                                   _%candidate384188%_))
                                (_%value384204%_
                                 (let ((_%owner384196%_ _%h384166%_)
                                       (_%candidate384198%_ _%value384172%_))
                                   _%candidate384198%_)))
                           (##fast-call
                            __hash-put!
                            _%h384166%_
                            _%key384194%_
                            _%value384204%_)))))
                 (if (pair? _%$%g384136384147%_)
                     (let ((_%$%tl384141384209%_ (##cdr _%$%g384136384147%_)))
                       (if (pair? _%$%tl384141384209%_)
                           (let ((_%$%hd384142384212%_
                                  (##car _%$%tl384141384209%_))
                                 (_%$%tl384143384214%_
                                  (##cdr _%$%tl384141384209%_)))
                             (let ((_%op384217%_ _%$%hd384142384212%_))
                               (if (pair? _%$%tl384143384214%_)
                                   (let ((_%$%hd384144384219%_
                                          (##car _%$%tl384143384214%_))
                                         (_%$%tl384145384221%_
                                          (##cdr _%$%tl384143384214%_)))
                                     (let ((_%relation384224%_
                                            _%$%hd384144384219%_))
                                       (if (null? _%$%tl384145384221%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%$%K384139384206%_
                                              _%relation384224%_
                                              _%op384217%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E384138384151%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E384138384151%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E384138384151%_))))
                     (let () (declare (not safe)) (_%$%E384138384151%_)))))
             (let* ((_%h384233%_ _%rules383313%_)
                    (_%key384236%_ 'result-operation)
                    (_%default384239%_ '())
                    (_%key384261%_
                     (let ((_%owner384253%_ _%h384233%_)
                           (_%candidate384255%_ _%key384236%_))
                       _%candidate384255%_)))
               (##fast-call
                __hash-ref__case1
                _%h384233%_
                _%key384261%_
                _%default384239%_)))
            (for-each
             (lambda (_%rule384263%_)
               (let* ((_%$%g384264384275%_ (cadr _%rule384263%_))
                      (_%$%E384266384279%_
                       (lambda ()
                         (let ()
                           (declare (not safe))
                           (error '"No clause matching"
                                  _%$%g384264384275%_
                                  '([_ op relation])))
                         '#!void))
                      (_%$%K384267384334%_
                       (lambda (_%relation384282%_ _%op384283%_)
                         (let* ((_%h384294%_ _%queries384003%_)
                                (_%key384297%_ _%op384283%_)
                                (_%value384300%_ _%relation384282%_)
                                (_%key384322%_
                                 (let ((_%owner384314%_ _%h384294%_)
                                       (_%candidate384316%_ _%key384297%_))
                                   _%candidate384316%_))
                                (_%value384332%_
                                 (let ((_%owner384324%_ _%h384294%_)
                                       (_%candidate384326%_ _%value384300%_))
                                   _%candidate384326%_)))
                           (##fast-call
                            __hash-put!
                            _%h384294%_
                            _%key384322%_
                            _%value384332%_)))))
                 (if (pair? _%$%g384264384275%_)
                     (let ((_%$%tl384269384337%_ (##cdr _%$%g384264384275%_)))
                       (if (pair? _%$%tl384269384337%_)
                           (let ((_%$%hd384270384340%_
                                  (##car _%$%tl384269384337%_))
                                 (_%$%tl384271384342%_
                                  (##cdr _%$%tl384269384337%_)))
                             (let ((_%op384345%_ _%$%hd384270384340%_))
                               (if (pair? _%$%tl384271384342%_)
                                   (let ((_%$%hd384272384347%_
                                          (##car _%$%tl384271384342%_))
                                         (_%$%tl384273384349%_
                                          (##cdr _%$%tl384271384342%_)))
                                     (let ((_%relation384352%_
                                            _%$%hd384272384347%_))
                                       (if (null? _%$%tl384273384349%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%$%K384267384334%_
                                              _%relation384352%_
                                              _%op384345%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E384266384279%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E384266384279%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E384266384279%_))))
                     (let () (declare (not safe)) (_%$%E384266384279%_)))))
             (let* ((_%h384361%_ _%rules383313%_)
                    (_%key384364%_ 'field-query)
                    (_%default384367%_ '())
                    (_%key384389%_
                     (let ((_%owner384381%_ _%h384361%_)
                           (_%candidate384383%_ _%key384364%_))
                       _%candidate384383%_)))
               (##fast-call
                __hash-ref__case1
                _%h384361%_
                _%key384389%_
                _%default384367%_)))
            (for-each
             (lambda (_%rule384391%_)
               (let* ((_%$%g384392384403%_ (cadr _%rule384391%_))
                      (_%$%E384394384407%_
                       (lambda ()
                         (let ()
                           (declare (not safe))
                           (error '"No clause matching"
                                  _%$%g384392384403%_
                                  '([_ op field])))
                         '#!void))
                      (_%$%K384395384492%_
                       (lambda (_%field384410%_ _%op384411%_)
                         (let* ((_%klass384444%_
                                 (let ((_%$%proc384412384414%_
                                        (let ()
                                          (##fast-call
                                           gxc#optimizer-lookup-type
                                           _%op384411%_))))
                                   (if _%$%proc384412384414%_
                                       (let* ((_%proc384416%_
                                               _%$%proc384412384414%_)
                                              (_%$%_384417384419%_
                                               (##structure-instance-of?
                                                _%proc384416%_
                                                'gxc#!primitive-lambda::t)))
                                         (if _%$%_384417384419%_
                                             (let* ((_%_384428%_
                                                     _%$%_384417384419%_)
                                                    (_%$%sig384430384432%_
                                                     (##structure-ref
                                                      _%proc384416%_
                                                      '2
                                                      gxc#!procedure::t
                                                      '#f)))
                                               (if _%$%sig384430384432%_
                                                   (let* ((_%sig384435%_
                                                           _%$%sig384430384432%_)
                                                          (_%$%args384437384439%_
                                                           (##unchecked-structure-ref
                                                            _%sig384435%_
                                                            '3
                                                            '#f
                                                            '#f)))
                                                     (if _%$%args384437384439%_
                                                         (let ((_%args384441%_
                                                                _%$%args384437384439%_))
                                                           (if (pair? _%args384441%_)
                                                               (let ((__tmp387532
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##car _%args384441%_)))
                         (##fast-call gxc#optimizer-lookup-class __tmp387532))
                       '#f))
                 '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#f))
                                             '#f))
                                       '#f)))
                                (_%h384452%_ _%stores384001%_)
                                (_%key384455%_ _%op384411%_)
                                (_%value384458%_
                                 (cons _%field384410%_ _%klass384444%_))
                                (_%key384480%_
                                 (let ((_%owner384472%_ _%h384452%_)
                                       (_%candidate384474%_ _%key384455%_))
                                   _%candidate384474%_))
                                (_%value384490%_
                                 (let ((_%owner384482%_ _%h384452%_)
                                       (_%candidate384484%_ _%value384458%_))
                                   _%candidate384484%_)))
                           (##fast-call
                            __hash-put!
                            _%h384452%_
                            _%key384480%_
                            _%value384490%_))
                         (if (memq _%field384410%_ _%store-relations384002%_)
                             '#!void
                             (set! _%store-relations384002%_
                                   (cons _%field384410%_
                                         _%store-relations384002%_))))))
                 (if (pair? _%$%g384392384403%_)
                     (let ((_%$%tl384397384495%_ (##cdr _%$%g384392384403%_)))
                       (if (pair? _%$%tl384397384495%_)
                           (let ((_%$%hd384398384498%_
                                  (##car _%$%tl384397384495%_))
                                 (_%$%tl384399384500%_
                                  (##cdr _%$%tl384397384495%_)))
                             (let ((_%op384503%_ _%$%hd384398384498%_))
                               (if (pair? _%$%tl384399384500%_)
                                   (let ((_%$%hd384400384505%_
                                          (##car _%$%tl384399384500%_))
                                         (_%$%tl384401384507%_
                                          (##cdr _%$%tl384399384500%_)))
                                     (let ((_%field384510%_
                                            _%$%hd384400384505%_))
                                       (if (null? _%$%tl384401384507%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%$%K384395384492%_
                                              _%field384510%_
                                              _%op384503%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E384394384407%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E384394384407%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E384394384407%_))))
                     (let () (declare (not safe)) (_%$%E384394384407%_)))))
             (let* ((_%h384519%_ _%rules383313%_)
                    (_%key384522%_ 'field-store)
                    (_%default384525%_ '())
                    (_%key384547%_
                     (let ((_%owner384539%_ _%h384519%_)
                           (_%candidate384541%_ _%key384522%_))
                       _%candidate384541%_)))
               (##fast-call
                __hash-ref__case1
                _%h384519%_
                _%key384547%_
                _%default384525%_)))
            (for-each
             (lambda (_%rule384549%_)
               (let* ((_%$%rule384550384570%_ _%rule384549%_)
                      (_%$%else384552384578%_ (lambda () '#!void))
                      (_%$%K384554384653%_
                       (lambda (_%pred384581%_ _%arity384582%_ _%proc384583%_)
                         (let* ((_%h384597%_ _%results383999%_)
                                (_%key384600%_ _%proc384583%_)
                                (_%update384607%_
                                 (lambda (_%$%g384602384604%_)
                                   (cons (cons _%arity384582%_ _%pred384581%_)
                                         _%$%g384602384604%_)))
                                (_%default384610%_ '())
                                (_%key384635%_
                                 (let ((_%owner384627%_ _%h384597%_)
                                       (_%candidate384629%_ _%key384600%_))
                                   _%candidate384629%_))
                                (_%update384651%_
                                 (let ((_%owner384637%_ _%h384597%_)
                                       (_%candidate384639%_ _%update384607%_))
                                   _%candidate384639%_)))
                           (##fast-call
                            __hash-update!__case1
                            _%h384597%_
                            _%key384635%_
                            _%update384651%_
                            _%default384610%_)))))
                 (if (pair? _%$%rule384550384570%_)
                     (let ((_%$%tl384556384656%_
                            (##cdr _%$%rule384550384570%_)))
                       (if (pair? _%$%tl384556384656%_)
                           (let ((_%$%hd384557384659%_
                                  (##car _%$%tl384556384656%_))
                                 (_%$%tl384558384661%_
                                  (##cdr _%$%tl384556384656%_)))
                             (if (pair? _%$%hd384557384659%_)
                                 (let ((_%$%hd384561384664%_
                                        (##car _%$%hd384557384659%_))
                                       (_%$%tl384562384666%_
                                        (##cdr _%$%hd384557384659%_)))
                                   (if (##eq? _%$%hd384561384664%_
                                              'result-predicate)
                                       (if (pair? _%$%tl384562384666%_)
                                           (let ((_%$%hd384563384669%_
                                                  (##car _%$%tl384562384666%_))
                                                 (_%$%tl384564384671%_
                                                  (##cdr _%$%tl384562384666%_)))
                                             (let ((_%proc384674%_
                                                    _%$%hd384563384669%_))
                                               (if (pair? _%$%tl384564384671%_)
                                                   (let ((_%$%hd384565384676%_
                                                          (##car _%$%tl384564384671%_))
                                                         (_%$%tl384566384678%_
                                                          (##cdr _%$%tl384564384671%_)))
                                                     (let ((_%arity384681%_
                                                            _%$%hd384565384676%_))
                                                       (if (pair? _%$%tl384566384678%_)
                                                           (let ((_%$%hd384567384683%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##car _%$%tl384566384678%_))
                         (_%$%tl384568384685%_ (##cdr _%$%tl384566384678%_)))
                     (let ((_%pred384688%_ _%$%hd384567384683%_))
                       (if (null? _%$%tl384568384685%_)
                           (if (pair? _%$%tl384558384661%_)
                               (let ((_%$%hd384559384690%_
                                      (##car _%$%tl384558384661%_))
                                     (_%$%tl384560384692%_
                                      (##cdr _%$%tl384558384661%_)))
                                 (if (null? _%$%hd384559384690%_)
                                     (if (null? _%$%tl384560384692%_)
                                         (let ()
                                           (declare (not safe))
                                           (_%$%K384554384653%_
                                            _%pred384688%_
                                            _%arity384681%_
                                            _%proc384674%_))
                                         '#!void)
                                     '#!void))
                               '#!void)
                           '#!void)))
                   '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#!void)))
                                           '#!void)
                                       '#!void))
                                 '#!void))
                           '#!void))
                     '#!void)))
             (let* ((_%h384702%_ _%rules383313%_)
                    (_%key384705%_ 'result-predicate)
                    (_%default384708%_ '())
                    (_%key384730%_
                     (let ((_%owner384722%_ _%h384702%_)
                           (_%candidate384724%_ _%key384705%_))
                       _%candidate384724%_)))
               (##fast-call
                __hash-ref__case1
                _%h384702%_
                _%key384730%_
                _%default384708%_)))
            (for-each
             (lambda (_%rule384732%_)
               (let* ((_%$%rule384733384755%_ _%rule384732%_)
                      (_%$%else384735384763%_ (lambda () '#!void))
                      (_%$%K384737384839%_
                       (lambda (_%pred384766%_
                                _%position384767%_
                                _%arity384768%_
                                _%proc384769%_)
                         (let* ((_%h384783%_ _%arguments384000%_)
                                (_%key384786%_ _%proc384769%_)
                                (_%update384793%_
                                 (lambda (_%$%g384788384790%_)
                                   (cons (cons _%arity384768%_
                                               (cons _%position384767%_
                                                     (cons _%pred384766%_
                                                           '())))
                                         _%$%g384788384790%_)))
                                (_%default384796%_ '())
                                (_%key384821%_
                                 (let ((_%owner384813%_ _%h384783%_)
                                       (_%candidate384815%_ _%key384786%_))
                                   _%candidate384815%_))
                                (_%update384837%_
                                 (let ((_%owner384823%_ _%h384783%_)
                                       (_%candidate384825%_ _%update384793%_))
                                   _%candidate384825%_)))
                           (##fast-call
                            __hash-update!__case1
                            _%h384783%_
                            _%key384821%_
                            _%update384837%_
                            _%default384796%_)))))
                 (if (pair? _%$%rule384733384755%_)
                     (let ((_%$%tl384739384842%_
                            (##cdr _%$%rule384733384755%_)))
                       (if (pair? _%$%tl384739384842%_)
                           (let ((_%$%hd384740384845%_
                                  (##car _%$%tl384739384842%_))
                                 (_%$%tl384741384847%_
                                  (##cdr _%$%tl384739384842%_)))
                             (if (pair? _%$%hd384740384845%_)
                                 (let ((_%$%hd384744384850%_
                                        (##car _%$%hd384740384845%_))
                                       (_%$%tl384745384852%_
                                        (##cdr _%$%hd384740384845%_)))
                                   (if (##eq? _%$%hd384744384850%_
                                              'argument-predicate)
                                       (if (pair? _%$%tl384745384852%_)
                                           (let ((_%$%hd384746384855%_
                                                  (##car _%$%tl384745384852%_))
                                                 (_%$%tl384747384857%_
                                                  (##cdr _%$%tl384745384852%_)))
                                             (let ((_%proc384860%_
                                                    _%$%hd384746384855%_))
                                               (if (pair? _%$%tl384747384857%_)
                                                   (let ((_%$%hd384748384862%_
                                                          (##car _%$%tl384747384857%_))
                                                         (_%$%tl384749384864%_
                                                          (##cdr _%$%tl384747384857%_)))
                                                     (let ((_%arity384867%_
                                                            _%$%hd384748384862%_))
                                                       (if (pair? _%$%tl384749384864%_)
                                                           (let ((_%$%hd384750384869%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##car _%$%tl384749384864%_))
                         (_%$%tl384751384871%_ (##cdr _%$%tl384749384864%_)))
                     (let ((_%position384874%_ _%$%hd384750384869%_))
                       (if (pair? _%$%tl384751384871%_)
                           (let ((_%$%hd384752384876%_
                                  (##car _%$%tl384751384871%_))
                                 (_%$%tl384753384878%_
                                  (##cdr _%$%tl384751384871%_)))
                             (let ((_%pred384881%_ _%$%hd384752384876%_))
                               (if (null? _%$%tl384753384878%_)
                                   (if (pair? _%$%tl384741384847%_)
                                       (let ((_%$%hd384742384883%_
                                              (##car _%$%tl384741384847%_))
                                             (_%$%tl384743384885%_
                                              (##cdr _%$%tl384741384847%_)))
                                         (if (null? _%$%hd384742384883%_)
                                             (if (null? _%$%tl384743384885%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%K384737384839%_
                                                    _%pred384881%_
                                                    _%position384874%_
                                                    _%arity384867%_
                                                    _%proc384860%_))
                                                 '#!void)
                                             '#!void))
                                       '#!void)
                                   '#!void)))
                           '#!void)))
                   '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#!void)))
                                           '#!void)
                                       '#!void))
                                 '#!void))
                           '#!void))
                     '#!void)))
             (let* ((_%h384895%_ _%rules383313%_)
                    (_%key384898%_ 'argument-predicate)
                    (_%default384901%_ '())
                    (_%key384923%_
                     (let ((_%owner384915%_ _%h384895%_)
                           (_%candidate384917%_ _%key384898%_))
                       _%candidate384917%_)))
               (##fast-call
                __hash-ref__case1
                _%h384895%_
                _%key384923%_
                _%default384901%_)))
            (let* ((_%calls384925%_ _%calls383325%_)
                   (_%lengths384928%_ _%lengths383326%_)
                   (_%constructors384931%_ _%constructors383998%_)
                   (_%results384934%_ _%results383999%_)
                   (_%arguments384937%_ _%arguments384000%_)
                   (_%stores384940%_ _%stores384001%_)
                   (_%store-relations384943%_ _%store-relations384002%_)
                   (_%queries384946%_ _%queries384003%_)
                   (_%result-operations384949%_ _%result-operations384004%_)
                   (_%calls384953%_ _%calls384925%_)
                   (_%lengths384966%_ _%lengths384928%_)
                   (_%constructors384969%_ _%constructors384931%_)
                   (_%results384972%_ _%results384934%_)
                   (_%arguments384975%_ _%arguments384937%_)
                   (_%stores384978%_ _%stores384940%_)
                   (_%queries384981%_ _%queries384946%_)
                   (_%result-operations384984%_ _%result-operations384949%_))
              (gxc#__make-indexed-operations
               _%calls384953%_
               _%lengths384966%_
               _%constructors384969%_
               _%results384972%_
               _%arguments384975%_
               _%stores384978%_
               _%store-relations384943%_
               _%queries384981%_
               _%result-operations384984%_)))))))
  (define gxc#collect-indexed-operations
    (lambda (_%rules383283%_)
      (let ((_%rules383292%_
             (let ((_g387499_ _%rules383283%_))
               (if (##structure-direct-instance-of? _g387499_ 'HashTable::t)
                   _g387499_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g387499_))))))
        (gxc#__collect-indexed-operations _%rules383292%_))))
  (define gxc#::find-proof-site::t
    (let ((__tmp387534 (list gxc#::find-code::t))
          (__tmp387533 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::find-proof-site::t
       '::find-proof-site
       __tmp387534
       '(indexed)
       __tmp387533
       '#f)))
  (define gxc#::find-proof-site?
    (let () (##fast-call __make-class-predicate gxc#::find-proof-site::t)))
  (define gxc#::find-proof-site-indexed
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::find-proof-site::t
       'indexed)))
  (define gxc#::find-proof-site-unchecked-indexed-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::find-proof-site::t
       'indexed)))
  (define gxc#&::find-proof-site-indexed
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::find-proof-site::t
       'indexed)))
  (define gxc#&::find-proof-site-unchecked-indexed-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::find-proof-site::t
       'indexed)))
  (define gxc#__make-::find-proof-site__%
    (lambda (_%@@keywords383244%_ _%$%indexed383241383245%_)
      (let* ((_%indexed383248%_
              (if (eq? _%$%indexed383241383245%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'indexed:))
                  _%$%indexed383241383245%_))
             (_%indexed383258%_ _%indexed383248%_))
        (##structure gxc#::find-proof-site::t _%indexed383258%_))))
  (define gxc#__make-::find-proof-site__@
    (letrec ((_g387536_
              (lambda (_g387537_
                       #!optional
                       (_g387539_ '#!missing-argument)
                       #!rest
                       _g387538_)
                (if (##vector? _g387537_)
                    (let _g387540_ ((_g387542_ _g387539_) (_g387543_ #f))
                      (cond ((##not (##pair? _g387542_))
                             (##apply gxc#__make-::find-proof-site__%
                                      #f
                                      absent-value
                                      _g387539_))
                            ((##keyword? (##car _g387542_))
                             (let _g387541_ ((_g387542_ _g387542_)
                                             (_g387535_ absent-value))
                               (if (##pair? _g387542_)
                                   (let ((_g387544_ (##car _g387542_))
                                         (_g387545_ (##cdr _g387542_)))
                                     (cond ((##not (##pair? _g387545_))
                                            (##apply keyword-dispatch
                                                     _g387537_
                                                     _g387536_
                                                     _g387539_))
                                           ((and (##eq? _g387544_ 'indexed:)
                                                 (##eq? _g387535_
                                                        absent-value))
                                            (_g387541_
                                             (##cdr _g387545_)
                                             (##car _g387545_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g387537_
                                                     _g387536_
                                                     _g387539_))))
                                   (if _g387543_
                                       (begin
                                         (##set-cdr! _g387543_ '())
                                         (##apply gxc#__make-::find-proof-site__%
                                                  #f
                                                  _g387535_
                                                  _g387539_))
                                       (gxc#__make-::find-proof-site__%
                                        #f
                                        _g387535_)))))
                            ((or (##eq? (##car _g387542_) '#!key)
                                 (##eq? (##car _g387542_) '#!rest))
                             (##apply keyword-dispatch
                                      _g387537_
                                      _g387536_
                                      _g387539_))
                            (else (_g387540_ (##cdr _g387542_) _g387542_))))
                    (##apply gxc#__make-::find-proof-site__%
                             _g387537_
                             (symbolic-table-ref
                              _g387537_
                              'indexed:
                              absent-value)
                             (if (##eq? _g387539_ '#!missing-argument)
                                 _g387538_
                                 (##cons _g387539_ _g387538_)))))))
      _g387536_))
  (define gxc#__make-::find-proof-site
    (lambda _%$%args383242383280%_
      (gxc#__make-::find-proof-site__@ '#(indexed:) _%$%args383242383280%_)))
  (define gxc#make-::find-proof-site__%
    (lambda (_%@@keywords383198%_ _%$%indexed383195383199%_)
      (let* ((_%indexed383202%_
              (if (eq? _%$%indexed383195383199%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'indexed:))
                  _%$%indexed383195383199%_))
             (_%indexed383215%_
              (let ((_%val383212%_ _%indexed383202%_))
                (if (##structure-direct-instance-of?
                     _%val383212%_
                     'gxc#indexed-operations::t)
                    _%val383212%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-operations? val)
                         'value:
                         _%val383212%_))
                      '#!void)))))
        (gxc#__make-::find-proof-site__% '#f _%indexed383215%_))))
  (define gxc#make-::find-proof-site__@
    (letrec ((_g387547_
              (lambda (_g387548_
                       #!optional
                       (_g387550_ '#!missing-argument)
                       #!rest
                       _g387549_)
                (if (##vector? _g387548_)
                    (let _g387551_ ((_g387553_ _g387550_) (_g387554_ #f))
                      (cond ((##not (##pair? _g387553_))
                             (##apply gxc#make-::find-proof-site__%
                                      #f
                                      absent-value
                                      _g387550_))
                            ((##keyword? (##car _g387553_))
                             (let _g387552_ ((_g387553_ _g387553_)
                                             (_g387546_ absent-value))
                               (if (##pair? _g387553_)
                                   (let ((_g387555_ (##car _g387553_))
                                         (_g387556_ (##cdr _g387553_)))
                                     (cond ((##not (##pair? _g387556_))
                                            (##apply keyword-dispatch
                                                     _g387548_
                                                     _g387547_
                                                     _g387550_))
                                           ((and (##eq? _g387555_ 'indexed:)
                                                 (##eq? _g387546_
                                                        absent-value))
                                            (_g387552_
                                             (##cdr _g387556_)
                                             (##car _g387556_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g387548_
                                                     _g387547_
                                                     _g387550_))))
                                   (if _g387554_
                                       (begin
                                         (##set-cdr! _g387554_ '())
                                         (##apply gxc#make-::find-proof-site__%
                                                  #f
                                                  _g387546_
                                                  _g387550_))
                                       (gxc#make-::find-proof-site__%
                                        #f
                                        _g387546_)))))
                            ((or (##eq? (##car _g387553_) '#!key)
                                 (##eq? (##car _g387553_) '#!rest))
                             (##apply keyword-dispatch
                                      _g387548_
                                      _g387547_
                                      _g387550_))
                            (else (_g387551_ (##cdr _g387553_) _g387553_))))
                    (##apply gxc#make-::find-proof-site__%
                             _g387548_
                             (symbolic-table-ref
                              _g387548_
                              'indexed:
                              absent-value)
                             (if (##eq? _g387550_ '#!missing-argument)
                                 _g387549_
                                 (##cons _g387550_ _g387549_)))))))
      _g387547_))
  (define gxc#make-::find-proof-site
    (lambda _%$%args383196383237%_
      (gxc#make-::find-proof-site__@ '#(indexed:) _%$%args383196383237%_)))
  (define gxc#__::find-proof-site-indexed-set!
    (lambda (_%$obj383169%_ _%indexed383170%_)
      (let* ((_%$obj383179%_ _%$obj383169%_)
             (_%indexed383184%_ _%indexed383170%_))
        (##unchecked-structure-set!
         _%$obj383179%_
         _%indexed383184%_
         '1
         '#f
         '#f))))
  (define gxc#::find-proof-site-indexed-set!
    (lambda (_%$obj383136%_ _%indexed383138%_)
      (let* ((_%$obj383151%_
              (let ((_%val383148%_ _%$obj383136%_))
                (if (##structure-direct-instance-of?
                     _%val383148%_
                     'gxc#::find-proof-site::t)
                    _%val383148%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(::find-proof-site? val)
                         'value:
                         _%val383148%_))
                      '#!void))))
             (_%indexed383159%_
              (let ((_%val383156%_ _%indexed383138%_))
                (if (##structure-direct-instance-of?
                     _%val383156%_
                     'gxc#indexed-operations::t)
                    _%val383156%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-operations? val)
                         'value:
                         _%val383156%_))
                      '#!void)))))
        (gxc#__::find-proof-site-indexed-set!
         _%$obj383151%_
         _%indexed383159%_))))
  (define gxc#::find-proof-site-bind-methods!
    (let ((__tmp387557
           (lambda ()
             (force gxc#::find-code-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-proof-site::t
                '%#ref
                gxc#find-indexed-operation-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-proof-site::t
                '%#begin-annotation
                gxc#find-proof-annotation%))
             (let () (##fast-call __seal-class! gxc#::find-proof-site::t)))))
      (##fast-call make-atomic-promise __tmp387557)))
  (define gxc#__apply-find-proof-site__%
    (lambda (_%@@keywords383077%_ _%$%indexed383074383078%_ _%stx383079%_)
      (let* ((_%indexed383081%_
              (if (eq? _%$%indexed383074383078%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'indexed:))
                  _%$%indexed383074383078%_))
             (_%indexed383091%_ _%indexed383081%_))
        (force gxc#::find-proof-site-bind-methods!)
        (let* ((_%self383117%_
                (let* ((_%indexed383103%_ _%indexed383091%_)
                       (_%indexed383110%_
                        (let ((_%val383107%_ _%indexed383103%_))
                          _%val383107%_)))
                  (gxc#__make-::find-proof-site__% '#f _%indexed383110%_)))
               (__tmp387558
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self383117%_
                     _%stx383079%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp387558
           gxc#current-compile-method
           _%self383117%_)))))
  (define gxc#__apply-find-proof-site__@
    (letrec ((_g387560_
              (lambda (_g387561_
                       #!optional
                       (_g387563_ '#!missing-argument)
                       #!rest
                       _g387562_)
                (if (##vector? _g387561_)
                    (let _g387564_ ((_g387566_ _g387563_) (_g387567_ #f))
                      (cond ((##not (##pair? _g387566_))
                             (##apply gxc#__apply-find-proof-site__%
                                      #f
                                      absent-value
                                      _g387563_))
                            ((##keyword? (##car _g387566_))
                             (let _g387565_ ((_g387566_ _g387566_)
                                             (_g387559_ absent-value))
                               (if (##pair? _g387566_)
                                   (let ((_g387568_ (##car _g387566_))
                                         (_g387569_ (##cdr _g387566_)))
                                     (cond ((##not (##pair? _g387569_))
                                            (##apply keyword-dispatch
                                                     _g387561_
                                                     _g387560_
                                                     _g387563_))
                                           ((and (##eq? _g387568_ 'indexed:)
                                                 (##eq? _g387559_
                                                        absent-value))
                                            (_g387565_
                                             (##cdr _g387569_)
                                             (##car _g387569_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g387561_
                                                     _g387560_
                                                     _g387563_))))
                                   (if _g387567_
                                       (begin
                                         (##set-cdr! _g387567_ '())
                                         (##apply gxc#__apply-find-proof-site__%
                                                  #f
                                                  _g387559_
                                                  _g387563_))
                                       (gxc#__apply-find-proof-site__%
                                        #f
                                        _g387559_)))))
                            ((or (##eq? (##car _g387566_) '#!key)
                                 (##eq? (##car _g387566_) '#!rest))
                             (##apply keyword-dispatch
                                      _g387561_
                                      _g387560_
                                      _g387563_))
                            (else (_g387564_ (##cdr _g387566_) _g387566_))))
                    (##apply gxc#__apply-find-proof-site__%
                             _g387561_
                             (symbolic-table-ref
                              _g387561_
                              'indexed:
                              absent-value)
                             (if (##eq? _g387563_ '#!missing-argument)
                                 _g387562_
                                 (##cons _g387563_ _g387562_)))))))
      _g387560_))
  (define gxc#__apply-find-proof-site
    (lambda _%$%args383075383132%_
      (gxc#__apply-find-proof-site__@ '#(indexed:) _%$%args383075383132%_)))
  (define gxc#apply-find-proof-site__%
    (lambda (_%@@keywords383030%_ _%$%indexed383027383031%_ _%stx383032%_)
      (let* ((_%indexed383035%_
              (if (eq? _%$%indexed383027383031%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'indexed:))
                  _%$%indexed383027383031%_))
             (_%indexed383048%_
              (let ((_%val383045%_ _%indexed383035%_))
                (if (##structure-direct-instance-of?
                     _%val383045%_
                     'gxc#indexed-operations::t)
                    _%val383045%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-proof.ss\"@129.52-129.59"
                         'contract:
                         '(indexed-operations? val)
                         'value:
                         _%val383045%_))
                      '#!void)))))
        (gxc#__apply-find-proof-site__% '#f _%indexed383048%_ _%stx383032%_))))
  (define gxc#apply-find-proof-site__@
    (letrec ((_g387571_
              (lambda (_g387572_
                       #!optional
                       (_g387574_ '#!missing-argument)
                       #!rest
                       _g387573_)
                (if (##vector? _g387572_)
                    (let _g387575_ ((_g387577_ _g387574_) (_g387578_ #f))
                      (cond ((##not (##pair? _g387577_))
                             (##apply gxc#apply-find-proof-site__%
                                      #f
                                      absent-value
                                      _g387574_))
                            ((##keyword? (##car _g387577_))
                             (let _g387576_ ((_g387577_ _g387577_)
                                             (_g387570_ absent-value))
                               (if (##pair? _g387577_)
                                   (let ((_g387579_ (##car _g387577_))
                                         (_g387580_ (##cdr _g387577_)))
                                     (cond ((##not (##pair? _g387580_))
                                            (##apply keyword-dispatch
                                                     _g387572_
                                                     _g387571_
                                                     _g387574_))
                                           ((and (##eq? _g387579_ 'indexed:)
                                                 (##eq? _g387570_
                                                        absent-value))
                                            (_g387576_
                                             (##cdr _g387580_)
                                             (##car _g387580_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g387572_
                                                     _g387571_
                                                     _g387574_))))
                                   (if _g387578_
                                       (begin
                                         (##set-cdr! _g387578_ '())
                                         (##apply gxc#apply-find-proof-site__%
                                                  #f
                                                  _g387570_
                                                  _g387574_))
                                       (gxc#apply-find-proof-site__%
                                        #f
                                        _g387570_)))))
                            ((or (##eq? (##car _g387577_) '#!key)
                                 (##eq? (##car _g387577_) '#!rest))
                             (##apply keyword-dispatch
                                      _g387572_
                                      _g387571_
                                      _g387574_))
                            (else (_g387575_ (##cdr _g387577_) _g387577_))))
                    (##apply gxc#apply-find-proof-site__%
                             _g387572_
                             (symbolic-table-ref
                              _g387572_
                              'indexed:
                              absent-value)
                             (if (##eq? _g387574_ '#!missing-argument)
                                 _g387573_
                                 (##cons _g387574_ _g387573_)))))))
      _g387571_))
  (define gxc#apply-find-proof-site
    (lambda _%$%args383028383070%_
      (gxc#apply-find-proof-site__@ '#(indexed:) _%$%args383028383070%_)))
  (define gxc#element-union-operation?
    (lambda (_%name382979%_)
      (let ((_%rules382981%_
             (##structure-ref
              (let ()
                (declare (not safe))
                (gxc#current-compile-optimizer-info))
              '9
              gxc#optimizer-info::t
              '#f)))
        (let ((__tmp387582
               (lambda (_%rule382985%_)
                 (let ((_%head382987%_ (cadr _%rule382985%_)))
                   (if (eq? (cadr _%head382987%_) 'call-result)
                       (memq 'element-union (cddr _%head382987%_))
                       '#f))))
              (__tmp387581
               (let* ((_%h382996%_ _%rules382981%_)
                      (_%key382999%_ _%name382979%_)
                      (_%default383002%_ '())
                      (_%key383024%_
                       (let ((_%owner383016%_ _%h382996%_)
                             (_%candidate383018%_ _%key382999%_))
                         _%candidate383018%_)))
                 (##fast-call
                  __hash-ref__case1
                  _%h382996%_
                  _%key383024%_
                  _%default383002%_))))
          (##fast-call ormap__0 __tmp387582 __tmp387581)))))
  (define gxc#__find-indexed-operation-ref%
    (lambda (_%self382743%_ _%stx382744%_)
      (let* ((_%self382753%_ _%self382743%_)
             (_%$%g382765382778%_
              (lambda (_%$%g382766382775%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g382766382775%_))))
             (_%$%g382764382976%_
              (lambda (_%$%g382766382781%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g382766382781%_))
                    (let ((_%$%e382768382783%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g382766382781%_))))
                      (let ((_%$%hd382769382786%_ (##car _%$%e382768382783%_))
                            (_%$%tl382770382788%_ (##cdr _%$%e382768382783%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl382770382788%_))
                            (let ((_%$%e382771382791%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl382770382788%_))))
                              (let ((_%$%hd382772382794%_
                                     (##car _%$%e382771382791%_))
                                    (_%$%tl382773382796%_
                                     (##cdr _%$%e382771382791%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl382773382796%_))
                                    (let ((_%ops382811%_
                                           (##unchecked-structure-ref
                                            _%self382753%_
                                            '1
                                            '#f
                                            '#f))
                                          (_%name382814%_
                                           (let ()
                                             (##fast-call
                                              gxc#identifier-symbol
                                              _%$%hd382772382794%_))))
                                      (let ((_%$e382816%_
                                             (eq? _%name382814%_ 'values)))
                                        (if _%$e382816%_
                                            _%$e382816%_
                                            (let ((_%$e382851%_
                                                   (let* ((_%h382825%_
                                                           (##unchecked-structure-ref
                                                            _%ops382811%_
                                                            '1
                                                            '#f
                                                            '#f))
                                                          (_%key382828%_
                                                           _%name382814%_)
                                                          (_%key382849%_
                                                           (let ((_%owner382841%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%h382825%_)
                         (_%candidate382843%_ _%key382828%_))
                     _%candidate382843%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      __hash-get
                                                      _%h382825%_
                                                      _%key382849%_))))
                                              (if _%$e382851%_
                                                  _%$e382851%_
                                                  (let ((_%$e382886%_
                                                         (let* ((_%h382860%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##unchecked-structure-ref _%ops382811%_ '6 '#f '#f))
                        (_%key382863%_ _%name382814%_)
                        (_%key382884%_
                         (let ((_%owner382876%_ _%h382860%_)
                               (_%candidate382878%_ _%key382863%_))
                           _%candidate382878%_)))
                   (##fast-call __hash-get _%h382860%_ _%key382884%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if _%$e382886%_
                                                        _%$e382886%_
                                                        (let ((_%$e382921%_
                                                               (let* ((_%h382895%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (##unchecked-structure-ref
                                _%ops382811%_
                                '5
                                '#f
                                '#f))
                              (_%key382898%_ _%name382814%_)
                              (_%key382919%_
                               (let ((_%owner382911%_ _%h382895%_)
                                     (_%candidate382913%_ _%key382898%_))
                                 _%candidate382913%_)))
                         (##fast-call __hash-get _%h382895%_ _%key382919%_))))
                  (if _%$e382921%_
                      _%$e382921%_
                      (let ((_%$e382924%_
                             (let ()
                               (##fast-call
                                gxc#structural-rule
                                _%name382814%_
                                '(element-arguments traversal-arguments)))))
                        (if _%$e382924%_
                            _%$e382924%_
                            (let ((_%$e382927%_
                                   (let ()
                                     (##fast-call
                                      gxc#structural-rule
                                      _%name382814%_
                                      'unchecked-entry))))
                              (if _%$e382927%_
                                  _%$e382927%_
                                  (let ((_%$e382930%_
                                         (let ()
                                           (##fast-call
                                            gxc#structural-rule
                                            _%name382814%_
                                            'lookup-entry))))
                                    (if _%$e382930%_
                                        _%$e382930%_
                                        (let ((_%$e382933%_
                                               (let ()
                                                 (##fast-call
                                                  gxc#structural-rule
                                                  _%name382814%_
                                                  'project-path))))
                                          (if _%$e382933%_
                                              _%$e382933%_
                                              (let ((_%$e382936%_
                                                     (gxc#element-union-operation?
                                                      _%name382814%_)))
                                                (if _%$e382936%_
                                                    _%$e382936%_
                                                    (let* ((_%h382950%_
                                                            (##structure-ref
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gxc#current-compile-optimizer-info))
                     '13
                     gxc#optimizer-info::t
                     '#f))
                   (_%key382953%_ _%name382814%_)
                   (_%key382974%_
                    (let ((_%owner382966%_ _%h382950%_)
                          (_%candidate382968%_ _%key382953%_))
                      _%candidate382968%_)))
              (##fast-call
               __hash-get
               _%h382950%_
               _%key382974%_)))))))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g382765382778%_
                                       _%$%g382766382781%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g382765382778%_ _%$%g382766382781%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g382765382778%_ _%$%g382766382781%_))))))
        (declare (not safe))
        (_%$%g382764382976%_ _%stx382744%_))))
  (define gxc#find-indexed-operation-ref%
    (lambda (_%self382721%_ _%stx382722%_)
      (let ((_%self382731%_ _%self382721%_))
        (gxc#__find-indexed-operation-ref% _%self382731%_ _%stx382722%_))))
  (define gxc#find-proof-annotation%
    (lambda (_%self382648%_ _%stx382649%_)
      (let* ((_%$%g382651382668%_
              (lambda (_%$%g382652382665%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g382652382665%_))))
             (_%$%g382650382718%_
              (lambda (_%$%g382652382671%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g382652382671%_))
                    (let ((_%$%e382655382673%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g382652382671%_))))
                      (let ((_%$%hd382656382676%_ (##car _%$%e382655382673%_))
                            (_%$%tl382657382678%_ (##cdr _%$%e382655382673%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl382657382678%_))
                            (let ((_%$%e382658382681%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl382657382678%_))))
                              (let ((_%$%hd382659382684%_
                                     (##car _%$%e382658382681%_))
                                    (_%$%tl382660382686%_
                                     (##cdr _%$%e382658382681%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl382660382686%_))
                                    (let ((_%$%e382661382689%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl382660382686%_))))
                                      (let ((_%$%hd382662382692%_
                                             (##car _%$%e382661382689%_))
                                            (_%$%tl382663382694%_
                                             (##cdr _%$%e382661382689%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl382663382694%_))
                                            (let* ((_%tag382713%_
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd382659382684%_))
                                                        (let ()
                                                          (##fast-call
                                                           gxc#stx-car-e
                                                           _%$%hd382659382684%_))
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd382659382684%_))))
                                                   (_%$e382715%_
                                                    (memq _%tag382713%_
                                                          '(@loop @assume-predicates
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          @result-check
                          @structural-check
                          @component-read
                          @procedure-result
                          @template-argument
                          @template-procedure-result
                          @template-membership))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (if _%$e382715%_
                                                  _%$e382715%_
                                                  (let ()
                                                    (##fast-call
                                                     gxc#compile-e__1
                                                     _%self382648%_
                                                     _%$%hd382662382692%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g382651382668%_
                                               _%$%g382652382671%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g382651382668%_
                                       _%$%g382652382671%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g382651382668%_ _%$%g382652382671%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g382651382668%_ _%$%g382652382671%_))))))
        (declare (not safe))
        (_%$%g382650382718%_ _%stx382649%_))))
  (define gxc#::proof-context::t
    (let ((__tmp387583
           (list gxc#::basic-xform-expression::t
                 gxc#::identity-special-form::t)))
      (##fast-call
       make-class-type
       'gxc#::proof-context::t
       '::proof-context
       __tmp387583
       '(facts refinement
               projections
               rules
               rewrite?
               effects
               split
               indexed
               predicates
               operations
               nominal-predicates)
       '()
       '#f)))
  (define gxc#::proof-context?
    (let () (##fast-call __make-class-predicate gxc#::proof-context::t)))
  (define gxc#::proof-context-facts
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::proof-context::t 'facts)))
  (define gxc#::proof-context-refinement
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::proof-context::t
       'refinement)))
  (define gxc#::proof-context-projections
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::proof-context::t
       'projections)))
  (define gxc#::proof-context-rules
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::proof-context::t 'rules)))
  (define gxc#::proof-context-rewrite?
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::proof-context::t
       'rewrite?)))
  (define gxc#::proof-context-effects
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::proof-context::t
       'effects)))
  (define gxc#::proof-context-split
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::proof-context::t 'split)))
  (define gxc#::proof-context-indexed
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::proof-context::t
       'indexed)))
  (define gxc#::proof-context-predicates
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::proof-context::t
       'predicates)))
  (define gxc#::proof-context-operations
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::proof-context::t
       'operations)))
  (define gxc#::proof-context-nominal-predicates
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::proof-context::t
       'nominal-predicates)))
  (define gxc#::proof-context-facts-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::proof-context::t 'facts)))
  (define gxc#::proof-context-unchecked-refinement-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::proof-context::t
       'refinement)))
  (define gxc#::proof-context-unchecked-projections-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::proof-context::t
       'projections)))
  (define gxc#::proof-context-unchecked-rules-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::proof-context::t 'rules)))
  (define gxc#::proof-context-unchecked-rewrite?-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::proof-context::t
       'rewrite?)))
  (define gxc#::proof-context-effects-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::proof-context::t 'effects)))
  (define gxc#::proof-context-unchecked-split-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::proof-context::t 'split)))
  (define gxc#::proof-context-unchecked-indexed-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::proof-context::t 'indexed)))
  (define gxc#::proof-context-unchecked-predicates-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::proof-context::t
       'predicates)))
  (define gxc#::proof-context-unchecked-operations-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::proof-context::t
       'operations)))
  (define gxc#::proof-context-unchecked-nominal-predicates-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::proof-context::t
       'nominal-predicates)))
  (define gxc#&::proof-context-facts
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'facts)))
  (define gxc#&::proof-context-refinement
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'refinement)))
  (define gxc#&::proof-context-projections
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'projections)))
  (define gxc#&::proof-context-rules
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'rules)))
  (define gxc#&::proof-context-rewrite?
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'rewrite?)))
  (define gxc#&::proof-context-effects
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'effects)))
  (define gxc#&::proof-context-split
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'split)))
  (define gxc#&::proof-context-indexed
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'indexed)))
  (define gxc#&::proof-context-predicates
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'predicates)))
  (define gxc#&::proof-context-operations
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'operations)))
  (define gxc#&::proof-context-nominal-predicates
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'nominal-predicates)))
  (define gxc#&::proof-context-facts-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'facts)))
  (define gxc#&::proof-context-unchecked-refinement-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'refinement)))
  (define gxc#&::proof-context-unchecked-projections-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'projections)))
  (define gxc#&::proof-context-unchecked-rules-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'rules)))
  (define gxc#&::proof-context-unchecked-rewrite?-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'rewrite?)))
  (define gxc#&::proof-context-effects-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'effects)))
  (define gxc#&::proof-context-unchecked-split-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'split)))
  (define gxc#&::proof-context-unchecked-indexed-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'indexed)))
  (define gxc#&::proof-context-unchecked-predicates-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'predicates)))
  (define gxc#&::proof-context-unchecked-operations-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'operations)))
  (define gxc#&::proof-context-unchecked-nominal-predicates-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'nominal-predicates)))
  (define gxc#__make-::proof-context__%
    (lambda (_%@@keywords382535%_
             _%$%facts382522382536%_
             _%$%refinement382523382538%_
             _%$%projections382524382540%_
             _%$%rules382525382542%_
             _%$%rewrite?382526382544%_
             _%$%effects382527382546%_
             _%$%split382528382548%_
             _%$%indexed382529382550%_
             _%$%predicates382530382552%_
             _%$%operations382531382554%_
             _%$%nominal-predicates382532382556%_)
      (let* ((_%facts382559%_
              (if (eq? _%$%facts382522382536%_ absent-value)
                  '#f
                  _%$%facts382522382536%_))
             (_%refinement382561%_
              (if (eq? _%$%refinement382523382538%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'refinement:))
                  _%$%refinement382523382538%_))
             (_%projections382563%_
              (if (eq? _%$%projections382524382540%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'projections:))
                  _%$%projections382524382540%_))
             (_%rules382565%_
              (if (eq? _%$%rules382525382542%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rules:))
                  _%$%rules382525382542%_))
             (_%rewrite?382567%_
              (if (eq? _%$%rewrite?382526382544%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rewrite?:))
                  _%$%rewrite?382526382544%_))
             (_%effects382569%_
              (if (eq? _%$%effects382527382546%_ absent-value)
                  '#f
                  _%$%effects382527382546%_))
             (_%split382571%_
              (if (eq? _%$%split382528382548%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'split:))
                  _%$%split382528382548%_))
             (_%indexed382573%_
              (if (eq? _%$%indexed382529382550%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'indexed:))
                  _%$%indexed382529382550%_))
             (_%predicates382575%_
              (if (eq? _%$%predicates382530382552%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'predicates:))
                  _%$%predicates382530382552%_))
             (_%operations382577%_
              (if (eq? _%$%operations382531382554%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'operations:))
                  _%$%operations382531382554%_))
             (_%nominal-predicates382579%_
              (if (eq? _%$%nominal-predicates382532382556%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument"
                           'nominal-predicates:))
                  _%$%nominal-predicates382532382556%_))
             (_%refinement382599%_ _%refinement382561%_)
             (_%projections382604%_ _%projections382563%_)
             (_%rules382607%_ _%rules382565%_)
             (_%rewrite?382610%_ _%rewrite?382567%_)
             (_%split382613%_ _%split382571%_)
             (_%indexed382616%_ _%indexed382573%_)
             (_%predicates382619%_ _%predicates382575%_)
             (_%operations382622%_ _%operations382577%_)
             (_%nominal-predicates382625%_ _%nominal-predicates382579%_))
        (##structure
         gxc#::proof-context::t
         _%facts382559%_
         _%refinement382599%_
         _%projections382604%_
         _%rules382607%_
         _%rewrite?382610%_
         _%effects382569%_
         _%split382613%_
         _%indexed382616%_
         _%predicates382619%_
         _%operations382622%_
         _%nominal-predicates382625%_))))
  (define gxc#__make-::proof-context__@
    (letrec ((_g387595_
              (lambda (_g387596_
                       #!optional
                       (_g387598_ '#!missing-argument)
                       #!rest
                       _g387597_)
                (if (##vector? _g387596_)
                    (let _g387599_ ((_g387601_ _g387598_) (_g387602_ #f))
                      (cond ((##not (##pair? _g387601_))
                             (##apply gxc#__make-::proof-context__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g387598_))
                            ((##keyword? (##car _g387601_))
                             (let _g387600_ ((_g387601_ _g387601_)
                                             (_g387584_ absent-value)
                                             (_g387585_ absent-value)
                                             (_g387586_ absent-value)
                                             (_g387587_ absent-value)
                                             (_g387588_ absent-value)
                                             (_g387589_ absent-value)
                                             (_g387590_ absent-value)
                                             (_g387591_ absent-value)
                                             (_g387592_ absent-value)
                                             (_g387593_ absent-value)
                                             (_g387594_ absent-value))
                               (if (##pair? _g387601_)
                                   (let ((_g387603_ (##car _g387601_))
                                         (_g387604_ (##cdr _g387601_)))
                                     (cond ((##not (##pair? _g387604_))
                                            (##apply keyword-dispatch
                                                     _g387596_
                                                     _g387595_
                                                     _g387598_))
                                           ((and (##eq? _g387603_ 'facts:)
                                                 (##eq? _g387584_
                                                        absent-value))
                                            (_g387600_
                                             (##cdr _g387604_)
                                             (##car _g387604_)
                                             _g387585_
                                             _g387586_
                                             _g387587_
                                             _g387588_
                                             _g387589_
                                             _g387590_
                                             _g387591_
                                             _g387592_
                                             _g387593_
                                             _g387594_))
                                           ((and (##eq? _g387603_ 'refinement:)
                                                 (##eq? _g387585_
                                                        absent-value))
                                            (_g387600_
                                             (##cdr _g387604_)
                                             _g387584_
                                             (##car _g387604_)
                                             _g387586_
                                             _g387587_
                                             _g387588_
                                             _g387589_
                                             _g387590_
                                             _g387591_
                                             _g387592_
                                             _g387593_
                                             _g387594_))
                                           ((and (##eq? _g387603_
                                                        'projections:)
                                                 (##eq? _g387586_
                                                        absent-value))
                                            (_g387600_
                                             (##cdr _g387604_)
                                             _g387584_
                                             _g387585_
                                             (##car _g387604_)
                                             _g387587_
                                             _g387588_
                                             _g387589_
                                             _g387590_
                                             _g387591_
                                             _g387592_
                                             _g387593_
                                             _g387594_))
                                           ((and (##eq? _g387603_ 'rules:)
                                                 (##eq? _g387587_
                                                        absent-value))
                                            (_g387600_
                                             (##cdr _g387604_)
                                             _g387584_
                                             _g387585_
                                             _g387586_
                                             (##car _g387604_)
                                             _g387588_
                                             _g387589_
                                             _g387590_
                                             _g387591_
                                             _g387592_
                                             _g387593_
                                             _g387594_))
                                           ((and (##eq? _g387603_ 'rewrite?:)
                                                 (##eq? _g387588_
                                                        absent-value))
                                            (_g387600_
                                             (##cdr _g387604_)
                                             _g387584_
                                             _g387585_
                                             _g387586_
                                             _g387587_
                                             (##car _g387604_)
                                             _g387589_
                                             _g387590_
                                             _g387591_
                                             _g387592_
                                             _g387593_
                                             _g387594_))
                                           ((and (##eq? _g387603_ 'effects:)
                                                 (##eq? _g387589_
                                                        absent-value))
                                            (_g387600_
                                             (##cdr _g387604_)
                                             _g387584_
                                             _g387585_
                                             _g387586_
                                             _g387587_
                                             _g387588_
                                             (##car _g387604_)
                                             _g387590_
                                             _g387591_
                                             _g387592_
                                             _g387593_
                                             _g387594_))
                                           ((and (##eq? _g387603_ 'split:)
                                                 (##eq? _g387590_
                                                        absent-value))
                                            (_g387600_
                                             (##cdr _g387604_)
                                             _g387584_
                                             _g387585_
                                             _g387586_
                                             _g387587_
                                             _g387588_
                                             _g387589_
                                             (##car _g387604_)
                                             _g387591_
                                             _g387592_
                                             _g387593_
                                             _g387594_))
                                           ((and (##eq? _g387603_ 'indexed:)
                                                 (##eq? _g387591_
                                                        absent-value))
                                            (_g387600_
                                             (##cdr _g387604_)
                                             _g387584_
                                             _g387585_
                                             _g387586_
                                             _g387587_
                                             _g387588_
                                             _g387589_
                                             _g387590_
                                             (##car _g387604_)
                                             _g387592_
                                             _g387593_
                                             _g387594_))
                                           ((and (##eq? _g387603_ 'predicates:)
                                                 (##eq? _g387592_
                                                        absent-value))
                                            (_g387600_
                                             (##cdr _g387604_)
                                             _g387584_
                                             _g387585_
                                             _g387586_
                                             _g387587_
                                             _g387588_
                                             _g387589_
                                             _g387590_
                                             _g387591_
                                             (##car _g387604_)
                                             _g387593_
                                             _g387594_))
                                           ((and (##eq? _g387603_ 'operations:)
                                                 (##eq? _g387593_
                                                        absent-value))
                                            (_g387600_
                                             (##cdr _g387604_)
                                             _g387584_
                                             _g387585_
                                             _g387586_
                                             _g387587_
                                             _g387588_
                                             _g387589_
                                             _g387590_
                                             _g387591_
                                             _g387592_
                                             (##car _g387604_)
                                             _g387594_))
                                           ((and (##eq? _g387603_
                                                        'nominal-predicates:)
                                                 (##eq? _g387594_
                                                        absent-value))
                                            (_g387600_
                                             (##cdr _g387604_)
                                             _g387584_
                                             _g387585_
                                             _g387586_
                                             _g387587_
                                             _g387588_
                                             _g387589_
                                             _g387590_
                                             _g387591_
                                             _g387592_
                                             _g387593_
                                             (##car _g387604_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g387596_
                                                     _g387595_
                                                     _g387598_))))
                                   (if _g387602_
                                       (begin
                                         (##set-cdr! _g387602_ '())
                                         (##apply gxc#__make-::proof-context__%
                                                  #f
                                                  _g387584_
                                                  _g387585_
                                                  _g387586_
                                                  _g387587_
                                                  _g387588_
                                                  _g387589_
                                                  _g387590_
                                                  _g387591_
                                                  _g387592_
                                                  _g387593_
                                                  _g387594_
                                                  _g387598_))
                                       (gxc#__make-::proof-context__%
                                        #f
                                        _g387584_
                                        _g387585_
                                        _g387586_
                                        _g387587_
                                        _g387588_
                                        _g387589_
                                        _g387590_
                                        _g387591_
                                        _g387592_
                                        _g387593_
                                        _g387594_)))))
                            ((or (##eq? (##car _g387601_) '#!key)
                                 (##eq? (##car _g387601_) '#!rest))
                             (##apply keyword-dispatch
                                      _g387596_
                                      _g387595_
                                      _g387598_))
                            (else (_g387599_ (##cdr _g387601_) _g387601_))))
                    (##apply gxc#__make-::proof-context__%
                             _g387596_
                             (symbolic-table-ref
                              _g387596_
                              'facts:
                              absent-value)
                             (symbolic-table-ref
                              _g387596_
                              'refinement:
                              absent-value)
                             (symbolic-table-ref
                              _g387596_
                              'projections:
                              absent-value)
                             (symbolic-table-ref
                              _g387596_
                              'rules:
                              absent-value)
                             (symbolic-table-ref
                              _g387596_
                              'rewrite?:
                              absent-value)
                             (symbolic-table-ref
                              _g387596_
                              'effects:
                              absent-value)
                             (symbolic-table-ref
                              _g387596_
                              'split:
                              absent-value)
                             (symbolic-table-ref
                              _g387596_
                              'indexed:
                              absent-value)
                             (symbolic-table-ref
                              _g387596_
                              'predicates:
                              absent-value)
                             (symbolic-table-ref
                              _g387596_
                              'operations:
                              absent-value)
                             (symbolic-table-ref
                              _g387596_
                              'nominal-predicates:
                              absent-value)
                             (if (##eq? _g387598_ '#!missing-argument)
                                 _g387597_
                                 (##cons _g387598_ _g387597_)))))))
      _g387595_))
  (define gxc#__make-::proof-context
    (lambda _%$%args382533382645%_
      (gxc#__make-::proof-context__@
       '#(rewrite?:
          projections:
          #f
          #f
          nominal-predicates:
          #f
          #f
          #f
          #f
          effects:
          indexed:
          #f
          #f
          #f
          #f
          #f
          refinement:
          #f
          #f
          split:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          operations:
          rules:
          #f
          #f
          #f
          facts:
          #f
          #f
          predicates:)
       _%$%args382533382645%_)))
  (define gxc#make-::proof-context__%
    (lambda (_%@@keywords382388%_
             _%$%facts382375382389%_
             _%$%refinement382376382391%_
             _%$%projections382377382393%_
             _%$%rules382378382395%_
             _%$%rewrite?382379382397%_
             _%$%effects382380382399%_
             _%$%split382381382401%_
             _%$%indexed382382382403%_
             _%$%predicates382383382405%_
             _%$%operations382384382407%_
             _%$%nominal-predicates382385382409%_)
      (let* ((_%facts382412%_
              (if (eq? _%$%facts382375382389%_ absent-value)
                  '#f
                  _%$%facts382375382389%_))
             (_%refinement382415%_
              (if (eq? _%$%refinement382376382391%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'refinement:))
                  _%$%refinement382376382391%_))
             (_%projections382417%_
              (if (eq? _%$%projections382377382393%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'projections:))
                  _%$%projections382377382393%_))
             (_%rules382419%_
              (if (eq? _%$%rules382378382395%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rules:))
                  _%$%rules382378382395%_))
             (_%rewrite?382421%_
              (if (eq? _%$%rewrite?382379382397%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rewrite?:))
                  _%$%rewrite?382379382397%_))
             (_%effects382423%_
              (if (eq? _%$%effects382380382399%_ absent-value)
                  '#f
                  _%$%effects382380382399%_))
             (_%split382426%_
              (if (eq? _%$%split382381382401%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'split:))
                  _%$%split382381382401%_))
             (_%indexed382428%_
              (if (eq? _%$%indexed382382382403%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'indexed:))
                  _%$%indexed382382382403%_))
             (_%predicates382430%_
              (if (eq? _%$%predicates382383382405%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'predicates:))
                  _%$%predicates382383382405%_))
             (_%operations382432%_
              (if (eq? _%$%operations382384382407%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'operations:))
                  _%$%operations382384382407%_))
             (_%nominal-predicates382434%_
              (if (eq? _%$%nominal-predicates382385382409%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument"
                           'nominal-predicates:))
                  _%$%nominal-predicates382385382409%_))
             (_%refinement382457%_
              (let ((_%val382454%_ _%refinement382415%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::refine-type-info::t
                       _%val382454%_))
                    _%val382454%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(::refine-type-info? val)
                         'value:
                         _%val382454%_))
                      '#!void))))
             (_%projections382462%_
              (let ((_g387503_ _%projections382417%_))
                (if (##structure-direct-instance-of? _g387503_ 'HashTable::t)
                    _g387503_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387503_)))))
             (_%rules382465%_
              (let ((_g387504_ _%rules382419%_))
                (if (##structure-direct-instance-of? _g387504_ 'HashTable::t)
                    _g387504_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387504_)))))
             (_%rewrite?382471%_
              (let ((_%val382468%_ _%rewrite?382421%_))
                (if (boolean? _%val382468%_)
                    _%val382468%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(boolean? val)
                         'value:
                         _%val382468%_))
                      '#!void))))
             (_%split382477%_
              (let ((_%val382474%_ _%split382426%_))
                (if (procedure? _%val382474%_)
                    _%val382474%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val382474%_))
                      '#!void))))
             (_%indexed382483%_
              (let ((_%val382480%_ _%indexed382428%_))
                (if (##structure-direct-instance-of?
                     _%val382480%_
                     'gxc#indexed-operations::t)
                    _%val382480%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-operations? val)
                         'value:
                         _%val382480%_))
                      '#!void))))
             (_%predicates382489%_
              (let ((_%val382486%_ _%predicates382430%_))
                (if (procedure? _%val382486%_)
                    _%val382486%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val382486%_))
                      '#!void))))
             (_%operations382492%_
              (let ((_g387505_ _%operations382432%_))
                (if (##structure-direct-instance-of? _g387505_ 'HashTable::t)
                    _g387505_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387505_)))))
             (_%nominal-predicates382498%_
              (let ((_%val382495%_ _%nominal-predicates382434%_))
                (if (procedure? _%val382495%_)
                    _%val382495%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val382495%_))
                      '#!void)))))
        (gxc#__make-::proof-context__%
         '#f
         _%facts382412%_
         _%refinement382457%_
         _%projections382462%_
         _%rules382465%_
         _%rewrite?382471%_
         _%effects382423%_
         _%split382477%_
         _%indexed382483%_
         _%predicates382489%_
         _%operations382492%_
         _%nominal-predicates382498%_))))
  (define gxc#make-::proof-context__@
    (letrec ((_g387616_
              (lambda (_g387617_
                       #!optional
                       (_g387619_ '#!missing-argument)
                       #!rest
                       _g387618_)
                (if (##vector? _g387617_)
                    (let _g387620_ ((_g387622_ _g387619_) (_g387623_ #f))
                      (cond ((##not (##pair? _g387622_))
                             (##apply gxc#make-::proof-context__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g387619_))
                            ((##keyword? (##car _g387622_))
                             (let _g387621_ ((_g387622_ _g387622_)
                                             (_g387605_ absent-value)
                                             (_g387606_ absent-value)
                                             (_g387607_ absent-value)
                                             (_g387608_ absent-value)
                                             (_g387609_ absent-value)
                                             (_g387610_ absent-value)
                                             (_g387611_ absent-value)
                                             (_g387612_ absent-value)
                                             (_g387613_ absent-value)
                                             (_g387614_ absent-value)
                                             (_g387615_ absent-value))
                               (if (##pair? _g387622_)
                                   (let ((_g387624_ (##car _g387622_))
                                         (_g387625_ (##cdr _g387622_)))
                                     (cond ((##not (##pair? _g387625_))
                                            (##apply keyword-dispatch
                                                     _g387617_
                                                     _g387616_
                                                     _g387619_))
                                           ((and (##eq? _g387624_ 'facts:)
                                                 (##eq? _g387605_
                                                        absent-value))
                                            (_g387621_
                                             (##cdr _g387625_)
                                             (##car _g387625_)
                                             _g387606_
                                             _g387607_
                                             _g387608_
                                             _g387609_
                                             _g387610_
                                             _g387611_
                                             _g387612_
                                             _g387613_
                                             _g387614_
                                             _g387615_))
                                           ((and (##eq? _g387624_ 'refinement:)
                                                 (##eq? _g387606_
                                                        absent-value))
                                            (_g387621_
                                             (##cdr _g387625_)
                                             _g387605_
                                             (##car _g387625_)
                                             _g387607_
                                             _g387608_
                                             _g387609_
                                             _g387610_
                                             _g387611_
                                             _g387612_
                                             _g387613_
                                             _g387614_
                                             _g387615_))
                                           ((and (##eq? _g387624_
                                                        'projections:)
                                                 (##eq? _g387607_
                                                        absent-value))
                                            (_g387621_
                                             (##cdr _g387625_)
                                             _g387605_
                                             _g387606_
                                             (##car _g387625_)
                                             _g387608_
                                             _g387609_
                                             _g387610_
                                             _g387611_
                                             _g387612_
                                             _g387613_
                                             _g387614_
                                             _g387615_))
                                           ((and (##eq? _g387624_ 'rules:)
                                                 (##eq? _g387608_
                                                        absent-value))
                                            (_g387621_
                                             (##cdr _g387625_)
                                             _g387605_
                                             _g387606_
                                             _g387607_
                                             (##car _g387625_)
                                             _g387609_
                                             _g387610_
                                             _g387611_
                                             _g387612_
                                             _g387613_
                                             _g387614_
                                             _g387615_))
                                           ((and (##eq? _g387624_ 'rewrite?:)
                                                 (##eq? _g387609_
                                                        absent-value))
                                            (_g387621_
                                             (##cdr _g387625_)
                                             _g387605_
                                             _g387606_
                                             _g387607_
                                             _g387608_
                                             (##car _g387625_)
                                             _g387610_
                                             _g387611_
                                             _g387612_
                                             _g387613_
                                             _g387614_
                                             _g387615_))
                                           ((and (##eq? _g387624_ 'effects:)
                                                 (##eq? _g387610_
                                                        absent-value))
                                            (_g387621_
                                             (##cdr _g387625_)
                                             _g387605_
                                             _g387606_
                                             _g387607_
                                             _g387608_
                                             _g387609_
                                             (##car _g387625_)
                                             _g387611_
                                             _g387612_
                                             _g387613_
                                             _g387614_
                                             _g387615_))
                                           ((and (##eq? _g387624_ 'split:)
                                                 (##eq? _g387611_
                                                        absent-value))
                                            (_g387621_
                                             (##cdr _g387625_)
                                             _g387605_
                                             _g387606_
                                             _g387607_
                                             _g387608_
                                             _g387609_
                                             _g387610_
                                             (##car _g387625_)
                                             _g387612_
                                             _g387613_
                                             _g387614_
                                             _g387615_))
                                           ((and (##eq? _g387624_ 'indexed:)
                                                 (##eq? _g387612_
                                                        absent-value))
                                            (_g387621_
                                             (##cdr _g387625_)
                                             _g387605_
                                             _g387606_
                                             _g387607_
                                             _g387608_
                                             _g387609_
                                             _g387610_
                                             _g387611_
                                             (##car _g387625_)
                                             _g387613_
                                             _g387614_
                                             _g387615_))
                                           ((and (##eq? _g387624_ 'predicates:)
                                                 (##eq? _g387613_
                                                        absent-value))
                                            (_g387621_
                                             (##cdr _g387625_)
                                             _g387605_
                                             _g387606_
                                             _g387607_
                                             _g387608_
                                             _g387609_
                                             _g387610_
                                             _g387611_
                                             _g387612_
                                             (##car _g387625_)
                                             _g387614_
                                             _g387615_))
                                           ((and (##eq? _g387624_ 'operations:)
                                                 (##eq? _g387614_
                                                        absent-value))
                                            (_g387621_
                                             (##cdr _g387625_)
                                             _g387605_
                                             _g387606_
                                             _g387607_
                                             _g387608_
                                             _g387609_
                                             _g387610_
                                             _g387611_
                                             _g387612_
                                             _g387613_
                                             (##car _g387625_)
                                             _g387615_))
                                           ((and (##eq? _g387624_
                                                        'nominal-predicates:)
                                                 (##eq? _g387615_
                                                        absent-value))
                                            (_g387621_
                                             (##cdr _g387625_)
                                             _g387605_
                                             _g387606_
                                             _g387607_
                                             _g387608_
                                             _g387609_
                                             _g387610_
                                             _g387611_
                                             _g387612_
                                             _g387613_
                                             _g387614_
                                             (##car _g387625_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g387617_
                                                     _g387616_
                                                     _g387619_))))
                                   (if _g387623_
                                       (begin
                                         (##set-cdr! _g387623_ '())
                                         (##apply gxc#make-::proof-context__%
                                                  #f
                                                  _g387605_
                                                  _g387606_
                                                  _g387607_
                                                  _g387608_
                                                  _g387609_
                                                  _g387610_
                                                  _g387611_
                                                  _g387612_
                                                  _g387613_
                                                  _g387614_
                                                  _g387615_
                                                  _g387619_))
                                       (gxc#make-::proof-context__%
                                        #f
                                        _g387605_
                                        _g387606_
                                        _g387607_
                                        _g387608_
                                        _g387609_
                                        _g387610_
                                        _g387611_
                                        _g387612_
                                        _g387613_
                                        _g387614_
                                        _g387615_)))))
                            ((or (##eq? (##car _g387622_) '#!key)
                                 (##eq? (##car _g387622_) '#!rest))
                             (##apply keyword-dispatch
                                      _g387617_
                                      _g387616_
                                      _g387619_))
                            (else (_g387620_ (##cdr _g387622_) _g387622_))))
                    (##apply gxc#make-::proof-context__%
                             _g387617_
                             (symbolic-table-ref
                              _g387617_
                              'facts:
                              absent-value)
                             (symbolic-table-ref
                              _g387617_
                              'refinement:
                              absent-value)
                             (symbolic-table-ref
                              _g387617_
                              'projections:
                              absent-value)
                             (symbolic-table-ref
                              _g387617_
                              'rules:
                              absent-value)
                             (symbolic-table-ref
                              _g387617_
                              'rewrite?:
                              absent-value)
                             (symbolic-table-ref
                              _g387617_
                              'effects:
                              absent-value)
                             (symbolic-table-ref
                              _g387617_
                              'split:
                              absent-value)
                             (symbolic-table-ref
                              _g387617_
                              'indexed:
                              absent-value)
                             (symbolic-table-ref
                              _g387617_
                              'predicates:
                              absent-value)
                             (symbolic-table-ref
                              _g387617_
                              'operations:
                              absent-value)
                             (symbolic-table-ref
                              _g387617_
                              'nominal-predicates:
                              absent-value)
                             (if (##eq? _g387619_ '#!missing-argument)
                                 _g387618_
                                 (##cons _g387619_ _g387618_)))))))
      _g387616_))
  (define gxc#make-::proof-context
    (lambda _%$%args382386382518%_
      (gxc#make-::proof-context__@
       '#(rewrite?:
          projections:
          #f
          #f
          nominal-predicates:
          #f
          #f
          #f
          #f
          effects:
          indexed:
          #f
          #f
          #f
          #f
          #f
          refinement:
          #f
          #f
          split:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          operations:
          rules:
          #f
          #f
          #f
          facts:
          #f
          #f
          predicates:)
       _%$%args382386382518%_)))
  (define gxc#__::proof-context-refinement-set!
    (lambda (_%$obj382349%_ _%refinement382350%_)
      (let* ((_%$obj382359%_ _%$obj382349%_)
             (_%refinement382364%_ _%refinement382350%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj382359%_
         'refinement
         _%refinement382364%_))))
  (define gxc#::proof-context-refinement-set!
    (lambda (_%$obj382317%_ _%refinement382318%_)
      (let* ((_%$obj382331%_
              (let ((_%val382328%_ _%$obj382317%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val382328%_))
                    _%val382328%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(::proof-context? val)
                         'value:
                         _%val382328%_))
                      '#!void))))
             (_%refinement382339%_
              (let ((_%val382336%_ _%refinement382318%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::refine-type-info::t
                       _%val382336%_))
                    _%val382336%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(::refine-type-info? val)
                         'value:
                         _%val382336%_))
                      '#!void)))))
        (gxc#__::proof-context-refinement-set!
         _%$obj382331%_
         _%refinement382339%_))))
  (define gxc#__::proof-context-projections-set!
    (lambda (_%$obj382292%_ _%projections382293%_)
      (let* ((_%$obj382302%_ _%$obj382292%_)
             (_%projections382307%_ _%projections382293%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj382302%_
         'projections
         _%projections382307%_))))
  (define gxc#::proof-context-projections-set!
    (lambda (_%$obj382263%_ _%projections382264%_)
      (let* ((_%$obj382277%_
              (let ((_%val382274%_ _%$obj382263%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val382274%_))
                    _%val382274%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(::proof-context? val)
                         'value:
                         _%val382274%_))
                      '#!void))))
             (_%projections382282%_
              (let ((_g387506_ _%projections382264%_))
                (if (##structure-direct-instance-of? _g387506_ 'HashTable::t)
                    _g387506_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387506_))))))
        (gxc#__::proof-context-projections-set!
         _%$obj382277%_
         _%projections382282%_))))
  (define gxc#__::proof-context-rules-set!
    (lambda (_%$obj382238%_ _%rules382239%_)
      (let* ((_%$obj382248%_ _%$obj382238%_) (_%rules382253%_ _%rules382239%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj382248%_
         'rules
         _%rules382253%_))))
  (define gxc#::proof-context-rules-set!
    (lambda (_%$obj382209%_ _%rules382210%_)
      (let* ((_%$obj382223%_
              (let ((_%val382220%_ _%$obj382209%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val382220%_))
                    _%val382220%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(::proof-context? val)
                         'value:
                         _%val382220%_))
                      '#!void))))
             (_%rules382228%_
              (let ((_g387507_ _%rules382210%_))
                (if (##structure-direct-instance-of? _g387507_ 'HashTable::t)
                    _g387507_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387507_))))))
        (gxc#__::proof-context-rules-set! _%$obj382223%_ _%rules382228%_))))
  (define gxc#__::proof-context-rewrite?-set!
    (lambda (_%$obj382184%_ _%rewrite?382185%_)
      (let* ((_%$obj382194%_ _%$obj382184%_)
             (_%rewrite?382199%_ _%rewrite?382185%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj382194%_
         'rewrite?
         _%rewrite?382199%_))))
  (define gxc#::proof-context-rewrite?-set!
    (lambda (_%$obj382152%_ _%rewrite?382153%_)
      (let* ((_%$obj382166%_
              (let ((_%val382163%_ _%$obj382152%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val382163%_))
                    _%val382163%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(::proof-context? val)
                         'value:
                         _%val382163%_))
                      '#!void))))
             (_%rewrite?382174%_
              (let ((_%val382171%_ _%rewrite?382153%_))
                (if (boolean? _%val382171%_)
                    _%val382171%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(boolean? val)
                         'value:
                         _%val382171%_))
                      '#!void)))))
        (gxc#__::proof-context-rewrite?-set!
         _%$obj382166%_
         _%rewrite?382174%_))))
  (define gxc#__::proof-context-split-set!
    (lambda (_%$obj382127%_ _%split382128%_)
      (let* ((_%$obj382137%_ _%$obj382127%_) (_%split382142%_ _%split382128%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj382137%_
         'split
         _%split382142%_))))
  (define gxc#::proof-context-split-set!
    (lambda (_%$obj382095%_ _%split382096%_)
      (let* ((_%$obj382109%_
              (let ((_%val382106%_ _%$obj382095%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val382106%_))
                    _%val382106%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(::proof-context? val)
                         'value:
                         _%val382106%_))
                      '#!void))))
             (_%split382117%_
              (let ((_%val382114%_ _%split382096%_))
                (if (procedure? _%val382114%_)
                    _%val382114%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val382114%_))
                      '#!void)))))
        (gxc#__::proof-context-split-set! _%$obj382109%_ _%split382117%_))))
  (define gxc#__::proof-context-indexed-set!
    (lambda (_%$obj382070%_ _%indexed382071%_)
      (let* ((_%$obj382080%_ _%$obj382070%_)
             (_%indexed382085%_ _%indexed382071%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj382080%_
         'indexed
         _%indexed382085%_))))
  (define gxc#::proof-context-indexed-set!
    (lambda (_%$obj382038%_ _%indexed382039%_)
      (let* ((_%$obj382052%_
              (let ((_%val382049%_ _%$obj382038%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val382049%_))
                    _%val382049%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(::proof-context? val)
                         'value:
                         _%val382049%_))
                      '#!void))))
             (_%indexed382060%_
              (let ((_%val382057%_ _%indexed382039%_))
                (if (##structure-direct-instance-of?
                     _%val382057%_
                     'gxc#indexed-operations::t)
                    _%val382057%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-operations? val)
                         'value:
                         _%val382057%_))
                      '#!void)))))
        (gxc#__::proof-context-indexed-set!
         _%$obj382052%_
         _%indexed382060%_))))
  (define gxc#__::proof-context-predicates-set!
    (lambda (_%$obj382013%_ _%predicates382014%_)
      (let* ((_%$obj382023%_ _%$obj382013%_)
             (_%predicates382028%_ _%predicates382014%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj382023%_
         'predicates
         _%predicates382028%_))))
  (define gxc#::proof-context-predicates-set!
    (lambda (_%$obj381981%_ _%predicates381982%_)
      (let* ((_%$obj381995%_
              (let ((_%val381992%_ _%$obj381981%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val381992%_))
                    _%val381992%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(::proof-context? val)
                         'value:
                         _%val381992%_))
                      '#!void))))
             (_%predicates382003%_
              (let ((_%val382000%_ _%predicates381982%_))
                (if (procedure? _%val382000%_)
                    _%val382000%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val382000%_))
                      '#!void)))))
        (gxc#__::proof-context-predicates-set!
         _%$obj381995%_
         _%predicates382003%_))))
  (define gxc#__::proof-context-operations-set!
    (lambda (_%$obj381956%_ _%operations381957%_)
      (let* ((_%$obj381966%_ _%$obj381956%_)
             (_%operations381971%_ _%operations381957%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj381966%_
         'operations
         _%operations381971%_))))
  (define gxc#::proof-context-operations-set!
    (lambda (_%$obj381927%_ _%operations381928%_)
      (let* ((_%$obj381941%_
              (let ((_%val381938%_ _%$obj381927%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val381938%_))
                    _%val381938%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(::proof-context? val)
                         'value:
                         _%val381938%_))
                      '#!void))))
             (_%operations381946%_
              (let ((_g387508_ _%operations381928%_))
                (if (##structure-direct-instance-of? _g387508_ 'HashTable::t)
                    _g387508_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387508_))))))
        (gxc#__::proof-context-operations-set!
         _%$obj381941%_
         _%operations381946%_))))
  (define gxc#__::proof-context-nominal-predicates-set!
    (lambda (_%$obj381902%_ _%nominal-predicates381903%_)
      (let* ((_%$obj381912%_ _%$obj381902%_)
             (_%nominal-predicates381917%_ _%nominal-predicates381903%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj381912%_
         'nominal-predicates
         _%nominal-predicates381917%_))))
  (define gxc#::proof-context-nominal-predicates-set!
    (lambda (_%$obj381869%_ _%nominal-predicates381871%_)
      (let* ((_%$obj381884%_
              (let ((_%val381881%_ _%$obj381869%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val381881%_))
                    _%val381881%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(::proof-context? val)
                         'value:
                         _%val381881%_))
                      '#!void))))
             (_%nominal-predicates381892%_
              (let ((_%val381889%_ _%nominal-predicates381871%_))
                (if (procedure? _%val381889%_)
                    _%val381889%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val381889%_))
                      '#!void)))))
        (gxc#__::proof-context-nominal-predicates-set!
         _%$obj381884%_
         _%nominal-predicates381892%_))))
  (define gxc#::proof-context-bind-methods!
    (let ((__tmp387626
           (lambda ()
             (force gxc#::basic-xform-expression-bind-methods!)
             (force gxc#::identity-special-form-bind-methods!)
             (let () (##fast-call __seal-class! gxc#::proof-context::t)))))
      (##fast-call make-atomic-promise __tmp387626)))
  (define gxc#::proof-transfer::t
    (let ((__tmp387628 (list gxc#::void::t))
          (__tmp387627 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::proof-transfer::t
       '::proof-transfer
       __tmp387628
       '(facts context)
       __tmp387627
       '#f)))
  (define gxc#::proof-transfer?
    (let () (##fast-call __make-class-predicate gxc#::proof-transfer::t)))
  (define gxc#make-::proof-transfer
    (lambda _%$args381865%_
      (##apply make-instance gxc#::proof-transfer::t _%$args381865%_)))
  (define gxc#::proof-transfer-facts
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::proof-transfer::t 'facts)))
  (define gxc#::proof-transfer-context
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::proof-transfer::t
       'context)))
  (define gxc#::proof-transfer-facts-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::proof-transfer::t 'facts)))
  (define gxc#::proof-transfer-context-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::proof-transfer::t
       'context)))
  (define gxc#&::proof-transfer-facts
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-transfer::t
       'facts)))
  (define gxc#&::proof-transfer-context
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-transfer::t
       'context)))
  (define gxc#&::proof-transfer-facts-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-transfer::t
       'facts)))
  (define gxc#&::proof-transfer-context-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-transfer::t
       'context)))
  (define gxc#::proof-transfer-bind-methods!
    (let ((__tmp387629
           (lambda ()
             (force gxc#::void-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::proof-transfer::t
                '%#ref
                gxc#preserve-proof-facts%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::proof-transfer::t
                '%#quote
                gxc#preserve-proof-facts%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::proof-transfer::t
                '%#lambda
                gxc#preserve-proof-facts%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::proof-transfer::t
                '%#case-lambda
                gxc#preserve-proof-facts%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::proof-transfer::t
                '%#if
                gxc#transfer-proof-branch%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::proof-transfer::t
                '%#let-values
                gxc#transfer-proof-let%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::proof-transfer::t
                '%#begin-annotation
                gxc#transfer-proof-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::proof-transfer::t
                '%#call
                gxc#transfer-proof-call%))
             (let () (##fast-call __seal-class! gxc#::proof-transfer::t)))))
      (##fast-call make-atomic-promise __tmp387629)))
  (define gxc#apply-proof-transfer__%
    (lambda (_%@@keywords381833%_
             _%$%facts381829381834%_
             _%$%context381830381835%_
             _%stx381836%_)
      (let* ((_%facts381839%_
              (if (eq? _%$%facts381829381834%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'facts:))
                  _%$%facts381829381834%_))
             (_%context381841%_
              (if (eq? _%$%context381830381835%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'context:))
                  _%$%context381830381835%_)))
        (force gxc#::proof-transfer-bind-methods!)
        (let* ((_%self381843%_
                (let ((__obj387510
                       (##structure gxc#::proof-transfer::t '#f '#f)))
                  (##unchecked-structure-set!
                   __obj387510
                   _%facts381839%_
                   '1
                   '#f
                   '#f)
                  (##unchecked-structure-set!
                   __obj387510
                   _%context381841%_
                   '2
                   '#f
                   '#f)
                  __obj387510))
               (__tmp387630
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self381843%_
                     _%stx381836%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp387630
           gxc#current-compile-method
           _%self381843%_)))))
  (define gxc#apply-proof-transfer__@
    (letrec ((_g387633_
              (lambda (_g387634_
                       #!optional
                       (_g387636_ '#!missing-argument)
                       #!rest
                       _g387635_)
                (if (##vector? _g387634_)
                    (let _g387637_ ((_g387639_ _g387636_) (_g387640_ #f))
                      (cond ((##not (##pair? _g387639_))
                             (##apply gxc#apply-proof-transfer__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g387636_))
                            ((##keyword? (##car _g387639_))
                             (let _g387638_ ((_g387639_ _g387639_)
                                             (_g387631_ absent-value)
                                             (_g387632_ absent-value))
                               (if (##pair? _g387639_)
                                   (let ((_g387641_ (##car _g387639_))
                                         (_g387642_ (##cdr _g387639_)))
                                     (cond ((##not (##pair? _g387642_))
                                            (##apply keyword-dispatch
                                                     _g387634_
                                                     _g387633_
                                                     _g387636_))
                                           ((and (##eq? _g387641_ 'facts:)
                                                 (##eq? _g387631_
                                                        absent-value))
                                            (_g387638_
                                             (##cdr _g387642_)
                                             (##car _g387642_)
                                             _g387632_))
                                           ((and (##eq? _g387641_ 'context:)
                                                 (##eq? _g387632_
                                                        absent-value))
                                            (_g387638_
                                             (##cdr _g387642_)
                                             _g387631_
                                             (##car _g387642_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g387634_
                                                     _g387633_
                                                     _g387636_))))
                                   (if _g387640_
                                       (begin
                                         (##set-cdr! _g387640_ '())
                                         (##apply gxc#apply-proof-transfer__%
                                                  #f
                                                  _g387631_
                                                  _g387632_
                                                  _g387636_))
                                       (gxc#apply-proof-transfer__%
                                        #f
                                        _g387631_
                                        _g387632_)))))
                            ((or (##eq? (##car _g387639_) '#!key)
                                 (##eq? (##car _g387639_) '#!rest))
                             (##apply keyword-dispatch
                                      _g387634_
                                      _g387633_
                                      _g387636_))
                            (else (_g387637_ (##cdr _g387639_) _g387639_))))
                    (##apply gxc#apply-proof-transfer__%
                             _g387634_
                             (symbolic-table-ref
                              _g387634_
                              'facts:
                              absent-value)
                             (symbolic-table-ref
                              _g387634_
                              'context:
                              absent-value)
                             (if (##eq? _g387636_ '#!missing-argument)
                                 _g387635_
                                 (##cons _g387636_ _g387635_)))))))
      _g387633_))
  (define gxc#apply-proof-transfer
    (lambda _%$%args381831381861%_
      (gxc#apply-proof-transfer__@
       '#(#f #f context: #f #f facts: #f #f #f)
       _%$%args381831381861%_)))
  (define gxc#__preserve-proof-facts%
    (lambda (_%self381806%_ _%stx381807%_)
      (let ((_%self381816%_ _%self381806%_))
        (##unchecked-structure-ref _%self381816%_ '1 '#f '#f))))
  (define gxc#preserve-proof-facts%
    (lambda (_%self381784%_ _%stx381785%_)
      (let ((_%self381794%_ _%self381784%_))
        (gxc#__preserve-proof-facts% _%self381794%_ _%stx381785%_))))
  (define gxc#forget-store-facts
    (lambda (_%facts381775%_ _%relations381776%_)
      (letrec ((_%affected?381778%_
                (lambda (_%proof381782%_)
                  (memq (car (##direct-structure-ref
                              _%proof381782%_
                              '1
                              gxc#inference-proof::t
                              '#f))
                        _%relations381776%_))))
        (if (let () (##fast-call ormap__0 _%affected?381778%_ _%facts381775%_))
            (filter (lambda (_%proof381780%_)
                      (not (let ()
                             (declare (not safe))
                             (_%affected?381778%_ _%proof381780%_))))
                    _%facts381775%_)
            _%facts381775%_))))
  (define gxc#__before-opaque-operation
    (lambda (_%context381753%_ _%facts381754%_)
      (let ((_%context381763%_ _%context381753%_))
        (gxc#forget-store-facts
         _%facts381754%_
         (##unchecked-structure-ref
          (let () (##fast-call unchecked-slot-ref _%context381763%_ 'indexed))
          '7
          '#f
          '#f)))))
  (define gxc#before-opaque-operation
    (lambda (_%context381731%_ _%facts381732%_)
      (let ((_%context381741%_ _%context381731%_))
        (gxc#__before-opaque-operation _%context381741%_ _%facts381732%_))))
  (define gxc#__transfer-proof-branch%
    (lambda (_%self381669%_ _%expr381670%_)
      (let* ((_%self381679%_ _%self381669%_)
             (_%context381691%_
              (##unchecked-structure-ref _%self381679%_ '2 '#f '#f)))
        (let ((__tmp387645
               (let* ((_%context381695%_ _%context381691%_)
                      (_%facts381698%_
                       (##unchecked-structure-ref _%self381679%_ '1 '#f '#f))
                      (_%context381702%_ _%context381695%_))
                 (gxc#__before-opaque-operation
                  _%context381702%_
                  _%facts381698%_)))
              (__tmp387644
               (let ((__obj387511 _%context381691%_))
                 (if (##structure-direct-instance-of?
                      __obj387511
                      'gxc#::proof-context::t)
                     (##unchecked-structure-ref __obj387511 '6 '#f '#f)
                     (##fast-call unchecked-slot-ref __obj387511 'effects))))
              (__tmp387643
               (lambda (_%$%g381708381710%_)
                 (let* ((_%stx381713%_ _%expr381670%_)
                        (_%policy381716%_ _%$%g381708381710%_)
                        (_%policy381723%_
                         (let ((_%val381720%_ _%policy381716%_))
                           (if (##structure-direct-instance-of?
                                _%val381720%_
                                'gxc#proof-effect::t)
                               _%val381720%_
                               (begin
                                 (let ()
                                   (declare (not safe))
                                   (raise-contract-violation-error
                                    '"contract violation"
                                    'context:
                                    'gerbil/compiler/optimize-proof
                                    'contract:
                                    '(proof-effect? val)
                                    'value:
                                    _%val381720%_))
                                 '#!void)))))
                   (##fast-call
                    gxc#__apply-mentions-effect__%
                    '#f
                    _%policy381723%_
                    _%stx381713%_)))))
          (##fast-call
           gxc#invalidate-proof-facts
           __tmp387645
           __tmp387644
           __tmp387643)))))
  (define gxc#transfer-proof-branch%
    (lambda (_%self381647%_ _%expr381648%_)
      (let ((_%self381657%_ _%self381647%_))
        (gxc#__transfer-proof-branch% _%self381657%_ _%expr381648%_))))
  (define gxc#__transfer-proof-let%
    (lambda (_%self381353%_ _%expr381354%_)
      (let* ((_%self381363%_ _%self381353%_)
             (_%__stx386103386104%_ _%expr381354%_)
             (_%$%g381377381417%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx386103386104%_)))))
        (let ((_%__kont386105386106%_
               (lambda (_%$%g381379381612%_)
                 (let* ((_%expr381625%_ _%$%g381379381612%_)
                        (_%facts381628%_
                         (##unchecked-structure-ref _%self381363%_ '1 '#f '#f))
                        (_%context381631%_
                         (##unchecked-structure-ref _%self381363%_ '2 '#f '#f))
                        (_%context381635%_ _%context381631%_))
                   (gxc#__transfer-proofs
                    _%expr381625%_
                    _%facts381628%_
                    _%context381635%_))))
              (_%__kont386107386108%_
               (lambda (_%$%g381389381485%_
                        _%$%g381390381486%_
                        _%$%g381391381487%_)
                 (let ((_%$%out381511381532%_
                        (let* ((_%expr381513%_ _%$%g381390381486%_)
                               (_%facts381516%_
                                (##unchecked-structure-ref
                                 _%self381363%_
                                 '1
                                 '#f
                                 '#f))
                               (_%context381519%_
                                (##unchecked-structure-ref
                                 _%self381363%_
                                 '2
                                 '#f
                                 '#f))
                               (_%context381523%_ _%context381519%_))
                          (gxc#__transfer-proofs
                           _%expr381513%_
                           _%facts381516%_
                           _%context381523%_))))
                   (if _%$%out381511381532%_
                       (let* ((_%out381534%_ _%$%out381511381532%_)
                              (_%source381536%_
                               (if (let ()
                                     (##fast-call
                                      gxc#mutable-binding?
                                      _%$%g381391381487%_))
                                   '#f
                                   (let ()
                                     (##fast-call
                                      gxc#proof-result-reference
                                      _%$%g381390381486%_)))))
                         (if _%source381536%_
                             (let* ((_%alias381538%_
                                     (##structure
                                      gxc#inference-proof::t
                                      (cons 'alias
                                            (cons (let ()
                                                    (##fast-call
                                                     gxc#identifier-symbol
                                                     _%$%g381391381487%_))
                                                  (cons (let ()
                                                          (##fast-call
                                                           gxc#proof-alias
                                                           _%source381536%_
                                                           _%out381534%_))
                                                        '())))
                                      _%expr381354%_
                                      '()))
                                    (_%result381562%_
                                     (let* ((_%expr381544%_
                                             _%$%g381389381485%_)
                                            (_%facts381547%_
                                             (cons _%alias381538%_
                                                   _%out381534%_))
                                            (_%context381550%_
                                             (##unchecked-structure-ref
                                              _%self381363%_
                                              '2
                                              '#f
                                              '#f))
                                            (_%context381554%_
                                             _%context381550%_))
                                       (gxc#__transfer-proofs
                                        _%expr381544%_
                                        _%facts381547%_
                                        _%context381554%_))))
                               (if _%result381562%_
                                   (remq _%alias381538%_ _%result381562%_)
                                   '#f))
                             (let* ((_%expr381565%_ _%$%g381389381485%_)
                                    (_%facts381568%_ _%out381534%_)
                                    (_%context381571%_
                                     (##unchecked-structure-ref
                                      _%self381363%_
                                      '2
                                      '#f
                                      '#f))
                                    (_%context381575%_ _%context381571%_))
                               (gxc#__transfer-proofs
                                _%expr381565%_
                                _%facts381568%_
                                _%context381575%_))))
                       '#f))))
              (_%__kont386109386110%_ (lambda () '#!void)))
          (let* ((_%__match386182386183%_
                  (lambda (_%$%e381392381429%_
                           _%$%hd381393381432%_
                           _%$%tl381394381434%_
                           _%$%e381395381437%_
                           _%$%hd381396381440%_
                           _%$%tl381397381442%_
                           _%$%e381398381445%_
                           _%$%hd381399381448%_
                           _%$%tl381400381450%_
                           _%$%e381401381453%_
                           _%$%hd381402381456%_
                           _%$%tl381403381458%_
                           _%$%e381404381461%_
                           _%$%hd381405381464%_
                           _%$%tl381406381466%_
                           _%$%e381407381469%_
                           _%$%hd381408381472%_
                           _%$%tl381409381474%_
                           _%$%e381410381477%_
                           _%$%hd381411381480%_
                           _%$%tl381412381482%_)
                    (let ((_%$%g381389381485%_ _%$%hd381411381480%_)
                          (_%$%g381390381486%_ _%$%hd381408381472%_)
                          (_%$%g381391381487%_ _%$%hd381405381464%_))
                      (if (let ()
                            (##fast-call gx#identifier? _%$%g381391381487%_))
                          (_%__kont386107386108%_
                           _%$%g381389381485%_
                           _%$%g381390381486%_
                           _%$%g381391381487%_)
                          (_%__kont386109386110%_)))))
                 (_%__match386144386145%_
                  (lambda (_%$%e381392381429%_
                           _%$%hd381393381432%_
                           _%$%tl381394381434%_
                           _%$%e381395381437%_
                           _%$%hd381396381440%_
                           _%$%tl381397381442%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd381396381440%_))
                        (let ((_%$%e381398381445%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd381396381440%_))))
                          (let ((_%$%tl381400381450%_
                                 (##cdr _%$%e381398381445%_))
                                (_%$%hd381399381448%_
                                 (##car _%$%e381398381445%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd381399381448%_))
                                (let ((_%$%e381401381453%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd381399381448%_))))
                                  (let ((_%$%tl381403381458%_
                                         (##cdr _%$%e381401381453%_))
                                        (_%$%hd381402381456%_
                                         (##car _%$%e381401381453%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd381402381456%_))
                                        (let ((_%$%e381404381461%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd381402381456%_))))
                                          (let ((_%$%tl381406381466%_
                                                 (##cdr _%$%e381404381461%_))
                                                (_%$%hd381405381464%_
                                                 (##car _%$%e381404381461%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl381406381466%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl381403381458%_))
                                                    (let ((_%$%e381407381469%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl381403381458%_))))
                                                      (let ((_%$%tl381409381474%_
                                                             (##cdr _%$%e381407381469%_))
                                                            (_%$%hd381408381472%_
                                                             (##car _%$%e381407381469%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl381409381474%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-null? _%$%tl381400381450%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl381397381442%_))
                            (let ((_%$%e381410381477%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl381397381442%_))))
                              (let ((_%$%tl381412381482%_
                                     (##cdr _%$%e381410381477%_))
                                    (_%$%hd381411381480%_
                                     (##car _%$%e381410381477%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl381412381482%_))
                                    (_%__match386182386183%_
                                     _%$%e381392381429%_
                                     _%$%hd381393381432%_
                                     _%$%tl381394381434%_
                                     _%$%e381395381437%_
                                     _%$%hd381396381440%_
                                     _%$%tl381397381442%_
                                     _%$%e381398381445%_
                                     _%$%hd381399381448%_
                                     _%$%tl381400381450%_
                                     _%$%e381401381453%_
                                     _%$%hd381402381456%_
                                     _%$%tl381403381458%_
                                     _%$%e381404381461%_
                                     _%$%hd381405381464%_
                                     _%$%tl381406381466%_
                                     _%$%e381407381469%_
                                     _%$%hd381408381472%_
                                     _%$%tl381409381474%_
                                     _%$%e381410381477%_
                                     _%$%hd381411381480%_
                                     _%$%tl381412381482%_)
                                    (_%__kont386109386110%_))))
                            (_%__kont386109386110%_))
                        (_%__kont386109386110%_))
                    (_%__kont386109386110%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont386109386110%_))
                                                (_%__kont386109386110%_))))
                                        (_%__kont386109386110%_))))
                                (_%__kont386109386110%_))))
                        (_%__kont386109386110%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx386103386104%_))
                (let ((_%$%e381380381588%_
                       (let () (##fast-call gx#stx-e _%__stx386103386104%_))))
                  (let ((_%$%tl381382381593%_ (##cdr _%$%e381380381588%_))
                        (_%$%hd381381381591%_ (##car _%$%e381380381588%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl381382381593%_))
                        (let ((_%$%e381383381596%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl381382381593%_))))
                          (let ((_%$%tl381385381601%_
                                 (##cdr _%$%e381383381596%_))
                                (_%$%hd381384381599%_
                                 (##car _%$%e381383381596%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%hd381384381599%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl381385381601%_))
                                    (let ((_%$%e381386381604%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl381385381601%_))))
                                      (let ((_%$%tl381388381609%_
                                             (##cdr _%$%e381386381604%_))
                                            (_%$%hd381387381607%_
                                             (##car _%$%e381386381604%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl381388381609%_))
                                            (_%__kont386105386106%_
                                             _%$%hd381387381607%_)
                                            (_%__kont386109386110%_))))
                                    (_%__kont386109386110%_))
                                (_%__match386144386145%_
                                 _%$%e381380381588%_
                                 _%$%hd381381381591%_
                                 _%$%tl381382381593%_
                                 _%$%e381383381596%_
                                 _%$%hd381384381599%_
                                 _%$%tl381385381601%_))))
                        (_%__kont386109386110%_))))
                (_%__kont386109386110%_)))))))
  (define gxc#transfer-proof-let%
    (lambda (_%self381331%_ _%expr381332%_)
      (let ((_%self381341%_ _%self381331%_))
        (gxc#__transfer-proof-let% _%self381341%_ _%expr381332%_))))
  (define gxc#__transfer-component-write
    (lambda (_%self381084%_
             _%expr381085%_
             _%body381086%_
             _%receiver381087%_
             _%meta381088%_)
      (let* ((_%self381097%_ _%self381084%_)
             (_%out381128%_
              (let* ((_%expr381109%_ _%body381086%_)
                     (_%facts381112%_
                      (##unchecked-structure-ref _%self381097%_ '1 '#f '#f))
                     (_%context381115%_
                      (##unchecked-structure-ref _%self381097%_ '2 '#f '#f))
                     (_%context381119%_ _%context381115%_))
                (gxc#__transfer-proofs
                 _%expr381109%_
                 _%facts381112%_
                 _%context381119%_))))
        (if _%out381128%_
            (let ((_%$e381328%_
                   (let* ((_%$%g381130381161%_
                           (lambda (_%$%g381131381158%_)
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g381131381158%_))))
                          (_%$%g381129381325%_
                           (lambda (_%$%g381131381164%_)
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%g381131381164%_))
                                 (let ((_%$%e381133381166%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%g381131381164%_))))
                                   (let ((_%$%hd381134381169%_
                                          (##car _%$%e381133381166%_))
                                         (_%$%tl381135381171%_
                                          (##cdr _%$%e381133381166%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl381135381171%_))
                                         (let ((_%$%e381136381174%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl381135381171%_))))
                                           (let ((_%$%hd381137381177%_
                                                  (##car _%$%e381136381174%_))
                                                 (_%$%tl381138381179%_
                                                  (##cdr _%$%e381136381174%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair/null?
                                                    _%$%hd381137381177%_))
                                                 (let ((_g387646_
                                                        (let ()
                                                          (##fast-call
                                                           gx#syntax-split-splice
                                                           _%$%hd381137381177%_
                                                           '0))))
                                                   (begin
                                                     #!void
                                                     (let ((_%$%target381139381182%_
                                                            (##values-ref
                                                             _g387646_
                                                             0))
                                                           (_%$%tl381141381184%_
                                                            (##values-ref
                                                             _g387646_
                                                             1)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl381141381184%_))
                                                           (letrec ((_%$%loop381142381187%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (lambda (_%$%hd381140381190%_
                                      _%$%arg381146381192%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd381140381190%_))
                                   (let ((_%$%e381143381194%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd381140381190%_))))
                                     (let ((_%$%lp-hd381144381197%_
                                            (##car _%$%e381143381194%_))
                                           (_%$%lp-tl381145381199%_
                                            (##cdr _%$%e381143381194%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%lp-hd381144381197%_))
                                           (let ((_%$%e381148381202%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%lp-hd381144381197%_))))
                                             (let ((_%$%hd381149381205%_
                                                    (##car _%$%e381148381202%_))
                                                   (_%$%tl381150381207%_
                                                    (##cdr _%$%e381148381202%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl381150381207%_))
                                                   (let ((_%$%e381151381210%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl381150381207%_))))
                                                     (let ((_%$%hd381152381213%_
                                                            (##car _%$%e381151381210%_))
                                                           (_%$%tl381153381215%_
                                                            (##cdr _%$%e381151381210%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl381153381215%_))
                                                           (let ((__tmp387647
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%hd381152381213%_ _%$%arg381146381192%_)))
                     (declare (not safe))
                     (_%$%loop381142381187%_
                      _%$%lp-tl381145381199%_
                      __tmp387647))
                   (let ()
                     (declare (not safe))
                     (_%$%g381130381161%_ _%$%g381131381164%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g381130381161%_
                                                      _%$%g381131381164%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g381130381161%_
                                              _%$%g381131381164%_)))))
                                   (let ((_%$%arg381147381218%_
                                          (reverse _%$%arg381146381192%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl381138381179%_))
                                         (let ((_%$%e381154381220%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl381138381179%_))))
                                           (let ((_%$%hd381155381223%_
                                                  (##car _%$%e381154381220%_))
                                                 (_%$%tl381156381225%_
                                                  (##cdr _%$%e381154381220%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl381156381225%_))
                                                 (let* ((_%args381253%_
                                                         (let ((__tmp387648
                                                                (lambda (_%$%g381245381248%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%g381246381250%_)
                          (cons _%$%g381245381248%_ _%$%g381246381250%_))))
                   (##fast-call
                    foldr__0
                    __tmp387648
                    '()
                    _%$%arg381147381218%_)))
                (_%target381255%_ (list-ref _%args381253%_ _%receiver381087%_))
                (_%$%name381257381259%_
                 (let ()
                   (##fast-call gxc#proof-result-reference _%target381255%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (if _%$%name381257381259%_
                                                       (let* ((_%name381261%_
                                                               _%$%name381257381259%_)
                                                              (_%$%before381262381298%_
                                                               (let ((__obj387512
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (let* ((_%self381284%_
                                      (let* ((_%self381264%_
                                              (##unchecked-structure-ref
                                               _%self381097%_
                                               '2
                                               '#f
                                               '#f))
                                             (_%facts381267%_
                                              (##unchecked-structure-ref
                                               _%self381097%_
                                               '1
                                               '#f
                                               '#f))
                                             (_%self381271%_ _%self381264%_))
                                        (gxc#__with-proof-facts
                                         _%self381271%_
                                         _%facts381267%_)))
                                     (_%operands381287%_ _%args381253%_)
                                     (_%self381291%_ _%self381284%_))
                                (gxc#__proof-operand-context
                                 _%self381291%_
                                 _%operands381287%_))))
                         (if (##structure-direct-instance-of?
                              __obj387512
                              'gxc#::proof-context::t)
                             (##unchecked-structure-ref __obj387512 '1 '#f '#f)
                             (##fast-call
                              unchecked-slot-ref
                              __obj387512
                              'facts)))))
                 (if _%$%before381262381298%_
                     (let* ((_%before381301%_ _%$%before381262381298%_)
                            (_%$%actual381303381305%_
                             (gxc#path-operand-type
                              (##unchecked-structure-ref
                               _%self381097%_
                               '2
                               '#f
                               '#f)
                              _%target381255%_
                              _%before381301%_)))
                       (if _%$%actual381303381305%_
                           (let* ((_%actual381307%_ _%$%actual381303381305%_)
                                  (_%$%_381308381310%_
                                   (let ()
                                     (##fast-call
                                      gxc#structural-type?
                                      _%actual381307%_))))
                             (if _%$%_381308381310%_
                                 (let* ((_%_381312%_ _%$%_381308381310%_)
                                        (_%$%type381313381315%_
                                         (let ()
                                           (##fast-call
                                            gxc#optimizer-admit-type
                                            _%expr381085%_
                                            _%meta381088%_))))
                                   (if _%$%type381313381315%_
                                       (let* ((_%type381317%_
                                               _%$%type381313381315%_)
                                              (_%$%_381318381320%_
                                               (let ()
                                                 (##fast-call
                                                  gxc#!invariant-argument=?
                                                  _%actual381307%_
                                                  _%type381317%_))))
                                         (if _%$%_381318381320%_
                                             (let* ((_%_381322%_
                                                     _%$%_381318381320%_)
                                                    (__tmp387649
                                                     (cons 'product-shape
                                                           (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gxc#proof-alias
                            _%name381261%_
                            _%before381301%_))
                         (cons _%type381317%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (##fast-call
                                                gxc#observe
                                                __tmp387649
                                                _%expr381085%_
                                                _%out381128%_))
                                             '#f))
                                       '#f))
                                 '#f))
                           '#f))
                     '#f))
               '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g381130381161%_
                                                    _%$%g381131381164%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g381130381161%_
                                            _%$%g381131381164%_))))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop381142381187%_ _%$%target381139381182%_ '())))
                   (let ()
                     (declare (not safe))
                     (_%$%g381130381161%_ _%$%g381131381164%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g381130381161%_
                                                    _%$%g381131381164%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g381130381161%_
                                            _%$%g381131381164%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g381130381161%_
                                    _%$%g381131381164%_))))))
                     (declare (not safe))
                     (_%$%g381129381325%_ _%body381086%_))))
              (if _%$e381328%_ _%$e381328%_ _%out381128%_))
            '#f))))
  (define gxc#transfer-component-write
    (lambda (_%self381059%_
             _%expr381060%_
             _%body381061%_
             _%receiver381062%_
             _%meta381063%_)
      (let ((_%self381072%_ _%self381059%_))
        (gxc#__transfer-component-write
         _%self381072%_
         _%expr381060%_
         _%body381061%_
         _%receiver381062%_
         _%meta381063%_))))
  (define gxc#__transfer-proof-annotation%
    (lambda (_%self380600%_ _%expr380601%_)
      (let* ((_%self380610%_ _%self380600%_)
             (_%__stx386185386186%_ _%expr380601%_)
             (_%$%g380626380704%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx386185386186%_)))))
        (let ((_%__kont386187386188%_ (lambda () '#f))
              (_%__kont386189386190%_
               (lambda ()
                 (##unchecked-structure-ref _%self380610%_ '1 '#f '#f)))
              (_%__kont386191386192%_
               (lambda (_%$%g380655380920%_
                        _%$%g380656380921%_
                        _%$%g380657380922%_)
                 (let* ((_%self380943%_ _%self380610%_)
                        (_%expr380946%_ _%expr380601%_)
                        (_%body380949%_ _%$%g380655380920%_)
                        (_%receiver380952%_
                         (let () (##fast-call gx#stx-e _%$%g380657380922%_)))
                        (_%meta380955%_
                         (let () (##fast-call gx#stx-e _%$%g380656380921%_)))
                        (_%self380959%_ _%self380943%_))
                   (gxc#__transfer-component-write
                    _%self380959%_
                    _%expr380946%_
                    _%body380949%_
                    _%receiver380952%_
                    _%meta380955%_))))
              (_%__kont386193386194%_
               (lambda (_%$%g380676380809%_)
                 (let ((_%$%out380823380844%_
                        (let* ((_%expr380825%_ _%$%g380676380809%_)
                               (_%facts380828%_
                                (##unchecked-structure-ref
                                 _%self380610%_
                                 '1
                                 '#f
                                 '#f))
                               (_%context380831%_
                                (##unchecked-structure-ref
                                 _%self380610%_
                                 '2
                                 '#f
                                 '#f))
                               (_%context380835%_ _%context380831%_))
                          (gxc#__transfer-proofs
                           _%expr380825%_
                           _%facts380828%_
                           _%context380835%_))))
                   (if _%$%out380823380844%_
                       (let* ((_%out380846%_ _%$%out380823380844%_)
                              (_%$e380864%_
                               (let ((_%$%name380847380849%_
                                      (let ()
                                        (##fast-call
                                         gxc#proof-result-reference
                                         _%$%g380676380809%_))))
                                 (if _%$%name380847380849%_
                                     (let* ((_%name380851%_
                                             _%$%name380847380849%_)
                                            (_%$%type380852380854%_
                                             (gxc#apply-result-ascription__%
                                              '#f
                                              (##unchecked-structure-ref
                                               _%self380610%_
                                               '2
                                               '#f
                                               '#f)
                                              _%$%g380676380809%_)))
                                       (if _%$%type380852380854%_
                                           (let* ((_%type380856%_
                                                   _%$%type380852380854%_)
                                                  (_%$%_380857380859%_
                                                   (let ()
                                                     (##fast-call
                                                      gxc#structural-type?
                                                      _%type380856%_))))
                                             (if _%$%_380857380859%_
                                                 (let* ((_%_380861%_
                                                         _%$%_380857380859%_)
                                                        (__tmp387650
                                                         (cons 'product-shape
                                                               (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (##fast-call
                                gxc#proof-alias
                                _%name380851%_
                                _%out380846%_))
                             (cons _%type380856%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    gxc#observe
                                                    __tmp387650
                                                    _%expr380601%_
                                                    _%out380846%_))
                                                 '#f))
                                           '#f))
                                     '#f))))
                         (if _%$e380864%_ _%$e380864%_ _%out380846%_))
                       '#f))))
              (_%__kont386195386196%_
               (lambda (_%$%g380689380733%_ _%$%g380690380734%_)
                 (let ((_%out380768%_
                        (let* ((_%expr380749%_ _%$%g380689380733%_)
                               (_%facts380752%_
                                (##unchecked-structure-ref
                                 _%self380610%_
                                 '1
                                 '#f
                                 '#f))
                               (_%context380755%_
                                (##unchecked-structure-ref
                                 _%self380610%_
                                 '2
                                 '#f
                                 '#f))
                               (_%context380759%_ _%context380755%_))
                          (gxc#__transfer-proofs
                           _%expr380749%_
                           _%facts380752%_
                           _%context380759%_))))
                   (if _%out380768%_
                       (let ((__tmp387652
                              (let ((__tmp387653
                                     (##unchecked-structure-ref
                                      _%self380610%_
                                      '2
                                      '#f
                                      '#f)))
                                (##fast-call
                                 unchecked-slot-ref
                                 __tmp387653
                                 'effects)))
                             (__tmp387651
                              (lambda (_%p380770%_)
                                (memq (##direct-structure-ref
                                       _%p380770%_
                                       '1
                                       gxc#proof-effect::t
                                       '#f)
                                      (let ()
                                        (##fast-call
                                         gxc#annotation-effects
                                         _%$%g380690380734%_))))))
                         (##fast-call
                          gxc#invalidate-proof-facts
                          _%out380768%_
                          __tmp387652
                          __tmp387651))
                       '#f)))))
          (let* ((_%__match386358386359%_
                  (lambda (_%$%e380691380709%_
                           _%$%hd380692380712%_
                           _%$%tl380693380714%_
                           _%$%e380694380717%_
                           _%$%hd380695380720%_
                           _%$%tl380696380722%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl380696380722%_))
                        (let ((_%$%e380697380725%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl380696380722%_))))
                          (let ((_%$%tl380699380730%_
                                 (##cdr _%$%e380697380725%_))
                                (_%$%hd380698380728%_
                                 (##car _%$%e380697380725%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl380699380730%_))
                                (_%__kont386195386196%_
                                 _%$%hd380698380728%_
                                 _%$%hd380695380720%_)
                                (let ()
                                  (declare (not safe))
                                  (_%$%g380626380704%_)))))
                        (let () (declare (not safe)) (_%$%g380626380704%_)))))
                 (_%__match386334386335%_
                  (lambda (_%$%e380677380777%_
                           _%$%hd380678380780%_
                           _%$%tl380679380782%_
                           _%$%e380680380785%_
                           _%$%hd380681380788%_
                           _%$%tl380682380790%_
                           _%$%e380683380793%_
                           _%$%hd380684380796%_
                           _%$%tl380685380798%_)
                    (if (let ()
                          (##fast-call
                           gx#stx-eq?
                           '@structural-check
                           _%$%hd380684380796%_))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl380685380798%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl380682380790%_))
                                (let ((_%$%e380686380801%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl380682380790%_))))
                                  (let ((_%$%tl380688380806%_
                                         (##cdr _%$%e380686380801%_))
                                        (_%$%hd380687380804%_
                                         (##car _%$%e380686380801%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl380688380806%_))
                                        (_%__kont386193386194%_
                                         _%$%hd380687380804%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g380626380704%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g380626380704%_)))
                            (_%__match386358386359%_
                             _%$%e380677380777%_
                             _%$%hd380678380780%_
                             _%$%tl380679380782%_
                             _%$%e380680380785%_
                             _%$%hd380681380788%_
                             _%$%tl380682380790%_))
                        (_%__match386358386359%_
                         _%$%e380677380777%_
                         _%$%hd380678380780%_
                         _%$%tl380679380782%_
                         _%$%e380680380785%_
                         _%$%hd380681380788%_
                         _%$%tl380682380790%_))))
                 (_%__match386290386291%_
                  (lambda (_%$%e380658380872%_
                           _%$%hd380659380875%_
                           _%$%tl380660380877%_
                           _%$%e380661380880%_
                           _%$%hd380662380883%_
                           _%$%tl380663380885%_
                           _%$%e380664380888%_
                           _%$%hd380665380891%_
                           _%$%tl380666380893%_)
                    (if (let ()
                          (##fast-call
                           gx#stx-eq?
                           '@component-write
                           _%$%hd380665380891%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl380666380893%_))
                            (let ((_%$%e380667380896%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl380666380893%_))))
                              (let ((_%$%tl380669380901%_
                                     (##cdr _%$%e380667380896%_))
                                    (_%$%hd380668380899%_
                                     (##car _%$%e380667380896%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl380669380901%_))
                                    (let ((_%$%e380670380904%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl380669380901%_))))
                                      (let ((_%$%tl380672380909%_
                                             (##cdr _%$%e380670380904%_))
                                            (_%$%hd380671380907%_
                                             (##car _%$%e380670380904%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl380672380909%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl380663380885%_))
                                                (let ((_%$%e380673380912%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl380663380885%_))))
                                                  (let ((_%$%tl380675380917%_
                                                         (##cdr _%$%e380673380912%_))
                                                        (_%$%hd380674380915%_
                                                         (##car _%$%e380673380912%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl380675380917%_))
                                                        (_%__kont386191386192%_
                                                         _%$%hd380674380915%_
                                                         _%$%hd380671380907%_
                                                         _%$%hd380668380899%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g380626380704%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g380626380704%_)))
                                            (_%__match386358386359%_
                                             _%$%e380658380872%_
                                             _%$%hd380659380875%_
                                             _%$%tl380660380877%_
                                             _%$%e380661380880%_
                                             _%$%hd380662380883%_
                                             _%$%tl380663380885%_))))
                                    (_%__match386358386359%_
                                     _%$%e380658380872%_
                                     _%$%hd380659380875%_
                                     _%$%tl380660380877%_
                                     _%$%e380661380880%_
                                     _%$%hd380662380883%_
                                     _%$%tl380663380885%_))))
                            (_%__match386358386359%_
                             _%$%e380658380872%_
                             _%$%hd380659380875%_
                             _%$%tl380660380877%_
                             _%$%e380661380880%_
                             _%$%hd380662380883%_
                             _%$%tl380663380885%_))
                        (_%__match386334386335%_
                         _%$%e380658380872%_
                         _%$%hd380659380875%_
                         _%$%tl380660380877%_
                         _%$%e380661380880%_
                         _%$%hd380662380883%_
                         _%$%tl380663380885%_
                         _%$%e380664380888%_
                         _%$%hd380665380891%_
                         _%$%tl380666380893%_))))
                 (_%__match386248386249%_
                  (lambda (_%$%e380640380975%_
                           _%$%hd380641380978%_
                           _%$%tl380642380980%_
                           _%$%e380643380983%_
                           _%$%hd380644380986%_
                           _%$%tl380645380988%_
                           _%$%e380646380991%_
                           _%$%hd380647380994%_
                           _%$%tl380648380996%_)
                    (if (let ()
                          (##fast-call
                           gx#stx-eq?
                           '@effect
                           _%$%hd380647380994%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl380648380996%_))
                            (let ((_%$%e380649380999%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl380648380996%_))))
                              (let ((_%$%tl380651381004%_
                                     (##cdr _%$%e380649380999%_))
                                    (_%$%hd380650381002%_
                                     (##car _%$%e380649380999%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd380650381002%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           'pure
                                           _%$%hd380650381002%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl380651381004%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl380645380988%_))
                                                (let ((_%$%e380652381007%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl380645380988%_))))
                                                  (let ((_%$%tl380654381012%_
                                                         (##cdr _%$%e380652381007%_))
                                                        (_%$%hd380653381010%_
                                                         (##car _%$%e380652381007%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl380654381012%_))
                                                        (_%__kont386189386190%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g380626380704%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g380626380704%_)))
                                            (_%__match386358386359%_
                                             _%$%e380640380975%_
                                             _%$%hd380641380978%_
                                             _%$%tl380642380980%_
                                             _%$%e380643380983%_
                                             _%$%hd380644380986%_
                                             _%$%tl380645380988%_))
                                        (_%__match386358386359%_
                                         _%$%e380640380975%_
                                         _%$%hd380641380978%_
                                         _%$%tl380642380980%_
                                         _%$%e380643380983%_
                                         _%$%hd380644380986%_
                                         _%$%tl380645380988%_))
                                    (_%__match386358386359%_
                                     _%$%e380640380975%_
                                     _%$%hd380641380978%_
                                     _%$%tl380642380980%_
                                     _%$%e380643380983%_
                                     _%$%hd380644380986%_
                                     _%$%tl380645380988%_))))
                            (_%__match386358386359%_
                             _%$%e380640380975%_
                             _%$%hd380641380978%_
                             _%$%tl380642380980%_
                             _%$%e380643380983%_
                             _%$%hd380644380986%_
                             _%$%tl380645380988%_))
                        (_%__match386290386291%_
                         _%$%e380640380975%_
                         _%$%hd380641380978%_
                         _%$%tl380642380980%_
                         _%$%e380643380983%_
                         _%$%hd380644380986%_
                         _%$%tl380645380988%_
                         _%$%e380646380991%_
                         _%$%hd380647380994%_
                         _%$%tl380648380996%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx386185386186%_))
                (let ((_%$%e380628381022%_
                       (let () (##fast-call gx#stx-e _%__stx386185386186%_))))
                  (let ((_%$%tl380630381027%_ (##cdr _%$%e380628381022%_))
                        (_%$%hd380629381025%_ (##car _%$%e380628381022%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl380630381027%_))
                        (let ((_%$%e380631381030%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl380630381027%_))))
                          (let ((_%$%tl380633381035%_
                                 (##cdr _%$%e380631381030%_))
                                (_%$%hd380632381033%_
                                 (##car _%$%e380631381030%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd380632381033%_))
                                (let ((_%$%e380634381038%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd380632381033%_))))
                                  (let ((_%$%tl380636381043%_
                                         (##cdr _%$%e380634381038%_))
                                        (_%$%hd380635381041%_
                                         (##car _%$%e380634381038%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd380635381041%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@abort
                                               _%$%hd380635381041%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl380636381043%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl380633381035%_))
                                                    (let ((_%$%e380637381046%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl380633381035%_))))
                                                      (let ((_%$%tl380639381051%_
                                                             (##cdr _%$%e380637381046%_))
                                                            (_%$%hd380638381049%_
                                                             (##car _%$%e380637381046%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl380639381051%_))
                                                            (_%__kont386187386188%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%g380626380704%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g380626380704%_)))
                                                (_%__match386358386359%_
                                                 _%$%e380628381022%_
                                                 _%$%hd380629381025%_
                                                 _%$%tl380630381027%_
                                                 _%$%e380631381030%_
                                                 _%$%hd380632381033%_
                                                 _%$%tl380633381035%_))
                                            (_%__match386248386249%_
                                             _%$%e380628381022%_
                                             _%$%hd380629381025%_
                                             _%$%tl380630381027%_
                                             _%$%e380631381030%_
                                             _%$%hd380632381033%_
                                             _%$%tl380633381035%_
                                             _%$%e380634381038%_
                                             _%$%hd380635381041%_
                                             _%$%tl380636381043%_))
                                        (_%__match386358386359%_
                                         _%$%e380628381022%_
                                         _%$%hd380629381025%_
                                         _%$%tl380630381027%_
                                         _%$%e380631381030%_
                                         _%$%hd380632381033%_
                                         _%$%tl380633381035%_))))
                                (_%__match386358386359%_
                                 _%$%e380628381022%_
                                 _%$%hd380629381025%_
                                 _%$%tl380630381027%_
                                 _%$%e380631381030%_
                                 _%$%hd380632381033%_
                                 _%$%tl380633381035%_))))
                        (let () (declare (not safe)) (_%$%g380626380704%_)))))
                (let () (declare (not safe)) (_%$%g380626380704%_))))))))
  (define gxc#transfer-proof-annotation%
    (lambda (_%self380578%_ _%expr380579%_)
      (let ((_%self380588%_ _%self380578%_))
        (gxc#__transfer-proof-annotation% _%self380588%_ _%expr380579%_))))
  (define gxc#__opaque-expression-facts
    (lambda (_%expr380518%_ _%facts380519%_ _%context380520%_)
      (let ((_%context380529%_ _%context380520%_))
        (let ((__tmp387656
               (let* ((_%context380541%_ _%context380529%_)
                      (_%facts380544%_ _%facts380519%_)
                      (_%context380548%_ _%context380541%_))
                 (gxc#__before-opaque-operation
                  _%context380548%_
                  _%facts380544%_)))
              (__tmp387655
               (let ()
                 (##fast-call unchecked-slot-ref _%context380529%_ 'effects)))
              (__tmp387654
               (lambda (_%$%g380555380557%_)
                 (let* ((_%stx380560%_ _%expr380518%_)
                        (_%policy380563%_ _%$%g380555380557%_)
                        (_%policy380570%_
                         (let ((_%val380567%_ _%policy380563%_))
                           (if (##structure-direct-instance-of?
                                _%val380567%_
                                'gxc#proof-effect::t)
                               _%val380567%_
                               (begin
                                 (let ()
                                   (declare (not safe))
                                   (raise-contract-violation-error
                                    '"contract violation"
                                    'context:
                                    'gerbil/compiler/optimize-proof
                                    'contract:
                                    '(proof-effect? val)
                                    'value:
                                    _%val380567%_))
                                 '#!void)))))
                   (##fast-call
                    gxc#__apply-mentions-effect__%
                    '#f
                    _%policy380570%_
                    _%stx380560%_)))))
          (##fast-call
           gxc#invalidate-proof-facts
           __tmp387656
           __tmp387655
           __tmp387654)))))
  (define gxc#opaque-expression-facts
    (lambda (_%expr380495%_ _%facts380496%_ _%context380497%_)
      (let ((_%context380506%_ _%context380497%_))
        (gxc#__opaque-expression-facts
         _%expr380495%_
         _%facts380496%_
         _%context380506%_))))
  (define gxc#__transfer-field-store
    (lambda (_%self380389%_
             _%expr380390%_
             _%op380391%_
             _%store380392%_
             _%receiver380393%_
             _%value380394%_)
      (let* ((_%self380403%_ _%self380389%_)
             (_%$%store380414380421%_ _%store380392%_)
             (_%$%E380416380424%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"No clause matching"
                         _%$%store380414380421%_
                         '([field . klass])))
                '#!void))
             (_%$%K380417380483%_
              (lambda (_%klass380427%_ _%field380428%_)
                (let* ((_%facts380430%_
                        (##unchecked-structure-ref _%self380403%_ '1 '#f '#f))
                       (_%target380432%_
                        (let ()
                          (##fast-call
                           gxc#proof-alias
                           _%receiver380393%_
                           _%facts380430%_)))
                       (_%term380434%_
                        (let ()
                          (##fast-call gxc#proof-operand _%value380394%_)))
                       (_%out380480%_
                        (if _%term380434%_
                            (let ((__tmp387662
                                   (cons _%field380428%_
                                         (cons _%target380432%_
                                               (cons (let ()
                                                       (##fast-call
                                                        gxc#proof-alias
                                                        _%term380434%_
                                                        _%facts380430%_))
                                                     '()))))
                                  (__tmp387657
                                   (let ((__tmp387661
                                          (gxc#forget-store-facts
                                           _%facts380430%_
                                           (cons _%field380428%_ '())))
                                         (__tmp387659
                                          (let ((__tmp387660
                                                 (##unchecked-structure-ref
                                                  _%self380403%_
                                                  '2
                                                  '#f
                                                  '#f)))
                                            (##fast-call
                                             unchecked-slot-ref
                                             __tmp387660
                                             'effects)))
                                         (__tmp387658
                                          (lambda (_%$%g380435380437%_)
                                            (let* ((_%policy380440%_
                                                    _%$%g380435380437%_)
                                                   (_%name380443%_
                                                    _%op380391%_)
                                                   (_%policy380447%_
                                                    _%policy380440%_))
                                              (##fast-call
                                               gxc#__procedure-has-effect?
                                               _%policy380447%_
                                               _%name380443%_)))))
                                     (##fast-call
                                      gxc#invalidate-proof-facts
                                      __tmp387661
                                      __tmp387659
                                      __tmp387658))))
                              (##fast-call
                               gxc#observe
                               __tmp387662
                               _%expr380390%_
                               __tmp387657))
                            (let* ((_%expr380462%_ _%expr380390%_)
                                   (_%facts380465%_ _%facts380430%_)
                                   (_%context380468%_
                                    (##unchecked-structure-ref
                                     _%self380403%_
                                     '2
                                     '#f
                                     '#f))
                                   (_%context380472%_ _%context380468%_))
                              (gxc#__opaque-expression-facts
                               _%expr380462%_
                               _%facts380465%_
                               _%context380472%_)))))
                  (if _%klass380427%_
                      (let ((__tmp387663
                             (cons 'nominal-type
                                   (cons _%target380432%_
                                         (cons _%klass380427%_ '())))))
                        (##fast-call
                         gxc#observe
                         __tmp387663
                         _%expr380390%_
                         _%out380480%_))
                      _%out380480%_)))))
        (if (pair? _%$%store380414380421%_)
            (let ((_%$%hd380418380486%_ (##car _%$%store380414380421%_))
                  (_%$%tl380419380488%_ (##cdr _%$%store380414380421%_)))
              (let* ((_%field380491%_ _%$%hd380418380486%_)
                     (_%klass380493%_ _%$%tl380419380488%_))
                (declare (not safe))
                (_%$%K380417380483%_ _%klass380493%_ _%field380491%_)))
            (let () (declare (not safe)) (_%$%E380416380424%_))))))
  (define gxc#transfer-field-store
    (lambda (_%self380363%_
             _%expr380364%_
             _%op380365%_
             _%store380366%_
             _%receiver380367%_
             _%value380368%_)
      (let ((_%self380377%_ _%self380363%_))
        (gxc#__transfer-field-store
         _%self380377%_
         _%expr380364%_
         _%op380365%_
         _%store380366%_
         _%receiver380367%_
         _%value380368%_))))
  (define gxc#__transfer-proof-call%
    (lambda (_%self380033%_ _%expr380034%_)
      (let ((_%self380043%_ _%self380033%_))
        (letrec* ((_%context380055%_
                   (##unchecked-structure-ref _%self380043%_ '2 '#f '#f)))
          (let* ((_%__stx386369386370%_ _%expr380034%_)
                 (_%$%g380060380089%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx386369386370%_)))))
            (let ((_%__kont386371386372%_
                   (lambda (_%$%g380062380155%_ _%$%g380063380156%_)
                     (let ((_%op380184%_
                            (let ()
                              (##fast-call
                               gxc#proof-operator
                               _%$%g380063380156%_)))
                           (_%args380185%_
                            (let ((__tmp387664
                                   (lambda (_%$%g380176380179%_
                                            _%$%g380177380181%_)
                                     (cons _%$%g380176380179%_
                                           _%$%g380177380181%_))))
                              (##fast-call
                               foldr__0
                               __tmp387664
                               '()
                               _%$%g380062380155%_))))
                       (if _%op380184%_
                           (let ((_%$e380274%_
                                  (let ((_%$%store380187380222%_
                                         (let* ((_%h380196%_
                                                 (##unchecked-structure-ref
                                                  (let ((__obj387513
                                                         _%context380055%_))
                                                    (if (##structure-direct-instance-of?
                                                         __obj387513
                                                         'gxc#::proof-context::t)
                                                        (##unchecked-structure-ref
                                                         __obj387513
                                                         '8
                                                         '#f
                                                         '#f)
                                                        (##fast-call
                                                         unchecked-slot-ref
                                                         __obj387513
                                                         'indexed)))
                                                  '6
                                                  '#f
                                                  '#f))
                                                (_%key380199%_ _%op380184%_)
                                                (_%key380220%_
                                                 (let ((_%owner380212%_
                                                        _%h380196%_)
                                                       (_%candidate380214%_
                                                        _%key380199%_))
                                                   _%candidate380214%_)))
                                           (##fast-call
                                            __hash-get
                                            _%h380196%_
                                            _%key380220%_))))
                                    (if _%$%store380187380222%_
                                        (let* ((_%store380225%_
                                                _%$%store380187380222%_)
                                               (_%$%_380227380229%_
                                                (##fx= (length _%args380185%_)
                                                       '2)))
                                          (if _%$%_380227380229%_
                                              (let* ((_%_380231%_
                                                      _%$%_380227380229%_)
                                                     (_%$%receiver380232380234%_
                                                      (let ((__tmp387665
                                                             (car _%args380185%_)))
                                                        (##fast-call
                                                         gxc#proof-operand
                                                         __tmp387665))))
                                                (if _%$%receiver380232380234%_
                                                    (let* ((_%receiver380236%_
                                                            _%$%receiver380232380234%_)
                                                           (_%self380239%_
                                                            _%self380043%_)
                                                           (_%expr380242%_
                                                            _%expr380034%_)
                                                           (_%op380245%_
                                                            _%op380184%_)
                                                           (_%store380248%_
                                                            _%store380225%_)
                                                           (_%receiver380251%_
                                                            _%receiver380236%_)
                                                           (_%value380254%_
                                                            (cadr _%args380185%_))
                                                           (_%self380258%_
                                                            _%self380239%_))
                                                      (gxc#__transfer-field-store
                                                       _%self380258%_
                                                       _%expr380242%_
                                                       _%op380245%_
                                                       _%store380248%_
                                                       _%receiver380251%_
                                                       _%value380254%_))
                                                    '#f))
                                              '#f))
                                        '#f))))
                             (if _%$e380274%_
                                 _%$e380274%_
                                 (let ((_%$e380330%_
                                        (if (let* ((_%h380283%_
                                                    (##unchecked-structure-ref
                                                     (let ((__obj387514
                                                            _%context380055%_))
                                                       (if (##structure-direct-instance-of?
                                                            __obj387514
                                                            'gxc#::proof-context::t)
                                                           (##unchecked-structure-ref
                                                            __obj387514
                                                            '8
                                                            '#f
                                                            '#f)
                                                           (##fast-call
                                                            unchecked-slot-ref
                                                            __obj387514
                                                            'indexed)))
                                                     '1
                                                     '#f
                                                     '#f))
                                                   (_%key380286%_ _%op380184%_)
                                                   (_%key380307%_
                                                    (let ((_%owner380299%_
                                                           _%h380283%_)
                                                          (_%candidate380301%_
                                                           _%key380286%_))
                                                      _%candidate380301%_)))
                                              (##fast-call
                                               __hash-get
                                               _%h380283%_
                                               _%key380307%_))
                                            (let ((_%$%call380308380310%_
                                                   (let ((__tmp387666
                                                          (##unchecked-structure-ref
                                                           _%self380043%_
                                                           '1
                                                           '#f
                                                           '#f)))
                                                     (##fast-call
                                                      gxc#proof-call__%
                                                      _%expr380034%_
                                                      __tmp387666))))
                                              (if _%$%call380308380310%_
                                                  (let* ((_%call380312%_
                                                          _%$%call380308380310%_)
                                                         (_%rules380314%_
                                                          (let ((__obj387515
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%context380055%_))
                    (if (##structure-direct-instance-of?
                         __obj387515
                         'gxc#::proof-context::t)
                        (##unchecked-structure-ref __obj387515 '4 '#f '#f)
                        (##fast-call unchecked-slot-ref __obj387515 'rules))))
                 (_%goal380317%_ (cons 'public-call _%call380312%_))
                 (_%rules380321%_ _%rules380314%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     gxc#__inference-obligations
                                                     _%rules380321%_
                                                     _%goal380317%_))
                                                  '#f))
                                            '#f)))
                                   (if _%$e380330%_
                                       (let ((_%checks380333%_ _%$e380330%_))
                                         (let ((__tmp387671
                                                (lambda (_%goal380335%_
                                                         _%out380336%_)
                                                  (let ()
                                                    (##fast-call
                                                     gxc#observe
                                                     _%goal380335%_
                                                     _%expr380034%_
                                                     _%out380336%_))))
                                               (__tmp387667
                                                (let ((__tmp387670
                                                       (##unchecked-structure-ref
                                                        _%self380043%_
                                                        '1
                                                        '#f
                                                        '#f))
                                                      (__tmp387669
                                                       (let ((__obj387516
                                                              _%context380055%_))
                                                         (if (##structure-direct-instance-of?
                                                              __obj387516
                                                              'gxc#::proof-context::t)
                                                             (##unchecked-structure-ref
                                                              __obj387516
                                                              '6
                                                              '#f
                                                              '#f)
                                                             (##fast-call
                                                              unchecked-slot-ref
                                                              __obj387516
                                                              'effects))))
                                                      (__tmp387668
                                                       (lambda (_%$%g380337380339%_)
                                                         (let* ((_%policy380342%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g380337380339%_)
                        (_%name380345%_ _%op380184%_)
                        (_%policy380349%_ _%policy380342%_))
                   (##fast-call
                    gxc#__procedure-has-effect?
                    _%policy380349%_
                    _%name380345%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (##fast-call
                                                   gxc#invalidate-proof-facts
                                                   __tmp387670
                                                   __tmp387669
                                                   __tmp387668))))
                                           (##fast-call
                                            foldl__0
                                            __tmp387671
                                            __tmp387667
                                            _%checks380333%_)))
                                       '#!void))))
                           '#!void))))
                  (_%__kont386375386376%_ (lambda () '#!void)))
              (let ((_%__match386414386415%_
                     (lambda (_%$%e380064380101%_
                              _%$%hd380065380104%_
                              _%$%tl380066380106%_
                              _%$%e380067380109%_
                              _%$%hd380068380112%_
                              _%$%tl380069380114%_
                              _%$%e380070380117%_
                              _%$%hd380071380120%_
                              _%$%tl380072380122%_
                              _%$%e380073380125%_
                              _%$%hd380074380128%_
                              _%$%tl380075380130%_
                              _%__splice386373386374%_
                              _%$%target380076380133%_
                              _%$%tl380078380135%_)
                       (letrec ((_%$%loop380079380138%_
                                 (lambda (_%$%hd380077380141%_
                                          _%$%arg380083380143%_)
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd380077380141%_))
                                       (let ((_%$%e380080380145%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd380077380141%_))))
                                         (let ((_%$%lp-tl380082380150%_
                                                (##cdr _%$%e380080380145%_))
                                               (_%$%lp-hd380081380148%_
                                                (##car _%$%e380080380145%_)))
                                           (let ((__tmp387672
                                                  (cons _%$%lp-hd380081380148%_
                                                        _%$%arg380083380143%_)))
                                             (declare (not safe))
                                             (_%$%loop380079380138%_
                                              _%$%lp-tl380082380150%_
                                              __tmp387672))))
                                       (let ((_%$%arg380084380153%_
                                              (reverse _%$%arg380083380143%_)))
                                         (_%__kont386371386372%_
                                          _%$%arg380084380153%_
                                          _%$%hd380074380128%_))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop380079380138%_
                            _%$%target380076380133%_
                            '()))))))
                (if (let () (##fast-call gx#stx-pair? _%__stx386369386370%_))
                    (let ((_%$%e380064380101%_
                           (let ()
                             (##fast-call gx#stx-e _%__stx386369386370%_))))
                      (let ((_%$%tl380066380106%_ (##cdr _%$%e380064380101%_))
                            (_%$%hd380065380104%_ (##car _%$%e380064380101%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl380066380106%_))
                            (let ((_%$%e380067380109%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl380066380106%_))))
                              (let ((_%$%tl380069380114%_
                                     (##cdr _%$%e380067380109%_))
                                    (_%$%hd380068380112%_
                                     (##car _%$%e380067380109%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd380068380112%_))
                                    (let ((_%$%e380070380117%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd380068380112%_))))
                                      (let ((_%$%tl380072380122%_
                                             (##cdr _%$%e380070380117%_))
                                            (_%$%hd380071380120%_
                                             (##car _%$%e380070380117%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd380071380120%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#ref
                                                   _%$%hd380071380120%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl380072380122%_))
                                                    (let ((_%$%e380073380125%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl380072380122%_))))
                                                      (let ((_%$%tl380075380130%_
                                                             (##cdr _%$%e380073380125%_))
                                                            (_%$%hd380074380128%_
                                                             (##car _%$%e380073380125%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl380075380130%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair/null? _%$%tl380069380114%_))
                        (let ((_%__splice386373386374%_
                               (let ()
                                 (##fast-call
                                  gx#syntax-split-splice->vector
                                  _%$%tl380069380114%_
                                  '0))))
                          (let ((_%$%tl380078380135%_
                                 (##vector-ref _%__splice386373386374%_ '1))
                                (_%$%target380076380133%_
                                 (##vector-ref _%__splice386373386374%_ '0)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl380078380135%_))
                                (_%__match386414386415%_
                                 _%$%e380064380101%_
                                 _%$%hd380065380104%_
                                 _%$%tl380066380106%_
                                 _%$%e380067380109%_
                                 _%$%hd380068380112%_
                                 _%$%tl380069380114%_
                                 _%$%e380070380117%_
                                 _%$%hd380071380120%_
                                 _%$%tl380072380122%_
                                 _%$%e380073380125%_
                                 _%$%hd380074380128%_
                                 _%$%tl380075380130%_
                                 _%__splice386373386374%_
                                 _%$%target380076380133%_
                                 _%$%tl380078380135%_)
                                (_%__kont386375386376%_))))
                        (_%__kont386375386376%_))
                    (_%__kont386375386376%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont386375386376%_))
                                                (_%__kont386375386376%_))
                                            (_%__kont386375386376%_))))
                                    (_%__kont386375386376%_))))
                            (_%__kont386375386376%_))))
                    (_%__kont386375386376%_)))))))))
  (define gxc#transfer-proof-call%
    (lambda (_%self380011%_ _%expr380012%_)
      (let ((_%self380021%_ _%self380011%_))
        (gxc#__transfer-proof-call% _%self380021%_ _%expr380012%_))))
  (define gxc#__transfer-proofs
    (lambda (_%expr379962%_ _%facts379963%_ _%context379964%_)
      (let* ((_%context379973%_ _%context379964%_)
             (_%out379985%_
              (gxc#apply-proof-transfer__%
               '#f
               _%facts379963%_
               _%context379973%_
               _%expr379962%_)))
        (if (eq? _%out379985%_ '#!void)
            (if (##structure-instance-of?
                 (let ()
                   (##fast-call
                    gxc#apply-basic-expression-type
                    _%expr379962%_))
                 'gxc#!abort::t)
                '#f
                (let* ((_%expr379990%_ _%expr379962%_)
                       (_%facts379993%_ _%facts379963%_)
                       (_%context379996%_ _%context379973%_)
                       (_%context380000%_ _%context379996%_))
                  (gxc#__opaque-expression-facts
                   _%expr379990%_
                   _%facts379993%_
                   _%context380000%_)))
            _%out379985%_))))
  (define gxc#transfer-proofs
    (lambda (_%expr379939%_ _%facts379940%_ _%context379941%_)
      (let ((_%context379950%_ _%context379941%_))
        (gxc#__transfer-proofs
         _%expr379939%_
         _%facts379940%_
         _%context379950%_))))
  (define gxc#__observe-predicate
    (lambda (_%self379908%_
             _%pred379909%_
             _%name379910%_
             _%source379911%_
             _%facts379912%_)
      (let ((_%self379921%_ _%self379908%_))
        (let ((__tmp387676
               (lambda (_%call379933%_ _%f379934%_)
                 (let ((__tmp387677 (cons 'true _%call379933%_)))
                   (##fast-call
                    gxc#observe
                    __tmp387677
                    _%source379911%_
                    _%f379934%_))))
              (__tmp387673
               (let ((_%$e379936%_
                      (let ((__tmp387675
                             (let ()
                               (##fast-call
                                unchecked-slot-ref
                                _%self379921%_
                                'predicates)))
                            (__tmp387674
                             (cons _%pred379909%_ (cons _%name379910%_ '()))))
                        (declare (not safe))
                        (__tmp387675 __tmp387674))))
                 (if _%$e379936%_ _%$e379936%_ '()))))
          (##fast-call foldl__0 __tmp387676 _%facts379912%_ __tmp387673)))))
  (define gxc#observe-predicate
    (lambda (_%self379883%_
             _%pred379884%_
             _%name379885%_
             _%source379886%_
             _%facts379887%_)
      (let ((_%self379896%_ _%self379883%_))
        (gxc#__observe-predicate
         _%self379896%_
         _%pred379884%_
         _%name379885%_
         _%source379886%_
         _%facts379887%_))))
  (define gxc#__observe-call-result
    (lambda (_%self379603%_ _%name379604%_ _%rhs379605%_ _%facts379606%_)
      (let* ((_%self379615%_ _%self379603%_)
             (_%__stx386417386418%_ _%rhs379605%_)
             (_%$%g379628379657%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx386417386418%_)))))
        (let ((_%__kont386419386420%_
               (lambda (_%$%g379630379723%_ _%$%g379631379724%_)
                 (let ((_%$e379785%_
                        (if (pair? (let ((__tmp387678
                                          (lambda (_%$%g379745379748%_
                                                   _%$%g379746379750%_)
                                            (cons _%$%g379745379748%_
                                                  _%$%g379746379750%_))))
                                     (##fast-call
                                      foldr__0
                                      __tmp387678
                                      '()
                                      _%$%g379630379723%_)))
                            (let* ((_%h379759%_
                                    (##unchecked-structure-ref
                                     (let ()
                                       (##fast-call
                                        unchecked-slot-ref
                                        _%self379615%_
                                        'indexed))
                                     '3
                                     '#f
                                     '#f))
                                   (_%key379762%_
                                    (let ()
                                      (##fast-call
                                       gxc#proof-operator
                                       _%$%g379631379724%_)))
                                   (_%key379783%_
                                    (let ((_%owner379775%_ _%h379759%_)
                                          (_%candidate379777%_ _%key379762%_))
                                      _%candidate379777%_)))
                              (##fast-call
                               __hash-get
                               _%h379759%_
                               _%key379783%_))
                            '#f)))
                   (if _%$e379785%_
                       (let* ((_%kind379788%_ _%$e379785%_)
                              (_%out379790%_
                               (let ((__tmp387681
                                      (cons _%kind379788%_
                                            (cons _%name379604%_ '())))
                                     (__tmp387679
                                      (let ((__tmp387680
                                             (cons 'mutable
                                                   (cons _%name379604%_ '()))))
                                        (##fast-call
                                         gxc#observe
                                         __tmp387680
                                         _%rhs379605%_
                                         _%facts379606%_))))
                                 (##fast-call
                                  gxc#observe
                                  __tmp387681
                                  _%rhs379605%_
                                  __tmp387679)))
                              (_%$e379799%_
                               (let ((__tmp387682
                                      (car (let ((__tmp387683
                                                  (lambda (_%$%g379791379794%_
                                                           _%$%g379792379796%_)
                                                    (cons _%$%g379791379794%_
                                                          _%$%g379792379796%_))))
                                             (##fast-call
                                              foldr__0
                                              __tmp387683
                                              '()
                                              _%$%g379630379723%_)))))
                                 (##fast-call gxc#proof-operand __tmp387682))))
                         (if _%$e379799%_
                             (let* ((_%n379802%_ _%$e379799%_)
                                    (__tmp387684
                                     (cons 'extent
                                           (cons _%name379604%_
                                                 (cons (let ()
                                                         (##fast-call
                                                          gxc#proof-alias
                                                          _%n379802%_
                                                          _%facts379606%_))
                                                       '())))))
                               (##fast-call
                                gxc#observe
                                __tmp387684
                                _%rhs379605%_
                                _%out379790%_))
                             _%out379790%_))
                       (let ((_%$e379837%_
                              (let* ((_%h379811%_
                                      (##unchecked-structure-ref
                                       (let ()
                                         (##fast-call
                                          unchecked-slot-ref
                                          _%self379615%_
                                          'indexed))
                                       '9
                                       '#f
                                       '#f))
                                     (_%key379814%_
                                      (let ()
                                        (##fast-call
                                         gxc#proof-operator
                                         _%$%g379631379724%_)))
                                     (_%key379835%_
                                      (let ((_%owner379827%_ _%h379811%_)
                                            (_%candidate379829%_
                                             _%key379814%_))
                                        _%candidate379829%_)))
                                (##fast-call
                                 __hash-get
                                 _%h379811%_
                                 _%key379835%_))))
                         (if _%$e379837%_
                             (let ((_%relation379841%_ _%$e379837%_))
                               (let _%loop379844%_ ((_%args379846%_
                                                     (let ((__tmp387694
                                                            (lambda (_%$%g379871379874%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g379872379876%_)
                      (cons _%$%g379871379874%_ _%$%g379872379876%_))))
               (##fast-call foldr__0 __tmp387694 '() _%$%g379630379723%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%pos379847%_ '0)
                                                    (_%terms379848%_ '())
                                                    (_%facts379849%_
                                                     _%facts379606%_))
                                 (if (null? _%args379846%_)
                                     (let ((__tmp387685
                                            (cons _%relation379841%_
                                                  (cons _%name379604%_
                                                        (reverse _%terms379848%_)))))
                                       (##fast-call
                                        gxc#observe
                                        __tmp387685
                                        _%rhs379605%_
                                        _%facts379849%_))
                                     (let* ((_%arg379851%_
                                             (car _%args379846%_))
                                            (_%term379861%_
                                             (let ((_%$e379853%_
                                                    (let ()
                                                      (##fast-call
                                                       gxc#proof-operand
                                                       _%arg379851%_))))
                                               (if _%$e379853%_
                                                   (let ()
                                                     (##fast-call
                                                      gxc#proof-alias
                                                      _%$e379853%_
                                                      _%facts379849%_))
                                                   (cons 'argument
                                                         (cons _%name379604%_
                                                               (cons _%pos379847%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (_%preds379863%_
                                             (let ((__tmp387686
                                                    (let ()
                                                      (##fast-call
                                                       unchecked-slot-ref
                                                       _%self379615%_
                                                       'nominal-predicates))))
                                               (declare (not safe))
                                               (__tmp387686 _%arg379851%_))))
                                       (let ((__tmp387693 (cdr _%args379846%_))
                                             (__tmp387692 (+ _%pos379847%_ '1))
                                             (__tmp387691
                                              (cons _%term379861%_
                                                    _%terms379848%_))
                                             (__tmp387687
                                              (let ((__tmp387689
                                                     (lambda (_%p379866%_
                                                              _%out379867%_)
                                                       (let ((__tmp387690
                                                              (cons 'true
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%p379866%_ (cons _%term379861%_ '())))))
                 (##fast-call
                  gxc#observe
                  __tmp387690
                  _%arg379851%_
                  _%out379867%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (__tmp387688
                                                     (let ((_%$e379869%_
                                                            _%preds379863%_))
                                                       (if _%$e379869%_
                                                           _%$e379869%_
                                                           '()))))
                                                (##fast-call
                                                 foldl__0
                                                 __tmp387689
                                                 _%facts379849%_
                                                 __tmp387688))))
                                         (declare (not safe))
                                         (_%loop379844%_
                                          __tmp387693
                                          __tmp387692
                                          __tmp387691
                                          __tmp387687))))))
                             _%facts379606%_))))))
              (_%__kont386423386424%_ (lambda () _%facts379606%_)))
          (let ((_%__match386466386467%_
                 (lambda (_%$%e379632379669%_
                          _%$%hd379633379672%_
                          _%$%tl379634379674%_
                          _%$%e379635379677%_
                          _%$%hd379636379680%_
                          _%$%tl379637379682%_
                          _%$%e379638379685%_
                          _%$%hd379639379688%_
                          _%$%tl379640379690%_
                          _%$%e379641379693%_
                          _%$%hd379642379696%_
                          _%$%tl379643379698%_
                          _%__splice386421386422%_
                          _%$%target379644379701%_
                          _%$%tl379646379703%_)
                   (letrec ((_%$%loop379647379706%_
                             (lambda (_%$%hd379645379709%_
                                      _%$%arg379651379711%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd379645379709%_))
                                   (let ((_%$%e379648379713%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd379645379709%_))))
                                     (let ((_%$%lp-tl379650379718%_
                                            (##cdr _%$%e379648379713%_))
                                           (_%$%lp-hd379649379716%_
                                            (##car _%$%e379648379713%_)))
                                       (let ((__tmp387695
                                              (cons _%$%lp-hd379649379716%_
                                                    _%$%arg379651379711%_)))
                                         (declare (not safe))
                                         (_%$%loop379647379706%_
                                          _%$%lp-tl379650379718%_
                                          __tmp387695))))
                                   (let ((_%$%arg379652379721%_
                                          (reverse _%$%arg379651379711%_)))
                                     (_%__kont386419386420%_
                                      _%$%arg379652379721%_
                                      _%$%hd379642379696%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop379647379706%_
                        _%$%target379644379701%_
                        '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx386417386418%_))
                (let ((_%$%e379632379669%_
                       (let () (##fast-call gx#stx-e _%__stx386417386418%_))))
                  (let ((_%$%tl379634379674%_ (##cdr _%$%e379632379669%_))
                        (_%$%hd379633379672%_ (##car _%$%e379632379669%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd379633379672%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#call
                               _%$%hd379633379672%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl379634379674%_))
                                (let ((_%$%e379635379677%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl379634379674%_))))
                                  (let ((_%$%tl379637379682%_
                                         (##cdr _%$%e379635379677%_))
                                        (_%$%hd379636379680%_
                                         (##car _%$%e379635379677%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd379636379680%_))
                                        (let ((_%$%e379638379685%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd379636379680%_))))
                                          (let ((_%$%tl379640379690%_
                                                 (##cdr _%$%e379638379685%_))
                                                (_%$%hd379639379688%_
                                                 (##car _%$%e379638379685%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#identifier?
                                                   _%$%hd379639379688%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-eq?
                                                       '%#ref
                                                       _%$%hd379639379688%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl379640379690%_))
                                                        (let ((_%$%e379641379693%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl379640379690%_))))
                  (let ((_%$%tl379643379698%_ (##cdr _%$%e379641379693%_))
                        (_%$%hd379642379696%_ (##car _%$%e379641379693%_)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl379643379698%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-pair/null?
                               _%$%tl379637379682%_))
                            (let ((_%__splice386421386422%_
                                   (let ()
                                     (##fast-call
                                      gx#syntax-split-splice->vector
                                      _%$%tl379637379682%_
                                      '0))))
                              (let ((_%$%tl379646379703%_
                                     (##vector-ref
                                      _%__splice386421386422%_
                                      '1))
                                    (_%$%target379644379701%_
                                     (##vector-ref
                                      _%__splice386421386422%_
                                      '0)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl379646379703%_))
                                    (_%__match386466386467%_
                                     _%$%e379632379669%_
                                     _%$%hd379633379672%_
                                     _%$%tl379634379674%_
                                     _%$%e379635379677%_
                                     _%$%hd379636379680%_
                                     _%$%tl379637379682%_
                                     _%$%e379638379685%_
                                     _%$%hd379639379688%_
                                     _%$%tl379640379690%_
                                     _%$%e379641379693%_
                                     _%$%hd379642379696%_
                                     _%$%tl379643379698%_
                                     _%__splice386421386422%_
                                     _%$%target379644379701%_
                                     _%$%tl379646379703%_)
                                    (_%__kont386423386424%_))))
                            (_%__kont386423386424%_))
                        (_%__kont386423386424%_))))
                (_%__kont386423386424%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont386423386424%_))
                                                (_%__kont386423386424%_))))
                                        (_%__kont386423386424%_))))
                                (_%__kont386423386424%_))
                            (_%__kont386423386424%_))
                        (_%__kont386423386424%_))))
                (_%__kont386423386424%_)))))))
  (define gxc#observe-call-result
    (lambda (_%self379579%_ _%name379580%_ _%rhs379581%_ _%facts379582%_)
      (let ((_%self379591%_ _%self379579%_))
        (gxc#__observe-call-result
         _%self379591%_
         _%name379580%_
         _%rhs379581%_
         _%facts379582%_))))
  (define gxc#::template-shape::t
    (let ((__tmp387697 (list gxc#::false::t))
          (__tmp387696 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::template-shape::t
       '::template-shape
       __tmp387697
       '(facts)
       __tmp387696
       '#f)))
  (define gxc#::template-shape?
    (let () (##fast-call __make-class-predicate gxc#::template-shape::t)))
  (define gxc#make-::template-shape
    (lambda _%$args379576%_
      (##apply make-instance gxc#::template-shape::t _%$args379576%_)))
  (define gxc#::template-shape-facts
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::template-shape::t 'facts)))
  (define gxc#::template-shape-facts-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::template-shape::t 'facts)))
  (define gxc#&::template-shape-facts
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::template-shape::t
       'facts)))
  (define gxc#&::template-shape-facts-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::template-shape::t
       'facts)))
  (define gxc#::template-shape-bind-methods!
    (let ((__tmp387698
           (lambda ()
             (force gxc#::false-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::template-shape::t
                '%#ref
                gxc#template-shape-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::template-shape::t
                '%#begin-annotation
                gxc#template-shape-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::template-shape::t
                '%#call
                gxc#template-shape-call%))
             (let () (##fast-call __seal-class! gxc#::template-shape::t)))))
      (##fast-call make-atomic-promise __tmp387698)))
  (define gxc#apply-template-shape__%
    (lambda (_%@@keywords379548%_ _%$%facts379545379549%_ _%stx379550%_)
      (let ((_%facts379553%_
             (if (eq? _%$%facts379545379549%_ absent-value)
                 (let ()
                   (declare (not safe))
                   (error '"Missing required keyword argument" 'facts:))
                 _%$%facts379545379549%_)))
        (force gxc#::template-shape-bind-methods!)
        (let* ((_%self379555%_
                (let ((__obj387518 (##structure gxc#::template-shape::t '#f)))
                  (##unchecked-structure-set!
                   __obj387518
                   _%facts379553%_
                   '1
                   '#f
                   '#f)
                  __obj387518))
               (__tmp387699
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self379555%_
                     _%stx379550%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp387699
           gxc#current-compile-method
           _%self379555%_)))))
  (define gxc#apply-template-shape__@
    (letrec ((_g387701_
              (lambda (_g387702_
                       #!optional
                       (_g387704_ '#!missing-argument)
                       #!rest
                       _g387703_)
                (if (##vector? _g387702_)
                    (let _g387705_ ((_g387707_ _g387704_) (_g387708_ #f))
                      (cond ((##not (##pair? _g387707_))
                             (##apply gxc#apply-template-shape__%
                                      #f
                                      absent-value
                                      _g387704_))
                            ((##keyword? (##car _g387707_))
                             (let _g387706_ ((_g387707_ _g387707_)
                                             (_g387700_ absent-value))
                               (if (##pair? _g387707_)
                                   (let ((_g387709_ (##car _g387707_))
                                         (_g387710_ (##cdr _g387707_)))
                                     (cond ((##not (##pair? _g387710_))
                                            (##apply keyword-dispatch
                                                     _g387702_
                                                     _g387701_
                                                     _g387704_))
                                           ((and (##eq? _g387709_ 'facts:)
                                                 (##eq? _g387700_
                                                        absent-value))
                                            (_g387706_
                                             (##cdr _g387710_)
                                             (##car _g387710_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g387702_
                                                     _g387701_
                                                     _g387704_))))
                                   (if _g387708_
                                       (begin
                                         (##set-cdr! _g387708_ '())
                                         (##apply gxc#apply-template-shape__%
                                                  #f
                                                  _g387700_
                                                  _g387704_))
                                       (gxc#apply-template-shape__%
                                        #f
                                        _g387700_)))))
                            ((or (##eq? (##car _g387707_) '#!key)
                                 (##eq? (##car _g387707_) '#!rest))
                             (##apply keyword-dispatch
                                      _g387702_
                                      _g387701_
                                      _g387704_))
                            (else (_g387705_ (##cdr _g387707_) _g387707_))))
                    (##apply gxc#apply-template-shape__%
                             _g387702_
                             (symbolic-table-ref
                              _g387702_
                              'facts:
                              absent-value)
                             (if (##eq? _g387704_ '#!missing-argument)
                                 _g387703_
                                 (##cons _g387704_ _g387703_)))))))
      _g387701_))
  (define gxc#apply-template-shape
    (lambda _%$%args379546379572%_
      (gxc#apply-template-shape__@ '#(facts:) _%$%args379546379572%_)))
  (define gxc#__template-shape-ref%
    (lambda (_%self379420%_ _%stx379421%_)
      (let* ((_%self379430%_ _%self379420%_)
             (_%$%g379442379455%_
              (lambda (_%$%g379443379452%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g379443379452%_))))
             (_%$%g379441379541%_
              (lambda (_%$%g379443379458%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g379443379458%_))
                    (let ((_%$%e379445379460%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g379443379458%_))))
                      (let ((_%$%hd379446379463%_ (##car _%$%e379445379460%_))
                            (_%$%tl379447379465%_ (##cdr _%$%e379445379460%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl379447379465%_))
                            (let ((_%$%e379448379468%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl379447379465%_))))
                              (let ((_%$%hd379449379471%_
                                     (##car _%$%e379448379468%_))
                                    (_%$%tl379450379473%_
                                     (##cdr _%$%e379448379468%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl379450379473%_))
                                    (let ((_%$%name379487379489%_
                                           (let ()
                                             (##fast-call
                                              gxc#proof-reference
                                              _%$%hd379449379471%_))))
                                      (if _%$%name379487379489%_
                                          (let* ((_%name379491%_
                                                  _%$%name379487379489%_)
                                                 (_%$%source379492379494%_
                                                  (let ((__tmp387711
                                                         (##unchecked-structure-ref
                                                          _%self379430%_
                                                          '1
                                                          '#f
                                                          '#f)))
                                                    (##fast-call
                                                     gxc#proof-alias
                                                     _%name379491%_
                                                     __tmp387711))))
                                            (if _%$%source379492379494%_
                                                (let ((_%source379496%_
                                                       _%$%source379492379494%_))
                                                  (let ((__tmp387713
                                                         (lambda (_%p379499%_)
                                                           (let* ((_%$%g379500379510%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##direct-structure-ref
                            _%p379499%_
                            '1
                            gxc#inference-proof::t
                            '#f))
                          (_%$%else379502379518%_ (lambda () '#f))
                          (_%$%K379504379524%_
                           (lambda (_%shape379521%_ _%id379522%_)
                             (if (eq? _%id379522%_ _%source379496%_)
                                 _%shape379521%_
                                 '#f))))
                     (if (pair? _%$%g379500379510%_)
                         (let ((_%$%hd379505379527%_
                                (##car _%$%g379500379510%_))
                               (_%$%tl379506379529%_
                                (##cdr _%$%g379500379510%_)))
                           (if (##eq? _%$%hd379505379527%_ 'template-shape)
                               (if (pair? _%$%tl379506379529%_)
                                   (let ((_%$%hd379507379532%_
                                          (##car _%$%tl379506379529%_))
                                         (_%$%tl379508379534%_
                                          (##cdr _%$%tl379506379529%_)))
                                     (let* ((_%id379537%_ _%$%hd379507379532%_)
                                            (_%shape379539%_
                                             _%$%tl379508379534%_))
                                       (declare (not safe))
                                       (_%$%K379504379524%_
                                        _%shape379539%_
                                        _%id379537%_)))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%else379502379518%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%else379502379518%_))))
                         (let ()
                           (declare (not safe))
                           (_%$%else379502379518%_))))))
                (__tmp387712
                 (##unchecked-structure-ref _%self379430%_ '1 '#f '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     ormap__0
                                                     __tmp387713
                                                     __tmp387712)))
                                                '#f))
                                          '#f))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g379442379455%_
                                       _%$%g379443379458%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g379442379455%_ _%$%g379443379458%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g379442379455%_ _%$%g379443379458%_))))))
        (declare (not safe))
        (_%$%g379441379541%_ _%stx379421%_))))
  (define gxc#template-shape-ref%
    (lambda (_%self379398%_ _%stx379399%_)
      (let ((_%self379408%_ _%self379398%_))
        (gxc#__template-shape-ref% _%self379408%_ _%stx379399%_))))
  (define gxc#__template-shape-annotation%
    (lambda (_%self379182%_ _%stx379183%_)
      (let* ((_%self379192%_ _%self379182%_)
             (_%__stx386469386470%_ _%stx379183%_)
             (_%$%g379205379249%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx386469386470%_)))))
        (let ((_%__kont386471386472%_
               (lambda (_%$%g379207379361%_
                        _%$%g379208379362%_
                        _%$%g379209379363%_
                        _%$%g379210379364%_)
                 (let ((_%$%name379389379391%_
                        (let ()
                          (##fast-call
                           gxc#proof-reference
                           _%$%g379210379364%_))))
                   (if _%$%name379389379391%_
                       (let ((_%name379393%_ _%$%name379389379391%_))
                         (cons (let ((__tmp387714
                                      (##unchecked-structure-ref
                                       _%self379192%_
                                       '1
                                       '#f
                                       '#f)))
                                 (##fast-call
                                  gxc#proof-alias
                                  _%name379393%_
                                  __tmp387714))
                               (cons (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%g379209379363%_))
                                     (cons (let ((__tmp387715
                                                  (cons (let ()
                                                          (##fast-call
                                                           gx#datum->syntax__0
                                                           '#f
                                                           '@type))
                                                        (cons _%$%g379207379361%_
                                                              '()))))
                                             (##fast-call
                                              gxc#basic-expression-type-annotation-typedecl
                                              _%stx379183%_
                                              __tmp387715))
                                           '()))))
                       '#f))))
              (_%__kont386473386474%_
               (lambda (_%$%g379235379278%_)
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self379192%_
                    _%$%g379235379278%_)))))
          (let ((_%__match386542386543%_
                 (lambda (_%$%e379236379254%_
                          _%$%hd379237379257%_
                          _%$%tl379238379259%_
                          _%$%e379239379262%_
                          _%$%hd379240379265%_
                          _%$%tl379241379267%_)
                   (if (let () (##fast-call gx#stx-pair? _%$%tl379241379267%_))
                       (let ((_%$%e379242379270%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl379241379267%_))))
                         (let ((_%$%tl379244379275%_
                                (##cdr _%$%e379242379270%_))
                               (_%$%hd379243379273%_
                                (##car _%$%e379242379270%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl379244379275%_))
                               (_%__kont386473386474%_ _%$%hd379243379273%_)
                               (let ()
                                 (declare (not safe))
                                 (_%$%g379205379249%_)))))
                       (let () (declare (not safe)) (_%$%g379205379249%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx386469386470%_))
                (let ((_%$%e379211379297%_
                       (let () (##fast-call gx#stx-e _%__stx386469386470%_))))
                  (let ((_%$%tl379213379302%_ (##cdr _%$%e379211379297%_))
                        (_%$%hd379212379300%_ (##car _%$%e379211379297%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl379213379302%_))
                        (let ((_%$%e379214379305%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl379213379302%_))))
                          (let ((_%$%tl379216379310%_
                                 (##cdr _%$%e379214379305%_))
                                (_%$%hd379215379308%_
                                 (##car _%$%e379214379305%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd379215379308%_))
                                (let ((_%$%e379217379313%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd379215379308%_))))
                                  (let ((_%$%tl379219379318%_
                                         (##cdr _%$%e379217379313%_))
                                        (_%$%hd379218379316%_
                                         (##car _%$%e379217379313%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd379218379316%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@template-result
                                               _%$%hd379218379316%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl379219379318%_))
                                                (let ((_%$%e379220379321%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl379219379318%_))))
                                                  (let ((_%$%tl379222379326%_
                                                         (##cdr _%$%e379220379321%_))
                                                        (_%$%hd379221379324%_
                                                         (##car _%$%e379220379321%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl379222379326%_))
                                                        (let ((_%$%e379223379329%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl379222379326%_))))
                  (let ((_%$%tl379225379334%_ (##cdr _%$%e379223379329%_))
                        (_%$%hd379224379332%_ (##car _%$%e379223379329%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl379225379334%_))
                        (let ((_%$%e379226379337%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl379225379334%_))))
                          (let ((_%$%tl379228379342%_
                                 (##cdr _%$%e379226379337%_))
                                (_%$%hd379227379340%_
                                 (##car _%$%e379226379337%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl379228379342%_))
                                (let ((_%$%e379229379345%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl379228379342%_))))
                                  (let ((_%$%tl379231379350%_
                                         (##cdr _%$%e379229379345%_))
                                        (_%$%hd379230379348%_
                                         (##car _%$%e379229379345%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl379231379350%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl379216379310%_))
                                            (let ((_%$%e379232379353%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl379216379310%_))))
                                              (let ((_%$%tl379234379358%_
                                                     (##cdr _%$%e379232379353%_))
                                                    (_%$%hd379233379356%_
                                                     (##car _%$%e379232379353%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl379234379358%_))
                                                    (_%__kont386471386472%_
                                                     _%$%hd379230379348%_
                                                     _%$%hd379227379340%_
                                                     _%$%hd379224379332%_
                                                     _%$%hd379221379324%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g379205379249%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g379205379249%_)))
                                        (_%__match386542386543%_
                                         _%$%e379211379297%_
                                         _%$%hd379212379300%_
                                         _%$%tl379213379302%_
                                         _%$%e379214379305%_
                                         _%$%hd379215379308%_
                                         _%$%tl379216379310%_))))
                                (_%__match386542386543%_
                                 _%$%e379211379297%_
                                 _%$%hd379212379300%_
                                 _%$%tl379213379302%_
                                 _%$%e379214379305%_
                                 _%$%hd379215379308%_
                                 _%$%tl379216379310%_))))
                        (_%__match386542386543%_
                         _%$%e379211379297%_
                         _%$%hd379212379300%_
                         _%$%tl379213379302%_
                         _%$%e379214379305%_
                         _%$%hd379215379308%_
                         _%$%tl379216379310%_))))
                (_%__match386542386543%_
                 _%$%e379211379297%_
                 _%$%hd379212379300%_
                 _%$%tl379213379302%_
                 _%$%e379214379305%_
                 _%$%hd379215379308%_
                 _%$%tl379216379310%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match386542386543%_
                                                 _%$%e379211379297%_
                                                 _%$%hd379212379300%_
                                                 _%$%tl379213379302%_
                                                 _%$%e379214379305%_
                                                 _%$%hd379215379308%_
                                                 _%$%tl379216379310%_))
                                            (_%__match386542386543%_
                                             _%$%e379211379297%_
                                             _%$%hd379212379300%_
                                             _%$%tl379213379302%_
                                             _%$%e379214379305%_
                                             _%$%hd379215379308%_
                                             _%$%tl379216379310%_))
                                        (_%__match386542386543%_
                                         _%$%e379211379297%_
                                         _%$%hd379212379300%_
                                         _%$%tl379213379302%_
                                         _%$%e379214379305%_
                                         _%$%hd379215379308%_
                                         _%$%tl379216379310%_))))
                                (_%__match386542386543%_
                                 _%$%e379211379297%_
                                 _%$%hd379212379300%_
                                 _%$%tl379213379302%_
                                 _%$%e379214379305%_
                                 _%$%hd379215379308%_
                                 _%$%tl379216379310%_))))
                        (let () (declare (not safe)) (_%$%g379205379249%_)))))
                (let () (declare (not safe)) (_%$%g379205379249%_))))))))
  (define gxc#template-shape-annotation%
    (lambda (_%self379160%_ _%stx379161%_)
      (let ((_%self379170%_ _%self379160%_))
        (gxc#__template-shape-annotation% _%self379170%_ _%stx379161%_))))
  (define gxc#template-shape-call%
    (lambda (_%self378920%_ _%stx378921%_)
      (let* ((_%__stx386579386580%_ _%stx378921%_)
             (_%$%g378924378944%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx386579386580%_)))))
        (let ((_%__kont386581386582%_
               (lambda (_%$%g378926378988%_ _%$%g378927378989%_)
                 (let* ((_%name379007%_
                         (let ()
                           (##fast-call
                            gxc#proof-operator
                            _%$%g378927378989%_)))
                        (_%projection379009%_
                         (let ()
                           (##fast-call
                            gxc#product-declaration
                            'product-projection
                            _%name379007%_))))
                   (if (or _%projection379009%_
                           (let ()
                             (##fast-call
                              gxc#product-declaration
                              'product-builder
                              _%name379007%_)))
                       (let* ((_%args379015%_ _%$%g378926378988%_)
                              (_%shapes379021%_
                               (map (lambda (_%$%g379016379018%_)
                                      (let ()
                                        (##fast-call
                                         gxc#compile-e__1
                                         _%self378920%_
                                         _%$%g379016379018%_)))
                                    _%args379015%_))
                              (_%source379023%_
                               (let ()
                                 (##fast-call
                                  find
                                  identity
                                  _%shapes379021%_))))
                         (letrec ((_%same-source?379026%_
                                   (lambda (_%shape379152%_)
                                     (let ((_%$e379154%_
                                            (not _%shape379152%_)))
                                       (if _%$e379154%_
                                           _%$e379154%_
                                           (if (eq? (car _%shape379152%_)
                                                    (car _%source379023%_))
                                               (eq? (cadr _%shape379152%_)
                                                    (cadr _%source379023%_))
                                               '#f))))))
                           (if _%source379023%_
                               (if (let ()
                                     (##fast-call
                                      andmap__0
                                      _%same-source?379026%_
                                      _%shapes379021%_))
                                   (let ((_%types379077%_
                                          (map (lambda (_%arg379028%_
                                                        _%shape379029%_)
                                                 (cons _%arg379028%_
                                                       (if _%shape379029%_
                                                           (caddr _%shape379029%_)
                                                           (let* ((_%__stx386553386554%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%arg379028%_)
                          (_%$%g379032379044%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx386553386554%_)))))
                     (let ((_%__kont386555386556%_
                            (lambda ()
                              (let ()
                                (##fast-call
                                 gxc#apply-basic-expression-type
                                 _%arg379028%_))))
                           (_%__kont386557386558%_ (lambda () '#f)))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%__stx386553386554%_))
                           (let ((_%$%e379034379056%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%__stx386553386554%_))))
                             (let ((_%$%tl379036379061%_
                                    (##cdr _%$%e379034379056%_))
                                   (_%$%hd379035379059%_
                                    (##car _%$%e379034379056%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#identifier?
                                      _%$%hd379035379059%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-eq?
                                          '%#quote
                                          _%$%hd379035379059%_))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%tl379036379061%_))
                                           (let ((_%$%e379037379064%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%tl379036379061%_))))
                                             (let ((_%$%tl379039379069%_
                                                    (##cdr _%$%e379037379064%_))
                                                   (_%$%hd379038379067%_
                                                    (##car _%$%e379037379064%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-null?
                                                      _%$%tl379039379069%_))
                                                   (_%__kont386555386556%_)
                                                   (_%__kont386557386558%_))))
                                           (_%__kont386557386558%_))
                                       (_%__kont386557386558%_))
                                   (_%__kont386557386558%_))))
                           (_%__kont386557386558%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               _%args379015%_
                                               _%shapes379021%_)))
                                     (letrec ((_%operand379079%_
                                               (lambda (_%arg379150%_)
                                                 (let ()
                                                   (##fast-call
                                                    agetq__0
                                                    _%arg379150%_
                                                    _%types379077%_)))))
                                       (let ((_%$%type379080379146%_
                                              (let ((_%$e379082%_
                                                     (let ()
                                                       (##fast-call
                                                        gxc#fresh-product-type__%
                                                        _%$%g378927378989%_
                                                        _%args379015%_
                                                        _%operand379079%_))))
                                                (if _%$e379082%_
                                                    _%$e379082%_
                                                    (let ((_%$%_379084379086%_
                                                           _%projection379009%_))
                                                      (if _%$%_379084379086%_
                                                          (let* ((_%_379088%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%_379084379086%_)
                         (_%$%_379089379091%_
                          (##fx= (length _%args379015%_) '1)))
                    (if _%$%_379089379091%_
                        (let* ((_%_379093%_ _%$%_379089379091%_)
                               (_%$%from379094379096%_
                                (let ((__tmp387716 (car _%args379015%_)))
                                  (declare (not safe))
                                  (_%operand379079%_ __tmp387716))))
                          (if _%$%from379094379096%_
                              (let* ((_%from379098%_ _%$%from379094379096%_)
                                     (_%$%product379099379104%_
                                      (let ((_%$e379101%_
                                             (let ()
                                               (##fast-call
                                                gxc#nonempty-spine-type
                                                _%stx378921%_
                                                _%from379098%_))))
                                        (if _%$e379101%_
                                            _%$e379101%_
                                            _%from379098%_))))
                                (if _%$%product379099379104%_
                                    (let* ((_%product379106%_
                                            _%$%product379099379104%_)
                                           (_%$%_379107379109%_
                                            (##structure-instance-of?
                                             _%product379106%_
                                             'gxc#!application::t)))
                                      (if _%$%_379107379109%_
                                          (let* ((_%_379132%_
                                                  _%$%_379107379109%_)
                                                 (_%$%builder379134379136%_
                                                  (let ((__tmp387717
                                                         (car _%projection379009%_)))
                                                    (##fast-call
                                                     gxc#product-declaration
                                                     'product-builder
                                                     __tmp387717))))
                                            (if _%$%builder379134379136%_
                                                (let* ((_%builder379138%_
                                                        _%$%builder379134379136%_)
                                                       (_%$%_379139379141%_
                                                        (eq? (car _%builder379138%_)
                                                             (##structure-ref
                                                              _%product379106%_
                                                              '2
                                                              gxc#!application::t
                                                              '#f))))
                                                  (if _%$%_379139379141%_
                                                      (let ((_%_379143%_
                                                             _%$%_379139379141%_))
                                                        (list-ref
                                                         (##structure-ref
                                                          _%product379106%_
                                                          '4
                                                          gxc#!application::t
                                                          '#f)
                                                         (caddr _%projection379009%_)))
                                                      '#f))
                                                '#f))
                                          '#f))
                                    '#f))
                              '#f))
                        '#f))
                  '#f))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (if _%$%type379080379146%_
                                             (let ((_%type379148%_
                                                    _%$%type379080379146%_))
                                               (cons (car _%source379023%_)
                                                     (cons (cadr _%source379023%_)
                                                           (cons _%type379148%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             '#f))))
                                   '#f)
                               '#f)))
                       '#f))))
              (_%__kont386583386584%_ (lambda () '#f)))
          (if (let () (##fast-call gx#stx-pair? _%__stx386579386580%_))
              (let ((_%$%e378928378956%_
                     (let () (##fast-call gx#stx-e _%__stx386579386580%_))))
                (let ((_%$%tl378930378961%_ (##cdr _%$%e378928378956%_))
                      (_%$%hd378929378959%_ (##car _%$%e378928378956%_)))
                  (if (let () (##fast-call gx#stx-pair? _%$%tl378930378961%_))
                      (let ((_%$%e378931378964%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl378930378961%_))))
                        (let ((_%$%tl378933378969%_
                               (##cdr _%$%e378931378964%_))
                              (_%$%hd378932378967%_
                               (##car _%$%e378931378964%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%hd378932378967%_))
                              (let ((_%$%e378934378972%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%hd378932378967%_))))
                                (let ((_%$%tl378936378977%_
                                       (##cdr _%$%e378934378972%_))
                                      (_%$%hd378935378975%_
                                       (##car _%$%e378934378972%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd378935378975%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#ref
                                             _%$%hd378935378975%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl378936378977%_))
                                              (let ((_%$%e378937378980%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl378936378977%_))))
                                                (let ((_%$%tl378939378985%_
                                                       (##cdr _%$%e378937378980%_))
                                                      (_%$%hd378938378983%_
                                                       (##car _%$%e378937378980%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl378939378985%_))
                                                      (_%__kont386581386582%_
                                                       _%$%tl378933378969%_
                                                       _%$%hd378938378983%_)
                                                      (_%__kont386583386584%_))))
                                              (_%__kont386583386584%_))
                                          (_%__kont386583386584%_))
                                      (_%__kont386583386584%_))))
                              (_%__kont386583386584%_))))
                      (_%__kont386583386584%_))))
              (_%__kont386583386584%_))))))
  (define gxc#structural-value-matches?
    (lambda (_%expr378880%_ _%actual378881%_ _%target378882%_)
      (if (eq? (##structure-ref _%target378882%_ '1 gxc#!type::t '#f) 't)
          '#t
          (if (let ()
                (##fast-call
                 gxc#!invariant-argument=?
                 _%actual378881%_
                 _%target378882%_))
              '#t
              (if (##structure-instance-of? _%actual378881%_ 'gxc#!union::t)
                  (let ((__tmp387719
                         (lambda (_%$%g378886378888%_)
                           (gxc#structural-value-matches?
                            _%expr378880%_
                            _%$%g378886378888%_
                            _%target378882%_)))
                        (__tmp387718
                         (##unchecked-structure-ref
                          _%actual378881%_
                          '2
                          '#f
                          '#f)))
                    (##fast-call andmap__0 __tmp387719 __tmp387718))
                  (if (##structure-instance-of?
                       _%target378882%_
                       'gxc#!nullable::t)
                      (let ((_%$e378892%_
                             (if (##structure-instance-of?
                                  _%actual378881%_
                                  'gxc#!class::t)
                                 (eq? (##unchecked-structure-ref
                                       _%actual378881%_
                                       '1
                                       '#f
                                       '#f)
                                      'false)
                                 '#f)))
                        (if _%$e378892%_
                            _%$e378892%_
                            (gxc#structural-value-matches?
                             _%expr378880%_
                             _%actual378881%_
                             (##unchecked-structure-ref
                              _%target378882%_
                              '2
                              '#f
                              '#f))))
                      (if (##structure-instance-of?
                           _%target378882%_
                           'gxc#!application::t)
                          (let* ((_%family378896%_
                                  (##unchecked-structure-ref
                                   _%target378882%_
                                   '2
                                   '#f
                                   '#f))
                                 (_%$e378898%_
                                  (let ()
                                    (##fast-call
                                     gxc#!application-view
                                     _%actual378881%_
                                     _%family378896%_))))
                            (if _%$e378898%_
                                (let ((_%view378901%_ _%$e378898%_))
                                  (let ((__tmp387722
                                         (lambda (_%$%g378902378905%_
                                                  _%$%g378903378907%_)
                                           (gxc#structural-value-matches?
                                            _%expr378880%_
                                            _%$%g378902378905%_
                                            _%$%g378903378907%_)))
                                        (__tmp387721
                                         (##unchecked-structure-ref
                                          _%view378901%_
                                          '4
                                          '#f
                                          '#f))
                                        (__tmp387720
                                         (##unchecked-structure-ref
                                          _%target378882%_
                                          '4
                                          '#f
                                          '#f)))
                                    (##fast-call
                                     andmap__1
                                     __tmp387722
                                     __tmp387721
                                     __tmp387720)))
                                (let ((_%$e378910%_
                                       (let ()
                                         (##fast-call
                                          gxc#structural-rule
                                          _%family378896%_
                                          'spine-shape))))
                                  (if _%$e378910%_
                                      (let* ((_%shape378913%_ _%$e378910%_)
                                             (_%$e378915%_
                                              (if (##structure-instance-of?
                                                   _%actual378881%_
                                                   'gxc#!class::t)
                                                  (let ((__tmp387723
                                                         (let ((__tmp387724
                                                                (caddr _%shape378913%_)))
                                                           (##fast-call
                                                            gxc#optimizer-resolve-class
                                                            _%expr378880%_
                                                            __tmp387724))))
                                                    (##fast-call
                                                     gxc#!type-subtype?
                                                     _%actual378881%_
                                                     __tmp387723))
                                                  '#f)))
                                        (if _%$e378915%_
                                            _%$e378915%_
                                            (if (##structure-instance-of?
                                                 _%actual378881%_
                                                 'gxc#!application::t)
                                                (if (eq? (##unchecked-structure-ref
                                                          _%actual378881%_
                                                          '2
                                                          '#f
                                                          '#f)
                                                         (car _%shape378913%_))
                                                    (gxc#structural-value-matches?
                                                     _%expr378880%_
                                                     _%actual378881%_
                                                     (let ()
                                                       (##fast-call
                                                        gxc#nonempty-spine-type
                                                        _%expr378880%_
                                                        _%target378882%_)))
                                                    '#f)
                                                '#f)))
                                      '#f))))
                          '#f)))))))
  (define gxc#__bind-rhs
    (lambda (_%self377816%_ _%id377817%_ _%rhs377818%_ _%facts377819%_)
      (let ((_%self377828%_ _%self377816%_))
        (letrec ((_%bind-length377840%_
                  (lambda (_%family378875%_
                           _%container378876%_
                           _%result378877%_
                           _%facts378878%_)
                    (let ((__tmp387727
                           (cons 'extent
                                 (cons _%container378876%_
                                       (cons _%result378877%_ '()))))
                          (__tmp387725
                           (let ((__tmp387726
                                  (cons (##direct-structure-ref
                                         _%family378875%_
                                         '2
                                         gxc#indexed-family::t
                                         '#f)
                                        (cons _%container378876%_ '()))))
                             (##fast-call
                              gxc#observe
                              __tmp387726
                              _%rhs377818%_
                              _%facts378878%_))))
                      (##fast-call
                       gxc#observe
                       __tmp387727
                       _%rhs377818%_
                       __tmp387725)))))
          (if (let () (##fast-call gxc#mutable-binding? _%id377817%_))
              _%facts377819%_
              (let ((_%name377842%_
                     (let ()
                       (##fast-call gxc#identifier-symbol _%id377817%_))))
                (let _%loop377844%_ ((_%expr377846%_ _%rhs377818%_))
                  (let* ((_%__stx386617386618%_ _%expr377846%_)
                         (_%$%g377851377905%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx386617386618%_)))))
                    (let ((_%__kont386619386620%_
                           (lambda (_%$%g377853378165%_
                                    _%$%g377854378166%_
                                    _%$%g377855378167%_)
                             (let ((_%$%owner378189378191%_
                                    (let ()
                                      (##fast-call
                                       gxc#proof-reference
                                       _%$%g377855378167%_))))
                               (if _%$%owner378189378191%_
                                   (let ((_%owner378193%_
                                          _%$%owner378189378191%_))
                                     (set! _%facts377819%_
                                           (let ((__tmp387728
                                                  (cons 'template-input
                                                        (cons (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gxc#proof-alias
                         _%owner378193%_
                         _%facts377819%_))
                      (cons (let () (##fast-call gx#stx-e _%$%g377854378166%_))
                            (cons (let ()
                                    (##fast-call gx#stx-e _%$%g377853378165%_))
                                  (cons _%name377842%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (##fast-call
                                              gxc#observe
                                              __tmp387728
                                              _%rhs377818%_
                                              _%facts377819%_))))
                                   '#f))))
                          (_%__kont386621386622%_
                           (lambda (_%$%g377877378091%_)
                             (let ()
                               (declare (not safe))
                               (_%loop377844%_ _%$%g377877378091%_))))
                          (_%__kont386623386624%_
                           (lambda (_%$%g377887377949%_ _%$%g377888377950%_)
                             (let ((_%$%op377971377973%_
                                    (let ()
                                      (##fast-call
                                       gxc#proof-reference
                                       _%$%g377887377949%_))))
                               (if _%$%op377971377973%_
                                   (let* ((_%op377975%_ _%$%op377971377973%_)
                                          (_%source377977%_
                                           (let ()
                                             (##fast-call
                                              gxc#proof-alias
                                              _%op377975%_
                                              _%facts377819%_))))
                                     (for-each
                                      (lambda (_%p377979%_)
                                        (let* ((_%$%g377980378000%_
                                                (##direct-structure-ref
                                                 _%p377979%_
                                                 '1
                                                 gxc#inference-proof::t
                                                 '#f))
                                               (_%$%else377982378008%_
                                                (lambda () '#!void))
                                               (_%$%K377984378016%_
                                                (lambda (_%id378011%_
                                                         _%index378012%_
                                                         _%family378013%_
                                                         _%owner378014%_)
                                                  (if (eq? _%id378011%_
                                                           _%source377977%_)
                                                      (set! _%facts377819%_
                                                            (let ((__tmp387729
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons 'template-input
                                 (cons _%owner378014%_
                                       (cons _%family378013%_
                                             (cons _%index378012%_
                                                   (cons _%name377842%_
                                                         '())))))))
                      (##fast-call
                       gxc#observe
                       __tmp387729
                       _%rhs377818%_
                       _%facts377819%_)))
              '#!void))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (if (pair? _%$%g377980378000%_)
                                              (let ((_%$%hd377985378019%_
                                                     (##car _%$%g377980378000%_))
                                                    (_%$%tl377986378021%_
                                                     (##cdr _%$%g377980378000%_)))
                                                (if (##eq? _%$%hd377985378019%_
                                                           'template-input)
                                                    (if (pair? _%$%tl377986378021%_)
                                                        (let ((_%$%hd377987378024%_
                                                               (##car _%$%tl377986378021%_))
                                                              (_%$%tl377988378026%_
                                                               (##cdr _%$%tl377986378021%_)))
                                                          (let ((_%owner378029%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd377987378024%_))
                    (if (pair? _%$%tl377988378026%_)
                        (let ((_%$%hd377989378031%_
                               (##car _%$%tl377988378026%_))
                              (_%$%tl377990378033%_
                               (##cdr _%$%tl377988378026%_)))
                          (let ((_%family378036%_ _%$%hd377989378031%_))
                            (if (pair? _%$%tl377990378033%_)
                                (let ((_%$%hd377991378038%_
                                       (##car _%$%tl377990378033%_))
                                      (_%$%tl377992378040%_
                                       (##cdr _%$%tl377990378033%_)))
                                  (if (pair? _%$%hd377991378038%_)
                                      (let ((_%$%hd377995378043%_
                                             (##car _%$%hd377991378038%_))
                                            (_%$%tl377996378045%_
                                             (##cdr _%$%hd377991378038%_)))
                                        (if (##eq? _%$%hd377995378043%_
                                                   'result:)
                                            (if (pair? _%$%tl377996378045%_)
                                                (let ((_%$%hd377997378048%_
                                                       (##car _%$%tl377996378045%_))
                                                      (_%$%tl377998378050%_
                                                       (##cdr _%$%tl377996378045%_)))
                                                  (let ((_%index378053%_
                                                         _%$%hd377997378048%_))
                                                    (if (null? _%$%tl377998378050%_)
                                                        (if (pair? _%$%tl377992378040%_)
                                                            (let ((_%$%hd377993378055%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##car _%$%tl377992378040%_))
                          (_%$%tl377994378057%_ (##cdr _%$%tl377992378040%_)))
                      (let ((_%id378060%_ _%$%hd377993378055%_))
                        (if (null? _%$%tl377994378057%_)
                            (let ()
                              (declare (not safe))
                              (_%$%K377984378016%_
                               _%id378060%_
                               _%index378053%_
                               _%family378036%_
                               _%owner378029%_))
                            '#!void)))
                    '#!void)
                '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '#!void)
                                            '#!void))
                                      '#!void))
                                '#!void)))
                        '#!void)))
                '#!void)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#!void))
                                              '#!void)))
                                      _%facts377819%_))
                                   '#f))))
                          (_%__kont386625386626%_ (lambda () '#!void)))
                      (let* ((_%__match386732386733%_
                              (lambda (_%$%e377889377917%_
                                       _%$%hd377890377920%_
                                       _%$%tl377891377922%_
                                       _%$%e377892377925%_
                                       _%$%hd377893377928%_
                                       _%$%tl377894377930%_
                                       _%$%e377895377933%_
                                       _%$%hd377896377936%_
                                       _%$%tl377897377938%_
                                       _%$%e377898377941%_
                                       _%$%hd377899377944%_
                                       _%$%tl377900377946%_)
                                (let ((_%$%g377887377949%_
                                       _%$%hd377899377944%_)
                                      (_%$%g377888377950%_
                                       _%$%hd377890377920%_))
                                  (if (and (pair? _%facts377819%_)
                                           (memq (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%g377888377950%_))
                                                 '(%#call %#call-unchecked)))
                                      (_%__kont386623386624%_
                                       _%$%g377887377949%_
                                       _%$%g377888377950%_)
                                      (_%__kont386625386626%_)))))
                             (_%__match386714386715%_
                              (lambda (_%$%e377889377917%_
                                       _%$%hd377890377920%_
                                       _%$%tl377891377922%_
                                       _%$%e377892377925%_
                                       _%$%hd377893377928%_
                                       _%$%tl377894377930%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd377893377928%_))
                                    (let ((_%$%e377895377933%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd377893377928%_))))
                                      (let ((_%$%tl377897377938%_
                                             (##cdr _%$%e377895377933%_))
                                            (_%$%hd377896377936%_
                                             (##car _%$%e377895377933%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd377896377936%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#ref
                                                   _%$%hd377896377936%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl377897377938%_))
                                                    (let ((_%$%e377898377941%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl377897377938%_))))
                                                      (let ((_%$%tl377900377946%_
                                                             (##cdr _%$%e377898377941%_))
                                                            (_%$%hd377899377944%_
                                                             (##car _%$%e377898377941%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl377900377946%_))
                                                            (_%__match386732386733%_
                                                             _%$%e377889377917%_
                                                             _%$%hd377890377920%_
                                                             _%$%tl377891377922%_
                                                             _%$%e377892377925%_
                                                             _%$%hd377893377928%_
                                                             _%$%tl377894377930%_
                                                             _%$%e377895377933%_
                                                             _%$%hd377896377936%_
                                                             _%$%tl377897377938%_
                                                             _%$%e377898377941%_
                                                             _%$%hd377899377944%_
                                                             _%$%tl377900377946%_)
                                                            (_%__kont386625386626%_))))
                                                    (_%__kont386625386626%_))
                                                (_%__kont386625386626%_))
                                            (_%__kont386625386626%_))))
                                    (_%__kont386625386626%_))))
                             (_%__match386708386709%_
                              (lambda (_%$%e377889377917%_
                                       _%$%hd377890377920%_
                                       _%$%tl377891377922%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl377891377922%_))
                                    (let ((_%$%e377892377925%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl377891377922%_))))
                                      (let ((_%$%tl377894377930%_
                                             (##cdr _%$%e377892377925%_))
                                            (_%$%hd377893377928%_
                                             (##car _%$%e377892377925%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd377893377928%_))
                                            (let ((_%$%e377895377933%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd377893377928%_))))
                                              (let ((_%$%tl377897377938%_
                                                     (##cdr _%$%e377895377933%_))
                                                    (_%$%hd377896377936%_
                                                     (##car _%$%e377895377933%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd377896377936%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '%#ref
                                                           _%$%hd377896377936%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl377897377938%_))
                                                            (let ((_%$%e377898377941%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl377897377938%_))))
                      (let ((_%$%tl377900377946%_ (##cdr _%$%e377898377941%_))
                            (_%$%hd377899377944%_ (##car _%$%e377898377941%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl377900377946%_))
                            (_%__match386732386733%_
                             _%$%e377889377917%_
                             _%$%hd377890377920%_
                             _%$%tl377891377922%_
                             _%$%e377892377925%_
                             _%$%hd377893377928%_
                             _%$%tl377894377930%_
                             _%$%e377895377933%_
                             _%$%hd377896377936%_
                             _%$%tl377897377938%_
                             _%$%e377898377941%_
                             _%$%hd377899377944%_
                             _%$%tl377900377946%_)
                            (_%__kont386625386626%_))))
                    (_%__kont386625386626%_))
                (_%__kont386625386626%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont386625386626%_))))
                                            (_%__kont386625386626%_))))
                                    (_%__kont386625386626%_))))
                             (_%__match386694386695%_
                              (lambda (_%$%e377878378067%_
                                       _%$%hd377879378070%_
                                       _%$%tl377880378072%_
                                       _%$%e377881378075%_
                                       _%$%hd377882378078%_
                                       _%$%tl377883378080%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl377883378080%_))
                                    (let ((_%$%e377884378083%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl377883378080%_))))
                                      (let ((_%$%tl377886378088%_
                                             (##cdr _%$%e377884378083%_))
                                            (_%$%hd377885378086%_
                                             (##car _%$%e377884378083%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl377886378088%_))
                                            (_%__kont386621386622%_
                                             _%$%hd377885378086%_)
                                            (_%__match386714386715%_
                                             _%$%e377878378067%_
                                             _%$%hd377879378070%_
                                             _%$%tl377880378072%_
                                             _%$%e377881378075%_
                                             _%$%hd377882378078%_
                                             _%$%tl377883378080%_))))
                                    (_%__match386714386715%_
                                     _%$%e377878378067%_
                                     _%$%hd377879378070%_
                                     _%$%tl377880378072%_
                                     _%$%e377881378075%_
                                     _%$%hd377882378078%_
                                     _%$%tl377883378080%_)))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx386617386618%_))
                            (let ((_%$%e377856378109%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx386617386618%_))))
                              (let ((_%$%tl377858378114%_
                                     (##cdr _%$%e377856378109%_))
                                    (_%$%hd377857378112%_
                                     (##car _%$%e377856378109%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd377857378112%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#begin-annotation
                                           _%$%hd377857378112%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl377858378114%_))
                                            (let ((_%$%e377859378117%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl377858378114%_))))
                                              (let ((_%$%tl377861378122%_
                                                     (##cdr _%$%e377859378117%_))
                                                    (_%$%hd377860378120%_
                                                     (##car _%$%e377859378117%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd377860378120%_))
                                                    (let ((_%$%e377862378125%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd377860378120%_))))
                                                      (let ((_%$%tl377864378130%_
                                                             (##cdr _%$%e377862378125%_))
                                                            (_%$%hd377863378128%_
                                                             (##car _%$%e377862378125%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd377863378128%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#stx-eq?
                           '@template-result
                           _%$%hd377863378128%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl377864378130%_))
                            (let ((_%$%e377865378133%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl377864378130%_))))
                              (let ((_%$%tl377867378138%_
                                     (##cdr _%$%e377865378133%_))
                                    (_%$%hd377866378136%_
                                     (##car _%$%e377865378133%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl377867378138%_))
                                    (let ((_%$%e377868378141%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl377867378138%_))))
                                      (let ((_%$%tl377870378146%_
                                             (##cdr _%$%e377868378141%_))
                                            (_%$%hd377869378144%_
                                             (##car _%$%e377868378141%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl377870378146%_))
                                            (let ((_%$%e377871378149%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl377870378146%_))))
                                              (let ((_%$%tl377873378154%_
                                                     (##cdr _%$%e377871378149%_))
                                                    (_%$%hd377872378152%_
                                                     (##car _%$%e377871378149%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl377861378122%_))
                                                    (let ((_%$%e377874378157%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl377861378122%_))))
                                                      (let ((_%$%tl377876378162%_
                                                             (##cdr _%$%e377874378157%_))
                                                            (_%$%hd377875378160%_
                                                             (##car _%$%e377874378157%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl377876378162%_))
                                                            (_%__kont386619386620%_
                                                             _%$%hd377872378152%_
                                                             _%$%hd377869378144%_
                                                             _%$%hd377866378136%_)
                                                            (_%__kont386625386626%_))))
                                                    (_%__kont386625386626%_))))
                                            (_%__match386694386695%_
                                             _%$%e377856378109%_
                                             _%$%hd377857378112%_
                                             _%$%tl377858378114%_
                                             _%$%e377859378117%_
                                             _%$%hd377860378120%_
                                             _%$%tl377861378122%_))))
                                    (_%__match386694386695%_
                                     _%$%e377856378109%_
                                     _%$%hd377857378112%_
                                     _%$%tl377858378114%_
                                     _%$%e377859378117%_
                                     _%$%hd377860378120%_
                                     _%$%tl377861378122%_))))
                            (_%__match386694386695%_
                             _%$%e377856378109%_
                             _%$%hd377857378112%_
                             _%$%tl377858378114%_
                             _%$%e377859378117%_
                             _%$%hd377860378120%_
                             _%$%tl377861378122%_))
                        (_%__match386694386695%_
                         _%$%e377856378109%_
                         _%$%hd377857378112%_
                         _%$%tl377858378114%_
                         _%$%e377859378117%_
                         _%$%hd377860378120%_
                         _%$%tl377861378122%_))
                    (_%__match386694386695%_
                     _%$%e377856378109%_
                     _%$%hd377857378112%_
                     _%$%tl377858378114%_
                     _%$%e377859378117%_
                     _%$%hd377860378120%_
                     _%$%tl377861378122%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match386694386695%_
                                                     _%$%e377856378109%_
                                                     _%$%hd377857378112%_
                                                     _%$%tl377858378114%_
                                                     _%$%e377859378117%_
                                                     _%$%hd377860378120%_
                                                     _%$%tl377861378122%_))))
                                            (_%__kont386625386626%_))
                                        (_%__match386708386709%_
                                         _%$%e377856378109%_
                                         _%$%hd377857378112%_
                                         _%$%tl377858378114%_))
                                    (_%__match386708386709%_
                                     _%$%e377856378109%_
                                     _%$%hd377857378112%_
                                     _%$%tl377858378114%_))))
                            (_%__kont386625386626%_))))))
                (let ((_%$%shape378197378199%_
                       (gxc#apply-template-shape__%
                        '#f
                        _%facts377819%_
                        _%rhs377818%_)))
                  (if _%$%shape378197378199%_
                      (let ((_%shape378201%_ _%$%shape378197378199%_))
                        (set! _%facts377819%_
                              (let ((__tmp387730
                                     (cons 'template-shape
                                           (cons _%name377842%_
                                                 _%shape378201%_))))
                                (##fast-call
                                 gxc#observe
                                 __tmp387730
                                 _%rhs377818%_
                                 _%facts377819%_))))
                      '#f))
                (let* ((_%__stx386735386736%_ _%rhs377818%_)
                       (_%$%g378204378217%_
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx386735386736%_)))))
                  (let ((_%__kont386737386738%_
                         (lambda (_%$%g378206378245%_)
                           (let ((_%n378257%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%g378206378245%_))))
                             (set! _%facts377819%_
                                   (let ((__tmp387737
                                          (cons 'integer-literal
                                                (cons _%name377842%_
                                                      (cons _%n378257%_ '()))))
                                         (__tmp387731
                                          (let ((__tmp387736
                                                 (cons 'exact-integer
                                                       (cons _%name377842%_
                                                             '())))
                                                (__tmp387732
                                                 (let ((__tmp387735
                                                        (cons 'at-most
                                                              (cons _%name377842%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%n378257%_ '()))))
               (__tmp387733
                (let ((__tmp387734
                       (cons 'at-most
                             (cons _%n378257%_ (cons _%name377842%_ '())))))
                  (##fast-call
                   gxc#observe
                   __tmp387734
                   _%rhs377818%_
                   _%facts377819%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    gxc#observe
                                                    __tmp387735
                                                    _%rhs377818%_
                                                    __tmp387733))))
                                            (##fast-call
                                             gxc#observe
                                             __tmp387736
                                             _%rhs377818%_
                                             __tmp387732))))
                                     (##fast-call
                                      gxc#observe
                                      __tmp387737
                                      _%rhs377818%_
                                      __tmp387731))))))
                        (_%__kont386739386740%_ (lambda () '#!void)))
                    (let ((_%__match386758386759%_
                           (lambda (_%$%e378207378229%_
                                    _%$%hd378208378232%_
                                    _%$%tl378209378234%_
                                    _%$%e378210378237%_
                                    _%$%hd378211378240%_
                                    _%$%tl378212378242%_)
                             (let ((_%$%g378206378245%_ _%$%hd378211378240%_))
                               (if (exact-integer?
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%g378206378245%_)))
                                   (_%__kont386737386738%_ _%$%g378206378245%_)
                                   (_%__kont386739386740%_))))))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%__stx386735386736%_))
                          (let ((_%$%e378207378229%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%__stx386735386736%_))))
                            (let ((_%$%tl378209378234%_
                                   (##cdr _%$%e378207378229%_))
                                  (_%$%hd378208378232%_
                                   (##car _%$%e378207378229%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd378208378232%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#quote
                                         _%$%hd378208378232%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl378209378234%_))
                                          (let ((_%$%e378210378237%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl378209378234%_))))
                                            (let ((_%$%tl378212378242%_
                                                   (##cdr _%$%e378210378237%_))
                                                  (_%$%hd378211378240%_
                                                   (##car _%$%e378210378237%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl378212378242%_))
                                                  (_%__match386758386759%_
                                                   _%$%e378207378229%_
                                                   _%$%hd378208378232%_
                                                   _%$%tl378209378234%_
                                                   _%$%e378210378237%_
                                                   _%$%hd378211378240%_
                                                   _%$%tl378212378242%_)
                                                  (_%__kont386739386740%_))))
                                          (_%__kont386739386740%_))
                                      (_%__kont386739386740%_))
                                  (_%__kont386739386740%_))))
                          (_%__kont386739386740%_)))))
                (for-each
                 (lambda (_%pred378262%_)
                   (set! _%facts377819%_
                         (let ((__tmp387738
                                (cons 'true
                                      (cons _%pred378262%_
                                            (cons _%name377842%_ '())))))
                           (##fast-call
                            gxc#observe
                            __tmp387738
                            _%rhs377818%_
                            _%facts377819%_))))
                 (let ((_%$e378264%_
                        (let ((__tmp387739
                               (let ()
                                 (##fast-call
                                  unchecked-slot-ref
                                  _%self377828%_
                                  'nominal-predicates))))
                          (declare (not safe))
                          (__tmp387739 _%rhs377818%_))))
                   (if _%$e378264%_ _%$e378264%_ '())))
                (let ((_%$%pred378266378282%_
                       (let* ((_%stx378268%_ _%rhs377818%_)
                              (_%results378271%_
                               (##unchecked-structure-ref
                                (let ()
                                  (##fast-call
                                   unchecked-slot-ref
                                   _%self377828%_
                                   'indexed))
                                '4
                                '#f
                                '#f))
                              (_%results378275%_ _%results378271%_))
                         (##fast-call
                          gxc#__apply-result-predicate__%
                          '#f
                          _%results378275%_
                          _%stx378268%_))))
                  (if _%$%pred378266378282%_
                      (let ((_%pred378284%_ _%$%pred378266378282%_))
                        (set! _%facts377819%_
                              (let* ((_%self378286%_ _%self377828%_)
                                     (_%pred378289%_ _%pred378284%_)
                                     (_%name378292%_ _%name377842%_)
                                     (_%source378295%_ _%rhs377818%_)
                                     (_%facts378298%_ _%facts377819%_)
                                     (_%self378302%_ _%self378286%_))
                                (gxc#__observe-predicate
                                 _%self378302%_
                                 _%pred378289%_
                                 _%name378292%_
                                 _%source378295%_
                                 _%facts378298%_))))
                      '#f))
                (set! _%facts377819%_
                      (let* ((_%self378314%_ _%self377828%_)
                             (_%name378317%_ _%name377842%_)
                             (_%rhs378320%_ _%rhs377818%_)
                             (_%facts378323%_ _%facts377819%_)
                             (_%self378327%_ _%self378314%_))
                        (gxc#__observe-call-result
                         _%self378327%_
                         _%name378317%_
                         _%rhs378320%_
                         _%facts378323%_)))
                (if (pair? _%facts377819%_)
                    (let ((_%$%source378335378337%_
                           (let ()
                             (##fast-call
                              gxc#proof-result-reference
                              _%rhs377818%_))))
                      (if _%$%source378335378337%_
                          (let ((_%source378339%_ _%$%source378335378337%_))
                            (set! _%facts377819%_
                                  (let ((__tmp387740
                                         (cons 'alias
                                               (cons _%name377842%_
                                                     (cons (let ()
                                                             (##fast-call
                                                              gxc#proof-alias
                                                              _%source378339%_
                                                              _%facts377819%_))
                                                           '())))))
                                    (##fast-call
                                     gxc#observe
                                     __tmp387740
                                     _%rhs377818%_
                                     _%facts377819%_))))
                          '#f))
                    '#!void)
                (let* ((_%__stx386761386762%_ _%rhs377818%_)
                       (_%$%g378342378363%_
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx386761386762%_)))))
                  (let ((_%__kont386763386764%_
                         (lambda ()
                           (let ((_%$%binding378416378418%_
                                  (let ()
                                    (##fast-call
                                     gxc#compile-resolve-identifier
                                     _%id377817%_))))
                             (if _%$%binding378416378418%_
                                 (let* ((_%binding378436%_
                                         _%$%binding378416378418%_)
                                        (_%$%props378438378440%_
                                         (##unchecked-structure-ref
                                          _%binding378436%_
                                          '4
                                          '#f
                                          '#f)))
                                   (if _%$%props378438378440%_
                                       (let* ((_%props378442%_
                                               _%$%props378438378440%_)
                                              (_%$%meta378443378445%_
                                               (let ()
                                                 (##fast-call
                                                  pgetq__0
                                                  'erased-type:
                                                  _%props378442%_))))
                                         (if _%$%meta378443378445%_
                                             (let* ((_%meta378447%_
                                                     _%$%meta378443378445%_)
                                                    (_%$%_378448378450%_
                                                     (not (let ()
                                                            (##fast-call
                                                             pgetq__0
                                                             'volatile:
                                                             _%props378442%_)))))
                                               (if _%$%_378448378450%_
                                                   (let* ((_%_378452%_
                                                           _%$%_378448378450%_)
                                                          (_%$%shape378453378455%_
                                                           (let ()
                                                             (##fast-call
                                                              gxc#optimizer-admit-type
                                                              _%id377817%_
                                                              _%meta378447%_))))
                                                     (if _%$%shape378453378455%_
                                                         (let ((_%shape378457%_
                                                                _%$%shape378453378455%_))
                                                           (set! _%facts377819%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ((__tmp387741
                                (cons 'product-shape
                                      (cons (let ()
                                              (##fast-call
                                               gxc#proof-alias
                                               _%name377842%_
                                               _%facts377819%_))
                                            (cons _%shape378457%_
                                                  (cons 'erased: '()))))))
                           (##fast-call
                            gxc#observe
                            __tmp387741
                            _%rhs377818%_
                            _%facts377819%_))))
                 '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#f))
                                             '#f))
                                       '#f))
                                 '#f))))
                        (_%__kont386765386766%_ (lambda () '#!void)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%__stx386761386762%_))
                        (let ((_%$%e378344378375%_
                               (let ()
                                 (##fast-call
                                  gx#stx-e
                                  _%__stx386761386762%_))))
                          (let ((_%$%tl378346378380%_
                                 (##cdr _%$%e378344378375%_))
                                (_%$%hd378345378378%_
                                 (##car _%$%e378344378375%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#identifier?
                                   _%$%hd378345378378%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#begin-annotation
                                       _%$%hd378345378378%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl378346378380%_))
                                        (let ((_%$%e378347378383%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl378346378380%_))))
                                          (let ((_%$%tl378349378388%_
                                                 (##cdr _%$%e378347378383%_))
                                                (_%$%hd378348378386%_
                                                 (##car _%$%e378347378383%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd378348378386%_))
                                                (let ((_%$%e378350378391%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd378348378386%_))))
                                                  (let ((_%$%tl378352378396%_
                                                         (##cdr _%$%e378350378391%_))
                                                        (_%$%hd378351378394%_
                                                         (##car _%$%e378350378391%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd378351378394%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '@type
                                                               _%$%hd378351378394%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl378352378396%_))
                        (let ((_%$%e378353378399%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl378352378396%_))))
                          (let ((_%$%tl378355378404%_
                                 (##cdr _%$%e378353378399%_))
                                (_%$%hd378354378402%_
                                 (##car _%$%e378353378399%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl378355378404%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl378349378388%_))
                                    (let ((_%$%e378356378407%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl378349378388%_))))
                                      (let ((_%$%tl378358378412%_
                                             (##cdr _%$%e378356378407%_))
                                            (_%$%hd378357378410%_
                                             (##car _%$%e378356378407%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl378358378412%_))
                                            (_%__kont386763386764%_)
                                            (_%__kont386765386766%_))))
                                    (_%__kont386765386766%_))
                                (_%__kont386765386766%_))))
                        (_%__kont386765386766%_))
                    (_%__kont386765386766%_))
                (_%__kont386765386766%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont386765386766%_))))
                                        (_%__kont386765386766%_))
                                    (_%__kont386765386766%_))
                                (_%__kont386765386766%_))))
                        (_%__kont386765386766%_))))
                (let ((_%$%type378462378464%_
                       (let ()
                         (##fast-call
                          gxc#optimizer-lookup-type
                          _%name377842%_))))
                  (if _%$%type378462378464%_
                      (let* ((_%type378466%_ _%$%type378462378464%_)
                             (_%$%_378467378507%_
                              (let ((_%$e378469%_
                                     (let ()
                                       (##fast-call
                                        gxc#structural-type?
                                        _%type378466%_))))
                                (if _%$e378469%_
                                    _%$e378469%_
                                    (let* ((_%__stx386811386812%_
                                            _%rhs377818%_)
                                           (_%$%g378473378482%_
                                            (lambda ()
                                              (let ()
                                                (declare (not safe))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%__stx386811386812%_)))))
                                      (let ((_%__kont386813386814%_
                                             (lambda () '#t))
                                            (_%__kont386815386816%_
                                             (lambda () '#f)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%__stx386811386812%_))
                                            (let ((_%$%e378475378494%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%__stx386811386812%_))))
                                              (let ((_%$%tl378477378499%_
                                                     (##cdr _%$%e378475378494%_))
                                                    (_%$%hd378476378497%_
                                                     (##car _%$%e378475378494%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd378476378497%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '%#if
                                                           _%$%hd378476378497%_))
                                                        (_%__kont386813386814%_)
                                                        (_%__kont386815386816%_))
                                                    (_%__kont386815386816%_))))
                                            (_%__kont386815386816%_))))))))
                        (if _%$%_378467378507%_
                            (let* ((_%_378509%_ _%$%_378467378507%_)
                                   (_%$%binding378510378512%_
                                    (let ()
                                      (##fast-call
                                       gxc#compile-resolve-identifier
                                       _%id377817%_))))
                              (if _%$%binding378510378512%_
                                  (let* ((_%binding378519%_
                                          _%$%binding378510378512%_)
                                         (_%$%props378521378526%_
                                          (let ((_%$e378523%_
                                                 (##unchecked-structure-ref
                                                  _%binding378519%_
                                                  '4
                                                  '#f
                                                  '#f)))
                                            (if _%$e378523%_
                                                _%$e378523%_
                                                '()))))
                                    (if _%$%props378521378526%_
                                        (let* ((_%props378528%_
                                                _%$%props378521378526%_)
                                               (_%$%_378529378531%_
                                                (not (let ()
                                                       (##fast-call
                                                        pgetq__0
                                                        'volatile:
                                                        _%props378528%_)))))
                                          (if _%$%_378529378531%_
                                              (let* ((_%_378533%_
                                                      _%$%_378529378531%_)
                                                     (_%$%shape378534378602%_
                                                      (if (let ()
                                                            (##fast-call
                                                             pgetq__0
                                                             'formal:
                                                             _%props378528%_))
                                                          _%type378466%_
                                                          (let* ((_%__stx386829386830%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%rhs377818%_)
                         (_%$%g378537378551%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx386829386830%_)))))
                    (let ((_%__kont386831386832%_
                           (lambda (_%$%g378539378588%_) '#f))
                          (_%__kont386833386834%_
                           (lambda (_%$%g378546378556%_)
                             (gxc#path-operand-type
                              _%self377828%_
                              _%rhs377818%_
                              _%facts377819%_))))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%__stx386829386830%_))
                          (let ((_%$%e378540378572%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%__stx386829386830%_))))
                            (let ((_%$%tl378542378577%_
                                   (##cdr _%$%e378540378572%_))
                                  (_%$%hd378541378575%_
                                   (##car _%$%e378540378572%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd378541378575%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#ref
                                         _%$%hd378541378575%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl378542378577%_))
                                          (let ((_%$%e378543378580%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl378542378577%_))))
                                            (let ((_%$%tl378545378585%_
                                                   (##cdr _%$%e378543378580%_))
                                                  (_%$%hd378544378583%_
                                                   (##car _%$%e378543378580%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl378545378585%_))
                                                  (_%__kont386831386832%_
                                                   _%$%hd378544378583%_)
                                                  (_%__kont386833386834%_
                                                   _%__stx386829386830%_))))
                                          (_%__kont386833386834%_
                                           _%__stx386829386830%_))
                                      (_%__kont386833386834%_
                                       _%__stx386829386830%_))
                                  (_%__kont386833386834%_
                                   _%__stx386829386830%_))))
                          (_%__kont386833386834%_ _%__stx386829386830%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if _%$%shape378534378602%_
                                                    (let* ((_%shape378604%_
                                                            _%$%shape378534378602%_)
                                                           (_%$%_378605378607%_
                                                            (let ()
                                                              (##fast-call
                                                               gxc#structural-type?
                                                               _%shape378604%_))))
                                                      (if _%$%_378605378607%_
                                                          (let ((_%_378609%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%_378605378607%_))
                    (set! _%facts377819%_
                          (let ((__tmp387742
                                 (cons 'product-shape
                                       (cons (let ()
                                               (##fast-call
                                                gxc#proof-alias
                                                _%name377842%_
                                                _%facts377819%_))
                                             (cons _%shape378604%_ '())))))
                            (##fast-call
                             gxc#observe
                             __tmp387742
                             _%rhs377818%_
                             _%facts377819%_))))
                  '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#f))
                                              '#f))
                                        '#f))
                                  '#f))
                            '#f))
                      '#f))
                (set! _%facts377819%_
                      (gxc#bind-projection
                       _%id377817%_
                       _%rhs377818%_
                       _%facts377819%_))
                (let* ((_%$%g378611378629%_
                        (let ()
                          (##fast-call
                           gxc#proof-call__%
                           _%rhs377818%_
                           _%facts377819%_)))
                       (_%$%else378614378730%_
                        (lambda ()
                          (let* ((_%__stx386855386856%_ _%rhs377818%_)
                                 (_%$%g378638378651%_
                                  (lambda ()
                                    (let ()
                                      (declare (not safe))
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; invalid match target"
                                       _%__stx386855386856%_)))))
                            (let ((_%__kont386857386858%_
                                   (lambda (_%$%g378640378679%_)
                                     (let ((_%$e378724%_
                                            (let ((__tmp387744
                                                   (lambda (_%family378694%_)
                                                     (let ((_%$%folder378695378697%_
                                                            (##direct-structure-ref
                                                             _%family378694%_
                                                             '5
                                                             gxc#indexed-family::t
                                                             '#f)))
                                                       (if _%$%folder378695378697%_
                                                           (let* ((_%folder378702%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%folder378695378697%_)
                          (_%value378705%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g378640378679%_))))
                     (if ((car _%folder378702%_) _%value378705%_)
                         (let ((__tmp387745
                                ((cadr _%folder378702%_) _%value378705%_)))
                           (declare (not safe))
                           (_%bind-length377840%_
                            _%family378694%_
                            _%name377842%_
                            __tmp387745
                            _%facts377819%_))
                         '#f))
                   '#f))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (__tmp387743
                                                   (let ((_%h378712%_
                                                          (##unchecked-structure-ref
                                                           (let ()
                                                             (##fast-call
                                                              unchecked-slot-ref
                                                              _%self377828%_
                                                              'indexed))
                                                           '2
                                                           '#f
                                                           '#f)))
                                                     (##fast-call
                                                      __hash-values
                                                      _%h378712%_))))
                                              (##fast-call
                                               ormap__0
                                               __tmp387744
                                               __tmp387743))))
                                       (if _%$e378724%_
                                           _%$e378724%_
                                           _%facts377819%_))))
                                  (_%__kont386859386860%_
                                   (lambda () _%facts377819%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%__stx386855386856%_))
                                  (let ((_%$%e378641378663%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%__stx386855386856%_))))
                                    (let ((_%$%tl378643378668%_
                                           (##cdr _%$%e378641378663%_))
                                          (_%$%hd378642378666%_
                                           (##car _%$%e378641378663%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#identifier?
                                             _%$%hd378642378666%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#quote
                                                 _%$%hd378642378666%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl378643378668%_))
                                                  (let ((_%$%e378644378671%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl378643378668%_))))
                                                    (let ((_%$%tl378646378676%_
                                                           (##cdr _%$%e378644378671%_))
                                                          (_%$%hd378645378674%_
                                                           (##car _%$%e378644378671%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl378646378676%_))
                                                          (_%__kont386857386858%_
                                                           _%$%hd378645378674%_)
                                                          (_%__kont386859386860%_))))
                                                  (_%__kont386859386860%_))
                                              (_%__kont386859386860%_))
                                          (_%__kont386859386860%_))))
                                  (_%__kont386859386860%_)))))))
                  (let ((_%$%K378621378859%_
                         (lambda (_%get378799%_)
                           (let ((_%$e378856%_
                                  (let ((_%$%op378800378835%_
                                         (let* ((_%h378809%_
                                                 (##unchecked-structure-ref
                                                  (let ()
                                                    (##fast-call
                                                     unchecked-slot-ref
                                                     _%self377828%_
                                                     'indexed))
                                                  '1
                                                  '#f
                                                  '#f))
                                                (_%key378812%_ _%get378799%_)
                                                (_%key378833%_
                                                 (let ((_%owner378825%_
                                                        _%h378809%_)
                                                       (_%candidate378827%_
                                                        _%key378812%_))
                                                   _%candidate378827%_)))
                                           (##fast-call
                                            __hash-get
                                            _%h378809%_
                                            _%key378833%_))))
                                    (if _%$%op378800378835%_
                                        (let* ((_%op378838%_
                                                _%$%op378800378835%_)
                                               (_%$%_378840378842%_
                                                (not (##direct-structure-ref
                                                      _%op378838%_
                                                      '3
                                                      gxc#indexed-operation::t
                                                      '#f))))
                                          (if _%$%_378840378842%_
                                              (let* ((_%_378844%_
                                                      _%$%_378840378842%_)
                                                     (_%$%element378845378847%_
                                                      (##unchecked-structure-ref
                                                       (##direct-structure-ref
                                                        _%op378838%_
                                                        '2
                                                        gxc#indexed-operation::t
                                                        '#f)
                                                       '4
                                                       '#f
                                                       '#f)))
                                                (if _%$%element378845378847%_
                                                    (let* ((_%element378852%_
                                                            _%$%element378845378847%_)
                                                           (__tmp387746
                                                            (cons _%element378852%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%name377842%_ '()))))
              (##fast-call
               gxc#observe
               __tmp387746
               _%rhs377818%_
               _%facts377819%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#f))
                                              '#f))
                                        '#f))))
                             (if _%$e378856%_ _%$e378856%_ _%facts377819%_))))
                        (_%$%K378616378779%_
                         (lambda (_%container378734%_ _%op378735%_)
                           (let ((_%$e378771%_
                                  (let* ((_%h378745%_
                                          (##unchecked-structure-ref
                                           (let ()
                                             (##fast-call
                                              unchecked-slot-ref
                                              _%self377828%_
                                              'indexed))
                                           '2
                                           '#f
                                           '#f))
                                         (_%key378748%_ _%op378735%_)
                                         (_%key378769%_
                                          (let ((_%owner378761%_ _%h378745%_)
                                                (_%candidate378763%_
                                                 _%key378748%_))
                                            _%candidate378763%_)))
                                    (##fast-call
                                     __hash-get
                                     _%h378745%_
                                     _%key378769%_))))
                             (if _%$e378771%_
                                 (let* ((_%family378775%_ _%$e378771%_)
                                        (__tmp387747
                                         (let ((__tmp387748
                                                (cons 'fixnum
                                                      (cons _%name377842%_
                                                            '()))))
                                           (##fast-call
                                            gxc#observe
                                            __tmp387748
                                            _%rhs377818%_
                                            _%facts377819%_))))
                                   (declare (not safe))
                                   (_%bind-length377840%_
                                    _%family378775%_
                                    _%container378734%_
                                    _%name377842%_
                                    __tmp387747))
                                 _%facts377819%_)))))
                    (if (pair? _%$%g378611378629%_)
                        (let ((_%$%tl378623378864%_
                               (##cdr _%$%g378611378629%_))
                              (_%$%hd378622378862%_
                               (##car _%$%g378611378629%_)))
                          (if (pair? _%$%tl378623378864%_)
                              (let ((_%$%tl378625378869%_
                                     (##cdr _%$%tl378623378864%_)))
                                (if (pair? _%$%tl378625378869%_)
                                    (let ((_%$%tl378627378872%_
                                           (##cdr _%$%tl378625378869%_)))
                                      (if (null? _%$%tl378627378872%_)
                                          (let ((_%get378867%_
                                                 _%$%hd378622378862%_))
                                            (declare (not safe))
                                            (_%$%K378621378859%_
                                             _%get378867%_))
                                          (let ((_%$%hd378619378789%_
                                                 (##car _%$%tl378623378864%_)))
                                            (declare (not safe))
                                            (_%$%else378614378730%_))))
                                    (let ((_%$%hd378619378789%_
                                           (##car _%$%tl378623378864%_)))
                                      (if (null? _%$%tl378625378869%_)
                                          (let ((_%op378787%_
                                                 _%$%hd378622378862%_)
                                                (_%container378794%_
                                                 _%$%hd378619378789%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%K378616378779%_
                                               _%container378794%_
                                               _%op378787%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%else378614378730%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%else378614378730%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%else378614378730%_)))))))))))
  (define gxc#bind-rhs
    (lambda (_%self377792%_ _%id377793%_ _%rhs377794%_ _%facts377795%_)
      (let ((_%self377804%_ _%self377792%_))
        (gxc#__bind-rhs
         _%self377804%_
         _%id377793%_
         _%rhs377794%_
         _%facts377795%_))))
  (define gxc#__residual-indexed-call
    (lambda (_%expr377748%_
             _%raw377749%_
             _%family377750%_
             _%v377751%_
             _%i377752%_
             _%v-expr377753%_
             _%i-expr377754%_
             _%remaining377755%_)
      (let ((_%family377764%_ _%family377750%_))
        (letrec* ((_%guards377776%_ '())
                  (_%guard!377779%_
                   (lambda (_%goal377789%_ _%test377790%_)
                     (if (member _%goal377789%_ _%remaining377755%_)
                         (begin
                           (set! _%remaining377755%_
                                 (let ()
                                   (##fast-call
                                    remove1
                                    _%goal377789%_
                                    _%remaining377755%_)))
                           (set! _%guards377776%_
                                 (cons _%test377790%_ _%guards377776%_)))
                         '#!void))))
          (if (##unchecked-structure-ref _%family377764%_ '3 '#f '#f)
              (let ((__tmp387750
                     (cons (##unchecked-structure-ref
                            _%family377764%_
                            '2
                            '#f
                            '#f)
                           (cons _%v377751%_ '())))
                    (__tmp387749
                     (cons '%#call
                           (cons (cons '%#ref
                                       (cons (##unchecked-structure-ref
                                              _%family377764%_
                                              '3
                                              '#f
                                              '#f)
                                             '()))
                                 (cons _%v-expr377753%_ '())))))
                (declare (not safe))
                (_%guard!377779%_ __tmp387750 __tmp387749))
              '#!void)
          (let ((__tmp387752 (cons 'mutable (cons _%v377751%_ '())))
                (__tmp387751
                 (cons '%#call
                       (cons (cons '%#ref (cons '##mutable? '()))
                             (cons _%v-expr377753%_ '())))))
            (declare (not safe))
            (_%guard!377779%_ __tmp387752 __tmp387751))
          (let ((__tmp387754 (cons 'fixnum (cons _%i377752%_ '())))
                (__tmp387753
                 (cons '%#call
                       (cons (cons '%#ref (cons 'fixnum? '()))
                             (cons _%i-expr377754%_ '())))))
            (declare (not safe))
            (_%guard!377779%_ __tmp387754 __tmp387753))
          (let ((__tmp387756 (cons 'nonnegative (cons _%i377752%_ '())))
                (__tmp387755
                 (cons '%#call
                       (cons (cons '%#ref (cons '##fx<= '()))
                             (cons (cons '%#quote (cons '0 '()))
                                   (cons _%i-expr377754%_ '()))))))
            (declare (not safe))
            (_%guard!377779%_ __tmp387756 __tmp387755))
          (let ((__tmp387758
                 (cons 'before-end (cons _%v377751%_ (cons _%i377752%_ '()))))
                (__tmp387757
                 (cons '%#call
                       (cons (cons '%#ref (cons '##fx< '()))
                             (cons _%i-expr377754%_
                                   (cons (cons '%#call
                                               (cons (cons '%#ref
                                                           (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%family377764%_
                          '1
                          '#f
                          '#f)
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%v-expr377753%_
                                                           '())))
                                         '()))))))
            (declare (not safe))
            (_%guard!377779%_ __tmp387758 __tmp387757))
          (if (or (pair? _%remaining377755%_) (null? _%guards377776%_))
              _%expr377748%_
              (let* ((_%test377787%_
                      (let ((__tmp387761
                             (lambda (_%guard377784%_ _%success377785%_)
                               (cons '%#if
                                     (cons _%guard377784%_
                                           (cons _%success377785%_
                                                 (cons (cons '%#quote
                                                             (cons '#f '()))
                                                       '()))))))
                            (__tmp387760 (car _%guards377776%_))
                            (__tmp387759 (cdr _%guards377776%_)))
                        (##fast-call
                         foldl__0
                         __tmp387761
                         __tmp387760
                         __tmp387759)))
                     (__tmp387762
                      (cons '%#if
                            (cons _%test377787%_
                                  (cons _%raw377749%_
                                        (cons _%expr377748%_ '()))))))
                (##fast-call
                 gxc#xform-wrap-source
                 __tmp387762
                 _%expr377748%_)))))))
  (define gxc#residual-indexed-call
    (lambda (_%expr377720%_
             _%raw377721%_
             _%family377722%_
             _%v377723%_
             _%i377724%_
             _%v-expr377725%_
             _%i-expr377726%_
             _%remaining377727%_)
      (let ((_%family377736%_ _%family377722%_))
        (gxc#__residual-indexed-call
         _%expr377720%_
         _%raw377721%_
         _%family377736%_
         _%v377723%_
         _%i377724%_
         _%v-expr377725%_
         _%i-expr377726%_
         _%remaining377727%_))))
  (define gxc#__lower-indexed-call
    (lambda (_%expr377492%_
             _%operands377493%_
             _%call377494%_
             _%op377495%_
             _%facts377496%_
             _%rules377497%_
             _%rewrite?377498%_)
      (let* ((_%op377507%_ _%op377495%_) (_%rules377512%_ _%rules377497%_))
        (letrec* ((_%name377522%_ (car _%call377494%_))
                  (_%args377525%_ (cdr _%call377494%_))
                  (_%v377526%_ (car _%args377525%_))
                  (_%i377527%_ (cadr _%args377525%_))
                  (_%v-expr377528%_ (car _%operands377493%_))
                  (_%i-expr377529%_ (cadr _%operands377493%_)))
          (if (let () (##fast-call gxc#compile-target-fixnum? _%i377527%_))
              (begin
                (set! _%facts377496%_
                      (let ((__tmp387763
                             (cons 'fixnum (cons _%i377527%_ '()))))
                        (##fast-call
                         gxc#observe
                         __tmp387763
                         _%expr377492%_
                         _%facts377496%_)))
                (set! _%facts377496%_
                      (let ((__tmp387764
                             (cons (if (negative? _%i377527%_)
                                       'negative
                                       'nonnegative)
                                   (cons _%i377527%_ '()))))
                        (##fast-call
                         gxc#observe
                         __tmp387764
                         _%expr377492%_
                         _%facts377496%_)))
                (for-each
                 (lambda (_%p377531%_)
                   (let* ((_%$%g377532377544%_
                           (##direct-structure-ref
                            _%p377531%_
                            '1
                            gxc#inference-proof::t
                            '#f))
                          (_%$%else377534377552%_ (lambda () '#!void))
                          (_%$%K377536377557%_
                           (lambda (_%n377555%_)
                             (set! _%facts377496%_
                                   (let ((__tmp387765
                                          (cons (if (< _%i377527%_ _%n377555%_)
                                                    'less
                                                    'at-least)
                                                (cons _%i377527%_
                                                      (cons _%n377555%_
                                                            '())))))
                                     (##fast-call
                                      gxc#observe
                                      __tmp387765
                                      _%expr377492%_
                                      _%facts377496%_))))))
                     (if (pair? _%$%g377532377544%_)
                         (let ((_%$%hd377537377560%_
                                (##car _%$%g377532377544%_))
                               (_%$%tl377538377562%_
                                (##cdr _%$%g377532377544%_)))
                           (if (##eq? _%$%hd377537377560%_ 'extent)
                               (if (pair? _%$%tl377538377562%_)
                                   (let ((_%$%tl377540377565%_
                                          (##cdr _%$%tl377538377562%_)))
                                     (if (pair? _%$%tl377540377565%_)
                                         (let ((_%$%hd377541377568%_
                                                (##car _%$%tl377540377565%_))
                                               (_%$%tl377542377570%_
                                                (##cdr _%$%tl377540377565%_)))
                                           (if (fixnum? _%$%hd377541377568%_)
                                               (let ((_%n377573%_
                                                      _%$%hd377541377568%_))
                                                 (if (null? _%$%tl377542377570%_)
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%K377536377557%_
                                                        _%n377573%_))
                                                     '#!void))
                                               '#!void))
                                         '#!void))
                                   '#!void)
                               '#!void))
                         '#!void)))
                 _%facts377496%_))
              '#!void)
          (if (##unchecked-structure-ref _%op377507%_ '3 '#f '#f)
              (let ((_%value377575%_ (caddr _%args377525%_)))
                (set! _%facts377496%_
                      (let ((__tmp387766
                             (cons 'operand (cons _%value377575%_ '()))))
                        (##fast-call
                         gxc#observe
                         __tmp387766
                         _%expr377492%_
                         _%facts377496%_)))
                (if (exact-integer? _%value377575%_)
                    (set! _%facts377496%_
                          (let ((__tmp387769
                                 (cons 'exact-integer
                                       (cons _%value377575%_ '())))
                                (__tmp387767
                                 (let ((__tmp387768
                                        (cons 'at-most
                                              (cons _%value377575%_
                                                    (cons _%value377575%_
                                                          '())))))
                                   (##fast-call
                                    gxc#observe
                                    __tmp387768
                                    _%expr377492%_
                                    _%facts377496%_))))
                            (##fast-call
                             gxc#observe
                             __tmp387769
                             _%expr377492%_
                             __tmp387767)))
                    (if (flonum? _%value377575%_)
                        (set! _%facts377496%_
                              (let ((__tmp387770
                                     (cons 'flonum
                                           (cons _%value377575%_ '()))))
                                (##fast-call
                                 gxc#observe
                                 __tmp387770
                                 _%expr377492%_
                                 _%facts377496%_)))
                        '#!void)))
              '#!void)
          (let* ((_%public377579%_ (cons 'public-call _%call377494%_))
                 (_%requires377596%_
                  (let* ((_%rules377581%_ _%rules377512%_)
                         (_%goal377584%_ _%public377579%_)
                         (_%rules377588%_ _%rules377581%_))
                    (##fast-call
                     gxc#__inference-obligations
                     _%rules377588%_
                     _%goal377584%_)))
                 (_%lowering377613%_
                  (let* ((_%rules377598%_ _%rules377512%_)
                         (_%goal377601%_
                          (cons 'can-lower
                                (cons _%name377522%_
                                      (cons (##unchecked-structure-ref
                                             _%op377507%_
                                             '1
                                             '#f
                                             '#f)
                                            _%args377525%_))))
                         (_%rules377605%_ _%rules377598%_))
                    (##fast-call
                     gxc#__inference-obligations
                     _%rules377605%_
                     _%goal377601%_)))
                 (_%remaining377632%_
                  (filter (lambda (_%goal377615%_)
                            (let* ((_%answer377617%_
                                    (let ()
                                      (##fast-call
                                       gxc#inference-query__0
                                       _%rules377512%_
                                       _%facts377496%_
                                       _%goal377615%_)))
                                   (_%$e377619%_
                                    (##direct-structure-ref
                                     _%answer377617%_
                                     '1
                                     gxc#inference-answer::t
                                     '#f)))
                              (if (eq? 'proven _%$e377619%_)
                                  '#f
                                  (if (eq? 'refuted _%$e377619%_)
                                      (let ((_%p377622%_
                                             (##direct-structure-ref
                                              _%answer377617%_
                                              '2
                                              gxc#inference-answer::t
                                              '#f)))
                                        (let ((__tmp387773
                                               (##string-append
                                                (symbol->string _%name377522%_)
                                                '" precondition is provably false"))
                                              (__tmp387772
                                               (##direct-structure-ref
                                                _%p377622%_
                                                '2
                                                gxc#inference-proof::t
                                                '#f))
                                              (__tmp387771
                                               (map gxc#inference-proof-goal
                                                    (##direct-structure-ref
                                                     _%p377622%_
                                                     '3
                                                     gxc#inference-proof::t
                                                     '#f))))
                                          (declare (not safe))
                                          (gxc#raise-compile-error
                                           __tmp387773
                                           _%expr377492%_
                                           _%goal377615%_
                                           __tmp387772
                                           __tmp387771)))
                                      '#t))))
                          (let ((_%$e377629%_ _%requires377596%_))
                            (if _%$e377629%_ _%$e377629%_ '())))))
            (if (or (not _%rewrite?377498%_)
                    (not _%requires377596%_)
                    (not _%lowering377613%_))
                _%expr377492%_
                (if (let ((__tmp387774
                           (lambda (_%goal377642%_)
                             (or (equal? _%goal377642%_ _%public377579%_)
                                 (eq? (##direct-structure-ref
                                       (let ()
                                         (##fast-call
                                          gxc#inference-query__0
                                          _%rules377512%_
                                          _%facts377496%_
                                          _%goal377642%_))
                                       '1
                                       gxc#inference-answer::t
                                       '#f)
                                      'proven)))))
                      (##fast-call andmap__0 __tmp387774 _%lowering377613%_))
                    (let* ((_%invoke377649%_
                            (cons '%#call
                                  (cons (cons '%#ref
                                              (cons (##unchecked-structure-ref
                                                     _%op377507%_
                                                     '1
                                                     '#f
                                                     '#f)
                                                    '()))
                                        _%operands377493%_)))
                           (_%raw377651%_
                            (if (##unchecked-structure-ref
                                 _%op377507%_
                                 '3
                                 '#f
                                 '#f)
                                (cons '%#begin
                                      (cons _%invoke377649%_
                                            (cons (cons '%#quote
                                                        (cons '#!void '()))
                                                  '())))
                                _%invoke377649%_)))
                      (if (null? _%remaining377632%_)
                          (let ()
                            (##fast-call
                             gxc#xform-wrap-source
                             _%raw377651%_
                             _%expr377492%_))
                          (if (or (let ((__tmp387775
                                         (lambda (_%g377655%_)
                                           (or (equal? _%g377655%_
                                                       (cons 'nonnegative
                                                             (cons _%i377527%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (equal? _%g377655%_
                                                       (cons 'before-end
                                                             (cons _%v377526%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%i377527%_ '()))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (##fast-call
                                     andmap__0
                                     __tmp387775
                                     _%remaining377632%_))
                                  (and (##unchecked-structure-ref
                                        _%op377507%_
                                        '3
                                        '#f
                                        '#f)
                                       (let ((_%$%domain377662377664%_
                                              (##unchecked-structure-ref
                                               (##unchecked-structure-ref
                                                _%op377507%_
                                                '2
                                                '#f
                                                '#f)
                                               '4
                                               '#f
                                               '#f)))
                                         (and _%$%domain377662377664%_
                                              (let ((_%domain377674%_
                                                     _%$%domain377662377664%_))
                                                (if (eq? _%domain377674%_
                                                         'operand)
                                                    '#f
                                                    (let ((_%payload377677%_
                                                           (cons _%domain377674%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (caddr _%args377525%_) '()))))
              (and (member _%payload377677%_ _%requires377596%_)
                   (not (member _%payload377677%_ _%remaining377632%_))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              (let* ((_%expr377680%_ _%expr377492%_)
                                     (_%raw377683%_ _%raw377651%_)
                                     (_%family377686%_
                                      (##unchecked-structure-ref
                                       _%op377507%_
                                       '2
                                       '#f
                                       '#f))
                                     (_%v377689%_ _%v377526%_)
                                     (_%i377692%_ _%i377527%_)
                                     (_%v-expr377695%_ _%v-expr377528%_)
                                     (_%i-expr377698%_ _%i-expr377529%_)
                                     (_%remaining377701%_ _%remaining377632%_)
                                     (_%family377705%_ _%family377686%_))
                                (gxc#__residual-indexed-call
                                 _%expr377680%_
                                 _%raw377683%_
                                 _%family377705%_
                                 _%v377689%_
                                 _%i377692%_
                                 _%v-expr377695%_
                                 _%i-expr377698%_
                                 _%remaining377701%_))
                              _%expr377492%_)))
                    _%expr377492%_)))))))
  (define gxc#lower-indexed-call
    (lambda (_%expr377462%_
             _%operands377463%_
             _%call377464%_
             _%op377465%_
             _%facts377466%_
             _%rules377467%_
             _%rewrite?377468%_)
      (let* ((_%op377477%_ _%op377465%_)
             (_%rules377482%_
              (let ((_g387519_ _%rules377467%_))
                (if (##structure-direct-instance-of? _g387519_ 'HashTable::t)
                    _g387519_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387519_))))))
        (gxc#__lower-indexed-call
         _%expr377462%_
         _%operands377463%_
         _%call377464%_
         _%op377477%_
         _%facts377466%_
         _%rules377482%_
         _%rewrite?377468%_))))
  (define gxc#__with-proof-facts
    (lambda (_%self377436%_ _%facts377437%_)
      (let ((_%self377446%_ _%self377436%_))
        (if (eq? (let ()
                   (##fast-call unchecked-slot-ref _%self377446%_ 'facts))
                 _%facts377437%_)
            _%self377446%_
            (let ((_%next377458%_
                   (let () (##fast-call __struct-copy _%self377446%_))))
              (let ((__obj387520 _%next377458%_))
                (if (##structure-direct-instance-of?
                     __obj387520
                     'gxc#::proof-context::t)
                    (##unchecked-structure-set!
                     __obj387520
                     _%facts377437%_
                     '1
                     '#f
                     '#f)
                    (##fast-call
                     unchecked-slot-set!
                     __obj387520
                     'facts
                     _%facts377437%_)))
              _%next377458%_)))))
  (define gxc#with-proof-facts
    (lambda (_%self377414%_ _%facts377415%_)
      (let ((_%self377424%_ _%self377414%_))
        (gxc#__with-proof-facts _%self377424%_ _%facts377415%_))))
  (define gxc#__loop-preserves-shape?
    (lambda (_%self377370%_ _%expr377371%_ _%type377372%_)
      (let ((_%self377381%_ _%self377370%_))
        (not (let ((__tmp387777
                    (lambda (_%policy377393%_)
                      (if (let ((__tmp387778
                                 (##direct-structure-ref
                                  _%policy377393%_
                                  '1
                                  gxc#proof-effect::t
                                  '#f)))
                            (##fast-call
                             gxc#shape-affected?
                             _%type377372%_
                             __tmp387778))
                          (let* ((_%stx377395%_ _%expr377371%_)
                                 (_%policy377398%_ _%policy377393%_)
                                 (_%policy377405%_
                                  (let ((_%val377402%_ _%policy377398%_))
                                    (if (##structure-direct-instance-of?
                                         _%val377402%_
                                         'gxc#proof-effect::t)
                                        _%val377402%_
                                        (begin
                                          (let ()
                                            (declare (not safe))
                                            (raise-contract-violation-error
                                             '"contract violation"
                                             'context:
                                             'gerbil/compiler/optimize-proof
                                             'contract:
                                             '(proof-effect? val)
                                             'value:
                                             _%val377402%_))
                                          '#!void)))))
                            (##fast-call
                             gxc#__apply-mentions-effect__%
                             '#f
                             _%policy377405%_
                             _%stx377395%_))
                          '#f)))
                   (__tmp387776
                    (let ()
                      (##fast-call
                       unchecked-slot-ref
                       _%self377381%_
                       'effects))))
               (##fast-call ormap__0 __tmp387777 __tmp387776))))))
  (define gxc#loop-preserves-shape?
    (lambda (_%self377347%_ _%expr377348%_ _%type377349%_)
      (let ((_%self377358%_ _%self377347%_))
        (gxc#__loop-preserves-shape?
         _%self377358%_
         _%expr377348%_
         _%type377349%_))))
  (define gxc#loop-construction-type__%
    (lambda (_%self377213%_ _%expr377214%_ _%family377215%_)
      (letrec ((_%element-type377217%_
                (lambda (_%field377219%_)
                  (let ((_%$e377310%_
                         (let* ((_%__stx386906386907%_ _%field377219%_)
                                (_%$%g377222377242%_
                                 (lambda ()
                                   (let ()
                                     (declare (not safe))
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%__stx386906386907%_)))))
                           (let ((_%__kont386908386909%_
                                  (lambda (_%$%g377224377286%_
                                           _%$%g377225377287%_)
                                    (let ()
                                      (##fast-call
                                       gxc#fresh-operand-type
                                       _%$%g377225377287%_
                                       _%$%g377224377286%_
                                       _%element-type377217%_))))
                                 (_%__kont386910386911%_ (lambda () '#f)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%__stx386906386907%_))
                                 (let ((_%$%e377226377254%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%__stx386906386907%_))))
                                   (let ((_%$%tl377228377259%_
                                          (##cdr _%$%e377226377254%_))
                                         (_%$%hd377227377257%_
                                          (##car _%$%e377226377254%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#identifier?
                                            _%$%hd377227377257%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-eq?
                                                '%#call
                                                _%$%hd377227377257%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl377228377259%_))
                                                 (let ((_%$%e377229377262%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl377228377259%_))))
                                                   (let ((_%$%tl377231377267%_
                                                          (##cdr _%$%e377229377262%_))
                                                         (_%$%hd377230377265%_
                                                          (##car _%$%e377229377262%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd377230377265%_))
                                                         (let ((_%$%e377232377270%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd377230377265%_))))
                   (let ((_%$%tl377234377275%_ (##cdr _%$%e377232377270%_))
                         (_%$%hd377233377273%_ (##car _%$%e377232377270%_)))
                     (if (let ()
                           (##fast-call gx#identifier? _%$%hd377233377273%_))
                         (if (let ()
                               (##fast-call
                                gx#stx-eq?
                                '%#ref
                                _%$%hd377233377273%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl377234377275%_))
                                 (let ((_%$%e377235377278%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl377234377275%_))))
                                   (let ((_%$%tl377237377283%_
                                          (##cdr _%$%e377235377278%_))
                                         (_%$%hd377236377281%_
                                          (##car _%$%e377235377278%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl377237377283%_))
                                         (_%__kont386908386909%_
                                          _%$%tl377231377267%_
                                          _%$%hd377236377281%_)
                                         (_%__kont386910386911%_))))
                                 (_%__kont386910386911%_))
                             (_%__kont386910386911%_))
                         (_%__kont386910386911%_))))
                 (_%__kont386910386911%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont386910386911%_))
                                             (_%__kont386910386911%_))
                                         (_%__kont386910386911%_))))
                                 (_%__kont386910386911%_))))))
                    (if _%$e377310%_
                        _%$e377310%_
                        (let ((_%type377313%_
                               (let ()
                                 (##fast-call
                                  gxc#soft-operand-type__0
                                  _%field377219%_))))
                          (if (and (let ()
                                     (##fast-call
                                      gxc#structural-type?
                                      _%type377313%_))
                                   (not (let* ((_%self377315%_ _%self377213%_)
                                               (_%expr377318%_ _%expr377214%_)
                                               (_%type377321%_ _%type377313%_)
                                               (_%self377325%_ _%self377315%_))
                                          (gxc#__loop-preserves-shape?
                                           _%self377325%_
                                           _%expr377318%_
                                           _%type377321%_))))
                              (let ()
                                (##fast-call
                                 gxc#without-structure
                                 _%type377313%_))
                              _%type377313%_)))))))
        (let ()
          (##fast-call
           gxc#loop-spine-result
           _%expr377214%_
           _%family377215%_
           _%element-type377217%_)))))
  (define gxc#loop-construction-type__0
    (lambda (_%self377338%_ _%expr377339%_)
      (let ((_%family377341%_ '#f))
        (gxc#loop-construction-type__%
         _%self377338%_
         _%expr377339%_
         _%family377341%_))))
  (define gxc#loop-construction-type
    (lambda (_g387779_ _g387780_ #!optional (_g387781_ '#!missing-argument))
      (cond ((##eq? _g387781_ '#!missing-argument)
             (gxc#loop-construction-type__0 _g387779_ _g387780_))
            (else
             (gxc#loop-construction-type__% _g387779_ _g387780_ _g387781_)))))
  (define gxc#result-expression
    (lambda (_%rhs377139%_)
      (let* ((_%__stx386948386949%_ _%rhs377139%_)
             (_%$%g377142377158%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx386948386949%_)))))
        (let ((_%__kont386950386951%_
               (lambda (_%$%g377144377194%_)
                 (gxc#result-expression _%$%g377144377194%_)))
              (_%__kont386952386953%_ (lambda () _%rhs377139%_)))
          (if (let () (##fast-call gx#stx-pair? _%__stx386948386949%_))
              (let ((_%$%e377145377170%_
                     (let () (##fast-call gx#stx-e _%__stx386948386949%_))))
                (let ((_%$%tl377147377175%_ (##cdr _%$%e377145377170%_))
                      (_%$%hd377146377173%_ (##car _%$%e377145377170%_)))
                  (if (let ()
                        (##fast-call gx#identifier? _%$%hd377146377173%_))
                      (if (let ()
                            (##fast-call
                             gx#stx-eq?
                             '%#let-values
                             _%$%hd377146377173%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl377147377175%_))
                              (let ((_%$%e377148377178%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl377147377175%_))))
                                (let ((_%$%tl377150377183%_
                                       (##cdr _%$%e377148377178%_))
                                      (_%$%hd377149377181%_
                                       (##car _%$%e377148377178%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%hd377149377181%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl377150377183%_))
                                          (let ((_%$%e377151377186%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl377150377183%_))))
                                            (let ((_%$%tl377153377191%_
                                                   (##cdr _%$%e377151377186%_))
                                                  (_%$%hd377152377189%_
                                                   (##car _%$%e377151377186%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl377153377191%_))
                                                  (_%__kont386950386951%_
                                                   _%$%hd377152377189%_)
                                                  (_%__kont386952386953%_))))
                                          (_%__kont386952386953%_))
                                      (_%__kont386952386953%_))))
                              (_%__kont386952386953%_))
                          (_%__kont386952386953%_))
                      (_%__kont386952386953%_))))
              (_%__kont386952386953%_))))))
  (define gxc#::result-ascription::t
    (let ((__tmp387783 (list gxc#::false::t))
          (__tmp387782 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::result-ascription::t
       '::result-ascription
       __tmp387783
       '(context)
       __tmp387782
       '#f)))
  (define gxc#::result-ascription?
    (let () (##fast-call __make-class-predicate gxc#::result-ascription::t)))
  (define gxc#make-::result-ascription
    (lambda _%$args377136%_
      (##apply make-instance gxc#::result-ascription::t _%$args377136%_)))
  (define gxc#::result-ascription-context
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::result-ascription::t
       'context)))
  (define gxc#::result-ascription-context-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::result-ascription::t
       'context)))
  (define gxc#&::result-ascription-context
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::result-ascription::t
       'context)))
  (define gxc#&::result-ascription-context-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::result-ascription::t
       'context)))
  (define gxc#::result-ascription-bind-methods!
    (let ((__tmp387784
           (lambda ()
             (force gxc#::false-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::result-ascription::t
                '%#begin
                gxc#apply-last-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::result-ascription::t
                '%#let-values
                gxc#result-ascription-let%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::result-ascription::t
                '%#letrec-values
                gxc#apply-body-last-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::result-ascription::t
                '%#letrec*-values
                gxc#apply-body-last-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::result-ascription::t
                '%#if
                gxc#result-ascription-if%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::result-ascription::t
                '%#quote
                gxc#basic-expression-type-quote%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::result-ascription::t
                '%#begin-annotation
                gxc#result-ascription-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::result-ascription::t
                '%#call
                gxc#result-ascription-call%))
             (let () (##fast-call __seal-class! gxc#::result-ascription::t)))))
      (##fast-call make-atomic-promise __tmp387784)))
  (define gxc#apply-result-ascription__%
    (lambda (_%@@keywords377108%_ _%$%context377105377109%_ _%stx377110%_)
      (let ((_%context377113%_
             (if (eq? _%$%context377105377109%_ absent-value)
                 (let ()
                   (declare (not safe))
                   (error '"Missing required keyword argument" 'context:))
                 _%$%context377105377109%_)))
        (force gxc#::result-ascription-bind-methods!)
        (let* ((_%self377115%_
                (let ((__obj387522
                       (##structure gxc#::result-ascription::t '#f)))
                  (##unchecked-structure-set!
                   __obj387522
                   _%context377113%_
                   '1
                   '#f
                   '#f)
                  __obj387522))
               (__tmp387785
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self377115%_
                     _%stx377110%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp387785
           gxc#current-compile-method
           _%self377115%_)))))
  (define gxc#apply-result-ascription__@
    (letrec ((_g387787_
              (lambda (_g387788_
                       #!optional
                       (_g387790_ '#!missing-argument)
                       #!rest
                       _g387789_)
                (if (##vector? _g387788_)
                    (let _g387791_ ((_g387793_ _g387790_) (_g387794_ #f))
                      (cond ((##not (##pair? _g387793_))
                             (##apply gxc#apply-result-ascription__%
                                      #f
                                      absent-value
                                      _g387790_))
                            ((##keyword? (##car _g387793_))
                             (let _g387792_ ((_g387793_ _g387793_)
                                             (_g387786_ absent-value))
                               (if (##pair? _g387793_)
                                   (let ((_g387795_ (##car _g387793_))
                                         (_g387796_ (##cdr _g387793_)))
                                     (cond ((##not (##pair? _g387796_))
                                            (##apply keyword-dispatch
                                                     _g387788_
                                                     _g387787_
                                                     _g387790_))
                                           ((and (##eq? _g387795_ 'context:)
                                                 (##eq? _g387786_
                                                        absent-value))
                                            (_g387792_
                                             (##cdr _g387796_)
                                             (##car _g387796_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g387788_
                                                     _g387787_
                                                     _g387790_))))
                                   (if _g387794_
                                       (begin
                                         (##set-cdr! _g387794_ '())
                                         (##apply gxc#apply-result-ascription__%
                                                  #f
                                                  _g387786_
                                                  _g387790_))
                                       (gxc#apply-result-ascription__%
                                        #f
                                        _g387786_)))))
                            ((or (##eq? (##car _g387793_) '#!key)
                                 (##eq? (##car _g387793_) '#!rest))
                             (##apply keyword-dispatch
                                      _g387788_
                                      _g387787_
                                      _g387790_))
                            (else (_g387791_ (##cdr _g387793_) _g387793_))))
                    (##apply gxc#apply-result-ascription__%
                             _g387788_
                             (symbolic-table-ref
                              _g387788_
                              'context:
                              absent-value)
                             (if (##eq? _g387790_ '#!missing-argument)
                                 _g387789_
                                 (##cons _g387790_ _g387789_)))))))
      _g387787_))
  (define gxc#apply-result-ascription
    (lambda _%$%args377106377132%_
      (gxc#apply-result-ascription__@ '#(context:) _%$%args377106377132%_)))
  (define gxc#result-lambda-type
    (lambda (_%context377037%_ _%proc377038%_ _%body377039%_)
      (let ((_%$%_377040377042%_
             (##structure-instance-of? _%proc377038%_ 'gxc#!lambda::t)))
        (if _%$%_377040377042%_
            (let* ((_%_377046%_ _%$%_377040377042%_)
                   (_%$%sig377048377050%_
                    (##structure-ref _%proc377038%_ '2 gxc#!procedure::t '#f)))
              (if _%$%sig377048377050%_
                  (let* ((_%sig377053%_ _%$%sig377048377050%_)
                         (_%$%_377055377057%_
                          (not (##unchecked-structure-ref
                                _%sig377053%_
                                '6
                                '#f
                                '#f))))
                    (if _%$%_377055377057%_
                        (let* ((_%_377059%_ _%$%_377055377057%_)
                               (_%$%inferred377060377086%_
                                (let* ((_%where377062%_ _%body377039%_)
                                       (_%signature377065%_ _%sig377053%_)
                                       (_%signature377077%_
                                        _%signature377065%_))
                                  (##fast-call
                                   gxc#__optimizer-signature-return-type
                                   _%where377062%_
                                   _%signature377077%_))))
                          (if _%$%inferred377060377086%_
                              (let* ((_%inferred377088%_
                                      _%$%inferred377060377086%_)
                                     (_%shape377091%_
                                      (gxc#apply-result-ascription__%
                                       '#f
                                       _%context377037%_
                                       _%body377039%_))
                                     (_%type377093%_
                                      (if (let ()
                                            (##fast-call
                                             gxc#structural-type?
                                             _%shape377091%_))
                                          _%shape377091%_
                                          (let ()
                                            (##fast-call
                                             gxc#without-structure
                                             _%inferred377088%_))))
                                     (_%local377095%_
                                      (let ()
                                        (##fast-call
                                         __struct-copy
                                         _%sig377053%_))))
                                (##unchecked-structure-set!
                                 _%local377095%_
                                 (if _%type377093%_
                                     (let ()
                                       (##fast-call
                                        gxc#optimizer-result-type-expression
                                        _%type377093%_))
                                     '#f)
                                 '1
                                 '#f
                                 '#f)
                                (##unchecked-structure-set!
                                 _%local377095%_
                                 (let ()
                                   (##fast-call
                                    gxc#structural-type?
                                    _%shape377091%_))
                                 '6
                                 '#f
                                 '#f)
                                (let ((__obj387523
                                       (##structure
                                        gxc#!lambda::t
                                        '#f
                                        '#f
                                        '#f
                                        '#f
                                        '#f
                                        '#f)))
                                  (let ((__tmp387797
                                         (##structure-ref
                                          _%proc377038%_
                                          '3
                                          gxc#!lambda::t
                                          '#f)))
                                    (##fast-call
                                     gxc#!lambda:::init!__%
                                     '#f
                                     _%local377095%_
                                     __obj387523
                                     __tmp387797
                                     '#f))
                                  __obj387523))
                              '#f))
                        '#f))
                  '#f))
            '#f))))
  (define gxc#__result-ascription-let%
    (lambda (_%self376636%_ _%stx376637%_)
      (let* ((_%self376646%_ _%self376636%_)
             (_%__stx386982386983%_ _%stx376637%_)
             (_%$%g376660376723%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx386982386983%_)))))
        (let ((_%__kont386984386985%_
               (lambda (_%$%g376662376989%_
                        _%$%g376663376990%_
                        _%$%g376664376991%_)
                 (let ((_%path377020%_
                        (let ()
                          (declare (not safe))
                          (gxc#current-compile-path-type))))
                   (let ((_%$%name377021377023%_
                          (let ()
                            (##fast-call
                             gxc#proof-reference
                             _%$%g376664376991%_))))
                     (if _%$%name377021377023%_
                         (let* ((_%name377025%_ _%$%name377021377023%_)
                                (_%$%type377026377028%_
                                 (gxc#result-lambda-type
                                  (##unchecked-structure-ref
                                   _%self376646%_
                                   '1
                                   '#f
                                   '#f)
                                  (let ()
                                    (##fast-call
                                     gxc#optimizer-lookup-type
                                     _%name377025%_))
                                  _%$%g376663376990%_)))
                           (if _%$%type377026377028%_
                               (let ((_%type377030%_ _%$%type377026377028%_))
                                 (set! _%path377020%_
                                       (cons (cons _%name377025%_
                                                   _%type377030%_)
                                             _%path377020%_)))
                               '#f))
                         '#f))
                   (let ((__tmp387798
                          (lambda ()
                            (let ()
                              (##fast-call
                               gxc#compile-e__1
                               _%self376646%_
                               _%$%g376662376989%_)))))
                     (##fast-call
                      call-with-parameters__1
                      __tmp387798
                      gxc#current-compile-path-type
                      _%path377020%_)))))
              (_%__kont386986386987%_
               (lambda (_%$%g376695376791%_
                        _%$%g376696376792%_
                        _%$%g376697376793%_)
                 (let ((_%$e376841%_
                        (gxc#path-operand-type
                         (##unchecked-structure-ref _%self376646%_ '1 '#f '#f)
                         (gxc#result-expression _%$%g376695376791%_)
                         (let* ((_%self376818%_
                                 (##unchecked-structure-ref
                                  _%self376646%_
                                  '1
                                  '#f
                                  '#f))
                                (_%id376821%_ _%$%g376697376793%_)
                                (_%rhs376824%_ _%$%g376696376792%_)
                                (_%facts376827%_ '())
                                (_%self376831%_ _%self376818%_))
                           (gxc#__bind-rhs
                            _%self376831%_
                            _%id376821%_
                            _%rhs376824%_
                            _%facts376827%_)))))
                   (if _%$e376841%_
                       _%$e376841%_
                       (let ((_%$%name376843376845%_
                              (let ()
                                (##fast-call
                                 gxc#proof-reference
                                 _%$%g376697376793%_))))
                         (if _%$%name376843376845%_
                             (let* ((_%name376847%_ _%$%name376843376845%_)
                                    (_%$%_376848376850%_
                                     (eq? _%name376847%_
                                          (let ()
                                            (##fast-call
                                             gxc#proof-result-reference
                                             _%$%g376695376791%_)))))
                               (if _%$%_376848376850%_
                                   (let* ((_%_376852%_ _%$%_376848376850%_)
                                          (_%$%type376853376855%_
                                           (let ()
                                             (##fast-call
                                              gxc#compile-e__1
                                              _%self376646%_
                                              _%$%g376696376792%_))))
                                     (if _%$%type376853376855%_
                                         (let* ((_%type376857%_
                                                 _%$%type376853376855%_)
                                                (_%$%_376858376860%_
                                                 (let ()
                                                   (##fast-call
                                                    gxc#structural-type?
                                                    _%type376857%_))))
                                           (if _%$%_376858376860%_
                                               (let* ((_%_376862%_
                                                       _%$%_376858376860%_)
                                                      (_%$%proof376863376865%_
                                                       (##structure
                                                        gxc#inference-proof::t
                                                        (cons 'product-shape
                                                              (cons _%name376847%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%type376857%_ '())))
                _%$%g376696376792%_
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if _%$%proof376863376865%_
                                                     (let* ((_%proof376877%_
                                                             _%$%proof376863376865%_)
                                                            (_%$%out376879376899%_
                                                             (let* ((_%expr376881%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g376695376791%_)
                            (_%facts376884%_ (cons _%proof376877%_ '()))
                            (_%context376887%_
                             (##unchecked-structure-ref
                              _%self376646%_
                              '1
                              '#f
                              '#f))
                            (_%context376891%_ _%context376887%_))
                       (gxc#__transfer-proofs
                        _%expr376881%_
                        _%facts376884%_
                        _%context376891%_))))
               (if _%$%out376879376899%_
                   (let ((_%out376901%_ _%$%out376879376899%_))
                     (if (memq _%proof376877%_ _%out376901%_)
                         _%type376857%_
                         '#f))
                   '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '#f))
                                               '#f))
                                         '#f))
                                   '#f))
                             '#f))))))
              (_%__kont386988386989%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#apply-body-last-let-values%
                    _%self376646%_
                    _%stx376637%_)))))
          (let* ((_%__match387113387114%_
                  (lambda (_%$%e376698376735%_
                           _%$%hd376699376738%_
                           _%$%tl376700376740%_
                           _%$%e376701376743%_
                           _%$%hd376702376746%_
                           _%$%tl376703376748%_
                           _%$%e376704376751%_
                           _%$%hd376705376754%_
                           _%$%tl376706376756%_
                           _%$%e376707376759%_
                           _%$%hd376708376762%_
                           _%$%tl376709376764%_
                           _%$%e376710376767%_
                           _%$%hd376711376770%_
                           _%$%tl376712376772%_
                           _%$%e376713376775%_
                           _%$%hd376714376778%_
                           _%$%tl376715376780%_
                           _%$%e376716376783%_
                           _%$%hd376717376786%_
                           _%$%tl376718376788%_)
                    (let ((_%$%g376695376791%_ _%$%hd376717376786%_)
                          (_%$%g376696376792%_ _%$%hd376714376778%_)
                          (_%$%g376697376793%_ _%$%hd376711376770%_))
                      (if (let ()
                            (##fast-call gx#identifier? _%$%g376697376793%_))
                          (_%__kont386986386987%_
                           _%$%g376695376791%_
                           _%$%g376696376792%_
                           _%$%g376697376793%_)
                          (_%__kont386988386989%_)))))
                 (_%__match387101387102%_
                  (lambda (_%$%e376698376735%_
                           _%$%hd376699376738%_
                           _%$%tl376700376740%_
                           _%$%e376701376743%_
                           _%$%hd376702376746%_
                           _%$%tl376703376748%_
                           _%$%e376704376751%_
                           _%$%hd376705376754%_
                           _%$%tl376706376756%_
                           _%$%e376707376759%_
                           _%$%hd376708376762%_
                           _%$%tl376709376764%_
                           _%$%e376710376767%_
                           _%$%hd376711376770%_
                           _%$%tl376712376772%_
                           _%$%e376713376775%_
                           _%$%hd376714376778%_
                           _%$%tl376715376780%_)
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl376715376780%_))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl376706376756%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl376703376748%_))
                                (let ((_%$%e376716376783%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl376703376748%_))))
                                  (let ((_%$%tl376718376788%_
                                         (##cdr _%$%e376716376783%_))
                                        (_%$%hd376717376786%_
                                         (##car _%$%e376716376783%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl376718376788%_))
                                        (_%__match387113387114%_
                                         _%$%e376698376735%_
                                         _%$%hd376699376738%_
                                         _%$%tl376700376740%_
                                         _%$%e376701376743%_
                                         _%$%hd376702376746%_
                                         _%$%tl376703376748%_
                                         _%$%e376704376751%_
                                         _%$%hd376705376754%_
                                         _%$%tl376706376756%_
                                         _%$%e376707376759%_
                                         _%$%hd376708376762%_
                                         _%$%tl376709376764%_
                                         _%$%e376710376767%_
                                         _%$%hd376711376770%_
                                         _%$%tl376712376772%_
                                         _%$%e376713376775%_
                                         _%$%hd376714376778%_
                                         _%$%tl376715376780%_
                                         _%$%e376716376783%_
                                         _%$%hd376717376786%_
                                         _%$%tl376718376788%_)
                                        (_%__kont386988386989%_))))
                                (_%__kont386988386989%_))
                            (_%__kont386988386989%_))
                        (_%__kont386988386989%_))))
                 (_%__match387063387064%_
                  (lambda (_%$%e376665376909%_
                           _%$%hd376666376912%_
                           _%$%tl376667376914%_
                           _%$%e376668376917%_
                           _%$%hd376669376920%_
                           _%$%tl376670376922%_
                           _%$%e376671376925%_
                           _%$%hd376672376928%_
                           _%$%tl376673376930%_
                           _%$%e376674376933%_
                           _%$%hd376675376936%_
                           _%$%tl376676376938%_
                           _%$%e376677376941%_
                           _%$%hd376678376944%_
                           _%$%tl376679376946%_
                           _%$%e376680376949%_
                           _%$%hd376681376952%_
                           _%$%tl376682376954%_
                           _%$%e376683376957%_
                           _%$%hd376684376960%_
                           _%$%tl376685376962%_
                           _%$%e376686376965%_
                           _%$%hd376687376968%_
                           _%$%tl376688376970%_
                           _%$%e376689376973%_
                           _%$%hd376690376976%_
                           _%$%tl376691376978%_
                           _%$%e376692376981%_
                           _%$%hd376693376984%_
                           _%$%tl376694376986%_)
                    (let ((_%$%g376662376989%_ _%$%hd376693376984%_)
                          (_%$%g376663376990%_ _%$%hd376690376976%_)
                          (_%$%g376664376991%_ _%$%hd376678376944%_))
                      (if (let ()
                            (##fast-call gx#identifier? _%$%g376664376991%_))
                          (_%__kont386984386985%_
                           _%$%g376662376989%_
                           _%$%g376663376990%_
                           _%$%g376664376991%_)
                          (_%__match387113387114%_
                           _%$%e376665376909%_
                           _%$%hd376666376912%_
                           _%$%tl376667376914%_
                           _%$%e376668376917%_
                           _%$%hd376669376920%_
                           _%$%tl376670376922%_
                           _%$%e376671376925%_
                           _%$%hd376672376928%_
                           _%$%tl376673376930%_
                           _%$%e376674376933%_
                           _%$%hd376675376936%_
                           _%$%tl376676376938%_
                           _%$%e376677376941%_
                           _%$%hd376678376944%_
                           _%$%tl376679376946%_
                           _%$%e376680376949%_
                           _%$%hd376681376952%_
                           _%$%tl376682376954%_
                           _%$%e376692376981%_
                           _%$%hd376693376984%_
                           _%$%tl376694376986%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx386982386983%_))
                (let ((_%$%e376665376909%_
                       (let () (##fast-call gx#stx-e _%__stx386982386983%_))))
                  (let ((_%$%tl376667376914%_ (##cdr _%$%e376665376909%_))
                        (_%$%hd376666376912%_ (##car _%$%e376665376909%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl376667376914%_))
                        (let ((_%$%e376668376917%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl376667376914%_))))
                          (let ((_%$%tl376670376922%_
                                 (##cdr _%$%e376668376917%_))
                                (_%$%hd376669376920%_
                                 (##car _%$%e376668376917%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd376669376920%_))
                                (let ((_%$%e376671376925%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd376669376920%_))))
                                  (let ((_%$%tl376673376930%_
                                         (##cdr _%$%e376671376925%_))
                                        (_%$%hd376672376928%_
                                         (##car _%$%e376671376925%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd376672376928%_))
                                        (let ((_%$%e376674376933%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd376672376928%_))))
                                          (let ((_%$%tl376676376938%_
                                                 (##cdr _%$%e376674376933%_))
                                                (_%$%hd376675376936%_
                                                 (##car _%$%e376674376933%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd376675376936%_))
                                                (let ((_%$%e376677376941%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd376675376936%_))))
                                                  (let ((_%$%tl376679376946%_
                                                         (##cdr _%$%e376677376941%_))
                                                        (_%$%hd376678376944%_
                                                         (##car _%$%e376677376941%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl376679376946%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl376676376938%_))
                                                            (let ((_%$%e376680376949%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl376676376938%_))))
                      (let ((_%$%tl376682376954%_ (##cdr _%$%e376680376949%_))
                            (_%$%hd376681376952%_ (##car _%$%e376680376949%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd376681376952%_))
                            (let ((_%$%e376683376957%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd376681376952%_))))
                              (let ((_%$%tl376685376962%_
                                     (##cdr _%$%e376683376957%_))
                                    (_%$%hd376684376960%_
                                     (##car _%$%e376683376957%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd376684376960%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#lambda
                                           _%$%hd376684376960%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl376685376962%_))
                                            (let ((_%$%e376686376965%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl376685376962%_))))
                                              (let ((_%$%tl376688376970%_
                                                     (##cdr _%$%e376686376965%_))
                                                    (_%$%hd376687376968%_
                                                     (##car _%$%e376686376965%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl376688376970%_))
                                                    (let ((_%$%e376689376973%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl376688376970%_))))
                                                      (let ((_%$%tl376691376978%_
                                                             (##cdr _%$%e376689376973%_))
                                                            (_%$%hd376690376976%_
                                                             (##car _%$%e376689376973%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl376691376978%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-null? _%$%tl376682376954%_))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl376673376930%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl376670376922%_))
                                (let ((_%$%e376692376981%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl376670376922%_))))
                                  (let ((_%$%tl376694376986%_
                                         (##cdr _%$%e376692376981%_))
                                        (_%$%hd376693376984%_
                                         (##car _%$%e376692376981%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl376694376986%_))
                                        (_%__match387063387064%_
                                         _%$%e376665376909%_
                                         _%$%hd376666376912%_
                                         _%$%tl376667376914%_
                                         _%$%e376668376917%_
                                         _%$%hd376669376920%_
                                         _%$%tl376670376922%_
                                         _%$%e376671376925%_
                                         _%$%hd376672376928%_
                                         _%$%tl376673376930%_
                                         _%$%e376674376933%_
                                         _%$%hd376675376936%_
                                         _%$%tl376676376938%_
                                         _%$%e376677376941%_
                                         _%$%hd376678376944%_
                                         _%$%tl376679376946%_
                                         _%$%e376680376949%_
                                         _%$%hd376681376952%_
                                         _%$%tl376682376954%_
                                         _%$%e376683376957%_
                                         _%$%hd376684376960%_
                                         _%$%tl376685376962%_
                                         _%$%e376686376965%_
                                         _%$%hd376687376968%_
                                         _%$%tl376688376970%_
                                         _%$%e376689376973%_
                                         _%$%hd376690376976%_
                                         _%$%tl376691376978%_
                                         _%$%e376692376981%_
                                         _%$%hd376693376984%_
                                         _%$%tl376694376986%_)
                                        (_%__kont386988386989%_))))
                                (_%__kont386988386989%_))
                            (_%__kont386988386989%_))
                        (_%__kont386988386989%_))
                    (_%__match387101387102%_
                     _%$%e376665376909%_
                     _%$%hd376666376912%_
                     _%$%tl376667376914%_
                     _%$%e376668376917%_
                     _%$%hd376669376920%_
                     _%$%tl376670376922%_
                     _%$%e376671376925%_
                     _%$%hd376672376928%_
                     _%$%tl376673376930%_
                     _%$%e376674376933%_
                     _%$%hd376675376936%_
                     _%$%tl376676376938%_
                     _%$%e376677376941%_
                     _%$%hd376678376944%_
                     _%$%tl376679376946%_
                     _%$%e376680376949%_
                     _%$%hd376681376952%_
                     _%$%tl376682376954%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match387101387102%_
                                                     _%$%e376665376909%_
                                                     _%$%hd376666376912%_
                                                     _%$%tl376667376914%_
                                                     _%$%e376668376917%_
                                                     _%$%hd376669376920%_
                                                     _%$%tl376670376922%_
                                                     _%$%e376671376925%_
                                                     _%$%hd376672376928%_
                                                     _%$%tl376673376930%_
                                                     _%$%e376674376933%_
                                                     _%$%hd376675376936%_
                                                     _%$%tl376676376938%_
                                                     _%$%e376677376941%_
                                                     _%$%hd376678376944%_
                                                     _%$%tl376679376946%_
                                                     _%$%e376680376949%_
                                                     _%$%hd376681376952%_
                                                     _%$%tl376682376954%_))))
                                            (_%__match387101387102%_
                                             _%$%e376665376909%_
                                             _%$%hd376666376912%_
                                             _%$%tl376667376914%_
                                             _%$%e376668376917%_
                                             _%$%hd376669376920%_
                                             _%$%tl376670376922%_
                                             _%$%e376671376925%_
                                             _%$%hd376672376928%_
                                             _%$%tl376673376930%_
                                             _%$%e376674376933%_
                                             _%$%hd376675376936%_
                                             _%$%tl376676376938%_
                                             _%$%e376677376941%_
                                             _%$%hd376678376944%_
                                             _%$%tl376679376946%_
                                             _%$%e376680376949%_
                                             _%$%hd376681376952%_
                                             _%$%tl376682376954%_))
                                        (_%__match387101387102%_
                                         _%$%e376665376909%_
                                         _%$%hd376666376912%_
                                         _%$%tl376667376914%_
                                         _%$%e376668376917%_
                                         _%$%hd376669376920%_
                                         _%$%tl376670376922%_
                                         _%$%e376671376925%_
                                         _%$%hd376672376928%_
                                         _%$%tl376673376930%_
                                         _%$%e376674376933%_
                                         _%$%hd376675376936%_
                                         _%$%tl376676376938%_
                                         _%$%e376677376941%_
                                         _%$%hd376678376944%_
                                         _%$%tl376679376946%_
                                         _%$%e376680376949%_
                                         _%$%hd376681376952%_
                                         _%$%tl376682376954%_))
                                    (_%__match387101387102%_
                                     _%$%e376665376909%_
                                     _%$%hd376666376912%_
                                     _%$%tl376667376914%_
                                     _%$%e376668376917%_
                                     _%$%hd376669376920%_
                                     _%$%tl376670376922%_
                                     _%$%e376671376925%_
                                     _%$%hd376672376928%_
                                     _%$%tl376673376930%_
                                     _%$%e376674376933%_
                                     _%$%hd376675376936%_
                                     _%$%tl376676376938%_
                                     _%$%e376677376941%_
                                     _%$%hd376678376944%_
                                     _%$%tl376679376946%_
                                     _%$%e376680376949%_
                                     _%$%hd376681376952%_
                                     _%$%tl376682376954%_))))
                            (_%__match387101387102%_
                             _%$%e376665376909%_
                             _%$%hd376666376912%_
                             _%$%tl376667376914%_
                             _%$%e376668376917%_
                             _%$%hd376669376920%_
                             _%$%tl376670376922%_
                             _%$%e376671376925%_
                             _%$%hd376672376928%_
                             _%$%tl376673376930%_
                             _%$%e376674376933%_
                             _%$%hd376675376936%_
                             _%$%tl376676376938%_
                             _%$%e376677376941%_
                             _%$%hd376678376944%_
                             _%$%tl376679376946%_
                             _%$%e376680376949%_
                             _%$%hd376681376952%_
                             _%$%tl376682376954%_))))
                    (_%__kont386988386989%_))
                (_%__kont386988386989%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont386988386989%_))))
                                        (_%__kont386988386989%_))))
                                (_%__kont386988386989%_))))
                        (_%__kont386988386989%_))))
                (_%__kont386988386989%_)))))))
  (define gxc#result-ascription-let%
    (lambda (_%self376614%_ _%stx376615%_)
      (let ((_%self376624%_ _%self376614%_))
        (gxc#__result-ascription-let% _%self376624%_ _%stx376615%_))))
  (define gxc#__result-ascription-if%
    (lambda (_%self376573%_ _%stx376574%_)
      (let* ((_%self376583%_ _%self376573%_)
             (_%self376595%_
              (##unchecked-structure-ref _%self376583%_ '1 '#f '#f))
             (_%stx376598%_ _%stx376574%_)
             (_%facts376601%_ '())
             (_%self376605%_ _%self376595%_))
        (gxc#__conditional-operand-type
         _%self376605%_
         _%stx376598%_
         _%facts376601%_))))
  (define gxc#result-ascription-if%
    (lambda (_%self376551%_ _%stx376552%_)
      (let ((_%self376561%_ _%self376551%_))
        (gxc#__result-ascription-if% _%self376561%_ _%stx376552%_))))
  (define gxc#optional-spine
    (lambda (_%stx376528%_ _%longer376529%_ _%shorter376530%_)
      (let ((_%$%_376531376533%_
             (##structure-instance-of? _%longer376529%_ 'gxc#!application::t)))
        (if _%$%_376531376533%_
            (let* ((_%_376537%_ _%$%_376531376533%_)
                   (_%$%rule376539376541%_
                    (let ((__tmp387799
                           (##structure-ref
                            _%longer376529%_
                            '2
                            gxc#!application::t
                            '#f)))
                      (##fast-call
                       gxc#structural-rule
                       __tmp387799
                       'spine-extension))))
              (if _%$%rule376539376541%_
                  (let* ((_%rule376543%_ _%$%rule376539376541%_)
                         (_%$%_376544376546%_
                          (eq? (cadr (##structure-ref
                                      _%longer376529%_
                                      '4
                                      gxc#!application::t
                                      '#f))
                               _%shorter376530%_)))
                    (if _%$%_376544376546%_
                        (let* ((_%_376548%_ _%$%_376544376546%_)
                               (__tmp387800 (car _%rule376543%_)))
                          (##fast-call
                           gxc#structural-view
                           _%stx376528%_
                           _%longer376529%_
                           __tmp387800))
                        '#f))
                  '#f))
            '#f))))
  (define gxc#__conditional-operand-type
    (lambda (_%self376390%_ _%stx376391%_ _%facts376392%_)
      (let* ((_%self376401%_ _%self376390%_)
             (_%$%g376413376434%_
              (lambda (_%$%g376414376431%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g376414376431%_))))
             (_%$%g376412376525%_
              (lambda (_%$%g376414376437%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g376414376437%_))
                    (let ((_%$%e376418376439%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g376414376437%_))))
                      (let ((_%$%hd376419376442%_ (##car _%$%e376418376439%_))
                            (_%$%tl376420376444%_ (##cdr _%$%e376418376439%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl376420376444%_))
                            (let ((_%$%e376421376447%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl376420376444%_))))
                              (let ((_%$%hd376422376450%_
                                     (##car _%$%e376421376447%_))
                                    (_%$%tl376423376452%_
                                     (##cdr _%$%e376421376447%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl376423376452%_))
                                    (let ((_%$%e376424376455%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl376423376452%_))))
                                      (let ((_%$%hd376425376458%_
                                             (##car _%$%e376424376455%_))
                                            (_%$%tl376426376460%_
                                             (##cdr _%$%e376424376455%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl376426376460%_))
                                            (let ((_%$%e376427376463%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl376426376460%_))))
                                              (let ((_%$%hd376428376466%_
                                                     (##car _%$%e376427376463%_))
                                                    (_%$%tl376429376468%_
                                                     (##cdr _%$%e376427376463%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl376429376468%_))
                                                    (let ((_g387801_
                                                           (let ((_%val376491%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ((__tmp387802
                                 (let ()
                                   (##fast-call
                                    unchecked-slot-ref
                                    _%self376401%_
                                    'split))))
                            (declare (not safe))
                            (__tmp387802
                             _%$%hd376422376450%_
                             _%facts376392%_))))
                     (if (and (##fx= (if (##values? _%val376491%_)
                                         (##values-length _%val376491%_)
                                         '1)
                                     '2)
                              (let ((_%val376496%_
                                     (let ()
                                       (##fast-call
                                        values-ref
                                        _%val376491%_
                                        '0))))
                                (or (not _%val376496%_)
                                    (let ()
                                      (##fast-call
                                       list-of?__1
                                       gxc#inference-proof?
                                       _%val376496%_))))
                              (let ((_%val376503%_
                                     (let ()
                                       (##fast-call
                                        values-ref
                                        _%val376491%_
                                        '1))))
                                (or (not _%val376503%_)
                                    (let ()
                                      (##fast-call
                                       list-of?__1
                                       gxc#inference-proof?
                                       _%val376503%_)))))
                         _%val376491%_
                         (begin
                           (let ()
                             (declare (not safe))
                             (raise-contract-violation-error
                              '"contract violation"
                              'context:
                              'gerbil/compiler/optimize-proof
                              'contract:
                              '((lambda (val)
                                  (and (fx= (values-count val) 2)
                                       ((lambda (val)
                                          (or (not val)
                                              ((lambda (val)
                                                 (and (true val)
                                                      (list-of?
                                                       inference-proof?
                                                       val)))
                                               val)))
                                        (values-ref val 0))
                                       ((lambda (val)
                                          (or (not val)
                                              ((lambda (val)
                                                 (and (true val)
                                                      (list-of?
                                                       inference-proof?
                                                       val)))
                                               val)))
                                        (values-ref val 1))))
                                val)
                              'value:
                              _%val376491%_))
                           '#!void)))))
              (begin
                #!void
                (let ((_%then376510%_ (##values-ref _g387801_ 0))
                      (_%else376511%_ (##values-ref _g387801_ 1)))
                  (let ((_%a376513%_
                         (if _%then376510%_
                             (gxc#path-operand-type
                              _%self376401%_
                              _%$%hd376425376458%_
                              _%then376510%_)
                             (let ((__obj387524
                                    (##structure gxc#!abort::t '#f)))
                               (let ()
                                 (##fast-call gxc#!abort:::init! __obj387524))
                               __obj387524)))
                        (_%b376514%_
                         (if _%else376511%_
                             (gxc#path-operand-type
                              _%self376401%_
                              _%$%hd376428376466%_
                              _%else376511%_)
                             (let ((__obj387525
                                    (##structure gxc#!abort::t '#f)))
                               (let ()
                                 (##fast-call gxc#!abort:::init! __obj387525))
                               __obj387525))))
                    (if _%a376513%_
                        (if _%b376514%_
                            (if (or (let ()
                                      (##fast-call
                                       gxc#structural-type?
                                       _%a376513%_))
                                    (let ()
                                      (##fast-call
                                       gxc#structural-type?
                                       _%b376514%_)))
                                (let ((_%$e376519%_
                                       (gxc#optional-spine
                                        _%stx376391%_
                                        _%a376513%_
                                        _%b376514%_)))
                                  (if _%$e376519%_
                                      _%$e376519%_
                                      (let ((_%$e376522%_
                                             (gxc#optional-spine
                                              _%stx376391%_
                                              _%b376514%_
                                              _%a376513%_)))
                                        (if _%$e376522%_
                                            _%$e376522%_
                                            (let ((__tmp387803
                                                   (cons _%a376513%_
                                                         (cons _%b376514%_
                                                               '()))))
                                              (##fast-call
                                               gxc#union-type
                                               __tmp387803))))))
                                (let ()
                                  (##fast-call
                                   gxc#greatest-common-type
                                   _%stx376391%_
                                   _%a376513%_
                                   _%b376514%_)))
                            '#f)
                        '#f)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g376413376434%_
                                                       _%$%g376414376437%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g376413376434%_
                                               _%$%g376414376437%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g376413376434%_
                                       _%$%g376414376437%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g376413376434%_ _%$%g376414376437%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g376413376434%_ _%$%g376414376437%_))))))
        (declare (not safe))
        (_%$%g376412376525%_ _%stx376391%_))))
  (define gxc#conditional-operand-type
    (lambda (_%self376367%_ _%stx376368%_ _%facts376369%_)
      (let ((_%self376378%_ _%self376367%_))
        (gxc#__conditional-operand-type
         _%self376378%_
         _%stx376368%_
         _%facts376369%_))))
  (define gxc#result-operand-type
    (lambda (_%context376287%_ _%expr376288%_)
      (let* ((_%type376290%_
              (let ()
                (##fast-call gxc#apply-basic-expression-type _%expr376288%_)))
             (_%__stx387116387117%_ _%expr376288%_)
             (_%$%g376293376309%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx387116387117%_)))))
        (let ((_%__kont387118387119%_
               (lambda (_%$%g376295376345%_)
                 (let ((_%$e376361%_
                        (gxc#result-lambda-type
                         _%context376287%_
                         (let ()
                           (##fast-call
                            gxc#procedure-operand-type
                            _%expr376288%_
                            _%type376290%_))
                         _%$%g376295376345%_)))
                   (if _%$e376361%_ _%$e376361%_ _%type376290%_))))
              (_%__kont387120387121%_ (lambda () _%type376290%_)))
          (if (let () (##fast-call gx#stx-pair? _%__stx387116387117%_))
              (let ((_%$%e376296376321%_
                     (let () (##fast-call gx#stx-e _%__stx387116387117%_))))
                (let ((_%$%tl376298376326%_ (##cdr _%$%e376296376321%_))
                      (_%$%hd376297376324%_ (##car _%$%e376296376321%_)))
                  (if (let ()
                        (##fast-call gx#identifier? _%$%hd376297376324%_))
                      (if (let ()
                            (##fast-call
                             gx#stx-eq?
                             '%#lambda
                             _%$%hd376297376324%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl376298376326%_))
                              (let ((_%$%e376299376329%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl376298376326%_))))
                                (let ((_%$%tl376301376334%_
                                       (##cdr _%$%e376299376329%_))
                                      (_%$%hd376300376332%_
                                       (##car _%$%e376299376329%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl376301376334%_))
                                      (let ((_%$%e376302376337%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl376301376334%_))))
                                        (let ((_%$%tl376304376342%_
                                               (##cdr _%$%e376302376337%_))
                                              (_%$%hd376303376340%_
                                               (##car _%$%e376302376337%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl376304376342%_))
                                              (_%__kont387118387119%_
                                               _%$%hd376303376340%_)
                                              (_%__kont387120387121%_))))
                                      (_%__kont387120387121%_))))
                              (_%__kont387120387121%_))
                          (_%__kont387120387121%_))
                      (_%__kont387120387121%_))))
              (_%__kont387120387121%_))))))
  (define gxc#__result-ascription-call%
    (lambda (_%self376164%_ _%stx376165%_)
      (let* ((_%self376174%_ _%self376164%_)
             (_%__stx387148387149%_ _%stx376165%_)
             (_%$%g376187376207%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx387148387149%_)))))
        (let ((_%__kont387150387151%_
               (lambda (_%$%g376189376251%_ _%$%g376190376252%_)
                 (let ((_%$e376274%_
                        (let ((__tmp387804
                               (lambda (_%$%g376269376271%_)
                                 (gxc#result-operand-type
                                  (##unchecked-structure-ref
                                   _%self376174%_
                                   '1
                                   '#f
                                   '#f)
                                  _%$%g376269376271%_))))
                          (##fast-call
                           gxc#declared-call-result__%
                           _%$%g376190376252%_
                           _%$%g376189376251%_
                           __tmp387804))))
                   (if _%$e376274%_
                       _%$e376274%_
                       (let ((_%$e376281%_
                              (if (let ()
                                    (##fast-call
                                     gxc#mutable-binding?
                                     _%$%g376190376252%_))
                                  '#f
                                  (let ((__tmp387805
                                         (lambda (_%$%g376276376278%_)
                                           (gxc#path-operand-type
                                            (##unchecked-structure-ref
                                             _%self376174%_
                                             '1
                                             '#f
                                             '#f)
                                            _%$%g376276376278%_
                                            '()))))
                                    (##fast-call
                                     gxc#apply-call-result-rule__%
                                     _%stx376165%_
                                     _%$%g376190376252%_
                                     _%$%g376189376251%_
                                     __tmp387805)))))
                         (if _%$e376281%_
                             _%$e376281%_
                             (let ()
                               (##fast-call
                                gxc#fresh-operand-type
                                _%$%g376190376252%_
                                _%$%g376189376251%_
                                gxc#soft-operand-type))))))))
              (_%__kont387152387153%_ (lambda () '#f)))
          (if (let () (##fast-call gx#stx-pair? _%__stx387148387149%_))
              (let ((_%$%e376191376219%_
                     (let () (##fast-call gx#stx-e _%__stx387148387149%_))))
                (let ((_%$%tl376193376224%_ (##cdr _%$%e376191376219%_))
                      (_%$%hd376192376222%_ (##car _%$%e376191376219%_)))
                  (if (let () (##fast-call gx#stx-pair? _%$%tl376193376224%_))
                      (let ((_%$%e376194376227%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl376193376224%_))))
                        (let ((_%$%tl376196376232%_
                               (##cdr _%$%e376194376227%_))
                              (_%$%hd376195376230%_
                               (##car _%$%e376194376227%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%hd376195376230%_))
                              (let ((_%$%e376197376235%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%hd376195376230%_))))
                                (let ((_%$%tl376199376240%_
                                       (##cdr _%$%e376197376235%_))
                                      (_%$%hd376198376238%_
                                       (##car _%$%e376197376235%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd376198376238%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#ref
                                             _%$%hd376198376238%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl376199376240%_))
                                              (let ((_%$%e376200376243%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl376199376240%_))))
                                                (let ((_%$%tl376202376248%_
                                                       (##cdr _%$%e376200376243%_))
                                                      (_%$%hd376201376246%_
                                                       (##car _%$%e376200376243%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl376202376248%_))
                                                      (_%__kont387150387151%_
                                                       _%$%tl376196376232%_
                                                       _%$%hd376201376246%_)
                                                      (_%__kont387152387153%_))))
                                              (_%__kont387152387153%_))
                                          (_%__kont387152387153%_))
                                      (_%__kont387152387153%_))))
                              (_%__kont387152387153%_))))
                      (_%__kont387152387153%_))))
              (_%__kont387152387153%_))))))
  (define gxc#result-ascription-call%
    (lambda (_%self376142%_ _%stx376143%_)
      (let ((_%self376152%_ _%self376142%_))
        (gxc#__result-ascription-call% _%self376152%_ _%stx376143%_))))
  (define gxc#__result-ascription-annotation%
    (lambda (_%self375926%_ _%stx375927%_)
      (let* ((_%self375936%_ _%self375926%_)
             (_%__stx387186387187%_ _%stx375927%_)
             (_%$%g375950375992%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx387186387187%_)))))
        (let ((_%__kont387188387189%_
               (lambda (_%$%g375952376126%_)
                 (gxc#loop-construction-type__0
                  (##unchecked-structure-ref _%self375936%_ '1 '#f '#f)
                  _%$%g375952376126%_)))
              (_%__kont387190387191%_
               (lambda (_%$%g375962376080%_)
                 (let ((__tmp387806
                        (cons (let ()
                                (##fast-call gx#datum->syntax__0 '#f '@type))
                              (cons _%$%g375962376080%_ '()))))
                   (##fast-call
                    gxc#basic-expression-type-annotation-typedecl
                    _%stx375927%_
                    __tmp387806))))
              (_%__kont387192387193%_
               (lambda (_%$%g375978376021%_)
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self375936%_
                    _%$%g375978376021%_)))))
          (let* ((_%__match387267387268%_
                  (lambda (_%$%e375979375997%_
                           _%$%hd375980376000%_
                           _%$%tl375981376002%_
                           _%$%e375982376005%_
                           _%$%hd375983376008%_
                           _%$%tl375984376010%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl375984376010%_))
                        (let ((_%$%e375985376013%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl375984376010%_))))
                          (let ((_%$%tl375987376018%_
                                 (##cdr _%$%e375985376013%_))
                                (_%$%hd375986376016%_
                                 (##car _%$%e375985376013%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl375987376018%_))
                                (_%__kont387192387193%_ _%$%hd375986376016%_)
                                (let ()
                                  (declare (not safe))
                                  (_%$%g375950375992%_)))))
                        (let () (declare (not safe)) (_%$%g375950375992%_)))))
                 (_%__match387229387230%_
                  (lambda (_%$%e375963376040%_
                           _%$%hd375964376043%_
                           _%$%tl375965376045%_
                           _%$%e375966376048%_
                           _%$%hd375967376051%_
                           _%$%tl375968376053%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd375967376051%_))
                        (let ((_%$%e375969376056%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd375967376051%_))))
                          (let ((_%$%tl375971376061%_
                                 (##cdr _%$%e375969376056%_))
                                (_%$%hd375970376059%_
                                 (##car _%$%e375969376056%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#identifier?
                                   _%$%hd375970376059%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '@type
                                       _%$%hd375970376059%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl375971376061%_))
                                        (let ((_%$%e375972376064%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl375971376061%_))))
                                          (let ((_%$%tl375974376069%_
                                                 (##cdr _%$%e375972376064%_))
                                                (_%$%hd375973376067%_
                                                 (##car _%$%e375972376064%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl375974376069%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl375968376053%_))
                                                    (let ((_%$%e375975376072%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl375968376053%_))))
                                                      (let ((_%$%tl375977376077%_
                                                             (##cdr _%$%e375975376072%_))
                                                            (_%$%hd375976376075%_
                                                             (##car _%$%e375975376072%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl375977376077%_))
                                                            (_%__kont387190387191%_
                                                             _%$%hd375973376067%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%g375950375992%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g375950375992%_)))
                                                (_%__match387267387268%_
                                                 _%$%e375963376040%_
                                                 _%$%hd375964376043%_
                                                 _%$%tl375965376045%_
                                                 _%$%e375966376048%_
                                                 _%$%hd375967376051%_
                                                 _%$%tl375968376053%_))))
                                        (_%__match387267387268%_
                                         _%$%e375963376040%_
                                         _%$%hd375964376043%_
                                         _%$%tl375965376045%_
                                         _%$%e375966376048%_
                                         _%$%hd375967376051%_
                                         _%$%tl375968376053%_))
                                    (_%__match387267387268%_
                                     _%$%e375963376040%_
                                     _%$%hd375964376043%_
                                     _%$%tl375965376045%_
                                     _%$%e375966376048%_
                                     _%$%hd375967376051%_
                                     _%$%tl375968376053%_))
                                (_%__match387267387268%_
                                 _%$%e375963376040%_
                                 _%$%hd375964376043%_
                                 _%$%tl375965376045%_
                                 _%$%e375966376048%_
                                 _%$%hd375967376051%_
                                 _%$%tl375968376053%_))))
                        (_%__match387267387268%_
                         _%$%e375963376040%_
                         _%$%hd375964376043%_
                         _%$%tl375965376045%_
                         _%$%e375966376048%_
                         _%$%hd375967376051%_
                         _%$%tl375968376053%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx387186387187%_))
                (let ((_%$%e375953376102%_
                       (let () (##fast-call gx#stx-e _%__stx387186387187%_))))
                  (let ((_%$%tl375955376107%_ (##cdr _%$%e375953376102%_))
                        (_%$%hd375954376105%_ (##car _%$%e375953376102%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl375955376107%_))
                        (let ((_%$%e375956376110%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl375955376107%_))))
                          (let ((_%$%tl375958376115%_
                                 (##cdr _%$%e375956376110%_))
                                (_%$%hd375957376113%_
                                 (##car _%$%e375956376110%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#identifier?
                                   _%$%hd375957376113%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '@loop
                                       _%$%hd375957376113%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl375958376115%_))
                                        (let ((_%$%e375959376118%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl375958376115%_))))
                                          (let ((_%$%tl375961376123%_
                                                 (##cdr _%$%e375959376118%_))
                                                (_%$%hd375960376121%_
                                                 (##car _%$%e375959376118%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl375961376123%_))
                                                (_%__kont387188387189%_
                                                 _%$%hd375960376121%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g375950375992%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g375950375992%_)))
                                    (_%__match387267387268%_
                                     _%$%e375953376102%_
                                     _%$%hd375954376105%_
                                     _%$%tl375955376107%_
                                     _%$%e375956376110%_
                                     _%$%hd375957376113%_
                                     _%$%tl375958376115%_))
                                (_%__match387229387230%_
                                 _%$%e375953376102%_
                                 _%$%hd375954376105%_
                                 _%$%tl375955376107%_
                                 _%$%e375956376110%_
                                 _%$%hd375957376113%_
                                 _%$%tl375958376115%_))))
                        (let () (declare (not safe)) (_%$%g375950375992%_)))))
                (let () (declare (not safe)) (_%$%g375950375992%_))))))))
  (define gxc#result-ascription-annotation%
    (lambda (_%self375904%_ _%stx375905%_)
      (let ((_%self375914%_ _%self375904%_))
        (gxc#__result-ascription-annotation% _%self375914%_ _%stx375905%_))))
  (define gxc#__proof-operand-context
    (lambda (_%self375817%_ _%operands375818%_)
      (let* ((_%self375827%_ _%self375817%_)
             (_%entry375842%_
              (let ((_%$e375839%_
                     (let ()
                       (##fast-call
                        unchecked-slot-ref
                        _%self375827%_
                        'facts))))
                (if _%$e375839%_ _%$e375839%_ '())))
             (_%facts375860%_
              (if (let ()
                    (##fast-call
                     andmap__0
                     gxc#atomic-operand?
                     _%operands375818%_))
                  _%entry375842%_
                  (let* ((_%context375844%_ _%self375827%_)
                         (_%facts375847%_ _%entry375842%_)
                         (_%context375851%_ _%context375844%_))
                    (gxc#__before-opaque-operation
                     _%context375851%_
                     _%facts375847%_))))
             (_%self375863%_ _%self375827%_)
             (_%facts375894%_
              (let ((__tmp387809
                     (let ()
                       (##fast-call
                        unchecked-slot-ref
                        _%self375827%_
                        'effects)))
                    (__tmp387807
                     (lambda (_%policy375866%_)
                       (let ((__tmp387808
                              (lambda (_%$%g375867375869%_)
                                (let* ((_%stx375872%_ _%$%g375867375869%_)
                                       (_%policy375875%_ _%policy375866%_)
                                       (_%policy375882%_
                                        (let ((_%val375879%_ _%policy375875%_))
                                          (if (##structure-direct-instance-of?
                                               _%val375879%_
                                               'gxc#proof-effect::t)
                                              _%val375879%_
                                              (begin
                                                (let ()
                                                  (declare (not safe))
                                                  (raise-contract-violation-error
                                                   '"contract violation"
                                                   'context:
                                                   'gerbil/compiler/optimize-proof
                                                   'contract:
                                                   '(proof-effect? val)
                                                   'value:
                                                   _%val375879%_))
                                                '#!void)))))
                                  (##fast-call
                                   gxc#__apply-mentions-effect__%
                                   '#f
                                   _%policy375882%_
                                   _%stx375872%_)))))
                         (##fast-call
                          ormap__0
                          __tmp387808
                          _%operands375818%_)))))
                (##fast-call
                 gxc#invalidate-proof-facts
                 _%facts375860%_
                 __tmp387809
                 __tmp387807)))
             (_%self375898%_ _%self375863%_))
        (gxc#__with-proof-facts _%self375898%_ _%facts375894%_))))
  (define gxc#proof-operand-context
    (lambda (_%self375795%_ _%operands375796%_)
      (let ((_%self375805%_ _%self375795%_))
        (gxc#__proof-operand-context _%self375805%_ _%operands375796%_))))
  (define gxc#path-reference-type
    (lambda (_%id375698%_ _%facts375699%_ _%nominal?375700%_)
      (let ((_%$%name375701375703%_
             (let () (##fast-call gxc#proof-reference _%id375698%_))))
        (if _%$%name375701375703%_
            (let* ((_%name375705%_ _%$%name375701375703%_)
                   (_%source375707%_
                    (let ()
                      (##fast-call
                       gxc#proof-alias
                       _%name375705%_
                       _%facts375699%_)))
                   (__tmp387810
                    (lambda (_%p375709%_)
                      (let* ((_%$%g375710375730%_
                              (##direct-structure-ref
                               _%p375709%_
                               '1
                               gxc#inference-proof::t
                               '#f))
                             (_%$%else375713375738%_ (lambda () '#f)))
                        (let ((_%$%K375722375773%_
                               (lambda (_%type375770%_ _%id375771%_)
                                 (if (eq? _%id375771%_ _%source375707%_)
                                     _%type375770%_
                                     '#f)))
                              (_%$%K375715375745%_
                               (lambda (_%type375742%_ _%id375743%_)
                                 (if _%nominal?375700%_
                                     (if (eq? _%id375743%_ _%source375707%_)
                                         _%type375742%_
                                         '#f)
                                     '#f))))
                          (if (pair? _%$%g375710375730%_)
                              (let ((_%$%tl375724375778%_
                                     (##cdr _%$%g375710375730%_))
                                    (_%$%hd375723375776%_
                                     (##car _%$%g375710375730%_)))
                                (if (##eq? _%$%hd375723375776%_ 'product-shape)
                                    (if (pair? _%$%tl375724375778%_)
                                        (let ((_%$%tl375726375783%_
                                               (##cdr _%$%tl375724375778%_))
                                              (_%$%hd375725375781%_
                                               (##car _%$%tl375724375778%_)))
                                          (if (pair? _%$%tl375726375783%_)
                                              (let ((_%$%tl375728375790%_
                                                     (##cdr _%$%tl375726375783%_))
                                                    (_%$%hd375727375788%_
                                                     (##car _%$%tl375726375783%_)))
                                                (if (null? _%$%tl375728375790%_)
                                                    (let ((_%id375786%_
                                                           _%$%hd375725375781%_)
                                                          (_%type375793%_
                                                           _%$%hd375727375788%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%K375722375773%_
                                                         _%type375793%_
                                                         _%id375786%_)))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else375713375738%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else375713375738%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else375713375738%_)))
                                    (if (##eq? _%$%hd375723375776%_
                                               'nominal-type)
                                        (if (pair? _%$%tl375724375778%_)
                                            (let ((_%$%tl375719375755%_
                                                   (##cdr _%$%tl375724375778%_))
                                                  (_%$%hd375718375753%_
                                                   (##car _%$%tl375724375778%_)))
                                              (if (pair? _%$%tl375719375755%_)
                                                  (let ((_%$%tl375721375762%_
                                                         (##cdr _%$%tl375719375755%_))
                                                        (_%$%hd375720375760%_
                                                         (##car _%$%tl375719375755%_)))
                                                    (if (null? _%$%tl375721375762%_)
                                                        (let ((_%id375758%_
                                                               _%$%hd375718375753%_)
                                                              (_%type375765%_
                                                               _%$%hd375720375760%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%K375715375745%_
                                                             _%type375765%_
                                                             _%id375758%_)))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%else375713375738%_))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else375713375738%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else375713375738%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else375713375738%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%else375713375738%_))))))))
              (##fast-call ormap__0 __tmp387810 _%facts375699%_))
            '#f))))
  (define gxc#projected-shape
    (lambda (_%expr375514%_ _%facts375515%_)
      (let* ((_%__stx387337387338%_ _%expr375514%_)
             (_%$%g375518375541%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx387337387338%_)))))
        (let ((_%__kont387339387340%_
               (lambda (_%$%g375520375593%_ _%$%g375521375594%_)
                 (let ((_%$%name375613375615%_
                        (let ()
                          (##fast-call
                           gxc#proof-operator
                           _%$%g375521375594%_))))
                   (if _%$%name375613375615%_
                       (let* ((_%name375617%_ _%$%name375613375615%_)
                              (_%$%decl375618375620%_
                               (let ()
                                 (##fast-call
                                  gxc#structural-rule
                                  _%name375617%_
                                  'project-path))))
                         (if _%$%decl375618375620%_
                             (let* ((_%decl375622%_ _%$%decl375618375620%_)
                                    (_%$%source375623375687%_
                                     (let* ((_%__stx387311387312%_
                                             _%$%g375520375593%_)
                                            (_%$%g375626375639%_
                                             (lambda ()
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%__stx387311387312%_)))))
                                       (let ((_%__kont387313387314%_
                                              (lambda (_%$%g375628375667%_)
                                                (gxc#path-reference-type
                                                 _%$%g375628375667%_
                                                 _%facts375515%_
                                                 '#f)))
                                             (_%__kont387315387316%_
                                              (lambda ()
                                                (gxc#projected-shape
                                                 _%$%g375520375593%_
                                                 _%facts375515%_))))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%__stx387311387312%_))
                                             (let ((_%$%e375629375651%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%__stx387311387312%_))))
                                               (let ((_%$%tl375631375656%_
                                                      (##cdr _%$%e375629375651%_))
                                                     (_%$%hd375630375654%_
                                                      (##car _%$%e375629375651%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#identifier?
                                                        _%$%hd375630375654%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-eq?
                                                            '%#ref
                                                            _%$%hd375630375654%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl375631375656%_))
                                                             (let ((_%$%e375632375659%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl375631375656%_))))
                       (let ((_%$%tl375634375664%_ (##cdr _%$%e375632375659%_))
                             (_%$%hd375633375662%_
                              (##car _%$%e375632375659%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl375634375664%_))
                             (_%__kont387313387314%_ _%$%hd375633375662%_)
                             (_%__kont387315387316%_))))
                     (_%__kont387315387316%_))
                 (_%__kont387315387316%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont387315387316%_))))
                                             (_%__kont387315387316%_))))))
                               (if _%$%source375623375687%_
                                   (let* ((_%source375689%_
                                           _%$%source375623375687%_)
                                          (__tmp387811
                                           (lambda (_%result375692%_
                                                    _%_375693%_)
                                             _%result375692%_)))
                                     (##fast-call
                                      gxc#project-path
                                      _%$%g375521375594%_
                                      _%decl375622%_
                                      _%source375689%_
                                      __tmp387811))
                                   '#f))
                             '#f))
                       '#f))))
              (_%__kont387341387342%_ (lambda () '#f)))
          (if (let () (##fast-call gx#stx-pair? _%__stx387337387338%_))
              (let ((_%$%e375522375553%_
                     (let () (##fast-call gx#stx-e _%__stx387337387338%_))))
                (let ((_%$%tl375524375558%_ (##cdr _%$%e375522375553%_))
                      (_%$%hd375523375556%_ (##car _%$%e375522375553%_)))
                  (if (let ()
                        (##fast-call gx#identifier? _%$%hd375523375556%_))
                      (if (let ()
                            (##fast-call
                             gx#stx-eq?
                             '%#call
                             _%$%hd375523375556%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl375524375558%_))
                              (let ((_%$%e375525375561%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl375524375558%_))))
                                (let ((_%$%tl375527375566%_
                                       (##cdr _%$%e375525375561%_))
                                      (_%$%hd375526375564%_
                                       (##car _%$%e375525375561%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%hd375526375564%_))
                                      (let ((_%$%e375528375569%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%hd375526375564%_))))
                                        (let ((_%$%tl375530375574%_
                                               (##cdr _%$%e375528375569%_))
                                              (_%$%hd375529375572%_
                                               (##car _%$%e375528375569%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#identifier?
                                                 _%$%hd375529375572%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-eq?
                                                     '%#ref
                                                     _%$%hd375529375572%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl375530375574%_))
                                                      (let ((_%$%e375531375577%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl375530375574%_))))
                                                        (let ((_%$%tl375533375582%_
                                                               (##cdr _%$%e375531375577%_))
                                                              (_%$%hd375532375580%_
                                                               (##car _%$%e375531375577%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl375533375582%_))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl375527375566%_))
                          (let ((_%$%e375534375585%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl375527375566%_))))
                            (let ((_%$%tl375536375590%_
                                   (##cdr _%$%e375534375585%_))
                                  (_%$%hd375535375588%_
                                   (##car _%$%e375534375585%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl375536375590%_))
                                  (_%__kont387339387340%_
                                   _%$%hd375535375588%_
                                   _%$%hd375532375580%_)
                                  (_%__kont387341387342%_))))
                          (_%__kont387341387342%_))
                      (_%__kont387341387342%_))))
              (_%__kont387341387342%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont387341387342%_))
                                              (_%__kont387341387342%_))))
                                      (_%__kont387341387342%_))))
                              (_%__kont387341387342%_))
                          (_%__kont387341387342%_))
                      (_%__kont387341387342%_))))
              (_%__kont387341387342%_))))))
  (define gxc#bind-projection
    (lambda (_%id375486%_ _%rhs375487%_ _%facts375488%_)
      (let ((_%$e375511%_
             (let ((_%$%_375489375491%_ (pair? _%facts375488%_)))
               (if _%$%_375489375491%_
                   (let* ((_%_375493%_ _%$%_375489375491%_)
                          (_%$%shape375494375496%_
                           (gxc#projected-shape
                            _%rhs375487%_
                            _%facts375488%_)))
                     (if _%$%shape375494375496%_
                         (let* ((_%shape375498%_ _%$%shape375494375496%_)
                                (_%$%_375499375501%_
                                 (let ()
                                   (##fast-call
                                    gxc#structural-type?
                                    _%shape375498%_))))
                           (if _%$%_375499375501%_
                               (let* ((_%_375503%_ _%$%_375499375501%_)
                                      (_%$%name375504375506%_
                                       (let ()
                                         (##fast-call
                                          gxc#proof-reference
                                          _%id375486%_))))
                                 (if _%$%name375504375506%_
                                     (let* ((_%name375508%_
                                             _%$%name375504375506%_)
                                            (__tmp387812
                                             (cons 'product-shape
                                                   (cons _%name375508%_
                                                         (cons _%shape375498%_
                                                               '())))))
                                       (##fast-call
                                        gxc#observe
                                        __tmp387812
                                        _%rhs375487%_
                                        _%facts375488%_))
                                     '#f))
                               '#f))
                         '#f))
                   '#f))))
        (if _%$e375511%_ _%$e375511%_ _%facts375488%_))))
  (define gxc#projection-operand-type
    (lambda (_%self375407%_ _%expr375408%_ _%facts375409%_)
      (let* ((_%type375411%_
              (gxc#path-operand-type
               _%self375407%_
               _%expr375408%_
               _%facts375409%_))
             (_%$e375483%_
              (if (##structure-instance-of? _%type375411%_ 'gxc#!class::t)
                  (let* ((_%__stx387387387388%_ _%expr375408%_)
                         (_%$%g375414375427%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx387387387388%_)))))
                    (let ((_%__kont387389387390%_
                           (lambda (_%$%g375416375455%_)
                             (let ((_%$%shape375468375470%_
                                    (gxc#path-reference-type
                                     _%$%g375416375455%_
                                     _%facts375409%_
                                     '#f)))
                               (if _%$%shape375468375470%_
                                   (let* ((_%shape375472%_
                                           _%$%shape375468375470%_)
                                          (_%$%group375473375475%_
                                           (let ()
                                             (##fast-call
                                              gxc#nonempty-spine-type
                                              _%expr375408%_
                                              _%shape375472%_))))
                                     (if _%$%group375473375475%_
                                         (let ((_%group375477%_
                                                _%$%group375473375475%_))
                                           (if (let ((__tmp387813
                                                      (##unchecked-structure-ref
                                                       _%group375477%_
                                                       '3
                                                       '#f
                                                       '#f)))
                                                 (##fast-call
                                                  gxc#!type-subtype?
                                                  _%type375411%_
                                                  __tmp387813))
                                               _%group375477%_
                                               '#f))
                                         '#f))
                                   '#f))))
                          (_%__kont387391387392%_ (lambda () '#f)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%__stx387387387388%_))
                          (let ((_%$%e375417375439%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%__stx387387387388%_))))
                            (let ((_%$%tl375419375444%_
                                   (##cdr _%$%e375417375439%_))
                                  (_%$%hd375418375442%_
                                   (##car _%$%e375417375439%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd375418375442%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#ref
                                         _%$%hd375418375442%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl375419375444%_))
                                          (let ((_%$%e375420375447%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl375419375444%_))))
                                            (let ((_%$%tl375422375452%_
                                                   (##cdr _%$%e375420375447%_))
                                                  (_%$%hd375421375450%_
                                                   (##car _%$%e375420375447%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl375422375452%_))
                                                  (_%__kont387389387390%_
                                                   _%$%hd375421375450%_)
                                                  (_%__kont387391387392%_))))
                                          (_%__kont387391387392%_))
                                      (_%__kont387391387392%_))
                                  (_%__kont387391387392%_))))
                          (_%__kont387391387392%_))))
                  '#f)))
        (if _%$e375483%_ _%$e375483%_ _%type375411%_))))
  (define gxc#path-operand-type
    (lambda (_%self375232%_ _%expr375233%_ _%facts375234%_)
      (let* ((_%__stx387413387414%_ _%expr375233%_)
             (_%$%g375239375265%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx387413387414%_)))))
        (let ((_%__kont387415387416%_
               (lambda (_%$%g375241375388%_)
                 (let ((_%$e375401%_
                        (gxc#loop-construction-type__0
                         _%self375232%_
                         _%$%g375241375388%_)))
                   (if _%$e375401%_
                       _%$e375401%_
                       (let ()
                         (##fast-call
                          gxc#soft-operand-type__0
                          _%expr375233%_))))))
              (_%__kont387417387418%_
               (lambda ()
                 (let* ((_%self375335%_ _%self375232%_)
                        (_%stx375338%_ _%expr375233%_)
                        (_%facts375341%_ _%facts375234%_)
                        (_%self375345%_ _%self375335%_))
                   (gxc#__conditional-operand-type
                    _%self375345%_
                    _%stx375338%_
                    _%facts375341%_))))
              (_%__kont387419387420%_
               (lambda (_%$%g375254375304%_)
                 (let ((_%$e375317%_
                        (gxc#path-reference-type
                         _%$%g375254375304%_
                         _%facts375234%_
                         '#t)))
                   (if _%$e375317%_
                       _%$e375317%_
                       (let ()
                         (##fast-call
                          gxc#soft-operand-type__0
                          _%expr375233%_))))))
              (_%__kont387421387422%_
               (lambda ()
                 (let ((_%$e375280%_
                        (let ((__tmp387815
                               (lambda (_%$%g375271375273%_)
                                 (gxc#path-operand-type
                                  _%self375232%_
                                  _%$%g375271375273%_
                                  _%facts375234%_)))
                              (__tmp387814
                               (lambda (_%$%g375275375277%_)
                                 (gxc#result-operand-type
                                  _%self375232%_
                                  _%$%g375275375277%_))))
                          (##fast-call
                           gxc#soft-operand-type__%
                           _%expr375233%_
                           __tmp387815
                           __tmp387814))))
                   (if _%$e375280%_
                       _%$e375280%_
                       (gxc#apply-result-ascription__%
                        '#f
                        _%self375232%_
                        _%expr375233%_))))))
          (let* ((_%__match387468387469%_
                  (lambda (_%$%e375255375288%_
                           _%$%hd375256375291%_
                           _%$%tl375257375293%_)
                    (if (let ()
                          (##fast-call gx#stx-eq? '%#ref _%$%hd375256375291%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl375257375293%_))
                            (let ((_%$%e375258375296%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl375257375293%_))))
                              (let ((_%$%tl375260375301%_
                                     (##cdr _%$%e375258375296%_))
                                    (_%$%hd375259375299%_
                                     (##car _%$%e375258375296%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl375260375301%_))
                                    (_%__kont387419387420%_
                                     _%$%hd375259375299%_)
                                    (_%__kont387421387422%_))))
                            (_%__kont387421387422%_))
                        (_%__kont387421387422%_))))
                 (_%__match387458387459%_
                  (lambda (_%$%e375251375325%_
                           _%$%hd375252375328%_
                           _%$%tl375253375330%_)
                    (if (let ()
                          (##fast-call gx#stx-eq? '%#if _%$%hd375252375328%_))
                        (_%__kont387417387418%_)
                        (_%__match387468387469%_
                         _%$%e375251375325%_
                         _%$%hd375252375328%_
                         _%$%tl375253375330%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx387413387414%_))
                (let ((_%$%e375242375364%_
                       (let () (##fast-call gx#stx-e _%__stx387413387414%_))))
                  (let ((_%$%tl375244375369%_ (##cdr _%$%e375242375364%_))
                        (_%$%hd375243375367%_ (##car _%$%e375242375364%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd375243375367%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#begin-annotation
                               _%$%hd375243375367%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl375244375369%_))
                                (let ((_%$%e375245375372%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl375244375369%_))))
                                  (let ((_%$%tl375247375377%_
                                         (##cdr _%$%e375245375372%_))
                                        (_%$%hd375246375375%_
                                         (##car _%$%e375245375372%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd375246375375%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@loop
                                               _%$%hd375246375375%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl375247375377%_))
                                                (let ((_%$%e375248375380%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl375247375377%_))))
                                                  (let ((_%$%tl375250375385%_
                                                         (##cdr _%$%e375248375380%_))
                                                        (_%$%hd375249375383%_
                                                         (##car _%$%e375248375380%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl375250375385%_))
                                                        (_%__kont387415387416%_
                                                         _%$%hd375249375383%_)
                                                        (_%__kont387421387422%_))))
                                                (_%__kont387421387422%_))
                                            (_%__kont387421387422%_))
                                        (_%__kont387421387422%_))))
                                (_%__kont387421387422%_))
                            (_%__match387458387459%_
                             _%$%e375242375364%_
                             _%$%hd375243375367%_
                             _%$%tl375244375369%_))
                        (_%__kont387421387422%_))))
                (_%__kont387421387422%_))))))))
