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
    (let ((__tmp388320 (list))
          (__tmp388319
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#indexed-family::t
       'indexed-family
       __tmp388320
       '(length kind predicate element literal-folder)
       __tmp388319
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
    (lambda (_%length386850%_
             _%kind386851%_
             _%predicate386852%_
             _%element386853%_
             _%literal-folder386854%_)
      (let* ((_%length386863%_ _%length386850%_)
             (_%kind386868%_ _%kind386851%_)
             (_%predicate386871%_ _%predicate386852%_)
             (_%element386874%_ _%element386853%_))
        (##structure
         gxc#indexed-family::t
         _%length386863%_
         _%kind386868%_
         _%predicate386871%_
         _%element386874%_
         _%literal-folder386854%_))))
  (define gxc#make-indexed-family
    (lambda (_%length386793%_
             _%kind386794%_
             _%predicate386795%_
             _%element386796%_
             _%literal-folder386797%_)
      (let* ((_%length386810%_
              (let ((_%val386807%_ _%length386793%_))
                (if (symbol? _%val386807%_)
                    _%val386807%_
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
                         _%val386807%_))
                      '#!void))))
             (_%kind386818%_
              (let ((_%val386815%_ _%kind386794%_))
                (if (symbol? _%val386815%_)
                    _%val386815%_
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
                         _%val386815%_))
                      '#!void))))
             (_%predicate386829%_
              (let ((_%val386821%_ _%predicate386795%_))
                (if (or (not _%val386821%_) (symbol? _%val386821%_))
                    _%val386821%_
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
                         _%val386821%_))
                      '#!void))))
             (_%element386840%_
              (let ((_%val386832%_ _%element386796%_))
                (if (or (not _%val386832%_) (symbol? _%val386832%_))
                    _%val386832%_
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
                         _%val386832%_))
                      '#!void)))))
        (gxc#__make-indexed-family
         _%length386810%_
         _%kind386818%_
         _%predicate386829%_
         _%element386840%_
         _%literal-folder386797%_))))
  (define gxc#__indexed-family-length-set!
    (lambda (_%$obj386768%_ _%length386769%_)
      (let* ((_%$obj386778%_ _%$obj386768%_)
             (_%length386783%_ _%length386769%_))
        (##unchecked-structure-set!
         _%$obj386778%_
         _%length386783%_
         '1
         '#f
         '#f))))
  (define gxc#indexed-family-length-set!
    (lambda (_%$obj386736%_ _%length386737%_)
      (let* ((_%$obj386750%_
              (let ((_%val386747%_ _%$obj386736%_))
                (if (##structure-direct-instance-of?
                     _%val386747%_
                     'gxc#indexed-family::t)
                    _%val386747%_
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
                         _%val386747%_))
                      '#!void))))
             (_%length386758%_
              (let ((_%val386755%_ _%length386737%_))
                (if (symbol? _%val386755%_)
                    _%val386755%_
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
                         _%val386755%_))
                      '#!void)))))
        (gxc#__indexed-family-length-set! _%$obj386750%_ _%length386758%_))))
  (define gxc#__indexed-family-kind-set!
    (lambda (_%$obj386711%_ _%kind386712%_)
      (let* ((_%$obj386721%_ _%$obj386711%_) (_%kind386726%_ _%kind386712%_))
        (##unchecked-structure-set!
         _%$obj386721%_
         _%kind386726%_
         '2
         '#f
         '#f))))
  (define gxc#indexed-family-kind-set!
    (lambda (_%$obj386679%_ _%kind386680%_)
      (let* ((_%$obj386693%_
              (let ((_%val386690%_ _%$obj386679%_))
                (if (##structure-direct-instance-of?
                     _%val386690%_
                     'gxc#indexed-family::t)
                    _%val386690%_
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
                         _%val386690%_))
                      '#!void))))
             (_%kind386701%_
              (let ((_%val386698%_ _%kind386680%_))
                (if (symbol? _%val386698%_)
                    _%val386698%_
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
                         _%val386698%_))
                      '#!void)))))
        (gxc#__indexed-family-kind-set! _%$obj386693%_ _%kind386701%_))))
  (define gxc#__indexed-family-predicate-set!
    (lambda (_%$obj386654%_ _%predicate386655%_)
      (let* ((_%$obj386664%_ _%$obj386654%_)
             (_%predicate386669%_ _%predicate386655%_))
        (##unchecked-structure-set!
         _%$obj386664%_
         _%predicate386669%_
         '3
         '#f
         '#f))))
  (define gxc#indexed-family-predicate-set!
    (lambda (_%$obj386617%_ _%predicate386618%_)
      (let* ((_%$obj386631%_
              (let ((_%val386628%_ _%$obj386617%_))
                (if (##structure-direct-instance-of?
                     _%val386628%_
                     'gxc#indexed-family::t)
                    _%val386628%_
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
                         _%val386628%_))
                      '#!void))))
             (_%predicate386644%_
              (let ((_%val386636%_ _%predicate386618%_))
                (if (or (not _%val386636%_) (symbol? _%val386636%_))
                    _%val386636%_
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
                         _%val386636%_))
                      '#!void)))))
        (gxc#__indexed-family-predicate-set!
         _%$obj386631%_
         _%predicate386644%_))))
  (define gxc#__indexed-family-element-set!
    (lambda (_%$obj386592%_ _%element386593%_)
      (let* ((_%$obj386602%_ _%$obj386592%_)
             (_%element386607%_ _%element386593%_))
        (##unchecked-structure-set!
         _%$obj386602%_
         _%element386607%_
         '4
         '#f
         '#f))))
  (define gxc#indexed-family-element-set!
    (lambda (_%$obj386554%_ _%element386556%_)
      (let* ((_%$obj386569%_
              (let ((_%val386566%_ _%$obj386554%_))
                (if (##structure-direct-instance-of?
                     _%val386566%_
                     'gxc#indexed-family::t)
                    _%val386566%_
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
                         _%val386566%_))
                      '#!void))))
             (_%element386582%_
              (let ((_%val386574%_ _%element386556%_))
                (if (or (not _%val386574%_) (symbol? _%val386574%_))
                    _%val386574%_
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
                         _%val386574%_))
                      '#!void)))))
        (gxc#__indexed-family-element-set! _%$obj386569%_ _%element386582%_))))
  (define gxc#indexed-operation::t
    (let ((__tmp388322 (list))
          (__tmp388321
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#indexed-operation::t
       'indexed-operation
       __tmp388322
       '(unchecked family setter?)
       __tmp388321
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
    (lambda (_%unchecked386525%_ _%family386526%_ _%setter?386527%_)
      (let* ((_%unchecked386536%_ _%unchecked386525%_)
             (_%family386541%_ _%family386526%_)
             (_%setter?386544%_ _%setter?386527%_))
        (##structure
         gxc#indexed-operation::t
         _%unchecked386536%_
         _%family386541%_
         _%setter?386544%_))))
  (define gxc#make-indexed-operation
    (lambda (_%unchecked386487%_ _%family386488%_ _%setter?386489%_)
      (let* ((_%unchecked386501%_
              (let ((_%val386498%_ _%unchecked386487%_))
                (if (symbol? _%val386498%_)
                    _%val386498%_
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
                         _%val386498%_))
                      '#!void))))
             (_%family386509%_
              (let ((_%val386506%_ _%family386488%_))
                (if (##structure-direct-instance-of?
                     _%val386506%_
                     'gxc#indexed-family::t)
                    _%val386506%_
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
                         _%val386506%_))
                      '#!void))))
             (_%setter?386515%_
              (let ((_%val386512%_ _%setter?386489%_))
                (if (boolean? _%val386512%_)
                    _%val386512%_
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
                         _%val386512%_))
                      '#!void)))))
        (gxc#__make-indexed-operation
         _%unchecked386501%_
         _%family386509%_
         _%setter?386515%_))))
  (define gxc#__indexed-operation-unchecked-set!
    (lambda (_%$obj386462%_ _%unchecked386463%_)
      (let* ((_%$obj386472%_ _%$obj386462%_)
             (_%unchecked386477%_ _%unchecked386463%_))
        (##unchecked-structure-set!
         _%$obj386472%_
         _%unchecked386477%_
         '1
         '#f
         '#f))))
  (define gxc#indexed-operation-unchecked-set!
    (lambda (_%$obj386430%_ _%unchecked386431%_)
      (let* ((_%$obj386444%_
              (let ((_%val386441%_ _%$obj386430%_))
                (if (##structure-direct-instance-of?
                     _%val386441%_
                     'gxc#indexed-operation::t)
                    _%val386441%_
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
                         _%val386441%_))
                      '#!void))))
             (_%unchecked386452%_
              (let ((_%val386449%_ _%unchecked386431%_))
                (if (symbol? _%val386449%_)
                    _%val386449%_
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
                         _%val386449%_))
                      '#!void)))))
        (gxc#__indexed-operation-unchecked-set!
         _%$obj386444%_
         _%unchecked386452%_))))
  (define gxc#__indexed-operation-family-set!
    (lambda (_%$obj386405%_ _%family386406%_)
      (let* ((_%$obj386415%_ _%$obj386405%_)
             (_%family386420%_ _%family386406%_))
        (##unchecked-structure-set!
         _%$obj386415%_
         _%family386420%_
         '2
         '#f
         '#f))))
  (define gxc#indexed-operation-family-set!
    (lambda (_%$obj386373%_ _%family386374%_)
      (let* ((_%$obj386387%_
              (let ((_%val386384%_ _%$obj386373%_))
                (if (##structure-direct-instance-of?
                     _%val386384%_
                     'gxc#indexed-operation::t)
                    _%val386384%_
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
                         _%val386384%_))
                      '#!void))))
             (_%family386395%_
              (let ((_%val386392%_ _%family386374%_))
                (if (##structure-direct-instance-of?
                     _%val386392%_
                     'gxc#indexed-family::t)
                    _%val386392%_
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
                         _%val386392%_))
                      '#!void)))))
        (gxc#__indexed-operation-family-set!
         _%$obj386387%_
         _%family386395%_))))
  (define gxc#__indexed-operation-setter?-set!
    (lambda (_%$obj386348%_ _%setter?386349%_)
      (let* ((_%$obj386358%_ _%$obj386348%_)
             (_%setter?386363%_ _%setter?386349%_))
        (##unchecked-structure-set!
         _%$obj386358%_
         _%setter?386363%_
         '3
         '#f
         '#f))))
  (define gxc#indexed-operation-setter?-set!
    (lambda (_%$obj386315%_ _%setter?386317%_)
      (let* ((_%$obj386330%_
              (let ((_%val386327%_ _%$obj386315%_))
                (if (##structure-direct-instance-of?
                     _%val386327%_
                     'gxc#indexed-operation::t)
                    _%val386327%_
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
                         _%val386327%_))
                      '#!void))))
             (_%setter?386338%_
              (let ((_%val386335%_ _%setter?386317%_))
                (if (boolean? _%val386335%_)
                    _%val386335%_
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
                         _%val386335%_))
                      '#!void)))))
        (gxc#__indexed-operation-setter?-set!
         _%$obj386330%_
         _%setter?386338%_))))
  (define gxc#indexed-operations::t
    (let ((__tmp388324 (list))
          (__tmp388323
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#indexed-operations::t
       'indexed-operations
       __tmp388324
       '(calls lengths
               constructors
               results
               arguments
               stores
               store-relations
               queries
               result-operations)
       __tmp388323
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
    (lambda (_%calls386265%_
             _%lengths386266%_
             _%constructors386267%_
             _%results386268%_
             _%arguments386269%_
             _%stores386270%_
             _%store-relations386271%_
             _%queries386272%_
             _%result-operations386273%_)
      (let* ((_%calls386282%_ _%calls386265%_)
             (_%lengths386287%_ _%lengths386266%_)
             (_%constructors386290%_ _%constructors386267%_)
             (_%results386293%_ _%results386268%_)
             (_%arguments386296%_ _%arguments386269%_)
             (_%stores386299%_ _%stores386270%_)
             (_%queries386302%_ _%queries386272%_)
             (_%result-operations386305%_ _%result-operations386273%_))
        (##structure
         gxc#indexed-operations::t
         _%calls386282%_
         _%lengths386287%_
         _%constructors386290%_
         _%results386293%_
         _%arguments386296%_
         _%stores386299%_
         _%store-relations386271%_
         _%queries386302%_
         _%result-operations386305%_))))
  (define gxc#make-indexed-operations
    (lambda (_%calls386214%_
             _%lengths386215%_
             _%constructors386216%_
             _%results386217%_
             _%arguments386218%_
             _%stores386219%_
             _%store-relations386220%_
             _%queries386222%_
             _%result-operations386223%_)
      (let* ((_%calls386232%_
              (let ((_g388276_ _%calls386214%_))
                (if (##structure-direct-instance-of? _g388276_ 'HashTable::t)
                    _g388276_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g388276_)))))
             (_%lengths386237%_
              (let ((_g388277_ _%lengths386215%_))
                (if (##structure-direct-instance-of? _g388277_ 'HashTable::t)
                    _g388277_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g388277_)))))
             (_%constructors386240%_
              (let ((_g388278_ _%constructors386216%_))
                (if (##structure-direct-instance-of? _g388278_ 'HashTable::t)
                    _g388278_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g388278_)))))
             (_%results386243%_
              (let ((_g388279_ _%results386217%_))
                (if (##structure-direct-instance-of? _g388279_ 'HashTable::t)
                    _g388279_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g388279_)))))
             (_%arguments386246%_
              (let ((_g388280_ _%arguments386218%_))
                (if (##structure-direct-instance-of? _g388280_ 'HashTable::t)
                    _g388280_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g388280_)))))
             (_%stores386249%_
              (let ((_g388281_ _%stores386219%_))
                (if (##structure-direct-instance-of? _g388281_ 'HashTable::t)
                    _g388281_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g388281_)))))
             (_%queries386252%_
              (let ((_g388282_ _%queries386222%_))
                (if (##structure-direct-instance-of? _g388282_ 'HashTable::t)
                    _g388282_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g388282_)))))
             (_%result-operations386255%_
              (let ((_g388283_ _%result-operations386223%_))
                (if (##structure-direct-instance-of? _g388283_ 'HashTable::t)
                    _g388283_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g388283_))))))
        (gxc#__make-indexed-operations
         _%calls386232%_
         _%lengths386237%_
         _%constructors386240%_
         _%results386243%_
         _%arguments386246%_
         _%stores386249%_
         _%store-relations386220%_
         _%queries386252%_
         _%result-operations386255%_))))
  (define gxc#__indexed-operations-calls-set!
    (lambda (_%$obj386189%_ _%calls386190%_)
      (let* ((_%$obj386199%_ _%$obj386189%_) (_%calls386204%_ _%calls386190%_))
        (##unchecked-structure-set!
         _%$obj386199%_
         _%calls386204%_
         '1
         '#f
         '#f))))
  (define gxc#indexed-operations-calls-set!
    (lambda (_%$obj386160%_ _%calls386161%_)
      (let* ((_%$obj386174%_
              (let ((_%val386171%_ _%$obj386160%_))
                (if (##structure-direct-instance-of?
                     _%val386171%_
                     'gxc#indexed-operations::t)
                    _%val386171%_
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
                         _%val386171%_))
                      '#!void))))
             (_%calls386179%_
              (let ((_g388284_ _%calls386161%_))
                (if (##structure-direct-instance-of? _g388284_ 'HashTable::t)
                    _g388284_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g388284_))))))
        (gxc#__indexed-operations-calls-set! _%$obj386174%_ _%calls386179%_))))
  (define gxc#__indexed-operations-lengths-set!
    (lambda (_%$obj386135%_ _%lengths386136%_)
      (let* ((_%$obj386145%_ _%$obj386135%_)
             (_%lengths386150%_ _%lengths386136%_))
        (##unchecked-structure-set!
         _%$obj386145%_
         _%lengths386150%_
         '2
         '#f
         '#f))))
  (define gxc#indexed-operations-lengths-set!
    (lambda (_%$obj386106%_ _%lengths386107%_)
      (let* ((_%$obj386120%_
              (let ((_%val386117%_ _%$obj386106%_))
                (if (##structure-direct-instance-of?
                     _%val386117%_
                     'gxc#indexed-operations::t)
                    _%val386117%_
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
                         _%val386117%_))
                      '#!void))))
             (_%lengths386125%_
              (let ((_g388285_ _%lengths386107%_))
                (if (##structure-direct-instance-of? _g388285_ 'HashTable::t)
                    _g388285_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g388285_))))))
        (gxc#__indexed-operations-lengths-set!
         _%$obj386120%_
         _%lengths386125%_))))
  (define gxc#__indexed-operations-constructors-set!
    (lambda (_%$obj386081%_ _%constructors386082%_)
      (let* ((_%$obj386091%_ _%$obj386081%_)
             (_%constructors386096%_ _%constructors386082%_))
        (##unchecked-structure-set!
         _%$obj386091%_
         _%constructors386096%_
         '3
         '#f
         '#f))))
  (define gxc#indexed-operations-constructors-set!
    (lambda (_%$obj386052%_ _%constructors386053%_)
      (let* ((_%$obj386066%_
              (let ((_%val386063%_ _%$obj386052%_))
                (if (##structure-direct-instance-of?
                     _%val386063%_
                     'gxc#indexed-operations::t)
                    _%val386063%_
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
                         _%val386063%_))
                      '#!void))))
             (_%constructors386071%_
              (let ((_g388286_ _%constructors386053%_))
                (if (##structure-direct-instance-of? _g388286_ 'HashTable::t)
                    _g388286_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g388286_))))))
        (gxc#__indexed-operations-constructors-set!
         _%$obj386066%_
         _%constructors386071%_))))
  (define gxc#__indexed-operations-results-set!
    (lambda (_%$obj386027%_ _%results386028%_)
      (let* ((_%$obj386037%_ _%$obj386027%_)
             (_%results386042%_ _%results386028%_))
        (##unchecked-structure-set!
         _%$obj386037%_
         _%results386042%_
         '4
         '#f
         '#f))))
  (define gxc#indexed-operations-results-set!
    (lambda (_%$obj385998%_ _%results385999%_)
      (let* ((_%$obj386012%_
              (let ((_%val386009%_ _%$obj385998%_))
                (if (##structure-direct-instance-of?
                     _%val386009%_
                     'gxc#indexed-operations::t)
                    _%val386009%_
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
                         _%val386009%_))
                      '#!void))))
             (_%results386017%_
              (let ((_g388287_ _%results385999%_))
                (if (##structure-direct-instance-of? _g388287_ 'HashTable::t)
                    _g388287_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g388287_))))))
        (gxc#__indexed-operations-results-set!
         _%$obj386012%_
         _%results386017%_))))
  (define gxc#__indexed-operations-arguments-set!
    (lambda (_%$obj385973%_ _%arguments385974%_)
      (let* ((_%$obj385983%_ _%$obj385973%_)
             (_%arguments385988%_ _%arguments385974%_))
        (##unchecked-structure-set!
         _%$obj385983%_
         _%arguments385988%_
         '5
         '#f
         '#f))))
  (define gxc#indexed-operations-arguments-set!
    (lambda (_%$obj385944%_ _%arguments385945%_)
      (let* ((_%$obj385958%_
              (let ((_%val385955%_ _%$obj385944%_))
                (if (##structure-direct-instance-of?
                     _%val385955%_
                     'gxc#indexed-operations::t)
                    _%val385955%_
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
                         _%val385955%_))
                      '#!void))))
             (_%arguments385963%_
              (let ((_g388288_ _%arguments385945%_))
                (if (##structure-direct-instance-of? _g388288_ 'HashTable::t)
                    _g388288_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g388288_))))))
        (gxc#__indexed-operations-arguments-set!
         _%$obj385958%_
         _%arguments385963%_))))
  (define gxc#__indexed-operations-stores-set!
    (lambda (_%$obj385919%_ _%stores385920%_)
      (let* ((_%$obj385929%_ _%$obj385919%_)
             (_%stores385934%_ _%stores385920%_))
        (##unchecked-structure-set!
         _%$obj385929%_
         _%stores385934%_
         '6
         '#f
         '#f))))
  (define gxc#indexed-operations-stores-set!
    (lambda (_%$obj385890%_ _%stores385891%_)
      (let* ((_%$obj385904%_
              (let ((_%val385901%_ _%$obj385890%_))
                (if (##structure-direct-instance-of?
                     _%val385901%_
                     'gxc#indexed-operations::t)
                    _%val385901%_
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
                         _%val385901%_))
                      '#!void))))
             (_%stores385909%_
              (let ((_g388289_ _%stores385891%_))
                (if (##structure-direct-instance-of? _g388289_ 'HashTable::t)
                    _g388289_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g388289_))))))
        (gxc#__indexed-operations-stores-set!
         _%$obj385904%_
         _%stores385909%_))))
  (define gxc#__indexed-operations-queries-set!
    (lambda (_%$obj385865%_ _%queries385866%_)
      (let* ((_%$obj385875%_ _%$obj385865%_)
             (_%queries385880%_ _%queries385866%_))
        (##unchecked-structure-set!
         _%$obj385875%_
         _%queries385880%_
         '8
         '#f
         '#f))))
  (define gxc#indexed-operations-queries-set!
    (lambda (_%$obj385836%_ _%queries385837%_)
      (let* ((_%$obj385850%_
              (let ((_%val385847%_ _%$obj385836%_))
                (if (##structure-direct-instance-of?
                     _%val385847%_
                     'gxc#indexed-operations::t)
                    _%val385847%_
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
                         _%val385847%_))
                      '#!void))))
             (_%queries385855%_
              (let ((_g388290_ _%queries385837%_))
                (if (##structure-direct-instance-of? _g388290_ 'HashTable::t)
                    _g388290_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g388290_))))))
        (gxc#__indexed-operations-queries-set!
         _%$obj385850%_
         _%queries385855%_))))
  (define gxc#__indexed-operations-result-operations-set!
    (lambda (_%$obj385811%_ _%result-operations385812%_)
      (let* ((_%$obj385821%_ _%$obj385811%_)
             (_%result-operations385826%_ _%result-operations385812%_))
        (##unchecked-structure-set!
         _%$obj385821%_
         _%result-operations385826%_
         '9
         '#f
         '#f))))
  (define gxc#indexed-operations-result-operations-set!
    (lambda (_%$obj385781%_ _%result-operations385783%_)
      (let* ((_%$obj385796%_
              (let ((_%val385793%_ _%$obj385781%_))
                (if (##structure-direct-instance-of?
                     _%val385793%_
                     'gxc#indexed-operations::t)
                    _%val385793%_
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
                         _%val385793%_))
                      '#!void))))
             (_%result-operations385801%_
              (let ((_g388291_ _%result-operations385783%_))
                (if (##structure-direct-instance-of? _g388291_ 'HashTable::t)
                    _g388291_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g388291_))))))
        (gxc#__indexed-operations-result-operations-set!
         _%$obj385796%_
         _%result-operations385801%_))))
  (define gxc#__collect-indexed-operations
    (lambda (_%rules384097%_)
      (let ((_%rules384106%_ _%rules384097%_))
        (let ((_%calls384118%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%lengths384119%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%elements384120%_
               (let () (declare (not safe)) (make-hash-table-eq))))
          (for-each
           (lambda (_%rule384122%_)
             (let* ((_%$%rule384123384143%_ _%rule384122%_)
                    (_%$%else384125384151%_ (lambda () '#!void))
                    (_%$%K384127384210%_
                     (lambda (_%element384154%_ _%pred384155%_ _%kind384156%_)
                       (let* ((_%h384170%_ _%elements384120%_)
                              (_%key384173%_ _%kind384156%_)
                              (_%value384176%_
                               (cons _%pred384155%_
                                     (cons _%element384154%_ '())))
                              (_%key384198%_
                               (let ((_%owner384190%_ _%h384170%_)
                                     (_%candidate384192%_ _%key384173%_))
                                 _%candidate384192%_))
                              (_%value384208%_
                               (let ((_%owner384200%_ _%h384170%_)
                                     (_%candidate384202%_ _%value384176%_))
                                 _%candidate384202%_)))
                         (##fast-call
                          __hash-put!
                          _%h384170%_
                          _%key384198%_
                          _%value384208%_)))))
               (if (pair? _%$%rule384123384143%_)
                   (let ((_%$%tl384129384213%_ (##cdr _%$%rule384123384143%_)))
                     (if (pair? _%$%tl384129384213%_)
                         (let ((_%$%hd384130384216%_
                                (##car _%$%tl384129384213%_))
                               (_%$%tl384131384218%_
                                (##cdr _%$%tl384129384213%_)))
                           (if (pair? _%$%hd384130384216%_)
                               (let ((_%$%hd384134384221%_
                                      (##car _%$%hd384130384216%_))
                                     (_%$%tl384135384223%_
                                      (##cdr _%$%hd384130384216%_)))
                                 (if (##eq? _%$%hd384134384221%_
                                            'indexed-elements)
                                     (if (pair? _%$%tl384135384223%_)
                                         (let ((_%$%hd384136384226%_
                                                (##car _%$%tl384135384223%_))
                                               (_%$%tl384137384228%_
                                                (##cdr _%$%tl384135384223%_)))
                                           (let ((_%kind384231%_
                                                  _%$%hd384136384226%_))
                                             (if (pair? _%$%tl384137384228%_)
                                                 (let ((_%$%hd384138384233%_
                                                        (##car _%$%tl384137384228%_))
                                                       (_%$%tl384139384235%_
                                                        (##cdr _%$%tl384137384228%_)))
                                                   (let ((_%pred384238%_
                                                          _%$%hd384138384233%_))
                                                     (if (pair? _%$%tl384139384235%_)
                                                         (let ((_%$%hd384140384240%_
                                                                (##car _%$%tl384139384235%_))
                                                               (_%$%tl384141384242%_
                                                                (##cdr _%$%tl384139384235%_)))
                                                           (let ((_%element384245%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd384140384240%_))
                     (if (null? _%$%tl384141384242%_)
                         (if (pair? _%$%tl384131384218%_)
                             (let ((_%$%hd384132384247%_
                                    (##car _%$%tl384131384218%_))
                                   (_%$%tl384133384249%_
                                    (##cdr _%$%tl384131384218%_)))
                               (if (null? _%$%hd384132384247%_)
                                   (if (null? _%$%tl384133384249%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K384127384210%_
                                          _%element384245%_
                                          _%pred384238%_
                                          _%kind384231%_))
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
           (let* ((_%h384259%_ _%rules384106%_)
                  (_%key384262%_ 'indexed-elements)
                  (_%default384265%_ '())
                  (_%key384287%_
                   (let ((_%owner384279%_ _%h384259%_)
                         (_%candidate384281%_ _%key384262%_))
                     _%candidate384281%_)))
             (##fast-call
              __hash-ref__case1
              _%h384259%_
              _%key384287%_
              _%default384265%_)))
          (for-each
           (lambda (_%rule384289%_)
             (let* ((_%$%rule384290384310%_ _%rule384289%_)
                    (_%$%else384292384318%_ (lambda () '#!void))
                    (_%$%K384294384466%_
                     (lambda (_%kind384321%_
                              _%unchecked384322%_
                              _%name384323%_)
                       (let* ((_%spec384361%_
                               (let* ((_%h384335%_ _%elements384120%_)
                                      (_%key384338%_ _%kind384321%_)
                                      (_%key384359%_
                                       (let ((_%owner384351%_ _%h384335%_)
                                             (_%candidate384353%_
                                              _%key384338%_))
                                         _%candidate384353%_)))
                                 (##fast-call
                                  __hash-get
                                  _%h384335%_
                                  _%key384359%_)))
                              (_%h384369%_ _%lengths384119%_)
                              (_%key384372%_ _%name384323%_)
                              (_%value384435%_
                               (let* ((_%length384375%_ _%unchecked384322%_)
                                      (_%kind384378%_ _%kind384321%_)
                                      (_%predicate384381%_
                                       (if _%spec384361%_
                                           (car _%spec384361%_)
                                           '#f))
                                      (_%element384384%_
                                       (if _%spec384361%_
                                           (cadr _%spec384361%_)
                                           '#f))
                                      (_%literal-folder384387%_
                                       (let ()
                                         (##fast-call
                                          agetq__0
                                          _%name384323%_
                                          gxc#indexed-literal-folders)))
                                      (_%length384394%_
                                       (let ((_%val384391%_ _%length384375%_))
                                         (if (symbol? _%val384391%_)
                                             _%val384391%_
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
                                                  _%val384391%_))
                                               '#!void))))
                                      (_%kind384409%_
                                       (let ((_%val384406%_ _%kind384378%_))
                                         (if (symbol? _%val384406%_)
                                             _%val384406%_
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
                                                  _%val384406%_))
                                               '#!void))))
                                      (_%predicate384420%_
                                       (let ((_%val384412%_
                                              _%predicate384381%_))
                                         (if (or (not _%val384412%_)
                                                 (symbol? _%val384412%_))
                                             _%val384412%_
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
                                                  _%val384412%_))
                                               '#!void))))
                                      (_%element384431%_
                                       (let ((_%val384423%_ _%element384384%_))
                                         (if (or (not _%val384423%_)
                                                 (symbol? _%val384423%_))
                                             _%val384423%_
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
                                                  _%val384423%_))
                                               '#!void)))))
                                 (gxc#__make-indexed-family
                                  _%length384394%_
                                  _%kind384409%_
                                  _%predicate384420%_
                                  _%element384431%_
                                  _%literal-folder384387%_)))
                              (_%key384454%_
                               (let ((_%owner384446%_ _%h384369%_)
                                     (_%candidate384448%_ _%key384372%_))
                                 _%candidate384448%_))
                              (_%value384464%_
                               (let ((_%owner384456%_ _%h384369%_)
                                     (_%candidate384458%_ _%value384435%_))
                                 _%candidate384458%_)))
                         (##fast-call
                          __hash-put!
                          _%h384369%_
                          _%key384454%_
                          _%value384464%_)))))
               (if (pair? _%$%rule384290384310%_)
                   (let ((_%$%tl384296384469%_ (##cdr _%$%rule384290384310%_)))
                     (if (pair? _%$%tl384296384469%_)
                         (let ((_%$%hd384297384472%_
                                (##car _%$%tl384296384469%_))
                               (_%$%tl384298384474%_
                                (##cdr _%$%tl384296384469%_)))
                           (if (pair? _%$%hd384297384472%_)
                               (let ((_%$%hd384301384477%_
                                      (##car _%$%hd384297384472%_))
                                     (_%$%tl384302384479%_
                                      (##cdr _%$%hd384297384472%_)))
                                 (if (##eq? _%$%hd384301384477%_
                                            'indexed-length)
                                     (if (pair? _%$%tl384302384479%_)
                                         (let ((_%$%hd384303384482%_
                                                (##car _%$%tl384302384479%_))
                                               (_%$%tl384304384484%_
                                                (##cdr _%$%tl384302384479%_)))
                                           (let ((_%name384487%_
                                                  _%$%hd384303384482%_))
                                             (if (pair? _%$%tl384304384484%_)
                                                 (let ((_%$%hd384305384489%_
                                                        (##car _%$%tl384304384484%_))
                                                       (_%$%tl384306384491%_
                                                        (##cdr _%$%tl384304384484%_)))
                                                   (let ((_%unchecked384494%_
                                                          _%$%hd384305384489%_))
                                                     (if (pair? _%$%tl384306384491%_)
                                                         (let ((_%$%hd384307384496%_
                                                                (##car _%$%tl384306384491%_))
                                                               (_%$%tl384308384498%_
                                                                (##cdr _%$%tl384306384491%_)))
                                                           (let ((_%kind384501%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd384307384496%_))
                     (if (null? _%$%tl384308384498%_)
                         (if (pair? _%$%tl384298384474%_)
                             (let ((_%$%hd384299384503%_
                                    (##car _%$%tl384298384474%_))
                                   (_%$%tl384300384505%_
                                    (##cdr _%$%tl384298384474%_)))
                               (if (null? _%$%hd384299384503%_)
                                   (if (null? _%$%tl384300384505%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K384294384466%_
                                          _%kind384501%_
                                          _%unchecked384494%_
                                          _%name384487%_))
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
           (let* ((_%h384515%_ _%rules384106%_)
                  (_%key384518%_ 'indexed-length)
                  (_%default384521%_ '())
                  (_%key384543%_
                   (let ((_%owner384535%_ _%h384515%_)
                         (_%candidate384537%_ _%key384518%_))
                     _%candidate384537%_)))
             (##fast-call
              __hash-ref__case1
              _%h384515%_
              _%key384543%_
              _%default384521%_)))
          (for-each
           (lambda (_%rule384545%_)
             (let* ((_%$%rule384546384568%_ _%rule384545%_)
                    (_%$%else384548384576%_ (lambda () '#!void))
                    (_%$%K384550384705%_
                     (lambda (_%mode384579%_
                              _%length384580%_
                              _%unchecked384581%_
                              _%name384582%_)
                       (let ((_%$%family384583384621%_
                              (let* ((_%h384595%_ _%lengths384119%_)
                                     (_%key384598%_ _%length384580%_)
                                     (_%key384619%_
                                      (let ((_%owner384611%_ _%h384595%_)
                                            (_%candidate384613%_
                                             _%key384598%_))
                                        _%candidate384613%_)))
                                (##fast-call
                                 __hash-get
                                 _%h384595%_
                                 _%key384619%_))))
                         (if _%$%family384583384621%_
                             (let ((_%family384623%_ _%$%family384583384621%_))
                               (if (memq _%mode384579%_ '(ref set!))
                                   (let* ((_%h384632%_ _%calls384118%_)
                                          (_%key384635%_ _%name384582%_)
                                          (_%value384674%_
                                           (let* ((_%unchecked384638%_
                                                   _%unchecked384581%_)
                                                  (_%family384641%_
                                                   _%family384623%_)
                                                  (_%setter?384644%_
                                                   (eq? _%mode384579%_ 'set!))
                                                  (_%unchecked384651%_
                                                   (let ((_%val384648%_
                                                          _%unchecked384638%_))
                                                     (if (symbol? _%val384648%_)
                                                         _%val384648%_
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
                                                              _%val384648%_))
                                                           '#!void))))
                                                  (_%family384664%_
                                                   (let ((_%val384661%_
                                                          _%family384641%_))
                                                     (if (##structure-direct-instance-of?
                                                          _%val384661%_
                                                          'gxc#indexed-family::t)
                                                         _%val384661%_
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
                                                              _%val384661%_))
                                                           '#!void))))
                                                  (_%setter?384670%_
                                                   (let ((_%val384667%_
                                                          _%setter?384644%_))
                                                     _%val384667%_)))
                                             (gxc#__make-indexed-operation
                                              _%unchecked384651%_
                                              _%family384664%_
                                              _%setter?384670%_)))
                                          (_%key384693%_
                                           (let ((_%owner384685%_ _%h384632%_)
                                                 (_%candidate384687%_
                                                  _%key384635%_))
                                             _%candidate384687%_))
                                          (_%value384703%_
                                           (let ((_%owner384695%_ _%h384632%_)
                                                 (_%candidate384697%_
                                                  _%value384674%_))
                                             _%candidate384697%_)))
                                     (##fast-call
                                      __hash-put!
                                      _%h384632%_
                                      _%key384693%_
                                      _%value384703%_))
                                   '#!void))
                             '#f)))))
               (if (pair? _%$%rule384546384568%_)
                   (let ((_%$%tl384552384708%_ (##cdr _%$%rule384546384568%_)))
                     (if (pair? _%$%tl384552384708%_)
                         (let ((_%$%hd384553384711%_
                                (##car _%$%tl384552384708%_))
                               (_%$%tl384554384713%_
                                (##cdr _%$%tl384552384708%_)))
                           (if (pair? _%$%hd384553384711%_)
                               (let ((_%$%hd384557384716%_
                                      (##car _%$%hd384553384711%_))
                                     (_%$%tl384558384718%_
                                      (##cdr _%$%hd384553384711%_)))
                                 (if (##eq? _%$%hd384557384716%_
                                            'indexed-operation)
                                     (if (pair? _%$%tl384558384718%_)
                                         (let ((_%$%hd384559384721%_
                                                (##car _%$%tl384558384718%_))
                                               (_%$%tl384560384723%_
                                                (##cdr _%$%tl384558384718%_)))
                                           (let ((_%name384726%_
                                                  _%$%hd384559384721%_))
                                             (if (pair? _%$%tl384560384723%_)
                                                 (let ((_%$%hd384561384728%_
                                                        (##car _%$%tl384560384723%_))
                                                       (_%$%tl384562384730%_
                                                        (##cdr _%$%tl384560384723%_)))
                                                   (let ((_%unchecked384733%_
                                                          _%$%hd384561384728%_))
                                                     (if (pair? _%$%tl384562384730%_)
                                                         (let ((_%$%hd384563384735%_
                                                                (##car _%$%tl384562384730%_))
                                                               (_%$%tl384564384737%_
                                                                (##cdr _%$%tl384562384730%_)))
                                                           (let ((_%length384740%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd384563384735%_))
                     (if (pair? _%$%tl384564384737%_)
                         (let ((_%$%hd384565384742%_
                                (##car _%$%tl384564384737%_))
                               (_%$%tl384566384744%_
                                (##cdr _%$%tl384564384737%_)))
                           (let ((_%mode384747%_ _%$%hd384565384742%_))
                             (if (null? _%$%tl384566384744%_)
                                 (if (pair? _%$%tl384554384713%_)
                                     (let ((_%$%hd384555384749%_
                                            (##car _%$%tl384554384713%_))
                                           (_%$%tl384556384751%_
                                            (##cdr _%$%tl384554384713%_)))
                                       (if (null? _%$%hd384555384749%_)
                                           (if (null? _%$%tl384556384751%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%K384550384705%_
                                                  _%mode384747%_
                                                  _%length384740%_
                                                  _%unchecked384733%_
                                                  _%name384726%_))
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
           (let* ((_%h384761%_ _%rules384106%_)
                  (_%key384764%_ 'indexed-operation)
                  (_%default384767%_ '())
                  (_%key384789%_
                   (let ((_%owner384781%_ _%h384761%_)
                         (_%candidate384783%_ _%key384764%_))
                     _%candidate384783%_)))
             (##fast-call
              __hash-ref__case1
              _%h384761%_
              _%key384789%_
              _%default384767%_)))
          (let ((_%constructors384791%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%results384792%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%arguments384793%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%stores384794%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%store-relations384795%_ '())
                (_%queries384796%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%result-operations384797%_
                 (let () (declare (not safe)) (make-hash-table-eq))))
            (for-each
             (lambda (_%rule384799%_)
               (let* ((_%$%g384800384811%_ (cadr _%rule384799%_))
                      (_%$%E384802384815%_
                       (lambda ()
                         (let ()
                           (declare (not safe))
                           (error '"No clause matching"
                                  _%$%g384800384811%_
                                  '([_ op kind])))
                         '#!void))
                      (_%$%K384803384871%_
                       (lambda (_%kind384818%_ _%op384819%_)
                         (let* ((_%h384831%_ _%constructors384791%_)
                                (_%key384834%_ _%op384819%_)
                                (_%value384837%_ _%kind384818%_)
                                (_%key384859%_
                                 (let ((_%owner384851%_ _%h384831%_)
                                       (_%candidate384853%_ _%key384834%_))
                                   _%candidate384853%_))
                                (_%value384869%_
                                 (let ((_%owner384861%_ _%h384831%_)
                                       (_%candidate384863%_ _%value384837%_))
                                   _%candidate384863%_)))
                           (##fast-call
                            __hash-put!
                            _%h384831%_
                            _%key384859%_
                            _%value384869%_)))))
                 (if (pair? _%$%g384800384811%_)
                     (let ((_%$%tl384805384874%_ (##cdr _%$%g384800384811%_)))
                       (if (pair? _%$%tl384805384874%_)
                           (let ((_%$%hd384806384877%_
                                  (##car _%$%tl384805384874%_))
                                 (_%$%tl384807384879%_
                                  (##cdr _%$%tl384805384874%_)))
                             (let ((_%op384882%_ _%$%hd384806384877%_))
                               (if (pair? _%$%tl384807384879%_)
                                   (let ((_%$%hd384808384884%_
                                          (##car _%$%tl384807384879%_))
                                         (_%$%tl384809384886%_
                                          (##cdr _%$%tl384807384879%_)))
                                     (let ((_%kind384889%_
                                            _%$%hd384808384884%_))
                                       (if (null? _%$%tl384809384886%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%$%K384803384871%_
                                              _%kind384889%_
                                              _%op384882%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E384802384815%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E384802384815%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E384802384815%_))))
                     (let () (declare (not safe)) (_%$%E384802384815%_)))))
             (let* ((_%h384898%_ _%rules384106%_)
                    (_%key384901%_ 'indexed-constructor)
                    (_%default384904%_ '())
                    (_%key384926%_
                     (let ((_%owner384918%_ _%h384898%_)
                           (_%candidate384920%_ _%key384901%_))
                       _%candidate384920%_)))
               (##fast-call
                __hash-ref__case1
                _%h384898%_
                _%key384926%_
                _%default384904%_)))
            (for-each
             (lambda (_%rule384928%_)
               (let* ((_%$%g384929384940%_ (cadr _%rule384928%_))
                      (_%$%E384931384944%_
                       (lambda ()
                         (let ()
                           (declare (not safe))
                           (error '"No clause matching"
                                  _%$%g384929384940%_
                                  '([_ op relation])))
                         '#!void))
                      (_%$%K384932384999%_
                       (lambda (_%relation384947%_ _%op384948%_)
                         (let* ((_%h384959%_ _%result-operations384797%_)
                                (_%key384962%_ _%op384948%_)
                                (_%value384965%_ _%relation384947%_)
                                (_%key384987%_
                                 (let ((_%owner384979%_ _%h384959%_)
                                       (_%candidate384981%_ _%key384962%_))
                                   _%candidate384981%_))
                                (_%value384997%_
                                 (let ((_%owner384989%_ _%h384959%_)
                                       (_%candidate384991%_ _%value384965%_))
                                   _%candidate384991%_)))
                           (##fast-call
                            __hash-put!
                            _%h384959%_
                            _%key384987%_
                            _%value384997%_)))))
                 (if (pair? _%$%g384929384940%_)
                     (let ((_%$%tl384934385002%_ (##cdr _%$%g384929384940%_)))
                       (if (pair? _%$%tl384934385002%_)
                           (let ((_%$%hd384935385005%_
                                  (##car _%$%tl384934385002%_))
                                 (_%$%tl384936385007%_
                                  (##cdr _%$%tl384934385002%_)))
                             (let ((_%op385010%_ _%$%hd384935385005%_))
                               (if (pair? _%$%tl384936385007%_)
                                   (let ((_%$%hd384937385012%_
                                          (##car _%$%tl384936385007%_))
                                         (_%$%tl384938385014%_
                                          (##cdr _%$%tl384936385007%_)))
                                     (let ((_%relation385017%_
                                            _%$%hd384937385012%_))
                                       (if (null? _%$%tl384938385014%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%$%K384932384999%_
                                              _%relation385017%_
                                              _%op385010%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E384931384944%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E384931384944%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E384931384944%_))))
                     (let () (declare (not safe)) (_%$%E384931384944%_)))))
             (let* ((_%h385026%_ _%rules384106%_)
                    (_%key385029%_ 'result-operation)
                    (_%default385032%_ '())
                    (_%key385054%_
                     (let ((_%owner385046%_ _%h385026%_)
                           (_%candidate385048%_ _%key385029%_))
                       _%candidate385048%_)))
               (##fast-call
                __hash-ref__case1
                _%h385026%_
                _%key385054%_
                _%default385032%_)))
            (for-each
             (lambda (_%rule385056%_)
               (let* ((_%$%g385057385068%_ (cadr _%rule385056%_))
                      (_%$%E385059385072%_
                       (lambda ()
                         (let ()
                           (declare (not safe))
                           (error '"No clause matching"
                                  _%$%g385057385068%_
                                  '([_ op relation])))
                         '#!void))
                      (_%$%K385060385127%_
                       (lambda (_%relation385075%_ _%op385076%_)
                         (let* ((_%h385087%_ _%queries384796%_)
                                (_%key385090%_ _%op385076%_)
                                (_%value385093%_ _%relation385075%_)
                                (_%key385115%_
                                 (let ((_%owner385107%_ _%h385087%_)
                                       (_%candidate385109%_ _%key385090%_))
                                   _%candidate385109%_))
                                (_%value385125%_
                                 (let ((_%owner385117%_ _%h385087%_)
                                       (_%candidate385119%_ _%value385093%_))
                                   _%candidate385119%_)))
                           (##fast-call
                            __hash-put!
                            _%h385087%_
                            _%key385115%_
                            _%value385125%_)))))
                 (if (pair? _%$%g385057385068%_)
                     (let ((_%$%tl385062385130%_ (##cdr _%$%g385057385068%_)))
                       (if (pair? _%$%tl385062385130%_)
                           (let ((_%$%hd385063385133%_
                                  (##car _%$%tl385062385130%_))
                                 (_%$%tl385064385135%_
                                  (##cdr _%$%tl385062385130%_)))
                             (let ((_%op385138%_ _%$%hd385063385133%_))
                               (if (pair? _%$%tl385064385135%_)
                                   (let ((_%$%hd385065385140%_
                                          (##car _%$%tl385064385135%_))
                                         (_%$%tl385066385142%_
                                          (##cdr _%$%tl385064385135%_)))
                                     (let ((_%relation385145%_
                                            _%$%hd385065385140%_))
                                       (if (null? _%$%tl385066385142%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%$%K385060385127%_
                                              _%relation385145%_
                                              _%op385138%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E385059385072%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E385059385072%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E385059385072%_))))
                     (let () (declare (not safe)) (_%$%E385059385072%_)))))
             (let* ((_%h385154%_ _%rules384106%_)
                    (_%key385157%_ 'field-query)
                    (_%default385160%_ '())
                    (_%key385182%_
                     (let ((_%owner385174%_ _%h385154%_)
                           (_%candidate385176%_ _%key385157%_))
                       _%candidate385176%_)))
               (##fast-call
                __hash-ref__case1
                _%h385154%_
                _%key385182%_
                _%default385160%_)))
            (for-each
             (lambda (_%rule385184%_)
               (let* ((_%$%g385185385196%_ (cadr _%rule385184%_))
                      (_%$%E385187385200%_
                       (lambda ()
                         (let ()
                           (declare (not safe))
                           (error '"No clause matching"
                                  _%$%g385185385196%_
                                  '([_ op field])))
                         '#!void))
                      (_%$%K385188385285%_
                       (lambda (_%field385203%_ _%op385204%_)
                         (let* ((_%klass385237%_
                                 (let ((_%$%proc385205385207%_
                                        (let ()
                                          (##fast-call
                                           gxc#optimizer-lookup-type
                                           _%op385204%_))))
                                   (if _%$%proc385205385207%_
                                       (let* ((_%proc385209%_
                                               _%$%proc385205385207%_)
                                              (_%$%_385210385212%_
                                               (##structure-instance-of?
                                                _%proc385209%_
                                                'gxc#!primitive-lambda::t)))
                                         (if _%$%_385210385212%_
                                             (let* ((_%_385221%_
                                                     _%$%_385210385212%_)
                                                    (_%$%sig385223385225%_
                                                     (##structure-ref
                                                      _%proc385209%_
                                                      '2
                                                      gxc#!procedure::t
                                                      '#f)))
                                               (if _%$%sig385223385225%_
                                                   (let* ((_%sig385228%_
                                                           _%$%sig385223385225%_)
                                                          (_%$%args385230385232%_
                                                           (##unchecked-structure-ref
                                                            _%sig385228%_
                                                            '3
                                                            '#f
                                                            '#f)))
                                                     (if _%$%args385230385232%_
                                                         (let ((_%args385234%_
                                                                _%$%args385230385232%_))
                                                           (if (pair? _%args385234%_)
                                                               (let ((__tmp388325
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##car _%args385234%_)))
                         (##fast-call gxc#optimizer-lookup-class __tmp388325))
                       '#f))
                 '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#f))
                                             '#f))
                                       '#f)))
                                (_%h385245%_ _%stores384794%_)
                                (_%key385248%_ _%op385204%_)
                                (_%value385251%_
                                 (cons _%field385203%_ _%klass385237%_))
                                (_%key385273%_
                                 (let ((_%owner385265%_ _%h385245%_)
                                       (_%candidate385267%_ _%key385248%_))
                                   _%candidate385267%_))
                                (_%value385283%_
                                 (let ((_%owner385275%_ _%h385245%_)
                                       (_%candidate385277%_ _%value385251%_))
                                   _%candidate385277%_)))
                           (##fast-call
                            __hash-put!
                            _%h385245%_
                            _%key385273%_
                            _%value385283%_))
                         (if (memq _%field385203%_ _%store-relations384795%_)
                             '#!void
                             (set! _%store-relations384795%_
                                   (cons _%field385203%_
                                         _%store-relations384795%_))))))
                 (if (pair? _%$%g385185385196%_)
                     (let ((_%$%tl385190385288%_ (##cdr _%$%g385185385196%_)))
                       (if (pair? _%$%tl385190385288%_)
                           (let ((_%$%hd385191385291%_
                                  (##car _%$%tl385190385288%_))
                                 (_%$%tl385192385293%_
                                  (##cdr _%$%tl385190385288%_)))
                             (let ((_%op385296%_ _%$%hd385191385291%_))
                               (if (pair? _%$%tl385192385293%_)
                                   (let ((_%$%hd385193385298%_
                                          (##car _%$%tl385192385293%_))
                                         (_%$%tl385194385300%_
                                          (##cdr _%$%tl385192385293%_)))
                                     (let ((_%field385303%_
                                            _%$%hd385193385298%_))
                                       (if (null? _%$%tl385194385300%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%$%K385188385285%_
                                              _%field385303%_
                                              _%op385296%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E385187385200%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E385187385200%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E385187385200%_))))
                     (let () (declare (not safe)) (_%$%E385187385200%_)))))
             (let* ((_%h385312%_ _%rules384106%_)
                    (_%key385315%_ 'field-store)
                    (_%default385318%_ '())
                    (_%key385340%_
                     (let ((_%owner385332%_ _%h385312%_)
                           (_%candidate385334%_ _%key385315%_))
                       _%candidate385334%_)))
               (##fast-call
                __hash-ref__case1
                _%h385312%_
                _%key385340%_
                _%default385318%_)))
            (for-each
             (lambda (_%rule385342%_)
               (let* ((_%$%rule385343385363%_ _%rule385342%_)
                      (_%$%else385345385371%_ (lambda () '#!void))
                      (_%$%K385347385446%_
                       (lambda (_%pred385374%_ _%arity385375%_ _%proc385376%_)
                         (let* ((_%h385390%_ _%results384792%_)
                                (_%key385393%_ _%proc385376%_)
                                (_%update385400%_
                                 (lambda (_%$%g385395385397%_)
                                   (cons (cons _%arity385375%_ _%pred385374%_)
                                         _%$%g385395385397%_)))
                                (_%default385403%_ '())
                                (_%key385428%_
                                 (let ((_%owner385420%_ _%h385390%_)
                                       (_%candidate385422%_ _%key385393%_))
                                   _%candidate385422%_))
                                (_%update385444%_
                                 (let ((_%owner385430%_ _%h385390%_)
                                       (_%candidate385432%_ _%update385400%_))
                                   _%candidate385432%_)))
                           (##fast-call
                            __hash-update!__case1
                            _%h385390%_
                            _%key385428%_
                            _%update385444%_
                            _%default385403%_)))))
                 (if (pair? _%$%rule385343385363%_)
                     (let ((_%$%tl385349385449%_
                            (##cdr _%$%rule385343385363%_)))
                       (if (pair? _%$%tl385349385449%_)
                           (let ((_%$%hd385350385452%_
                                  (##car _%$%tl385349385449%_))
                                 (_%$%tl385351385454%_
                                  (##cdr _%$%tl385349385449%_)))
                             (if (pair? _%$%hd385350385452%_)
                                 (let ((_%$%hd385354385457%_
                                        (##car _%$%hd385350385452%_))
                                       (_%$%tl385355385459%_
                                        (##cdr _%$%hd385350385452%_)))
                                   (if (##eq? _%$%hd385354385457%_
                                              'result-predicate)
                                       (if (pair? _%$%tl385355385459%_)
                                           (let ((_%$%hd385356385462%_
                                                  (##car _%$%tl385355385459%_))
                                                 (_%$%tl385357385464%_
                                                  (##cdr _%$%tl385355385459%_)))
                                             (let ((_%proc385467%_
                                                    _%$%hd385356385462%_))
                                               (if (pair? _%$%tl385357385464%_)
                                                   (let ((_%$%hd385358385469%_
                                                          (##car _%$%tl385357385464%_))
                                                         (_%$%tl385359385471%_
                                                          (##cdr _%$%tl385357385464%_)))
                                                     (let ((_%arity385474%_
                                                            _%$%hd385358385469%_))
                                                       (if (pair? _%$%tl385359385471%_)
                                                           (let ((_%$%hd385360385476%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##car _%$%tl385359385471%_))
                         (_%$%tl385361385478%_ (##cdr _%$%tl385359385471%_)))
                     (let ((_%pred385481%_ _%$%hd385360385476%_))
                       (if (null? _%$%tl385361385478%_)
                           (if (pair? _%$%tl385351385454%_)
                               (let ((_%$%hd385352385483%_
                                      (##car _%$%tl385351385454%_))
                                     (_%$%tl385353385485%_
                                      (##cdr _%$%tl385351385454%_)))
                                 (if (null? _%$%hd385352385483%_)
                                     (if (null? _%$%tl385353385485%_)
                                         (let ()
                                           (declare (not safe))
                                           (_%$%K385347385446%_
                                            _%pred385481%_
                                            _%arity385474%_
                                            _%proc385467%_))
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
             (let* ((_%h385495%_ _%rules384106%_)
                    (_%key385498%_ 'result-predicate)
                    (_%default385501%_ '())
                    (_%key385523%_
                     (let ((_%owner385515%_ _%h385495%_)
                           (_%candidate385517%_ _%key385498%_))
                       _%candidate385517%_)))
               (##fast-call
                __hash-ref__case1
                _%h385495%_
                _%key385523%_
                _%default385501%_)))
            (for-each
             (lambda (_%rule385525%_)
               (let* ((_%$%rule385526385548%_ _%rule385525%_)
                      (_%$%else385528385556%_ (lambda () '#!void))
                      (_%$%K385530385632%_
                       (lambda (_%pred385559%_
                                _%position385560%_
                                _%arity385561%_
                                _%proc385562%_)
                         (let* ((_%h385576%_ _%arguments384793%_)
                                (_%key385579%_ _%proc385562%_)
                                (_%update385586%_
                                 (lambda (_%$%g385581385583%_)
                                   (cons (cons _%arity385561%_
                                               (cons _%position385560%_
                                                     (cons _%pred385559%_
                                                           '())))
                                         _%$%g385581385583%_)))
                                (_%default385589%_ '())
                                (_%key385614%_
                                 (let ((_%owner385606%_ _%h385576%_)
                                       (_%candidate385608%_ _%key385579%_))
                                   _%candidate385608%_))
                                (_%update385630%_
                                 (let ((_%owner385616%_ _%h385576%_)
                                       (_%candidate385618%_ _%update385586%_))
                                   _%candidate385618%_)))
                           (##fast-call
                            __hash-update!__case1
                            _%h385576%_
                            _%key385614%_
                            _%update385630%_
                            _%default385589%_)))))
                 (if (pair? _%$%rule385526385548%_)
                     (let ((_%$%tl385532385635%_
                            (##cdr _%$%rule385526385548%_)))
                       (if (pair? _%$%tl385532385635%_)
                           (let ((_%$%hd385533385638%_
                                  (##car _%$%tl385532385635%_))
                                 (_%$%tl385534385640%_
                                  (##cdr _%$%tl385532385635%_)))
                             (if (pair? _%$%hd385533385638%_)
                                 (let ((_%$%hd385537385643%_
                                        (##car _%$%hd385533385638%_))
                                       (_%$%tl385538385645%_
                                        (##cdr _%$%hd385533385638%_)))
                                   (if (##eq? _%$%hd385537385643%_
                                              'argument-predicate)
                                       (if (pair? _%$%tl385538385645%_)
                                           (let ((_%$%hd385539385648%_
                                                  (##car _%$%tl385538385645%_))
                                                 (_%$%tl385540385650%_
                                                  (##cdr _%$%tl385538385645%_)))
                                             (let ((_%proc385653%_
                                                    _%$%hd385539385648%_))
                                               (if (pair? _%$%tl385540385650%_)
                                                   (let ((_%$%hd385541385655%_
                                                          (##car _%$%tl385540385650%_))
                                                         (_%$%tl385542385657%_
                                                          (##cdr _%$%tl385540385650%_)))
                                                     (let ((_%arity385660%_
                                                            _%$%hd385541385655%_))
                                                       (if (pair? _%$%tl385542385657%_)
                                                           (let ((_%$%hd385543385662%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##car _%$%tl385542385657%_))
                         (_%$%tl385544385664%_ (##cdr _%$%tl385542385657%_)))
                     (let ((_%position385667%_ _%$%hd385543385662%_))
                       (if (pair? _%$%tl385544385664%_)
                           (let ((_%$%hd385545385669%_
                                  (##car _%$%tl385544385664%_))
                                 (_%$%tl385546385671%_
                                  (##cdr _%$%tl385544385664%_)))
                             (let ((_%pred385674%_ _%$%hd385545385669%_))
                               (if (null? _%$%tl385546385671%_)
                                   (if (pair? _%$%tl385534385640%_)
                                       (let ((_%$%hd385535385676%_
                                              (##car _%$%tl385534385640%_))
                                             (_%$%tl385536385678%_
                                              (##cdr _%$%tl385534385640%_)))
                                         (if (null? _%$%hd385535385676%_)
                                             (if (null? _%$%tl385536385678%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%K385530385632%_
                                                    _%pred385674%_
                                                    _%position385667%_
                                                    _%arity385660%_
                                                    _%proc385653%_))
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
             (let* ((_%h385688%_ _%rules384106%_)
                    (_%key385691%_ 'argument-predicate)
                    (_%default385694%_ '())
                    (_%key385716%_
                     (let ((_%owner385708%_ _%h385688%_)
                           (_%candidate385710%_ _%key385691%_))
                       _%candidate385710%_)))
               (##fast-call
                __hash-ref__case1
                _%h385688%_
                _%key385716%_
                _%default385694%_)))
            (let* ((_%calls385718%_ _%calls384118%_)
                   (_%lengths385721%_ _%lengths384119%_)
                   (_%constructors385724%_ _%constructors384791%_)
                   (_%results385727%_ _%results384792%_)
                   (_%arguments385730%_ _%arguments384793%_)
                   (_%stores385733%_ _%stores384794%_)
                   (_%store-relations385736%_ _%store-relations384795%_)
                   (_%queries385739%_ _%queries384796%_)
                   (_%result-operations385742%_ _%result-operations384797%_)
                   (_%calls385746%_ _%calls385718%_)
                   (_%lengths385759%_ _%lengths385721%_)
                   (_%constructors385762%_ _%constructors385724%_)
                   (_%results385765%_ _%results385727%_)
                   (_%arguments385768%_ _%arguments385730%_)
                   (_%stores385771%_ _%stores385733%_)
                   (_%queries385774%_ _%queries385739%_)
                   (_%result-operations385777%_ _%result-operations385742%_))
              (gxc#__make-indexed-operations
               _%calls385746%_
               _%lengths385759%_
               _%constructors385762%_
               _%results385765%_
               _%arguments385768%_
               _%stores385771%_
               _%store-relations385736%_
               _%queries385774%_
               _%result-operations385777%_)))))))
  (define gxc#collect-indexed-operations
    (lambda (_%rules384076%_)
      (let ((_%rules384085%_
             (let ((_g388292_ _%rules384076%_))
               (if (##structure-direct-instance-of? _g388292_ 'HashTable::t)
                   _g388292_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g388292_))))))
        (gxc#__collect-indexed-operations _%rules384085%_))))
  (define gxc#::find-proof-site::t
    (let ((__tmp388327 (list gxc#::find-code::t))
          (__tmp388326 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::find-proof-site::t
       '::find-proof-site
       __tmp388327
       '(indexed)
       __tmp388326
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
    (lambda (_%@@keywords384037%_ _%$%indexed384034384038%_)
      (let* ((_%indexed384041%_
              (if (eq? _%$%indexed384034384038%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'indexed:))
                  _%$%indexed384034384038%_))
             (_%indexed384051%_ _%indexed384041%_))
        (##structure gxc#::find-proof-site::t _%indexed384051%_))))
  (define gxc#__make-::find-proof-site__@
    (letrec ((_g388329_
              (lambda (_g388330_
                       #!optional
                       (_g388332_ '#!missing-argument)
                       #!rest
                       _g388331_)
                (if (##vector? _g388330_)
                    (let _g388333_ ((_g388335_ _g388332_) (_g388336_ #f))
                      (cond ((##not (##pair? _g388335_))
                             (##apply gxc#__make-::find-proof-site__%
                                      #f
                                      absent-value
                                      _g388332_))
                            ((##keyword? (##car _g388335_))
                             (let _g388334_ ((_g388335_ _g388335_)
                                             (_g388328_ absent-value))
                               (if (##pair? _g388335_)
                                   (let ((_g388337_ (##car _g388335_))
                                         (_g388338_ (##cdr _g388335_)))
                                     (cond ((##not (##pair? _g388338_))
                                            (##apply keyword-dispatch
                                                     _g388330_
                                                     _g388329_
                                                     _g388332_))
                                           ((and (##eq? _g388337_ 'indexed:)
                                                 (##eq? _g388328_
                                                        absent-value))
                                            (_g388334_
                                             (##cdr _g388338_)
                                             (##car _g388338_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g388330_
                                                     _g388329_
                                                     _g388332_))))
                                   (if _g388336_
                                       (begin
                                         (##set-cdr! _g388336_ '())
                                         (##apply gxc#__make-::find-proof-site__%
                                                  #f
                                                  _g388328_
                                                  _g388332_))
                                       (gxc#__make-::find-proof-site__%
                                        #f
                                        _g388328_)))))
                            ((or (##eq? (##car _g388335_) '#!key)
                                 (##eq? (##car _g388335_) '#!rest))
                             (##apply keyword-dispatch
                                      _g388330_
                                      _g388329_
                                      _g388332_))
                            (else (_g388333_ (##cdr _g388335_) _g388335_))))
                    (##apply gxc#__make-::find-proof-site__%
                             _g388330_
                             (symbolic-table-ref
                              _g388330_
                              'indexed:
                              absent-value)
                             (if (##eq? _g388332_ '#!missing-argument)
                                 _g388331_
                                 (##cons _g388332_ _g388331_)))))))
      _g388329_))
  (define gxc#__make-::find-proof-site
    (lambda _%$%args384035384073%_
      (gxc#__make-::find-proof-site__@ '#(indexed:) _%$%args384035384073%_)))
  (define gxc#make-::find-proof-site__%
    (lambda (_%@@keywords383991%_ _%$%indexed383988383992%_)
      (let* ((_%indexed383995%_
              (if (eq? _%$%indexed383988383992%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'indexed:))
                  _%$%indexed383988383992%_))
             (_%indexed384008%_
              (let ((_%val384005%_ _%indexed383995%_))
                (if (##structure-direct-instance-of?
                     _%val384005%_
                     'gxc#indexed-operations::t)
                    _%val384005%_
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
                         _%val384005%_))
                      '#!void)))))
        (gxc#__make-::find-proof-site__% '#f _%indexed384008%_))))
  (define gxc#make-::find-proof-site__@
    (letrec ((_g388340_
              (lambda (_g388341_
                       #!optional
                       (_g388343_ '#!missing-argument)
                       #!rest
                       _g388342_)
                (if (##vector? _g388341_)
                    (let _g388344_ ((_g388346_ _g388343_) (_g388347_ #f))
                      (cond ((##not (##pair? _g388346_))
                             (##apply gxc#make-::find-proof-site__%
                                      #f
                                      absent-value
                                      _g388343_))
                            ((##keyword? (##car _g388346_))
                             (let _g388345_ ((_g388346_ _g388346_)
                                             (_g388339_ absent-value))
                               (if (##pair? _g388346_)
                                   (let ((_g388348_ (##car _g388346_))
                                         (_g388349_ (##cdr _g388346_)))
                                     (cond ((##not (##pair? _g388349_))
                                            (##apply keyword-dispatch
                                                     _g388341_
                                                     _g388340_
                                                     _g388343_))
                                           ((and (##eq? _g388348_ 'indexed:)
                                                 (##eq? _g388339_
                                                        absent-value))
                                            (_g388345_
                                             (##cdr _g388349_)
                                             (##car _g388349_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g388341_
                                                     _g388340_
                                                     _g388343_))))
                                   (if _g388347_
                                       (begin
                                         (##set-cdr! _g388347_ '())
                                         (##apply gxc#make-::find-proof-site__%
                                                  #f
                                                  _g388339_
                                                  _g388343_))
                                       (gxc#make-::find-proof-site__%
                                        #f
                                        _g388339_)))))
                            ((or (##eq? (##car _g388346_) '#!key)
                                 (##eq? (##car _g388346_) '#!rest))
                             (##apply keyword-dispatch
                                      _g388341_
                                      _g388340_
                                      _g388343_))
                            (else (_g388344_ (##cdr _g388346_) _g388346_))))
                    (##apply gxc#make-::find-proof-site__%
                             _g388341_
                             (symbolic-table-ref
                              _g388341_
                              'indexed:
                              absent-value)
                             (if (##eq? _g388343_ '#!missing-argument)
                                 _g388342_
                                 (##cons _g388343_ _g388342_)))))))
      _g388340_))
  (define gxc#make-::find-proof-site
    (lambda _%$%args383989384030%_
      (gxc#make-::find-proof-site__@ '#(indexed:) _%$%args383989384030%_)))
  (define gxc#__::find-proof-site-indexed-set!
    (lambda (_%$obj383962%_ _%indexed383963%_)
      (let* ((_%$obj383972%_ _%$obj383962%_)
             (_%indexed383977%_ _%indexed383963%_))
        (##unchecked-structure-set!
         _%$obj383972%_
         _%indexed383977%_
         '1
         '#f
         '#f))))
  (define gxc#::find-proof-site-indexed-set!
    (lambda (_%$obj383929%_ _%indexed383931%_)
      (let* ((_%$obj383944%_
              (let ((_%val383941%_ _%$obj383929%_))
                (if (##structure-direct-instance-of?
                     _%val383941%_
                     'gxc#::find-proof-site::t)
                    _%val383941%_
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
                         _%val383941%_))
                      '#!void))))
             (_%indexed383952%_
              (let ((_%val383949%_ _%indexed383931%_))
                (if (##structure-direct-instance-of?
                     _%val383949%_
                     'gxc#indexed-operations::t)
                    _%val383949%_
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
                         _%val383949%_))
                      '#!void)))))
        (gxc#__::find-proof-site-indexed-set!
         _%$obj383944%_
         _%indexed383952%_))))
  (define gxc#::find-proof-site-bind-methods!
    (let ((__tmp388350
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
      (##fast-call make-atomic-promise __tmp388350)))
  (define gxc#__apply-find-proof-site__%
    (lambda (_%@@keywords383870%_ _%$%indexed383867383871%_ _%stx383872%_)
      (let* ((_%indexed383874%_
              (if (eq? _%$%indexed383867383871%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'indexed:))
                  _%$%indexed383867383871%_))
             (_%indexed383884%_ _%indexed383874%_))
        (force gxc#::find-proof-site-bind-methods!)
        (let* ((_%self383910%_
                (let* ((_%indexed383896%_ _%indexed383884%_)
                       (_%indexed383903%_
                        (let ((_%val383900%_ _%indexed383896%_))
                          _%val383900%_)))
                  (gxc#__make-::find-proof-site__% '#f _%indexed383903%_)))
               (__tmp388351
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self383910%_
                     _%stx383872%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp388351
           gxc#current-compile-method
           _%self383910%_)))))
  (define gxc#__apply-find-proof-site__@
    (letrec ((_g388353_
              (lambda (_g388354_
                       #!optional
                       (_g388356_ '#!missing-argument)
                       #!rest
                       _g388355_)
                (if (##vector? _g388354_)
                    (let _g388357_ ((_g388359_ _g388356_) (_g388360_ #f))
                      (cond ((##not (##pair? _g388359_))
                             (##apply gxc#__apply-find-proof-site__%
                                      #f
                                      absent-value
                                      _g388356_))
                            ((##keyword? (##car _g388359_))
                             (let _g388358_ ((_g388359_ _g388359_)
                                             (_g388352_ absent-value))
                               (if (##pair? _g388359_)
                                   (let ((_g388361_ (##car _g388359_))
                                         (_g388362_ (##cdr _g388359_)))
                                     (cond ((##not (##pair? _g388362_))
                                            (##apply keyword-dispatch
                                                     _g388354_
                                                     _g388353_
                                                     _g388356_))
                                           ((and (##eq? _g388361_ 'indexed:)
                                                 (##eq? _g388352_
                                                        absent-value))
                                            (_g388358_
                                             (##cdr _g388362_)
                                             (##car _g388362_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g388354_
                                                     _g388353_
                                                     _g388356_))))
                                   (if _g388360_
                                       (begin
                                         (##set-cdr! _g388360_ '())
                                         (##apply gxc#__apply-find-proof-site__%
                                                  #f
                                                  _g388352_
                                                  _g388356_))
                                       (gxc#__apply-find-proof-site__%
                                        #f
                                        _g388352_)))))
                            ((or (##eq? (##car _g388359_) '#!key)
                                 (##eq? (##car _g388359_) '#!rest))
                             (##apply keyword-dispatch
                                      _g388354_
                                      _g388353_
                                      _g388356_))
                            (else (_g388357_ (##cdr _g388359_) _g388359_))))
                    (##apply gxc#__apply-find-proof-site__%
                             _g388354_
                             (symbolic-table-ref
                              _g388354_
                              'indexed:
                              absent-value)
                             (if (##eq? _g388356_ '#!missing-argument)
                                 _g388355_
                                 (##cons _g388356_ _g388355_)))))))
      _g388353_))
  (define gxc#__apply-find-proof-site
    (lambda _%$%args383868383925%_
      (gxc#__apply-find-proof-site__@ '#(indexed:) _%$%args383868383925%_)))
  (define gxc#apply-find-proof-site__%
    (lambda (_%@@keywords383823%_ _%$%indexed383820383824%_ _%stx383825%_)
      (let* ((_%indexed383828%_
              (if (eq? _%$%indexed383820383824%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'indexed:))
                  _%$%indexed383820383824%_))
             (_%indexed383841%_
              (let ((_%val383838%_ _%indexed383828%_))
                (if (##structure-direct-instance-of?
                     _%val383838%_
                     'gxc#indexed-operations::t)
                    _%val383838%_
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
                         _%val383838%_))
                      '#!void)))))
        (gxc#__apply-find-proof-site__% '#f _%indexed383841%_ _%stx383825%_))))
  (define gxc#apply-find-proof-site__@
    (letrec ((_g388364_
              (lambda (_g388365_
                       #!optional
                       (_g388367_ '#!missing-argument)
                       #!rest
                       _g388366_)
                (if (##vector? _g388365_)
                    (let _g388368_ ((_g388370_ _g388367_) (_g388371_ #f))
                      (cond ((##not (##pair? _g388370_))
                             (##apply gxc#apply-find-proof-site__%
                                      #f
                                      absent-value
                                      _g388367_))
                            ((##keyword? (##car _g388370_))
                             (let _g388369_ ((_g388370_ _g388370_)
                                             (_g388363_ absent-value))
                               (if (##pair? _g388370_)
                                   (let ((_g388372_ (##car _g388370_))
                                         (_g388373_ (##cdr _g388370_)))
                                     (cond ((##not (##pair? _g388373_))
                                            (##apply keyword-dispatch
                                                     _g388365_
                                                     _g388364_
                                                     _g388367_))
                                           ((and (##eq? _g388372_ 'indexed:)
                                                 (##eq? _g388363_
                                                        absent-value))
                                            (_g388369_
                                             (##cdr _g388373_)
                                             (##car _g388373_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g388365_
                                                     _g388364_
                                                     _g388367_))))
                                   (if _g388371_
                                       (begin
                                         (##set-cdr! _g388371_ '())
                                         (##apply gxc#apply-find-proof-site__%
                                                  #f
                                                  _g388363_
                                                  _g388367_))
                                       (gxc#apply-find-proof-site__%
                                        #f
                                        _g388363_)))))
                            ((or (##eq? (##car _g388370_) '#!key)
                                 (##eq? (##car _g388370_) '#!rest))
                             (##apply keyword-dispatch
                                      _g388365_
                                      _g388364_
                                      _g388367_))
                            (else (_g388368_ (##cdr _g388370_) _g388370_))))
                    (##apply gxc#apply-find-proof-site__%
                             _g388365_
                             (symbolic-table-ref
                              _g388365_
                              'indexed:
                              absent-value)
                             (if (##eq? _g388367_ '#!missing-argument)
                                 _g388366_
                                 (##cons _g388367_ _g388366_)))))))
      _g388364_))
  (define gxc#apply-find-proof-site
    (lambda _%$%args383821383863%_
      (gxc#apply-find-proof-site__@ '#(indexed:) _%$%args383821383863%_)))
  (define gxc#element-union-operation?
    (lambda (_%name383772%_)
      (let ((_%rules383774%_
             (##structure-ref
              (let ()
                (declare (not safe))
                (gxc#current-compile-optimizer-info))
              '9
              gxc#optimizer-info::t
              '#f)))
        (let ((__tmp388375
               (lambda (_%rule383778%_)
                 (let ((_%head383780%_ (cadr _%rule383778%_)))
                   (if (eq? (cadr _%head383780%_) 'call-result)
                       (memq 'element-union (cddr _%head383780%_))
                       '#f))))
              (__tmp388374
               (let* ((_%h383789%_ _%rules383774%_)
                      (_%key383792%_ _%name383772%_)
                      (_%default383795%_ '())
                      (_%key383817%_
                       (let ((_%owner383809%_ _%h383789%_)
                             (_%candidate383811%_ _%key383792%_))
                         _%candidate383811%_)))
                 (##fast-call
                  __hash-ref__case1
                  _%h383789%_
                  _%key383817%_
                  _%default383795%_))))
          (##fast-call ormap__0 __tmp388375 __tmp388374)))))
  (define gxc#__find-indexed-operation-ref%
    (lambda (_%self383536%_ _%stx383537%_)
      (let* ((_%self383546%_ _%self383536%_)
             (_%$%g383558383571%_
              (lambda (_%$%g383559383568%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g383559383568%_))))
             (_%$%g383557383769%_
              (lambda (_%$%g383559383574%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g383559383574%_))
                    (let ((_%$%e383561383576%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g383559383574%_))))
                      (let ((_%$%hd383562383579%_ (##car _%$%e383561383576%_))
                            (_%$%tl383563383581%_ (##cdr _%$%e383561383576%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl383563383581%_))
                            (let ((_%$%e383564383584%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl383563383581%_))))
                              (let ((_%$%hd383565383587%_
                                     (##car _%$%e383564383584%_))
                                    (_%$%tl383566383589%_
                                     (##cdr _%$%e383564383584%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl383566383589%_))
                                    (let ((_%ops383604%_
                                           (##unchecked-structure-ref
                                            _%self383546%_
                                            '1
                                            '#f
                                            '#f))
                                          (_%name383607%_
                                           (let ()
                                             (##fast-call
                                              gxc#identifier-symbol
                                              _%$%hd383565383587%_))))
                                      (let ((_%$e383609%_
                                             (eq? _%name383607%_ 'values)))
                                        (if _%$e383609%_
                                            _%$e383609%_
                                            (let ((_%$e383644%_
                                                   (let* ((_%h383618%_
                                                           (##unchecked-structure-ref
                                                            _%ops383604%_
                                                            '1
                                                            '#f
                                                            '#f))
                                                          (_%key383621%_
                                                           _%name383607%_)
                                                          (_%key383642%_
                                                           (let ((_%owner383634%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%h383618%_)
                         (_%candidate383636%_ _%key383621%_))
                     _%candidate383636%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      __hash-get
                                                      _%h383618%_
                                                      _%key383642%_))))
                                              (if _%$e383644%_
                                                  _%$e383644%_
                                                  (let ((_%$e383679%_
                                                         (let* ((_%h383653%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##unchecked-structure-ref _%ops383604%_ '6 '#f '#f))
                        (_%key383656%_ _%name383607%_)
                        (_%key383677%_
                         (let ((_%owner383669%_ _%h383653%_)
                               (_%candidate383671%_ _%key383656%_))
                           _%candidate383671%_)))
                   (##fast-call __hash-get _%h383653%_ _%key383677%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if _%$e383679%_
                                                        _%$e383679%_
                                                        (let ((_%$e383714%_
                                                               (let* ((_%h383688%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (##unchecked-structure-ref
                                _%ops383604%_
                                '5
                                '#f
                                '#f))
                              (_%key383691%_ _%name383607%_)
                              (_%key383712%_
                               (let ((_%owner383704%_ _%h383688%_)
                                     (_%candidate383706%_ _%key383691%_))
                                 _%candidate383706%_)))
                         (##fast-call __hash-get _%h383688%_ _%key383712%_))))
                  (if _%$e383714%_
                      _%$e383714%_
                      (let ((_%$e383717%_
                             (let ()
                               (##fast-call
                                gxc#structural-rule
                                _%name383607%_
                                '(element-arguments traversal-arguments)))))
                        (if _%$e383717%_
                            _%$e383717%_
                            (let ((_%$e383720%_
                                   (let ()
                                     (##fast-call
                                      gxc#structural-rule
                                      _%name383607%_
                                      'unchecked-entry))))
                              (if _%$e383720%_
                                  _%$e383720%_
                                  (let ((_%$e383723%_
                                         (let ()
                                           (##fast-call
                                            gxc#structural-rule
                                            _%name383607%_
                                            'lookup-entry))))
                                    (if _%$e383723%_
                                        _%$e383723%_
                                        (let ((_%$e383726%_
                                               (let ()
                                                 (##fast-call
                                                  gxc#structural-rule
                                                  _%name383607%_
                                                  'project-path))))
                                          (if _%$e383726%_
                                              _%$e383726%_
                                              (let ((_%$e383729%_
                                                     (gxc#element-union-operation?
                                                      _%name383607%_)))
                                                (if _%$e383729%_
                                                    _%$e383729%_
                                                    (let* ((_%h383743%_
                                                            (##structure-ref
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gxc#current-compile-optimizer-info))
                     '13
                     gxc#optimizer-info::t
                     '#f))
                   (_%key383746%_ _%name383607%_)
                   (_%key383767%_
                    (let ((_%owner383759%_ _%h383743%_)
                          (_%candidate383761%_ _%key383746%_))
                      _%candidate383761%_)))
              (##fast-call
               __hash-get
               _%h383743%_
               _%key383767%_)))))))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g383558383571%_
                                       _%$%g383559383574%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g383558383571%_ _%$%g383559383574%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g383558383571%_ _%$%g383559383574%_))))))
        (declare (not safe))
        (_%$%g383557383769%_ _%stx383537%_))))
  (define gxc#find-indexed-operation-ref%
    (lambda (_%self383514%_ _%stx383515%_)
      (let ((_%self383524%_ _%self383514%_))
        (gxc#__find-indexed-operation-ref% _%self383524%_ _%stx383515%_))))
  (define gxc#find-proof-annotation%
    (lambda (_%self383441%_ _%stx383442%_)
      (let* ((_%$%g383444383461%_
              (lambda (_%$%g383445383458%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g383445383458%_))))
             (_%$%g383443383511%_
              (lambda (_%$%g383445383464%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g383445383464%_))
                    (let ((_%$%e383448383466%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g383445383464%_))))
                      (let ((_%$%hd383449383469%_ (##car _%$%e383448383466%_))
                            (_%$%tl383450383471%_ (##cdr _%$%e383448383466%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl383450383471%_))
                            (let ((_%$%e383451383474%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl383450383471%_))))
                              (let ((_%$%hd383452383477%_
                                     (##car _%$%e383451383474%_))
                                    (_%$%tl383453383479%_
                                     (##cdr _%$%e383451383474%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl383453383479%_))
                                    (let ((_%$%e383454383482%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl383453383479%_))))
                                      (let ((_%$%hd383455383485%_
                                             (##car _%$%e383454383482%_))
                                            (_%$%tl383456383487%_
                                             (##cdr _%$%e383454383482%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl383456383487%_))
                                            (let* ((_%tag383506%_
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd383452383477%_))
                                                        (let ()
                                                          (##fast-call
                                                           gxc#stx-car-e
                                                           _%$%hd383452383477%_))
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd383452383477%_))))
                                                   (_%$e383508%_
                                                    (memq _%tag383506%_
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
                                              (if _%$e383508%_
                                                  _%$e383508%_
                                                  (let ()
                                                    (##fast-call
                                                     gxc#compile-e__1
                                                     _%self383441%_
                                                     _%$%hd383455383485%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g383444383461%_
                                               _%$%g383445383464%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g383444383461%_
                                       _%$%g383445383464%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g383444383461%_ _%$%g383445383464%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g383444383461%_ _%$%g383445383464%_))))))
        (declare (not safe))
        (_%$%g383443383511%_ _%stx383442%_))))
  (define gxc#::proof-context::t
    (let ((__tmp388376
           (list gxc#::basic-xform-expression::t
                 gxc#::identity-special-form::t)))
      (##fast-call
       make-class-type
       'gxc#::proof-context::t
       '::proof-context
       __tmp388376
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
    (lambda (_%@@keywords383328%_
             _%$%facts383315383329%_
             _%$%refinement383316383331%_
             _%$%projections383317383333%_
             _%$%rules383318383335%_
             _%$%rewrite?383319383337%_
             _%$%effects383320383339%_
             _%$%split383321383341%_
             _%$%indexed383322383343%_
             _%$%predicates383323383345%_
             _%$%operations383324383347%_
             _%$%nominal-predicates383325383349%_)
      (let* ((_%facts383352%_
              (if (eq? _%$%facts383315383329%_ absent-value)
                  '#f
                  _%$%facts383315383329%_))
             (_%refinement383354%_
              (if (eq? _%$%refinement383316383331%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'refinement:))
                  _%$%refinement383316383331%_))
             (_%projections383356%_
              (if (eq? _%$%projections383317383333%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'projections:))
                  _%$%projections383317383333%_))
             (_%rules383358%_
              (if (eq? _%$%rules383318383335%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rules:))
                  _%$%rules383318383335%_))
             (_%rewrite?383360%_
              (if (eq? _%$%rewrite?383319383337%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rewrite?:))
                  _%$%rewrite?383319383337%_))
             (_%effects383362%_
              (if (eq? _%$%effects383320383339%_ absent-value)
                  '#f
                  _%$%effects383320383339%_))
             (_%split383364%_
              (if (eq? _%$%split383321383341%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'split:))
                  _%$%split383321383341%_))
             (_%indexed383366%_
              (if (eq? _%$%indexed383322383343%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'indexed:))
                  _%$%indexed383322383343%_))
             (_%predicates383368%_
              (if (eq? _%$%predicates383323383345%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'predicates:))
                  _%$%predicates383323383345%_))
             (_%operations383370%_
              (if (eq? _%$%operations383324383347%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'operations:))
                  _%$%operations383324383347%_))
             (_%nominal-predicates383372%_
              (if (eq? _%$%nominal-predicates383325383349%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument"
                           'nominal-predicates:))
                  _%$%nominal-predicates383325383349%_))
             (_%refinement383392%_ _%refinement383354%_)
             (_%projections383397%_ _%projections383356%_)
             (_%rules383400%_ _%rules383358%_)
             (_%rewrite?383403%_ _%rewrite?383360%_)
             (_%split383406%_ _%split383364%_)
             (_%indexed383409%_ _%indexed383366%_)
             (_%predicates383412%_ _%predicates383368%_)
             (_%operations383415%_ _%operations383370%_)
             (_%nominal-predicates383418%_ _%nominal-predicates383372%_))
        (##structure
         gxc#::proof-context::t
         _%facts383352%_
         _%refinement383392%_
         _%projections383397%_
         _%rules383400%_
         _%rewrite?383403%_
         _%effects383362%_
         _%split383406%_
         _%indexed383409%_
         _%predicates383412%_
         _%operations383415%_
         _%nominal-predicates383418%_))))
  (define gxc#__make-::proof-context__@
    (letrec ((_g388388_
              (lambda (_g388389_
                       #!optional
                       (_g388391_ '#!missing-argument)
                       #!rest
                       _g388390_)
                (if (##vector? _g388389_)
                    (let _g388392_ ((_g388394_ _g388391_) (_g388395_ #f))
                      (cond ((##not (##pair? _g388394_))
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
                                      _g388391_))
                            ((##keyword? (##car _g388394_))
                             (let _g388393_ ((_g388394_ _g388394_)
                                             (_g388377_ absent-value)
                                             (_g388378_ absent-value)
                                             (_g388379_ absent-value)
                                             (_g388380_ absent-value)
                                             (_g388381_ absent-value)
                                             (_g388382_ absent-value)
                                             (_g388383_ absent-value)
                                             (_g388384_ absent-value)
                                             (_g388385_ absent-value)
                                             (_g388386_ absent-value)
                                             (_g388387_ absent-value))
                               (if (##pair? _g388394_)
                                   (let ((_g388396_ (##car _g388394_))
                                         (_g388397_ (##cdr _g388394_)))
                                     (cond ((##not (##pair? _g388397_))
                                            (##apply keyword-dispatch
                                                     _g388389_
                                                     _g388388_
                                                     _g388391_))
                                           ((and (##eq? _g388396_ 'facts:)
                                                 (##eq? _g388377_
                                                        absent-value))
                                            (_g388393_
                                             (##cdr _g388397_)
                                             (##car _g388397_)
                                             _g388378_
                                             _g388379_
                                             _g388380_
                                             _g388381_
                                             _g388382_
                                             _g388383_
                                             _g388384_
                                             _g388385_
                                             _g388386_
                                             _g388387_))
                                           ((and (##eq? _g388396_ 'refinement:)
                                                 (##eq? _g388378_
                                                        absent-value))
                                            (_g388393_
                                             (##cdr _g388397_)
                                             _g388377_
                                             (##car _g388397_)
                                             _g388379_
                                             _g388380_
                                             _g388381_
                                             _g388382_
                                             _g388383_
                                             _g388384_
                                             _g388385_
                                             _g388386_
                                             _g388387_))
                                           ((and (##eq? _g388396_
                                                        'projections:)
                                                 (##eq? _g388379_
                                                        absent-value))
                                            (_g388393_
                                             (##cdr _g388397_)
                                             _g388377_
                                             _g388378_
                                             (##car _g388397_)
                                             _g388380_
                                             _g388381_
                                             _g388382_
                                             _g388383_
                                             _g388384_
                                             _g388385_
                                             _g388386_
                                             _g388387_))
                                           ((and (##eq? _g388396_ 'rules:)
                                                 (##eq? _g388380_
                                                        absent-value))
                                            (_g388393_
                                             (##cdr _g388397_)
                                             _g388377_
                                             _g388378_
                                             _g388379_
                                             (##car _g388397_)
                                             _g388381_
                                             _g388382_
                                             _g388383_
                                             _g388384_
                                             _g388385_
                                             _g388386_
                                             _g388387_))
                                           ((and (##eq? _g388396_ 'rewrite?:)
                                                 (##eq? _g388381_
                                                        absent-value))
                                            (_g388393_
                                             (##cdr _g388397_)
                                             _g388377_
                                             _g388378_
                                             _g388379_
                                             _g388380_
                                             (##car _g388397_)
                                             _g388382_
                                             _g388383_
                                             _g388384_
                                             _g388385_
                                             _g388386_
                                             _g388387_))
                                           ((and (##eq? _g388396_ 'effects:)
                                                 (##eq? _g388382_
                                                        absent-value))
                                            (_g388393_
                                             (##cdr _g388397_)
                                             _g388377_
                                             _g388378_
                                             _g388379_
                                             _g388380_
                                             _g388381_
                                             (##car _g388397_)
                                             _g388383_
                                             _g388384_
                                             _g388385_
                                             _g388386_
                                             _g388387_))
                                           ((and (##eq? _g388396_ 'split:)
                                                 (##eq? _g388383_
                                                        absent-value))
                                            (_g388393_
                                             (##cdr _g388397_)
                                             _g388377_
                                             _g388378_
                                             _g388379_
                                             _g388380_
                                             _g388381_
                                             _g388382_
                                             (##car _g388397_)
                                             _g388384_
                                             _g388385_
                                             _g388386_
                                             _g388387_))
                                           ((and (##eq? _g388396_ 'indexed:)
                                                 (##eq? _g388384_
                                                        absent-value))
                                            (_g388393_
                                             (##cdr _g388397_)
                                             _g388377_
                                             _g388378_
                                             _g388379_
                                             _g388380_
                                             _g388381_
                                             _g388382_
                                             _g388383_
                                             (##car _g388397_)
                                             _g388385_
                                             _g388386_
                                             _g388387_))
                                           ((and (##eq? _g388396_ 'predicates:)
                                                 (##eq? _g388385_
                                                        absent-value))
                                            (_g388393_
                                             (##cdr _g388397_)
                                             _g388377_
                                             _g388378_
                                             _g388379_
                                             _g388380_
                                             _g388381_
                                             _g388382_
                                             _g388383_
                                             _g388384_
                                             (##car _g388397_)
                                             _g388386_
                                             _g388387_))
                                           ((and (##eq? _g388396_ 'operations:)
                                                 (##eq? _g388386_
                                                        absent-value))
                                            (_g388393_
                                             (##cdr _g388397_)
                                             _g388377_
                                             _g388378_
                                             _g388379_
                                             _g388380_
                                             _g388381_
                                             _g388382_
                                             _g388383_
                                             _g388384_
                                             _g388385_
                                             (##car _g388397_)
                                             _g388387_))
                                           ((and (##eq? _g388396_
                                                        'nominal-predicates:)
                                                 (##eq? _g388387_
                                                        absent-value))
                                            (_g388393_
                                             (##cdr _g388397_)
                                             _g388377_
                                             _g388378_
                                             _g388379_
                                             _g388380_
                                             _g388381_
                                             _g388382_
                                             _g388383_
                                             _g388384_
                                             _g388385_
                                             _g388386_
                                             (##car _g388397_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g388389_
                                                     _g388388_
                                                     _g388391_))))
                                   (if _g388395_
                                       (begin
                                         (##set-cdr! _g388395_ '())
                                         (##apply gxc#__make-::proof-context__%
                                                  #f
                                                  _g388377_
                                                  _g388378_
                                                  _g388379_
                                                  _g388380_
                                                  _g388381_
                                                  _g388382_
                                                  _g388383_
                                                  _g388384_
                                                  _g388385_
                                                  _g388386_
                                                  _g388387_
                                                  _g388391_))
                                       (gxc#__make-::proof-context__%
                                        #f
                                        _g388377_
                                        _g388378_
                                        _g388379_
                                        _g388380_
                                        _g388381_
                                        _g388382_
                                        _g388383_
                                        _g388384_
                                        _g388385_
                                        _g388386_
                                        _g388387_)))))
                            ((or (##eq? (##car _g388394_) '#!key)
                                 (##eq? (##car _g388394_) '#!rest))
                             (##apply keyword-dispatch
                                      _g388389_
                                      _g388388_
                                      _g388391_))
                            (else (_g388392_ (##cdr _g388394_) _g388394_))))
                    (##apply gxc#__make-::proof-context__%
                             _g388389_
                             (symbolic-table-ref
                              _g388389_
                              'facts:
                              absent-value)
                             (symbolic-table-ref
                              _g388389_
                              'refinement:
                              absent-value)
                             (symbolic-table-ref
                              _g388389_
                              'projections:
                              absent-value)
                             (symbolic-table-ref
                              _g388389_
                              'rules:
                              absent-value)
                             (symbolic-table-ref
                              _g388389_
                              'rewrite?:
                              absent-value)
                             (symbolic-table-ref
                              _g388389_
                              'effects:
                              absent-value)
                             (symbolic-table-ref
                              _g388389_
                              'split:
                              absent-value)
                             (symbolic-table-ref
                              _g388389_
                              'indexed:
                              absent-value)
                             (symbolic-table-ref
                              _g388389_
                              'predicates:
                              absent-value)
                             (symbolic-table-ref
                              _g388389_
                              'operations:
                              absent-value)
                             (symbolic-table-ref
                              _g388389_
                              'nominal-predicates:
                              absent-value)
                             (if (##eq? _g388391_ '#!missing-argument)
                                 _g388390_
                                 (##cons _g388391_ _g388390_)))))))
      _g388388_))
  (define gxc#__make-::proof-context
    (lambda _%$%args383326383438%_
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
       _%$%args383326383438%_)))
  (define gxc#make-::proof-context__%
    (lambda (_%@@keywords383181%_
             _%$%facts383168383182%_
             _%$%refinement383169383184%_
             _%$%projections383170383186%_
             _%$%rules383171383188%_
             _%$%rewrite?383172383190%_
             _%$%effects383173383192%_
             _%$%split383174383194%_
             _%$%indexed383175383196%_
             _%$%predicates383176383198%_
             _%$%operations383177383200%_
             _%$%nominal-predicates383178383202%_)
      (let* ((_%facts383205%_
              (if (eq? _%$%facts383168383182%_ absent-value)
                  '#f
                  _%$%facts383168383182%_))
             (_%refinement383208%_
              (if (eq? _%$%refinement383169383184%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'refinement:))
                  _%$%refinement383169383184%_))
             (_%projections383210%_
              (if (eq? _%$%projections383170383186%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'projections:))
                  _%$%projections383170383186%_))
             (_%rules383212%_
              (if (eq? _%$%rules383171383188%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rules:))
                  _%$%rules383171383188%_))
             (_%rewrite?383214%_
              (if (eq? _%$%rewrite?383172383190%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rewrite?:))
                  _%$%rewrite?383172383190%_))
             (_%effects383216%_
              (if (eq? _%$%effects383173383192%_ absent-value)
                  '#f
                  _%$%effects383173383192%_))
             (_%split383219%_
              (if (eq? _%$%split383174383194%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'split:))
                  _%$%split383174383194%_))
             (_%indexed383221%_
              (if (eq? _%$%indexed383175383196%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'indexed:))
                  _%$%indexed383175383196%_))
             (_%predicates383223%_
              (if (eq? _%$%predicates383176383198%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'predicates:))
                  _%$%predicates383176383198%_))
             (_%operations383225%_
              (if (eq? _%$%operations383177383200%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'operations:))
                  _%$%operations383177383200%_))
             (_%nominal-predicates383227%_
              (if (eq? _%$%nominal-predicates383178383202%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument"
                           'nominal-predicates:))
                  _%$%nominal-predicates383178383202%_))
             (_%refinement383250%_
              (let ((_%val383247%_ _%refinement383208%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::refine-type-info::t
                       _%val383247%_))
                    _%val383247%_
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
                         _%val383247%_))
                      '#!void))))
             (_%projections383255%_
              (let ((_g388296_ _%projections383210%_))
                (if (##structure-direct-instance-of? _g388296_ 'HashTable::t)
                    _g388296_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g388296_)))))
             (_%rules383258%_
              (let ((_g388297_ _%rules383212%_))
                (if (##structure-direct-instance-of? _g388297_ 'HashTable::t)
                    _g388297_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g388297_)))))
             (_%rewrite?383264%_
              (let ((_%val383261%_ _%rewrite?383214%_))
                (if (boolean? _%val383261%_)
                    _%val383261%_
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
                         _%val383261%_))
                      '#!void))))
             (_%split383270%_
              (let ((_%val383267%_ _%split383219%_))
                (if (procedure? _%val383267%_)
                    _%val383267%_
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
                         _%val383267%_))
                      '#!void))))
             (_%indexed383276%_
              (let ((_%val383273%_ _%indexed383221%_))
                (if (##structure-direct-instance-of?
                     _%val383273%_
                     'gxc#indexed-operations::t)
                    _%val383273%_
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
                         _%val383273%_))
                      '#!void))))
             (_%predicates383282%_
              (let ((_%val383279%_ _%predicates383223%_))
                (if (procedure? _%val383279%_)
                    _%val383279%_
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
                         _%val383279%_))
                      '#!void))))
             (_%operations383285%_
              (let ((_g388298_ _%operations383225%_))
                (if (##structure-direct-instance-of? _g388298_ 'HashTable::t)
                    _g388298_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g388298_)))))
             (_%nominal-predicates383291%_
              (let ((_%val383288%_ _%nominal-predicates383227%_))
                (if (procedure? _%val383288%_)
                    _%val383288%_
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
                         _%val383288%_))
                      '#!void)))))
        (gxc#__make-::proof-context__%
         '#f
         _%facts383205%_
         _%refinement383250%_
         _%projections383255%_
         _%rules383258%_
         _%rewrite?383264%_
         _%effects383216%_
         _%split383270%_
         _%indexed383276%_
         _%predicates383282%_
         _%operations383285%_
         _%nominal-predicates383291%_))))
  (define gxc#make-::proof-context__@
    (letrec ((_g388409_
              (lambda (_g388410_
                       #!optional
                       (_g388412_ '#!missing-argument)
                       #!rest
                       _g388411_)
                (if (##vector? _g388410_)
                    (let _g388413_ ((_g388415_ _g388412_) (_g388416_ #f))
                      (cond ((##not (##pair? _g388415_))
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
                                      _g388412_))
                            ((##keyword? (##car _g388415_))
                             (let _g388414_ ((_g388415_ _g388415_)
                                             (_g388398_ absent-value)
                                             (_g388399_ absent-value)
                                             (_g388400_ absent-value)
                                             (_g388401_ absent-value)
                                             (_g388402_ absent-value)
                                             (_g388403_ absent-value)
                                             (_g388404_ absent-value)
                                             (_g388405_ absent-value)
                                             (_g388406_ absent-value)
                                             (_g388407_ absent-value)
                                             (_g388408_ absent-value))
                               (if (##pair? _g388415_)
                                   (let ((_g388417_ (##car _g388415_))
                                         (_g388418_ (##cdr _g388415_)))
                                     (cond ((##not (##pair? _g388418_))
                                            (##apply keyword-dispatch
                                                     _g388410_
                                                     _g388409_
                                                     _g388412_))
                                           ((and (##eq? _g388417_ 'facts:)
                                                 (##eq? _g388398_
                                                        absent-value))
                                            (_g388414_
                                             (##cdr _g388418_)
                                             (##car _g388418_)
                                             _g388399_
                                             _g388400_
                                             _g388401_
                                             _g388402_
                                             _g388403_
                                             _g388404_
                                             _g388405_
                                             _g388406_
                                             _g388407_
                                             _g388408_))
                                           ((and (##eq? _g388417_ 'refinement:)
                                                 (##eq? _g388399_
                                                        absent-value))
                                            (_g388414_
                                             (##cdr _g388418_)
                                             _g388398_
                                             (##car _g388418_)
                                             _g388400_
                                             _g388401_
                                             _g388402_
                                             _g388403_
                                             _g388404_
                                             _g388405_
                                             _g388406_
                                             _g388407_
                                             _g388408_))
                                           ((and (##eq? _g388417_
                                                        'projections:)
                                                 (##eq? _g388400_
                                                        absent-value))
                                            (_g388414_
                                             (##cdr _g388418_)
                                             _g388398_
                                             _g388399_
                                             (##car _g388418_)
                                             _g388401_
                                             _g388402_
                                             _g388403_
                                             _g388404_
                                             _g388405_
                                             _g388406_
                                             _g388407_
                                             _g388408_))
                                           ((and (##eq? _g388417_ 'rules:)
                                                 (##eq? _g388401_
                                                        absent-value))
                                            (_g388414_
                                             (##cdr _g388418_)
                                             _g388398_
                                             _g388399_
                                             _g388400_
                                             (##car _g388418_)
                                             _g388402_
                                             _g388403_
                                             _g388404_
                                             _g388405_
                                             _g388406_
                                             _g388407_
                                             _g388408_))
                                           ((and (##eq? _g388417_ 'rewrite?:)
                                                 (##eq? _g388402_
                                                        absent-value))
                                            (_g388414_
                                             (##cdr _g388418_)
                                             _g388398_
                                             _g388399_
                                             _g388400_
                                             _g388401_
                                             (##car _g388418_)
                                             _g388403_
                                             _g388404_
                                             _g388405_
                                             _g388406_
                                             _g388407_
                                             _g388408_))
                                           ((and (##eq? _g388417_ 'effects:)
                                                 (##eq? _g388403_
                                                        absent-value))
                                            (_g388414_
                                             (##cdr _g388418_)
                                             _g388398_
                                             _g388399_
                                             _g388400_
                                             _g388401_
                                             _g388402_
                                             (##car _g388418_)
                                             _g388404_
                                             _g388405_
                                             _g388406_
                                             _g388407_
                                             _g388408_))
                                           ((and (##eq? _g388417_ 'split:)
                                                 (##eq? _g388404_
                                                        absent-value))
                                            (_g388414_
                                             (##cdr _g388418_)
                                             _g388398_
                                             _g388399_
                                             _g388400_
                                             _g388401_
                                             _g388402_
                                             _g388403_
                                             (##car _g388418_)
                                             _g388405_
                                             _g388406_
                                             _g388407_
                                             _g388408_))
                                           ((and (##eq? _g388417_ 'indexed:)
                                                 (##eq? _g388405_
                                                        absent-value))
                                            (_g388414_
                                             (##cdr _g388418_)
                                             _g388398_
                                             _g388399_
                                             _g388400_
                                             _g388401_
                                             _g388402_
                                             _g388403_
                                             _g388404_
                                             (##car _g388418_)
                                             _g388406_
                                             _g388407_
                                             _g388408_))
                                           ((and (##eq? _g388417_ 'predicates:)
                                                 (##eq? _g388406_
                                                        absent-value))
                                            (_g388414_
                                             (##cdr _g388418_)
                                             _g388398_
                                             _g388399_
                                             _g388400_
                                             _g388401_
                                             _g388402_
                                             _g388403_
                                             _g388404_
                                             _g388405_
                                             (##car _g388418_)
                                             _g388407_
                                             _g388408_))
                                           ((and (##eq? _g388417_ 'operations:)
                                                 (##eq? _g388407_
                                                        absent-value))
                                            (_g388414_
                                             (##cdr _g388418_)
                                             _g388398_
                                             _g388399_
                                             _g388400_
                                             _g388401_
                                             _g388402_
                                             _g388403_
                                             _g388404_
                                             _g388405_
                                             _g388406_
                                             (##car _g388418_)
                                             _g388408_))
                                           ((and (##eq? _g388417_
                                                        'nominal-predicates:)
                                                 (##eq? _g388408_
                                                        absent-value))
                                            (_g388414_
                                             (##cdr _g388418_)
                                             _g388398_
                                             _g388399_
                                             _g388400_
                                             _g388401_
                                             _g388402_
                                             _g388403_
                                             _g388404_
                                             _g388405_
                                             _g388406_
                                             _g388407_
                                             (##car _g388418_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g388410_
                                                     _g388409_
                                                     _g388412_))))
                                   (if _g388416_
                                       (begin
                                         (##set-cdr! _g388416_ '())
                                         (##apply gxc#make-::proof-context__%
                                                  #f
                                                  _g388398_
                                                  _g388399_
                                                  _g388400_
                                                  _g388401_
                                                  _g388402_
                                                  _g388403_
                                                  _g388404_
                                                  _g388405_
                                                  _g388406_
                                                  _g388407_
                                                  _g388408_
                                                  _g388412_))
                                       (gxc#make-::proof-context__%
                                        #f
                                        _g388398_
                                        _g388399_
                                        _g388400_
                                        _g388401_
                                        _g388402_
                                        _g388403_
                                        _g388404_
                                        _g388405_
                                        _g388406_
                                        _g388407_
                                        _g388408_)))))
                            ((or (##eq? (##car _g388415_) '#!key)
                                 (##eq? (##car _g388415_) '#!rest))
                             (##apply keyword-dispatch
                                      _g388410_
                                      _g388409_
                                      _g388412_))
                            (else (_g388413_ (##cdr _g388415_) _g388415_))))
                    (##apply gxc#make-::proof-context__%
                             _g388410_
                             (symbolic-table-ref
                              _g388410_
                              'facts:
                              absent-value)
                             (symbolic-table-ref
                              _g388410_
                              'refinement:
                              absent-value)
                             (symbolic-table-ref
                              _g388410_
                              'projections:
                              absent-value)
                             (symbolic-table-ref
                              _g388410_
                              'rules:
                              absent-value)
                             (symbolic-table-ref
                              _g388410_
                              'rewrite?:
                              absent-value)
                             (symbolic-table-ref
                              _g388410_
                              'effects:
                              absent-value)
                             (symbolic-table-ref
                              _g388410_
                              'split:
                              absent-value)
                             (symbolic-table-ref
                              _g388410_
                              'indexed:
                              absent-value)
                             (symbolic-table-ref
                              _g388410_
                              'predicates:
                              absent-value)
                             (symbolic-table-ref
                              _g388410_
                              'operations:
                              absent-value)
                             (symbolic-table-ref
                              _g388410_
                              'nominal-predicates:
                              absent-value)
                             (if (##eq? _g388412_ '#!missing-argument)
                                 _g388411_
                                 (##cons _g388412_ _g388411_)))))))
      _g388409_))
  (define gxc#make-::proof-context
    (lambda _%$%args383179383311%_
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
       _%$%args383179383311%_)))
  (define gxc#__::proof-context-refinement-set!
    (lambda (_%$obj383142%_ _%refinement383143%_)
      (let* ((_%$obj383152%_ _%$obj383142%_)
             (_%refinement383157%_ _%refinement383143%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj383152%_
         'refinement
         _%refinement383157%_))))
  (define gxc#::proof-context-refinement-set!
    (lambda (_%$obj383110%_ _%refinement383111%_)
      (let* ((_%$obj383124%_
              (let ((_%val383121%_ _%$obj383110%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val383121%_))
                    _%val383121%_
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
                         _%val383121%_))
                      '#!void))))
             (_%refinement383132%_
              (let ((_%val383129%_ _%refinement383111%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::refine-type-info::t
                       _%val383129%_))
                    _%val383129%_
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
                         _%val383129%_))
                      '#!void)))))
        (gxc#__::proof-context-refinement-set!
         _%$obj383124%_
         _%refinement383132%_))))
  (define gxc#__::proof-context-projections-set!
    (lambda (_%$obj383085%_ _%projections383086%_)
      (let* ((_%$obj383095%_ _%$obj383085%_)
             (_%projections383100%_ _%projections383086%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj383095%_
         'projections
         _%projections383100%_))))
  (define gxc#::proof-context-projections-set!
    (lambda (_%$obj383056%_ _%projections383057%_)
      (let* ((_%$obj383070%_
              (let ((_%val383067%_ _%$obj383056%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val383067%_))
                    _%val383067%_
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
                         _%val383067%_))
                      '#!void))))
             (_%projections383075%_
              (let ((_g388299_ _%projections383057%_))
                (if (##structure-direct-instance-of? _g388299_ 'HashTable::t)
                    _g388299_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g388299_))))))
        (gxc#__::proof-context-projections-set!
         _%$obj383070%_
         _%projections383075%_))))
  (define gxc#__::proof-context-rules-set!
    (lambda (_%$obj383031%_ _%rules383032%_)
      (let* ((_%$obj383041%_ _%$obj383031%_) (_%rules383046%_ _%rules383032%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj383041%_
         'rules
         _%rules383046%_))))
  (define gxc#::proof-context-rules-set!
    (lambda (_%$obj383002%_ _%rules383003%_)
      (let* ((_%$obj383016%_
              (let ((_%val383013%_ _%$obj383002%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val383013%_))
                    _%val383013%_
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
                         _%val383013%_))
                      '#!void))))
             (_%rules383021%_
              (let ((_g388300_ _%rules383003%_))
                (if (##structure-direct-instance-of? _g388300_ 'HashTable::t)
                    _g388300_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g388300_))))))
        (gxc#__::proof-context-rules-set! _%$obj383016%_ _%rules383021%_))))
  (define gxc#__::proof-context-rewrite?-set!
    (lambda (_%$obj382977%_ _%rewrite?382978%_)
      (let* ((_%$obj382987%_ _%$obj382977%_)
             (_%rewrite?382992%_ _%rewrite?382978%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj382987%_
         'rewrite?
         _%rewrite?382992%_))))
  (define gxc#::proof-context-rewrite?-set!
    (lambda (_%$obj382945%_ _%rewrite?382946%_)
      (let* ((_%$obj382959%_
              (let ((_%val382956%_ _%$obj382945%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val382956%_))
                    _%val382956%_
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
                         _%val382956%_))
                      '#!void))))
             (_%rewrite?382967%_
              (let ((_%val382964%_ _%rewrite?382946%_))
                (if (boolean? _%val382964%_)
                    _%val382964%_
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
                         _%val382964%_))
                      '#!void)))))
        (gxc#__::proof-context-rewrite?-set!
         _%$obj382959%_
         _%rewrite?382967%_))))
  (define gxc#__::proof-context-split-set!
    (lambda (_%$obj382920%_ _%split382921%_)
      (let* ((_%$obj382930%_ _%$obj382920%_) (_%split382935%_ _%split382921%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj382930%_
         'split
         _%split382935%_))))
  (define gxc#::proof-context-split-set!
    (lambda (_%$obj382888%_ _%split382889%_)
      (let* ((_%$obj382902%_
              (let ((_%val382899%_ _%$obj382888%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val382899%_))
                    _%val382899%_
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
                         _%val382899%_))
                      '#!void))))
             (_%split382910%_
              (let ((_%val382907%_ _%split382889%_))
                (if (procedure? _%val382907%_)
                    _%val382907%_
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
                         _%val382907%_))
                      '#!void)))))
        (gxc#__::proof-context-split-set! _%$obj382902%_ _%split382910%_))))
  (define gxc#__::proof-context-indexed-set!
    (lambda (_%$obj382863%_ _%indexed382864%_)
      (let* ((_%$obj382873%_ _%$obj382863%_)
             (_%indexed382878%_ _%indexed382864%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj382873%_
         'indexed
         _%indexed382878%_))))
  (define gxc#::proof-context-indexed-set!
    (lambda (_%$obj382831%_ _%indexed382832%_)
      (let* ((_%$obj382845%_
              (let ((_%val382842%_ _%$obj382831%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val382842%_))
                    _%val382842%_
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
                         _%val382842%_))
                      '#!void))))
             (_%indexed382853%_
              (let ((_%val382850%_ _%indexed382832%_))
                (if (##structure-direct-instance-of?
                     _%val382850%_
                     'gxc#indexed-operations::t)
                    _%val382850%_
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
                         _%val382850%_))
                      '#!void)))))
        (gxc#__::proof-context-indexed-set!
         _%$obj382845%_
         _%indexed382853%_))))
  (define gxc#__::proof-context-predicates-set!
    (lambda (_%$obj382806%_ _%predicates382807%_)
      (let* ((_%$obj382816%_ _%$obj382806%_)
             (_%predicates382821%_ _%predicates382807%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj382816%_
         'predicates
         _%predicates382821%_))))
  (define gxc#::proof-context-predicates-set!
    (lambda (_%$obj382774%_ _%predicates382775%_)
      (let* ((_%$obj382788%_
              (let ((_%val382785%_ _%$obj382774%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val382785%_))
                    _%val382785%_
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
                         _%val382785%_))
                      '#!void))))
             (_%predicates382796%_
              (let ((_%val382793%_ _%predicates382775%_))
                (if (procedure? _%val382793%_)
                    _%val382793%_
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
                         _%val382793%_))
                      '#!void)))))
        (gxc#__::proof-context-predicates-set!
         _%$obj382788%_
         _%predicates382796%_))))
  (define gxc#__::proof-context-operations-set!
    (lambda (_%$obj382749%_ _%operations382750%_)
      (let* ((_%$obj382759%_ _%$obj382749%_)
             (_%operations382764%_ _%operations382750%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj382759%_
         'operations
         _%operations382764%_))))
  (define gxc#::proof-context-operations-set!
    (lambda (_%$obj382720%_ _%operations382721%_)
      (let* ((_%$obj382734%_
              (let ((_%val382731%_ _%$obj382720%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val382731%_))
                    _%val382731%_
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
                         _%val382731%_))
                      '#!void))))
             (_%operations382739%_
              (let ((_g388301_ _%operations382721%_))
                (if (##structure-direct-instance-of? _g388301_ 'HashTable::t)
                    _g388301_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g388301_))))))
        (gxc#__::proof-context-operations-set!
         _%$obj382734%_
         _%operations382739%_))))
  (define gxc#__::proof-context-nominal-predicates-set!
    (lambda (_%$obj382695%_ _%nominal-predicates382696%_)
      (let* ((_%$obj382705%_ _%$obj382695%_)
             (_%nominal-predicates382710%_ _%nominal-predicates382696%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj382705%_
         'nominal-predicates
         _%nominal-predicates382710%_))))
  (define gxc#::proof-context-nominal-predicates-set!
    (lambda (_%$obj382662%_ _%nominal-predicates382664%_)
      (let* ((_%$obj382677%_
              (let ((_%val382674%_ _%$obj382662%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val382674%_))
                    _%val382674%_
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
                         _%val382674%_))
                      '#!void))))
             (_%nominal-predicates382685%_
              (let ((_%val382682%_ _%nominal-predicates382664%_))
                (if (procedure? _%val382682%_)
                    _%val382682%_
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
                         _%val382682%_))
                      '#!void)))))
        (gxc#__::proof-context-nominal-predicates-set!
         _%$obj382677%_
         _%nominal-predicates382685%_))))
  (define gxc#::proof-context-bind-methods!
    (let ((__tmp388419
           (lambda ()
             (force gxc#::basic-xform-expression-bind-methods!)
             (force gxc#::identity-special-form-bind-methods!)
             (let () (##fast-call __seal-class! gxc#::proof-context::t)))))
      (##fast-call make-atomic-promise __tmp388419)))
  (define gxc#::proof-transfer::t
    (let ((__tmp388421 (list gxc#::void::t))
          (__tmp388420 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::proof-transfer::t
       '::proof-transfer
       __tmp388421
       '(facts context)
       __tmp388420
       '#f)))
  (define gxc#::proof-transfer?
    (let () (##fast-call __make-class-predicate gxc#::proof-transfer::t)))
  (define gxc#make-::proof-transfer
    (lambda _%$args382658%_
      (##apply make-instance gxc#::proof-transfer::t _%$args382658%_)))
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
    (let ((__tmp388422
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
      (##fast-call make-atomic-promise __tmp388422)))
  (define gxc#apply-proof-transfer__%
    (lambda (_%@@keywords382626%_
             _%$%facts382622382627%_
             _%$%context382623382628%_
             _%stx382629%_)
      (let* ((_%facts382632%_
              (if (eq? _%$%facts382622382627%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'facts:))
                  _%$%facts382622382627%_))
             (_%context382634%_
              (if (eq? _%$%context382623382628%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'context:))
                  _%$%context382623382628%_)))
        (force gxc#::proof-transfer-bind-methods!)
        (let* ((_%self382636%_
                (let ((__obj388303
                       (##structure gxc#::proof-transfer::t '#f '#f)))
                  (##unchecked-structure-set!
                   __obj388303
                   _%facts382632%_
                   '1
                   '#f
                   '#f)
                  (##unchecked-structure-set!
                   __obj388303
                   _%context382634%_
                   '2
                   '#f
                   '#f)
                  __obj388303))
               (__tmp388423
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self382636%_
                     _%stx382629%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp388423
           gxc#current-compile-method
           _%self382636%_)))))
  (define gxc#apply-proof-transfer__@
    (letrec ((_g388426_
              (lambda (_g388427_
                       #!optional
                       (_g388429_ '#!missing-argument)
                       #!rest
                       _g388428_)
                (if (##vector? _g388427_)
                    (let _g388430_ ((_g388432_ _g388429_) (_g388433_ #f))
                      (cond ((##not (##pair? _g388432_))
                             (##apply gxc#apply-proof-transfer__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g388429_))
                            ((##keyword? (##car _g388432_))
                             (let _g388431_ ((_g388432_ _g388432_)
                                             (_g388424_ absent-value)
                                             (_g388425_ absent-value))
                               (if (##pair? _g388432_)
                                   (let ((_g388434_ (##car _g388432_))
                                         (_g388435_ (##cdr _g388432_)))
                                     (cond ((##not (##pair? _g388435_))
                                            (##apply keyword-dispatch
                                                     _g388427_
                                                     _g388426_
                                                     _g388429_))
                                           ((and (##eq? _g388434_ 'facts:)
                                                 (##eq? _g388424_
                                                        absent-value))
                                            (_g388431_
                                             (##cdr _g388435_)
                                             (##car _g388435_)
                                             _g388425_))
                                           ((and (##eq? _g388434_ 'context:)
                                                 (##eq? _g388425_
                                                        absent-value))
                                            (_g388431_
                                             (##cdr _g388435_)
                                             _g388424_
                                             (##car _g388435_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g388427_
                                                     _g388426_
                                                     _g388429_))))
                                   (if _g388433_
                                       (begin
                                         (##set-cdr! _g388433_ '())
                                         (##apply gxc#apply-proof-transfer__%
                                                  #f
                                                  _g388424_
                                                  _g388425_
                                                  _g388429_))
                                       (gxc#apply-proof-transfer__%
                                        #f
                                        _g388424_
                                        _g388425_)))))
                            ((or (##eq? (##car _g388432_) '#!key)
                                 (##eq? (##car _g388432_) '#!rest))
                             (##apply keyword-dispatch
                                      _g388427_
                                      _g388426_
                                      _g388429_))
                            (else (_g388430_ (##cdr _g388432_) _g388432_))))
                    (##apply gxc#apply-proof-transfer__%
                             _g388427_
                             (symbolic-table-ref
                              _g388427_
                              'facts:
                              absent-value)
                             (symbolic-table-ref
                              _g388427_
                              'context:
                              absent-value)
                             (if (##eq? _g388429_ '#!missing-argument)
                                 _g388428_
                                 (##cons _g388429_ _g388428_)))))))
      _g388426_))
  (define gxc#apply-proof-transfer
    (lambda _%$%args382624382654%_
      (gxc#apply-proof-transfer__@
       '#(#f #f context: #f #f facts: #f #f #f)
       _%$%args382624382654%_)))
  (define gxc#__preserve-proof-facts%
    (lambda (_%self382599%_ _%stx382600%_)
      (let ((_%self382609%_ _%self382599%_))
        (##unchecked-structure-ref _%self382609%_ '1 '#f '#f))))
  (define gxc#preserve-proof-facts%
    (lambda (_%self382577%_ _%stx382578%_)
      (let ((_%self382587%_ _%self382577%_))
        (gxc#__preserve-proof-facts% _%self382587%_ _%stx382578%_))))
  (define gxc#forget-store-facts
    (lambda (_%facts382568%_ _%relations382569%_)
      (letrec ((_%affected?382571%_
                (lambda (_%proof382575%_)
                  (memq (car (##direct-structure-ref
                              _%proof382575%_
                              '1
                              gxc#inference-proof::t
                              '#f))
                        _%relations382569%_))))
        (if (let () (##fast-call ormap__0 _%affected?382571%_ _%facts382568%_))
            (filter (lambda (_%proof382573%_)
                      (not (let ()
                             (declare (not safe))
                             (_%affected?382571%_ _%proof382573%_))))
                    _%facts382568%_)
            _%facts382568%_))))
  (define gxc#__before-opaque-operation
    (lambda (_%context382546%_ _%facts382547%_)
      (let ((_%context382556%_ _%context382546%_))
        (gxc#forget-store-facts
         _%facts382547%_
         (##unchecked-structure-ref
          (let () (##fast-call unchecked-slot-ref _%context382556%_ 'indexed))
          '7
          '#f
          '#f)))))
  (define gxc#before-opaque-operation
    (lambda (_%context382524%_ _%facts382525%_)
      (let ((_%context382534%_ _%context382524%_))
        (gxc#__before-opaque-operation _%context382534%_ _%facts382525%_))))
  (define gxc#__transfer-proof-branch%
    (lambda (_%self382462%_ _%expr382463%_)
      (let* ((_%self382472%_ _%self382462%_)
             (_%context382484%_
              (##unchecked-structure-ref _%self382472%_ '2 '#f '#f)))
        (let ((__tmp388438
               (let* ((_%context382488%_ _%context382484%_)
                      (_%facts382491%_
                       (##unchecked-structure-ref _%self382472%_ '1 '#f '#f))
                      (_%context382495%_ _%context382488%_))
                 (gxc#__before-opaque-operation
                  _%context382495%_
                  _%facts382491%_)))
              (__tmp388437
               (let ((__obj388304 _%context382484%_))
                 (if (##structure-direct-instance-of?
                      __obj388304
                      'gxc#::proof-context::t)
                     (##unchecked-structure-ref __obj388304 '6 '#f '#f)
                     (##fast-call unchecked-slot-ref __obj388304 'effects))))
              (__tmp388436
               (lambda (_%$%g382501382503%_)
                 (let* ((_%stx382506%_ _%expr382463%_)
                        (_%policy382509%_ _%$%g382501382503%_)
                        (_%policy382516%_
                         (let ((_%val382513%_ _%policy382509%_))
                           (if (##structure-direct-instance-of?
                                _%val382513%_
                                'gxc#proof-effect::t)
                               _%val382513%_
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
                                    _%val382513%_))
                                 '#!void)))))
                   (##fast-call
                    gxc#__apply-mentions-effect__%
                    '#f
                    _%policy382516%_
                    _%stx382506%_)))))
          (##fast-call
           gxc#invalidate-proof-facts
           __tmp388438
           __tmp388437
           __tmp388436)))))
  (define gxc#transfer-proof-branch%
    (lambda (_%self382440%_ _%expr382441%_)
      (let ((_%self382450%_ _%self382440%_))
        (gxc#__transfer-proof-branch% _%self382450%_ _%expr382441%_))))
  (define gxc#__transfer-proof-let%
    (lambda (_%self382146%_ _%expr382147%_)
      (let* ((_%self382156%_ _%self382146%_)
             (_%__stx386896386897%_ _%expr382147%_)
             (_%$%g382170382210%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx386896386897%_)))))
        (let ((_%__kont386898386899%_
               (lambda (_%$%g382172382405%_)
                 (let* ((_%expr382418%_ _%$%g382172382405%_)
                        (_%facts382421%_
                         (##unchecked-structure-ref _%self382156%_ '1 '#f '#f))
                        (_%context382424%_
                         (##unchecked-structure-ref _%self382156%_ '2 '#f '#f))
                        (_%context382428%_ _%context382424%_))
                   (gxc#__transfer-proofs
                    _%expr382418%_
                    _%facts382421%_
                    _%context382428%_))))
              (_%__kont386900386901%_
               (lambda (_%$%g382182382278%_
                        _%$%g382183382279%_
                        _%$%g382184382280%_)
                 (let ((_%$%out382304382325%_
                        (let* ((_%expr382306%_ _%$%g382183382279%_)
                               (_%facts382309%_
                                (##unchecked-structure-ref
                                 _%self382156%_
                                 '1
                                 '#f
                                 '#f))
                               (_%context382312%_
                                (##unchecked-structure-ref
                                 _%self382156%_
                                 '2
                                 '#f
                                 '#f))
                               (_%context382316%_ _%context382312%_))
                          (gxc#__transfer-proofs
                           _%expr382306%_
                           _%facts382309%_
                           _%context382316%_))))
                   (if _%$%out382304382325%_
                       (let* ((_%out382327%_ _%$%out382304382325%_)
                              (_%source382329%_
                               (if (let ()
                                     (##fast-call
                                      gxc#mutable-binding?
                                      _%$%g382184382280%_))
                                   '#f
                                   (let ()
                                     (##fast-call
                                      gxc#proof-result-reference
                                      _%$%g382183382279%_)))))
                         (if _%source382329%_
                             (let* ((_%alias382331%_
                                     (##structure
                                      gxc#inference-proof::t
                                      (cons 'alias
                                            (cons (let ()
                                                    (##fast-call
                                                     gxc#identifier-symbol
                                                     _%$%g382184382280%_))
                                                  (cons (let ()
                                                          (##fast-call
                                                           gxc#proof-alias
                                                           _%source382329%_
                                                           _%out382327%_))
                                                        '())))
                                      _%expr382147%_
                                      '()))
                                    (_%result382355%_
                                     (let* ((_%expr382337%_
                                             _%$%g382182382278%_)
                                            (_%facts382340%_
                                             (cons _%alias382331%_
                                                   _%out382327%_))
                                            (_%context382343%_
                                             (##unchecked-structure-ref
                                              _%self382156%_
                                              '2
                                              '#f
                                              '#f))
                                            (_%context382347%_
                                             _%context382343%_))
                                       (gxc#__transfer-proofs
                                        _%expr382337%_
                                        _%facts382340%_
                                        _%context382347%_))))
                               (if _%result382355%_
                                   (remq _%alias382331%_ _%result382355%_)
                                   '#f))
                             (let* ((_%expr382358%_ _%$%g382182382278%_)
                                    (_%facts382361%_ _%out382327%_)
                                    (_%context382364%_
                                     (##unchecked-structure-ref
                                      _%self382156%_
                                      '2
                                      '#f
                                      '#f))
                                    (_%context382368%_ _%context382364%_))
                               (gxc#__transfer-proofs
                                _%expr382358%_
                                _%facts382361%_
                                _%context382368%_))))
                       '#f))))
              (_%__kont386902386903%_ (lambda () '#!void)))
          (let* ((_%__match386975386976%_
                  (lambda (_%$%e382185382222%_
                           _%$%hd382186382225%_
                           _%$%tl382187382227%_
                           _%$%e382188382230%_
                           _%$%hd382189382233%_
                           _%$%tl382190382235%_
                           _%$%e382191382238%_
                           _%$%hd382192382241%_
                           _%$%tl382193382243%_
                           _%$%e382194382246%_
                           _%$%hd382195382249%_
                           _%$%tl382196382251%_
                           _%$%e382197382254%_
                           _%$%hd382198382257%_
                           _%$%tl382199382259%_
                           _%$%e382200382262%_
                           _%$%hd382201382265%_
                           _%$%tl382202382267%_
                           _%$%e382203382270%_
                           _%$%hd382204382273%_
                           _%$%tl382205382275%_)
                    (let ((_%$%g382182382278%_ _%$%hd382204382273%_)
                          (_%$%g382183382279%_ _%$%hd382201382265%_)
                          (_%$%g382184382280%_ _%$%hd382198382257%_))
                      (if (let ()
                            (##fast-call gx#identifier? _%$%g382184382280%_))
                          (_%__kont386900386901%_
                           _%$%g382182382278%_
                           _%$%g382183382279%_
                           _%$%g382184382280%_)
                          (_%__kont386902386903%_)))))
                 (_%__match386937386938%_
                  (lambda (_%$%e382185382222%_
                           _%$%hd382186382225%_
                           _%$%tl382187382227%_
                           _%$%e382188382230%_
                           _%$%hd382189382233%_
                           _%$%tl382190382235%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd382189382233%_))
                        (let ((_%$%e382191382238%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd382189382233%_))))
                          (let ((_%$%tl382193382243%_
                                 (##cdr _%$%e382191382238%_))
                                (_%$%hd382192382241%_
                                 (##car _%$%e382191382238%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd382192382241%_))
                                (let ((_%$%e382194382246%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd382192382241%_))))
                                  (let ((_%$%tl382196382251%_
                                         (##cdr _%$%e382194382246%_))
                                        (_%$%hd382195382249%_
                                         (##car _%$%e382194382246%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd382195382249%_))
                                        (let ((_%$%e382197382254%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd382195382249%_))))
                                          (let ((_%$%tl382199382259%_
                                                 (##cdr _%$%e382197382254%_))
                                                (_%$%hd382198382257%_
                                                 (##car _%$%e382197382254%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl382199382259%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl382196382251%_))
                                                    (let ((_%$%e382200382262%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl382196382251%_))))
                                                      (let ((_%$%tl382202382267%_
                                                             (##cdr _%$%e382200382262%_))
                                                            (_%$%hd382201382265%_
                                                             (##car _%$%e382200382262%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl382202382267%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-null? _%$%tl382193382243%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl382190382235%_))
                            (let ((_%$%e382203382270%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl382190382235%_))))
                              (let ((_%$%tl382205382275%_
                                     (##cdr _%$%e382203382270%_))
                                    (_%$%hd382204382273%_
                                     (##car _%$%e382203382270%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl382205382275%_))
                                    (_%__match386975386976%_
                                     _%$%e382185382222%_
                                     _%$%hd382186382225%_
                                     _%$%tl382187382227%_
                                     _%$%e382188382230%_
                                     _%$%hd382189382233%_
                                     _%$%tl382190382235%_
                                     _%$%e382191382238%_
                                     _%$%hd382192382241%_
                                     _%$%tl382193382243%_
                                     _%$%e382194382246%_
                                     _%$%hd382195382249%_
                                     _%$%tl382196382251%_
                                     _%$%e382197382254%_
                                     _%$%hd382198382257%_
                                     _%$%tl382199382259%_
                                     _%$%e382200382262%_
                                     _%$%hd382201382265%_
                                     _%$%tl382202382267%_
                                     _%$%e382203382270%_
                                     _%$%hd382204382273%_
                                     _%$%tl382205382275%_)
                                    (_%__kont386902386903%_))))
                            (_%__kont386902386903%_))
                        (_%__kont386902386903%_))
                    (_%__kont386902386903%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont386902386903%_))
                                                (_%__kont386902386903%_))))
                                        (_%__kont386902386903%_))))
                                (_%__kont386902386903%_))))
                        (_%__kont386902386903%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx386896386897%_))
                (let ((_%$%e382173382381%_
                       (let () (##fast-call gx#stx-e _%__stx386896386897%_))))
                  (let ((_%$%tl382175382386%_ (##cdr _%$%e382173382381%_))
                        (_%$%hd382174382384%_ (##car _%$%e382173382381%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl382175382386%_))
                        (let ((_%$%e382176382389%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl382175382386%_))))
                          (let ((_%$%tl382178382394%_
                                 (##cdr _%$%e382176382389%_))
                                (_%$%hd382177382392%_
                                 (##car _%$%e382176382389%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%hd382177382392%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl382178382394%_))
                                    (let ((_%$%e382179382397%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl382178382394%_))))
                                      (let ((_%$%tl382181382402%_
                                             (##cdr _%$%e382179382397%_))
                                            (_%$%hd382180382400%_
                                             (##car _%$%e382179382397%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl382181382402%_))
                                            (_%__kont386898386899%_
                                             _%$%hd382180382400%_)
                                            (_%__kont386902386903%_))))
                                    (_%__kont386902386903%_))
                                (_%__match386937386938%_
                                 _%$%e382173382381%_
                                 _%$%hd382174382384%_
                                 _%$%tl382175382386%_
                                 _%$%e382176382389%_
                                 _%$%hd382177382392%_
                                 _%$%tl382178382394%_))))
                        (_%__kont386902386903%_))))
                (_%__kont386902386903%_)))))))
  (define gxc#transfer-proof-let%
    (lambda (_%self382124%_ _%expr382125%_)
      (let ((_%self382134%_ _%self382124%_))
        (gxc#__transfer-proof-let% _%self382134%_ _%expr382125%_))))
  (define gxc#__transfer-component-write
    (lambda (_%self381877%_
             _%expr381878%_
             _%body381879%_
             _%receiver381880%_
             _%meta381881%_)
      (let* ((_%self381890%_ _%self381877%_)
             (_%out381921%_
              (let* ((_%expr381902%_ _%body381879%_)
                     (_%facts381905%_
                      (##unchecked-structure-ref _%self381890%_ '1 '#f '#f))
                     (_%context381908%_
                      (##unchecked-structure-ref _%self381890%_ '2 '#f '#f))
                     (_%context381912%_ _%context381908%_))
                (gxc#__transfer-proofs
                 _%expr381902%_
                 _%facts381905%_
                 _%context381912%_))))
        (if _%out381921%_
            (let ((_%$e382121%_
                   (let* ((_%$%g381923381954%_
                           (lambda (_%$%g381924381951%_)
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g381924381951%_))))
                          (_%$%g381922382118%_
                           (lambda (_%$%g381924381957%_)
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%g381924381957%_))
                                 (let ((_%$%e381926381959%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%g381924381957%_))))
                                   (let ((_%$%hd381927381962%_
                                          (##car _%$%e381926381959%_))
                                         (_%$%tl381928381964%_
                                          (##cdr _%$%e381926381959%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl381928381964%_))
                                         (let ((_%$%e381929381967%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl381928381964%_))))
                                           (let ((_%$%hd381930381970%_
                                                  (##car _%$%e381929381967%_))
                                                 (_%$%tl381931381972%_
                                                  (##cdr _%$%e381929381967%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair/null?
                                                    _%$%hd381930381970%_))
                                                 (let ((_g388439_
                                                        (let ()
                                                          (##fast-call
                                                           gx#syntax-split-splice
                                                           _%$%hd381930381970%_
                                                           '0))))
                                                   (begin
                                                     #!void
                                                     (let ((_%$%target381932381975%_
                                                            (##values-ref
                                                             _g388439_
                                                             0))
                                                           (_%$%tl381934381977%_
                                                            (##values-ref
                                                             _g388439_
                                                             1)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl381934381977%_))
                                                           (letrec ((_%$%loop381935381980%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (lambda (_%$%hd381933381983%_
                                      _%$%arg381939381985%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd381933381983%_))
                                   (let ((_%$%e381936381987%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd381933381983%_))))
                                     (let ((_%$%lp-hd381937381990%_
                                            (##car _%$%e381936381987%_))
                                           (_%$%lp-tl381938381992%_
                                            (##cdr _%$%e381936381987%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%lp-hd381937381990%_))
                                           (let ((_%$%e381941381995%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%lp-hd381937381990%_))))
                                             (let ((_%$%hd381942381998%_
                                                    (##car _%$%e381941381995%_))
                                                   (_%$%tl381943382000%_
                                                    (##cdr _%$%e381941381995%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl381943382000%_))
                                                   (let ((_%$%e381944382003%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl381943382000%_))))
                                                     (let ((_%$%hd381945382006%_
                                                            (##car _%$%e381944382003%_))
                                                           (_%$%tl381946382008%_
                                                            (##cdr _%$%e381944382003%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl381946382008%_))
                                                           (let ((__tmp388440
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%hd381945382006%_ _%$%arg381939381985%_)))
                     (declare (not safe))
                     (_%$%loop381935381980%_
                      _%$%lp-tl381938381992%_
                      __tmp388440))
                   (let ()
                     (declare (not safe))
                     (_%$%g381923381954%_ _%$%g381924381957%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g381923381954%_
                                                      _%$%g381924381957%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g381923381954%_
                                              _%$%g381924381957%_)))))
                                   (let ((_%$%arg381940382011%_
                                          (reverse _%$%arg381939381985%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl381931381972%_))
                                         (let ((_%$%e381947382013%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl381931381972%_))))
                                           (let ((_%$%hd381948382016%_
                                                  (##car _%$%e381947382013%_))
                                                 (_%$%tl381949382018%_
                                                  (##cdr _%$%e381947382013%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl381949382018%_))
                                                 (let* ((_%args382046%_
                                                         (let ((__tmp388441
                                                                (lambda (_%$%g382038382041%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%g382039382043%_)
                          (cons _%$%g382038382041%_ _%$%g382039382043%_))))
                   (##fast-call
                    foldr__0
                    __tmp388441
                    '()
                    _%$%arg381940382011%_)))
                (_%target382048%_ (list-ref _%args382046%_ _%receiver381880%_))
                (_%$%name382050382052%_
                 (let ()
                   (##fast-call gxc#proof-result-reference _%target382048%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (if _%$%name382050382052%_
                                                       (let* ((_%name382054%_
                                                               _%$%name382050382052%_)
                                                              (_%$%before382055382091%_
                                                               (let ((__obj388305
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (let* ((_%self382077%_
                                      (let* ((_%self382057%_
                                              (##unchecked-structure-ref
                                               _%self381890%_
                                               '2
                                               '#f
                                               '#f))
                                             (_%facts382060%_
                                              (##unchecked-structure-ref
                                               _%self381890%_
                                               '1
                                               '#f
                                               '#f))
                                             (_%self382064%_ _%self382057%_))
                                        (gxc#__with-proof-facts
                                         _%self382064%_
                                         _%facts382060%_)))
                                     (_%operands382080%_ _%args382046%_)
                                     (_%self382084%_ _%self382077%_))
                                (gxc#__proof-operand-context
                                 _%self382084%_
                                 _%operands382080%_))))
                         (if (##structure-direct-instance-of?
                              __obj388305
                              'gxc#::proof-context::t)
                             (##unchecked-structure-ref __obj388305 '1 '#f '#f)
                             (##fast-call
                              unchecked-slot-ref
                              __obj388305
                              'facts)))))
                 (if _%$%before382055382091%_
                     (let* ((_%before382094%_ _%$%before382055382091%_)
                            (_%$%actual382096382098%_
                             (gxc#path-operand-type
                              (##unchecked-structure-ref
                               _%self381890%_
                               '2
                               '#f
                               '#f)
                              _%target382048%_
                              _%before382094%_)))
                       (if _%$%actual382096382098%_
                           (let* ((_%actual382100%_ _%$%actual382096382098%_)
                                  (_%$%_382101382103%_
                                   (let ()
                                     (##fast-call
                                      gxc#structural-type?
                                      _%actual382100%_))))
                             (if _%$%_382101382103%_
                                 (let* ((_%_382105%_ _%$%_382101382103%_)
                                        (_%$%type382106382108%_
                                         (let ()
                                           (##fast-call
                                            gxc#optimizer-admit-type
                                            _%expr381878%_
                                            _%meta381881%_))))
                                   (if _%$%type382106382108%_
                                       (let* ((_%type382110%_
                                               _%$%type382106382108%_)
                                              (_%$%_382111382113%_
                                               (let ()
                                                 (##fast-call
                                                  gxc#!invariant-argument=?
                                                  _%actual382100%_
                                                  _%type382110%_))))
                                         (if _%$%_382111382113%_
                                             (let* ((_%_382115%_
                                                     _%$%_382111382113%_)
                                                    (__tmp388442
                                                     (cons 'product-shape
                                                           (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gxc#proof-alias
                            _%name382054%_
                            _%before382094%_))
                         (cons _%type382110%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (##fast-call
                                                gxc#observe
                                                __tmp388442
                                                _%expr381878%_
                                                _%out381921%_))
                                             '#f))
                                       '#f))
                                 '#f))
                           '#f))
                     '#f))
               '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g381923381954%_
                                                    _%$%g381924381957%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g381923381954%_
                                            _%$%g381924381957%_))))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop381935381980%_ _%$%target381932381975%_ '())))
                   (let ()
                     (declare (not safe))
                     (_%$%g381923381954%_ _%$%g381924381957%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g381923381954%_
                                                    _%$%g381924381957%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g381923381954%_
                                            _%$%g381924381957%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g381923381954%_
                                    _%$%g381924381957%_))))))
                     (declare (not safe))
                     (_%$%g381922382118%_ _%body381879%_))))
              (if _%$e382121%_ _%$e382121%_ _%out381921%_))
            '#f))))
  (define gxc#transfer-component-write
    (lambda (_%self381852%_
             _%expr381853%_
             _%body381854%_
             _%receiver381855%_
             _%meta381856%_)
      (let ((_%self381865%_ _%self381852%_))
        (gxc#__transfer-component-write
         _%self381865%_
         _%expr381853%_
         _%body381854%_
         _%receiver381855%_
         _%meta381856%_))))
  (define gxc#__transfer-proof-annotation%
    (lambda (_%self381393%_ _%expr381394%_)
      (let* ((_%self381403%_ _%self381393%_)
             (_%__stx386978386979%_ _%expr381394%_)
             (_%$%g381419381497%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx386978386979%_)))))
        (let ((_%__kont386980386981%_ (lambda () '#f))
              (_%__kont386982386983%_
               (lambda ()
                 (##unchecked-structure-ref _%self381403%_ '1 '#f '#f)))
              (_%__kont386984386985%_
               (lambda (_%$%g381448381713%_
                        _%$%g381449381714%_
                        _%$%g381450381715%_)
                 (let* ((_%self381736%_ _%self381403%_)
                        (_%expr381739%_ _%expr381394%_)
                        (_%body381742%_ _%$%g381448381713%_)
                        (_%receiver381745%_
                         (let () (##fast-call gx#stx-e _%$%g381450381715%_)))
                        (_%meta381748%_
                         (let () (##fast-call gx#stx-e _%$%g381449381714%_)))
                        (_%self381752%_ _%self381736%_))
                   (gxc#__transfer-component-write
                    _%self381752%_
                    _%expr381739%_
                    _%body381742%_
                    _%receiver381745%_
                    _%meta381748%_))))
              (_%__kont386986386987%_
               (lambda (_%$%g381469381602%_)
                 (let ((_%$%out381616381637%_
                        (let* ((_%expr381618%_ _%$%g381469381602%_)
                               (_%facts381621%_
                                (##unchecked-structure-ref
                                 _%self381403%_
                                 '1
                                 '#f
                                 '#f))
                               (_%context381624%_
                                (##unchecked-structure-ref
                                 _%self381403%_
                                 '2
                                 '#f
                                 '#f))
                               (_%context381628%_ _%context381624%_))
                          (gxc#__transfer-proofs
                           _%expr381618%_
                           _%facts381621%_
                           _%context381628%_))))
                   (if _%$%out381616381637%_
                       (let* ((_%out381639%_ _%$%out381616381637%_)
                              (_%$e381657%_
                               (let ((_%$%name381640381642%_
                                      (let ()
                                        (##fast-call
                                         gxc#proof-result-reference
                                         _%$%g381469381602%_))))
                                 (if _%$%name381640381642%_
                                     (let* ((_%name381644%_
                                             _%$%name381640381642%_)
                                            (_%$%type381645381647%_
                                             (gxc#apply-result-ascription__%
                                              '#f
                                              (##unchecked-structure-ref
                                               _%self381403%_
                                               '2
                                               '#f
                                               '#f)
                                              _%$%g381469381602%_)))
                                       (if _%$%type381645381647%_
                                           (let* ((_%type381649%_
                                                   _%$%type381645381647%_)
                                                  (_%$%_381650381652%_
                                                   (let ()
                                                     (##fast-call
                                                      gxc#structural-type?
                                                      _%type381649%_))))
                                             (if _%$%_381650381652%_
                                                 (let* ((_%_381654%_
                                                         _%$%_381650381652%_)
                                                        (__tmp388443
                                                         (cons 'product-shape
                                                               (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (##fast-call
                                gxc#proof-alias
                                _%name381644%_
                                _%out381639%_))
                             (cons _%type381649%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    gxc#observe
                                                    __tmp388443
                                                    _%expr381394%_
                                                    _%out381639%_))
                                                 '#f))
                                           '#f))
                                     '#f))))
                         (if _%$e381657%_ _%$e381657%_ _%out381639%_))
                       '#f))))
              (_%__kont386988386989%_
               (lambda (_%$%g381482381526%_ _%$%g381483381527%_)
                 (let ((_%out381561%_
                        (let* ((_%expr381542%_ _%$%g381482381526%_)
                               (_%facts381545%_
                                (##unchecked-structure-ref
                                 _%self381403%_
                                 '1
                                 '#f
                                 '#f))
                               (_%context381548%_
                                (##unchecked-structure-ref
                                 _%self381403%_
                                 '2
                                 '#f
                                 '#f))
                               (_%context381552%_ _%context381548%_))
                          (gxc#__transfer-proofs
                           _%expr381542%_
                           _%facts381545%_
                           _%context381552%_))))
                   (if _%out381561%_
                       (let ((__tmp388445
                              (let ((__tmp388446
                                     (##unchecked-structure-ref
                                      _%self381403%_
                                      '2
                                      '#f
                                      '#f)))
                                (##fast-call
                                 unchecked-slot-ref
                                 __tmp388446
                                 'effects)))
                             (__tmp388444
                              (lambda (_%p381563%_)
                                (memq (##direct-structure-ref
                                       _%p381563%_
                                       '1
                                       gxc#proof-effect::t
                                       '#f)
                                      (let ()
                                        (##fast-call
                                         gxc#annotation-effects
                                         _%$%g381483381527%_))))))
                         (##fast-call
                          gxc#invalidate-proof-facts
                          _%out381561%_
                          __tmp388445
                          __tmp388444))
                       '#f)))))
          (let* ((_%__match387151387152%_
                  (lambda (_%$%e381484381502%_
                           _%$%hd381485381505%_
                           _%$%tl381486381507%_
                           _%$%e381487381510%_
                           _%$%hd381488381513%_
                           _%$%tl381489381515%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl381489381515%_))
                        (let ((_%$%e381490381518%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl381489381515%_))))
                          (let ((_%$%tl381492381523%_
                                 (##cdr _%$%e381490381518%_))
                                (_%$%hd381491381521%_
                                 (##car _%$%e381490381518%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl381492381523%_))
                                (_%__kont386988386989%_
                                 _%$%hd381491381521%_
                                 _%$%hd381488381513%_)
                                (let ()
                                  (declare (not safe))
                                  (_%$%g381419381497%_)))))
                        (let () (declare (not safe)) (_%$%g381419381497%_)))))
                 (_%__match387127387128%_
                  (lambda (_%$%e381470381570%_
                           _%$%hd381471381573%_
                           _%$%tl381472381575%_
                           _%$%e381473381578%_
                           _%$%hd381474381581%_
                           _%$%tl381475381583%_
                           _%$%e381476381586%_
                           _%$%hd381477381589%_
                           _%$%tl381478381591%_)
                    (if (let ()
                          (##fast-call
                           gx#stx-eq?
                           '@structural-check
                           _%$%hd381477381589%_))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl381478381591%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl381475381583%_))
                                (let ((_%$%e381479381594%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl381475381583%_))))
                                  (let ((_%$%tl381481381599%_
                                         (##cdr _%$%e381479381594%_))
                                        (_%$%hd381480381597%_
                                         (##car _%$%e381479381594%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl381481381599%_))
                                        (_%__kont386986386987%_
                                         _%$%hd381480381597%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g381419381497%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g381419381497%_)))
                            (_%__match387151387152%_
                             _%$%e381470381570%_
                             _%$%hd381471381573%_
                             _%$%tl381472381575%_
                             _%$%e381473381578%_
                             _%$%hd381474381581%_
                             _%$%tl381475381583%_))
                        (_%__match387151387152%_
                         _%$%e381470381570%_
                         _%$%hd381471381573%_
                         _%$%tl381472381575%_
                         _%$%e381473381578%_
                         _%$%hd381474381581%_
                         _%$%tl381475381583%_))))
                 (_%__match387083387084%_
                  (lambda (_%$%e381451381665%_
                           _%$%hd381452381668%_
                           _%$%tl381453381670%_
                           _%$%e381454381673%_
                           _%$%hd381455381676%_
                           _%$%tl381456381678%_
                           _%$%e381457381681%_
                           _%$%hd381458381684%_
                           _%$%tl381459381686%_)
                    (if (let ()
                          (##fast-call
                           gx#stx-eq?
                           '@component-write
                           _%$%hd381458381684%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl381459381686%_))
                            (let ((_%$%e381460381689%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl381459381686%_))))
                              (let ((_%$%tl381462381694%_
                                     (##cdr _%$%e381460381689%_))
                                    (_%$%hd381461381692%_
                                     (##car _%$%e381460381689%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl381462381694%_))
                                    (let ((_%$%e381463381697%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl381462381694%_))))
                                      (let ((_%$%tl381465381702%_
                                             (##cdr _%$%e381463381697%_))
                                            (_%$%hd381464381700%_
                                             (##car _%$%e381463381697%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl381465381702%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl381456381678%_))
                                                (let ((_%$%e381466381705%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl381456381678%_))))
                                                  (let ((_%$%tl381468381710%_
                                                         (##cdr _%$%e381466381705%_))
                                                        (_%$%hd381467381708%_
                                                         (##car _%$%e381466381705%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl381468381710%_))
                                                        (_%__kont386984386985%_
                                                         _%$%hd381467381708%_
                                                         _%$%hd381464381700%_
                                                         _%$%hd381461381692%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g381419381497%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g381419381497%_)))
                                            (_%__match387151387152%_
                                             _%$%e381451381665%_
                                             _%$%hd381452381668%_
                                             _%$%tl381453381670%_
                                             _%$%e381454381673%_
                                             _%$%hd381455381676%_
                                             _%$%tl381456381678%_))))
                                    (_%__match387151387152%_
                                     _%$%e381451381665%_
                                     _%$%hd381452381668%_
                                     _%$%tl381453381670%_
                                     _%$%e381454381673%_
                                     _%$%hd381455381676%_
                                     _%$%tl381456381678%_))))
                            (_%__match387151387152%_
                             _%$%e381451381665%_
                             _%$%hd381452381668%_
                             _%$%tl381453381670%_
                             _%$%e381454381673%_
                             _%$%hd381455381676%_
                             _%$%tl381456381678%_))
                        (_%__match387127387128%_
                         _%$%e381451381665%_
                         _%$%hd381452381668%_
                         _%$%tl381453381670%_
                         _%$%e381454381673%_
                         _%$%hd381455381676%_
                         _%$%tl381456381678%_
                         _%$%e381457381681%_
                         _%$%hd381458381684%_
                         _%$%tl381459381686%_))))
                 (_%__match387041387042%_
                  (lambda (_%$%e381433381768%_
                           _%$%hd381434381771%_
                           _%$%tl381435381773%_
                           _%$%e381436381776%_
                           _%$%hd381437381779%_
                           _%$%tl381438381781%_
                           _%$%e381439381784%_
                           _%$%hd381440381787%_
                           _%$%tl381441381789%_)
                    (if (let ()
                          (##fast-call
                           gx#stx-eq?
                           '@effect
                           _%$%hd381440381787%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl381441381789%_))
                            (let ((_%$%e381442381792%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl381441381789%_))))
                              (let ((_%$%tl381444381797%_
                                     (##cdr _%$%e381442381792%_))
                                    (_%$%hd381443381795%_
                                     (##car _%$%e381442381792%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd381443381795%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           'pure
                                           _%$%hd381443381795%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl381444381797%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl381438381781%_))
                                                (let ((_%$%e381445381800%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl381438381781%_))))
                                                  (let ((_%$%tl381447381805%_
                                                         (##cdr _%$%e381445381800%_))
                                                        (_%$%hd381446381803%_
                                                         (##car _%$%e381445381800%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl381447381805%_))
                                                        (_%__kont386982386983%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g381419381497%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g381419381497%_)))
                                            (_%__match387151387152%_
                                             _%$%e381433381768%_
                                             _%$%hd381434381771%_
                                             _%$%tl381435381773%_
                                             _%$%e381436381776%_
                                             _%$%hd381437381779%_
                                             _%$%tl381438381781%_))
                                        (_%__match387151387152%_
                                         _%$%e381433381768%_
                                         _%$%hd381434381771%_
                                         _%$%tl381435381773%_
                                         _%$%e381436381776%_
                                         _%$%hd381437381779%_
                                         _%$%tl381438381781%_))
                                    (_%__match387151387152%_
                                     _%$%e381433381768%_
                                     _%$%hd381434381771%_
                                     _%$%tl381435381773%_
                                     _%$%e381436381776%_
                                     _%$%hd381437381779%_
                                     _%$%tl381438381781%_))))
                            (_%__match387151387152%_
                             _%$%e381433381768%_
                             _%$%hd381434381771%_
                             _%$%tl381435381773%_
                             _%$%e381436381776%_
                             _%$%hd381437381779%_
                             _%$%tl381438381781%_))
                        (_%__match387083387084%_
                         _%$%e381433381768%_
                         _%$%hd381434381771%_
                         _%$%tl381435381773%_
                         _%$%e381436381776%_
                         _%$%hd381437381779%_
                         _%$%tl381438381781%_
                         _%$%e381439381784%_
                         _%$%hd381440381787%_
                         _%$%tl381441381789%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx386978386979%_))
                (let ((_%$%e381421381815%_
                       (let () (##fast-call gx#stx-e _%__stx386978386979%_))))
                  (let ((_%$%tl381423381820%_ (##cdr _%$%e381421381815%_))
                        (_%$%hd381422381818%_ (##car _%$%e381421381815%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl381423381820%_))
                        (let ((_%$%e381424381823%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl381423381820%_))))
                          (let ((_%$%tl381426381828%_
                                 (##cdr _%$%e381424381823%_))
                                (_%$%hd381425381826%_
                                 (##car _%$%e381424381823%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd381425381826%_))
                                (let ((_%$%e381427381831%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd381425381826%_))))
                                  (let ((_%$%tl381429381836%_
                                         (##cdr _%$%e381427381831%_))
                                        (_%$%hd381428381834%_
                                         (##car _%$%e381427381831%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd381428381834%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@abort
                                               _%$%hd381428381834%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl381429381836%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl381426381828%_))
                                                    (let ((_%$%e381430381839%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl381426381828%_))))
                                                      (let ((_%$%tl381432381844%_
                                                             (##cdr _%$%e381430381839%_))
                                                            (_%$%hd381431381842%_
                                                             (##car _%$%e381430381839%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl381432381844%_))
                                                            (_%__kont386980386981%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%g381419381497%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g381419381497%_)))
                                                (_%__match387151387152%_
                                                 _%$%e381421381815%_
                                                 _%$%hd381422381818%_
                                                 _%$%tl381423381820%_
                                                 _%$%e381424381823%_
                                                 _%$%hd381425381826%_
                                                 _%$%tl381426381828%_))
                                            (_%__match387041387042%_
                                             _%$%e381421381815%_
                                             _%$%hd381422381818%_
                                             _%$%tl381423381820%_
                                             _%$%e381424381823%_
                                             _%$%hd381425381826%_
                                             _%$%tl381426381828%_
                                             _%$%e381427381831%_
                                             _%$%hd381428381834%_
                                             _%$%tl381429381836%_))
                                        (_%__match387151387152%_
                                         _%$%e381421381815%_
                                         _%$%hd381422381818%_
                                         _%$%tl381423381820%_
                                         _%$%e381424381823%_
                                         _%$%hd381425381826%_
                                         _%$%tl381426381828%_))))
                                (_%__match387151387152%_
                                 _%$%e381421381815%_
                                 _%$%hd381422381818%_
                                 _%$%tl381423381820%_
                                 _%$%e381424381823%_
                                 _%$%hd381425381826%_
                                 _%$%tl381426381828%_))))
                        (let () (declare (not safe)) (_%$%g381419381497%_)))))
                (let () (declare (not safe)) (_%$%g381419381497%_))))))))
  (define gxc#transfer-proof-annotation%
    (lambda (_%self381371%_ _%expr381372%_)
      (let ((_%self381381%_ _%self381371%_))
        (gxc#__transfer-proof-annotation% _%self381381%_ _%expr381372%_))))
  (define gxc#__opaque-expression-facts
    (lambda (_%expr381311%_ _%facts381312%_ _%context381313%_)
      (let ((_%context381322%_ _%context381313%_))
        (let ((__tmp388449
               (let* ((_%context381334%_ _%context381322%_)
                      (_%facts381337%_ _%facts381312%_)
                      (_%context381341%_ _%context381334%_))
                 (gxc#__before-opaque-operation
                  _%context381341%_
                  _%facts381337%_)))
              (__tmp388448
               (let ()
                 (##fast-call unchecked-slot-ref _%context381322%_ 'effects)))
              (__tmp388447
               (lambda (_%$%g381348381350%_)
                 (let* ((_%stx381353%_ _%expr381311%_)
                        (_%policy381356%_ _%$%g381348381350%_)
                        (_%policy381363%_
                         (let ((_%val381360%_ _%policy381356%_))
                           (if (##structure-direct-instance-of?
                                _%val381360%_
                                'gxc#proof-effect::t)
                               _%val381360%_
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
                                    _%val381360%_))
                                 '#!void)))))
                   (##fast-call
                    gxc#__apply-mentions-effect__%
                    '#f
                    _%policy381363%_
                    _%stx381353%_)))))
          (##fast-call
           gxc#invalidate-proof-facts
           __tmp388449
           __tmp388448
           __tmp388447)))))
  (define gxc#opaque-expression-facts
    (lambda (_%expr381288%_ _%facts381289%_ _%context381290%_)
      (let ((_%context381299%_ _%context381290%_))
        (gxc#__opaque-expression-facts
         _%expr381288%_
         _%facts381289%_
         _%context381299%_))))
  (define gxc#__transfer-field-store
    (lambda (_%self381182%_
             _%expr381183%_
             _%op381184%_
             _%store381185%_
             _%receiver381186%_
             _%value381187%_)
      (let* ((_%self381196%_ _%self381182%_)
             (_%$%store381207381214%_ _%store381185%_)
             (_%$%E381209381217%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"No clause matching"
                         _%$%store381207381214%_
                         '([field . klass])))
                '#!void))
             (_%$%K381210381276%_
              (lambda (_%klass381220%_ _%field381221%_)
                (let* ((_%facts381223%_
                        (##unchecked-structure-ref _%self381196%_ '1 '#f '#f))
                       (_%target381225%_
                        (let ()
                          (##fast-call
                           gxc#proof-alias
                           _%receiver381186%_
                           _%facts381223%_)))
                       (_%term381227%_
                        (let ()
                          (##fast-call gxc#proof-operand _%value381187%_)))
                       (_%out381273%_
                        (if _%term381227%_
                            (let ((__tmp388455
                                   (cons _%field381221%_
                                         (cons _%target381225%_
                                               (cons (let ()
                                                       (##fast-call
                                                        gxc#proof-alias
                                                        _%term381227%_
                                                        _%facts381223%_))
                                                     '()))))
                                  (__tmp388450
                                   (let ((__tmp388454
                                          (gxc#forget-store-facts
                                           _%facts381223%_
                                           (cons _%field381221%_ '())))
                                         (__tmp388452
                                          (let ((__tmp388453
                                                 (##unchecked-structure-ref
                                                  _%self381196%_
                                                  '2
                                                  '#f
                                                  '#f)))
                                            (##fast-call
                                             unchecked-slot-ref
                                             __tmp388453
                                             'effects)))
                                         (__tmp388451
                                          (lambda (_%$%g381228381230%_)
                                            (let* ((_%policy381233%_
                                                    _%$%g381228381230%_)
                                                   (_%name381236%_
                                                    _%op381184%_)
                                                   (_%policy381240%_
                                                    _%policy381233%_))
                                              (##fast-call
                                               gxc#__procedure-has-effect?
                                               _%policy381240%_
                                               _%name381236%_)))))
                                     (##fast-call
                                      gxc#invalidate-proof-facts
                                      __tmp388454
                                      __tmp388452
                                      __tmp388451))))
                              (##fast-call
                               gxc#observe
                               __tmp388455
                               _%expr381183%_
                               __tmp388450))
                            (let* ((_%expr381255%_ _%expr381183%_)
                                   (_%facts381258%_ _%facts381223%_)
                                   (_%context381261%_
                                    (##unchecked-structure-ref
                                     _%self381196%_
                                     '2
                                     '#f
                                     '#f))
                                   (_%context381265%_ _%context381261%_))
                              (gxc#__opaque-expression-facts
                               _%expr381255%_
                               _%facts381258%_
                               _%context381265%_)))))
                  (if _%klass381220%_
                      (let ((__tmp388456
                             (cons 'nominal-type
                                   (cons _%target381225%_
                                         (cons _%klass381220%_ '())))))
                        (##fast-call
                         gxc#observe
                         __tmp388456
                         _%expr381183%_
                         _%out381273%_))
                      _%out381273%_)))))
        (if (pair? _%$%store381207381214%_)
            (let ((_%$%hd381211381279%_ (##car _%$%store381207381214%_))
                  (_%$%tl381212381281%_ (##cdr _%$%store381207381214%_)))
              (let* ((_%field381284%_ _%$%hd381211381279%_)
                     (_%klass381286%_ _%$%tl381212381281%_))
                (declare (not safe))
                (_%$%K381210381276%_ _%klass381286%_ _%field381284%_)))
            (let () (declare (not safe)) (_%$%E381209381217%_))))))
  (define gxc#transfer-field-store
    (lambda (_%self381156%_
             _%expr381157%_
             _%op381158%_
             _%store381159%_
             _%receiver381160%_
             _%value381161%_)
      (let ((_%self381170%_ _%self381156%_))
        (gxc#__transfer-field-store
         _%self381170%_
         _%expr381157%_
         _%op381158%_
         _%store381159%_
         _%receiver381160%_
         _%value381161%_))))
  (define gxc#__transfer-proof-call%
    (lambda (_%self380826%_ _%expr380827%_)
      (let ((_%self380836%_ _%self380826%_))
        (letrec* ((_%context380848%_
                   (##unchecked-structure-ref _%self380836%_ '2 '#f '#f)))
          (let* ((_%__stx387162387163%_ _%expr380827%_)
                 (_%$%g380853380882%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx387162387163%_)))))
            (let ((_%__kont387164387165%_
                   (lambda (_%$%g380855380948%_ _%$%g380856380949%_)
                     (let ((_%op380977%_
                            (let ()
                              (##fast-call
                               gxc#proof-operator
                               _%$%g380856380949%_)))
                           (_%args380978%_
                            (let ((__tmp388457
                                   (lambda (_%$%g380969380972%_
                                            _%$%g380970380974%_)
                                     (cons _%$%g380969380972%_
                                           _%$%g380970380974%_))))
                              (##fast-call
                               foldr__0
                               __tmp388457
                               '()
                               _%$%g380855380948%_))))
                       (if _%op380977%_
                           (let ((_%$e381067%_
                                  (let ((_%$%store380980381015%_
                                         (let* ((_%h380989%_
                                                 (##unchecked-structure-ref
                                                  (let ((__obj388306
                                                         _%context380848%_))
                                                    (if (##structure-direct-instance-of?
                                                         __obj388306
                                                         'gxc#::proof-context::t)
                                                        (##unchecked-structure-ref
                                                         __obj388306
                                                         '8
                                                         '#f
                                                         '#f)
                                                        (##fast-call
                                                         unchecked-slot-ref
                                                         __obj388306
                                                         'indexed)))
                                                  '6
                                                  '#f
                                                  '#f))
                                                (_%key380992%_ _%op380977%_)
                                                (_%key381013%_
                                                 (let ((_%owner381005%_
                                                        _%h380989%_)
                                                       (_%candidate381007%_
                                                        _%key380992%_))
                                                   _%candidate381007%_)))
                                           (##fast-call
                                            __hash-get
                                            _%h380989%_
                                            _%key381013%_))))
                                    (if _%$%store380980381015%_
                                        (let* ((_%store381018%_
                                                _%$%store380980381015%_)
                                               (_%$%_381020381022%_
                                                (##fx= (length _%args380978%_)
                                                       '2)))
                                          (if _%$%_381020381022%_
                                              (let* ((_%_381024%_
                                                      _%$%_381020381022%_)
                                                     (_%$%receiver381025381027%_
                                                      (let ((__tmp388458
                                                             (car _%args380978%_)))
                                                        (##fast-call
                                                         gxc#proof-operand
                                                         __tmp388458))))
                                                (if _%$%receiver381025381027%_
                                                    (let* ((_%receiver381029%_
                                                            _%$%receiver381025381027%_)
                                                           (_%self381032%_
                                                            _%self380836%_)
                                                           (_%expr381035%_
                                                            _%expr380827%_)
                                                           (_%op381038%_
                                                            _%op380977%_)
                                                           (_%store381041%_
                                                            _%store381018%_)
                                                           (_%receiver381044%_
                                                            _%receiver381029%_)
                                                           (_%value381047%_
                                                            (cadr _%args380978%_))
                                                           (_%self381051%_
                                                            _%self381032%_))
                                                      (gxc#__transfer-field-store
                                                       _%self381051%_
                                                       _%expr381035%_
                                                       _%op381038%_
                                                       _%store381041%_
                                                       _%receiver381044%_
                                                       _%value381047%_))
                                                    '#f))
                                              '#f))
                                        '#f))))
                             (if _%$e381067%_
                                 _%$e381067%_
                                 (let ((_%$e381123%_
                                        (if (let* ((_%h381076%_
                                                    (##unchecked-structure-ref
                                                     (let ((__obj388307
                                                            _%context380848%_))
                                                       (if (##structure-direct-instance-of?
                                                            __obj388307
                                                            'gxc#::proof-context::t)
                                                           (##unchecked-structure-ref
                                                            __obj388307
                                                            '8
                                                            '#f
                                                            '#f)
                                                           (##fast-call
                                                            unchecked-slot-ref
                                                            __obj388307
                                                            'indexed)))
                                                     '1
                                                     '#f
                                                     '#f))
                                                   (_%key381079%_ _%op380977%_)
                                                   (_%key381100%_
                                                    (let ((_%owner381092%_
                                                           _%h381076%_)
                                                          (_%candidate381094%_
                                                           _%key381079%_))
                                                      _%candidate381094%_)))
                                              (##fast-call
                                               __hash-get
                                               _%h381076%_
                                               _%key381100%_))
                                            (let ((_%$%call381101381103%_
                                                   (let ((__tmp388459
                                                          (##unchecked-structure-ref
                                                           _%self380836%_
                                                           '1
                                                           '#f
                                                           '#f)))
                                                     (##fast-call
                                                      gxc#proof-call__%
                                                      _%expr380827%_
                                                      __tmp388459))))
                                              (if _%$%call381101381103%_
                                                  (let* ((_%call381105%_
                                                          _%$%call381101381103%_)
                                                         (_%rules381107%_
                                                          (let ((__obj388308
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%context380848%_))
                    (if (##structure-direct-instance-of?
                         __obj388308
                         'gxc#::proof-context::t)
                        (##unchecked-structure-ref __obj388308 '4 '#f '#f)
                        (##fast-call unchecked-slot-ref __obj388308 'rules))))
                 (_%goal381110%_ (cons 'public-call _%call381105%_))
                 (_%rules381114%_ _%rules381107%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     gxc#__inference-obligations
                                                     _%rules381114%_
                                                     _%goal381110%_))
                                                  '#f))
                                            '#f)))
                                   (if _%$e381123%_
                                       (let ((_%checks381126%_ _%$e381123%_))
                                         (let ((__tmp388464
                                                (lambda (_%goal381128%_
                                                         _%out381129%_)
                                                  (let ()
                                                    (##fast-call
                                                     gxc#observe
                                                     _%goal381128%_
                                                     _%expr380827%_
                                                     _%out381129%_))))
                                               (__tmp388460
                                                (let ((__tmp388463
                                                       (##unchecked-structure-ref
                                                        _%self380836%_
                                                        '1
                                                        '#f
                                                        '#f))
                                                      (__tmp388462
                                                       (let ((__obj388309
                                                              _%context380848%_))
                                                         (if (##structure-direct-instance-of?
                                                              __obj388309
                                                              'gxc#::proof-context::t)
                                                             (##unchecked-structure-ref
                                                              __obj388309
                                                              '6
                                                              '#f
                                                              '#f)
                                                             (##fast-call
                                                              unchecked-slot-ref
                                                              __obj388309
                                                              'effects))))
                                                      (__tmp388461
                                                       (lambda (_%$%g381130381132%_)
                                                         (let* ((_%policy381135%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g381130381132%_)
                        (_%name381138%_ _%op380977%_)
                        (_%policy381142%_ _%policy381135%_))
                   (##fast-call
                    gxc#__procedure-has-effect?
                    _%policy381142%_
                    _%name381138%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (##fast-call
                                                   gxc#invalidate-proof-facts
                                                   __tmp388463
                                                   __tmp388462
                                                   __tmp388461))))
                                           (##fast-call
                                            foldl__0
                                            __tmp388464
                                            __tmp388460
                                            _%checks381126%_)))
                                       '#!void))))
                           '#!void))))
                  (_%__kont387168387169%_ (lambda () '#!void)))
              (let ((_%__match387207387208%_
                     (lambda (_%$%e380857380894%_
                              _%$%hd380858380897%_
                              _%$%tl380859380899%_
                              _%$%e380860380902%_
                              _%$%hd380861380905%_
                              _%$%tl380862380907%_
                              _%$%e380863380910%_
                              _%$%hd380864380913%_
                              _%$%tl380865380915%_
                              _%$%e380866380918%_
                              _%$%hd380867380921%_
                              _%$%tl380868380923%_
                              _%__splice387166387167%_
                              _%$%target380869380926%_
                              _%$%tl380871380928%_)
                       (letrec ((_%$%loop380872380931%_
                                 (lambda (_%$%hd380870380934%_
                                          _%$%arg380876380936%_)
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd380870380934%_))
                                       (let ((_%$%e380873380938%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd380870380934%_))))
                                         (let ((_%$%lp-tl380875380943%_
                                                (##cdr _%$%e380873380938%_))
                                               (_%$%lp-hd380874380941%_
                                                (##car _%$%e380873380938%_)))
                                           (let ((__tmp388465
                                                  (cons _%$%lp-hd380874380941%_
                                                        _%$%arg380876380936%_)))
                                             (declare (not safe))
                                             (_%$%loop380872380931%_
                                              _%$%lp-tl380875380943%_
                                              __tmp388465))))
                                       (let ((_%$%arg380877380946%_
                                              (reverse _%$%arg380876380936%_)))
                                         (_%__kont387164387165%_
                                          _%$%arg380877380946%_
                                          _%$%hd380867380921%_))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop380872380931%_
                            _%$%target380869380926%_
                            '()))))))
                (if (let () (##fast-call gx#stx-pair? _%__stx387162387163%_))
                    (let ((_%$%e380857380894%_
                           (let ()
                             (##fast-call gx#stx-e _%__stx387162387163%_))))
                      (let ((_%$%tl380859380899%_ (##cdr _%$%e380857380894%_))
                            (_%$%hd380858380897%_ (##car _%$%e380857380894%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl380859380899%_))
                            (let ((_%$%e380860380902%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl380859380899%_))))
                              (let ((_%$%tl380862380907%_
                                     (##cdr _%$%e380860380902%_))
                                    (_%$%hd380861380905%_
                                     (##car _%$%e380860380902%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd380861380905%_))
                                    (let ((_%$%e380863380910%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd380861380905%_))))
                                      (let ((_%$%tl380865380915%_
                                             (##cdr _%$%e380863380910%_))
                                            (_%$%hd380864380913%_
                                             (##car _%$%e380863380910%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd380864380913%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#ref
                                                   _%$%hd380864380913%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl380865380915%_))
                                                    (let ((_%$%e380866380918%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl380865380915%_))))
                                                      (let ((_%$%tl380868380923%_
                                                             (##cdr _%$%e380866380918%_))
                                                            (_%$%hd380867380921%_
                                                             (##car _%$%e380866380918%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl380868380923%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair/null? _%$%tl380862380907%_))
                        (let ((_%__splice387166387167%_
                               (let ()
                                 (##fast-call
                                  gx#syntax-split-splice->vector
                                  _%$%tl380862380907%_
                                  '0))))
                          (let ((_%$%tl380871380928%_
                                 (##vector-ref _%__splice387166387167%_ '1))
                                (_%$%target380869380926%_
                                 (##vector-ref _%__splice387166387167%_ '0)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl380871380928%_))
                                (_%__match387207387208%_
                                 _%$%e380857380894%_
                                 _%$%hd380858380897%_
                                 _%$%tl380859380899%_
                                 _%$%e380860380902%_
                                 _%$%hd380861380905%_
                                 _%$%tl380862380907%_
                                 _%$%e380863380910%_
                                 _%$%hd380864380913%_
                                 _%$%tl380865380915%_
                                 _%$%e380866380918%_
                                 _%$%hd380867380921%_
                                 _%$%tl380868380923%_
                                 _%__splice387166387167%_
                                 _%$%target380869380926%_
                                 _%$%tl380871380928%_)
                                (_%__kont387168387169%_))))
                        (_%__kont387168387169%_))
                    (_%__kont387168387169%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont387168387169%_))
                                                (_%__kont387168387169%_))
                                            (_%__kont387168387169%_))))
                                    (_%__kont387168387169%_))))
                            (_%__kont387168387169%_))))
                    (_%__kont387168387169%_)))))))))
  (define gxc#transfer-proof-call%
    (lambda (_%self380804%_ _%expr380805%_)
      (let ((_%self380814%_ _%self380804%_))
        (gxc#__transfer-proof-call% _%self380814%_ _%expr380805%_))))
  (define gxc#__transfer-proofs
    (lambda (_%expr380755%_ _%facts380756%_ _%context380757%_)
      (let* ((_%context380766%_ _%context380757%_)
             (_%out380778%_
              (gxc#apply-proof-transfer__%
               '#f
               _%facts380756%_
               _%context380766%_
               _%expr380755%_)))
        (if (eq? _%out380778%_ '#!void)
            (if (##structure-instance-of?
                 (let ()
                   (##fast-call
                    gxc#apply-basic-expression-type
                    _%expr380755%_))
                 'gxc#!abort::t)
                '#f
                (let* ((_%expr380783%_ _%expr380755%_)
                       (_%facts380786%_ _%facts380756%_)
                       (_%context380789%_ _%context380766%_)
                       (_%context380793%_ _%context380789%_))
                  (gxc#__opaque-expression-facts
                   _%expr380783%_
                   _%facts380786%_
                   _%context380793%_)))
            _%out380778%_))))
  (define gxc#transfer-proofs
    (lambda (_%expr380732%_ _%facts380733%_ _%context380734%_)
      (let ((_%context380743%_ _%context380734%_))
        (gxc#__transfer-proofs
         _%expr380732%_
         _%facts380733%_
         _%context380743%_))))
  (define gxc#__observe-predicate
    (lambda (_%self380701%_
             _%pred380702%_
             _%name380703%_
             _%source380704%_
             _%facts380705%_)
      (let ((_%self380714%_ _%self380701%_))
        (let ((__tmp388469
               (lambda (_%call380726%_ _%f380727%_)
                 (let ((__tmp388470 (cons 'true _%call380726%_)))
                   (##fast-call
                    gxc#observe
                    __tmp388470
                    _%source380704%_
                    _%f380727%_))))
              (__tmp388466
               (let ((_%$e380729%_
                      (let ((__tmp388468
                             (let ()
                               (##fast-call
                                unchecked-slot-ref
                                _%self380714%_
                                'predicates)))
                            (__tmp388467
                             (cons _%pred380702%_ (cons _%name380703%_ '()))))
                        (declare (not safe))
                        (__tmp388468 __tmp388467))))
                 (if _%$e380729%_ _%$e380729%_ '()))))
          (##fast-call foldl__0 __tmp388469 _%facts380705%_ __tmp388466)))))
  (define gxc#observe-predicate
    (lambda (_%self380676%_
             _%pred380677%_
             _%name380678%_
             _%source380679%_
             _%facts380680%_)
      (let ((_%self380689%_ _%self380676%_))
        (gxc#__observe-predicate
         _%self380689%_
         _%pred380677%_
         _%name380678%_
         _%source380679%_
         _%facts380680%_))))
  (define gxc#__observe-call-result
    (lambda (_%self380396%_ _%name380397%_ _%rhs380398%_ _%facts380399%_)
      (let* ((_%self380408%_ _%self380396%_)
             (_%__stx387210387211%_ _%rhs380398%_)
             (_%$%g380421380450%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx387210387211%_)))))
        (let ((_%__kont387212387213%_
               (lambda (_%$%g380423380516%_ _%$%g380424380517%_)
                 (let ((_%$e380578%_
                        (if (pair? (let ((__tmp388471
                                          (lambda (_%$%g380538380541%_
                                                   _%$%g380539380543%_)
                                            (cons _%$%g380538380541%_
                                                  _%$%g380539380543%_))))
                                     (##fast-call
                                      foldr__0
                                      __tmp388471
                                      '()
                                      _%$%g380423380516%_)))
                            (let* ((_%h380552%_
                                    (##unchecked-structure-ref
                                     (let ()
                                       (##fast-call
                                        unchecked-slot-ref
                                        _%self380408%_
                                        'indexed))
                                     '3
                                     '#f
                                     '#f))
                                   (_%key380555%_
                                    (let ()
                                      (##fast-call
                                       gxc#proof-operator
                                       _%$%g380424380517%_)))
                                   (_%key380576%_
                                    (let ((_%owner380568%_ _%h380552%_)
                                          (_%candidate380570%_ _%key380555%_))
                                      _%candidate380570%_)))
                              (##fast-call
                               __hash-get
                               _%h380552%_
                               _%key380576%_))
                            '#f)))
                   (if _%$e380578%_
                       (let* ((_%kind380581%_ _%$e380578%_)
                              (_%out380583%_
                               (let ((__tmp388474
                                      (cons _%kind380581%_
                                            (cons _%name380397%_ '())))
                                     (__tmp388472
                                      (let ((__tmp388473
                                             (cons 'mutable
                                                   (cons _%name380397%_ '()))))
                                        (##fast-call
                                         gxc#observe
                                         __tmp388473
                                         _%rhs380398%_
                                         _%facts380399%_))))
                                 (##fast-call
                                  gxc#observe
                                  __tmp388474
                                  _%rhs380398%_
                                  __tmp388472)))
                              (_%$e380592%_
                               (let ((__tmp388475
                                      (car (let ((__tmp388476
                                                  (lambda (_%$%g380584380587%_
                                                           _%$%g380585380589%_)
                                                    (cons _%$%g380584380587%_
                                                          _%$%g380585380589%_))))
                                             (##fast-call
                                              foldr__0
                                              __tmp388476
                                              '()
                                              _%$%g380423380516%_)))))
                                 (##fast-call gxc#proof-operand __tmp388475))))
                         (if _%$e380592%_
                             (let* ((_%n380595%_ _%$e380592%_)
                                    (__tmp388477
                                     (cons 'extent
                                           (cons _%name380397%_
                                                 (cons (let ()
                                                         (##fast-call
                                                          gxc#proof-alias
                                                          _%n380595%_
                                                          _%facts380399%_))
                                                       '())))))
                               (##fast-call
                                gxc#observe
                                __tmp388477
                                _%rhs380398%_
                                _%out380583%_))
                             _%out380583%_))
                       (let ((_%$e380630%_
                              (let* ((_%h380604%_
                                      (##unchecked-structure-ref
                                       (let ()
                                         (##fast-call
                                          unchecked-slot-ref
                                          _%self380408%_
                                          'indexed))
                                       '9
                                       '#f
                                       '#f))
                                     (_%key380607%_
                                      (let ()
                                        (##fast-call
                                         gxc#proof-operator
                                         _%$%g380424380517%_)))
                                     (_%key380628%_
                                      (let ((_%owner380620%_ _%h380604%_)
                                            (_%candidate380622%_
                                             _%key380607%_))
                                        _%candidate380622%_)))
                                (##fast-call
                                 __hash-get
                                 _%h380604%_
                                 _%key380628%_))))
                         (if _%$e380630%_
                             (let ((_%relation380634%_ _%$e380630%_))
                               (let _%loop380637%_ ((_%args380639%_
                                                     (let ((__tmp388487
                                                            (lambda (_%$%g380664380667%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g380665380669%_)
                      (cons _%$%g380664380667%_ _%$%g380665380669%_))))
               (##fast-call foldr__0 __tmp388487 '() _%$%g380423380516%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%pos380640%_ '0)
                                                    (_%terms380641%_ '())
                                                    (_%facts380642%_
                                                     _%facts380399%_))
                                 (if (null? _%args380639%_)
                                     (let ((__tmp388478
                                            (cons _%relation380634%_
                                                  (cons _%name380397%_
                                                        (reverse _%terms380641%_)))))
                                       (##fast-call
                                        gxc#observe
                                        __tmp388478
                                        _%rhs380398%_
                                        _%facts380642%_))
                                     (let* ((_%arg380644%_
                                             (car _%args380639%_))
                                            (_%term380654%_
                                             (let ((_%$e380646%_
                                                    (let ()
                                                      (##fast-call
                                                       gxc#proof-operand
                                                       _%arg380644%_))))
                                               (if _%$e380646%_
                                                   (let ()
                                                     (##fast-call
                                                      gxc#proof-alias
                                                      _%$e380646%_
                                                      _%facts380642%_))
                                                   (cons 'argument
                                                         (cons _%name380397%_
                                                               (cons _%pos380640%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (_%preds380656%_
                                             (let ((__tmp388479
                                                    (let ()
                                                      (##fast-call
                                                       unchecked-slot-ref
                                                       _%self380408%_
                                                       'nominal-predicates))))
                                               (declare (not safe))
                                               (__tmp388479 _%arg380644%_))))
                                       (let ((__tmp388486 (cdr _%args380639%_))
                                             (__tmp388485 (+ _%pos380640%_ '1))
                                             (__tmp388484
                                              (cons _%term380654%_
                                                    _%terms380641%_))
                                             (__tmp388480
                                              (let ((__tmp388482
                                                     (lambda (_%p380659%_
                                                              _%out380660%_)
                                                       (let ((__tmp388483
                                                              (cons 'true
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%p380659%_ (cons _%term380654%_ '())))))
                 (##fast-call
                  gxc#observe
                  __tmp388483
                  _%arg380644%_
                  _%out380660%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (__tmp388481
                                                     (let ((_%$e380662%_
                                                            _%preds380656%_))
                                                       (if _%$e380662%_
                                                           _%$e380662%_
                                                           '()))))
                                                (##fast-call
                                                 foldl__0
                                                 __tmp388482
                                                 _%facts380642%_
                                                 __tmp388481))))
                                         (declare (not safe))
                                         (_%loop380637%_
                                          __tmp388486
                                          __tmp388485
                                          __tmp388484
                                          __tmp388480))))))
                             _%facts380399%_))))))
              (_%__kont387216387217%_ (lambda () _%facts380399%_)))
          (let ((_%__match387259387260%_
                 (lambda (_%$%e380425380462%_
                          _%$%hd380426380465%_
                          _%$%tl380427380467%_
                          _%$%e380428380470%_
                          _%$%hd380429380473%_
                          _%$%tl380430380475%_
                          _%$%e380431380478%_
                          _%$%hd380432380481%_
                          _%$%tl380433380483%_
                          _%$%e380434380486%_
                          _%$%hd380435380489%_
                          _%$%tl380436380491%_
                          _%__splice387214387215%_
                          _%$%target380437380494%_
                          _%$%tl380439380496%_)
                   (letrec ((_%$%loop380440380499%_
                             (lambda (_%$%hd380438380502%_
                                      _%$%arg380444380504%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd380438380502%_))
                                   (let ((_%$%e380441380506%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd380438380502%_))))
                                     (let ((_%$%lp-tl380443380511%_
                                            (##cdr _%$%e380441380506%_))
                                           (_%$%lp-hd380442380509%_
                                            (##car _%$%e380441380506%_)))
                                       (let ((__tmp388488
                                              (cons _%$%lp-hd380442380509%_
                                                    _%$%arg380444380504%_)))
                                         (declare (not safe))
                                         (_%$%loop380440380499%_
                                          _%$%lp-tl380443380511%_
                                          __tmp388488))))
                                   (let ((_%$%arg380445380514%_
                                          (reverse _%$%arg380444380504%_)))
                                     (_%__kont387212387213%_
                                      _%$%arg380445380514%_
                                      _%$%hd380435380489%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop380440380499%_
                        _%$%target380437380494%_
                        '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx387210387211%_))
                (let ((_%$%e380425380462%_
                       (let () (##fast-call gx#stx-e _%__stx387210387211%_))))
                  (let ((_%$%tl380427380467%_ (##cdr _%$%e380425380462%_))
                        (_%$%hd380426380465%_ (##car _%$%e380425380462%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd380426380465%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#call
                               _%$%hd380426380465%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl380427380467%_))
                                (let ((_%$%e380428380470%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl380427380467%_))))
                                  (let ((_%$%tl380430380475%_
                                         (##cdr _%$%e380428380470%_))
                                        (_%$%hd380429380473%_
                                         (##car _%$%e380428380470%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd380429380473%_))
                                        (let ((_%$%e380431380478%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd380429380473%_))))
                                          (let ((_%$%tl380433380483%_
                                                 (##cdr _%$%e380431380478%_))
                                                (_%$%hd380432380481%_
                                                 (##car _%$%e380431380478%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#identifier?
                                                   _%$%hd380432380481%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-eq?
                                                       '%#ref
                                                       _%$%hd380432380481%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl380433380483%_))
                                                        (let ((_%$%e380434380486%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl380433380483%_))))
                  (let ((_%$%tl380436380491%_ (##cdr _%$%e380434380486%_))
                        (_%$%hd380435380489%_ (##car _%$%e380434380486%_)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl380436380491%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-pair/null?
                               _%$%tl380430380475%_))
                            (let ((_%__splice387214387215%_
                                   (let ()
                                     (##fast-call
                                      gx#syntax-split-splice->vector
                                      _%$%tl380430380475%_
                                      '0))))
                              (let ((_%$%tl380439380496%_
                                     (##vector-ref
                                      _%__splice387214387215%_
                                      '1))
                                    (_%$%target380437380494%_
                                     (##vector-ref
                                      _%__splice387214387215%_
                                      '0)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl380439380496%_))
                                    (_%__match387259387260%_
                                     _%$%e380425380462%_
                                     _%$%hd380426380465%_
                                     _%$%tl380427380467%_
                                     _%$%e380428380470%_
                                     _%$%hd380429380473%_
                                     _%$%tl380430380475%_
                                     _%$%e380431380478%_
                                     _%$%hd380432380481%_
                                     _%$%tl380433380483%_
                                     _%$%e380434380486%_
                                     _%$%hd380435380489%_
                                     _%$%tl380436380491%_
                                     _%__splice387214387215%_
                                     _%$%target380437380494%_
                                     _%$%tl380439380496%_)
                                    (_%__kont387216387217%_))))
                            (_%__kont387216387217%_))
                        (_%__kont387216387217%_))))
                (_%__kont387216387217%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont387216387217%_))
                                                (_%__kont387216387217%_))))
                                        (_%__kont387216387217%_))))
                                (_%__kont387216387217%_))
                            (_%__kont387216387217%_))
                        (_%__kont387216387217%_))))
                (_%__kont387216387217%_)))))))
  (define gxc#observe-call-result
    (lambda (_%self380372%_ _%name380373%_ _%rhs380374%_ _%facts380375%_)
      (let ((_%self380384%_ _%self380372%_))
        (gxc#__observe-call-result
         _%self380384%_
         _%name380373%_
         _%rhs380374%_
         _%facts380375%_))))
  (define gxc#::template-shape::t
    (let ((__tmp388490 (list gxc#::false::t))
          (__tmp388489 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::template-shape::t
       '::template-shape
       __tmp388490
       '(facts)
       __tmp388489
       '#f)))
  (define gxc#::template-shape?
    (let () (##fast-call __make-class-predicate gxc#::template-shape::t)))
  (define gxc#make-::template-shape
    (lambda _%$args380369%_
      (##apply make-instance gxc#::template-shape::t _%$args380369%_)))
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
    (let ((__tmp388491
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
      (##fast-call make-atomic-promise __tmp388491)))
  (define gxc#apply-template-shape__%
    (lambda (_%@@keywords380341%_ _%$%facts380338380342%_ _%stx380343%_)
      (let ((_%facts380346%_
             (if (eq? _%$%facts380338380342%_ absent-value)
                 (let ()
                   (declare (not safe))
                   (error '"Missing required keyword argument" 'facts:))
                 _%$%facts380338380342%_)))
        (force gxc#::template-shape-bind-methods!)
        (let* ((_%self380348%_
                (let ((__obj388311 (##structure gxc#::template-shape::t '#f)))
                  (##unchecked-structure-set!
                   __obj388311
                   _%facts380346%_
                   '1
                   '#f
                   '#f)
                  __obj388311))
               (__tmp388492
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self380348%_
                     _%stx380343%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp388492
           gxc#current-compile-method
           _%self380348%_)))))
  (define gxc#apply-template-shape__@
    (letrec ((_g388494_
              (lambda (_g388495_
                       #!optional
                       (_g388497_ '#!missing-argument)
                       #!rest
                       _g388496_)
                (if (##vector? _g388495_)
                    (let _g388498_ ((_g388500_ _g388497_) (_g388501_ #f))
                      (cond ((##not (##pair? _g388500_))
                             (##apply gxc#apply-template-shape__%
                                      #f
                                      absent-value
                                      _g388497_))
                            ((##keyword? (##car _g388500_))
                             (let _g388499_ ((_g388500_ _g388500_)
                                             (_g388493_ absent-value))
                               (if (##pair? _g388500_)
                                   (let ((_g388502_ (##car _g388500_))
                                         (_g388503_ (##cdr _g388500_)))
                                     (cond ((##not (##pair? _g388503_))
                                            (##apply keyword-dispatch
                                                     _g388495_
                                                     _g388494_
                                                     _g388497_))
                                           ((and (##eq? _g388502_ 'facts:)
                                                 (##eq? _g388493_
                                                        absent-value))
                                            (_g388499_
                                             (##cdr _g388503_)
                                             (##car _g388503_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g388495_
                                                     _g388494_
                                                     _g388497_))))
                                   (if _g388501_
                                       (begin
                                         (##set-cdr! _g388501_ '())
                                         (##apply gxc#apply-template-shape__%
                                                  #f
                                                  _g388493_
                                                  _g388497_))
                                       (gxc#apply-template-shape__%
                                        #f
                                        _g388493_)))))
                            ((or (##eq? (##car _g388500_) '#!key)
                                 (##eq? (##car _g388500_) '#!rest))
                             (##apply keyword-dispatch
                                      _g388495_
                                      _g388494_
                                      _g388497_))
                            (else (_g388498_ (##cdr _g388500_) _g388500_))))
                    (##apply gxc#apply-template-shape__%
                             _g388495_
                             (symbolic-table-ref
                              _g388495_
                              'facts:
                              absent-value)
                             (if (##eq? _g388497_ '#!missing-argument)
                                 _g388496_
                                 (##cons _g388497_ _g388496_)))))))
      _g388494_))
  (define gxc#apply-template-shape
    (lambda _%$%args380339380365%_
      (gxc#apply-template-shape__@ '#(facts:) _%$%args380339380365%_)))
  (define gxc#__template-shape-ref%
    (lambda (_%self380213%_ _%stx380214%_)
      (let* ((_%self380223%_ _%self380213%_)
             (_%$%g380235380248%_
              (lambda (_%$%g380236380245%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g380236380245%_))))
             (_%$%g380234380334%_
              (lambda (_%$%g380236380251%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g380236380251%_))
                    (let ((_%$%e380238380253%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g380236380251%_))))
                      (let ((_%$%hd380239380256%_ (##car _%$%e380238380253%_))
                            (_%$%tl380240380258%_ (##cdr _%$%e380238380253%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl380240380258%_))
                            (let ((_%$%e380241380261%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl380240380258%_))))
                              (let ((_%$%hd380242380264%_
                                     (##car _%$%e380241380261%_))
                                    (_%$%tl380243380266%_
                                     (##cdr _%$%e380241380261%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl380243380266%_))
                                    (let ((_%$%name380280380282%_
                                           (let ()
                                             (##fast-call
                                              gxc#proof-reference
                                              _%$%hd380242380264%_))))
                                      (if _%$%name380280380282%_
                                          (let* ((_%name380284%_
                                                  _%$%name380280380282%_)
                                                 (_%$%source380285380287%_
                                                  (let ((__tmp388504
                                                         (##unchecked-structure-ref
                                                          _%self380223%_
                                                          '1
                                                          '#f
                                                          '#f)))
                                                    (##fast-call
                                                     gxc#proof-alias
                                                     _%name380284%_
                                                     __tmp388504))))
                                            (if _%$%source380285380287%_
                                                (let ((_%source380289%_
                                                       _%$%source380285380287%_))
                                                  (let ((__tmp388506
                                                         (lambda (_%p380292%_)
                                                           (let* ((_%$%g380293380303%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##direct-structure-ref
                            _%p380292%_
                            '1
                            gxc#inference-proof::t
                            '#f))
                          (_%$%else380295380311%_ (lambda () '#f))
                          (_%$%K380297380317%_
                           (lambda (_%shape380314%_ _%id380315%_)
                             (if (eq? _%id380315%_ _%source380289%_)
                                 _%shape380314%_
                                 '#f))))
                     (if (pair? _%$%g380293380303%_)
                         (let ((_%$%hd380298380320%_
                                (##car _%$%g380293380303%_))
                               (_%$%tl380299380322%_
                                (##cdr _%$%g380293380303%_)))
                           (if (##eq? _%$%hd380298380320%_ 'template-shape)
                               (if (pair? _%$%tl380299380322%_)
                                   (let ((_%$%hd380300380325%_
                                          (##car _%$%tl380299380322%_))
                                         (_%$%tl380301380327%_
                                          (##cdr _%$%tl380299380322%_)))
                                     (let* ((_%id380330%_ _%$%hd380300380325%_)
                                            (_%shape380332%_
                                             _%$%tl380301380327%_))
                                       (declare (not safe))
                                       (_%$%K380297380317%_
                                        _%shape380332%_
                                        _%id380330%_)))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%else380295380311%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%else380295380311%_))))
                         (let ()
                           (declare (not safe))
                           (_%$%else380295380311%_))))))
                (__tmp388505
                 (##unchecked-structure-ref _%self380223%_ '1 '#f '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     ormap__0
                                                     __tmp388506
                                                     __tmp388505)))
                                                '#f))
                                          '#f))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g380235380248%_
                                       _%$%g380236380251%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g380235380248%_ _%$%g380236380251%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g380235380248%_ _%$%g380236380251%_))))))
        (declare (not safe))
        (_%$%g380234380334%_ _%stx380214%_))))
  (define gxc#template-shape-ref%
    (lambda (_%self380191%_ _%stx380192%_)
      (let ((_%self380201%_ _%self380191%_))
        (gxc#__template-shape-ref% _%self380201%_ _%stx380192%_))))
  (define gxc#__template-shape-annotation%
    (lambda (_%self379975%_ _%stx379976%_)
      (let* ((_%self379985%_ _%self379975%_)
             (_%__stx387262387263%_ _%stx379976%_)
             (_%$%g379998380042%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx387262387263%_)))))
        (let ((_%__kont387264387265%_
               (lambda (_%$%g380000380154%_
                        _%$%g380001380155%_
                        _%$%g380002380156%_
                        _%$%g380003380157%_)
                 (let ((_%$%name380182380184%_
                        (let ()
                          (##fast-call
                           gxc#proof-reference
                           _%$%g380003380157%_))))
                   (if _%$%name380182380184%_
                       (let ((_%name380186%_ _%$%name380182380184%_))
                         (cons (let ((__tmp388507
                                      (##unchecked-structure-ref
                                       _%self379985%_
                                       '1
                                       '#f
                                       '#f)))
                                 (##fast-call
                                  gxc#proof-alias
                                  _%name380186%_
                                  __tmp388507))
                               (cons (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%g380002380156%_))
                                     (cons (let ((__tmp388508
                                                  (cons (let ()
                                                          (##fast-call
                                                           gx#datum->syntax__0
                                                           '#f
                                                           '@type))
                                                        (cons _%$%g380000380154%_
                                                              '()))))
                                             (##fast-call
                                              gxc#basic-expression-type-annotation-typedecl
                                              _%stx379976%_
                                              __tmp388508))
                                           '()))))
                       '#f))))
              (_%__kont387266387267%_
               (lambda (_%$%g380028380071%_)
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self379985%_
                    _%$%g380028380071%_)))))
          (let ((_%__match387335387336%_
                 (lambda (_%$%e380029380047%_
                          _%$%hd380030380050%_
                          _%$%tl380031380052%_
                          _%$%e380032380055%_
                          _%$%hd380033380058%_
                          _%$%tl380034380060%_)
                   (if (let () (##fast-call gx#stx-pair? _%$%tl380034380060%_))
                       (let ((_%$%e380035380063%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl380034380060%_))))
                         (let ((_%$%tl380037380068%_
                                (##cdr _%$%e380035380063%_))
                               (_%$%hd380036380066%_
                                (##car _%$%e380035380063%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl380037380068%_))
                               (_%__kont387266387267%_ _%$%hd380036380066%_)
                               (let ()
                                 (declare (not safe))
                                 (_%$%g379998380042%_)))))
                       (let () (declare (not safe)) (_%$%g379998380042%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx387262387263%_))
                (let ((_%$%e380004380090%_
                       (let () (##fast-call gx#stx-e _%__stx387262387263%_))))
                  (let ((_%$%tl380006380095%_ (##cdr _%$%e380004380090%_))
                        (_%$%hd380005380093%_ (##car _%$%e380004380090%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl380006380095%_))
                        (let ((_%$%e380007380098%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl380006380095%_))))
                          (let ((_%$%tl380009380103%_
                                 (##cdr _%$%e380007380098%_))
                                (_%$%hd380008380101%_
                                 (##car _%$%e380007380098%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd380008380101%_))
                                (let ((_%$%e380010380106%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd380008380101%_))))
                                  (let ((_%$%tl380012380111%_
                                         (##cdr _%$%e380010380106%_))
                                        (_%$%hd380011380109%_
                                         (##car _%$%e380010380106%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd380011380109%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@template-result
                                               _%$%hd380011380109%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl380012380111%_))
                                                (let ((_%$%e380013380114%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl380012380111%_))))
                                                  (let ((_%$%tl380015380119%_
                                                         (##cdr _%$%e380013380114%_))
                                                        (_%$%hd380014380117%_
                                                         (##car _%$%e380013380114%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl380015380119%_))
                                                        (let ((_%$%e380016380122%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl380015380119%_))))
                  (let ((_%$%tl380018380127%_ (##cdr _%$%e380016380122%_))
                        (_%$%hd380017380125%_ (##car _%$%e380016380122%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl380018380127%_))
                        (let ((_%$%e380019380130%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl380018380127%_))))
                          (let ((_%$%tl380021380135%_
                                 (##cdr _%$%e380019380130%_))
                                (_%$%hd380020380133%_
                                 (##car _%$%e380019380130%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl380021380135%_))
                                (let ((_%$%e380022380138%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl380021380135%_))))
                                  (let ((_%$%tl380024380143%_
                                         (##cdr _%$%e380022380138%_))
                                        (_%$%hd380023380141%_
                                         (##car _%$%e380022380138%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl380024380143%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl380009380103%_))
                                            (let ((_%$%e380025380146%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl380009380103%_))))
                                              (let ((_%$%tl380027380151%_
                                                     (##cdr _%$%e380025380146%_))
                                                    (_%$%hd380026380149%_
                                                     (##car _%$%e380025380146%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl380027380151%_))
                                                    (_%__kont387264387265%_
                                                     _%$%hd380023380141%_
                                                     _%$%hd380020380133%_
                                                     _%$%hd380017380125%_
                                                     _%$%hd380014380117%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g379998380042%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g379998380042%_)))
                                        (_%__match387335387336%_
                                         _%$%e380004380090%_
                                         _%$%hd380005380093%_
                                         _%$%tl380006380095%_
                                         _%$%e380007380098%_
                                         _%$%hd380008380101%_
                                         _%$%tl380009380103%_))))
                                (_%__match387335387336%_
                                 _%$%e380004380090%_
                                 _%$%hd380005380093%_
                                 _%$%tl380006380095%_
                                 _%$%e380007380098%_
                                 _%$%hd380008380101%_
                                 _%$%tl380009380103%_))))
                        (_%__match387335387336%_
                         _%$%e380004380090%_
                         _%$%hd380005380093%_
                         _%$%tl380006380095%_
                         _%$%e380007380098%_
                         _%$%hd380008380101%_
                         _%$%tl380009380103%_))))
                (_%__match387335387336%_
                 _%$%e380004380090%_
                 _%$%hd380005380093%_
                 _%$%tl380006380095%_
                 _%$%e380007380098%_
                 _%$%hd380008380101%_
                 _%$%tl380009380103%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match387335387336%_
                                                 _%$%e380004380090%_
                                                 _%$%hd380005380093%_
                                                 _%$%tl380006380095%_
                                                 _%$%e380007380098%_
                                                 _%$%hd380008380101%_
                                                 _%$%tl380009380103%_))
                                            (_%__match387335387336%_
                                             _%$%e380004380090%_
                                             _%$%hd380005380093%_
                                             _%$%tl380006380095%_
                                             _%$%e380007380098%_
                                             _%$%hd380008380101%_
                                             _%$%tl380009380103%_))
                                        (_%__match387335387336%_
                                         _%$%e380004380090%_
                                         _%$%hd380005380093%_
                                         _%$%tl380006380095%_
                                         _%$%e380007380098%_
                                         _%$%hd380008380101%_
                                         _%$%tl380009380103%_))))
                                (_%__match387335387336%_
                                 _%$%e380004380090%_
                                 _%$%hd380005380093%_
                                 _%$%tl380006380095%_
                                 _%$%e380007380098%_
                                 _%$%hd380008380101%_
                                 _%$%tl380009380103%_))))
                        (let () (declare (not safe)) (_%$%g379998380042%_)))))
                (let () (declare (not safe)) (_%$%g379998380042%_))))))))
  (define gxc#template-shape-annotation%
    (lambda (_%self379953%_ _%stx379954%_)
      (let ((_%self379963%_ _%self379953%_))
        (gxc#__template-shape-annotation% _%self379963%_ _%stx379954%_))))
  (define gxc#template-shape-call%
    (lambda (_%self379713%_ _%stx379714%_)
      (let* ((_%__stx387372387373%_ _%stx379714%_)
             (_%$%g379717379737%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx387372387373%_)))))
        (let ((_%__kont387374387375%_
               (lambda (_%$%g379719379781%_ _%$%g379720379782%_)
                 (let* ((_%name379800%_
                         (let ()
                           (##fast-call
                            gxc#proof-operator
                            _%$%g379720379782%_)))
                        (_%projection379802%_
                         (let ()
                           (##fast-call
                            gxc#product-declaration
                            'product-projection
                            _%name379800%_))))
                   (if (or _%projection379802%_
                           (let ()
                             (##fast-call
                              gxc#product-declaration
                              'product-builder
                              _%name379800%_)))
                       (let* ((_%args379808%_ _%$%g379719379781%_)
                              (_%shapes379814%_
                               (map (lambda (_%$%g379809379811%_)
                                      (let ()
                                        (##fast-call
                                         gxc#compile-e__1
                                         _%self379713%_
                                         _%$%g379809379811%_)))
                                    _%args379808%_))
                              (_%source379816%_
                               (let ()
                                 (##fast-call
                                  find
                                  identity
                                  _%shapes379814%_))))
                         (letrec ((_%same-source?379819%_
                                   (lambda (_%shape379945%_)
                                     (let ((_%$e379947%_
                                            (not _%shape379945%_)))
                                       (if _%$e379947%_
                                           _%$e379947%_
                                           (if (eq? (car _%shape379945%_)
                                                    (car _%source379816%_))
                                               (eq? (cadr _%shape379945%_)
                                                    (cadr _%source379816%_))
                                               '#f))))))
                           (if _%source379816%_
                               (if (let ()
                                     (##fast-call
                                      andmap__0
                                      _%same-source?379819%_
                                      _%shapes379814%_))
                                   (let ((_%types379870%_
                                          (map (lambda (_%arg379821%_
                                                        _%shape379822%_)
                                                 (cons _%arg379821%_
                                                       (if _%shape379822%_
                                                           (caddr _%shape379822%_)
                                                           (let* ((_%__stx387346387347%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%arg379821%_)
                          (_%$%g379825379837%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx387346387347%_)))))
                     (let ((_%__kont387348387349%_
                            (lambda ()
                              (let ()
                                (##fast-call
                                 gxc#apply-basic-expression-type
                                 _%arg379821%_))))
                           (_%__kont387350387351%_ (lambda () '#f)))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%__stx387346387347%_))
                           (let ((_%$%e379827379849%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%__stx387346387347%_))))
                             (let ((_%$%tl379829379854%_
                                    (##cdr _%$%e379827379849%_))
                                   (_%$%hd379828379852%_
                                    (##car _%$%e379827379849%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#identifier?
                                      _%$%hd379828379852%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-eq?
                                          '%#quote
                                          _%$%hd379828379852%_))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%tl379829379854%_))
                                           (let ((_%$%e379830379857%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%tl379829379854%_))))
                                             (let ((_%$%tl379832379862%_
                                                    (##cdr _%$%e379830379857%_))
                                                   (_%$%hd379831379860%_
                                                    (##car _%$%e379830379857%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-null?
                                                      _%$%tl379832379862%_))
                                                   (_%__kont387348387349%_)
                                                   (_%__kont387350387351%_))))
                                           (_%__kont387350387351%_))
                                       (_%__kont387350387351%_))
                                   (_%__kont387350387351%_))))
                           (_%__kont387350387351%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               _%args379808%_
                                               _%shapes379814%_)))
                                     (letrec ((_%operand379872%_
                                               (lambda (_%arg379943%_)
                                                 (let ()
                                                   (##fast-call
                                                    agetq__0
                                                    _%arg379943%_
                                                    _%types379870%_)))))
                                       (let ((_%$%type379873379939%_
                                              (let ((_%$e379875%_
                                                     (let ()
                                                       (##fast-call
                                                        gxc#fresh-product-type__%
                                                        _%$%g379720379782%_
                                                        _%args379808%_
                                                        _%operand379872%_))))
                                                (if _%$e379875%_
                                                    _%$e379875%_
                                                    (let ((_%$%_379877379879%_
                                                           _%projection379802%_))
                                                      (if _%$%_379877379879%_
                                                          (let* ((_%_379881%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%_379877379879%_)
                         (_%$%_379882379884%_
                          (##fx= (length _%args379808%_) '1)))
                    (if _%$%_379882379884%_
                        (let* ((_%_379886%_ _%$%_379882379884%_)
                               (_%$%from379887379889%_
                                (let ((__tmp388509 (car _%args379808%_)))
                                  (declare (not safe))
                                  (_%operand379872%_ __tmp388509))))
                          (if _%$%from379887379889%_
                              (let* ((_%from379891%_ _%$%from379887379889%_)
                                     (_%$%product379892379897%_
                                      (let ((_%$e379894%_
                                             (let ()
                                               (##fast-call
                                                gxc#nonempty-spine-type
                                                _%stx379714%_
                                                _%from379891%_))))
                                        (if _%$e379894%_
                                            _%$e379894%_
                                            _%from379891%_))))
                                (if _%$%product379892379897%_
                                    (let* ((_%product379899%_
                                            _%$%product379892379897%_)
                                           (_%$%_379900379902%_
                                            (##structure-instance-of?
                                             _%product379899%_
                                             'gxc#!application::t)))
                                      (if _%$%_379900379902%_
                                          (let* ((_%_379925%_
                                                  _%$%_379900379902%_)
                                                 (_%$%builder379927379929%_
                                                  (let ((__tmp388510
                                                         (car _%projection379802%_)))
                                                    (##fast-call
                                                     gxc#product-declaration
                                                     'product-builder
                                                     __tmp388510))))
                                            (if _%$%builder379927379929%_
                                                (let* ((_%builder379931%_
                                                        _%$%builder379927379929%_)
                                                       (_%$%_379932379934%_
                                                        (eq? (car _%builder379931%_)
                                                             (##structure-ref
                                                              _%product379899%_
                                                              '2
                                                              gxc#!application::t
                                                              '#f))))
                                                  (if _%$%_379932379934%_
                                                      (let ((_%_379936%_
                                                             _%$%_379932379934%_))
                                                        (list-ref
                                                         (##structure-ref
                                                          _%product379899%_
                                                          '4
                                                          gxc#!application::t
                                                          '#f)
                                                         (caddr _%projection379802%_)))
                                                      '#f))
                                                '#f))
                                          '#f))
                                    '#f))
                              '#f))
                        '#f))
                  '#f))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (if _%$%type379873379939%_
                                             (let ((_%type379941%_
                                                    _%$%type379873379939%_))
                                               (cons (car _%source379816%_)
                                                     (cons (cadr _%source379816%_)
                                                           (cons _%type379941%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             '#f))))
                                   '#f)
                               '#f)))
                       '#f))))
              (_%__kont387376387377%_ (lambda () '#f)))
          (if (let () (##fast-call gx#stx-pair? _%__stx387372387373%_))
              (let ((_%$%e379721379749%_
                     (let () (##fast-call gx#stx-e _%__stx387372387373%_))))
                (let ((_%$%tl379723379754%_ (##cdr _%$%e379721379749%_))
                      (_%$%hd379722379752%_ (##car _%$%e379721379749%_)))
                  (if (let () (##fast-call gx#stx-pair? _%$%tl379723379754%_))
                      (let ((_%$%e379724379757%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl379723379754%_))))
                        (let ((_%$%tl379726379762%_
                               (##cdr _%$%e379724379757%_))
                              (_%$%hd379725379760%_
                               (##car _%$%e379724379757%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%hd379725379760%_))
                              (let ((_%$%e379727379765%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%hd379725379760%_))))
                                (let ((_%$%tl379729379770%_
                                       (##cdr _%$%e379727379765%_))
                                      (_%$%hd379728379768%_
                                       (##car _%$%e379727379765%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd379728379768%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#ref
                                             _%$%hd379728379768%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl379729379770%_))
                                              (let ((_%$%e379730379773%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl379729379770%_))))
                                                (let ((_%$%tl379732379778%_
                                                       (##cdr _%$%e379730379773%_))
                                                      (_%$%hd379731379776%_
                                                       (##car _%$%e379730379773%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl379732379778%_))
                                                      (_%__kont387374387375%_
                                                       _%$%tl379726379762%_
                                                       _%$%hd379731379776%_)
                                                      (_%__kont387376387377%_))))
                                              (_%__kont387376387377%_))
                                          (_%__kont387376387377%_))
                                      (_%__kont387376387377%_))))
                              (_%__kont387376387377%_))))
                      (_%__kont387376387377%_))))
              (_%__kont387376387377%_))))))
  (define gxc#structural-value-matches?
    (lambda (_%expr379673%_ _%actual379674%_ _%target379675%_)
      (if (eq? (##structure-ref _%target379675%_ '1 gxc#!type::t '#f) 't)
          '#t
          (if (let ()
                (##fast-call
                 gxc#!invariant-argument=?
                 _%actual379674%_
                 _%target379675%_))
              '#t
              (if (##structure-instance-of? _%actual379674%_ 'gxc#!union::t)
                  (let ((__tmp388512
                         (lambda (_%$%g379679379681%_)
                           (gxc#structural-value-matches?
                            _%expr379673%_
                            _%$%g379679379681%_
                            _%target379675%_)))
                        (__tmp388511
                         (##unchecked-structure-ref
                          _%actual379674%_
                          '2
                          '#f
                          '#f)))
                    (##fast-call andmap__0 __tmp388512 __tmp388511))
                  (if (##structure-instance-of?
                       _%target379675%_
                       'gxc#!nullable::t)
                      (let ((_%$e379685%_
                             (if (##structure-instance-of?
                                  _%actual379674%_
                                  'gxc#!class::t)
                                 (eq? (##unchecked-structure-ref
                                       _%actual379674%_
                                       '1
                                       '#f
                                       '#f)
                                      'false)
                                 '#f)))
                        (if _%$e379685%_
                            _%$e379685%_
                            (gxc#structural-value-matches?
                             _%expr379673%_
                             _%actual379674%_
                             (##unchecked-structure-ref
                              _%target379675%_
                              '2
                              '#f
                              '#f))))
                      (if (##structure-instance-of?
                           _%target379675%_
                           'gxc#!application::t)
                          (let* ((_%family379689%_
                                  (##unchecked-structure-ref
                                   _%target379675%_
                                   '2
                                   '#f
                                   '#f))
                                 (_%$e379691%_
                                  (let ()
                                    (##fast-call
                                     gxc#!application-view
                                     _%actual379674%_
                                     _%family379689%_))))
                            (if _%$e379691%_
                                (let ((_%view379694%_ _%$e379691%_))
                                  (let ((__tmp388515
                                         (lambda (_%$%g379695379698%_
                                                  _%$%g379696379700%_)
                                           (gxc#structural-value-matches?
                                            _%expr379673%_
                                            _%$%g379695379698%_
                                            _%$%g379696379700%_)))
                                        (__tmp388514
                                         (##unchecked-structure-ref
                                          _%view379694%_
                                          '4
                                          '#f
                                          '#f))
                                        (__tmp388513
                                         (##unchecked-structure-ref
                                          _%target379675%_
                                          '4
                                          '#f
                                          '#f)))
                                    (##fast-call
                                     andmap__1
                                     __tmp388515
                                     __tmp388514
                                     __tmp388513)))
                                (let ((_%$e379703%_
                                       (let ()
                                         (##fast-call
                                          gxc#structural-rule
                                          _%family379689%_
                                          'spine-shape))))
                                  (if _%$e379703%_
                                      (let* ((_%shape379706%_ _%$e379703%_)
                                             (_%$e379708%_
                                              (if (##structure-instance-of?
                                                   _%actual379674%_
                                                   'gxc#!class::t)
                                                  (let ((__tmp388516
                                                         (let ((__tmp388517
                                                                (caddr _%shape379706%_)))
                                                           (##fast-call
                                                            gxc#optimizer-resolve-class
                                                            _%expr379673%_
                                                            __tmp388517))))
                                                    (##fast-call
                                                     gxc#!type-subtype?
                                                     _%actual379674%_
                                                     __tmp388516))
                                                  '#f)))
                                        (if _%$e379708%_
                                            _%$e379708%_
                                            (if (##structure-instance-of?
                                                 _%actual379674%_
                                                 'gxc#!application::t)
                                                (if (eq? (##unchecked-structure-ref
                                                          _%actual379674%_
                                                          '2
                                                          '#f
                                                          '#f)
                                                         (car _%shape379706%_))
                                                    (gxc#structural-value-matches?
                                                     _%expr379673%_
                                                     _%actual379674%_
                                                     (let ()
                                                       (##fast-call
                                                        gxc#nonempty-spine-type
                                                        _%expr379673%_
                                                        _%target379675%_)))
                                                    '#f)
                                                '#f)))
                                      '#f))))
                          '#f)))))))
  (define gxc#__bind-rhs
    (lambda (_%self378609%_ _%id378610%_ _%rhs378611%_ _%facts378612%_)
      (let ((_%self378621%_ _%self378609%_))
        (letrec ((_%bind-length378633%_
                  (lambda (_%family379668%_
                           _%container379669%_
                           _%result379670%_
                           _%facts379671%_)
                    (let ((__tmp388520
                           (cons 'extent
                                 (cons _%container379669%_
                                       (cons _%result379670%_ '()))))
                          (__tmp388518
                           (let ((__tmp388519
                                  (cons (##direct-structure-ref
                                         _%family379668%_
                                         '2
                                         gxc#indexed-family::t
                                         '#f)
                                        (cons _%container379669%_ '()))))
                             (##fast-call
                              gxc#observe
                              __tmp388519
                              _%rhs378611%_
                              _%facts379671%_))))
                      (##fast-call
                       gxc#observe
                       __tmp388520
                       _%rhs378611%_
                       __tmp388518)))))
          (if (let () (##fast-call gxc#mutable-binding? _%id378610%_))
              _%facts378612%_
              (let ((_%name378635%_
                     (let ()
                       (##fast-call gxc#identifier-symbol _%id378610%_))))
                (let _%loop378637%_ ((_%expr378639%_ _%rhs378611%_))
                  (let* ((_%__stx387410387411%_ _%expr378639%_)
                         (_%$%g378644378698%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx387410387411%_)))))
                    (let ((_%__kont387412387413%_
                           (lambda (_%$%g378646378958%_
                                    _%$%g378647378959%_
                                    _%$%g378648378960%_)
                             (let ((_%$%owner378982378984%_
                                    (let ()
                                      (##fast-call
                                       gxc#proof-reference
                                       _%$%g378648378960%_))))
                               (if _%$%owner378982378984%_
                                   (let ((_%owner378986%_
                                          _%$%owner378982378984%_))
                                     (set! _%facts378612%_
                                           (let ((__tmp388521
                                                  (cons 'template-input
                                                        (cons (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gxc#proof-alias
                         _%owner378986%_
                         _%facts378612%_))
                      (cons (let () (##fast-call gx#stx-e _%$%g378647378959%_))
                            (cons (let ()
                                    (##fast-call gx#stx-e _%$%g378646378958%_))
                                  (cons _%name378635%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (##fast-call
                                              gxc#observe
                                              __tmp388521
                                              _%rhs378611%_
                                              _%facts378612%_))))
                                   '#f))))
                          (_%__kont387414387415%_
                           (lambda (_%$%g378670378884%_)
                             (let ()
                               (declare (not safe))
                               (_%loop378637%_ _%$%g378670378884%_))))
                          (_%__kont387416387417%_
                           (lambda (_%$%g378680378742%_ _%$%g378681378743%_)
                             (let ((_%$%op378764378766%_
                                    (let ()
                                      (##fast-call
                                       gxc#proof-reference
                                       _%$%g378680378742%_))))
                               (if _%$%op378764378766%_
                                   (let* ((_%op378768%_ _%$%op378764378766%_)
                                          (_%source378770%_
                                           (let ()
                                             (##fast-call
                                              gxc#proof-alias
                                              _%op378768%_
                                              _%facts378612%_))))
                                     (for-each
                                      (lambda (_%p378772%_)
                                        (let* ((_%$%g378773378793%_
                                                (##direct-structure-ref
                                                 _%p378772%_
                                                 '1
                                                 gxc#inference-proof::t
                                                 '#f))
                                               (_%$%else378775378801%_
                                                (lambda () '#!void))
                                               (_%$%K378777378809%_
                                                (lambda (_%id378804%_
                                                         _%index378805%_
                                                         _%family378806%_
                                                         _%owner378807%_)
                                                  (if (eq? _%id378804%_
                                                           _%source378770%_)
                                                      (set! _%facts378612%_
                                                            (let ((__tmp388522
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons 'template-input
                                 (cons _%owner378807%_
                                       (cons _%family378806%_
                                             (cons _%index378805%_
                                                   (cons _%name378635%_
                                                         '())))))))
                      (##fast-call
                       gxc#observe
                       __tmp388522
                       _%rhs378611%_
                       _%facts378612%_)))
              '#!void))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (if (pair? _%$%g378773378793%_)
                                              (let ((_%$%hd378778378812%_
                                                     (##car _%$%g378773378793%_))
                                                    (_%$%tl378779378814%_
                                                     (##cdr _%$%g378773378793%_)))
                                                (if (##eq? _%$%hd378778378812%_
                                                           'template-input)
                                                    (if (pair? _%$%tl378779378814%_)
                                                        (let ((_%$%hd378780378817%_
                                                               (##car _%$%tl378779378814%_))
                                                              (_%$%tl378781378819%_
                                                               (##cdr _%$%tl378779378814%_)))
                                                          (let ((_%owner378822%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd378780378817%_))
                    (if (pair? _%$%tl378781378819%_)
                        (let ((_%$%hd378782378824%_
                               (##car _%$%tl378781378819%_))
                              (_%$%tl378783378826%_
                               (##cdr _%$%tl378781378819%_)))
                          (let ((_%family378829%_ _%$%hd378782378824%_))
                            (if (pair? _%$%tl378783378826%_)
                                (let ((_%$%hd378784378831%_
                                       (##car _%$%tl378783378826%_))
                                      (_%$%tl378785378833%_
                                       (##cdr _%$%tl378783378826%_)))
                                  (if (pair? _%$%hd378784378831%_)
                                      (let ((_%$%hd378788378836%_
                                             (##car _%$%hd378784378831%_))
                                            (_%$%tl378789378838%_
                                             (##cdr _%$%hd378784378831%_)))
                                        (if (##eq? _%$%hd378788378836%_
                                                   'result:)
                                            (if (pair? _%$%tl378789378838%_)
                                                (let ((_%$%hd378790378841%_
                                                       (##car _%$%tl378789378838%_))
                                                      (_%$%tl378791378843%_
                                                       (##cdr _%$%tl378789378838%_)))
                                                  (let ((_%index378846%_
                                                         _%$%hd378790378841%_))
                                                    (if (null? _%$%tl378791378843%_)
                                                        (if (pair? _%$%tl378785378833%_)
                                                            (let ((_%$%hd378786378848%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##car _%$%tl378785378833%_))
                          (_%$%tl378787378850%_ (##cdr _%$%tl378785378833%_)))
                      (let ((_%id378853%_ _%$%hd378786378848%_))
                        (if (null? _%$%tl378787378850%_)
                            (let ()
                              (declare (not safe))
                              (_%$%K378777378809%_
                               _%id378853%_
                               _%index378846%_
                               _%family378829%_
                               _%owner378822%_))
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
                                      _%facts378612%_))
                                   '#f))))
                          (_%__kont387418387419%_ (lambda () '#!void)))
                      (let* ((_%__match387525387526%_
                              (lambda (_%$%e378682378710%_
                                       _%$%hd378683378713%_
                                       _%$%tl378684378715%_
                                       _%$%e378685378718%_
                                       _%$%hd378686378721%_
                                       _%$%tl378687378723%_
                                       _%$%e378688378726%_
                                       _%$%hd378689378729%_
                                       _%$%tl378690378731%_
                                       _%$%e378691378734%_
                                       _%$%hd378692378737%_
                                       _%$%tl378693378739%_)
                                (let ((_%$%g378680378742%_
                                       _%$%hd378692378737%_)
                                      (_%$%g378681378743%_
                                       _%$%hd378683378713%_))
                                  (if (and (pair? _%facts378612%_)
                                           (memq (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%g378681378743%_))
                                                 '(%#call %#call-unchecked)))
                                      (_%__kont387416387417%_
                                       _%$%g378680378742%_
                                       _%$%g378681378743%_)
                                      (_%__kont387418387419%_)))))
                             (_%__match387507387508%_
                              (lambda (_%$%e378682378710%_
                                       _%$%hd378683378713%_
                                       _%$%tl378684378715%_
                                       _%$%e378685378718%_
                                       _%$%hd378686378721%_
                                       _%$%tl378687378723%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd378686378721%_))
                                    (let ((_%$%e378688378726%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd378686378721%_))))
                                      (let ((_%$%tl378690378731%_
                                             (##cdr _%$%e378688378726%_))
                                            (_%$%hd378689378729%_
                                             (##car _%$%e378688378726%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd378689378729%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#ref
                                                   _%$%hd378689378729%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl378690378731%_))
                                                    (let ((_%$%e378691378734%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl378690378731%_))))
                                                      (let ((_%$%tl378693378739%_
                                                             (##cdr _%$%e378691378734%_))
                                                            (_%$%hd378692378737%_
                                                             (##car _%$%e378691378734%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl378693378739%_))
                                                            (_%__match387525387526%_
                                                             _%$%e378682378710%_
                                                             _%$%hd378683378713%_
                                                             _%$%tl378684378715%_
                                                             _%$%e378685378718%_
                                                             _%$%hd378686378721%_
                                                             _%$%tl378687378723%_
                                                             _%$%e378688378726%_
                                                             _%$%hd378689378729%_
                                                             _%$%tl378690378731%_
                                                             _%$%e378691378734%_
                                                             _%$%hd378692378737%_
                                                             _%$%tl378693378739%_)
                                                            (_%__kont387418387419%_))))
                                                    (_%__kont387418387419%_))
                                                (_%__kont387418387419%_))
                                            (_%__kont387418387419%_))))
                                    (_%__kont387418387419%_))))
                             (_%__match387501387502%_
                              (lambda (_%$%e378682378710%_
                                       _%$%hd378683378713%_
                                       _%$%tl378684378715%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl378684378715%_))
                                    (let ((_%$%e378685378718%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl378684378715%_))))
                                      (let ((_%$%tl378687378723%_
                                             (##cdr _%$%e378685378718%_))
                                            (_%$%hd378686378721%_
                                             (##car _%$%e378685378718%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd378686378721%_))
                                            (let ((_%$%e378688378726%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd378686378721%_))))
                                              (let ((_%$%tl378690378731%_
                                                     (##cdr _%$%e378688378726%_))
                                                    (_%$%hd378689378729%_
                                                     (##car _%$%e378688378726%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd378689378729%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '%#ref
                                                           _%$%hd378689378729%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl378690378731%_))
                                                            (let ((_%$%e378691378734%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl378690378731%_))))
                      (let ((_%$%tl378693378739%_ (##cdr _%$%e378691378734%_))
                            (_%$%hd378692378737%_ (##car _%$%e378691378734%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl378693378739%_))
                            (_%__match387525387526%_
                             _%$%e378682378710%_
                             _%$%hd378683378713%_
                             _%$%tl378684378715%_
                             _%$%e378685378718%_
                             _%$%hd378686378721%_
                             _%$%tl378687378723%_
                             _%$%e378688378726%_
                             _%$%hd378689378729%_
                             _%$%tl378690378731%_
                             _%$%e378691378734%_
                             _%$%hd378692378737%_
                             _%$%tl378693378739%_)
                            (_%__kont387418387419%_))))
                    (_%__kont387418387419%_))
                (_%__kont387418387419%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont387418387419%_))))
                                            (_%__kont387418387419%_))))
                                    (_%__kont387418387419%_))))
                             (_%__match387487387488%_
                              (lambda (_%$%e378671378860%_
                                       _%$%hd378672378863%_
                                       _%$%tl378673378865%_
                                       _%$%e378674378868%_
                                       _%$%hd378675378871%_
                                       _%$%tl378676378873%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl378676378873%_))
                                    (let ((_%$%e378677378876%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl378676378873%_))))
                                      (let ((_%$%tl378679378881%_
                                             (##cdr _%$%e378677378876%_))
                                            (_%$%hd378678378879%_
                                             (##car _%$%e378677378876%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl378679378881%_))
                                            (_%__kont387414387415%_
                                             _%$%hd378678378879%_)
                                            (_%__match387507387508%_
                                             _%$%e378671378860%_
                                             _%$%hd378672378863%_
                                             _%$%tl378673378865%_
                                             _%$%e378674378868%_
                                             _%$%hd378675378871%_
                                             _%$%tl378676378873%_))))
                                    (_%__match387507387508%_
                                     _%$%e378671378860%_
                                     _%$%hd378672378863%_
                                     _%$%tl378673378865%_
                                     _%$%e378674378868%_
                                     _%$%hd378675378871%_
                                     _%$%tl378676378873%_)))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx387410387411%_))
                            (let ((_%$%e378649378902%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx387410387411%_))))
                              (let ((_%$%tl378651378907%_
                                     (##cdr _%$%e378649378902%_))
                                    (_%$%hd378650378905%_
                                     (##car _%$%e378649378902%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd378650378905%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#begin-annotation
                                           _%$%hd378650378905%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl378651378907%_))
                                            (let ((_%$%e378652378910%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl378651378907%_))))
                                              (let ((_%$%tl378654378915%_
                                                     (##cdr _%$%e378652378910%_))
                                                    (_%$%hd378653378913%_
                                                     (##car _%$%e378652378910%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd378653378913%_))
                                                    (let ((_%$%e378655378918%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd378653378913%_))))
                                                      (let ((_%$%tl378657378923%_
                                                             (##cdr _%$%e378655378918%_))
                                                            (_%$%hd378656378921%_
                                                             (##car _%$%e378655378918%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd378656378921%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#stx-eq?
                           '@template-result
                           _%$%hd378656378921%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl378657378923%_))
                            (let ((_%$%e378658378926%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl378657378923%_))))
                              (let ((_%$%tl378660378931%_
                                     (##cdr _%$%e378658378926%_))
                                    (_%$%hd378659378929%_
                                     (##car _%$%e378658378926%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl378660378931%_))
                                    (let ((_%$%e378661378934%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl378660378931%_))))
                                      (let ((_%$%tl378663378939%_
                                             (##cdr _%$%e378661378934%_))
                                            (_%$%hd378662378937%_
                                             (##car _%$%e378661378934%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl378663378939%_))
                                            (let ((_%$%e378664378942%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl378663378939%_))))
                                              (let ((_%$%tl378666378947%_
                                                     (##cdr _%$%e378664378942%_))
                                                    (_%$%hd378665378945%_
                                                     (##car _%$%e378664378942%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl378654378915%_))
                                                    (let ((_%$%e378667378950%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl378654378915%_))))
                                                      (let ((_%$%tl378669378955%_
                                                             (##cdr _%$%e378667378950%_))
                                                            (_%$%hd378668378953%_
                                                             (##car _%$%e378667378950%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl378669378955%_))
                                                            (_%__kont387412387413%_
                                                             _%$%hd378665378945%_
                                                             _%$%hd378662378937%_
                                                             _%$%hd378659378929%_)
                                                            (_%__kont387418387419%_))))
                                                    (_%__kont387418387419%_))))
                                            (_%__match387487387488%_
                                             _%$%e378649378902%_
                                             _%$%hd378650378905%_
                                             _%$%tl378651378907%_
                                             _%$%e378652378910%_
                                             _%$%hd378653378913%_
                                             _%$%tl378654378915%_))))
                                    (_%__match387487387488%_
                                     _%$%e378649378902%_
                                     _%$%hd378650378905%_
                                     _%$%tl378651378907%_
                                     _%$%e378652378910%_
                                     _%$%hd378653378913%_
                                     _%$%tl378654378915%_))))
                            (_%__match387487387488%_
                             _%$%e378649378902%_
                             _%$%hd378650378905%_
                             _%$%tl378651378907%_
                             _%$%e378652378910%_
                             _%$%hd378653378913%_
                             _%$%tl378654378915%_))
                        (_%__match387487387488%_
                         _%$%e378649378902%_
                         _%$%hd378650378905%_
                         _%$%tl378651378907%_
                         _%$%e378652378910%_
                         _%$%hd378653378913%_
                         _%$%tl378654378915%_))
                    (_%__match387487387488%_
                     _%$%e378649378902%_
                     _%$%hd378650378905%_
                     _%$%tl378651378907%_
                     _%$%e378652378910%_
                     _%$%hd378653378913%_
                     _%$%tl378654378915%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match387487387488%_
                                                     _%$%e378649378902%_
                                                     _%$%hd378650378905%_
                                                     _%$%tl378651378907%_
                                                     _%$%e378652378910%_
                                                     _%$%hd378653378913%_
                                                     _%$%tl378654378915%_))))
                                            (_%__kont387418387419%_))
                                        (_%__match387501387502%_
                                         _%$%e378649378902%_
                                         _%$%hd378650378905%_
                                         _%$%tl378651378907%_))
                                    (_%__match387501387502%_
                                     _%$%e378649378902%_
                                     _%$%hd378650378905%_
                                     _%$%tl378651378907%_))))
                            (_%__kont387418387419%_))))))
                (let ((_%$%shape378990378992%_
                       (gxc#apply-template-shape__%
                        '#f
                        _%facts378612%_
                        _%rhs378611%_)))
                  (if _%$%shape378990378992%_
                      (let ((_%shape378994%_ _%$%shape378990378992%_))
                        (set! _%facts378612%_
                              (let ((__tmp388523
                                     (cons 'template-shape
                                           (cons _%name378635%_
                                                 _%shape378994%_))))
                                (##fast-call
                                 gxc#observe
                                 __tmp388523
                                 _%rhs378611%_
                                 _%facts378612%_))))
                      '#f))
                (let* ((_%__stx387528387529%_ _%rhs378611%_)
                       (_%$%g378997379010%_
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx387528387529%_)))))
                  (let ((_%__kont387530387531%_
                         (lambda (_%$%g378999379038%_)
                           (let ((_%n379050%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%g378999379038%_))))
                             (set! _%facts378612%_
                                   (let ((__tmp388530
                                          (cons 'integer-literal
                                                (cons _%name378635%_
                                                      (cons _%n379050%_ '()))))
                                         (__tmp388524
                                          (let ((__tmp388529
                                                 (cons 'exact-integer
                                                       (cons _%name378635%_
                                                             '())))
                                                (__tmp388525
                                                 (let ((__tmp388528
                                                        (cons 'at-most
                                                              (cons _%name378635%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%n379050%_ '()))))
               (__tmp388526
                (let ((__tmp388527
                       (cons 'at-most
                             (cons _%n379050%_ (cons _%name378635%_ '())))))
                  (##fast-call
                   gxc#observe
                   __tmp388527
                   _%rhs378611%_
                   _%facts378612%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    gxc#observe
                                                    __tmp388528
                                                    _%rhs378611%_
                                                    __tmp388526))))
                                            (##fast-call
                                             gxc#observe
                                             __tmp388529
                                             _%rhs378611%_
                                             __tmp388525))))
                                     (##fast-call
                                      gxc#observe
                                      __tmp388530
                                      _%rhs378611%_
                                      __tmp388524))))))
                        (_%__kont387532387533%_ (lambda () '#!void)))
                    (let ((_%__match387551387552%_
                           (lambda (_%$%e379000379022%_
                                    _%$%hd379001379025%_
                                    _%$%tl379002379027%_
                                    _%$%e379003379030%_
                                    _%$%hd379004379033%_
                                    _%$%tl379005379035%_)
                             (let ((_%$%g378999379038%_ _%$%hd379004379033%_))
                               (if (exact-integer?
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%g378999379038%_)))
                                   (_%__kont387530387531%_ _%$%g378999379038%_)
                                   (_%__kont387532387533%_))))))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%__stx387528387529%_))
                          (let ((_%$%e379000379022%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%__stx387528387529%_))))
                            (let ((_%$%tl379002379027%_
                                   (##cdr _%$%e379000379022%_))
                                  (_%$%hd379001379025%_
                                   (##car _%$%e379000379022%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd379001379025%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#quote
                                         _%$%hd379001379025%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl379002379027%_))
                                          (let ((_%$%e379003379030%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl379002379027%_))))
                                            (let ((_%$%tl379005379035%_
                                                   (##cdr _%$%e379003379030%_))
                                                  (_%$%hd379004379033%_
                                                   (##car _%$%e379003379030%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl379005379035%_))
                                                  (_%__match387551387552%_
                                                   _%$%e379000379022%_
                                                   _%$%hd379001379025%_
                                                   _%$%tl379002379027%_
                                                   _%$%e379003379030%_
                                                   _%$%hd379004379033%_
                                                   _%$%tl379005379035%_)
                                                  (_%__kont387532387533%_))))
                                          (_%__kont387532387533%_))
                                      (_%__kont387532387533%_))
                                  (_%__kont387532387533%_))))
                          (_%__kont387532387533%_)))))
                (for-each
                 (lambda (_%pred379055%_)
                   (set! _%facts378612%_
                         (let ((__tmp388531
                                (cons 'true
                                      (cons _%pred379055%_
                                            (cons _%name378635%_ '())))))
                           (##fast-call
                            gxc#observe
                            __tmp388531
                            _%rhs378611%_
                            _%facts378612%_))))
                 (let ((_%$e379057%_
                        (let ((__tmp388532
                               (let ()
                                 (##fast-call
                                  unchecked-slot-ref
                                  _%self378621%_
                                  'nominal-predicates))))
                          (declare (not safe))
                          (__tmp388532 _%rhs378611%_))))
                   (if _%$e379057%_ _%$e379057%_ '())))
                (let ((_%$%pred379059379075%_
                       (let* ((_%stx379061%_ _%rhs378611%_)
                              (_%results379064%_
                               (##unchecked-structure-ref
                                (let ()
                                  (##fast-call
                                   unchecked-slot-ref
                                   _%self378621%_
                                   'indexed))
                                '4
                                '#f
                                '#f))
                              (_%results379068%_ _%results379064%_))
                         (##fast-call
                          gxc#__apply-result-predicate__%
                          '#f
                          _%results379068%_
                          _%stx379061%_))))
                  (if _%$%pred379059379075%_
                      (let ((_%pred379077%_ _%$%pred379059379075%_))
                        (set! _%facts378612%_
                              (let* ((_%self379079%_ _%self378621%_)
                                     (_%pred379082%_ _%pred379077%_)
                                     (_%name379085%_ _%name378635%_)
                                     (_%source379088%_ _%rhs378611%_)
                                     (_%facts379091%_ _%facts378612%_)
                                     (_%self379095%_ _%self379079%_))
                                (gxc#__observe-predicate
                                 _%self379095%_
                                 _%pred379082%_
                                 _%name379085%_
                                 _%source379088%_
                                 _%facts379091%_))))
                      '#f))
                (set! _%facts378612%_
                      (let* ((_%self379107%_ _%self378621%_)
                             (_%name379110%_ _%name378635%_)
                             (_%rhs379113%_ _%rhs378611%_)
                             (_%facts379116%_ _%facts378612%_)
                             (_%self379120%_ _%self379107%_))
                        (gxc#__observe-call-result
                         _%self379120%_
                         _%name379110%_
                         _%rhs379113%_
                         _%facts379116%_)))
                (if (pair? _%facts378612%_)
                    (let ((_%$%source379128379130%_
                           (let ()
                             (##fast-call
                              gxc#proof-result-reference
                              _%rhs378611%_))))
                      (if _%$%source379128379130%_
                          (let ((_%source379132%_ _%$%source379128379130%_))
                            (set! _%facts378612%_
                                  (let ((__tmp388533
                                         (cons 'alias
                                               (cons _%name378635%_
                                                     (cons (let ()
                                                             (##fast-call
                                                              gxc#proof-alias
                                                              _%source379132%_
                                                              _%facts378612%_))
                                                           '())))))
                                    (##fast-call
                                     gxc#observe
                                     __tmp388533
                                     _%rhs378611%_
                                     _%facts378612%_))))
                          '#f))
                    '#!void)
                (let* ((_%__stx387554387555%_ _%rhs378611%_)
                       (_%$%g379135379156%_
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx387554387555%_)))))
                  (let ((_%__kont387556387557%_
                         (lambda ()
                           (let ((_%$%binding379209379211%_
                                  (let ()
                                    (##fast-call
                                     gxc#compile-resolve-identifier
                                     _%id378610%_))))
                             (if _%$%binding379209379211%_
                                 (let* ((_%binding379229%_
                                         _%$%binding379209379211%_)
                                        (_%$%props379231379233%_
                                         (##unchecked-structure-ref
                                          _%binding379229%_
                                          '4
                                          '#f
                                          '#f)))
                                   (if _%$%props379231379233%_
                                       (let* ((_%props379235%_
                                               _%$%props379231379233%_)
                                              (_%$%meta379236379238%_
                                               (let ()
                                                 (##fast-call
                                                  pgetq__0
                                                  'erased-type:
                                                  _%props379235%_))))
                                         (if _%$%meta379236379238%_
                                             (let* ((_%meta379240%_
                                                     _%$%meta379236379238%_)
                                                    (_%$%_379241379243%_
                                                     (not (let ()
                                                            (##fast-call
                                                             pgetq__0
                                                             'volatile:
                                                             _%props379235%_)))))
                                               (if _%$%_379241379243%_
                                                   (let* ((_%_379245%_
                                                           _%$%_379241379243%_)
                                                          (_%$%shape379246379248%_
                                                           (let ()
                                                             (##fast-call
                                                              gxc#optimizer-admit-type
                                                              _%id378610%_
                                                              _%meta379240%_))))
                                                     (if _%$%shape379246379248%_
                                                         (let ((_%shape379250%_
                                                                _%$%shape379246379248%_))
                                                           (set! _%facts378612%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ((__tmp388534
                                (cons 'product-shape
                                      (cons (let ()
                                              (##fast-call
                                               gxc#proof-alias
                                               _%name378635%_
                                               _%facts378612%_))
                                            (cons _%shape379250%_
                                                  (cons 'erased: '()))))))
                           (##fast-call
                            gxc#observe
                            __tmp388534
                            _%rhs378611%_
                            _%facts378612%_))))
                 '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#f))
                                             '#f))
                                       '#f))
                                 '#f))))
                        (_%__kont387558387559%_ (lambda () '#!void)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%__stx387554387555%_))
                        (let ((_%$%e379137379168%_
                               (let ()
                                 (##fast-call
                                  gx#stx-e
                                  _%__stx387554387555%_))))
                          (let ((_%$%tl379139379173%_
                                 (##cdr _%$%e379137379168%_))
                                (_%$%hd379138379171%_
                                 (##car _%$%e379137379168%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#identifier?
                                   _%$%hd379138379171%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#begin-annotation
                                       _%$%hd379138379171%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl379139379173%_))
                                        (let ((_%$%e379140379176%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl379139379173%_))))
                                          (let ((_%$%tl379142379181%_
                                                 (##cdr _%$%e379140379176%_))
                                                (_%$%hd379141379179%_
                                                 (##car _%$%e379140379176%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd379141379179%_))
                                                (let ((_%$%e379143379184%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd379141379179%_))))
                                                  (let ((_%$%tl379145379189%_
                                                         (##cdr _%$%e379143379184%_))
                                                        (_%$%hd379144379187%_
                                                         (##car _%$%e379143379184%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd379144379187%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '@type
                                                               _%$%hd379144379187%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl379145379189%_))
                        (let ((_%$%e379146379192%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl379145379189%_))))
                          (let ((_%$%tl379148379197%_
                                 (##cdr _%$%e379146379192%_))
                                (_%$%hd379147379195%_
                                 (##car _%$%e379146379192%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl379148379197%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl379142379181%_))
                                    (let ((_%$%e379149379200%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl379142379181%_))))
                                      (let ((_%$%tl379151379205%_
                                             (##cdr _%$%e379149379200%_))
                                            (_%$%hd379150379203%_
                                             (##car _%$%e379149379200%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl379151379205%_))
                                            (_%__kont387556387557%_)
                                            (_%__kont387558387559%_))))
                                    (_%__kont387558387559%_))
                                (_%__kont387558387559%_))))
                        (_%__kont387558387559%_))
                    (_%__kont387558387559%_))
                (_%__kont387558387559%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont387558387559%_))))
                                        (_%__kont387558387559%_))
                                    (_%__kont387558387559%_))
                                (_%__kont387558387559%_))))
                        (_%__kont387558387559%_))))
                (let ((_%$%type379255379257%_
                       (let ()
                         (##fast-call
                          gxc#optimizer-lookup-type
                          _%name378635%_))))
                  (if _%$%type379255379257%_
                      (let* ((_%type379259%_ _%$%type379255379257%_)
                             (_%$%_379260379300%_
                              (let ((_%$e379262%_
                                     (let ()
                                       (##fast-call
                                        gxc#structural-type?
                                        _%type379259%_))))
                                (if _%$e379262%_
                                    _%$e379262%_
                                    (let* ((_%__stx387604387605%_
                                            _%rhs378611%_)
                                           (_%$%g379266379275%_
                                            (lambda ()
                                              (let ()
                                                (declare (not safe))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%__stx387604387605%_)))))
                                      (let ((_%__kont387606387607%_
                                             (lambda () '#t))
                                            (_%__kont387608387609%_
                                             (lambda () '#f)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%__stx387604387605%_))
                                            (let ((_%$%e379268379287%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%__stx387604387605%_))))
                                              (let ((_%$%tl379270379292%_
                                                     (##cdr _%$%e379268379287%_))
                                                    (_%$%hd379269379290%_
                                                     (##car _%$%e379268379287%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd379269379290%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '%#if
                                                           _%$%hd379269379290%_))
                                                        (_%__kont387606387607%_)
                                                        (_%__kont387608387609%_))
                                                    (_%__kont387608387609%_))))
                                            (_%__kont387608387609%_))))))))
                        (if _%$%_379260379300%_
                            (let* ((_%_379302%_ _%$%_379260379300%_)
                                   (_%$%binding379303379305%_
                                    (let ()
                                      (##fast-call
                                       gxc#compile-resolve-identifier
                                       _%id378610%_))))
                              (if _%$%binding379303379305%_
                                  (let* ((_%binding379312%_
                                          _%$%binding379303379305%_)
                                         (_%$%props379314379319%_
                                          (let ((_%$e379316%_
                                                 (##unchecked-structure-ref
                                                  _%binding379312%_
                                                  '4
                                                  '#f
                                                  '#f)))
                                            (if _%$e379316%_
                                                _%$e379316%_
                                                '()))))
                                    (if _%$%props379314379319%_
                                        (let* ((_%props379321%_
                                                _%$%props379314379319%_)
                                               (_%$%_379322379324%_
                                                (not (let ()
                                                       (##fast-call
                                                        pgetq__0
                                                        'volatile:
                                                        _%props379321%_)))))
                                          (if _%$%_379322379324%_
                                              (let* ((_%_379326%_
                                                      _%$%_379322379324%_)
                                                     (_%$%shape379327379395%_
                                                      (if (let ()
                                                            (##fast-call
                                                             pgetq__0
                                                             'formal:
                                                             _%props379321%_))
                                                          _%type379259%_
                                                          (let* ((_%__stx387622387623%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%rhs378611%_)
                         (_%$%g379330379344%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx387622387623%_)))))
                    (let ((_%__kont387624387625%_
                           (lambda (_%$%g379332379381%_) '#f))
                          (_%__kont387626387627%_
                           (lambda (_%$%g379339379349%_)
                             (gxc#path-operand-type
                              _%self378621%_
                              _%rhs378611%_
                              _%facts378612%_))))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%__stx387622387623%_))
                          (let ((_%$%e379333379365%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%__stx387622387623%_))))
                            (let ((_%$%tl379335379370%_
                                   (##cdr _%$%e379333379365%_))
                                  (_%$%hd379334379368%_
                                   (##car _%$%e379333379365%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd379334379368%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#ref
                                         _%$%hd379334379368%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl379335379370%_))
                                          (let ((_%$%e379336379373%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl379335379370%_))))
                                            (let ((_%$%tl379338379378%_
                                                   (##cdr _%$%e379336379373%_))
                                                  (_%$%hd379337379376%_
                                                   (##car _%$%e379336379373%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl379338379378%_))
                                                  (_%__kont387624387625%_
                                                   _%$%hd379337379376%_)
                                                  (_%__kont387626387627%_
                                                   _%__stx387622387623%_))))
                                          (_%__kont387626387627%_
                                           _%__stx387622387623%_))
                                      (_%__kont387626387627%_
                                       _%__stx387622387623%_))
                                  (_%__kont387626387627%_
                                   _%__stx387622387623%_))))
                          (_%__kont387626387627%_ _%__stx387622387623%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if _%$%shape379327379395%_
                                                    (let* ((_%shape379397%_
                                                            _%$%shape379327379395%_)
                                                           (_%$%_379398379400%_
                                                            (let ()
                                                              (##fast-call
                                                               gxc#structural-type?
                                                               _%shape379397%_))))
                                                      (if _%$%_379398379400%_
                                                          (let ((_%_379402%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%_379398379400%_))
                    (set! _%facts378612%_
                          (let ((__tmp388535
                                 (cons 'product-shape
                                       (cons (let ()
                                               (##fast-call
                                                gxc#proof-alias
                                                _%name378635%_
                                                _%facts378612%_))
                                             (cons _%shape379397%_ '())))))
                            (##fast-call
                             gxc#observe
                             __tmp388535
                             _%rhs378611%_
                             _%facts378612%_))))
                  '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#f))
                                              '#f))
                                        '#f))
                                  '#f))
                            '#f))
                      '#f))
                (set! _%facts378612%_
                      (gxc#bind-projection
                       _%id378610%_
                       _%rhs378611%_
                       _%facts378612%_))
                (let* ((_%$%g379404379422%_
                        (let ()
                          (##fast-call
                           gxc#proof-call__%
                           _%rhs378611%_
                           _%facts378612%_)))
                       (_%$%else379407379523%_
                        (lambda ()
                          (let* ((_%__stx387648387649%_ _%rhs378611%_)
                                 (_%$%g379431379444%_
                                  (lambda ()
                                    (let ()
                                      (declare (not safe))
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; invalid match target"
                                       _%__stx387648387649%_)))))
                            (let ((_%__kont387650387651%_
                                   (lambda (_%$%g379433379472%_)
                                     (let ((_%$e379517%_
                                            (let ((__tmp388537
                                                   (lambda (_%family379487%_)
                                                     (let ((_%$%folder379488379490%_
                                                            (##direct-structure-ref
                                                             _%family379487%_
                                                             '5
                                                             gxc#indexed-family::t
                                                             '#f)))
                                                       (if _%$%folder379488379490%_
                                                           (let* ((_%folder379495%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%folder379488379490%_)
                          (_%value379498%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g379433379472%_))))
                     (if ((car _%folder379495%_) _%value379498%_)
                         (let ((__tmp388538
                                ((cadr _%folder379495%_) _%value379498%_)))
                           (declare (not safe))
                           (_%bind-length378633%_
                            _%family379487%_
                            _%name378635%_
                            __tmp388538
                            _%facts378612%_))
                         '#f))
                   '#f))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (__tmp388536
                                                   (let ((_%h379505%_
                                                          (##unchecked-structure-ref
                                                           (let ()
                                                             (##fast-call
                                                              unchecked-slot-ref
                                                              _%self378621%_
                                                              'indexed))
                                                           '2
                                                           '#f
                                                           '#f)))
                                                     (##fast-call
                                                      __hash-values
                                                      _%h379505%_))))
                                              (##fast-call
                                               ormap__0
                                               __tmp388537
                                               __tmp388536))))
                                       (if _%$e379517%_
                                           _%$e379517%_
                                           _%facts378612%_))))
                                  (_%__kont387652387653%_
                                   (lambda () _%facts378612%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%__stx387648387649%_))
                                  (let ((_%$%e379434379456%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%__stx387648387649%_))))
                                    (let ((_%$%tl379436379461%_
                                           (##cdr _%$%e379434379456%_))
                                          (_%$%hd379435379459%_
                                           (##car _%$%e379434379456%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#identifier?
                                             _%$%hd379435379459%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#quote
                                                 _%$%hd379435379459%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl379436379461%_))
                                                  (let ((_%$%e379437379464%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl379436379461%_))))
                                                    (let ((_%$%tl379439379469%_
                                                           (##cdr _%$%e379437379464%_))
                                                          (_%$%hd379438379467%_
                                                           (##car _%$%e379437379464%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl379439379469%_))
                                                          (_%__kont387650387651%_
                                                           _%$%hd379438379467%_)
                                                          (_%__kont387652387653%_))))
                                                  (_%__kont387652387653%_))
                                              (_%__kont387652387653%_))
                                          (_%__kont387652387653%_))))
                                  (_%__kont387652387653%_)))))))
                  (let ((_%$%K379414379652%_
                         (lambda (_%get379592%_)
                           (let ((_%$e379649%_
                                  (let ((_%$%op379593379628%_
                                         (let* ((_%h379602%_
                                                 (##unchecked-structure-ref
                                                  (let ()
                                                    (##fast-call
                                                     unchecked-slot-ref
                                                     _%self378621%_
                                                     'indexed))
                                                  '1
                                                  '#f
                                                  '#f))
                                                (_%key379605%_ _%get379592%_)
                                                (_%key379626%_
                                                 (let ((_%owner379618%_
                                                        _%h379602%_)
                                                       (_%candidate379620%_
                                                        _%key379605%_))
                                                   _%candidate379620%_)))
                                           (##fast-call
                                            __hash-get
                                            _%h379602%_
                                            _%key379626%_))))
                                    (if _%$%op379593379628%_
                                        (let* ((_%op379631%_
                                                _%$%op379593379628%_)
                                               (_%$%_379633379635%_
                                                (not (##direct-structure-ref
                                                      _%op379631%_
                                                      '3
                                                      gxc#indexed-operation::t
                                                      '#f))))
                                          (if _%$%_379633379635%_
                                              (let* ((_%_379637%_
                                                      _%$%_379633379635%_)
                                                     (_%$%element379638379640%_
                                                      (##unchecked-structure-ref
                                                       (##direct-structure-ref
                                                        _%op379631%_
                                                        '2
                                                        gxc#indexed-operation::t
                                                        '#f)
                                                       '4
                                                       '#f
                                                       '#f)))
                                                (if _%$%element379638379640%_
                                                    (let* ((_%element379645%_
                                                            _%$%element379638379640%_)
                                                           (__tmp388539
                                                            (cons _%element379645%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%name378635%_ '()))))
              (##fast-call
               gxc#observe
               __tmp388539
               _%rhs378611%_
               _%facts378612%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#f))
                                              '#f))
                                        '#f))))
                             (if _%$e379649%_ _%$e379649%_ _%facts378612%_))))
                        (_%$%K379409379572%_
                         (lambda (_%container379527%_ _%op379528%_)
                           (let ((_%$e379564%_
                                  (let* ((_%h379538%_
                                          (##unchecked-structure-ref
                                           (let ()
                                             (##fast-call
                                              unchecked-slot-ref
                                              _%self378621%_
                                              'indexed))
                                           '2
                                           '#f
                                           '#f))
                                         (_%key379541%_ _%op379528%_)
                                         (_%key379562%_
                                          (let ((_%owner379554%_ _%h379538%_)
                                                (_%candidate379556%_
                                                 _%key379541%_))
                                            _%candidate379556%_)))
                                    (##fast-call
                                     __hash-get
                                     _%h379538%_
                                     _%key379562%_))))
                             (if _%$e379564%_
                                 (let* ((_%family379568%_ _%$e379564%_)
                                        (__tmp388540
                                         (let ((__tmp388541
                                                (cons 'fixnum
                                                      (cons _%name378635%_
                                                            '()))))
                                           (##fast-call
                                            gxc#observe
                                            __tmp388541
                                            _%rhs378611%_
                                            _%facts378612%_))))
                                   (declare (not safe))
                                   (_%bind-length378633%_
                                    _%family379568%_
                                    _%container379527%_
                                    _%name378635%_
                                    __tmp388540))
                                 _%facts378612%_)))))
                    (if (pair? _%$%g379404379422%_)
                        (let ((_%$%tl379416379657%_
                               (##cdr _%$%g379404379422%_))
                              (_%$%hd379415379655%_
                               (##car _%$%g379404379422%_)))
                          (if (pair? _%$%tl379416379657%_)
                              (let ((_%$%tl379418379662%_
                                     (##cdr _%$%tl379416379657%_)))
                                (if (pair? _%$%tl379418379662%_)
                                    (let ((_%$%tl379420379665%_
                                           (##cdr _%$%tl379418379662%_)))
                                      (if (null? _%$%tl379420379665%_)
                                          (let ((_%get379660%_
                                                 _%$%hd379415379655%_))
                                            (declare (not safe))
                                            (_%$%K379414379652%_
                                             _%get379660%_))
                                          (let ((_%$%hd379412379582%_
                                                 (##car _%$%tl379416379657%_)))
                                            (declare (not safe))
                                            (_%$%else379407379523%_))))
                                    (let ((_%$%hd379412379582%_
                                           (##car _%$%tl379416379657%_)))
                                      (if (null? _%$%tl379418379662%_)
                                          (let ((_%op379580%_
                                                 _%$%hd379415379655%_)
                                                (_%container379587%_
                                                 _%$%hd379412379582%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%K379409379572%_
                                               _%container379587%_
                                               _%op379580%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%else379407379523%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%else379407379523%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%else379407379523%_)))))))))))
  (define gxc#bind-rhs
    (lambda (_%self378585%_ _%id378586%_ _%rhs378587%_ _%facts378588%_)
      (let ((_%self378597%_ _%self378585%_))
        (gxc#__bind-rhs
         _%self378597%_
         _%id378586%_
         _%rhs378587%_
         _%facts378588%_))))
  (define gxc#__residual-indexed-call
    (lambda (_%expr378541%_
             _%raw378542%_
             _%family378543%_
             _%v378544%_
             _%i378545%_
             _%v-expr378546%_
             _%i-expr378547%_
             _%remaining378548%_)
      (let ((_%family378557%_ _%family378543%_))
        (letrec* ((_%guards378569%_ '())
                  (_%guard!378572%_
                   (lambda (_%goal378582%_ _%test378583%_)
                     (if (member _%goal378582%_ _%remaining378548%_)
                         (begin
                           (set! _%remaining378548%_
                                 (let ()
                                   (##fast-call
                                    remove1
                                    _%goal378582%_
                                    _%remaining378548%_)))
                           (set! _%guards378569%_
                                 (cons _%test378583%_ _%guards378569%_)))
                         '#!void))))
          (if (##unchecked-structure-ref _%family378557%_ '3 '#f '#f)
              (let ((__tmp388543
                     (cons (##unchecked-structure-ref
                            _%family378557%_
                            '2
                            '#f
                            '#f)
                           (cons _%v378544%_ '())))
                    (__tmp388542
                     (cons '%#call
                           (cons (cons '%#ref
                                       (cons (##unchecked-structure-ref
                                              _%family378557%_
                                              '3
                                              '#f
                                              '#f)
                                             '()))
                                 (cons _%v-expr378546%_ '())))))
                (declare (not safe))
                (_%guard!378572%_ __tmp388543 __tmp388542))
              '#!void)
          (let ((__tmp388545 (cons 'mutable (cons _%v378544%_ '())))
                (__tmp388544
                 (cons '%#call
                       (cons (cons '%#ref (cons '##mutable? '()))
                             (cons _%v-expr378546%_ '())))))
            (declare (not safe))
            (_%guard!378572%_ __tmp388545 __tmp388544))
          (let ((__tmp388547 (cons 'fixnum (cons _%i378545%_ '())))
                (__tmp388546
                 (cons '%#call
                       (cons (cons '%#ref (cons 'fixnum? '()))
                             (cons _%i-expr378547%_ '())))))
            (declare (not safe))
            (_%guard!378572%_ __tmp388547 __tmp388546))
          (let ((__tmp388549 (cons 'nonnegative (cons _%i378545%_ '())))
                (__tmp388548
                 (cons '%#call
                       (cons (cons '%#ref (cons '##fx<= '()))
                             (cons (cons '%#quote (cons '0 '()))
                                   (cons _%i-expr378547%_ '()))))))
            (declare (not safe))
            (_%guard!378572%_ __tmp388549 __tmp388548))
          (let ((__tmp388551
                 (cons 'before-end (cons _%v378544%_ (cons _%i378545%_ '()))))
                (__tmp388550
                 (cons '%#call
                       (cons (cons '%#ref (cons '##fx< '()))
                             (cons _%i-expr378547%_
                                   (cons (cons '%#call
                                               (cons (cons '%#ref
                                                           (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%family378557%_
                          '1
                          '#f
                          '#f)
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%v-expr378546%_
                                                           '())))
                                         '()))))))
            (declare (not safe))
            (_%guard!378572%_ __tmp388551 __tmp388550))
          (if (or (pair? _%remaining378548%_) (null? _%guards378569%_))
              _%expr378541%_
              (let* ((_%test378580%_
                      (let ((__tmp388554
                             (lambda (_%guard378577%_ _%success378578%_)
                               (cons '%#if
                                     (cons _%guard378577%_
                                           (cons _%success378578%_
                                                 (cons (cons '%#quote
                                                             (cons '#f '()))
                                                       '()))))))
                            (__tmp388553 (car _%guards378569%_))
                            (__tmp388552 (cdr _%guards378569%_)))
                        (##fast-call
                         foldl__0
                         __tmp388554
                         __tmp388553
                         __tmp388552)))
                     (__tmp388555
                      (cons '%#if
                            (cons _%test378580%_
                                  (cons _%raw378542%_
                                        (cons _%expr378541%_ '()))))))
                (##fast-call
                 gxc#xform-wrap-source
                 __tmp388555
                 _%expr378541%_)))))))
  (define gxc#residual-indexed-call
    (lambda (_%expr378513%_
             _%raw378514%_
             _%family378515%_
             _%v378516%_
             _%i378517%_
             _%v-expr378518%_
             _%i-expr378519%_
             _%remaining378520%_)
      (let ((_%family378529%_ _%family378515%_))
        (gxc#__residual-indexed-call
         _%expr378513%_
         _%raw378514%_
         _%family378529%_
         _%v378516%_
         _%i378517%_
         _%v-expr378518%_
         _%i-expr378519%_
         _%remaining378520%_))))
  (define gxc#__lower-indexed-call
    (lambda (_%expr378285%_
             _%operands378286%_
             _%call378287%_
             _%op378288%_
             _%facts378289%_
             _%rules378290%_
             _%rewrite?378291%_)
      (let* ((_%op378300%_ _%op378288%_) (_%rules378305%_ _%rules378290%_))
        (letrec* ((_%name378315%_ (car _%call378287%_))
                  (_%args378318%_ (cdr _%call378287%_))
                  (_%v378319%_ (car _%args378318%_))
                  (_%i378320%_ (cadr _%args378318%_))
                  (_%v-expr378321%_ (car _%operands378286%_))
                  (_%i-expr378322%_ (cadr _%operands378286%_)))
          (if (let () (##fast-call gxc#compile-target-fixnum? _%i378320%_))
              (begin
                (set! _%facts378289%_
                      (let ((__tmp388556
                             (cons 'fixnum (cons _%i378320%_ '()))))
                        (##fast-call
                         gxc#observe
                         __tmp388556
                         _%expr378285%_
                         _%facts378289%_)))
                (set! _%facts378289%_
                      (let ((__tmp388557
                             (cons (if (negative? _%i378320%_)
                                       'negative
                                       'nonnegative)
                                   (cons _%i378320%_ '()))))
                        (##fast-call
                         gxc#observe
                         __tmp388557
                         _%expr378285%_
                         _%facts378289%_)))
                (for-each
                 (lambda (_%p378324%_)
                   (let* ((_%$%g378325378337%_
                           (##direct-structure-ref
                            _%p378324%_
                            '1
                            gxc#inference-proof::t
                            '#f))
                          (_%$%else378327378345%_ (lambda () '#!void))
                          (_%$%K378329378350%_
                           (lambda (_%n378348%_)
                             (set! _%facts378289%_
                                   (let ((__tmp388558
                                          (cons (if (< _%i378320%_ _%n378348%_)
                                                    'less
                                                    'at-least)
                                                (cons _%i378320%_
                                                      (cons _%n378348%_
                                                            '())))))
                                     (##fast-call
                                      gxc#observe
                                      __tmp388558
                                      _%expr378285%_
                                      _%facts378289%_))))))
                     (if (pair? _%$%g378325378337%_)
                         (let ((_%$%hd378330378353%_
                                (##car _%$%g378325378337%_))
                               (_%$%tl378331378355%_
                                (##cdr _%$%g378325378337%_)))
                           (if (##eq? _%$%hd378330378353%_ 'extent)
                               (if (pair? _%$%tl378331378355%_)
                                   (let ((_%$%tl378333378358%_
                                          (##cdr _%$%tl378331378355%_)))
                                     (if (pair? _%$%tl378333378358%_)
                                         (let ((_%$%hd378334378361%_
                                                (##car _%$%tl378333378358%_))
                                               (_%$%tl378335378363%_
                                                (##cdr _%$%tl378333378358%_)))
                                           (if (fixnum? _%$%hd378334378361%_)
                                               (let ((_%n378366%_
                                                      _%$%hd378334378361%_))
                                                 (if (null? _%$%tl378335378363%_)
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%K378329378350%_
                                                        _%n378366%_))
                                                     '#!void))
                                               '#!void))
                                         '#!void))
                                   '#!void)
                               '#!void))
                         '#!void)))
                 _%facts378289%_))
              '#!void)
          (if (##unchecked-structure-ref _%op378300%_ '3 '#f '#f)
              (let ((_%value378368%_ (caddr _%args378318%_)))
                (set! _%facts378289%_
                      (let ((__tmp388559
                             (cons 'operand (cons _%value378368%_ '()))))
                        (##fast-call
                         gxc#observe
                         __tmp388559
                         _%expr378285%_
                         _%facts378289%_)))
                (if (exact-integer? _%value378368%_)
                    (set! _%facts378289%_
                          (let ((__tmp388562
                                 (cons 'exact-integer
                                       (cons _%value378368%_ '())))
                                (__tmp388560
                                 (let ((__tmp388561
                                        (cons 'at-most
                                              (cons _%value378368%_
                                                    (cons _%value378368%_
                                                          '())))))
                                   (##fast-call
                                    gxc#observe
                                    __tmp388561
                                    _%expr378285%_
                                    _%facts378289%_))))
                            (##fast-call
                             gxc#observe
                             __tmp388562
                             _%expr378285%_
                             __tmp388560)))
                    (if (flonum? _%value378368%_)
                        (set! _%facts378289%_
                              (let ((__tmp388563
                                     (cons 'flonum
                                           (cons _%value378368%_ '()))))
                                (##fast-call
                                 gxc#observe
                                 __tmp388563
                                 _%expr378285%_
                                 _%facts378289%_)))
                        '#!void)))
              '#!void)
          (let* ((_%public378372%_ (cons 'public-call _%call378287%_))
                 (_%requires378389%_
                  (let* ((_%rules378374%_ _%rules378305%_)
                         (_%goal378377%_ _%public378372%_)
                         (_%rules378381%_ _%rules378374%_))
                    (##fast-call
                     gxc#__inference-obligations
                     _%rules378381%_
                     _%goal378377%_)))
                 (_%lowering378406%_
                  (let* ((_%rules378391%_ _%rules378305%_)
                         (_%goal378394%_
                          (cons 'can-lower
                                (cons _%name378315%_
                                      (cons (##unchecked-structure-ref
                                             _%op378300%_
                                             '1
                                             '#f
                                             '#f)
                                            _%args378318%_))))
                         (_%rules378398%_ _%rules378391%_))
                    (##fast-call
                     gxc#__inference-obligations
                     _%rules378398%_
                     _%goal378394%_)))
                 (_%remaining378425%_
                  (filter (lambda (_%goal378408%_)
                            (let* ((_%answer378410%_
                                    (let ()
                                      (##fast-call
                                       gxc#inference-query__0
                                       _%rules378305%_
                                       _%facts378289%_
                                       _%goal378408%_)))
                                   (_%$e378412%_
                                    (##direct-structure-ref
                                     _%answer378410%_
                                     '1
                                     gxc#inference-answer::t
                                     '#f)))
                              (if (eq? 'proven _%$e378412%_)
                                  '#f
                                  (if (eq? 'refuted _%$e378412%_)
                                      (let ((_%p378415%_
                                             (##direct-structure-ref
                                              _%answer378410%_
                                              '2
                                              gxc#inference-answer::t
                                              '#f)))
                                        (let ((__tmp388566
                                               (##string-append
                                                (symbol->string _%name378315%_)
                                                '" precondition is provably false"))
                                              (__tmp388565
                                               (##direct-structure-ref
                                                _%p378415%_
                                                '2
                                                gxc#inference-proof::t
                                                '#f))
                                              (__tmp388564
                                               (map gxc#inference-proof-goal
                                                    (##direct-structure-ref
                                                     _%p378415%_
                                                     '3
                                                     gxc#inference-proof::t
                                                     '#f))))
                                          (declare (not safe))
                                          (gxc#raise-compile-error
                                           __tmp388566
                                           _%expr378285%_
                                           _%goal378408%_
                                           __tmp388565
                                           __tmp388564)))
                                      '#t))))
                          (let ((_%$e378422%_ _%requires378389%_))
                            (if _%$e378422%_ _%$e378422%_ '())))))
            (if (or (not _%rewrite?378291%_)
                    (not _%requires378389%_)
                    (not _%lowering378406%_))
                _%expr378285%_
                (if (let ((__tmp388567
                           (lambda (_%goal378435%_)
                             (or (equal? _%goal378435%_ _%public378372%_)
                                 (eq? (##direct-structure-ref
                                       (let ()
                                         (##fast-call
                                          gxc#inference-query__0
                                          _%rules378305%_
                                          _%facts378289%_
                                          _%goal378435%_))
                                       '1
                                       gxc#inference-answer::t
                                       '#f)
                                      'proven)))))
                      (##fast-call andmap__0 __tmp388567 _%lowering378406%_))
                    (let* ((_%invoke378442%_
                            (cons '%#call
                                  (cons (cons '%#ref
                                              (cons (##unchecked-structure-ref
                                                     _%op378300%_
                                                     '1
                                                     '#f
                                                     '#f)
                                                    '()))
                                        _%operands378286%_)))
                           (_%raw378444%_
                            (if (##unchecked-structure-ref
                                 _%op378300%_
                                 '3
                                 '#f
                                 '#f)
                                (cons '%#begin
                                      (cons _%invoke378442%_
                                            (cons (cons '%#quote
                                                        (cons '#!void '()))
                                                  '())))
                                _%invoke378442%_)))
                      (if (null? _%remaining378425%_)
                          (let ()
                            (##fast-call
                             gxc#xform-wrap-source
                             _%raw378444%_
                             _%expr378285%_))
                          (if (or (let ((__tmp388568
                                         (lambda (_%g378448%_)
                                           (or (equal? _%g378448%_
                                                       (cons 'nonnegative
                                                             (cons _%i378320%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (equal? _%g378448%_
                                                       (cons 'before-end
                                                             (cons _%v378319%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%i378320%_ '()))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (##fast-call
                                     andmap__0
                                     __tmp388568
                                     _%remaining378425%_))
                                  (and (##unchecked-structure-ref
                                        _%op378300%_
                                        '3
                                        '#f
                                        '#f)
                                       (let ((_%$%domain378455378457%_
                                              (##unchecked-structure-ref
                                               (##unchecked-structure-ref
                                                _%op378300%_
                                                '2
                                                '#f
                                                '#f)
                                               '4
                                               '#f
                                               '#f)))
                                         (and _%$%domain378455378457%_
                                              (let ((_%domain378467%_
                                                     _%$%domain378455378457%_))
                                                (if (eq? _%domain378467%_
                                                         'operand)
                                                    '#f
                                                    (let ((_%payload378470%_
                                                           (cons _%domain378467%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (caddr _%args378318%_) '()))))
              (and (member _%payload378470%_ _%requires378389%_)
                   (not (member _%payload378470%_ _%remaining378425%_))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              (let* ((_%expr378473%_ _%expr378285%_)
                                     (_%raw378476%_ _%raw378444%_)
                                     (_%family378479%_
                                      (##unchecked-structure-ref
                                       _%op378300%_
                                       '2
                                       '#f
                                       '#f))
                                     (_%v378482%_ _%v378319%_)
                                     (_%i378485%_ _%i378320%_)
                                     (_%v-expr378488%_ _%v-expr378321%_)
                                     (_%i-expr378491%_ _%i-expr378322%_)
                                     (_%remaining378494%_ _%remaining378425%_)
                                     (_%family378498%_ _%family378479%_))
                                (gxc#__residual-indexed-call
                                 _%expr378473%_
                                 _%raw378476%_
                                 _%family378498%_
                                 _%v378482%_
                                 _%i378485%_
                                 _%v-expr378488%_
                                 _%i-expr378491%_
                                 _%remaining378494%_))
                              _%expr378285%_)))
                    _%expr378285%_)))))))
  (define gxc#lower-indexed-call
    (lambda (_%expr378255%_
             _%operands378256%_
             _%call378257%_
             _%op378258%_
             _%facts378259%_
             _%rules378260%_
             _%rewrite?378261%_)
      (let* ((_%op378270%_ _%op378258%_)
             (_%rules378275%_
              (let ((_g388312_ _%rules378260%_))
                (if (##structure-direct-instance-of? _g388312_ 'HashTable::t)
                    _g388312_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g388312_))))))
        (gxc#__lower-indexed-call
         _%expr378255%_
         _%operands378256%_
         _%call378257%_
         _%op378270%_
         _%facts378259%_
         _%rules378275%_
         _%rewrite?378261%_))))
  (define gxc#__with-proof-facts
    (lambda (_%self378229%_ _%facts378230%_)
      (let ((_%self378239%_ _%self378229%_))
        (if (eq? (let ()
                   (##fast-call unchecked-slot-ref _%self378239%_ 'facts))
                 _%facts378230%_)
            _%self378239%_
            (let ((_%next378251%_
                   (let () (##fast-call __struct-copy _%self378239%_))))
              (let ((__obj388313 _%next378251%_))
                (if (##structure-direct-instance-of?
                     __obj388313
                     'gxc#::proof-context::t)
                    (##unchecked-structure-set!
                     __obj388313
                     _%facts378230%_
                     '1
                     '#f
                     '#f)
                    (##fast-call
                     unchecked-slot-set!
                     __obj388313
                     'facts
                     _%facts378230%_)))
              _%next378251%_)))))
  (define gxc#with-proof-facts
    (lambda (_%self378207%_ _%facts378208%_)
      (let ((_%self378217%_ _%self378207%_))
        (gxc#__with-proof-facts _%self378217%_ _%facts378208%_))))
  (define gxc#__loop-preserves-shape?
    (lambda (_%self378163%_ _%expr378164%_ _%type378165%_)
      (let ((_%self378174%_ _%self378163%_))
        (not (let ((__tmp388570
                    (lambda (_%policy378186%_)
                      (if (let ((__tmp388571
                                 (##direct-structure-ref
                                  _%policy378186%_
                                  '1
                                  gxc#proof-effect::t
                                  '#f)))
                            (##fast-call
                             gxc#shape-affected?
                             _%type378165%_
                             __tmp388571))
                          (let* ((_%stx378188%_ _%expr378164%_)
                                 (_%policy378191%_ _%policy378186%_)
                                 (_%policy378198%_
                                  (let ((_%val378195%_ _%policy378191%_))
                                    (if (##structure-direct-instance-of?
                                         _%val378195%_
                                         'gxc#proof-effect::t)
                                        _%val378195%_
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
                                             _%val378195%_))
                                          '#!void)))))
                            (##fast-call
                             gxc#__apply-mentions-effect__%
                             '#f
                             _%policy378198%_
                             _%stx378188%_))
                          '#f)))
                   (__tmp388569
                    (let ()
                      (##fast-call
                       unchecked-slot-ref
                       _%self378174%_
                       'effects))))
               (##fast-call ormap__0 __tmp388570 __tmp388569))))))
  (define gxc#loop-preserves-shape?
    (lambda (_%self378140%_ _%expr378141%_ _%type378142%_)
      (let ((_%self378151%_ _%self378140%_))
        (gxc#__loop-preserves-shape?
         _%self378151%_
         _%expr378141%_
         _%type378142%_))))
  (define gxc#loop-construction-type__%
    (lambda (_%self378006%_ _%expr378007%_ _%family378008%_)
      (letrec ((_%element-type378010%_
                (lambda (_%field378012%_)
                  (let ((_%$e378103%_
                         (let* ((_%__stx387699387700%_ _%field378012%_)
                                (_%$%g378015378035%_
                                 (lambda ()
                                   (let ()
                                     (declare (not safe))
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%__stx387699387700%_)))))
                           (let ((_%__kont387701387702%_
                                  (lambda (_%$%g378017378079%_
                                           _%$%g378018378080%_)
                                    (let ()
                                      (##fast-call
                                       gxc#fresh-operand-type
                                       _%$%g378018378080%_
                                       _%$%g378017378079%_
                                       _%element-type378010%_))))
                                 (_%__kont387703387704%_ (lambda () '#f)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%__stx387699387700%_))
                                 (let ((_%$%e378019378047%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%__stx387699387700%_))))
                                   (let ((_%$%tl378021378052%_
                                          (##cdr _%$%e378019378047%_))
                                         (_%$%hd378020378050%_
                                          (##car _%$%e378019378047%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#identifier?
                                            _%$%hd378020378050%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-eq?
                                                '%#call
                                                _%$%hd378020378050%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl378021378052%_))
                                                 (let ((_%$%e378022378055%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl378021378052%_))))
                                                   (let ((_%$%tl378024378060%_
                                                          (##cdr _%$%e378022378055%_))
                                                         (_%$%hd378023378058%_
                                                          (##car _%$%e378022378055%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd378023378058%_))
                                                         (let ((_%$%e378025378063%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd378023378058%_))))
                   (let ((_%$%tl378027378068%_ (##cdr _%$%e378025378063%_))
                         (_%$%hd378026378066%_ (##car _%$%e378025378063%_)))
                     (if (let ()
                           (##fast-call gx#identifier? _%$%hd378026378066%_))
                         (if (let ()
                               (##fast-call
                                gx#stx-eq?
                                '%#ref
                                _%$%hd378026378066%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl378027378068%_))
                                 (let ((_%$%e378028378071%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl378027378068%_))))
                                   (let ((_%$%tl378030378076%_
                                          (##cdr _%$%e378028378071%_))
                                         (_%$%hd378029378074%_
                                          (##car _%$%e378028378071%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl378030378076%_))
                                         (_%__kont387701387702%_
                                          _%$%tl378024378060%_
                                          _%$%hd378029378074%_)
                                         (_%__kont387703387704%_))))
                                 (_%__kont387703387704%_))
                             (_%__kont387703387704%_))
                         (_%__kont387703387704%_))))
                 (_%__kont387703387704%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont387703387704%_))
                                             (_%__kont387703387704%_))
                                         (_%__kont387703387704%_))))
                                 (_%__kont387703387704%_))))))
                    (if _%$e378103%_
                        _%$e378103%_
                        (let ((_%type378106%_
                               (let ()
                                 (##fast-call
                                  gxc#soft-operand-type__0
                                  _%field378012%_))))
                          (if (and (let ()
                                     (##fast-call
                                      gxc#structural-type?
                                      _%type378106%_))
                                   (not (let* ((_%self378108%_ _%self378006%_)
                                               (_%expr378111%_ _%expr378007%_)
                                               (_%type378114%_ _%type378106%_)
                                               (_%self378118%_ _%self378108%_))
                                          (gxc#__loop-preserves-shape?
                                           _%self378118%_
                                           _%expr378111%_
                                           _%type378114%_))))
                              (let ()
                                (##fast-call
                                 gxc#without-structure
                                 _%type378106%_))
                              _%type378106%_)))))))
        (let ()
          (##fast-call
           gxc#loop-spine-result
           _%expr378007%_
           _%family378008%_
           _%element-type378010%_)))))
  (define gxc#loop-construction-type__0
    (lambda (_%self378131%_ _%expr378132%_)
      (let ((_%family378134%_ '#f))
        (gxc#loop-construction-type__%
         _%self378131%_
         _%expr378132%_
         _%family378134%_))))
  (define gxc#loop-construction-type
    (lambda (_g388572_ _g388573_ #!optional (_g388574_ '#!missing-argument))
      (cond ((##eq? _g388574_ '#!missing-argument)
             (gxc#loop-construction-type__0 _g388572_ _g388573_))
            (else
             (gxc#loop-construction-type__% _g388572_ _g388573_ _g388574_)))))
  (define gxc#result-expression
    (lambda (_%rhs377932%_)
      (let* ((_%__stx387741387742%_ _%rhs377932%_)
             (_%$%g377935377951%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx387741387742%_)))))
        (let ((_%__kont387743387744%_
               (lambda (_%$%g377937377987%_)
                 (gxc#result-expression _%$%g377937377987%_)))
              (_%__kont387745387746%_ (lambda () _%rhs377932%_)))
          (if (let () (##fast-call gx#stx-pair? _%__stx387741387742%_))
              (let ((_%$%e377938377963%_
                     (let () (##fast-call gx#stx-e _%__stx387741387742%_))))
                (let ((_%$%tl377940377968%_ (##cdr _%$%e377938377963%_))
                      (_%$%hd377939377966%_ (##car _%$%e377938377963%_)))
                  (if (let ()
                        (##fast-call gx#identifier? _%$%hd377939377966%_))
                      (if (let ()
                            (##fast-call
                             gx#stx-eq?
                             '%#let-values
                             _%$%hd377939377966%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl377940377968%_))
                              (let ((_%$%e377941377971%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl377940377968%_))))
                                (let ((_%$%tl377943377976%_
                                       (##cdr _%$%e377941377971%_))
                                      (_%$%hd377942377974%_
                                       (##car _%$%e377941377971%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%hd377942377974%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl377943377976%_))
                                          (let ((_%$%e377944377979%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl377943377976%_))))
                                            (let ((_%$%tl377946377984%_
                                                   (##cdr _%$%e377944377979%_))
                                                  (_%$%hd377945377982%_
                                                   (##car _%$%e377944377979%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl377946377984%_))
                                                  (_%__kont387743387744%_
                                                   _%$%hd377945377982%_)
                                                  (_%__kont387745387746%_))))
                                          (_%__kont387745387746%_))
                                      (_%__kont387745387746%_))))
                              (_%__kont387745387746%_))
                          (_%__kont387745387746%_))
                      (_%__kont387745387746%_))))
              (_%__kont387745387746%_))))))
  (define gxc#::result-ascription::t
    (let ((__tmp388576 (list gxc#::false::t))
          (__tmp388575 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::result-ascription::t
       '::result-ascription
       __tmp388576
       '(context)
       __tmp388575
       '#f)))
  (define gxc#::result-ascription?
    (let () (##fast-call __make-class-predicate gxc#::result-ascription::t)))
  (define gxc#make-::result-ascription
    (lambda _%$args377929%_
      (##apply make-instance gxc#::result-ascription::t _%$args377929%_)))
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
    (let ((__tmp388577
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
      (##fast-call make-atomic-promise __tmp388577)))
  (define gxc#apply-result-ascription__%
    (lambda (_%@@keywords377901%_ _%$%context377898377902%_ _%stx377903%_)
      (let ((_%context377906%_
             (if (eq? _%$%context377898377902%_ absent-value)
                 (let ()
                   (declare (not safe))
                   (error '"Missing required keyword argument" 'context:))
                 _%$%context377898377902%_)))
        (force gxc#::result-ascription-bind-methods!)
        (let* ((_%self377908%_
                (let ((__obj388315
                       (##structure gxc#::result-ascription::t '#f)))
                  (##unchecked-structure-set!
                   __obj388315
                   _%context377906%_
                   '1
                   '#f
                   '#f)
                  __obj388315))
               (__tmp388578
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self377908%_
                     _%stx377903%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp388578
           gxc#current-compile-method
           _%self377908%_)))))
  (define gxc#apply-result-ascription__@
    (letrec ((_g388580_
              (lambda (_g388581_
                       #!optional
                       (_g388583_ '#!missing-argument)
                       #!rest
                       _g388582_)
                (if (##vector? _g388581_)
                    (let _g388584_ ((_g388586_ _g388583_) (_g388587_ #f))
                      (cond ((##not (##pair? _g388586_))
                             (##apply gxc#apply-result-ascription__%
                                      #f
                                      absent-value
                                      _g388583_))
                            ((##keyword? (##car _g388586_))
                             (let _g388585_ ((_g388586_ _g388586_)
                                             (_g388579_ absent-value))
                               (if (##pair? _g388586_)
                                   (let ((_g388588_ (##car _g388586_))
                                         (_g388589_ (##cdr _g388586_)))
                                     (cond ((##not (##pair? _g388589_))
                                            (##apply keyword-dispatch
                                                     _g388581_
                                                     _g388580_
                                                     _g388583_))
                                           ((and (##eq? _g388588_ 'context:)
                                                 (##eq? _g388579_
                                                        absent-value))
                                            (_g388585_
                                             (##cdr _g388589_)
                                             (##car _g388589_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g388581_
                                                     _g388580_
                                                     _g388583_))))
                                   (if _g388587_
                                       (begin
                                         (##set-cdr! _g388587_ '())
                                         (##apply gxc#apply-result-ascription__%
                                                  #f
                                                  _g388579_
                                                  _g388583_))
                                       (gxc#apply-result-ascription__%
                                        #f
                                        _g388579_)))))
                            ((or (##eq? (##car _g388586_) '#!key)
                                 (##eq? (##car _g388586_) '#!rest))
                             (##apply keyword-dispatch
                                      _g388581_
                                      _g388580_
                                      _g388583_))
                            (else (_g388584_ (##cdr _g388586_) _g388586_))))
                    (##apply gxc#apply-result-ascription__%
                             _g388581_
                             (symbolic-table-ref
                              _g388581_
                              'context:
                              absent-value)
                             (if (##eq? _g388583_ '#!missing-argument)
                                 _g388582_
                                 (##cons _g388583_ _g388582_)))))))
      _g388580_))
  (define gxc#apply-result-ascription
    (lambda _%$%args377899377925%_
      (gxc#apply-result-ascription__@ '#(context:) _%$%args377899377925%_)))
  (define gxc#result-lambda-type
    (lambda (_%context377830%_ _%proc377831%_ _%body377832%_)
      (let ((_%$%_377833377835%_
             (##structure-instance-of? _%proc377831%_ 'gxc#!lambda::t)))
        (if _%$%_377833377835%_
            (let* ((_%_377839%_ _%$%_377833377835%_)
                   (_%$%sig377841377843%_
                    (##structure-ref _%proc377831%_ '2 gxc#!procedure::t '#f)))
              (if _%$%sig377841377843%_
                  (let* ((_%sig377846%_ _%$%sig377841377843%_)
                         (_%$%_377848377850%_
                          (not (##unchecked-structure-ref
                                _%sig377846%_
                                '6
                                '#f
                                '#f))))
                    (if _%$%_377848377850%_
                        (let* ((_%_377852%_ _%$%_377848377850%_)
                               (_%$%inferred377853377879%_
                                (let* ((_%where377855%_ _%body377832%_)
                                       (_%signature377858%_ _%sig377846%_)
                                       (_%signature377870%_
                                        _%signature377858%_))
                                  (##fast-call
                                   gxc#__optimizer-signature-return-type
                                   _%where377855%_
                                   _%signature377870%_))))
                          (if _%$%inferred377853377879%_
                              (let* ((_%inferred377881%_
                                      _%$%inferred377853377879%_)
                                     (_%shape377884%_
                                      (gxc#apply-result-ascription__%
                                       '#f
                                       _%context377830%_
                                       _%body377832%_))
                                     (_%type377886%_
                                      (if (let ()
                                            (##fast-call
                                             gxc#structural-type?
                                             _%shape377884%_))
                                          _%shape377884%_
                                          (let ()
                                            (##fast-call
                                             gxc#without-structure
                                             _%inferred377881%_))))
                                     (_%local377888%_
                                      (let ()
                                        (##fast-call
                                         __struct-copy
                                         _%sig377846%_))))
                                (##unchecked-structure-set!
                                 _%local377888%_
                                 (if _%type377886%_
                                     (let ()
                                       (##fast-call
                                        gxc#optimizer-result-type-expression
                                        _%type377886%_))
                                     '#f)
                                 '1
                                 '#f
                                 '#f)
                                (##unchecked-structure-set!
                                 _%local377888%_
                                 (let ()
                                   (##fast-call
                                    gxc#structural-type?
                                    _%shape377884%_))
                                 '6
                                 '#f
                                 '#f)
                                (let ((__obj388316
                                       (##structure
                                        gxc#!lambda::t
                                        '#f
                                        '#f
                                        '#f
                                        '#f
                                        '#f
                                        '#f)))
                                  (let ((__tmp388590
                                         (##structure-ref
                                          _%proc377831%_
                                          '3
                                          gxc#!lambda::t
                                          '#f)))
                                    (##fast-call
                                     gxc#!lambda:::init!__%
                                     '#f
                                     _%local377888%_
                                     __obj388316
                                     __tmp388590
                                     '#f))
                                  __obj388316))
                              '#f))
                        '#f))
                  '#f))
            '#f))))
  (define gxc#__result-ascription-let%
    (lambda (_%self377429%_ _%stx377430%_)
      (let* ((_%self377439%_ _%self377429%_)
             (_%__stx387775387776%_ _%stx377430%_)
             (_%$%g377453377516%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx387775387776%_)))))
        (let ((_%__kont387777387778%_
               (lambda (_%$%g377455377782%_
                        _%$%g377456377783%_
                        _%$%g377457377784%_)
                 (let ((_%path377813%_
                        (let ()
                          (declare (not safe))
                          (gxc#current-compile-path-type))))
                   (let ((_%$%name377814377816%_
                          (let ()
                            (##fast-call
                             gxc#proof-reference
                             _%$%g377457377784%_))))
                     (if _%$%name377814377816%_
                         (let* ((_%name377818%_ _%$%name377814377816%_)
                                (_%$%type377819377821%_
                                 (gxc#result-lambda-type
                                  (##unchecked-structure-ref
                                   _%self377439%_
                                   '1
                                   '#f
                                   '#f)
                                  (let ()
                                    (##fast-call
                                     gxc#optimizer-lookup-type
                                     _%name377818%_))
                                  _%$%g377456377783%_)))
                           (if _%$%type377819377821%_
                               (let ((_%type377823%_ _%$%type377819377821%_))
                                 (set! _%path377813%_
                                       (cons (cons _%name377818%_
                                                   _%type377823%_)
                                             _%path377813%_)))
                               '#f))
                         '#f))
                   (let ((__tmp388591
                          (lambda ()
                            (let ()
                              (##fast-call
                               gxc#compile-e__1
                               _%self377439%_
                               _%$%g377455377782%_)))))
                     (##fast-call
                      call-with-parameters__1
                      __tmp388591
                      gxc#current-compile-path-type
                      _%path377813%_)))))
              (_%__kont387779387780%_
               (lambda (_%$%g377488377584%_
                        _%$%g377489377585%_
                        _%$%g377490377586%_)
                 (let ((_%$e377634%_
                        (gxc#path-operand-type
                         (##unchecked-structure-ref _%self377439%_ '1 '#f '#f)
                         (gxc#result-expression _%$%g377488377584%_)
                         (let* ((_%self377611%_
                                 (##unchecked-structure-ref
                                  _%self377439%_
                                  '1
                                  '#f
                                  '#f))
                                (_%id377614%_ _%$%g377490377586%_)
                                (_%rhs377617%_ _%$%g377489377585%_)
                                (_%facts377620%_ '())
                                (_%self377624%_ _%self377611%_))
                           (gxc#__bind-rhs
                            _%self377624%_
                            _%id377614%_
                            _%rhs377617%_
                            _%facts377620%_)))))
                   (if _%$e377634%_
                       _%$e377634%_
                       (let ((_%$%name377636377638%_
                              (let ()
                                (##fast-call
                                 gxc#proof-reference
                                 _%$%g377490377586%_))))
                         (if _%$%name377636377638%_
                             (let* ((_%name377640%_ _%$%name377636377638%_)
                                    (_%$%_377641377643%_
                                     (eq? _%name377640%_
                                          (let ()
                                            (##fast-call
                                             gxc#proof-result-reference
                                             _%$%g377488377584%_)))))
                               (if _%$%_377641377643%_
                                   (let* ((_%_377645%_ _%$%_377641377643%_)
                                          (_%$%type377646377648%_
                                           (let ()
                                             (##fast-call
                                              gxc#compile-e__1
                                              _%self377439%_
                                              _%$%g377489377585%_))))
                                     (if _%$%type377646377648%_
                                         (let* ((_%type377650%_
                                                 _%$%type377646377648%_)
                                                (_%$%_377651377653%_
                                                 (let ()
                                                   (##fast-call
                                                    gxc#structural-type?
                                                    _%type377650%_))))
                                           (if _%$%_377651377653%_
                                               (let* ((_%_377655%_
                                                       _%$%_377651377653%_)
                                                      (_%$%proof377656377658%_
                                                       (##structure
                                                        gxc#inference-proof::t
                                                        (cons 'product-shape
                                                              (cons _%name377640%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%type377650%_ '())))
                _%$%g377489377585%_
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if _%$%proof377656377658%_
                                                     (let* ((_%proof377670%_
                                                             _%$%proof377656377658%_)
                                                            (_%$%out377672377692%_
                                                             (let* ((_%expr377674%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g377488377584%_)
                            (_%facts377677%_ (cons _%proof377670%_ '()))
                            (_%context377680%_
                             (##unchecked-structure-ref
                              _%self377439%_
                              '1
                              '#f
                              '#f))
                            (_%context377684%_ _%context377680%_))
                       (gxc#__transfer-proofs
                        _%expr377674%_
                        _%facts377677%_
                        _%context377684%_))))
               (if _%$%out377672377692%_
                   (let ((_%out377694%_ _%$%out377672377692%_))
                     (if (memq _%proof377670%_ _%out377694%_)
                         _%type377650%_
                         '#f))
                   '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '#f))
                                               '#f))
                                         '#f))
                                   '#f))
                             '#f))))))
              (_%__kont387781387782%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#apply-body-last-let-values%
                    _%self377439%_
                    _%stx377430%_)))))
          (let* ((_%__match387906387907%_
                  (lambda (_%$%e377491377528%_
                           _%$%hd377492377531%_
                           _%$%tl377493377533%_
                           _%$%e377494377536%_
                           _%$%hd377495377539%_
                           _%$%tl377496377541%_
                           _%$%e377497377544%_
                           _%$%hd377498377547%_
                           _%$%tl377499377549%_
                           _%$%e377500377552%_
                           _%$%hd377501377555%_
                           _%$%tl377502377557%_
                           _%$%e377503377560%_
                           _%$%hd377504377563%_
                           _%$%tl377505377565%_
                           _%$%e377506377568%_
                           _%$%hd377507377571%_
                           _%$%tl377508377573%_
                           _%$%e377509377576%_
                           _%$%hd377510377579%_
                           _%$%tl377511377581%_)
                    (let ((_%$%g377488377584%_ _%$%hd377510377579%_)
                          (_%$%g377489377585%_ _%$%hd377507377571%_)
                          (_%$%g377490377586%_ _%$%hd377504377563%_))
                      (if (let ()
                            (##fast-call gx#identifier? _%$%g377490377586%_))
                          (_%__kont387779387780%_
                           _%$%g377488377584%_
                           _%$%g377489377585%_
                           _%$%g377490377586%_)
                          (_%__kont387781387782%_)))))
                 (_%__match387894387895%_
                  (lambda (_%$%e377491377528%_
                           _%$%hd377492377531%_
                           _%$%tl377493377533%_
                           _%$%e377494377536%_
                           _%$%hd377495377539%_
                           _%$%tl377496377541%_
                           _%$%e377497377544%_
                           _%$%hd377498377547%_
                           _%$%tl377499377549%_
                           _%$%e377500377552%_
                           _%$%hd377501377555%_
                           _%$%tl377502377557%_
                           _%$%e377503377560%_
                           _%$%hd377504377563%_
                           _%$%tl377505377565%_
                           _%$%e377506377568%_
                           _%$%hd377507377571%_
                           _%$%tl377508377573%_)
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl377508377573%_))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl377499377549%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl377496377541%_))
                                (let ((_%$%e377509377576%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl377496377541%_))))
                                  (let ((_%$%tl377511377581%_
                                         (##cdr _%$%e377509377576%_))
                                        (_%$%hd377510377579%_
                                         (##car _%$%e377509377576%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl377511377581%_))
                                        (_%__match387906387907%_
                                         _%$%e377491377528%_
                                         _%$%hd377492377531%_
                                         _%$%tl377493377533%_
                                         _%$%e377494377536%_
                                         _%$%hd377495377539%_
                                         _%$%tl377496377541%_
                                         _%$%e377497377544%_
                                         _%$%hd377498377547%_
                                         _%$%tl377499377549%_
                                         _%$%e377500377552%_
                                         _%$%hd377501377555%_
                                         _%$%tl377502377557%_
                                         _%$%e377503377560%_
                                         _%$%hd377504377563%_
                                         _%$%tl377505377565%_
                                         _%$%e377506377568%_
                                         _%$%hd377507377571%_
                                         _%$%tl377508377573%_
                                         _%$%e377509377576%_
                                         _%$%hd377510377579%_
                                         _%$%tl377511377581%_)
                                        (_%__kont387781387782%_))))
                                (_%__kont387781387782%_))
                            (_%__kont387781387782%_))
                        (_%__kont387781387782%_))))
                 (_%__match387856387857%_
                  (lambda (_%$%e377458377702%_
                           _%$%hd377459377705%_
                           _%$%tl377460377707%_
                           _%$%e377461377710%_
                           _%$%hd377462377713%_
                           _%$%tl377463377715%_
                           _%$%e377464377718%_
                           _%$%hd377465377721%_
                           _%$%tl377466377723%_
                           _%$%e377467377726%_
                           _%$%hd377468377729%_
                           _%$%tl377469377731%_
                           _%$%e377470377734%_
                           _%$%hd377471377737%_
                           _%$%tl377472377739%_
                           _%$%e377473377742%_
                           _%$%hd377474377745%_
                           _%$%tl377475377747%_
                           _%$%e377476377750%_
                           _%$%hd377477377753%_
                           _%$%tl377478377755%_
                           _%$%e377479377758%_
                           _%$%hd377480377761%_
                           _%$%tl377481377763%_
                           _%$%e377482377766%_
                           _%$%hd377483377769%_
                           _%$%tl377484377771%_
                           _%$%e377485377774%_
                           _%$%hd377486377777%_
                           _%$%tl377487377779%_)
                    (let ((_%$%g377455377782%_ _%$%hd377486377777%_)
                          (_%$%g377456377783%_ _%$%hd377483377769%_)
                          (_%$%g377457377784%_ _%$%hd377471377737%_))
                      (if (let ()
                            (##fast-call gx#identifier? _%$%g377457377784%_))
                          (_%__kont387777387778%_
                           _%$%g377455377782%_
                           _%$%g377456377783%_
                           _%$%g377457377784%_)
                          (_%__match387906387907%_
                           _%$%e377458377702%_
                           _%$%hd377459377705%_
                           _%$%tl377460377707%_
                           _%$%e377461377710%_
                           _%$%hd377462377713%_
                           _%$%tl377463377715%_
                           _%$%e377464377718%_
                           _%$%hd377465377721%_
                           _%$%tl377466377723%_
                           _%$%e377467377726%_
                           _%$%hd377468377729%_
                           _%$%tl377469377731%_
                           _%$%e377470377734%_
                           _%$%hd377471377737%_
                           _%$%tl377472377739%_
                           _%$%e377473377742%_
                           _%$%hd377474377745%_
                           _%$%tl377475377747%_
                           _%$%e377485377774%_
                           _%$%hd377486377777%_
                           _%$%tl377487377779%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx387775387776%_))
                (let ((_%$%e377458377702%_
                       (let () (##fast-call gx#stx-e _%__stx387775387776%_))))
                  (let ((_%$%tl377460377707%_ (##cdr _%$%e377458377702%_))
                        (_%$%hd377459377705%_ (##car _%$%e377458377702%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl377460377707%_))
                        (let ((_%$%e377461377710%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl377460377707%_))))
                          (let ((_%$%tl377463377715%_
                                 (##cdr _%$%e377461377710%_))
                                (_%$%hd377462377713%_
                                 (##car _%$%e377461377710%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd377462377713%_))
                                (let ((_%$%e377464377718%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd377462377713%_))))
                                  (let ((_%$%tl377466377723%_
                                         (##cdr _%$%e377464377718%_))
                                        (_%$%hd377465377721%_
                                         (##car _%$%e377464377718%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd377465377721%_))
                                        (let ((_%$%e377467377726%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd377465377721%_))))
                                          (let ((_%$%tl377469377731%_
                                                 (##cdr _%$%e377467377726%_))
                                                (_%$%hd377468377729%_
                                                 (##car _%$%e377467377726%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd377468377729%_))
                                                (let ((_%$%e377470377734%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd377468377729%_))))
                                                  (let ((_%$%tl377472377739%_
                                                         (##cdr _%$%e377470377734%_))
                                                        (_%$%hd377471377737%_
                                                         (##car _%$%e377470377734%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl377472377739%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl377469377731%_))
                                                            (let ((_%$%e377473377742%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl377469377731%_))))
                      (let ((_%$%tl377475377747%_ (##cdr _%$%e377473377742%_))
                            (_%$%hd377474377745%_ (##car _%$%e377473377742%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd377474377745%_))
                            (let ((_%$%e377476377750%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd377474377745%_))))
                              (let ((_%$%tl377478377755%_
                                     (##cdr _%$%e377476377750%_))
                                    (_%$%hd377477377753%_
                                     (##car _%$%e377476377750%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd377477377753%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#lambda
                                           _%$%hd377477377753%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl377478377755%_))
                                            (let ((_%$%e377479377758%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl377478377755%_))))
                                              (let ((_%$%tl377481377763%_
                                                     (##cdr _%$%e377479377758%_))
                                                    (_%$%hd377480377761%_
                                                     (##car _%$%e377479377758%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl377481377763%_))
                                                    (let ((_%$%e377482377766%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl377481377763%_))))
                                                      (let ((_%$%tl377484377771%_
                                                             (##cdr _%$%e377482377766%_))
                                                            (_%$%hd377483377769%_
                                                             (##car _%$%e377482377766%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl377484377771%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-null? _%$%tl377475377747%_))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl377466377723%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl377463377715%_))
                                (let ((_%$%e377485377774%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl377463377715%_))))
                                  (let ((_%$%tl377487377779%_
                                         (##cdr _%$%e377485377774%_))
                                        (_%$%hd377486377777%_
                                         (##car _%$%e377485377774%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl377487377779%_))
                                        (_%__match387856387857%_
                                         _%$%e377458377702%_
                                         _%$%hd377459377705%_
                                         _%$%tl377460377707%_
                                         _%$%e377461377710%_
                                         _%$%hd377462377713%_
                                         _%$%tl377463377715%_
                                         _%$%e377464377718%_
                                         _%$%hd377465377721%_
                                         _%$%tl377466377723%_
                                         _%$%e377467377726%_
                                         _%$%hd377468377729%_
                                         _%$%tl377469377731%_
                                         _%$%e377470377734%_
                                         _%$%hd377471377737%_
                                         _%$%tl377472377739%_
                                         _%$%e377473377742%_
                                         _%$%hd377474377745%_
                                         _%$%tl377475377747%_
                                         _%$%e377476377750%_
                                         _%$%hd377477377753%_
                                         _%$%tl377478377755%_
                                         _%$%e377479377758%_
                                         _%$%hd377480377761%_
                                         _%$%tl377481377763%_
                                         _%$%e377482377766%_
                                         _%$%hd377483377769%_
                                         _%$%tl377484377771%_
                                         _%$%e377485377774%_
                                         _%$%hd377486377777%_
                                         _%$%tl377487377779%_)
                                        (_%__kont387781387782%_))))
                                (_%__kont387781387782%_))
                            (_%__kont387781387782%_))
                        (_%__kont387781387782%_))
                    (_%__match387894387895%_
                     _%$%e377458377702%_
                     _%$%hd377459377705%_
                     _%$%tl377460377707%_
                     _%$%e377461377710%_
                     _%$%hd377462377713%_
                     _%$%tl377463377715%_
                     _%$%e377464377718%_
                     _%$%hd377465377721%_
                     _%$%tl377466377723%_
                     _%$%e377467377726%_
                     _%$%hd377468377729%_
                     _%$%tl377469377731%_
                     _%$%e377470377734%_
                     _%$%hd377471377737%_
                     _%$%tl377472377739%_
                     _%$%e377473377742%_
                     _%$%hd377474377745%_
                     _%$%tl377475377747%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match387894387895%_
                                                     _%$%e377458377702%_
                                                     _%$%hd377459377705%_
                                                     _%$%tl377460377707%_
                                                     _%$%e377461377710%_
                                                     _%$%hd377462377713%_
                                                     _%$%tl377463377715%_
                                                     _%$%e377464377718%_
                                                     _%$%hd377465377721%_
                                                     _%$%tl377466377723%_
                                                     _%$%e377467377726%_
                                                     _%$%hd377468377729%_
                                                     _%$%tl377469377731%_
                                                     _%$%e377470377734%_
                                                     _%$%hd377471377737%_
                                                     _%$%tl377472377739%_
                                                     _%$%e377473377742%_
                                                     _%$%hd377474377745%_
                                                     _%$%tl377475377747%_))))
                                            (_%__match387894387895%_
                                             _%$%e377458377702%_
                                             _%$%hd377459377705%_
                                             _%$%tl377460377707%_
                                             _%$%e377461377710%_
                                             _%$%hd377462377713%_
                                             _%$%tl377463377715%_
                                             _%$%e377464377718%_
                                             _%$%hd377465377721%_
                                             _%$%tl377466377723%_
                                             _%$%e377467377726%_
                                             _%$%hd377468377729%_
                                             _%$%tl377469377731%_
                                             _%$%e377470377734%_
                                             _%$%hd377471377737%_
                                             _%$%tl377472377739%_
                                             _%$%e377473377742%_
                                             _%$%hd377474377745%_
                                             _%$%tl377475377747%_))
                                        (_%__match387894387895%_
                                         _%$%e377458377702%_
                                         _%$%hd377459377705%_
                                         _%$%tl377460377707%_
                                         _%$%e377461377710%_
                                         _%$%hd377462377713%_
                                         _%$%tl377463377715%_
                                         _%$%e377464377718%_
                                         _%$%hd377465377721%_
                                         _%$%tl377466377723%_
                                         _%$%e377467377726%_
                                         _%$%hd377468377729%_
                                         _%$%tl377469377731%_
                                         _%$%e377470377734%_
                                         _%$%hd377471377737%_
                                         _%$%tl377472377739%_
                                         _%$%e377473377742%_
                                         _%$%hd377474377745%_
                                         _%$%tl377475377747%_))
                                    (_%__match387894387895%_
                                     _%$%e377458377702%_
                                     _%$%hd377459377705%_
                                     _%$%tl377460377707%_
                                     _%$%e377461377710%_
                                     _%$%hd377462377713%_
                                     _%$%tl377463377715%_
                                     _%$%e377464377718%_
                                     _%$%hd377465377721%_
                                     _%$%tl377466377723%_
                                     _%$%e377467377726%_
                                     _%$%hd377468377729%_
                                     _%$%tl377469377731%_
                                     _%$%e377470377734%_
                                     _%$%hd377471377737%_
                                     _%$%tl377472377739%_
                                     _%$%e377473377742%_
                                     _%$%hd377474377745%_
                                     _%$%tl377475377747%_))))
                            (_%__match387894387895%_
                             _%$%e377458377702%_
                             _%$%hd377459377705%_
                             _%$%tl377460377707%_
                             _%$%e377461377710%_
                             _%$%hd377462377713%_
                             _%$%tl377463377715%_
                             _%$%e377464377718%_
                             _%$%hd377465377721%_
                             _%$%tl377466377723%_
                             _%$%e377467377726%_
                             _%$%hd377468377729%_
                             _%$%tl377469377731%_
                             _%$%e377470377734%_
                             _%$%hd377471377737%_
                             _%$%tl377472377739%_
                             _%$%e377473377742%_
                             _%$%hd377474377745%_
                             _%$%tl377475377747%_))))
                    (_%__kont387781387782%_))
                (_%__kont387781387782%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont387781387782%_))))
                                        (_%__kont387781387782%_))))
                                (_%__kont387781387782%_))))
                        (_%__kont387781387782%_))))
                (_%__kont387781387782%_)))))))
  (define gxc#result-ascription-let%
    (lambda (_%self377407%_ _%stx377408%_)
      (let ((_%self377417%_ _%self377407%_))
        (gxc#__result-ascription-let% _%self377417%_ _%stx377408%_))))
  (define gxc#__result-ascription-if%
    (lambda (_%self377366%_ _%stx377367%_)
      (let* ((_%self377376%_ _%self377366%_)
             (_%self377388%_
              (##unchecked-structure-ref _%self377376%_ '1 '#f '#f))
             (_%stx377391%_ _%stx377367%_)
             (_%facts377394%_ '())
             (_%self377398%_ _%self377388%_))
        (gxc#__conditional-operand-type
         _%self377398%_
         _%stx377391%_
         _%facts377394%_))))
  (define gxc#result-ascription-if%
    (lambda (_%self377344%_ _%stx377345%_)
      (let ((_%self377354%_ _%self377344%_))
        (gxc#__result-ascription-if% _%self377354%_ _%stx377345%_))))
  (define gxc#optional-spine
    (lambda (_%stx377321%_ _%longer377322%_ _%shorter377323%_)
      (let ((_%$%_377324377326%_
             (##structure-instance-of? _%longer377322%_ 'gxc#!application::t)))
        (if _%$%_377324377326%_
            (let* ((_%_377330%_ _%$%_377324377326%_)
                   (_%$%rule377332377334%_
                    (let ((__tmp388592
                           (##structure-ref
                            _%longer377322%_
                            '2
                            gxc#!application::t
                            '#f)))
                      (##fast-call
                       gxc#structural-rule
                       __tmp388592
                       'spine-extension))))
              (if _%$%rule377332377334%_
                  (let* ((_%rule377336%_ _%$%rule377332377334%_)
                         (_%$%_377337377339%_
                          (eq? (cadr (##structure-ref
                                      _%longer377322%_
                                      '4
                                      gxc#!application::t
                                      '#f))
                               _%shorter377323%_)))
                    (if _%$%_377337377339%_
                        (let* ((_%_377341%_ _%$%_377337377339%_)
                               (__tmp388593 (car _%rule377336%_)))
                          (##fast-call
                           gxc#structural-view
                           _%stx377321%_
                           _%longer377322%_
                           __tmp388593))
                        '#f))
                  '#f))
            '#f))))
  (define gxc#__conditional-operand-type
    (lambda (_%self377183%_ _%stx377184%_ _%facts377185%_)
      (let* ((_%self377194%_ _%self377183%_)
             (_%$%g377206377227%_
              (lambda (_%$%g377207377224%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g377207377224%_))))
             (_%$%g377205377318%_
              (lambda (_%$%g377207377230%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g377207377230%_))
                    (let ((_%$%e377211377232%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g377207377230%_))))
                      (let ((_%$%hd377212377235%_ (##car _%$%e377211377232%_))
                            (_%$%tl377213377237%_ (##cdr _%$%e377211377232%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl377213377237%_))
                            (let ((_%$%e377214377240%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl377213377237%_))))
                              (let ((_%$%hd377215377243%_
                                     (##car _%$%e377214377240%_))
                                    (_%$%tl377216377245%_
                                     (##cdr _%$%e377214377240%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl377216377245%_))
                                    (let ((_%$%e377217377248%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl377216377245%_))))
                                      (let ((_%$%hd377218377251%_
                                             (##car _%$%e377217377248%_))
                                            (_%$%tl377219377253%_
                                             (##cdr _%$%e377217377248%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl377219377253%_))
                                            (let ((_%$%e377220377256%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl377219377253%_))))
                                              (let ((_%$%hd377221377259%_
                                                     (##car _%$%e377220377256%_))
                                                    (_%$%tl377222377261%_
                                                     (##cdr _%$%e377220377256%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl377222377261%_))
                                                    (let ((_g388594_
                                                           (let ((_%val377284%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ((__tmp388595
                                 (let ()
                                   (##fast-call
                                    unchecked-slot-ref
                                    _%self377194%_
                                    'split))))
                            (declare (not safe))
                            (__tmp388595
                             _%$%hd377215377243%_
                             _%facts377185%_))))
                     (if (and (##fx= (if (##values? _%val377284%_)
                                         (##values-length _%val377284%_)
                                         '1)
                                     '2)
                              (let ((_%val377289%_
                                     (let ()
                                       (##fast-call
                                        values-ref
                                        _%val377284%_
                                        '0))))
                                (or (not _%val377289%_)
                                    (let ()
                                      (##fast-call
                                       list-of?__1
                                       gxc#inference-proof?
                                       _%val377289%_))))
                              (let ((_%val377296%_
                                     (let ()
                                       (##fast-call
                                        values-ref
                                        _%val377284%_
                                        '1))))
                                (or (not _%val377296%_)
                                    (let ()
                                      (##fast-call
                                       list-of?__1
                                       gxc#inference-proof?
                                       _%val377296%_)))))
                         _%val377284%_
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
                              _%val377284%_))
                           '#!void)))))
              (begin
                #!void
                (let ((_%then377303%_ (##values-ref _g388594_ 0))
                      (_%else377304%_ (##values-ref _g388594_ 1)))
                  (let ((_%a377306%_
                         (if _%then377303%_
                             (gxc#path-operand-type
                              _%self377194%_
                              _%$%hd377218377251%_
                              _%then377303%_)
                             (let ((__obj388317
                                    (##structure gxc#!abort::t '#f)))
                               (let ()
                                 (##fast-call gxc#!abort:::init! __obj388317))
                               __obj388317)))
                        (_%b377307%_
                         (if _%else377304%_
                             (gxc#path-operand-type
                              _%self377194%_
                              _%$%hd377221377259%_
                              _%else377304%_)
                             (let ((__obj388318
                                    (##structure gxc#!abort::t '#f)))
                               (let ()
                                 (##fast-call gxc#!abort:::init! __obj388318))
                               __obj388318))))
                    (if _%a377306%_
                        (if _%b377307%_
                            (if (or (let ()
                                      (##fast-call
                                       gxc#structural-type?
                                       _%a377306%_))
                                    (let ()
                                      (##fast-call
                                       gxc#structural-type?
                                       _%b377307%_)))
                                (let ((_%$e377312%_
                                       (gxc#optional-spine
                                        _%stx377184%_
                                        _%a377306%_
                                        _%b377307%_)))
                                  (if _%$e377312%_
                                      _%$e377312%_
                                      (let ((_%$e377315%_
                                             (gxc#optional-spine
                                              _%stx377184%_
                                              _%b377307%_
                                              _%a377306%_)))
                                        (if _%$e377315%_
                                            _%$e377315%_
                                            (let ((__tmp388596
                                                   (cons _%a377306%_
                                                         (cons _%b377307%_
                                                               '()))))
                                              (##fast-call
                                               gxc#union-type
                                               __tmp388596))))))
                                (let ()
                                  (##fast-call
                                   gxc#greatest-common-type
                                   _%stx377184%_
                                   _%a377306%_
                                   _%b377307%_)))
                            '#f)
                        '#f)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g377206377227%_
                                                       _%$%g377207377230%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g377206377227%_
                                               _%$%g377207377230%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g377206377227%_
                                       _%$%g377207377230%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g377206377227%_ _%$%g377207377230%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g377206377227%_ _%$%g377207377230%_))))))
        (declare (not safe))
        (_%$%g377205377318%_ _%stx377184%_))))
  (define gxc#conditional-operand-type
    (lambda (_%self377160%_ _%stx377161%_ _%facts377162%_)
      (let ((_%self377171%_ _%self377160%_))
        (gxc#__conditional-operand-type
         _%self377171%_
         _%stx377161%_
         _%facts377162%_))))
  (define gxc#result-operand-type
    (lambda (_%context377080%_ _%expr377081%_)
      (let* ((_%type377083%_
              (let ()
                (##fast-call gxc#apply-basic-expression-type _%expr377081%_)))
             (_%__stx387909387910%_ _%expr377081%_)
             (_%$%g377086377102%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx387909387910%_)))))
        (let ((_%__kont387911387912%_
               (lambda (_%$%g377088377138%_)
                 (let ((_%$e377154%_
                        (gxc#result-lambda-type
                         _%context377080%_
                         (let ()
                           (##fast-call
                            gxc#procedure-operand-type
                            _%expr377081%_
                            _%type377083%_))
                         _%$%g377088377138%_)))
                   (if _%$e377154%_ _%$e377154%_ _%type377083%_))))
              (_%__kont387913387914%_ (lambda () _%type377083%_)))
          (if (let () (##fast-call gx#stx-pair? _%__stx387909387910%_))
              (let ((_%$%e377089377114%_
                     (let () (##fast-call gx#stx-e _%__stx387909387910%_))))
                (let ((_%$%tl377091377119%_ (##cdr _%$%e377089377114%_))
                      (_%$%hd377090377117%_ (##car _%$%e377089377114%_)))
                  (if (let ()
                        (##fast-call gx#identifier? _%$%hd377090377117%_))
                      (if (let ()
                            (##fast-call
                             gx#stx-eq?
                             '%#lambda
                             _%$%hd377090377117%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl377091377119%_))
                              (let ((_%$%e377092377122%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl377091377119%_))))
                                (let ((_%$%tl377094377127%_
                                       (##cdr _%$%e377092377122%_))
                                      (_%$%hd377093377125%_
                                       (##car _%$%e377092377122%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl377094377127%_))
                                      (let ((_%$%e377095377130%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl377094377127%_))))
                                        (let ((_%$%tl377097377135%_
                                               (##cdr _%$%e377095377130%_))
                                              (_%$%hd377096377133%_
                                               (##car _%$%e377095377130%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl377097377135%_))
                                              (_%__kont387911387912%_
                                               _%$%hd377096377133%_)
                                              (_%__kont387913387914%_))))
                                      (_%__kont387913387914%_))))
                              (_%__kont387913387914%_))
                          (_%__kont387913387914%_))
                      (_%__kont387913387914%_))))
              (_%__kont387913387914%_))))))
  (define gxc#__result-ascription-call%
    (lambda (_%self376957%_ _%stx376958%_)
      (let* ((_%self376967%_ _%self376957%_)
             (_%__stx387941387942%_ _%stx376958%_)
             (_%$%g376980377000%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx387941387942%_)))))
        (let ((_%__kont387943387944%_
               (lambda (_%$%g376982377044%_ _%$%g376983377045%_)
                 (let ((_%$e377067%_
                        (let ((__tmp388597
                               (lambda (_%$%g377062377064%_)
                                 (gxc#result-operand-type
                                  (##unchecked-structure-ref
                                   _%self376967%_
                                   '1
                                   '#f
                                   '#f)
                                  _%$%g377062377064%_))))
                          (##fast-call
                           gxc#declared-call-result__%
                           _%$%g376983377045%_
                           _%$%g376982377044%_
                           __tmp388597))))
                   (if _%$e377067%_
                       _%$e377067%_
                       (let ((_%$e377074%_
                              (if (let ()
                                    (##fast-call
                                     gxc#mutable-binding?
                                     _%$%g376983377045%_))
                                  '#f
                                  (let ((__tmp388598
                                         (lambda (_%$%g377069377071%_)
                                           (gxc#path-operand-type
                                            (##unchecked-structure-ref
                                             _%self376967%_
                                             '1
                                             '#f
                                             '#f)
                                            _%$%g377069377071%_
                                            '()))))
                                    (##fast-call
                                     gxc#apply-call-result-rule__%
                                     _%stx376958%_
                                     _%$%g376983377045%_
                                     _%$%g376982377044%_
                                     __tmp388598)))))
                         (if _%$e377074%_
                             _%$e377074%_
                             (let ()
                               (##fast-call
                                gxc#fresh-operand-type
                                _%$%g376983377045%_
                                _%$%g376982377044%_
                                gxc#soft-operand-type))))))))
              (_%__kont387945387946%_ (lambda () '#f)))
          (if (let () (##fast-call gx#stx-pair? _%__stx387941387942%_))
              (let ((_%$%e376984377012%_
                     (let () (##fast-call gx#stx-e _%__stx387941387942%_))))
                (let ((_%$%tl376986377017%_ (##cdr _%$%e376984377012%_))
                      (_%$%hd376985377015%_ (##car _%$%e376984377012%_)))
                  (if (let () (##fast-call gx#stx-pair? _%$%tl376986377017%_))
                      (let ((_%$%e376987377020%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl376986377017%_))))
                        (let ((_%$%tl376989377025%_
                               (##cdr _%$%e376987377020%_))
                              (_%$%hd376988377023%_
                               (##car _%$%e376987377020%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%hd376988377023%_))
                              (let ((_%$%e376990377028%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%hd376988377023%_))))
                                (let ((_%$%tl376992377033%_
                                       (##cdr _%$%e376990377028%_))
                                      (_%$%hd376991377031%_
                                       (##car _%$%e376990377028%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd376991377031%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#ref
                                             _%$%hd376991377031%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl376992377033%_))
                                              (let ((_%$%e376993377036%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl376992377033%_))))
                                                (let ((_%$%tl376995377041%_
                                                       (##cdr _%$%e376993377036%_))
                                                      (_%$%hd376994377039%_
                                                       (##car _%$%e376993377036%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl376995377041%_))
                                                      (_%__kont387943387944%_
                                                       _%$%tl376989377025%_
                                                       _%$%hd376994377039%_)
                                                      (_%__kont387945387946%_))))
                                              (_%__kont387945387946%_))
                                          (_%__kont387945387946%_))
                                      (_%__kont387945387946%_))))
                              (_%__kont387945387946%_))))
                      (_%__kont387945387946%_))))
              (_%__kont387945387946%_))))))
  (define gxc#result-ascription-call%
    (lambda (_%self376935%_ _%stx376936%_)
      (let ((_%self376945%_ _%self376935%_))
        (gxc#__result-ascription-call% _%self376945%_ _%stx376936%_))))
  (define gxc#__result-ascription-annotation%
    (lambda (_%self376719%_ _%stx376720%_)
      (let* ((_%self376729%_ _%self376719%_)
             (_%__stx387979387980%_ _%stx376720%_)
             (_%$%g376743376785%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx387979387980%_)))))
        (let ((_%__kont387981387982%_
               (lambda (_%$%g376745376919%_)
                 (gxc#loop-construction-type__0
                  (##unchecked-structure-ref _%self376729%_ '1 '#f '#f)
                  _%$%g376745376919%_)))
              (_%__kont387983387984%_
               (lambda (_%$%g376755376873%_)
                 (let ((__tmp388599
                        (cons (let ()
                                (##fast-call gx#datum->syntax__0 '#f '@type))
                              (cons _%$%g376755376873%_ '()))))
                   (##fast-call
                    gxc#basic-expression-type-annotation-typedecl
                    _%stx376720%_
                    __tmp388599))))
              (_%__kont387985387986%_
               (lambda (_%$%g376771376814%_)
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self376729%_
                    _%$%g376771376814%_)))))
          (let* ((_%__match388060388061%_
                  (lambda (_%$%e376772376790%_
                           _%$%hd376773376793%_
                           _%$%tl376774376795%_
                           _%$%e376775376798%_
                           _%$%hd376776376801%_
                           _%$%tl376777376803%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl376777376803%_))
                        (let ((_%$%e376778376806%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl376777376803%_))))
                          (let ((_%$%tl376780376811%_
                                 (##cdr _%$%e376778376806%_))
                                (_%$%hd376779376809%_
                                 (##car _%$%e376778376806%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl376780376811%_))
                                (_%__kont387985387986%_ _%$%hd376779376809%_)
                                (let ()
                                  (declare (not safe))
                                  (_%$%g376743376785%_)))))
                        (let () (declare (not safe)) (_%$%g376743376785%_)))))
                 (_%__match388022388023%_
                  (lambda (_%$%e376756376833%_
                           _%$%hd376757376836%_
                           _%$%tl376758376838%_
                           _%$%e376759376841%_
                           _%$%hd376760376844%_
                           _%$%tl376761376846%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd376760376844%_))
                        (let ((_%$%e376762376849%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd376760376844%_))))
                          (let ((_%$%tl376764376854%_
                                 (##cdr _%$%e376762376849%_))
                                (_%$%hd376763376852%_
                                 (##car _%$%e376762376849%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#identifier?
                                   _%$%hd376763376852%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '@type
                                       _%$%hd376763376852%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl376764376854%_))
                                        (let ((_%$%e376765376857%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl376764376854%_))))
                                          (let ((_%$%tl376767376862%_
                                                 (##cdr _%$%e376765376857%_))
                                                (_%$%hd376766376860%_
                                                 (##car _%$%e376765376857%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl376767376862%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl376761376846%_))
                                                    (let ((_%$%e376768376865%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl376761376846%_))))
                                                      (let ((_%$%tl376770376870%_
                                                             (##cdr _%$%e376768376865%_))
                                                            (_%$%hd376769376868%_
                                                             (##car _%$%e376768376865%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl376770376870%_))
                                                            (_%__kont387983387984%_
                                                             _%$%hd376766376860%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%g376743376785%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g376743376785%_)))
                                                (_%__match388060388061%_
                                                 _%$%e376756376833%_
                                                 _%$%hd376757376836%_
                                                 _%$%tl376758376838%_
                                                 _%$%e376759376841%_
                                                 _%$%hd376760376844%_
                                                 _%$%tl376761376846%_))))
                                        (_%__match388060388061%_
                                         _%$%e376756376833%_
                                         _%$%hd376757376836%_
                                         _%$%tl376758376838%_
                                         _%$%e376759376841%_
                                         _%$%hd376760376844%_
                                         _%$%tl376761376846%_))
                                    (_%__match388060388061%_
                                     _%$%e376756376833%_
                                     _%$%hd376757376836%_
                                     _%$%tl376758376838%_
                                     _%$%e376759376841%_
                                     _%$%hd376760376844%_
                                     _%$%tl376761376846%_))
                                (_%__match388060388061%_
                                 _%$%e376756376833%_
                                 _%$%hd376757376836%_
                                 _%$%tl376758376838%_
                                 _%$%e376759376841%_
                                 _%$%hd376760376844%_
                                 _%$%tl376761376846%_))))
                        (_%__match388060388061%_
                         _%$%e376756376833%_
                         _%$%hd376757376836%_
                         _%$%tl376758376838%_
                         _%$%e376759376841%_
                         _%$%hd376760376844%_
                         _%$%tl376761376846%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx387979387980%_))
                (let ((_%$%e376746376895%_
                       (let () (##fast-call gx#stx-e _%__stx387979387980%_))))
                  (let ((_%$%tl376748376900%_ (##cdr _%$%e376746376895%_))
                        (_%$%hd376747376898%_ (##car _%$%e376746376895%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl376748376900%_))
                        (let ((_%$%e376749376903%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl376748376900%_))))
                          (let ((_%$%tl376751376908%_
                                 (##cdr _%$%e376749376903%_))
                                (_%$%hd376750376906%_
                                 (##car _%$%e376749376903%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#identifier?
                                   _%$%hd376750376906%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '@loop
                                       _%$%hd376750376906%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl376751376908%_))
                                        (let ((_%$%e376752376911%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl376751376908%_))))
                                          (let ((_%$%tl376754376916%_
                                                 (##cdr _%$%e376752376911%_))
                                                (_%$%hd376753376914%_
                                                 (##car _%$%e376752376911%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl376754376916%_))
                                                (_%__kont387981387982%_
                                                 _%$%hd376753376914%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g376743376785%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g376743376785%_)))
                                    (_%__match388060388061%_
                                     _%$%e376746376895%_
                                     _%$%hd376747376898%_
                                     _%$%tl376748376900%_
                                     _%$%e376749376903%_
                                     _%$%hd376750376906%_
                                     _%$%tl376751376908%_))
                                (_%__match388022388023%_
                                 _%$%e376746376895%_
                                 _%$%hd376747376898%_
                                 _%$%tl376748376900%_
                                 _%$%e376749376903%_
                                 _%$%hd376750376906%_
                                 _%$%tl376751376908%_))))
                        (let () (declare (not safe)) (_%$%g376743376785%_)))))
                (let () (declare (not safe)) (_%$%g376743376785%_))))))))
  (define gxc#result-ascription-annotation%
    (lambda (_%self376697%_ _%stx376698%_)
      (let ((_%self376707%_ _%self376697%_))
        (gxc#__result-ascription-annotation% _%self376707%_ _%stx376698%_))))
  (define gxc#__proof-operand-context
    (lambda (_%self376610%_ _%operands376611%_)
      (let* ((_%self376620%_ _%self376610%_)
             (_%entry376635%_
              (let ((_%$e376632%_
                     (let ()
                       (##fast-call
                        unchecked-slot-ref
                        _%self376620%_
                        'facts))))
                (if _%$e376632%_ _%$e376632%_ '())))
             (_%facts376653%_
              (if (let ()
                    (##fast-call
                     andmap__0
                     gxc#atomic-operand?
                     _%operands376611%_))
                  _%entry376635%_
                  (let* ((_%context376637%_ _%self376620%_)
                         (_%facts376640%_ _%entry376635%_)
                         (_%context376644%_ _%context376637%_))
                    (gxc#__before-opaque-operation
                     _%context376644%_
                     _%facts376640%_))))
             (_%self376656%_ _%self376620%_)
             (_%facts376687%_
              (let ((__tmp388602
                     (let ()
                       (##fast-call
                        unchecked-slot-ref
                        _%self376620%_
                        'effects)))
                    (__tmp388600
                     (lambda (_%policy376659%_)
                       (let ((__tmp388601
                              (lambda (_%$%g376660376662%_)
                                (let* ((_%stx376665%_ _%$%g376660376662%_)
                                       (_%policy376668%_ _%policy376659%_)
                                       (_%policy376675%_
                                        (let ((_%val376672%_ _%policy376668%_))
                                          (if (##structure-direct-instance-of?
                                               _%val376672%_
                                               'gxc#proof-effect::t)
                                              _%val376672%_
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
                                                   _%val376672%_))
                                                '#!void)))))
                                  (##fast-call
                                   gxc#__apply-mentions-effect__%
                                   '#f
                                   _%policy376675%_
                                   _%stx376665%_)))))
                         (##fast-call
                          ormap__0
                          __tmp388601
                          _%operands376611%_)))))
                (##fast-call
                 gxc#invalidate-proof-facts
                 _%facts376653%_
                 __tmp388602
                 __tmp388600)))
             (_%self376691%_ _%self376656%_))
        (gxc#__with-proof-facts _%self376691%_ _%facts376687%_))))
  (define gxc#proof-operand-context
    (lambda (_%self376588%_ _%operands376589%_)
      (let ((_%self376598%_ _%self376588%_))
        (gxc#__proof-operand-context _%self376598%_ _%operands376589%_))))
  (define gxc#path-reference-type
    (lambda (_%id376491%_ _%facts376492%_ _%nominal?376493%_)
      (let ((_%$%name376494376496%_
             (let () (##fast-call gxc#proof-reference _%id376491%_))))
        (if _%$%name376494376496%_
            (let* ((_%name376498%_ _%$%name376494376496%_)
                   (_%source376500%_
                    (let ()
                      (##fast-call
                       gxc#proof-alias
                       _%name376498%_
                       _%facts376492%_)))
                   (__tmp388603
                    (lambda (_%p376502%_)
                      (let* ((_%$%g376503376523%_
                              (##direct-structure-ref
                               _%p376502%_
                               '1
                               gxc#inference-proof::t
                               '#f))
                             (_%$%else376506376531%_ (lambda () '#f)))
                        (let ((_%$%K376515376566%_
                               (lambda (_%type376563%_ _%id376564%_)
                                 (if (eq? _%id376564%_ _%source376500%_)
                                     _%type376563%_
                                     '#f)))
                              (_%$%K376508376538%_
                               (lambda (_%type376535%_ _%id376536%_)
                                 (if _%nominal?376493%_
                                     (if (eq? _%id376536%_ _%source376500%_)
                                         _%type376535%_
                                         '#f)
                                     '#f))))
                          (if (pair? _%$%g376503376523%_)
                              (let ((_%$%tl376517376571%_
                                     (##cdr _%$%g376503376523%_))
                                    (_%$%hd376516376569%_
                                     (##car _%$%g376503376523%_)))
                                (if (##eq? _%$%hd376516376569%_ 'product-shape)
                                    (if (pair? _%$%tl376517376571%_)
                                        (let ((_%$%tl376519376576%_
                                               (##cdr _%$%tl376517376571%_))
                                              (_%$%hd376518376574%_
                                               (##car _%$%tl376517376571%_)))
                                          (if (pair? _%$%tl376519376576%_)
                                              (let ((_%$%tl376521376583%_
                                                     (##cdr _%$%tl376519376576%_))
                                                    (_%$%hd376520376581%_
                                                     (##car _%$%tl376519376576%_)))
                                                (if (null? _%$%tl376521376583%_)
                                                    (let ((_%id376579%_
                                                           _%$%hd376518376574%_)
                                                          (_%type376586%_
                                                           _%$%hd376520376581%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%K376515376566%_
                                                         _%type376586%_
                                                         _%id376579%_)))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else376506376531%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else376506376531%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else376506376531%_)))
                                    (if (##eq? _%$%hd376516376569%_
                                               'nominal-type)
                                        (if (pair? _%$%tl376517376571%_)
                                            (let ((_%$%tl376512376548%_
                                                   (##cdr _%$%tl376517376571%_))
                                                  (_%$%hd376511376546%_
                                                   (##car _%$%tl376517376571%_)))
                                              (if (pair? _%$%tl376512376548%_)
                                                  (let ((_%$%tl376514376555%_
                                                         (##cdr _%$%tl376512376548%_))
                                                        (_%$%hd376513376553%_
                                                         (##car _%$%tl376512376548%_)))
                                                    (if (null? _%$%tl376514376555%_)
                                                        (let ((_%id376551%_
                                                               _%$%hd376511376546%_)
                                                              (_%type376558%_
                                                               _%$%hd376513376553%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%K376508376538%_
                                                             _%type376558%_
                                                             _%id376551%_)))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%else376506376531%_))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else376506376531%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else376506376531%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else376506376531%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%else376506376531%_))))))))
              (##fast-call ormap__0 __tmp388603 _%facts376492%_))
            '#f))))
  (define gxc#projected-shape
    (lambda (_%expr376307%_ _%facts376308%_)
      (let* ((_%__stx388130388131%_ _%expr376307%_)
             (_%$%g376311376334%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx388130388131%_)))))
        (let ((_%__kont388132388133%_
               (lambda (_%$%g376313376386%_ _%$%g376314376387%_)
                 (let ((_%$%name376406376408%_
                        (let ()
                          (##fast-call
                           gxc#proof-operator
                           _%$%g376314376387%_))))
                   (if _%$%name376406376408%_
                       (let* ((_%name376410%_ _%$%name376406376408%_)
                              (_%$%decl376411376413%_
                               (let ()
                                 (##fast-call
                                  gxc#structural-rule
                                  _%name376410%_
                                  'project-path))))
                         (if _%$%decl376411376413%_
                             (let* ((_%decl376415%_ _%$%decl376411376413%_)
                                    (_%$%source376416376480%_
                                     (let* ((_%__stx388104388105%_
                                             _%$%g376313376386%_)
                                            (_%$%g376419376432%_
                                             (lambda ()
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%__stx388104388105%_)))))
                                       (let ((_%__kont388106388107%_
                                              (lambda (_%$%g376421376460%_)
                                                (gxc#path-reference-type
                                                 _%$%g376421376460%_
                                                 _%facts376308%_
                                                 '#f)))
                                             (_%__kont388108388109%_
                                              (lambda ()
                                                (gxc#projected-shape
                                                 _%$%g376313376386%_
                                                 _%facts376308%_))))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%__stx388104388105%_))
                                             (let ((_%$%e376422376444%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%__stx388104388105%_))))
                                               (let ((_%$%tl376424376449%_
                                                      (##cdr _%$%e376422376444%_))
                                                     (_%$%hd376423376447%_
                                                      (##car _%$%e376422376444%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#identifier?
                                                        _%$%hd376423376447%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-eq?
                                                            '%#ref
                                                            _%$%hd376423376447%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl376424376449%_))
                                                             (let ((_%$%e376425376452%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl376424376449%_))))
                       (let ((_%$%tl376427376457%_ (##cdr _%$%e376425376452%_))
                             (_%$%hd376426376455%_
                              (##car _%$%e376425376452%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl376427376457%_))
                             (_%__kont388106388107%_ _%$%hd376426376455%_)
                             (_%__kont388108388109%_))))
                     (_%__kont388108388109%_))
                 (_%__kont388108388109%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont388108388109%_))))
                                             (_%__kont388108388109%_))))))
                               (if _%$%source376416376480%_
                                   (let* ((_%source376482%_
                                           _%$%source376416376480%_)
                                          (__tmp388604
                                           (lambda (_%result376485%_
                                                    _%_376486%_)
                                             _%result376485%_)))
                                     (##fast-call
                                      gxc#project-path
                                      _%$%g376314376387%_
                                      _%decl376415%_
                                      _%source376482%_
                                      __tmp388604))
                                   '#f))
                             '#f))
                       '#f))))
              (_%__kont388134388135%_ (lambda () '#f)))
          (if (let () (##fast-call gx#stx-pair? _%__stx388130388131%_))
              (let ((_%$%e376315376346%_
                     (let () (##fast-call gx#stx-e _%__stx388130388131%_))))
                (let ((_%$%tl376317376351%_ (##cdr _%$%e376315376346%_))
                      (_%$%hd376316376349%_ (##car _%$%e376315376346%_)))
                  (if (let ()
                        (##fast-call gx#identifier? _%$%hd376316376349%_))
                      (if (let ()
                            (##fast-call
                             gx#stx-eq?
                             '%#call
                             _%$%hd376316376349%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl376317376351%_))
                              (let ((_%$%e376318376354%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl376317376351%_))))
                                (let ((_%$%tl376320376359%_
                                       (##cdr _%$%e376318376354%_))
                                      (_%$%hd376319376357%_
                                       (##car _%$%e376318376354%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%hd376319376357%_))
                                      (let ((_%$%e376321376362%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%hd376319376357%_))))
                                        (let ((_%$%tl376323376367%_
                                               (##cdr _%$%e376321376362%_))
                                              (_%$%hd376322376365%_
                                               (##car _%$%e376321376362%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#identifier?
                                                 _%$%hd376322376365%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-eq?
                                                     '%#ref
                                                     _%$%hd376322376365%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl376323376367%_))
                                                      (let ((_%$%e376324376370%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl376323376367%_))))
                                                        (let ((_%$%tl376326376375%_
                                                               (##cdr _%$%e376324376370%_))
                                                              (_%$%hd376325376373%_
                                                               (##car _%$%e376324376370%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl376326376375%_))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl376320376359%_))
                          (let ((_%$%e376327376378%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl376320376359%_))))
                            (let ((_%$%tl376329376383%_
                                   (##cdr _%$%e376327376378%_))
                                  (_%$%hd376328376381%_
                                   (##car _%$%e376327376378%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl376329376383%_))
                                  (_%__kont388132388133%_
                                   _%$%hd376328376381%_
                                   _%$%hd376325376373%_)
                                  (_%__kont388134388135%_))))
                          (_%__kont388134388135%_))
                      (_%__kont388134388135%_))))
              (_%__kont388134388135%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont388134388135%_))
                                              (_%__kont388134388135%_))))
                                      (_%__kont388134388135%_))))
                              (_%__kont388134388135%_))
                          (_%__kont388134388135%_))
                      (_%__kont388134388135%_))))
              (_%__kont388134388135%_))))))
  (define gxc#bind-projection
    (lambda (_%id376279%_ _%rhs376280%_ _%facts376281%_)
      (let ((_%$e376304%_
             (let ((_%$%_376282376284%_ (pair? _%facts376281%_)))
               (if _%$%_376282376284%_
                   (let* ((_%_376286%_ _%$%_376282376284%_)
                          (_%$%shape376287376289%_
                           (gxc#projected-shape
                            _%rhs376280%_
                            _%facts376281%_)))
                     (if _%$%shape376287376289%_
                         (let* ((_%shape376291%_ _%$%shape376287376289%_)
                                (_%$%_376292376294%_
                                 (let ()
                                   (##fast-call
                                    gxc#structural-type?
                                    _%shape376291%_))))
                           (if _%$%_376292376294%_
                               (let* ((_%_376296%_ _%$%_376292376294%_)
                                      (_%$%name376297376299%_
                                       (let ()
                                         (##fast-call
                                          gxc#proof-reference
                                          _%id376279%_))))
                                 (if _%$%name376297376299%_
                                     (let* ((_%name376301%_
                                             _%$%name376297376299%_)
                                            (__tmp388605
                                             (cons 'product-shape
                                                   (cons _%name376301%_
                                                         (cons _%shape376291%_
                                                               '())))))
                                       (##fast-call
                                        gxc#observe
                                        __tmp388605
                                        _%rhs376280%_
                                        _%facts376281%_))
                                     '#f))
                               '#f))
                         '#f))
                   '#f))))
        (if _%$e376304%_ _%$e376304%_ _%facts376281%_))))
  (define gxc#projection-operand-type
    (lambda (_%self376200%_ _%expr376201%_ _%facts376202%_)
      (let* ((_%type376204%_
              (gxc#path-operand-type
               _%self376200%_
               _%expr376201%_
               _%facts376202%_))
             (_%$e376276%_
              (if (##structure-instance-of? _%type376204%_ 'gxc#!class::t)
                  (let* ((_%__stx388180388181%_ _%expr376201%_)
                         (_%$%g376207376220%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx388180388181%_)))))
                    (let ((_%__kont388182388183%_
                           (lambda (_%$%g376209376248%_)
                             (let ((_%$%shape376261376263%_
                                    (gxc#path-reference-type
                                     _%$%g376209376248%_
                                     _%facts376202%_
                                     '#f)))
                               (if _%$%shape376261376263%_
                                   (let* ((_%shape376265%_
                                           _%$%shape376261376263%_)
                                          (_%$%group376266376268%_
                                           (let ()
                                             (##fast-call
                                              gxc#nonempty-spine-type
                                              _%expr376201%_
                                              _%shape376265%_))))
                                     (if _%$%group376266376268%_
                                         (let ((_%group376270%_
                                                _%$%group376266376268%_))
                                           (if (let ((__tmp388606
                                                      (##unchecked-structure-ref
                                                       _%group376270%_
                                                       '3
                                                       '#f
                                                       '#f)))
                                                 (##fast-call
                                                  gxc#!type-subtype?
                                                  _%type376204%_
                                                  __tmp388606))
                                               _%group376270%_
                                               '#f))
                                         '#f))
                                   '#f))))
                          (_%__kont388184388185%_ (lambda () '#f)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%__stx388180388181%_))
                          (let ((_%$%e376210376232%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%__stx388180388181%_))))
                            (let ((_%$%tl376212376237%_
                                   (##cdr _%$%e376210376232%_))
                                  (_%$%hd376211376235%_
                                   (##car _%$%e376210376232%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd376211376235%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#ref
                                         _%$%hd376211376235%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl376212376237%_))
                                          (let ((_%$%e376213376240%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl376212376237%_))))
                                            (let ((_%$%tl376215376245%_
                                                   (##cdr _%$%e376213376240%_))
                                                  (_%$%hd376214376243%_
                                                   (##car _%$%e376213376240%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl376215376245%_))
                                                  (_%__kont388182388183%_
                                                   _%$%hd376214376243%_)
                                                  (_%__kont388184388185%_))))
                                          (_%__kont388184388185%_))
                                      (_%__kont388184388185%_))
                                  (_%__kont388184388185%_))))
                          (_%__kont388184388185%_))))
                  '#f)))
        (if _%$e376276%_ _%$e376276%_ _%type376204%_))))
  (define gxc#path-operand-type
    (lambda (_%self376025%_ _%expr376026%_ _%facts376027%_)
      (let* ((_%__stx388206388207%_ _%expr376026%_)
             (_%$%g376032376058%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx388206388207%_)))))
        (let ((_%__kont388208388209%_
               (lambda (_%$%g376034376181%_)
                 (let ((_%$e376194%_
                        (gxc#loop-construction-type__0
                         _%self376025%_
                         _%$%g376034376181%_)))
                   (if _%$e376194%_
                       _%$e376194%_
                       (let ()
                         (##fast-call
                          gxc#soft-operand-type__0
                          _%expr376026%_))))))
              (_%__kont388210388211%_
               (lambda ()
                 (let* ((_%self376128%_ _%self376025%_)
                        (_%stx376131%_ _%expr376026%_)
                        (_%facts376134%_ _%facts376027%_)
                        (_%self376138%_ _%self376128%_))
                   (gxc#__conditional-operand-type
                    _%self376138%_
                    _%stx376131%_
                    _%facts376134%_))))
              (_%__kont388212388213%_
               (lambda (_%$%g376047376097%_)
                 (let ((_%$e376110%_
                        (gxc#path-reference-type
                         _%$%g376047376097%_
                         _%facts376027%_
                         '#t)))
                   (if _%$e376110%_
                       _%$e376110%_
                       (let ()
                         (##fast-call
                          gxc#soft-operand-type__0
                          _%expr376026%_))))))
              (_%__kont388214388215%_
               (lambda ()
                 (let ((_%$e376073%_
                        (let ((__tmp388608
                               (lambda (_%$%g376064376066%_)
                                 (gxc#path-operand-type
                                  _%self376025%_
                                  _%$%g376064376066%_
                                  _%facts376027%_)))
                              (__tmp388607
                               (lambda (_%$%g376068376070%_)
                                 (gxc#result-operand-type
                                  _%self376025%_
                                  _%$%g376068376070%_))))
                          (##fast-call
                           gxc#soft-operand-type__%
                           _%expr376026%_
                           __tmp388608
                           __tmp388607))))
                   (if _%$e376073%_
                       _%$e376073%_
                       (gxc#apply-result-ascription__%
                        '#f
                        _%self376025%_
                        _%expr376026%_))))))
          (let* ((_%__match388261388262%_
                  (lambda (_%$%e376048376081%_
                           _%$%hd376049376084%_
                           _%$%tl376050376086%_)
                    (if (let ()
                          (##fast-call gx#stx-eq? '%#ref _%$%hd376049376084%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl376050376086%_))
                            (let ((_%$%e376051376089%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl376050376086%_))))
                              (let ((_%$%tl376053376094%_
                                     (##cdr _%$%e376051376089%_))
                                    (_%$%hd376052376092%_
                                     (##car _%$%e376051376089%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl376053376094%_))
                                    (_%__kont388212388213%_
                                     _%$%hd376052376092%_)
                                    (_%__kont388214388215%_))))
                            (_%__kont388214388215%_))
                        (_%__kont388214388215%_))))
                 (_%__match388251388252%_
                  (lambda (_%$%e376044376118%_
                           _%$%hd376045376121%_
                           _%$%tl376046376123%_)
                    (if (let ()
                          (##fast-call gx#stx-eq? '%#if _%$%hd376045376121%_))
                        (_%__kont388210388211%_)
                        (_%__match388261388262%_
                         _%$%e376044376118%_
                         _%$%hd376045376121%_
                         _%$%tl376046376123%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx388206388207%_))
                (let ((_%$%e376035376157%_
                       (let () (##fast-call gx#stx-e _%__stx388206388207%_))))
                  (let ((_%$%tl376037376162%_ (##cdr _%$%e376035376157%_))
                        (_%$%hd376036376160%_ (##car _%$%e376035376157%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd376036376160%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#begin-annotation
                               _%$%hd376036376160%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl376037376162%_))
                                (let ((_%$%e376038376165%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl376037376162%_))))
                                  (let ((_%$%tl376040376170%_
                                         (##cdr _%$%e376038376165%_))
                                        (_%$%hd376039376168%_
                                         (##car _%$%e376038376165%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd376039376168%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@loop
                                               _%$%hd376039376168%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl376040376170%_))
                                                (let ((_%$%e376041376173%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl376040376170%_))))
                                                  (let ((_%$%tl376043376178%_
                                                         (##cdr _%$%e376041376173%_))
                                                        (_%$%hd376042376176%_
                                                         (##car _%$%e376041376173%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl376043376178%_))
                                                        (_%__kont388208388209%_
                                                         _%$%hd376042376176%_)
                                                        (_%__kont388214388215%_))))
                                                (_%__kont388214388215%_))
                                            (_%__kont388214388215%_))
                                        (_%__kont388214388215%_))))
                                (_%__kont388214388215%_))
                            (_%__match388251388252%_
                             _%$%e376035376157%_
                             _%$%hd376036376160%_
                             _%$%tl376037376162%_))
                        (_%__kont388214388215%_))))
                (_%__kont388214388215%_))))))))
