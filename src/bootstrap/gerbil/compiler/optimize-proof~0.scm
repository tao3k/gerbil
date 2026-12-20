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
    (let ((__tmp387327 (list))
          (__tmp387326
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#indexed-family::t
       'indexed-family
       __tmp387327
       '(length kind predicate element literal-folder)
       __tmp387326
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
    (lambda (_%length385857%_
             _%kind385858%_
             _%predicate385859%_
             _%element385860%_
             _%literal-folder385861%_)
      (let* ((_%length385870%_ _%length385857%_)
             (_%kind385875%_ _%kind385858%_)
             (_%predicate385878%_ _%predicate385859%_)
             (_%element385881%_ _%element385860%_))
        (##structure
         gxc#indexed-family::t
         _%length385870%_
         _%kind385875%_
         _%predicate385878%_
         _%element385881%_
         _%literal-folder385861%_))))
  (define gxc#make-indexed-family
    (lambda (_%length385800%_
             _%kind385801%_
             _%predicate385802%_
             _%element385803%_
             _%literal-folder385804%_)
      (let* ((_%length385817%_
              (let ((_%val385814%_ _%length385800%_))
                (if (symbol? _%val385814%_)
                    _%val385814%_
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
                         _%val385814%_))
                      '#!void))))
             (_%kind385825%_
              (let ((_%val385822%_ _%kind385801%_))
                (if (symbol? _%val385822%_)
                    _%val385822%_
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
                         _%val385822%_))
                      '#!void))))
             (_%predicate385836%_
              (let ((_%val385828%_ _%predicate385802%_))
                (if (or (not _%val385828%_) (symbol? _%val385828%_))
                    _%val385828%_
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
                         _%val385828%_))
                      '#!void))))
             (_%element385847%_
              (let ((_%val385839%_ _%element385803%_))
                (if (or (not _%val385839%_) (symbol? _%val385839%_))
                    _%val385839%_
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
                         _%val385839%_))
                      '#!void)))))
        (gxc#__make-indexed-family
         _%length385817%_
         _%kind385825%_
         _%predicate385836%_
         _%element385847%_
         _%literal-folder385804%_))))
  (define gxc#__indexed-family-length-set!
    (lambda (_%$obj385775%_ _%length385776%_)
      (let* ((_%$obj385785%_ _%$obj385775%_)
             (_%length385790%_ _%length385776%_))
        (##unchecked-structure-set!
         _%$obj385785%_
         _%length385790%_
         '1
         '#f
         '#f))))
  (define gxc#indexed-family-length-set!
    (lambda (_%$obj385743%_ _%length385744%_)
      (let* ((_%$obj385757%_
              (let ((_%val385754%_ _%$obj385743%_))
                (if (##structure-direct-instance-of?
                     _%val385754%_
                     'gxc#indexed-family::t)
                    _%val385754%_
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
                         _%val385754%_))
                      '#!void))))
             (_%length385765%_
              (let ((_%val385762%_ _%length385744%_))
                (if (symbol? _%val385762%_)
                    _%val385762%_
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
                         _%val385762%_))
                      '#!void)))))
        (gxc#__indexed-family-length-set! _%$obj385757%_ _%length385765%_))))
  (define gxc#__indexed-family-kind-set!
    (lambda (_%$obj385718%_ _%kind385719%_)
      (let* ((_%$obj385728%_ _%$obj385718%_) (_%kind385733%_ _%kind385719%_))
        (##unchecked-structure-set!
         _%$obj385728%_
         _%kind385733%_
         '2
         '#f
         '#f))))
  (define gxc#indexed-family-kind-set!
    (lambda (_%$obj385686%_ _%kind385687%_)
      (let* ((_%$obj385700%_
              (let ((_%val385697%_ _%$obj385686%_))
                (if (##structure-direct-instance-of?
                     _%val385697%_
                     'gxc#indexed-family::t)
                    _%val385697%_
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
                         _%val385697%_))
                      '#!void))))
             (_%kind385708%_
              (let ((_%val385705%_ _%kind385687%_))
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
                      '#!void)))))
        (gxc#__indexed-family-kind-set! _%$obj385700%_ _%kind385708%_))))
  (define gxc#__indexed-family-predicate-set!
    (lambda (_%$obj385661%_ _%predicate385662%_)
      (let* ((_%$obj385671%_ _%$obj385661%_)
             (_%predicate385676%_ _%predicate385662%_))
        (##unchecked-structure-set!
         _%$obj385671%_
         _%predicate385676%_
         '3
         '#f
         '#f))))
  (define gxc#indexed-family-predicate-set!
    (lambda (_%$obj385624%_ _%predicate385625%_)
      (let* ((_%$obj385638%_
              (let ((_%val385635%_ _%$obj385624%_))
                (if (##structure-direct-instance-of?
                     _%val385635%_
                     'gxc#indexed-family::t)
                    _%val385635%_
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
                         _%val385635%_))
                      '#!void))))
             (_%predicate385651%_
              (let ((_%val385643%_ _%predicate385625%_))
                (if (or (not _%val385643%_) (symbol? _%val385643%_))
                    _%val385643%_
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
                         _%val385643%_))
                      '#!void)))))
        (gxc#__indexed-family-predicate-set!
         _%$obj385638%_
         _%predicate385651%_))))
  (define gxc#__indexed-family-element-set!
    (lambda (_%$obj385599%_ _%element385600%_)
      (let* ((_%$obj385609%_ _%$obj385599%_)
             (_%element385614%_ _%element385600%_))
        (##unchecked-structure-set!
         _%$obj385609%_
         _%element385614%_
         '4
         '#f
         '#f))))
  (define gxc#indexed-family-element-set!
    (lambda (_%$obj385561%_ _%element385563%_)
      (let* ((_%$obj385576%_
              (let ((_%val385573%_ _%$obj385561%_))
                (if (##structure-direct-instance-of?
                     _%val385573%_
                     'gxc#indexed-family::t)
                    _%val385573%_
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
                         _%val385573%_))
                      '#!void))))
             (_%element385589%_
              (let ((_%val385581%_ _%element385563%_))
                (if (or (not _%val385581%_) (symbol? _%val385581%_))
                    _%val385581%_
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
                         _%val385581%_))
                      '#!void)))))
        (gxc#__indexed-family-element-set! _%$obj385576%_ _%element385589%_))))
  (define gxc#indexed-operation::t
    (let ((__tmp387329 (list))
          (__tmp387328
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#indexed-operation::t
       'indexed-operation
       __tmp387329
       '(unchecked family setter?)
       __tmp387328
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
    (lambda (_%unchecked385532%_ _%family385533%_ _%setter?385534%_)
      (let* ((_%unchecked385543%_ _%unchecked385532%_)
             (_%family385548%_ _%family385533%_)
             (_%setter?385551%_ _%setter?385534%_))
        (##structure
         gxc#indexed-operation::t
         _%unchecked385543%_
         _%family385548%_
         _%setter?385551%_))))
  (define gxc#make-indexed-operation
    (lambda (_%unchecked385494%_ _%family385495%_ _%setter?385496%_)
      (let* ((_%unchecked385508%_
              (let ((_%val385505%_ _%unchecked385494%_))
                (if (symbol? _%val385505%_)
                    _%val385505%_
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
                         _%val385505%_))
                      '#!void))))
             (_%family385516%_
              (let ((_%val385513%_ _%family385495%_))
                (if (##structure-direct-instance-of?
                     _%val385513%_
                     'gxc#indexed-family::t)
                    _%val385513%_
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
                         _%val385513%_))
                      '#!void))))
             (_%setter?385522%_
              (let ((_%val385519%_ _%setter?385496%_))
                (if (boolean? _%val385519%_)
                    _%val385519%_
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
                         _%val385519%_))
                      '#!void)))))
        (gxc#__make-indexed-operation
         _%unchecked385508%_
         _%family385516%_
         _%setter?385522%_))))
  (define gxc#__indexed-operation-unchecked-set!
    (lambda (_%$obj385469%_ _%unchecked385470%_)
      (let* ((_%$obj385479%_ _%$obj385469%_)
             (_%unchecked385484%_ _%unchecked385470%_))
        (##unchecked-structure-set!
         _%$obj385479%_
         _%unchecked385484%_
         '1
         '#f
         '#f))))
  (define gxc#indexed-operation-unchecked-set!
    (lambda (_%$obj385437%_ _%unchecked385438%_)
      (let* ((_%$obj385451%_
              (let ((_%val385448%_ _%$obj385437%_))
                (if (##structure-direct-instance-of?
                     _%val385448%_
                     'gxc#indexed-operation::t)
                    _%val385448%_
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
                         _%val385448%_))
                      '#!void))))
             (_%unchecked385459%_
              (let ((_%val385456%_ _%unchecked385438%_))
                (if (symbol? _%val385456%_)
                    _%val385456%_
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
                         _%val385456%_))
                      '#!void)))))
        (gxc#__indexed-operation-unchecked-set!
         _%$obj385451%_
         _%unchecked385459%_))))
  (define gxc#__indexed-operation-family-set!
    (lambda (_%$obj385412%_ _%family385413%_)
      (let* ((_%$obj385422%_ _%$obj385412%_)
             (_%family385427%_ _%family385413%_))
        (##unchecked-structure-set!
         _%$obj385422%_
         _%family385427%_
         '2
         '#f
         '#f))))
  (define gxc#indexed-operation-family-set!
    (lambda (_%$obj385380%_ _%family385381%_)
      (let* ((_%$obj385394%_
              (let ((_%val385391%_ _%$obj385380%_))
                (if (##structure-direct-instance-of?
                     _%val385391%_
                     'gxc#indexed-operation::t)
                    _%val385391%_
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
                         _%val385391%_))
                      '#!void))))
             (_%family385402%_
              (let ((_%val385399%_ _%family385381%_))
                (if (##structure-direct-instance-of?
                     _%val385399%_
                     'gxc#indexed-family::t)
                    _%val385399%_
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
                         _%val385399%_))
                      '#!void)))))
        (gxc#__indexed-operation-family-set!
         _%$obj385394%_
         _%family385402%_))))
  (define gxc#__indexed-operation-setter?-set!
    (lambda (_%$obj385355%_ _%setter?385356%_)
      (let* ((_%$obj385365%_ _%$obj385355%_)
             (_%setter?385370%_ _%setter?385356%_))
        (##unchecked-structure-set!
         _%$obj385365%_
         _%setter?385370%_
         '3
         '#f
         '#f))))
  (define gxc#indexed-operation-setter?-set!
    (lambda (_%$obj385322%_ _%setter?385324%_)
      (let* ((_%$obj385337%_
              (let ((_%val385334%_ _%$obj385322%_))
                (if (##structure-direct-instance-of?
                     _%val385334%_
                     'gxc#indexed-operation::t)
                    _%val385334%_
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
                         _%val385334%_))
                      '#!void))))
             (_%setter?385345%_
              (let ((_%val385342%_ _%setter?385324%_))
                (if (boolean? _%val385342%_)
                    _%val385342%_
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
                         _%val385342%_))
                      '#!void)))))
        (gxc#__indexed-operation-setter?-set!
         _%$obj385337%_
         _%setter?385345%_))))
  (define gxc#indexed-operations::t
    (let ((__tmp387331 (list))
          (__tmp387330
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#indexed-operations::t
       'indexed-operations
       __tmp387331
       '(calls lengths
               constructors
               results
               arguments
               stores
               store-relations
               queries
               result-operations)
       __tmp387330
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
    (lambda (_%calls385272%_
             _%lengths385273%_
             _%constructors385274%_
             _%results385275%_
             _%arguments385276%_
             _%stores385277%_
             _%store-relations385278%_
             _%queries385279%_
             _%result-operations385280%_)
      (let* ((_%calls385289%_ _%calls385272%_)
             (_%lengths385294%_ _%lengths385273%_)
             (_%constructors385297%_ _%constructors385274%_)
             (_%results385300%_ _%results385275%_)
             (_%arguments385303%_ _%arguments385276%_)
             (_%stores385306%_ _%stores385277%_)
             (_%queries385309%_ _%queries385279%_)
             (_%result-operations385312%_ _%result-operations385280%_))
        (##structure
         gxc#indexed-operations::t
         _%calls385289%_
         _%lengths385294%_
         _%constructors385297%_
         _%results385300%_
         _%arguments385303%_
         _%stores385306%_
         _%store-relations385278%_
         _%queries385309%_
         _%result-operations385312%_))))
  (define gxc#make-indexed-operations
    (lambda (_%calls385221%_
             _%lengths385222%_
             _%constructors385223%_
             _%results385224%_
             _%arguments385225%_
             _%stores385226%_
             _%store-relations385227%_
             _%queries385229%_
             _%result-operations385230%_)
      (let* ((_%calls385239%_
              (let ((_g387283_ _%calls385221%_))
                (if (##structure-direct-instance-of? _g387283_ 'HashTable::t)
                    _g387283_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387283_)))))
             (_%lengths385244%_
              (let ((_g387284_ _%lengths385222%_))
                (if (##structure-direct-instance-of? _g387284_ 'HashTable::t)
                    _g387284_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387284_)))))
             (_%constructors385247%_
              (let ((_g387285_ _%constructors385223%_))
                (if (##structure-direct-instance-of? _g387285_ 'HashTable::t)
                    _g387285_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387285_)))))
             (_%results385250%_
              (let ((_g387286_ _%results385224%_))
                (if (##structure-direct-instance-of? _g387286_ 'HashTable::t)
                    _g387286_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387286_)))))
             (_%arguments385253%_
              (let ((_g387287_ _%arguments385225%_))
                (if (##structure-direct-instance-of? _g387287_ 'HashTable::t)
                    _g387287_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387287_)))))
             (_%stores385256%_
              (let ((_g387288_ _%stores385226%_))
                (if (##structure-direct-instance-of? _g387288_ 'HashTable::t)
                    _g387288_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387288_)))))
             (_%queries385259%_
              (let ((_g387289_ _%queries385229%_))
                (if (##structure-direct-instance-of? _g387289_ 'HashTable::t)
                    _g387289_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387289_)))))
             (_%result-operations385262%_
              (let ((_g387290_ _%result-operations385230%_))
                (if (##structure-direct-instance-of? _g387290_ 'HashTable::t)
                    _g387290_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387290_))))))
        (gxc#__make-indexed-operations
         _%calls385239%_
         _%lengths385244%_
         _%constructors385247%_
         _%results385250%_
         _%arguments385253%_
         _%stores385256%_
         _%store-relations385227%_
         _%queries385259%_
         _%result-operations385262%_))))
  (define gxc#__indexed-operations-calls-set!
    (lambda (_%$obj385196%_ _%calls385197%_)
      (let* ((_%$obj385206%_ _%$obj385196%_) (_%calls385211%_ _%calls385197%_))
        (##unchecked-structure-set!
         _%$obj385206%_
         _%calls385211%_
         '1
         '#f
         '#f))))
  (define gxc#indexed-operations-calls-set!
    (lambda (_%$obj385167%_ _%calls385168%_)
      (let* ((_%$obj385181%_
              (let ((_%val385178%_ _%$obj385167%_))
                (if (##structure-direct-instance-of?
                     _%val385178%_
                     'gxc#indexed-operations::t)
                    _%val385178%_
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
                         _%val385178%_))
                      '#!void))))
             (_%calls385186%_
              (let ((_g387291_ _%calls385168%_))
                (if (##structure-direct-instance-of? _g387291_ 'HashTable::t)
                    _g387291_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387291_))))))
        (gxc#__indexed-operations-calls-set! _%$obj385181%_ _%calls385186%_))))
  (define gxc#__indexed-operations-lengths-set!
    (lambda (_%$obj385142%_ _%lengths385143%_)
      (let* ((_%$obj385152%_ _%$obj385142%_)
             (_%lengths385157%_ _%lengths385143%_))
        (##unchecked-structure-set!
         _%$obj385152%_
         _%lengths385157%_
         '2
         '#f
         '#f))))
  (define gxc#indexed-operations-lengths-set!
    (lambda (_%$obj385113%_ _%lengths385114%_)
      (let* ((_%$obj385127%_
              (let ((_%val385124%_ _%$obj385113%_))
                (if (##structure-direct-instance-of?
                     _%val385124%_
                     'gxc#indexed-operations::t)
                    _%val385124%_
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
                         _%val385124%_))
                      '#!void))))
             (_%lengths385132%_
              (let ((_g387292_ _%lengths385114%_))
                (if (##structure-direct-instance-of? _g387292_ 'HashTable::t)
                    _g387292_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387292_))))))
        (gxc#__indexed-operations-lengths-set!
         _%$obj385127%_
         _%lengths385132%_))))
  (define gxc#__indexed-operations-constructors-set!
    (lambda (_%$obj385088%_ _%constructors385089%_)
      (let* ((_%$obj385098%_ _%$obj385088%_)
             (_%constructors385103%_ _%constructors385089%_))
        (##unchecked-structure-set!
         _%$obj385098%_
         _%constructors385103%_
         '3
         '#f
         '#f))))
  (define gxc#indexed-operations-constructors-set!
    (lambda (_%$obj385059%_ _%constructors385060%_)
      (let* ((_%$obj385073%_
              (let ((_%val385070%_ _%$obj385059%_))
                (if (##structure-direct-instance-of?
                     _%val385070%_
                     'gxc#indexed-operations::t)
                    _%val385070%_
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
                         _%val385070%_))
                      '#!void))))
             (_%constructors385078%_
              (let ((_g387293_ _%constructors385060%_))
                (if (##structure-direct-instance-of? _g387293_ 'HashTable::t)
                    _g387293_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387293_))))))
        (gxc#__indexed-operations-constructors-set!
         _%$obj385073%_
         _%constructors385078%_))))
  (define gxc#__indexed-operations-results-set!
    (lambda (_%$obj385034%_ _%results385035%_)
      (let* ((_%$obj385044%_ _%$obj385034%_)
             (_%results385049%_ _%results385035%_))
        (##unchecked-structure-set!
         _%$obj385044%_
         _%results385049%_
         '4
         '#f
         '#f))))
  (define gxc#indexed-operations-results-set!
    (lambda (_%$obj385005%_ _%results385006%_)
      (let* ((_%$obj385019%_
              (let ((_%val385016%_ _%$obj385005%_))
                (if (##structure-direct-instance-of?
                     _%val385016%_
                     'gxc#indexed-operations::t)
                    _%val385016%_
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
                         _%val385016%_))
                      '#!void))))
             (_%results385024%_
              (let ((_g387294_ _%results385006%_))
                (if (##structure-direct-instance-of? _g387294_ 'HashTable::t)
                    _g387294_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387294_))))))
        (gxc#__indexed-operations-results-set!
         _%$obj385019%_
         _%results385024%_))))
  (define gxc#__indexed-operations-arguments-set!
    (lambda (_%$obj384980%_ _%arguments384981%_)
      (let* ((_%$obj384990%_ _%$obj384980%_)
             (_%arguments384995%_ _%arguments384981%_))
        (##unchecked-structure-set!
         _%$obj384990%_
         _%arguments384995%_
         '5
         '#f
         '#f))))
  (define gxc#indexed-operations-arguments-set!
    (lambda (_%$obj384951%_ _%arguments384952%_)
      (let* ((_%$obj384965%_
              (let ((_%val384962%_ _%$obj384951%_))
                (if (##structure-direct-instance-of?
                     _%val384962%_
                     'gxc#indexed-operations::t)
                    _%val384962%_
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
                         _%val384962%_))
                      '#!void))))
             (_%arguments384970%_
              (let ((_g387295_ _%arguments384952%_))
                (if (##structure-direct-instance-of? _g387295_ 'HashTable::t)
                    _g387295_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387295_))))))
        (gxc#__indexed-operations-arguments-set!
         _%$obj384965%_
         _%arguments384970%_))))
  (define gxc#__indexed-operations-stores-set!
    (lambda (_%$obj384926%_ _%stores384927%_)
      (let* ((_%$obj384936%_ _%$obj384926%_)
             (_%stores384941%_ _%stores384927%_))
        (##unchecked-structure-set!
         _%$obj384936%_
         _%stores384941%_
         '6
         '#f
         '#f))))
  (define gxc#indexed-operations-stores-set!
    (lambda (_%$obj384897%_ _%stores384898%_)
      (let* ((_%$obj384911%_
              (let ((_%val384908%_ _%$obj384897%_))
                (if (##structure-direct-instance-of?
                     _%val384908%_
                     'gxc#indexed-operations::t)
                    _%val384908%_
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
                         _%val384908%_))
                      '#!void))))
             (_%stores384916%_
              (let ((_g387296_ _%stores384898%_))
                (if (##structure-direct-instance-of? _g387296_ 'HashTable::t)
                    _g387296_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387296_))))))
        (gxc#__indexed-operations-stores-set!
         _%$obj384911%_
         _%stores384916%_))))
  (define gxc#__indexed-operations-queries-set!
    (lambda (_%$obj384872%_ _%queries384873%_)
      (let* ((_%$obj384882%_ _%$obj384872%_)
             (_%queries384887%_ _%queries384873%_))
        (##unchecked-structure-set!
         _%$obj384882%_
         _%queries384887%_
         '8
         '#f
         '#f))))
  (define gxc#indexed-operations-queries-set!
    (lambda (_%$obj384843%_ _%queries384844%_)
      (let* ((_%$obj384857%_
              (let ((_%val384854%_ _%$obj384843%_))
                (if (##structure-direct-instance-of?
                     _%val384854%_
                     'gxc#indexed-operations::t)
                    _%val384854%_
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
                         _%val384854%_))
                      '#!void))))
             (_%queries384862%_
              (let ((_g387297_ _%queries384844%_))
                (if (##structure-direct-instance-of? _g387297_ 'HashTable::t)
                    _g387297_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387297_))))))
        (gxc#__indexed-operations-queries-set!
         _%$obj384857%_
         _%queries384862%_))))
  (define gxc#__indexed-operations-result-operations-set!
    (lambda (_%$obj384818%_ _%result-operations384819%_)
      (let* ((_%$obj384828%_ _%$obj384818%_)
             (_%result-operations384833%_ _%result-operations384819%_))
        (##unchecked-structure-set!
         _%$obj384828%_
         _%result-operations384833%_
         '9
         '#f
         '#f))))
  (define gxc#indexed-operations-result-operations-set!
    (lambda (_%$obj384788%_ _%result-operations384790%_)
      (let* ((_%$obj384803%_
              (let ((_%val384800%_ _%$obj384788%_))
                (if (##structure-direct-instance-of?
                     _%val384800%_
                     'gxc#indexed-operations::t)
                    _%val384800%_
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
                         _%val384800%_))
                      '#!void))))
             (_%result-operations384808%_
              (let ((_g387298_ _%result-operations384790%_))
                (if (##structure-direct-instance-of? _g387298_ 'HashTable::t)
                    _g387298_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387298_))))))
        (gxc#__indexed-operations-result-operations-set!
         _%$obj384803%_
         _%result-operations384808%_))))
  (define gxc#__collect-indexed-operations
    (lambda (_%rules383104%_)
      (let ((_%rules383113%_ _%rules383104%_))
        (let ((_%calls383125%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%lengths383126%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%elements383127%_
               (let () (declare (not safe)) (make-hash-table-eq))))
          (for-each
           (lambda (_%rule383129%_)
             (let* ((_%$%rule383130383150%_ _%rule383129%_)
                    (_%$%else383132383158%_ (lambda () '#!void))
                    (_%$%K383134383217%_
                     (lambda (_%element383161%_ _%pred383162%_ _%kind383163%_)
                       (let* ((_%h383177%_ _%elements383127%_)
                              (_%key383180%_ _%kind383163%_)
                              (_%value383183%_
                               (cons _%pred383162%_
                                     (cons _%element383161%_ '())))
                              (_%key383205%_
                               (let ((_%owner383197%_ _%h383177%_)
                                     (_%candidate383199%_ _%key383180%_))
                                 _%candidate383199%_))
                              (_%value383215%_
                               (let ((_%owner383207%_ _%h383177%_)
                                     (_%candidate383209%_ _%value383183%_))
                                 _%candidate383209%_)))
                         (##fast-call
                          __hash-put!
                          _%h383177%_
                          _%key383205%_
                          _%value383215%_)))))
               (if (pair? _%$%rule383130383150%_)
                   (let ((_%$%tl383136383220%_ (##cdr _%$%rule383130383150%_)))
                     (if (pair? _%$%tl383136383220%_)
                         (let ((_%$%hd383137383223%_
                                (##car _%$%tl383136383220%_))
                               (_%$%tl383138383225%_
                                (##cdr _%$%tl383136383220%_)))
                           (if (pair? _%$%hd383137383223%_)
                               (let ((_%$%hd383141383228%_
                                      (##car _%$%hd383137383223%_))
                                     (_%$%tl383142383230%_
                                      (##cdr _%$%hd383137383223%_)))
                                 (if (##eq? _%$%hd383141383228%_
                                            'indexed-elements)
                                     (if (pair? _%$%tl383142383230%_)
                                         (let ((_%$%hd383143383233%_
                                                (##car _%$%tl383142383230%_))
                                               (_%$%tl383144383235%_
                                                (##cdr _%$%tl383142383230%_)))
                                           (let ((_%kind383238%_
                                                  _%$%hd383143383233%_))
                                             (if (pair? _%$%tl383144383235%_)
                                                 (let ((_%$%hd383145383240%_
                                                        (##car _%$%tl383144383235%_))
                                                       (_%$%tl383146383242%_
                                                        (##cdr _%$%tl383144383235%_)))
                                                   (let ((_%pred383245%_
                                                          _%$%hd383145383240%_))
                                                     (if (pair? _%$%tl383146383242%_)
                                                         (let ((_%$%hd383147383247%_
                                                                (##car _%$%tl383146383242%_))
                                                               (_%$%tl383148383249%_
                                                                (##cdr _%$%tl383146383242%_)))
                                                           (let ((_%element383252%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd383147383247%_))
                     (if (null? _%$%tl383148383249%_)
                         (if (pair? _%$%tl383138383225%_)
                             (let ((_%$%hd383139383254%_
                                    (##car _%$%tl383138383225%_))
                                   (_%$%tl383140383256%_
                                    (##cdr _%$%tl383138383225%_)))
                               (if (null? _%$%hd383139383254%_)
                                   (if (null? _%$%tl383140383256%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K383134383217%_
                                          _%element383252%_
                                          _%pred383245%_
                                          _%kind383238%_))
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
           (let* ((_%h383266%_ _%rules383113%_)
                  (_%key383269%_ 'indexed-elements)
                  (_%default383272%_ '())
                  (_%key383294%_
                   (let ((_%owner383286%_ _%h383266%_)
                         (_%candidate383288%_ _%key383269%_))
                     _%candidate383288%_)))
             (##fast-call
              __hash-ref__case1
              _%h383266%_
              _%key383294%_
              _%default383272%_)))
          (for-each
           (lambda (_%rule383296%_)
             (let* ((_%$%rule383297383317%_ _%rule383296%_)
                    (_%$%else383299383325%_ (lambda () '#!void))
                    (_%$%K383301383473%_
                     (lambda (_%kind383328%_
                              _%unchecked383329%_
                              _%name383330%_)
                       (let* ((_%spec383368%_
                               (let* ((_%h383342%_ _%elements383127%_)
                                      (_%key383345%_ _%kind383328%_)
                                      (_%key383366%_
                                       (let ((_%owner383358%_ _%h383342%_)
                                             (_%candidate383360%_
                                              _%key383345%_))
                                         _%candidate383360%_)))
                                 (##fast-call
                                  __hash-get
                                  _%h383342%_
                                  _%key383366%_)))
                              (_%h383376%_ _%lengths383126%_)
                              (_%key383379%_ _%name383330%_)
                              (_%value383442%_
                               (let* ((_%length383382%_ _%unchecked383329%_)
                                      (_%kind383385%_ _%kind383328%_)
                                      (_%predicate383388%_
                                       (if _%spec383368%_
                                           (car _%spec383368%_)
                                           '#f))
                                      (_%element383391%_
                                       (if _%spec383368%_
                                           (cadr _%spec383368%_)
                                           '#f))
                                      (_%literal-folder383394%_
                                       (let ()
                                         (##fast-call
                                          agetq__0
                                          _%name383330%_
                                          gxc#indexed-literal-folders)))
                                      (_%length383401%_
                                       (let ((_%val383398%_ _%length383382%_))
                                         (if (symbol? _%val383398%_)
                                             _%val383398%_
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
                                                  _%val383398%_))
                                               '#!void))))
                                      (_%kind383416%_
                                       (let ((_%val383413%_ _%kind383385%_))
                                         (if (symbol? _%val383413%_)
                                             _%val383413%_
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
                                                  _%val383413%_))
                                               '#!void))))
                                      (_%predicate383427%_
                                       (let ((_%val383419%_
                                              _%predicate383388%_))
                                         (if (or (not _%val383419%_)
                                                 (symbol? _%val383419%_))
                                             _%val383419%_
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
                                                  _%val383419%_))
                                               '#!void))))
                                      (_%element383438%_
                                       (let ((_%val383430%_ _%element383391%_))
                                         (if (or (not _%val383430%_)
                                                 (symbol? _%val383430%_))
                                             _%val383430%_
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
                                                  _%val383430%_))
                                               '#!void)))))
                                 (gxc#__make-indexed-family
                                  _%length383401%_
                                  _%kind383416%_
                                  _%predicate383427%_
                                  _%element383438%_
                                  _%literal-folder383394%_)))
                              (_%key383461%_
                               (let ((_%owner383453%_ _%h383376%_)
                                     (_%candidate383455%_ _%key383379%_))
                                 _%candidate383455%_))
                              (_%value383471%_
                               (let ((_%owner383463%_ _%h383376%_)
                                     (_%candidate383465%_ _%value383442%_))
                                 _%candidate383465%_)))
                         (##fast-call
                          __hash-put!
                          _%h383376%_
                          _%key383461%_
                          _%value383471%_)))))
               (if (pair? _%$%rule383297383317%_)
                   (let ((_%$%tl383303383476%_ (##cdr _%$%rule383297383317%_)))
                     (if (pair? _%$%tl383303383476%_)
                         (let ((_%$%hd383304383479%_
                                (##car _%$%tl383303383476%_))
                               (_%$%tl383305383481%_
                                (##cdr _%$%tl383303383476%_)))
                           (if (pair? _%$%hd383304383479%_)
                               (let ((_%$%hd383308383484%_
                                      (##car _%$%hd383304383479%_))
                                     (_%$%tl383309383486%_
                                      (##cdr _%$%hd383304383479%_)))
                                 (if (##eq? _%$%hd383308383484%_
                                            'indexed-length)
                                     (if (pair? _%$%tl383309383486%_)
                                         (let ((_%$%hd383310383489%_
                                                (##car _%$%tl383309383486%_))
                                               (_%$%tl383311383491%_
                                                (##cdr _%$%tl383309383486%_)))
                                           (let ((_%name383494%_
                                                  _%$%hd383310383489%_))
                                             (if (pair? _%$%tl383311383491%_)
                                                 (let ((_%$%hd383312383496%_
                                                        (##car _%$%tl383311383491%_))
                                                       (_%$%tl383313383498%_
                                                        (##cdr _%$%tl383311383491%_)))
                                                   (let ((_%unchecked383501%_
                                                          _%$%hd383312383496%_))
                                                     (if (pair? _%$%tl383313383498%_)
                                                         (let ((_%$%hd383314383503%_
                                                                (##car _%$%tl383313383498%_))
                                                               (_%$%tl383315383505%_
                                                                (##cdr _%$%tl383313383498%_)))
                                                           (let ((_%kind383508%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd383314383503%_))
                     (if (null? _%$%tl383315383505%_)
                         (if (pair? _%$%tl383305383481%_)
                             (let ((_%$%hd383306383510%_
                                    (##car _%$%tl383305383481%_))
                                   (_%$%tl383307383512%_
                                    (##cdr _%$%tl383305383481%_)))
                               (if (null? _%$%hd383306383510%_)
                                   (if (null? _%$%tl383307383512%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K383301383473%_
                                          _%kind383508%_
                                          _%unchecked383501%_
                                          _%name383494%_))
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
           (let* ((_%h383522%_ _%rules383113%_)
                  (_%key383525%_ 'indexed-length)
                  (_%default383528%_ '())
                  (_%key383550%_
                   (let ((_%owner383542%_ _%h383522%_)
                         (_%candidate383544%_ _%key383525%_))
                     _%candidate383544%_)))
             (##fast-call
              __hash-ref__case1
              _%h383522%_
              _%key383550%_
              _%default383528%_)))
          (for-each
           (lambda (_%rule383552%_)
             (let* ((_%$%rule383553383575%_ _%rule383552%_)
                    (_%$%else383555383583%_ (lambda () '#!void))
                    (_%$%K383557383712%_
                     (lambda (_%mode383586%_
                              _%length383587%_
                              _%unchecked383588%_
                              _%name383589%_)
                       (let ((_%$%family383590383628%_
                              (let* ((_%h383602%_ _%lengths383126%_)
                                     (_%key383605%_ _%length383587%_)
                                     (_%key383626%_
                                      (let ((_%owner383618%_ _%h383602%_)
                                            (_%candidate383620%_
                                             _%key383605%_))
                                        _%candidate383620%_)))
                                (##fast-call
                                 __hash-get
                                 _%h383602%_
                                 _%key383626%_))))
                         (if _%$%family383590383628%_
                             (let ((_%family383630%_ _%$%family383590383628%_))
                               (if (memq _%mode383586%_ '(ref set!))
                                   (let* ((_%h383639%_ _%calls383125%_)
                                          (_%key383642%_ _%name383589%_)
                                          (_%value383681%_
                                           (let* ((_%unchecked383645%_
                                                   _%unchecked383588%_)
                                                  (_%family383648%_
                                                   _%family383630%_)
                                                  (_%setter?383651%_
                                                   (eq? _%mode383586%_ 'set!))
                                                  (_%unchecked383658%_
                                                   (let ((_%val383655%_
                                                          _%unchecked383645%_))
                                                     (if (symbol? _%val383655%_)
                                                         _%val383655%_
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
                                                              _%val383655%_))
                                                           '#!void))))
                                                  (_%family383671%_
                                                   (let ((_%val383668%_
                                                          _%family383648%_))
                                                     (if (##structure-direct-instance-of?
                                                          _%val383668%_
                                                          'gxc#indexed-family::t)
                                                         _%val383668%_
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
                                                              _%val383668%_))
                                                           '#!void))))
                                                  (_%setter?383677%_
                                                   (let ((_%val383674%_
                                                          _%setter?383651%_))
                                                     _%val383674%_)))
                                             (gxc#__make-indexed-operation
                                              _%unchecked383658%_
                                              _%family383671%_
                                              _%setter?383677%_)))
                                          (_%key383700%_
                                           (let ((_%owner383692%_ _%h383639%_)
                                                 (_%candidate383694%_
                                                  _%key383642%_))
                                             _%candidate383694%_))
                                          (_%value383710%_
                                           (let ((_%owner383702%_ _%h383639%_)
                                                 (_%candidate383704%_
                                                  _%value383681%_))
                                             _%candidate383704%_)))
                                     (##fast-call
                                      __hash-put!
                                      _%h383639%_
                                      _%key383700%_
                                      _%value383710%_))
                                   '#!void))
                             '#f)))))
               (if (pair? _%$%rule383553383575%_)
                   (let ((_%$%tl383559383715%_ (##cdr _%$%rule383553383575%_)))
                     (if (pair? _%$%tl383559383715%_)
                         (let ((_%$%hd383560383718%_
                                (##car _%$%tl383559383715%_))
                               (_%$%tl383561383720%_
                                (##cdr _%$%tl383559383715%_)))
                           (if (pair? _%$%hd383560383718%_)
                               (let ((_%$%hd383564383723%_
                                      (##car _%$%hd383560383718%_))
                                     (_%$%tl383565383725%_
                                      (##cdr _%$%hd383560383718%_)))
                                 (if (##eq? _%$%hd383564383723%_
                                            'indexed-operation)
                                     (if (pair? _%$%tl383565383725%_)
                                         (let ((_%$%hd383566383728%_
                                                (##car _%$%tl383565383725%_))
                                               (_%$%tl383567383730%_
                                                (##cdr _%$%tl383565383725%_)))
                                           (let ((_%name383733%_
                                                  _%$%hd383566383728%_))
                                             (if (pair? _%$%tl383567383730%_)
                                                 (let ((_%$%hd383568383735%_
                                                        (##car _%$%tl383567383730%_))
                                                       (_%$%tl383569383737%_
                                                        (##cdr _%$%tl383567383730%_)))
                                                   (let ((_%unchecked383740%_
                                                          _%$%hd383568383735%_))
                                                     (if (pair? _%$%tl383569383737%_)
                                                         (let ((_%$%hd383570383742%_
                                                                (##car _%$%tl383569383737%_))
                                                               (_%$%tl383571383744%_
                                                                (##cdr _%$%tl383569383737%_)))
                                                           (let ((_%length383747%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd383570383742%_))
                     (if (pair? _%$%tl383571383744%_)
                         (let ((_%$%hd383572383749%_
                                (##car _%$%tl383571383744%_))
                               (_%$%tl383573383751%_
                                (##cdr _%$%tl383571383744%_)))
                           (let ((_%mode383754%_ _%$%hd383572383749%_))
                             (if (null? _%$%tl383573383751%_)
                                 (if (pair? _%$%tl383561383720%_)
                                     (let ((_%$%hd383562383756%_
                                            (##car _%$%tl383561383720%_))
                                           (_%$%tl383563383758%_
                                            (##cdr _%$%tl383561383720%_)))
                                       (if (null? _%$%hd383562383756%_)
                                           (if (null? _%$%tl383563383758%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%K383557383712%_
                                                  _%mode383754%_
                                                  _%length383747%_
                                                  _%unchecked383740%_
                                                  _%name383733%_))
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
           (let* ((_%h383768%_ _%rules383113%_)
                  (_%key383771%_ 'indexed-operation)
                  (_%default383774%_ '())
                  (_%key383796%_
                   (let ((_%owner383788%_ _%h383768%_)
                         (_%candidate383790%_ _%key383771%_))
                     _%candidate383790%_)))
             (##fast-call
              __hash-ref__case1
              _%h383768%_
              _%key383796%_
              _%default383774%_)))
          (let ((_%constructors383798%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%results383799%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%arguments383800%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%stores383801%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%store-relations383802%_ '())
                (_%queries383803%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%result-operations383804%_
                 (let () (declare (not safe)) (make-hash-table-eq))))
            (for-each
             (lambda (_%rule383806%_)
               (let* ((_%$%g383807383818%_ (cadr _%rule383806%_))
                      (_%$%E383809383822%_
                       (lambda ()
                         (let ()
                           (declare (not safe))
                           (error '"No clause matching"
                                  _%$%g383807383818%_
                                  '([_ op kind])))
                         '#!void))
                      (_%$%K383810383878%_
                       (lambda (_%kind383825%_ _%op383826%_)
                         (let* ((_%h383838%_ _%constructors383798%_)
                                (_%key383841%_ _%op383826%_)
                                (_%value383844%_ _%kind383825%_)
                                (_%key383866%_
                                 (let ((_%owner383858%_ _%h383838%_)
                                       (_%candidate383860%_ _%key383841%_))
                                   _%candidate383860%_))
                                (_%value383876%_
                                 (let ((_%owner383868%_ _%h383838%_)
                                       (_%candidate383870%_ _%value383844%_))
                                   _%candidate383870%_)))
                           (##fast-call
                            __hash-put!
                            _%h383838%_
                            _%key383866%_
                            _%value383876%_)))))
                 (if (pair? _%$%g383807383818%_)
                     (let ((_%$%tl383812383881%_ (##cdr _%$%g383807383818%_)))
                       (if (pair? _%$%tl383812383881%_)
                           (let ((_%$%hd383813383884%_
                                  (##car _%$%tl383812383881%_))
                                 (_%$%tl383814383886%_
                                  (##cdr _%$%tl383812383881%_)))
                             (let ((_%op383889%_ _%$%hd383813383884%_))
                               (if (pair? _%$%tl383814383886%_)
                                   (let ((_%$%hd383815383891%_
                                          (##car _%$%tl383814383886%_))
                                         (_%$%tl383816383893%_
                                          (##cdr _%$%tl383814383886%_)))
                                     (let ((_%kind383896%_
                                            _%$%hd383815383891%_))
                                       (if (null? _%$%tl383816383893%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%$%K383810383878%_
                                              _%kind383896%_
                                              _%op383889%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E383809383822%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E383809383822%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E383809383822%_))))
                     (let () (declare (not safe)) (_%$%E383809383822%_)))))
             (let* ((_%h383905%_ _%rules383113%_)
                    (_%key383908%_ 'indexed-constructor)
                    (_%default383911%_ '())
                    (_%key383933%_
                     (let ((_%owner383925%_ _%h383905%_)
                           (_%candidate383927%_ _%key383908%_))
                       _%candidate383927%_)))
               (##fast-call
                __hash-ref__case1
                _%h383905%_
                _%key383933%_
                _%default383911%_)))
            (for-each
             (lambda (_%rule383935%_)
               (let* ((_%$%g383936383947%_ (cadr _%rule383935%_))
                      (_%$%E383938383951%_
                       (lambda ()
                         (let ()
                           (declare (not safe))
                           (error '"No clause matching"
                                  _%$%g383936383947%_
                                  '([_ op relation])))
                         '#!void))
                      (_%$%K383939384006%_
                       (lambda (_%relation383954%_ _%op383955%_)
                         (let* ((_%h383966%_ _%result-operations383804%_)
                                (_%key383969%_ _%op383955%_)
                                (_%value383972%_ _%relation383954%_)
                                (_%key383994%_
                                 (let ((_%owner383986%_ _%h383966%_)
                                       (_%candidate383988%_ _%key383969%_))
                                   _%candidate383988%_))
                                (_%value384004%_
                                 (let ((_%owner383996%_ _%h383966%_)
                                       (_%candidate383998%_ _%value383972%_))
                                   _%candidate383998%_)))
                           (##fast-call
                            __hash-put!
                            _%h383966%_
                            _%key383994%_
                            _%value384004%_)))))
                 (if (pair? _%$%g383936383947%_)
                     (let ((_%$%tl383941384009%_ (##cdr _%$%g383936383947%_)))
                       (if (pair? _%$%tl383941384009%_)
                           (let ((_%$%hd383942384012%_
                                  (##car _%$%tl383941384009%_))
                                 (_%$%tl383943384014%_
                                  (##cdr _%$%tl383941384009%_)))
                             (let ((_%op384017%_ _%$%hd383942384012%_))
                               (if (pair? _%$%tl383943384014%_)
                                   (let ((_%$%hd383944384019%_
                                          (##car _%$%tl383943384014%_))
                                         (_%$%tl383945384021%_
                                          (##cdr _%$%tl383943384014%_)))
                                     (let ((_%relation384024%_
                                            _%$%hd383944384019%_))
                                       (if (null? _%$%tl383945384021%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%$%K383939384006%_
                                              _%relation384024%_
                                              _%op384017%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E383938383951%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E383938383951%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E383938383951%_))))
                     (let () (declare (not safe)) (_%$%E383938383951%_)))))
             (let* ((_%h384033%_ _%rules383113%_)
                    (_%key384036%_ 'result-operation)
                    (_%default384039%_ '())
                    (_%key384061%_
                     (let ((_%owner384053%_ _%h384033%_)
                           (_%candidate384055%_ _%key384036%_))
                       _%candidate384055%_)))
               (##fast-call
                __hash-ref__case1
                _%h384033%_
                _%key384061%_
                _%default384039%_)))
            (for-each
             (lambda (_%rule384063%_)
               (let* ((_%$%g384064384075%_ (cadr _%rule384063%_))
                      (_%$%E384066384079%_
                       (lambda ()
                         (let ()
                           (declare (not safe))
                           (error '"No clause matching"
                                  _%$%g384064384075%_
                                  '([_ op relation])))
                         '#!void))
                      (_%$%K384067384134%_
                       (lambda (_%relation384082%_ _%op384083%_)
                         (let* ((_%h384094%_ _%queries383803%_)
                                (_%key384097%_ _%op384083%_)
                                (_%value384100%_ _%relation384082%_)
                                (_%key384122%_
                                 (let ((_%owner384114%_ _%h384094%_)
                                       (_%candidate384116%_ _%key384097%_))
                                   _%candidate384116%_))
                                (_%value384132%_
                                 (let ((_%owner384124%_ _%h384094%_)
                                       (_%candidate384126%_ _%value384100%_))
                                   _%candidate384126%_)))
                           (##fast-call
                            __hash-put!
                            _%h384094%_
                            _%key384122%_
                            _%value384132%_)))))
                 (if (pair? _%$%g384064384075%_)
                     (let ((_%$%tl384069384137%_ (##cdr _%$%g384064384075%_)))
                       (if (pair? _%$%tl384069384137%_)
                           (let ((_%$%hd384070384140%_
                                  (##car _%$%tl384069384137%_))
                                 (_%$%tl384071384142%_
                                  (##cdr _%$%tl384069384137%_)))
                             (let ((_%op384145%_ _%$%hd384070384140%_))
                               (if (pair? _%$%tl384071384142%_)
                                   (let ((_%$%hd384072384147%_
                                          (##car _%$%tl384071384142%_))
                                         (_%$%tl384073384149%_
                                          (##cdr _%$%tl384071384142%_)))
                                     (let ((_%relation384152%_
                                            _%$%hd384072384147%_))
                                       (if (null? _%$%tl384073384149%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%$%K384067384134%_
                                              _%relation384152%_
                                              _%op384145%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E384066384079%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E384066384079%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E384066384079%_))))
                     (let () (declare (not safe)) (_%$%E384066384079%_)))))
             (let* ((_%h384161%_ _%rules383113%_)
                    (_%key384164%_ 'field-query)
                    (_%default384167%_ '())
                    (_%key384189%_
                     (let ((_%owner384181%_ _%h384161%_)
                           (_%candidate384183%_ _%key384164%_))
                       _%candidate384183%_)))
               (##fast-call
                __hash-ref__case1
                _%h384161%_
                _%key384189%_
                _%default384167%_)))
            (for-each
             (lambda (_%rule384191%_)
               (let* ((_%$%g384192384203%_ (cadr _%rule384191%_))
                      (_%$%E384194384207%_
                       (lambda ()
                         (let ()
                           (declare (not safe))
                           (error '"No clause matching"
                                  _%$%g384192384203%_
                                  '([_ op field])))
                         '#!void))
                      (_%$%K384195384292%_
                       (lambda (_%field384210%_ _%op384211%_)
                         (let* ((_%klass384244%_
                                 (let ((_%$%proc384212384214%_
                                        (let ()
                                          (##fast-call
                                           gxc#optimizer-lookup-type
                                           _%op384211%_))))
                                   (if _%$%proc384212384214%_
                                       (let* ((_%proc384216%_
                                               _%$%proc384212384214%_)
                                              (_%$%_384217384219%_
                                               (##structure-instance-of?
                                                _%proc384216%_
                                                'gxc#!primitive-lambda::t)))
                                         (if _%$%_384217384219%_
                                             (let* ((_%_384228%_
                                                     _%$%_384217384219%_)
                                                    (_%$%sig384230384232%_
                                                     (##structure-ref
                                                      _%proc384216%_
                                                      '2
                                                      gxc#!procedure::t
                                                      '#f)))
                                               (if _%$%sig384230384232%_
                                                   (let* ((_%sig384235%_
                                                           _%$%sig384230384232%_)
                                                          (_%$%args384237384239%_
                                                           (##unchecked-structure-ref
                                                            _%sig384235%_
                                                            '3
                                                            '#f
                                                            '#f)))
                                                     (if _%$%args384237384239%_
                                                         (let ((_%args384241%_
                                                                _%$%args384237384239%_))
                                                           (if (pair? _%args384241%_)
                                                               (let ((__tmp387332
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##car _%args384241%_)))
                         (##fast-call gxc#optimizer-lookup-class __tmp387332))
                       '#f))
                 '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#f))
                                             '#f))
                                       '#f)))
                                (_%h384252%_ _%stores383801%_)
                                (_%key384255%_ _%op384211%_)
                                (_%value384258%_
                                 (cons _%field384210%_ _%klass384244%_))
                                (_%key384280%_
                                 (let ((_%owner384272%_ _%h384252%_)
                                       (_%candidate384274%_ _%key384255%_))
                                   _%candidate384274%_))
                                (_%value384290%_
                                 (let ((_%owner384282%_ _%h384252%_)
                                       (_%candidate384284%_ _%value384258%_))
                                   _%candidate384284%_)))
                           (##fast-call
                            __hash-put!
                            _%h384252%_
                            _%key384280%_
                            _%value384290%_))
                         (if (memq _%field384210%_ _%store-relations383802%_)
                             '#!void
                             (set! _%store-relations383802%_
                                   (cons _%field384210%_
                                         _%store-relations383802%_))))))
                 (if (pair? _%$%g384192384203%_)
                     (let ((_%$%tl384197384295%_ (##cdr _%$%g384192384203%_)))
                       (if (pair? _%$%tl384197384295%_)
                           (let ((_%$%hd384198384298%_
                                  (##car _%$%tl384197384295%_))
                                 (_%$%tl384199384300%_
                                  (##cdr _%$%tl384197384295%_)))
                             (let ((_%op384303%_ _%$%hd384198384298%_))
                               (if (pair? _%$%tl384199384300%_)
                                   (let ((_%$%hd384200384305%_
                                          (##car _%$%tl384199384300%_))
                                         (_%$%tl384201384307%_
                                          (##cdr _%$%tl384199384300%_)))
                                     (let ((_%field384310%_
                                            _%$%hd384200384305%_))
                                       (if (null? _%$%tl384201384307%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%$%K384195384292%_
                                              _%field384310%_
                                              _%op384303%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E384194384207%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E384194384207%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E384194384207%_))))
                     (let () (declare (not safe)) (_%$%E384194384207%_)))))
             (let* ((_%h384319%_ _%rules383113%_)
                    (_%key384322%_ 'field-store)
                    (_%default384325%_ '())
                    (_%key384347%_
                     (let ((_%owner384339%_ _%h384319%_)
                           (_%candidate384341%_ _%key384322%_))
                       _%candidate384341%_)))
               (##fast-call
                __hash-ref__case1
                _%h384319%_
                _%key384347%_
                _%default384325%_)))
            (for-each
             (lambda (_%rule384349%_)
               (let* ((_%$%rule384350384370%_ _%rule384349%_)
                      (_%$%else384352384378%_ (lambda () '#!void))
                      (_%$%K384354384453%_
                       (lambda (_%pred384381%_ _%arity384382%_ _%proc384383%_)
                         (let* ((_%h384397%_ _%results383799%_)
                                (_%key384400%_ _%proc384383%_)
                                (_%update384407%_
                                 (lambda (_%$%g384402384404%_)
                                   (cons (cons _%arity384382%_ _%pred384381%_)
                                         _%$%g384402384404%_)))
                                (_%default384410%_ '())
                                (_%key384435%_
                                 (let ((_%owner384427%_ _%h384397%_)
                                       (_%candidate384429%_ _%key384400%_))
                                   _%candidate384429%_))
                                (_%update384451%_
                                 (let ((_%owner384437%_ _%h384397%_)
                                       (_%candidate384439%_ _%update384407%_))
                                   _%candidate384439%_)))
                           (##fast-call
                            __hash-update!__case1
                            _%h384397%_
                            _%key384435%_
                            _%update384451%_
                            _%default384410%_)))))
                 (if (pair? _%$%rule384350384370%_)
                     (let ((_%$%tl384356384456%_
                            (##cdr _%$%rule384350384370%_)))
                       (if (pair? _%$%tl384356384456%_)
                           (let ((_%$%hd384357384459%_
                                  (##car _%$%tl384356384456%_))
                                 (_%$%tl384358384461%_
                                  (##cdr _%$%tl384356384456%_)))
                             (if (pair? _%$%hd384357384459%_)
                                 (let ((_%$%hd384361384464%_
                                        (##car _%$%hd384357384459%_))
                                       (_%$%tl384362384466%_
                                        (##cdr _%$%hd384357384459%_)))
                                   (if (##eq? _%$%hd384361384464%_
                                              'result-predicate)
                                       (if (pair? _%$%tl384362384466%_)
                                           (let ((_%$%hd384363384469%_
                                                  (##car _%$%tl384362384466%_))
                                                 (_%$%tl384364384471%_
                                                  (##cdr _%$%tl384362384466%_)))
                                             (let ((_%proc384474%_
                                                    _%$%hd384363384469%_))
                                               (if (pair? _%$%tl384364384471%_)
                                                   (let ((_%$%hd384365384476%_
                                                          (##car _%$%tl384364384471%_))
                                                         (_%$%tl384366384478%_
                                                          (##cdr _%$%tl384364384471%_)))
                                                     (let ((_%arity384481%_
                                                            _%$%hd384365384476%_))
                                                       (if (pair? _%$%tl384366384478%_)
                                                           (let ((_%$%hd384367384483%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##car _%$%tl384366384478%_))
                         (_%$%tl384368384485%_ (##cdr _%$%tl384366384478%_)))
                     (let ((_%pred384488%_ _%$%hd384367384483%_))
                       (if (null? _%$%tl384368384485%_)
                           (if (pair? _%$%tl384358384461%_)
                               (let ((_%$%hd384359384490%_
                                      (##car _%$%tl384358384461%_))
                                     (_%$%tl384360384492%_
                                      (##cdr _%$%tl384358384461%_)))
                                 (if (null? _%$%hd384359384490%_)
                                     (if (null? _%$%tl384360384492%_)
                                         (let ()
                                           (declare (not safe))
                                           (_%$%K384354384453%_
                                            _%pred384488%_
                                            _%arity384481%_
                                            _%proc384474%_))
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
             (let* ((_%h384502%_ _%rules383113%_)
                    (_%key384505%_ 'result-predicate)
                    (_%default384508%_ '())
                    (_%key384530%_
                     (let ((_%owner384522%_ _%h384502%_)
                           (_%candidate384524%_ _%key384505%_))
                       _%candidate384524%_)))
               (##fast-call
                __hash-ref__case1
                _%h384502%_
                _%key384530%_
                _%default384508%_)))
            (for-each
             (lambda (_%rule384532%_)
               (let* ((_%$%rule384533384555%_ _%rule384532%_)
                      (_%$%else384535384563%_ (lambda () '#!void))
                      (_%$%K384537384639%_
                       (lambda (_%pred384566%_
                                _%position384567%_
                                _%arity384568%_
                                _%proc384569%_)
                         (let* ((_%h384583%_ _%arguments383800%_)
                                (_%key384586%_ _%proc384569%_)
                                (_%update384593%_
                                 (lambda (_%$%g384588384590%_)
                                   (cons (cons _%arity384568%_
                                               (cons _%position384567%_
                                                     (cons _%pred384566%_
                                                           '())))
                                         _%$%g384588384590%_)))
                                (_%default384596%_ '())
                                (_%key384621%_
                                 (let ((_%owner384613%_ _%h384583%_)
                                       (_%candidate384615%_ _%key384586%_))
                                   _%candidate384615%_))
                                (_%update384637%_
                                 (let ((_%owner384623%_ _%h384583%_)
                                       (_%candidate384625%_ _%update384593%_))
                                   _%candidate384625%_)))
                           (##fast-call
                            __hash-update!__case1
                            _%h384583%_
                            _%key384621%_
                            _%update384637%_
                            _%default384596%_)))))
                 (if (pair? _%$%rule384533384555%_)
                     (let ((_%$%tl384539384642%_
                            (##cdr _%$%rule384533384555%_)))
                       (if (pair? _%$%tl384539384642%_)
                           (let ((_%$%hd384540384645%_
                                  (##car _%$%tl384539384642%_))
                                 (_%$%tl384541384647%_
                                  (##cdr _%$%tl384539384642%_)))
                             (if (pair? _%$%hd384540384645%_)
                                 (let ((_%$%hd384544384650%_
                                        (##car _%$%hd384540384645%_))
                                       (_%$%tl384545384652%_
                                        (##cdr _%$%hd384540384645%_)))
                                   (if (##eq? _%$%hd384544384650%_
                                              'argument-predicate)
                                       (if (pair? _%$%tl384545384652%_)
                                           (let ((_%$%hd384546384655%_
                                                  (##car _%$%tl384545384652%_))
                                                 (_%$%tl384547384657%_
                                                  (##cdr _%$%tl384545384652%_)))
                                             (let ((_%proc384660%_
                                                    _%$%hd384546384655%_))
                                               (if (pair? _%$%tl384547384657%_)
                                                   (let ((_%$%hd384548384662%_
                                                          (##car _%$%tl384547384657%_))
                                                         (_%$%tl384549384664%_
                                                          (##cdr _%$%tl384547384657%_)))
                                                     (let ((_%arity384667%_
                                                            _%$%hd384548384662%_))
                                                       (if (pair? _%$%tl384549384664%_)
                                                           (let ((_%$%hd384550384669%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##car _%$%tl384549384664%_))
                         (_%$%tl384551384671%_ (##cdr _%$%tl384549384664%_)))
                     (let ((_%position384674%_ _%$%hd384550384669%_))
                       (if (pair? _%$%tl384551384671%_)
                           (let ((_%$%hd384552384676%_
                                  (##car _%$%tl384551384671%_))
                                 (_%$%tl384553384678%_
                                  (##cdr _%$%tl384551384671%_)))
                             (let ((_%pred384681%_ _%$%hd384552384676%_))
                               (if (null? _%$%tl384553384678%_)
                                   (if (pair? _%$%tl384541384647%_)
                                       (let ((_%$%hd384542384683%_
                                              (##car _%$%tl384541384647%_))
                                             (_%$%tl384543384685%_
                                              (##cdr _%$%tl384541384647%_)))
                                         (if (null? _%$%hd384542384683%_)
                                             (if (null? _%$%tl384543384685%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%K384537384639%_
                                                    _%pred384681%_
                                                    _%position384674%_
                                                    _%arity384667%_
                                                    _%proc384660%_))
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
             (let* ((_%h384695%_ _%rules383113%_)
                    (_%key384698%_ 'argument-predicate)
                    (_%default384701%_ '())
                    (_%key384723%_
                     (let ((_%owner384715%_ _%h384695%_)
                           (_%candidate384717%_ _%key384698%_))
                       _%candidate384717%_)))
               (##fast-call
                __hash-ref__case1
                _%h384695%_
                _%key384723%_
                _%default384701%_)))
            (let* ((_%calls384725%_ _%calls383125%_)
                   (_%lengths384728%_ _%lengths383126%_)
                   (_%constructors384731%_ _%constructors383798%_)
                   (_%results384734%_ _%results383799%_)
                   (_%arguments384737%_ _%arguments383800%_)
                   (_%stores384740%_ _%stores383801%_)
                   (_%store-relations384743%_ _%store-relations383802%_)
                   (_%queries384746%_ _%queries383803%_)
                   (_%result-operations384749%_ _%result-operations383804%_)
                   (_%calls384753%_ _%calls384725%_)
                   (_%lengths384766%_ _%lengths384728%_)
                   (_%constructors384769%_ _%constructors384731%_)
                   (_%results384772%_ _%results384734%_)
                   (_%arguments384775%_ _%arguments384737%_)
                   (_%stores384778%_ _%stores384740%_)
                   (_%queries384781%_ _%queries384746%_)
                   (_%result-operations384784%_ _%result-operations384749%_))
              (gxc#__make-indexed-operations
               _%calls384753%_
               _%lengths384766%_
               _%constructors384769%_
               _%results384772%_
               _%arguments384775%_
               _%stores384778%_
               _%store-relations384743%_
               _%queries384781%_
               _%result-operations384784%_)))))))
  (define gxc#collect-indexed-operations
    (lambda (_%rules383083%_)
      (let ((_%rules383092%_
             (let ((_g387299_ _%rules383083%_))
               (if (##structure-direct-instance-of? _g387299_ 'HashTable::t)
                   _g387299_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g387299_))))))
        (gxc#__collect-indexed-operations _%rules383092%_))))
  (define gxc#::find-proof-site::t
    (let ((__tmp387334 (list gxc#::find-code::t))
          (__tmp387333 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::find-proof-site::t
       '::find-proof-site
       __tmp387334
       '(indexed)
       __tmp387333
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
    (lambda (_%@@keywords383044%_ _%$%indexed383041383045%_)
      (let* ((_%indexed383048%_
              (if (eq? _%$%indexed383041383045%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'indexed:))
                  _%$%indexed383041383045%_))
             (_%indexed383058%_ _%indexed383048%_))
        (##structure gxc#::find-proof-site::t _%indexed383058%_))))
  (define gxc#__make-::find-proof-site__@
    (letrec ((_g387336_
              (lambda (_g387337_
                       #!optional
                       (_g387339_ '#!missing-argument)
                       #!rest
                       _g387338_)
                (if (##vector? _g387337_)
                    (let _g387340_ ((_g387342_ _g387339_) (_g387343_ #f))
                      (cond ((##not (##pair? _g387342_))
                             (##apply gxc#__make-::find-proof-site__%
                                      #f
                                      absent-value
                                      _g387339_))
                            ((##keyword? (##car _g387342_))
                             (let _g387341_ ((_g387342_ _g387342_)
                                             (_g387335_ absent-value))
                               (if (##pair? _g387342_)
                                   (let ((_g387344_ (##car _g387342_))
                                         (_g387345_ (##cdr _g387342_)))
                                     (cond ((##not (##pair? _g387345_))
                                            (##apply keyword-dispatch
                                                     _g387337_
                                                     _g387336_
                                                     _g387339_))
                                           ((and (##eq? _g387344_ 'indexed:)
                                                 (##eq? _g387335_
                                                        absent-value))
                                            (_g387341_
                                             (##cdr _g387345_)
                                             (##car _g387345_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g387337_
                                                     _g387336_
                                                     _g387339_))))
                                   (if _g387343_
                                       (begin
                                         (##set-cdr! _g387343_ '())
                                         (##apply gxc#__make-::find-proof-site__%
                                                  #f
                                                  _g387335_
                                                  _g387339_))
                                       (gxc#__make-::find-proof-site__%
                                        #f
                                        _g387335_)))))
                            ((or (##eq? (##car _g387342_) '#!key)
                                 (##eq? (##car _g387342_) '#!rest))
                             (##apply keyword-dispatch
                                      _g387337_
                                      _g387336_
                                      _g387339_))
                            (else (_g387340_ (##cdr _g387342_) _g387342_))))
                    (##apply gxc#__make-::find-proof-site__%
                             _g387337_
                             (symbolic-table-ref
                              _g387337_
                              'indexed:
                              absent-value)
                             (if (##eq? _g387339_ '#!missing-argument)
                                 _g387338_
                                 (##cons _g387339_ _g387338_)))))))
      _g387336_))
  (define gxc#__make-::find-proof-site
    (lambda _%$%args383042383080%_
      (gxc#__make-::find-proof-site__@ '#(indexed:) _%$%args383042383080%_)))
  (define gxc#make-::find-proof-site__%
    (lambda (_%@@keywords382998%_ _%$%indexed382995382999%_)
      (let* ((_%indexed383002%_
              (if (eq? _%$%indexed382995382999%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'indexed:))
                  _%$%indexed382995382999%_))
             (_%indexed383015%_
              (let ((_%val383012%_ _%indexed383002%_))
                (if (##structure-direct-instance-of?
                     _%val383012%_
                     'gxc#indexed-operations::t)
                    _%val383012%_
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
                         _%val383012%_))
                      '#!void)))))
        (gxc#__make-::find-proof-site__% '#f _%indexed383015%_))))
  (define gxc#make-::find-proof-site__@
    (letrec ((_g387347_
              (lambda (_g387348_
                       #!optional
                       (_g387350_ '#!missing-argument)
                       #!rest
                       _g387349_)
                (if (##vector? _g387348_)
                    (let _g387351_ ((_g387353_ _g387350_) (_g387354_ #f))
                      (cond ((##not (##pair? _g387353_))
                             (##apply gxc#make-::find-proof-site__%
                                      #f
                                      absent-value
                                      _g387350_))
                            ((##keyword? (##car _g387353_))
                             (let _g387352_ ((_g387353_ _g387353_)
                                             (_g387346_ absent-value))
                               (if (##pair? _g387353_)
                                   (let ((_g387355_ (##car _g387353_))
                                         (_g387356_ (##cdr _g387353_)))
                                     (cond ((##not (##pair? _g387356_))
                                            (##apply keyword-dispatch
                                                     _g387348_
                                                     _g387347_
                                                     _g387350_))
                                           ((and (##eq? _g387355_ 'indexed:)
                                                 (##eq? _g387346_
                                                        absent-value))
                                            (_g387352_
                                             (##cdr _g387356_)
                                             (##car _g387356_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g387348_
                                                     _g387347_
                                                     _g387350_))))
                                   (if _g387354_
                                       (begin
                                         (##set-cdr! _g387354_ '())
                                         (##apply gxc#make-::find-proof-site__%
                                                  #f
                                                  _g387346_
                                                  _g387350_))
                                       (gxc#make-::find-proof-site__%
                                        #f
                                        _g387346_)))))
                            ((or (##eq? (##car _g387353_) '#!key)
                                 (##eq? (##car _g387353_) '#!rest))
                             (##apply keyword-dispatch
                                      _g387348_
                                      _g387347_
                                      _g387350_))
                            (else (_g387351_ (##cdr _g387353_) _g387353_))))
                    (##apply gxc#make-::find-proof-site__%
                             _g387348_
                             (symbolic-table-ref
                              _g387348_
                              'indexed:
                              absent-value)
                             (if (##eq? _g387350_ '#!missing-argument)
                                 _g387349_
                                 (##cons _g387350_ _g387349_)))))))
      _g387347_))
  (define gxc#make-::find-proof-site
    (lambda _%$%args382996383037%_
      (gxc#make-::find-proof-site__@ '#(indexed:) _%$%args382996383037%_)))
  (define gxc#__::find-proof-site-indexed-set!
    (lambda (_%$obj382969%_ _%indexed382970%_)
      (let* ((_%$obj382979%_ _%$obj382969%_)
             (_%indexed382984%_ _%indexed382970%_))
        (##unchecked-structure-set!
         _%$obj382979%_
         _%indexed382984%_
         '1
         '#f
         '#f))))
  (define gxc#::find-proof-site-indexed-set!
    (lambda (_%$obj382936%_ _%indexed382938%_)
      (let* ((_%$obj382951%_
              (let ((_%val382948%_ _%$obj382936%_))
                (if (##structure-direct-instance-of?
                     _%val382948%_
                     'gxc#::find-proof-site::t)
                    _%val382948%_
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
                         _%val382948%_))
                      '#!void))))
             (_%indexed382959%_
              (let ((_%val382956%_ _%indexed382938%_))
                (if (##structure-direct-instance-of?
                     _%val382956%_
                     'gxc#indexed-operations::t)
                    _%val382956%_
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
                         _%val382956%_))
                      '#!void)))))
        (gxc#__::find-proof-site-indexed-set!
         _%$obj382951%_
         _%indexed382959%_))))
  (define gxc#::find-proof-site-bind-methods!
    (let ((__tmp387357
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
      (##fast-call make-atomic-promise __tmp387357)))
  (define gxc#__apply-find-proof-site__%
    (lambda (_%@@keywords382877%_ _%$%indexed382874382878%_ _%stx382879%_)
      (let* ((_%indexed382881%_
              (if (eq? _%$%indexed382874382878%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'indexed:))
                  _%$%indexed382874382878%_))
             (_%indexed382891%_ _%indexed382881%_))
        (force gxc#::find-proof-site-bind-methods!)
        (let* ((_%self382917%_
                (let* ((_%indexed382903%_ _%indexed382891%_)
                       (_%indexed382910%_
                        (let ((_%val382907%_ _%indexed382903%_))
                          _%val382907%_)))
                  (gxc#__make-::find-proof-site__% '#f _%indexed382910%_)))
               (__tmp387358
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self382917%_
                     _%stx382879%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp387358
           gxc#current-compile-method
           _%self382917%_)))))
  (define gxc#__apply-find-proof-site__@
    (letrec ((_g387360_
              (lambda (_g387361_
                       #!optional
                       (_g387363_ '#!missing-argument)
                       #!rest
                       _g387362_)
                (if (##vector? _g387361_)
                    (let _g387364_ ((_g387366_ _g387363_) (_g387367_ #f))
                      (cond ((##not (##pair? _g387366_))
                             (##apply gxc#__apply-find-proof-site__%
                                      #f
                                      absent-value
                                      _g387363_))
                            ((##keyword? (##car _g387366_))
                             (let _g387365_ ((_g387366_ _g387366_)
                                             (_g387359_ absent-value))
                               (if (##pair? _g387366_)
                                   (let ((_g387368_ (##car _g387366_))
                                         (_g387369_ (##cdr _g387366_)))
                                     (cond ((##not (##pair? _g387369_))
                                            (##apply keyword-dispatch
                                                     _g387361_
                                                     _g387360_
                                                     _g387363_))
                                           ((and (##eq? _g387368_ 'indexed:)
                                                 (##eq? _g387359_
                                                        absent-value))
                                            (_g387365_
                                             (##cdr _g387369_)
                                             (##car _g387369_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g387361_
                                                     _g387360_
                                                     _g387363_))))
                                   (if _g387367_
                                       (begin
                                         (##set-cdr! _g387367_ '())
                                         (##apply gxc#__apply-find-proof-site__%
                                                  #f
                                                  _g387359_
                                                  _g387363_))
                                       (gxc#__apply-find-proof-site__%
                                        #f
                                        _g387359_)))))
                            ((or (##eq? (##car _g387366_) '#!key)
                                 (##eq? (##car _g387366_) '#!rest))
                             (##apply keyword-dispatch
                                      _g387361_
                                      _g387360_
                                      _g387363_))
                            (else (_g387364_ (##cdr _g387366_) _g387366_))))
                    (##apply gxc#__apply-find-proof-site__%
                             _g387361_
                             (symbolic-table-ref
                              _g387361_
                              'indexed:
                              absent-value)
                             (if (##eq? _g387363_ '#!missing-argument)
                                 _g387362_
                                 (##cons _g387363_ _g387362_)))))))
      _g387360_))
  (define gxc#__apply-find-proof-site
    (lambda _%$%args382875382932%_
      (gxc#__apply-find-proof-site__@ '#(indexed:) _%$%args382875382932%_)))
  (define gxc#apply-find-proof-site__%
    (lambda (_%@@keywords382830%_ _%$%indexed382827382831%_ _%stx382832%_)
      (let* ((_%indexed382835%_
              (if (eq? _%$%indexed382827382831%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'indexed:))
                  _%$%indexed382827382831%_))
             (_%indexed382848%_
              (let ((_%val382845%_ _%indexed382835%_))
                (if (##structure-direct-instance-of?
                     _%val382845%_
                     'gxc#indexed-operations::t)
                    _%val382845%_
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
                         _%val382845%_))
                      '#!void)))))
        (gxc#__apply-find-proof-site__% '#f _%indexed382848%_ _%stx382832%_))))
  (define gxc#apply-find-proof-site__@
    (letrec ((_g387371_
              (lambda (_g387372_
                       #!optional
                       (_g387374_ '#!missing-argument)
                       #!rest
                       _g387373_)
                (if (##vector? _g387372_)
                    (let _g387375_ ((_g387377_ _g387374_) (_g387378_ #f))
                      (cond ((##not (##pair? _g387377_))
                             (##apply gxc#apply-find-proof-site__%
                                      #f
                                      absent-value
                                      _g387374_))
                            ((##keyword? (##car _g387377_))
                             (let _g387376_ ((_g387377_ _g387377_)
                                             (_g387370_ absent-value))
                               (if (##pair? _g387377_)
                                   (let ((_g387379_ (##car _g387377_))
                                         (_g387380_ (##cdr _g387377_)))
                                     (cond ((##not (##pair? _g387380_))
                                            (##apply keyword-dispatch
                                                     _g387372_
                                                     _g387371_
                                                     _g387374_))
                                           ((and (##eq? _g387379_ 'indexed:)
                                                 (##eq? _g387370_
                                                        absent-value))
                                            (_g387376_
                                             (##cdr _g387380_)
                                             (##car _g387380_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g387372_
                                                     _g387371_
                                                     _g387374_))))
                                   (if _g387378_
                                       (begin
                                         (##set-cdr! _g387378_ '())
                                         (##apply gxc#apply-find-proof-site__%
                                                  #f
                                                  _g387370_
                                                  _g387374_))
                                       (gxc#apply-find-proof-site__%
                                        #f
                                        _g387370_)))))
                            ((or (##eq? (##car _g387377_) '#!key)
                                 (##eq? (##car _g387377_) '#!rest))
                             (##apply keyword-dispatch
                                      _g387372_
                                      _g387371_
                                      _g387374_))
                            (else (_g387375_ (##cdr _g387377_) _g387377_))))
                    (##apply gxc#apply-find-proof-site__%
                             _g387372_
                             (symbolic-table-ref
                              _g387372_
                              'indexed:
                              absent-value)
                             (if (##eq? _g387374_ '#!missing-argument)
                                 _g387373_
                                 (##cons _g387374_ _g387373_)))))))
      _g387371_))
  (define gxc#apply-find-proof-site
    (lambda _%$%args382828382870%_
      (gxc#apply-find-proof-site__@ '#(indexed:) _%$%args382828382870%_)))
  (define gxc#element-union-operation?
    (lambda (_%name382779%_)
      (let ((_%rules382781%_
             (##structure-ref
              (let ()
                (declare (not safe))
                (gxc#current-compile-optimizer-info))
              '9
              gxc#optimizer-info::t
              '#f)))
        (let ((__tmp387382
               (lambda (_%rule382785%_)
                 (let ((_%head382787%_ (cadr _%rule382785%_)))
                   (if (eq? (cadr _%head382787%_) 'call-result)
                       (memq 'element-union (cddr _%head382787%_))
                       '#f))))
              (__tmp387381
               (let* ((_%h382796%_ _%rules382781%_)
                      (_%key382799%_ _%name382779%_)
                      (_%default382802%_ '())
                      (_%key382824%_
                       (let ((_%owner382816%_ _%h382796%_)
                             (_%candidate382818%_ _%key382799%_))
                         _%candidate382818%_)))
                 (##fast-call
                  __hash-ref__case1
                  _%h382796%_
                  _%key382824%_
                  _%default382802%_))))
          (##fast-call ormap__0 __tmp387382 __tmp387381)))))
  (define gxc#__find-indexed-operation-ref%
    (lambda (_%self382547%_ _%stx382548%_)
      (let* ((_%self382557%_ _%self382547%_)
             (_%$%g382569382582%_
              (lambda (_%$%g382570382579%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g382570382579%_))))
             (_%$%g382568382776%_
              (lambda (_%$%g382570382585%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g382570382585%_))
                    (let ((_%$%e382572382587%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g382570382585%_))))
                      (let ((_%$%hd382573382590%_ (##car _%$%e382572382587%_))
                            (_%$%tl382574382592%_ (##cdr _%$%e382572382587%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl382574382592%_))
                            (let ((_%$%e382575382595%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl382574382592%_))))
                              (let ((_%$%hd382576382598%_
                                     (##car _%$%e382575382595%_))
                                    (_%$%tl382577382600%_
                                     (##cdr _%$%e382575382595%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl382577382600%_))
                                    (let ((_%ops382615%_
                                           (##unchecked-structure-ref
                                            _%self382557%_
                                            '1
                                            '#f
                                            '#f))
                                          (_%name382618%_
                                           (let ()
                                             (##fast-call
                                              gxc#identifier-symbol
                                              _%$%hd382576382598%_))))
                                      (let ((_%$e382651%_
                                             (let* ((_%h382625%_
                                                     (##unchecked-structure-ref
                                                      _%ops382615%_
                                                      '1
                                                      '#f
                                                      '#f))
                                                    (_%key382628%_
                                                     _%name382618%_)
                                                    (_%key382649%_
                                                     (let ((_%owner382641%_
                                                            _%h382625%_)
                                                           (_%candidate382643%_
                                                            _%key382628%_))
                                                       _%candidate382643%_)))
                                               (##fast-call
                                                __hash-get
                                                _%h382625%_
                                                _%key382649%_))))
                                        (if _%$e382651%_
                                            _%$e382651%_
                                            (let ((_%$e382686%_
                                                   (let* ((_%h382660%_
                                                           (##unchecked-structure-ref
                                                            _%ops382615%_
                                                            '6
                                                            '#f
                                                            '#f))
                                                          (_%key382663%_
                                                           _%name382618%_)
                                                          (_%key382684%_
                                                           (let ((_%owner382676%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%h382660%_)
                         (_%candidate382678%_ _%key382663%_))
                     _%candidate382678%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      __hash-get
                                                      _%h382660%_
                                                      _%key382684%_))))
                                              (if _%$e382686%_
                                                  _%$e382686%_
                                                  (let ((_%$e382721%_
                                                         (let* ((_%h382695%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##unchecked-structure-ref _%ops382615%_ '5 '#f '#f))
                        (_%key382698%_ _%name382618%_)
                        (_%key382719%_
                         (let ((_%owner382711%_ _%h382695%_)
                               (_%candidate382713%_ _%key382698%_))
                           _%candidate382713%_)))
                   (##fast-call __hash-get _%h382695%_ _%key382719%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if _%$e382721%_
                                                        _%$e382721%_
                                                        (let ((_%$e382724%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call
                          gxc#structural-rule
                          _%name382618%_
                          '(element-arguments traversal-arguments)))))
                  (if _%$e382724%_
                      _%$e382724%_
                      (let ((_%$e382727%_
                             (let ()
                               (##fast-call
                                gxc#structural-rule
                                _%name382618%_
                                'unchecked-entry))))
                        (if _%$e382727%_
                            _%$e382727%_
                            (let ((_%$e382730%_
                                   (let ()
                                     (##fast-call
                                      gxc#structural-rule
                                      _%name382618%_
                                      'lookup-entry))))
                              (if _%$e382730%_
                                  _%$e382730%_
                                  (let ((_%$e382733%_
                                         (let ()
                                           (##fast-call
                                            gxc#structural-rule
                                            _%name382618%_
                                            'project-path))))
                                    (if _%$e382733%_
                                        _%$e382733%_
                                        (let ((_%$e382736%_
                                               (gxc#element-union-operation?
                                                _%name382618%_)))
                                          (if _%$e382736%_
                                              _%$e382736%_
                                              (let* ((_%h382750%_
                                                      (##structure-ref
                                                       (let ()
                                                         (declare (not safe))
                                                         (gxc#current-compile-optimizer-info))
                                                       '13
                                                       gxc#optimizer-info::t
                                                       '#f))
                                                     (_%key382753%_
                                                      _%name382618%_)
                                                     (_%key382774%_
                                                      (let ((_%owner382766%_
                                                             _%h382750%_)
                                                            (_%candidate382768%_
                                                             _%key382753%_))
                                                        _%candidate382768%_)))
                                                (##fast-call
                                                 __hash-get
                                                 _%h382750%_
                                                 _%key382774%_)))))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g382569382582%_
                                       _%$%g382570382585%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g382569382582%_ _%$%g382570382585%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g382569382582%_ _%$%g382570382585%_))))))
        (declare (not safe))
        (_%$%g382568382776%_ _%stx382548%_))))
  (define gxc#find-indexed-operation-ref%
    (lambda (_%self382525%_ _%stx382526%_)
      (let ((_%self382535%_ _%self382525%_))
        (gxc#__find-indexed-operation-ref% _%self382535%_ _%stx382526%_))))
  (define gxc#find-proof-annotation%
    (lambda (_%self382452%_ _%stx382453%_)
      (let* ((_%$%g382455382472%_
              (lambda (_%$%g382456382469%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g382456382469%_))))
             (_%$%g382454382522%_
              (lambda (_%$%g382456382475%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g382456382475%_))
                    (let ((_%$%e382459382477%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g382456382475%_))))
                      (let ((_%$%hd382460382480%_ (##car _%$%e382459382477%_))
                            (_%$%tl382461382482%_ (##cdr _%$%e382459382477%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl382461382482%_))
                            (let ((_%$%e382462382485%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl382461382482%_))))
                              (let ((_%$%hd382463382488%_
                                     (##car _%$%e382462382485%_))
                                    (_%$%tl382464382490%_
                                     (##cdr _%$%e382462382485%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl382464382490%_))
                                    (let ((_%$%e382465382493%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl382464382490%_))))
                                      (let ((_%$%hd382466382496%_
                                             (##car _%$%e382465382493%_))
                                            (_%$%tl382467382498%_
                                             (##cdr _%$%e382465382493%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl382467382498%_))
                                            (let* ((_%tag382517%_
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd382463382488%_))
                                                        (let ()
                                                          (##fast-call
                                                           gxc#stx-car-e
                                                           _%$%hd382463382488%_))
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd382463382488%_))))
                                                   (_%$e382519%_
                                                    (memq _%tag382517%_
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
                                              (if _%$e382519%_
                                                  _%$e382519%_
                                                  (let ()
                                                    (##fast-call
                                                     gxc#compile-e__1
                                                     _%self382452%_
                                                     _%$%hd382466382496%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g382455382472%_
                                               _%$%g382456382475%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g382455382472%_
                                       _%$%g382456382475%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g382455382472%_ _%$%g382456382475%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g382455382472%_ _%$%g382456382475%_))))))
        (declare (not safe))
        (_%$%g382454382522%_ _%stx382453%_))))
  (define gxc#::proof-context::t
    (let ((__tmp387383
           (list gxc#::basic-xform-expression::t
                 gxc#::identity-special-form::t)))
      (##fast-call
       make-class-type
       'gxc#::proof-context::t
       '::proof-context
       __tmp387383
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
    (lambda (_%@@keywords382339%_
             _%$%facts382326382340%_
             _%$%refinement382327382342%_
             _%$%projections382328382344%_
             _%$%rules382329382346%_
             _%$%rewrite?382330382348%_
             _%$%effects382331382350%_
             _%$%split382332382352%_
             _%$%indexed382333382354%_
             _%$%predicates382334382356%_
             _%$%operations382335382358%_
             _%$%nominal-predicates382336382360%_)
      (let* ((_%facts382363%_
              (if (eq? _%$%facts382326382340%_ absent-value)
                  '#f
                  _%$%facts382326382340%_))
             (_%refinement382365%_
              (if (eq? _%$%refinement382327382342%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'refinement:))
                  _%$%refinement382327382342%_))
             (_%projections382367%_
              (if (eq? _%$%projections382328382344%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'projections:))
                  _%$%projections382328382344%_))
             (_%rules382369%_
              (if (eq? _%$%rules382329382346%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rules:))
                  _%$%rules382329382346%_))
             (_%rewrite?382371%_
              (if (eq? _%$%rewrite?382330382348%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rewrite?:))
                  _%$%rewrite?382330382348%_))
             (_%effects382373%_
              (if (eq? _%$%effects382331382350%_ absent-value)
                  '#f
                  _%$%effects382331382350%_))
             (_%split382375%_
              (if (eq? _%$%split382332382352%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'split:))
                  _%$%split382332382352%_))
             (_%indexed382377%_
              (if (eq? _%$%indexed382333382354%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'indexed:))
                  _%$%indexed382333382354%_))
             (_%predicates382379%_
              (if (eq? _%$%predicates382334382356%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'predicates:))
                  _%$%predicates382334382356%_))
             (_%operations382381%_
              (if (eq? _%$%operations382335382358%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'operations:))
                  _%$%operations382335382358%_))
             (_%nominal-predicates382383%_
              (if (eq? _%$%nominal-predicates382336382360%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument"
                           'nominal-predicates:))
                  _%$%nominal-predicates382336382360%_))
             (_%refinement382403%_ _%refinement382365%_)
             (_%projections382408%_ _%projections382367%_)
             (_%rules382411%_ _%rules382369%_)
             (_%rewrite?382414%_ _%rewrite?382371%_)
             (_%split382417%_ _%split382375%_)
             (_%indexed382420%_ _%indexed382377%_)
             (_%predicates382423%_ _%predicates382379%_)
             (_%operations382426%_ _%operations382381%_)
             (_%nominal-predicates382429%_ _%nominal-predicates382383%_))
        (##structure
         gxc#::proof-context::t
         _%facts382363%_
         _%refinement382403%_
         _%projections382408%_
         _%rules382411%_
         _%rewrite?382414%_
         _%effects382373%_
         _%split382417%_
         _%indexed382420%_
         _%predicates382423%_
         _%operations382426%_
         _%nominal-predicates382429%_))))
  (define gxc#__make-::proof-context__@
    (letrec ((_g387395_
              (lambda (_g387396_
                       #!optional
                       (_g387398_ '#!missing-argument)
                       #!rest
                       _g387397_)
                (if (##vector? _g387396_)
                    (let _g387399_ ((_g387401_ _g387398_) (_g387402_ #f))
                      (cond ((##not (##pair? _g387401_))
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
                                      _g387398_))
                            ((##keyword? (##car _g387401_))
                             (let _g387400_ ((_g387401_ _g387401_)
                                             (_g387384_ absent-value)
                                             (_g387385_ absent-value)
                                             (_g387386_ absent-value)
                                             (_g387387_ absent-value)
                                             (_g387388_ absent-value)
                                             (_g387389_ absent-value)
                                             (_g387390_ absent-value)
                                             (_g387391_ absent-value)
                                             (_g387392_ absent-value)
                                             (_g387393_ absent-value)
                                             (_g387394_ absent-value))
                               (if (##pair? _g387401_)
                                   (let ((_g387403_ (##car _g387401_))
                                         (_g387404_ (##cdr _g387401_)))
                                     (cond ((##not (##pair? _g387404_))
                                            (##apply keyword-dispatch
                                                     _g387396_
                                                     _g387395_
                                                     _g387398_))
                                           ((and (##eq? _g387403_ 'facts:)
                                                 (##eq? _g387384_
                                                        absent-value))
                                            (_g387400_
                                             (##cdr _g387404_)
                                             (##car _g387404_)
                                             _g387385_
                                             _g387386_
                                             _g387387_
                                             _g387388_
                                             _g387389_
                                             _g387390_
                                             _g387391_
                                             _g387392_
                                             _g387393_
                                             _g387394_))
                                           ((and (##eq? _g387403_ 'refinement:)
                                                 (##eq? _g387385_
                                                        absent-value))
                                            (_g387400_
                                             (##cdr _g387404_)
                                             _g387384_
                                             (##car _g387404_)
                                             _g387386_
                                             _g387387_
                                             _g387388_
                                             _g387389_
                                             _g387390_
                                             _g387391_
                                             _g387392_
                                             _g387393_
                                             _g387394_))
                                           ((and (##eq? _g387403_
                                                        'projections:)
                                                 (##eq? _g387386_
                                                        absent-value))
                                            (_g387400_
                                             (##cdr _g387404_)
                                             _g387384_
                                             _g387385_
                                             (##car _g387404_)
                                             _g387387_
                                             _g387388_
                                             _g387389_
                                             _g387390_
                                             _g387391_
                                             _g387392_
                                             _g387393_
                                             _g387394_))
                                           ((and (##eq? _g387403_ 'rules:)
                                                 (##eq? _g387387_
                                                        absent-value))
                                            (_g387400_
                                             (##cdr _g387404_)
                                             _g387384_
                                             _g387385_
                                             _g387386_
                                             (##car _g387404_)
                                             _g387388_
                                             _g387389_
                                             _g387390_
                                             _g387391_
                                             _g387392_
                                             _g387393_
                                             _g387394_))
                                           ((and (##eq? _g387403_ 'rewrite?:)
                                                 (##eq? _g387388_
                                                        absent-value))
                                            (_g387400_
                                             (##cdr _g387404_)
                                             _g387384_
                                             _g387385_
                                             _g387386_
                                             _g387387_
                                             (##car _g387404_)
                                             _g387389_
                                             _g387390_
                                             _g387391_
                                             _g387392_
                                             _g387393_
                                             _g387394_))
                                           ((and (##eq? _g387403_ 'effects:)
                                                 (##eq? _g387389_
                                                        absent-value))
                                            (_g387400_
                                             (##cdr _g387404_)
                                             _g387384_
                                             _g387385_
                                             _g387386_
                                             _g387387_
                                             _g387388_
                                             (##car _g387404_)
                                             _g387390_
                                             _g387391_
                                             _g387392_
                                             _g387393_
                                             _g387394_))
                                           ((and (##eq? _g387403_ 'split:)
                                                 (##eq? _g387390_
                                                        absent-value))
                                            (_g387400_
                                             (##cdr _g387404_)
                                             _g387384_
                                             _g387385_
                                             _g387386_
                                             _g387387_
                                             _g387388_
                                             _g387389_
                                             (##car _g387404_)
                                             _g387391_
                                             _g387392_
                                             _g387393_
                                             _g387394_))
                                           ((and (##eq? _g387403_ 'indexed:)
                                                 (##eq? _g387391_
                                                        absent-value))
                                            (_g387400_
                                             (##cdr _g387404_)
                                             _g387384_
                                             _g387385_
                                             _g387386_
                                             _g387387_
                                             _g387388_
                                             _g387389_
                                             _g387390_
                                             (##car _g387404_)
                                             _g387392_
                                             _g387393_
                                             _g387394_))
                                           ((and (##eq? _g387403_ 'predicates:)
                                                 (##eq? _g387392_
                                                        absent-value))
                                            (_g387400_
                                             (##cdr _g387404_)
                                             _g387384_
                                             _g387385_
                                             _g387386_
                                             _g387387_
                                             _g387388_
                                             _g387389_
                                             _g387390_
                                             _g387391_
                                             (##car _g387404_)
                                             _g387393_
                                             _g387394_))
                                           ((and (##eq? _g387403_ 'operations:)
                                                 (##eq? _g387393_
                                                        absent-value))
                                            (_g387400_
                                             (##cdr _g387404_)
                                             _g387384_
                                             _g387385_
                                             _g387386_
                                             _g387387_
                                             _g387388_
                                             _g387389_
                                             _g387390_
                                             _g387391_
                                             _g387392_
                                             (##car _g387404_)
                                             _g387394_))
                                           ((and (##eq? _g387403_
                                                        'nominal-predicates:)
                                                 (##eq? _g387394_
                                                        absent-value))
                                            (_g387400_
                                             (##cdr _g387404_)
                                             _g387384_
                                             _g387385_
                                             _g387386_
                                             _g387387_
                                             _g387388_
                                             _g387389_
                                             _g387390_
                                             _g387391_
                                             _g387392_
                                             _g387393_
                                             (##car _g387404_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g387396_
                                                     _g387395_
                                                     _g387398_))))
                                   (if _g387402_
                                       (begin
                                         (##set-cdr! _g387402_ '())
                                         (##apply gxc#__make-::proof-context__%
                                                  #f
                                                  _g387384_
                                                  _g387385_
                                                  _g387386_
                                                  _g387387_
                                                  _g387388_
                                                  _g387389_
                                                  _g387390_
                                                  _g387391_
                                                  _g387392_
                                                  _g387393_
                                                  _g387394_
                                                  _g387398_))
                                       (gxc#__make-::proof-context__%
                                        #f
                                        _g387384_
                                        _g387385_
                                        _g387386_
                                        _g387387_
                                        _g387388_
                                        _g387389_
                                        _g387390_
                                        _g387391_
                                        _g387392_
                                        _g387393_
                                        _g387394_)))))
                            ((or (##eq? (##car _g387401_) '#!key)
                                 (##eq? (##car _g387401_) '#!rest))
                             (##apply keyword-dispatch
                                      _g387396_
                                      _g387395_
                                      _g387398_))
                            (else (_g387399_ (##cdr _g387401_) _g387401_))))
                    (##apply gxc#__make-::proof-context__%
                             _g387396_
                             (symbolic-table-ref
                              _g387396_
                              'facts:
                              absent-value)
                             (symbolic-table-ref
                              _g387396_
                              'refinement:
                              absent-value)
                             (symbolic-table-ref
                              _g387396_
                              'projections:
                              absent-value)
                             (symbolic-table-ref
                              _g387396_
                              'rules:
                              absent-value)
                             (symbolic-table-ref
                              _g387396_
                              'rewrite?:
                              absent-value)
                             (symbolic-table-ref
                              _g387396_
                              'effects:
                              absent-value)
                             (symbolic-table-ref
                              _g387396_
                              'split:
                              absent-value)
                             (symbolic-table-ref
                              _g387396_
                              'indexed:
                              absent-value)
                             (symbolic-table-ref
                              _g387396_
                              'predicates:
                              absent-value)
                             (symbolic-table-ref
                              _g387396_
                              'operations:
                              absent-value)
                             (symbolic-table-ref
                              _g387396_
                              'nominal-predicates:
                              absent-value)
                             (if (##eq? _g387398_ '#!missing-argument)
                                 _g387397_
                                 (##cons _g387398_ _g387397_)))))))
      _g387395_))
  (define gxc#__make-::proof-context
    (lambda _%$%args382337382449%_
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
       _%$%args382337382449%_)))
  (define gxc#make-::proof-context__%
    (lambda (_%@@keywords382192%_
             _%$%facts382179382193%_
             _%$%refinement382180382195%_
             _%$%projections382181382197%_
             _%$%rules382182382199%_
             _%$%rewrite?382183382201%_
             _%$%effects382184382203%_
             _%$%split382185382205%_
             _%$%indexed382186382207%_
             _%$%predicates382187382209%_
             _%$%operations382188382211%_
             _%$%nominal-predicates382189382213%_)
      (let* ((_%facts382216%_
              (if (eq? _%$%facts382179382193%_ absent-value)
                  '#f
                  _%$%facts382179382193%_))
             (_%refinement382219%_
              (if (eq? _%$%refinement382180382195%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'refinement:))
                  _%$%refinement382180382195%_))
             (_%projections382221%_
              (if (eq? _%$%projections382181382197%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'projections:))
                  _%$%projections382181382197%_))
             (_%rules382223%_
              (if (eq? _%$%rules382182382199%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rules:))
                  _%$%rules382182382199%_))
             (_%rewrite?382225%_
              (if (eq? _%$%rewrite?382183382201%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rewrite?:))
                  _%$%rewrite?382183382201%_))
             (_%effects382227%_
              (if (eq? _%$%effects382184382203%_ absent-value)
                  '#f
                  _%$%effects382184382203%_))
             (_%split382230%_
              (if (eq? _%$%split382185382205%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'split:))
                  _%$%split382185382205%_))
             (_%indexed382232%_
              (if (eq? _%$%indexed382186382207%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'indexed:))
                  _%$%indexed382186382207%_))
             (_%predicates382234%_
              (if (eq? _%$%predicates382187382209%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'predicates:))
                  _%$%predicates382187382209%_))
             (_%operations382236%_
              (if (eq? _%$%operations382188382211%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'operations:))
                  _%$%operations382188382211%_))
             (_%nominal-predicates382238%_
              (if (eq? _%$%nominal-predicates382189382213%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument"
                           'nominal-predicates:))
                  _%$%nominal-predicates382189382213%_))
             (_%refinement382261%_
              (let ((_%val382258%_ _%refinement382219%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::refine-type-info::t
                       _%val382258%_))
                    _%val382258%_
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
                         _%val382258%_))
                      '#!void))))
             (_%projections382266%_
              (let ((_g387303_ _%projections382221%_))
                (if (##structure-direct-instance-of? _g387303_ 'HashTable::t)
                    _g387303_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387303_)))))
             (_%rules382269%_
              (let ((_g387304_ _%rules382223%_))
                (if (##structure-direct-instance-of? _g387304_ 'HashTable::t)
                    _g387304_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387304_)))))
             (_%rewrite?382275%_
              (let ((_%val382272%_ _%rewrite?382225%_))
                (if (boolean? _%val382272%_)
                    _%val382272%_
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
                         _%val382272%_))
                      '#!void))))
             (_%split382281%_
              (let ((_%val382278%_ _%split382230%_))
                (if (procedure? _%val382278%_)
                    _%val382278%_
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
                         _%val382278%_))
                      '#!void))))
             (_%indexed382287%_
              (let ((_%val382284%_ _%indexed382232%_))
                (if (##structure-direct-instance-of?
                     _%val382284%_
                     'gxc#indexed-operations::t)
                    _%val382284%_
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
                         _%val382284%_))
                      '#!void))))
             (_%predicates382293%_
              (let ((_%val382290%_ _%predicates382234%_))
                (if (procedure? _%val382290%_)
                    _%val382290%_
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
                         _%val382290%_))
                      '#!void))))
             (_%operations382296%_
              (let ((_g387305_ _%operations382236%_))
                (if (##structure-direct-instance-of? _g387305_ 'HashTable::t)
                    _g387305_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387305_)))))
             (_%nominal-predicates382302%_
              (let ((_%val382299%_ _%nominal-predicates382238%_))
                (if (procedure? _%val382299%_)
                    _%val382299%_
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
                         _%val382299%_))
                      '#!void)))))
        (gxc#__make-::proof-context__%
         '#f
         _%facts382216%_
         _%refinement382261%_
         _%projections382266%_
         _%rules382269%_
         _%rewrite?382275%_
         _%effects382227%_
         _%split382281%_
         _%indexed382287%_
         _%predicates382293%_
         _%operations382296%_
         _%nominal-predicates382302%_))))
  (define gxc#make-::proof-context__@
    (letrec ((_g387416_
              (lambda (_g387417_
                       #!optional
                       (_g387419_ '#!missing-argument)
                       #!rest
                       _g387418_)
                (if (##vector? _g387417_)
                    (let _g387420_ ((_g387422_ _g387419_) (_g387423_ #f))
                      (cond ((##not (##pair? _g387422_))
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
                                      _g387419_))
                            ((##keyword? (##car _g387422_))
                             (let _g387421_ ((_g387422_ _g387422_)
                                             (_g387405_ absent-value)
                                             (_g387406_ absent-value)
                                             (_g387407_ absent-value)
                                             (_g387408_ absent-value)
                                             (_g387409_ absent-value)
                                             (_g387410_ absent-value)
                                             (_g387411_ absent-value)
                                             (_g387412_ absent-value)
                                             (_g387413_ absent-value)
                                             (_g387414_ absent-value)
                                             (_g387415_ absent-value))
                               (if (##pair? _g387422_)
                                   (let ((_g387424_ (##car _g387422_))
                                         (_g387425_ (##cdr _g387422_)))
                                     (cond ((##not (##pair? _g387425_))
                                            (##apply keyword-dispatch
                                                     _g387417_
                                                     _g387416_
                                                     _g387419_))
                                           ((and (##eq? _g387424_ 'facts:)
                                                 (##eq? _g387405_
                                                        absent-value))
                                            (_g387421_
                                             (##cdr _g387425_)
                                             (##car _g387425_)
                                             _g387406_
                                             _g387407_
                                             _g387408_
                                             _g387409_
                                             _g387410_
                                             _g387411_
                                             _g387412_
                                             _g387413_
                                             _g387414_
                                             _g387415_))
                                           ((and (##eq? _g387424_ 'refinement:)
                                                 (##eq? _g387406_
                                                        absent-value))
                                            (_g387421_
                                             (##cdr _g387425_)
                                             _g387405_
                                             (##car _g387425_)
                                             _g387407_
                                             _g387408_
                                             _g387409_
                                             _g387410_
                                             _g387411_
                                             _g387412_
                                             _g387413_
                                             _g387414_
                                             _g387415_))
                                           ((and (##eq? _g387424_
                                                        'projections:)
                                                 (##eq? _g387407_
                                                        absent-value))
                                            (_g387421_
                                             (##cdr _g387425_)
                                             _g387405_
                                             _g387406_
                                             (##car _g387425_)
                                             _g387408_
                                             _g387409_
                                             _g387410_
                                             _g387411_
                                             _g387412_
                                             _g387413_
                                             _g387414_
                                             _g387415_))
                                           ((and (##eq? _g387424_ 'rules:)
                                                 (##eq? _g387408_
                                                        absent-value))
                                            (_g387421_
                                             (##cdr _g387425_)
                                             _g387405_
                                             _g387406_
                                             _g387407_
                                             (##car _g387425_)
                                             _g387409_
                                             _g387410_
                                             _g387411_
                                             _g387412_
                                             _g387413_
                                             _g387414_
                                             _g387415_))
                                           ((and (##eq? _g387424_ 'rewrite?:)
                                                 (##eq? _g387409_
                                                        absent-value))
                                            (_g387421_
                                             (##cdr _g387425_)
                                             _g387405_
                                             _g387406_
                                             _g387407_
                                             _g387408_
                                             (##car _g387425_)
                                             _g387410_
                                             _g387411_
                                             _g387412_
                                             _g387413_
                                             _g387414_
                                             _g387415_))
                                           ((and (##eq? _g387424_ 'effects:)
                                                 (##eq? _g387410_
                                                        absent-value))
                                            (_g387421_
                                             (##cdr _g387425_)
                                             _g387405_
                                             _g387406_
                                             _g387407_
                                             _g387408_
                                             _g387409_
                                             (##car _g387425_)
                                             _g387411_
                                             _g387412_
                                             _g387413_
                                             _g387414_
                                             _g387415_))
                                           ((and (##eq? _g387424_ 'split:)
                                                 (##eq? _g387411_
                                                        absent-value))
                                            (_g387421_
                                             (##cdr _g387425_)
                                             _g387405_
                                             _g387406_
                                             _g387407_
                                             _g387408_
                                             _g387409_
                                             _g387410_
                                             (##car _g387425_)
                                             _g387412_
                                             _g387413_
                                             _g387414_
                                             _g387415_))
                                           ((and (##eq? _g387424_ 'indexed:)
                                                 (##eq? _g387412_
                                                        absent-value))
                                            (_g387421_
                                             (##cdr _g387425_)
                                             _g387405_
                                             _g387406_
                                             _g387407_
                                             _g387408_
                                             _g387409_
                                             _g387410_
                                             _g387411_
                                             (##car _g387425_)
                                             _g387413_
                                             _g387414_
                                             _g387415_))
                                           ((and (##eq? _g387424_ 'predicates:)
                                                 (##eq? _g387413_
                                                        absent-value))
                                            (_g387421_
                                             (##cdr _g387425_)
                                             _g387405_
                                             _g387406_
                                             _g387407_
                                             _g387408_
                                             _g387409_
                                             _g387410_
                                             _g387411_
                                             _g387412_
                                             (##car _g387425_)
                                             _g387414_
                                             _g387415_))
                                           ((and (##eq? _g387424_ 'operations:)
                                                 (##eq? _g387414_
                                                        absent-value))
                                            (_g387421_
                                             (##cdr _g387425_)
                                             _g387405_
                                             _g387406_
                                             _g387407_
                                             _g387408_
                                             _g387409_
                                             _g387410_
                                             _g387411_
                                             _g387412_
                                             _g387413_
                                             (##car _g387425_)
                                             _g387415_))
                                           ((and (##eq? _g387424_
                                                        'nominal-predicates:)
                                                 (##eq? _g387415_
                                                        absent-value))
                                            (_g387421_
                                             (##cdr _g387425_)
                                             _g387405_
                                             _g387406_
                                             _g387407_
                                             _g387408_
                                             _g387409_
                                             _g387410_
                                             _g387411_
                                             _g387412_
                                             _g387413_
                                             _g387414_
                                             (##car _g387425_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g387417_
                                                     _g387416_
                                                     _g387419_))))
                                   (if _g387423_
                                       (begin
                                         (##set-cdr! _g387423_ '())
                                         (##apply gxc#make-::proof-context__%
                                                  #f
                                                  _g387405_
                                                  _g387406_
                                                  _g387407_
                                                  _g387408_
                                                  _g387409_
                                                  _g387410_
                                                  _g387411_
                                                  _g387412_
                                                  _g387413_
                                                  _g387414_
                                                  _g387415_
                                                  _g387419_))
                                       (gxc#make-::proof-context__%
                                        #f
                                        _g387405_
                                        _g387406_
                                        _g387407_
                                        _g387408_
                                        _g387409_
                                        _g387410_
                                        _g387411_
                                        _g387412_
                                        _g387413_
                                        _g387414_
                                        _g387415_)))))
                            ((or (##eq? (##car _g387422_) '#!key)
                                 (##eq? (##car _g387422_) '#!rest))
                             (##apply keyword-dispatch
                                      _g387417_
                                      _g387416_
                                      _g387419_))
                            (else (_g387420_ (##cdr _g387422_) _g387422_))))
                    (##apply gxc#make-::proof-context__%
                             _g387417_
                             (symbolic-table-ref
                              _g387417_
                              'facts:
                              absent-value)
                             (symbolic-table-ref
                              _g387417_
                              'refinement:
                              absent-value)
                             (symbolic-table-ref
                              _g387417_
                              'projections:
                              absent-value)
                             (symbolic-table-ref
                              _g387417_
                              'rules:
                              absent-value)
                             (symbolic-table-ref
                              _g387417_
                              'rewrite?:
                              absent-value)
                             (symbolic-table-ref
                              _g387417_
                              'effects:
                              absent-value)
                             (symbolic-table-ref
                              _g387417_
                              'split:
                              absent-value)
                             (symbolic-table-ref
                              _g387417_
                              'indexed:
                              absent-value)
                             (symbolic-table-ref
                              _g387417_
                              'predicates:
                              absent-value)
                             (symbolic-table-ref
                              _g387417_
                              'operations:
                              absent-value)
                             (symbolic-table-ref
                              _g387417_
                              'nominal-predicates:
                              absent-value)
                             (if (##eq? _g387419_ '#!missing-argument)
                                 _g387418_
                                 (##cons _g387419_ _g387418_)))))))
      _g387416_))
  (define gxc#make-::proof-context
    (lambda _%$%args382190382322%_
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
       _%$%args382190382322%_)))
  (define gxc#__::proof-context-refinement-set!
    (lambda (_%$obj382153%_ _%refinement382154%_)
      (let* ((_%$obj382163%_ _%$obj382153%_)
             (_%refinement382168%_ _%refinement382154%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj382163%_
         'refinement
         _%refinement382168%_))))
  (define gxc#::proof-context-refinement-set!
    (lambda (_%$obj382121%_ _%refinement382122%_)
      (let* ((_%$obj382135%_
              (let ((_%val382132%_ _%$obj382121%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val382132%_))
                    _%val382132%_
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
                         _%val382132%_))
                      '#!void))))
             (_%refinement382143%_
              (let ((_%val382140%_ _%refinement382122%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::refine-type-info::t
                       _%val382140%_))
                    _%val382140%_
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
                         _%val382140%_))
                      '#!void)))))
        (gxc#__::proof-context-refinement-set!
         _%$obj382135%_
         _%refinement382143%_))))
  (define gxc#__::proof-context-projections-set!
    (lambda (_%$obj382096%_ _%projections382097%_)
      (let* ((_%$obj382106%_ _%$obj382096%_)
             (_%projections382111%_ _%projections382097%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj382106%_
         'projections
         _%projections382111%_))))
  (define gxc#::proof-context-projections-set!
    (lambda (_%$obj382067%_ _%projections382068%_)
      (let* ((_%$obj382081%_
              (let ((_%val382078%_ _%$obj382067%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val382078%_))
                    _%val382078%_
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
                         _%val382078%_))
                      '#!void))))
             (_%projections382086%_
              (let ((_g387306_ _%projections382068%_))
                (if (##structure-direct-instance-of? _g387306_ 'HashTable::t)
                    _g387306_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387306_))))))
        (gxc#__::proof-context-projections-set!
         _%$obj382081%_
         _%projections382086%_))))
  (define gxc#__::proof-context-rules-set!
    (lambda (_%$obj382042%_ _%rules382043%_)
      (let* ((_%$obj382052%_ _%$obj382042%_) (_%rules382057%_ _%rules382043%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj382052%_
         'rules
         _%rules382057%_))))
  (define gxc#::proof-context-rules-set!
    (lambda (_%$obj382013%_ _%rules382014%_)
      (let* ((_%$obj382027%_
              (let ((_%val382024%_ _%$obj382013%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val382024%_))
                    _%val382024%_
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
                         _%val382024%_))
                      '#!void))))
             (_%rules382032%_
              (let ((_g387307_ _%rules382014%_))
                (if (##structure-direct-instance-of? _g387307_ 'HashTable::t)
                    _g387307_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387307_))))))
        (gxc#__::proof-context-rules-set! _%$obj382027%_ _%rules382032%_))))
  (define gxc#__::proof-context-rewrite?-set!
    (lambda (_%$obj381988%_ _%rewrite?381989%_)
      (let* ((_%$obj381998%_ _%$obj381988%_)
             (_%rewrite?382003%_ _%rewrite?381989%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj381998%_
         'rewrite?
         _%rewrite?382003%_))))
  (define gxc#::proof-context-rewrite?-set!
    (lambda (_%$obj381956%_ _%rewrite?381957%_)
      (let* ((_%$obj381970%_
              (let ((_%val381967%_ _%$obj381956%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val381967%_))
                    _%val381967%_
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
                         _%val381967%_))
                      '#!void))))
             (_%rewrite?381978%_
              (let ((_%val381975%_ _%rewrite?381957%_))
                (if (boolean? _%val381975%_)
                    _%val381975%_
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
                         _%val381975%_))
                      '#!void)))))
        (gxc#__::proof-context-rewrite?-set!
         _%$obj381970%_
         _%rewrite?381978%_))))
  (define gxc#__::proof-context-split-set!
    (lambda (_%$obj381931%_ _%split381932%_)
      (let* ((_%$obj381941%_ _%$obj381931%_) (_%split381946%_ _%split381932%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj381941%_
         'split
         _%split381946%_))))
  (define gxc#::proof-context-split-set!
    (lambda (_%$obj381899%_ _%split381900%_)
      (let* ((_%$obj381913%_
              (let ((_%val381910%_ _%$obj381899%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val381910%_))
                    _%val381910%_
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
                         _%val381910%_))
                      '#!void))))
             (_%split381921%_
              (let ((_%val381918%_ _%split381900%_))
                (if (procedure? _%val381918%_)
                    _%val381918%_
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
                         _%val381918%_))
                      '#!void)))))
        (gxc#__::proof-context-split-set! _%$obj381913%_ _%split381921%_))))
  (define gxc#__::proof-context-indexed-set!
    (lambda (_%$obj381874%_ _%indexed381875%_)
      (let* ((_%$obj381884%_ _%$obj381874%_)
             (_%indexed381889%_ _%indexed381875%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj381884%_
         'indexed
         _%indexed381889%_))))
  (define gxc#::proof-context-indexed-set!
    (lambda (_%$obj381842%_ _%indexed381843%_)
      (let* ((_%$obj381856%_
              (let ((_%val381853%_ _%$obj381842%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val381853%_))
                    _%val381853%_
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
                         _%val381853%_))
                      '#!void))))
             (_%indexed381864%_
              (let ((_%val381861%_ _%indexed381843%_))
                (if (##structure-direct-instance-of?
                     _%val381861%_
                     'gxc#indexed-operations::t)
                    _%val381861%_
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
                         _%val381861%_))
                      '#!void)))))
        (gxc#__::proof-context-indexed-set!
         _%$obj381856%_
         _%indexed381864%_))))
  (define gxc#__::proof-context-predicates-set!
    (lambda (_%$obj381817%_ _%predicates381818%_)
      (let* ((_%$obj381827%_ _%$obj381817%_)
             (_%predicates381832%_ _%predicates381818%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj381827%_
         'predicates
         _%predicates381832%_))))
  (define gxc#::proof-context-predicates-set!
    (lambda (_%$obj381785%_ _%predicates381786%_)
      (let* ((_%$obj381799%_
              (let ((_%val381796%_ _%$obj381785%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val381796%_))
                    _%val381796%_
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
                         _%val381796%_))
                      '#!void))))
             (_%predicates381807%_
              (let ((_%val381804%_ _%predicates381786%_))
                (if (procedure? _%val381804%_)
                    _%val381804%_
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
                         _%val381804%_))
                      '#!void)))))
        (gxc#__::proof-context-predicates-set!
         _%$obj381799%_
         _%predicates381807%_))))
  (define gxc#__::proof-context-operations-set!
    (lambda (_%$obj381760%_ _%operations381761%_)
      (let* ((_%$obj381770%_ _%$obj381760%_)
             (_%operations381775%_ _%operations381761%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj381770%_
         'operations
         _%operations381775%_))))
  (define gxc#::proof-context-operations-set!
    (lambda (_%$obj381731%_ _%operations381732%_)
      (let* ((_%$obj381745%_
              (let ((_%val381742%_ _%$obj381731%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val381742%_))
                    _%val381742%_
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
                         _%val381742%_))
                      '#!void))))
             (_%operations381750%_
              (let ((_g387308_ _%operations381732%_))
                (if (##structure-direct-instance-of? _g387308_ 'HashTable::t)
                    _g387308_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387308_))))))
        (gxc#__::proof-context-operations-set!
         _%$obj381745%_
         _%operations381750%_))))
  (define gxc#__::proof-context-nominal-predicates-set!
    (lambda (_%$obj381706%_ _%nominal-predicates381707%_)
      (let* ((_%$obj381716%_ _%$obj381706%_)
             (_%nominal-predicates381721%_ _%nominal-predicates381707%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj381716%_
         'nominal-predicates
         _%nominal-predicates381721%_))))
  (define gxc#::proof-context-nominal-predicates-set!
    (lambda (_%$obj381673%_ _%nominal-predicates381675%_)
      (let* ((_%$obj381688%_
              (let ((_%val381685%_ _%$obj381673%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val381685%_))
                    _%val381685%_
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
                         _%val381685%_))
                      '#!void))))
             (_%nominal-predicates381696%_
              (let ((_%val381693%_ _%nominal-predicates381675%_))
                (if (procedure? _%val381693%_)
                    _%val381693%_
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
                         _%val381693%_))
                      '#!void)))))
        (gxc#__::proof-context-nominal-predicates-set!
         _%$obj381688%_
         _%nominal-predicates381696%_))))
  (define gxc#::proof-context-bind-methods!
    (let ((__tmp387426
           (lambda ()
             (force gxc#::basic-xform-expression-bind-methods!)
             (force gxc#::identity-special-form-bind-methods!)
             (let () (##fast-call __seal-class! gxc#::proof-context::t)))))
      (##fast-call make-atomic-promise __tmp387426)))
  (define gxc#::proof-transfer::t
    (let ((__tmp387428 (list gxc#::void::t))
          (__tmp387427 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::proof-transfer::t
       '::proof-transfer
       __tmp387428
       '(facts context)
       __tmp387427
       '#f)))
  (define gxc#::proof-transfer?
    (let () (##fast-call __make-class-predicate gxc#::proof-transfer::t)))
  (define gxc#make-::proof-transfer
    (lambda _%$args381669%_
      (##apply make-instance gxc#::proof-transfer::t _%$args381669%_)))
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
    (let ((__tmp387429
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
      (##fast-call make-atomic-promise __tmp387429)))
  (define gxc#apply-proof-transfer__%
    (lambda (_%@@keywords381637%_
             _%$%facts381633381638%_
             _%$%context381634381639%_
             _%stx381640%_)
      (let* ((_%facts381643%_
              (if (eq? _%$%facts381633381638%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'facts:))
                  _%$%facts381633381638%_))
             (_%context381645%_
              (if (eq? _%$%context381634381639%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'context:))
                  _%$%context381634381639%_)))
        (force gxc#::proof-transfer-bind-methods!)
        (let* ((_%self381647%_
                (let ((__obj387310
                       (##structure gxc#::proof-transfer::t '#f '#f)))
                  (##unchecked-structure-set!
                   __obj387310
                   _%facts381643%_
                   '1
                   '#f
                   '#f)
                  (##unchecked-structure-set!
                   __obj387310
                   _%context381645%_
                   '2
                   '#f
                   '#f)
                  __obj387310))
               (__tmp387430
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self381647%_
                     _%stx381640%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp387430
           gxc#current-compile-method
           _%self381647%_)))))
  (define gxc#apply-proof-transfer__@
    (letrec ((_g387433_
              (lambda (_g387434_
                       #!optional
                       (_g387436_ '#!missing-argument)
                       #!rest
                       _g387435_)
                (if (##vector? _g387434_)
                    (let _g387437_ ((_g387439_ _g387436_) (_g387440_ #f))
                      (cond ((##not (##pair? _g387439_))
                             (##apply gxc#apply-proof-transfer__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g387436_))
                            ((##keyword? (##car _g387439_))
                             (let _g387438_ ((_g387439_ _g387439_)
                                             (_g387431_ absent-value)
                                             (_g387432_ absent-value))
                               (if (##pair? _g387439_)
                                   (let ((_g387441_ (##car _g387439_))
                                         (_g387442_ (##cdr _g387439_)))
                                     (cond ((##not (##pair? _g387442_))
                                            (##apply keyword-dispatch
                                                     _g387434_
                                                     _g387433_
                                                     _g387436_))
                                           ((and (##eq? _g387441_ 'facts:)
                                                 (##eq? _g387431_
                                                        absent-value))
                                            (_g387438_
                                             (##cdr _g387442_)
                                             (##car _g387442_)
                                             _g387432_))
                                           ((and (##eq? _g387441_ 'context:)
                                                 (##eq? _g387432_
                                                        absent-value))
                                            (_g387438_
                                             (##cdr _g387442_)
                                             _g387431_
                                             (##car _g387442_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g387434_
                                                     _g387433_
                                                     _g387436_))))
                                   (if _g387440_
                                       (begin
                                         (##set-cdr! _g387440_ '())
                                         (##apply gxc#apply-proof-transfer__%
                                                  #f
                                                  _g387431_
                                                  _g387432_
                                                  _g387436_))
                                       (gxc#apply-proof-transfer__%
                                        #f
                                        _g387431_
                                        _g387432_)))))
                            ((or (##eq? (##car _g387439_) '#!key)
                                 (##eq? (##car _g387439_) '#!rest))
                             (##apply keyword-dispatch
                                      _g387434_
                                      _g387433_
                                      _g387436_))
                            (else (_g387437_ (##cdr _g387439_) _g387439_))))
                    (##apply gxc#apply-proof-transfer__%
                             _g387434_
                             (symbolic-table-ref
                              _g387434_
                              'facts:
                              absent-value)
                             (symbolic-table-ref
                              _g387434_
                              'context:
                              absent-value)
                             (if (##eq? _g387436_ '#!missing-argument)
                                 _g387435_
                                 (##cons _g387436_ _g387435_)))))))
      _g387433_))
  (define gxc#apply-proof-transfer
    (lambda _%$%args381635381665%_
      (gxc#apply-proof-transfer__@
       '#(#f #f context: #f #f facts: #f #f #f)
       _%$%args381635381665%_)))
  (define gxc#__preserve-proof-facts%
    (lambda (_%self381610%_ _%stx381611%_)
      (let ((_%self381620%_ _%self381610%_))
        (##unchecked-structure-ref _%self381620%_ '1 '#f '#f))))
  (define gxc#preserve-proof-facts%
    (lambda (_%self381588%_ _%stx381589%_)
      (let ((_%self381598%_ _%self381588%_))
        (gxc#__preserve-proof-facts% _%self381598%_ _%stx381589%_))))
  (define gxc#forget-store-facts
    (lambda (_%facts381579%_ _%relations381580%_)
      (letrec ((_%affected?381582%_
                (lambda (_%proof381586%_)
                  (memq (car (##direct-structure-ref
                              _%proof381586%_
                              '1
                              gxc#inference-proof::t
                              '#f))
                        _%relations381580%_))))
        (if (let () (##fast-call ormap__0 _%affected?381582%_ _%facts381579%_))
            (filter (lambda (_%proof381584%_)
                      (not (let ()
                             (declare (not safe))
                             (_%affected?381582%_ _%proof381584%_))))
                    _%facts381579%_)
            _%facts381579%_))))
  (define gxc#__before-opaque-operation
    (lambda (_%context381557%_ _%facts381558%_)
      (let ((_%context381567%_ _%context381557%_))
        (gxc#forget-store-facts
         _%facts381558%_
         (##unchecked-structure-ref
          (let () (##fast-call unchecked-slot-ref _%context381567%_ 'indexed))
          '7
          '#f
          '#f)))))
  (define gxc#before-opaque-operation
    (lambda (_%context381535%_ _%facts381536%_)
      (let ((_%context381545%_ _%context381535%_))
        (gxc#__before-opaque-operation _%context381545%_ _%facts381536%_))))
  (define gxc#__transfer-proof-branch%
    (lambda (_%self381473%_ _%expr381474%_)
      (let* ((_%self381483%_ _%self381473%_)
             (_%context381495%_
              (##unchecked-structure-ref _%self381483%_ '2 '#f '#f)))
        (let ((__tmp387445
               (let* ((_%context381499%_ _%context381495%_)
                      (_%facts381502%_
                       (##unchecked-structure-ref _%self381483%_ '1 '#f '#f))
                      (_%context381506%_ _%context381499%_))
                 (gxc#__before-opaque-operation
                  _%context381506%_
                  _%facts381502%_)))
              (__tmp387444
               (let ((__obj387311 _%context381495%_))
                 (if (##structure-direct-instance-of?
                      __obj387311
                      'gxc#::proof-context::t)
                     (##unchecked-structure-ref __obj387311 '6 '#f '#f)
                     (##fast-call unchecked-slot-ref __obj387311 'effects))))
              (__tmp387443
               (lambda (_%$%g381512381514%_)
                 (let* ((_%stx381517%_ _%expr381474%_)
                        (_%policy381520%_ _%$%g381512381514%_)
                        (_%policy381527%_
                         (let ((_%val381524%_ _%policy381520%_))
                           (if (##structure-direct-instance-of?
                                _%val381524%_
                                'gxc#proof-effect::t)
                               _%val381524%_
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
                                    _%val381524%_))
                                 '#!void)))))
                   (##fast-call
                    gxc#__apply-mentions-effect__%
                    '#f
                    _%policy381527%_
                    _%stx381517%_)))))
          (##fast-call
           gxc#invalidate-proof-facts
           __tmp387445
           __tmp387444
           __tmp387443)))))
  (define gxc#transfer-proof-branch%
    (lambda (_%self381451%_ _%expr381452%_)
      (let ((_%self381461%_ _%self381451%_))
        (gxc#__transfer-proof-branch% _%self381461%_ _%expr381452%_))))
  (define gxc#__transfer-proof-let%
    (lambda (_%self381157%_ _%expr381158%_)
      (let* ((_%self381167%_ _%self381157%_)
             (_%__stx385903385904%_ _%expr381158%_)
             (_%$%g381181381221%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx385903385904%_)))))
        (let ((_%__kont385905385906%_
               (lambda (_%$%g381183381416%_)
                 (let* ((_%expr381429%_ _%$%g381183381416%_)
                        (_%facts381432%_
                         (##unchecked-structure-ref _%self381167%_ '1 '#f '#f))
                        (_%context381435%_
                         (##unchecked-structure-ref _%self381167%_ '2 '#f '#f))
                        (_%context381439%_ _%context381435%_))
                   (gxc#__transfer-proofs
                    _%expr381429%_
                    _%facts381432%_
                    _%context381439%_))))
              (_%__kont385907385908%_
               (lambda (_%$%g381193381289%_
                        _%$%g381194381290%_
                        _%$%g381195381291%_)
                 (let ((_%$%out381315381336%_
                        (let* ((_%expr381317%_ _%$%g381194381290%_)
                               (_%facts381320%_
                                (##unchecked-structure-ref
                                 _%self381167%_
                                 '1
                                 '#f
                                 '#f))
                               (_%context381323%_
                                (##unchecked-structure-ref
                                 _%self381167%_
                                 '2
                                 '#f
                                 '#f))
                               (_%context381327%_ _%context381323%_))
                          (gxc#__transfer-proofs
                           _%expr381317%_
                           _%facts381320%_
                           _%context381327%_))))
                   (if _%$%out381315381336%_
                       (let* ((_%out381338%_ _%$%out381315381336%_)
                              (_%source381340%_
                               (if (let ()
                                     (##fast-call
                                      gxc#mutable-binding?
                                      _%$%g381195381291%_))
                                   '#f
                                   (let ()
                                     (##fast-call
                                      gxc#proof-result-reference
                                      _%$%g381194381290%_)))))
                         (if _%source381340%_
                             (let* ((_%alias381342%_
                                     (##structure
                                      gxc#inference-proof::t
                                      (cons 'alias
                                            (cons (let ()
                                                    (##fast-call
                                                     gxc#identifier-symbol
                                                     _%$%g381195381291%_))
                                                  (cons (let ()
                                                          (##fast-call
                                                           gxc#proof-alias
                                                           _%source381340%_
                                                           _%out381338%_))
                                                        '())))
                                      _%expr381158%_
                                      '()))
                                    (_%result381366%_
                                     (let* ((_%expr381348%_
                                             _%$%g381193381289%_)
                                            (_%facts381351%_
                                             (cons _%alias381342%_
                                                   _%out381338%_))
                                            (_%context381354%_
                                             (##unchecked-structure-ref
                                              _%self381167%_
                                              '2
                                              '#f
                                              '#f))
                                            (_%context381358%_
                                             _%context381354%_))
                                       (gxc#__transfer-proofs
                                        _%expr381348%_
                                        _%facts381351%_
                                        _%context381358%_))))
                               (if _%result381366%_
                                   (remq _%alias381342%_ _%result381366%_)
                                   '#f))
                             (let* ((_%expr381369%_ _%$%g381193381289%_)
                                    (_%facts381372%_ _%out381338%_)
                                    (_%context381375%_
                                     (##unchecked-structure-ref
                                      _%self381167%_
                                      '2
                                      '#f
                                      '#f))
                                    (_%context381379%_ _%context381375%_))
                               (gxc#__transfer-proofs
                                _%expr381369%_
                                _%facts381372%_
                                _%context381379%_))))
                       '#f))))
              (_%__kont385909385910%_ (lambda () '#!void)))
          (let* ((_%__match385982385983%_
                  (lambda (_%$%e381196381233%_
                           _%$%hd381197381236%_
                           _%$%tl381198381238%_
                           _%$%e381199381241%_
                           _%$%hd381200381244%_
                           _%$%tl381201381246%_
                           _%$%e381202381249%_
                           _%$%hd381203381252%_
                           _%$%tl381204381254%_
                           _%$%e381205381257%_
                           _%$%hd381206381260%_
                           _%$%tl381207381262%_
                           _%$%e381208381265%_
                           _%$%hd381209381268%_
                           _%$%tl381210381270%_
                           _%$%e381211381273%_
                           _%$%hd381212381276%_
                           _%$%tl381213381278%_
                           _%$%e381214381281%_
                           _%$%hd381215381284%_
                           _%$%tl381216381286%_)
                    (let ((_%$%g381193381289%_ _%$%hd381215381284%_)
                          (_%$%g381194381290%_ _%$%hd381212381276%_)
                          (_%$%g381195381291%_ _%$%hd381209381268%_))
                      (if (let ()
                            (##fast-call gx#identifier? _%$%g381195381291%_))
                          (_%__kont385907385908%_
                           _%$%g381193381289%_
                           _%$%g381194381290%_
                           _%$%g381195381291%_)
                          (_%__kont385909385910%_)))))
                 (_%__match385944385945%_
                  (lambda (_%$%e381196381233%_
                           _%$%hd381197381236%_
                           _%$%tl381198381238%_
                           _%$%e381199381241%_
                           _%$%hd381200381244%_
                           _%$%tl381201381246%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd381200381244%_))
                        (let ((_%$%e381202381249%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd381200381244%_))))
                          (let ((_%$%tl381204381254%_
                                 (##cdr _%$%e381202381249%_))
                                (_%$%hd381203381252%_
                                 (##car _%$%e381202381249%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd381203381252%_))
                                (let ((_%$%e381205381257%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd381203381252%_))))
                                  (let ((_%$%tl381207381262%_
                                         (##cdr _%$%e381205381257%_))
                                        (_%$%hd381206381260%_
                                         (##car _%$%e381205381257%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd381206381260%_))
                                        (let ((_%$%e381208381265%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd381206381260%_))))
                                          (let ((_%$%tl381210381270%_
                                                 (##cdr _%$%e381208381265%_))
                                                (_%$%hd381209381268%_
                                                 (##car _%$%e381208381265%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl381210381270%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl381207381262%_))
                                                    (let ((_%$%e381211381273%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl381207381262%_))))
                                                      (let ((_%$%tl381213381278%_
                                                             (##cdr _%$%e381211381273%_))
                                                            (_%$%hd381212381276%_
                                                             (##car _%$%e381211381273%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl381213381278%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-null? _%$%tl381204381254%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl381201381246%_))
                            (let ((_%$%e381214381281%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl381201381246%_))))
                              (let ((_%$%tl381216381286%_
                                     (##cdr _%$%e381214381281%_))
                                    (_%$%hd381215381284%_
                                     (##car _%$%e381214381281%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl381216381286%_))
                                    (_%__match385982385983%_
                                     _%$%e381196381233%_
                                     _%$%hd381197381236%_
                                     _%$%tl381198381238%_
                                     _%$%e381199381241%_
                                     _%$%hd381200381244%_
                                     _%$%tl381201381246%_
                                     _%$%e381202381249%_
                                     _%$%hd381203381252%_
                                     _%$%tl381204381254%_
                                     _%$%e381205381257%_
                                     _%$%hd381206381260%_
                                     _%$%tl381207381262%_
                                     _%$%e381208381265%_
                                     _%$%hd381209381268%_
                                     _%$%tl381210381270%_
                                     _%$%e381211381273%_
                                     _%$%hd381212381276%_
                                     _%$%tl381213381278%_
                                     _%$%e381214381281%_
                                     _%$%hd381215381284%_
                                     _%$%tl381216381286%_)
                                    (_%__kont385909385910%_))))
                            (_%__kont385909385910%_))
                        (_%__kont385909385910%_))
                    (_%__kont385909385910%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont385909385910%_))
                                                (_%__kont385909385910%_))))
                                        (_%__kont385909385910%_))))
                                (_%__kont385909385910%_))))
                        (_%__kont385909385910%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx385903385904%_))
                (let ((_%$%e381184381392%_
                       (let () (##fast-call gx#stx-e _%__stx385903385904%_))))
                  (let ((_%$%tl381186381397%_ (##cdr _%$%e381184381392%_))
                        (_%$%hd381185381395%_ (##car _%$%e381184381392%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl381186381397%_))
                        (let ((_%$%e381187381400%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl381186381397%_))))
                          (let ((_%$%tl381189381405%_
                                 (##cdr _%$%e381187381400%_))
                                (_%$%hd381188381403%_
                                 (##car _%$%e381187381400%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%hd381188381403%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl381189381405%_))
                                    (let ((_%$%e381190381408%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl381189381405%_))))
                                      (let ((_%$%tl381192381413%_
                                             (##cdr _%$%e381190381408%_))
                                            (_%$%hd381191381411%_
                                             (##car _%$%e381190381408%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl381192381413%_))
                                            (_%__kont385905385906%_
                                             _%$%hd381191381411%_)
                                            (_%__kont385909385910%_))))
                                    (_%__kont385909385910%_))
                                (_%__match385944385945%_
                                 _%$%e381184381392%_
                                 _%$%hd381185381395%_
                                 _%$%tl381186381397%_
                                 _%$%e381187381400%_
                                 _%$%hd381188381403%_
                                 _%$%tl381189381405%_))))
                        (_%__kont385909385910%_))))
                (_%__kont385909385910%_)))))))
  (define gxc#transfer-proof-let%
    (lambda (_%self381135%_ _%expr381136%_)
      (let ((_%self381145%_ _%self381135%_))
        (gxc#__transfer-proof-let% _%self381145%_ _%expr381136%_))))
  (define gxc#__transfer-component-write
    (lambda (_%self380888%_
             _%expr380889%_
             _%body380890%_
             _%receiver380891%_
             _%meta380892%_)
      (let* ((_%self380901%_ _%self380888%_)
             (_%out380932%_
              (let* ((_%expr380913%_ _%body380890%_)
                     (_%facts380916%_
                      (##unchecked-structure-ref _%self380901%_ '1 '#f '#f))
                     (_%context380919%_
                      (##unchecked-structure-ref _%self380901%_ '2 '#f '#f))
                     (_%context380923%_ _%context380919%_))
                (gxc#__transfer-proofs
                 _%expr380913%_
                 _%facts380916%_
                 _%context380923%_))))
        (if _%out380932%_
            (let ((_%$e381132%_
                   (let* ((_%$%g380934380965%_
                           (lambda (_%$%g380935380962%_)
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g380935380962%_))))
                          (_%$%g380933381129%_
                           (lambda (_%$%g380935380968%_)
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%g380935380968%_))
                                 (let ((_%$%e380937380970%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%g380935380968%_))))
                                   (let ((_%$%hd380938380973%_
                                          (##car _%$%e380937380970%_))
                                         (_%$%tl380939380975%_
                                          (##cdr _%$%e380937380970%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl380939380975%_))
                                         (let ((_%$%e380940380978%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl380939380975%_))))
                                           (let ((_%$%hd380941380981%_
                                                  (##car _%$%e380940380978%_))
                                                 (_%$%tl380942380983%_
                                                  (##cdr _%$%e380940380978%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair/null?
                                                    _%$%hd380941380981%_))
                                                 (let ((_g387446_
                                                        (let ()
                                                          (##fast-call
                                                           gx#syntax-split-splice
                                                           _%$%hd380941380981%_
                                                           '0))))
                                                   (begin
                                                     #!void
                                                     (let ((_%$%target380943380986%_
                                                            (##values-ref
                                                             _g387446_
                                                             0))
                                                           (_%$%tl380945380988%_
                                                            (##values-ref
                                                             _g387446_
                                                             1)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl380945380988%_))
                                                           (letrec ((_%$%loop380946380991%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (lambda (_%$%hd380944380994%_
                                      _%$%arg380950380996%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd380944380994%_))
                                   (let ((_%$%e380947380998%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd380944380994%_))))
                                     (let ((_%$%lp-hd380948381001%_
                                            (##car _%$%e380947380998%_))
                                           (_%$%lp-tl380949381003%_
                                            (##cdr _%$%e380947380998%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%lp-hd380948381001%_))
                                           (let ((_%$%e380952381006%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%lp-hd380948381001%_))))
                                             (let ((_%$%hd380953381009%_
                                                    (##car _%$%e380952381006%_))
                                                   (_%$%tl380954381011%_
                                                    (##cdr _%$%e380952381006%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl380954381011%_))
                                                   (let ((_%$%e380955381014%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl380954381011%_))))
                                                     (let ((_%$%hd380956381017%_
                                                            (##car _%$%e380955381014%_))
                                                           (_%$%tl380957381019%_
                                                            (##cdr _%$%e380955381014%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl380957381019%_))
                                                           (let ((__tmp387447
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%hd380956381017%_ _%$%arg380950380996%_)))
                     (declare (not safe))
                     (_%$%loop380946380991%_
                      _%$%lp-tl380949381003%_
                      __tmp387447))
                   (let ()
                     (declare (not safe))
                     (_%$%g380934380965%_ _%$%g380935380968%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g380934380965%_
                                                      _%$%g380935380968%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g380934380965%_
                                              _%$%g380935380968%_)))))
                                   (let ((_%$%arg380951381022%_
                                          (reverse _%$%arg380950380996%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl380942380983%_))
                                         (let ((_%$%e380958381024%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl380942380983%_))))
                                           (let ((_%$%hd380959381027%_
                                                  (##car _%$%e380958381024%_))
                                                 (_%$%tl380960381029%_
                                                  (##cdr _%$%e380958381024%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl380960381029%_))
                                                 (let* ((_%args381057%_
                                                         (let ((__tmp387448
                                                                (lambda (_%$%g381049381052%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%g381050381054%_)
                          (cons _%$%g381049381052%_ _%$%g381050381054%_))))
                   (##fast-call
                    foldr__0
                    __tmp387448
                    '()
                    _%$%arg380951381022%_)))
                (_%target381059%_ (list-ref _%args381057%_ _%receiver380891%_))
                (_%$%name381061381063%_
                 (let ()
                   (##fast-call gxc#proof-result-reference _%target381059%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (if _%$%name381061381063%_
                                                       (let* ((_%name381065%_
                                                               _%$%name381061381063%_)
                                                              (_%$%before381066381102%_
                                                               (let ((__obj387312
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (let* ((_%self381088%_
                                      (let* ((_%self381068%_
                                              (##unchecked-structure-ref
                                               _%self380901%_
                                               '2
                                               '#f
                                               '#f))
                                             (_%facts381071%_
                                              (##unchecked-structure-ref
                                               _%self380901%_
                                               '1
                                               '#f
                                               '#f))
                                             (_%self381075%_ _%self381068%_))
                                        (gxc#__with-proof-facts
                                         _%self381075%_
                                         _%facts381071%_)))
                                     (_%operands381091%_ _%args381057%_)
                                     (_%self381095%_ _%self381088%_))
                                (gxc#__proof-operand-context
                                 _%self381095%_
                                 _%operands381091%_))))
                         (if (##structure-direct-instance-of?
                              __obj387312
                              'gxc#::proof-context::t)
                             (##unchecked-structure-ref __obj387312 '1 '#f '#f)
                             (##fast-call
                              unchecked-slot-ref
                              __obj387312
                              'facts)))))
                 (if _%$%before381066381102%_
                     (let* ((_%before381105%_ _%$%before381066381102%_)
                            (_%$%actual381107381109%_
                             (gxc#path-operand-type
                              (##unchecked-structure-ref
                               _%self380901%_
                               '2
                               '#f
                               '#f)
                              _%target381059%_
                              _%before381105%_)))
                       (if _%$%actual381107381109%_
                           (let* ((_%actual381111%_ _%$%actual381107381109%_)
                                  (_%$%_381112381114%_
                                   (let ()
                                     (##fast-call
                                      gxc#structural-type?
                                      _%actual381111%_))))
                             (if _%$%_381112381114%_
                                 (let* ((_%_381116%_ _%$%_381112381114%_)
                                        (_%$%type381117381119%_
                                         (let ()
                                           (##fast-call
                                            gxc#optimizer-admit-type
                                            _%expr380889%_
                                            _%meta380892%_))))
                                   (if _%$%type381117381119%_
                                       (let* ((_%type381121%_
                                               _%$%type381117381119%_)
                                              (_%$%_381122381124%_
                                               (let ()
                                                 (##fast-call
                                                  gxc#!invariant-argument=?
                                                  _%actual381111%_
                                                  _%type381121%_))))
                                         (if _%$%_381122381124%_
                                             (let* ((_%_381126%_
                                                     _%$%_381122381124%_)
                                                    (__tmp387449
                                                     (cons 'product-shape
                                                           (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gxc#proof-alias
                            _%name381065%_
                            _%before381105%_))
                         (cons _%type381121%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (##fast-call
                                                gxc#observe
                                                __tmp387449
                                                _%expr380889%_
                                                _%out380932%_))
                                             '#f))
                                       '#f))
                                 '#f))
                           '#f))
                     '#f))
               '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g380934380965%_
                                                    _%$%g380935380968%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g380934380965%_
                                            _%$%g380935380968%_))))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop380946380991%_ _%$%target380943380986%_ '())))
                   (let ()
                     (declare (not safe))
                     (_%$%g380934380965%_ _%$%g380935380968%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g380934380965%_
                                                    _%$%g380935380968%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g380934380965%_
                                            _%$%g380935380968%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g380934380965%_
                                    _%$%g380935380968%_))))))
                     (declare (not safe))
                     (_%$%g380933381129%_ _%body380890%_))))
              (if _%$e381132%_ _%$e381132%_ _%out380932%_))
            '#f))))
  (define gxc#transfer-component-write
    (lambda (_%self380863%_
             _%expr380864%_
             _%body380865%_
             _%receiver380866%_
             _%meta380867%_)
      (let ((_%self380876%_ _%self380863%_))
        (gxc#__transfer-component-write
         _%self380876%_
         _%expr380864%_
         _%body380865%_
         _%receiver380866%_
         _%meta380867%_))))
  (define gxc#__transfer-proof-annotation%
    (lambda (_%self380404%_ _%expr380405%_)
      (let* ((_%self380414%_ _%self380404%_)
             (_%__stx385985385986%_ _%expr380405%_)
             (_%$%g380430380508%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx385985385986%_)))))
        (let ((_%__kont385987385988%_ (lambda () '#f))
              (_%__kont385989385990%_
               (lambda ()
                 (##unchecked-structure-ref _%self380414%_ '1 '#f '#f)))
              (_%__kont385991385992%_
               (lambda (_%$%g380459380724%_
                        _%$%g380460380725%_
                        _%$%g380461380726%_)
                 (let* ((_%self380747%_ _%self380414%_)
                        (_%expr380750%_ _%expr380405%_)
                        (_%body380753%_ _%$%g380459380724%_)
                        (_%receiver380756%_
                         (let () (##fast-call gx#stx-e _%$%g380461380726%_)))
                        (_%meta380759%_
                         (let () (##fast-call gx#stx-e _%$%g380460380725%_)))
                        (_%self380763%_ _%self380747%_))
                   (gxc#__transfer-component-write
                    _%self380763%_
                    _%expr380750%_
                    _%body380753%_
                    _%receiver380756%_
                    _%meta380759%_))))
              (_%__kont385993385994%_
               (lambda (_%$%g380480380613%_)
                 (let ((_%$%out380627380648%_
                        (let* ((_%expr380629%_ _%$%g380480380613%_)
                               (_%facts380632%_
                                (##unchecked-structure-ref
                                 _%self380414%_
                                 '1
                                 '#f
                                 '#f))
                               (_%context380635%_
                                (##unchecked-structure-ref
                                 _%self380414%_
                                 '2
                                 '#f
                                 '#f))
                               (_%context380639%_ _%context380635%_))
                          (gxc#__transfer-proofs
                           _%expr380629%_
                           _%facts380632%_
                           _%context380639%_))))
                   (if _%$%out380627380648%_
                       (let* ((_%out380650%_ _%$%out380627380648%_)
                              (_%$e380668%_
                               (let ((_%$%name380651380653%_
                                      (let ()
                                        (##fast-call
                                         gxc#proof-result-reference
                                         _%$%g380480380613%_))))
                                 (if _%$%name380651380653%_
                                     (let* ((_%name380655%_
                                             _%$%name380651380653%_)
                                            (_%$%type380656380658%_
                                             (gxc#apply-result-ascription__%
                                              '#f
                                              (##unchecked-structure-ref
                                               _%self380414%_
                                               '2
                                               '#f
                                               '#f)
                                              _%$%g380480380613%_)))
                                       (if _%$%type380656380658%_
                                           (let* ((_%type380660%_
                                                   _%$%type380656380658%_)
                                                  (_%$%_380661380663%_
                                                   (let ()
                                                     (##fast-call
                                                      gxc#structural-type?
                                                      _%type380660%_))))
                                             (if _%$%_380661380663%_
                                                 (let* ((_%_380665%_
                                                         _%$%_380661380663%_)
                                                        (__tmp387450
                                                         (cons 'product-shape
                                                               (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (##fast-call
                                gxc#proof-alias
                                _%name380655%_
                                _%out380650%_))
                             (cons _%type380660%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    gxc#observe
                                                    __tmp387450
                                                    _%expr380405%_
                                                    _%out380650%_))
                                                 '#f))
                                           '#f))
                                     '#f))))
                         (if _%$e380668%_ _%$e380668%_ _%out380650%_))
                       '#f))))
              (_%__kont385995385996%_
               (lambda (_%$%g380493380537%_ _%$%g380494380538%_)
                 (let ((_%out380572%_
                        (let* ((_%expr380553%_ _%$%g380493380537%_)
                               (_%facts380556%_
                                (##unchecked-structure-ref
                                 _%self380414%_
                                 '1
                                 '#f
                                 '#f))
                               (_%context380559%_
                                (##unchecked-structure-ref
                                 _%self380414%_
                                 '2
                                 '#f
                                 '#f))
                               (_%context380563%_ _%context380559%_))
                          (gxc#__transfer-proofs
                           _%expr380553%_
                           _%facts380556%_
                           _%context380563%_))))
                   (if _%out380572%_
                       (let ((__tmp387452
                              (let ((__tmp387453
                                     (##unchecked-structure-ref
                                      _%self380414%_
                                      '2
                                      '#f
                                      '#f)))
                                (##fast-call
                                 unchecked-slot-ref
                                 __tmp387453
                                 'effects)))
                             (__tmp387451
                              (lambda (_%p380574%_)
                                (memq (##direct-structure-ref
                                       _%p380574%_
                                       '1
                                       gxc#proof-effect::t
                                       '#f)
                                      (let ()
                                        (##fast-call
                                         gxc#annotation-effects
                                         _%$%g380494380538%_))))))
                         (##fast-call
                          gxc#invalidate-proof-facts
                          _%out380572%_
                          __tmp387452
                          __tmp387451))
                       '#f)))))
          (let* ((_%__match386158386159%_
                  (lambda (_%$%e380495380513%_
                           _%$%hd380496380516%_
                           _%$%tl380497380518%_
                           _%$%e380498380521%_
                           _%$%hd380499380524%_
                           _%$%tl380500380526%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl380500380526%_))
                        (let ((_%$%e380501380529%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl380500380526%_))))
                          (let ((_%$%tl380503380534%_
                                 (##cdr _%$%e380501380529%_))
                                (_%$%hd380502380532%_
                                 (##car _%$%e380501380529%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl380503380534%_))
                                (_%__kont385995385996%_
                                 _%$%hd380502380532%_
                                 _%$%hd380499380524%_)
                                (let ()
                                  (declare (not safe))
                                  (_%$%g380430380508%_)))))
                        (let () (declare (not safe)) (_%$%g380430380508%_)))))
                 (_%__match386134386135%_
                  (lambda (_%$%e380481380581%_
                           _%$%hd380482380584%_
                           _%$%tl380483380586%_
                           _%$%e380484380589%_
                           _%$%hd380485380592%_
                           _%$%tl380486380594%_
                           _%$%e380487380597%_
                           _%$%hd380488380600%_
                           _%$%tl380489380602%_)
                    (if (let ()
                          (##fast-call
                           gx#stx-eq?
                           '@structural-check
                           _%$%hd380488380600%_))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl380489380602%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl380486380594%_))
                                (let ((_%$%e380490380605%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl380486380594%_))))
                                  (let ((_%$%tl380492380610%_
                                         (##cdr _%$%e380490380605%_))
                                        (_%$%hd380491380608%_
                                         (##car _%$%e380490380605%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl380492380610%_))
                                        (_%__kont385993385994%_
                                         _%$%hd380491380608%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g380430380508%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g380430380508%_)))
                            (_%__match386158386159%_
                             _%$%e380481380581%_
                             _%$%hd380482380584%_
                             _%$%tl380483380586%_
                             _%$%e380484380589%_
                             _%$%hd380485380592%_
                             _%$%tl380486380594%_))
                        (_%__match386158386159%_
                         _%$%e380481380581%_
                         _%$%hd380482380584%_
                         _%$%tl380483380586%_
                         _%$%e380484380589%_
                         _%$%hd380485380592%_
                         _%$%tl380486380594%_))))
                 (_%__match386090386091%_
                  (lambda (_%$%e380462380676%_
                           _%$%hd380463380679%_
                           _%$%tl380464380681%_
                           _%$%e380465380684%_
                           _%$%hd380466380687%_
                           _%$%tl380467380689%_
                           _%$%e380468380692%_
                           _%$%hd380469380695%_
                           _%$%tl380470380697%_)
                    (if (let ()
                          (##fast-call
                           gx#stx-eq?
                           '@component-write
                           _%$%hd380469380695%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl380470380697%_))
                            (let ((_%$%e380471380700%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl380470380697%_))))
                              (let ((_%$%tl380473380705%_
                                     (##cdr _%$%e380471380700%_))
                                    (_%$%hd380472380703%_
                                     (##car _%$%e380471380700%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl380473380705%_))
                                    (let ((_%$%e380474380708%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl380473380705%_))))
                                      (let ((_%$%tl380476380713%_
                                             (##cdr _%$%e380474380708%_))
                                            (_%$%hd380475380711%_
                                             (##car _%$%e380474380708%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl380476380713%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl380467380689%_))
                                                (let ((_%$%e380477380716%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl380467380689%_))))
                                                  (let ((_%$%tl380479380721%_
                                                         (##cdr _%$%e380477380716%_))
                                                        (_%$%hd380478380719%_
                                                         (##car _%$%e380477380716%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl380479380721%_))
                                                        (_%__kont385991385992%_
                                                         _%$%hd380478380719%_
                                                         _%$%hd380475380711%_
                                                         _%$%hd380472380703%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g380430380508%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g380430380508%_)))
                                            (_%__match386158386159%_
                                             _%$%e380462380676%_
                                             _%$%hd380463380679%_
                                             _%$%tl380464380681%_
                                             _%$%e380465380684%_
                                             _%$%hd380466380687%_
                                             _%$%tl380467380689%_))))
                                    (_%__match386158386159%_
                                     _%$%e380462380676%_
                                     _%$%hd380463380679%_
                                     _%$%tl380464380681%_
                                     _%$%e380465380684%_
                                     _%$%hd380466380687%_
                                     _%$%tl380467380689%_))))
                            (_%__match386158386159%_
                             _%$%e380462380676%_
                             _%$%hd380463380679%_
                             _%$%tl380464380681%_
                             _%$%e380465380684%_
                             _%$%hd380466380687%_
                             _%$%tl380467380689%_))
                        (_%__match386134386135%_
                         _%$%e380462380676%_
                         _%$%hd380463380679%_
                         _%$%tl380464380681%_
                         _%$%e380465380684%_
                         _%$%hd380466380687%_
                         _%$%tl380467380689%_
                         _%$%e380468380692%_
                         _%$%hd380469380695%_
                         _%$%tl380470380697%_))))
                 (_%__match386048386049%_
                  (lambda (_%$%e380444380779%_
                           _%$%hd380445380782%_
                           _%$%tl380446380784%_
                           _%$%e380447380787%_
                           _%$%hd380448380790%_
                           _%$%tl380449380792%_
                           _%$%e380450380795%_
                           _%$%hd380451380798%_
                           _%$%tl380452380800%_)
                    (if (let ()
                          (##fast-call
                           gx#stx-eq?
                           '@effect
                           _%$%hd380451380798%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl380452380800%_))
                            (let ((_%$%e380453380803%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl380452380800%_))))
                              (let ((_%$%tl380455380808%_
                                     (##cdr _%$%e380453380803%_))
                                    (_%$%hd380454380806%_
                                     (##car _%$%e380453380803%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd380454380806%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           'pure
                                           _%$%hd380454380806%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl380455380808%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl380449380792%_))
                                                (let ((_%$%e380456380811%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl380449380792%_))))
                                                  (let ((_%$%tl380458380816%_
                                                         (##cdr _%$%e380456380811%_))
                                                        (_%$%hd380457380814%_
                                                         (##car _%$%e380456380811%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl380458380816%_))
                                                        (_%__kont385989385990%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g380430380508%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g380430380508%_)))
                                            (_%__match386158386159%_
                                             _%$%e380444380779%_
                                             _%$%hd380445380782%_
                                             _%$%tl380446380784%_
                                             _%$%e380447380787%_
                                             _%$%hd380448380790%_
                                             _%$%tl380449380792%_))
                                        (_%__match386158386159%_
                                         _%$%e380444380779%_
                                         _%$%hd380445380782%_
                                         _%$%tl380446380784%_
                                         _%$%e380447380787%_
                                         _%$%hd380448380790%_
                                         _%$%tl380449380792%_))
                                    (_%__match386158386159%_
                                     _%$%e380444380779%_
                                     _%$%hd380445380782%_
                                     _%$%tl380446380784%_
                                     _%$%e380447380787%_
                                     _%$%hd380448380790%_
                                     _%$%tl380449380792%_))))
                            (_%__match386158386159%_
                             _%$%e380444380779%_
                             _%$%hd380445380782%_
                             _%$%tl380446380784%_
                             _%$%e380447380787%_
                             _%$%hd380448380790%_
                             _%$%tl380449380792%_))
                        (_%__match386090386091%_
                         _%$%e380444380779%_
                         _%$%hd380445380782%_
                         _%$%tl380446380784%_
                         _%$%e380447380787%_
                         _%$%hd380448380790%_
                         _%$%tl380449380792%_
                         _%$%e380450380795%_
                         _%$%hd380451380798%_
                         _%$%tl380452380800%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx385985385986%_))
                (let ((_%$%e380432380826%_
                       (let () (##fast-call gx#stx-e _%__stx385985385986%_))))
                  (let ((_%$%tl380434380831%_ (##cdr _%$%e380432380826%_))
                        (_%$%hd380433380829%_ (##car _%$%e380432380826%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl380434380831%_))
                        (let ((_%$%e380435380834%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl380434380831%_))))
                          (let ((_%$%tl380437380839%_
                                 (##cdr _%$%e380435380834%_))
                                (_%$%hd380436380837%_
                                 (##car _%$%e380435380834%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd380436380837%_))
                                (let ((_%$%e380438380842%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd380436380837%_))))
                                  (let ((_%$%tl380440380847%_
                                         (##cdr _%$%e380438380842%_))
                                        (_%$%hd380439380845%_
                                         (##car _%$%e380438380842%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd380439380845%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@abort
                                               _%$%hd380439380845%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl380440380847%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl380437380839%_))
                                                    (let ((_%$%e380441380850%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl380437380839%_))))
                                                      (let ((_%$%tl380443380855%_
                                                             (##cdr _%$%e380441380850%_))
                                                            (_%$%hd380442380853%_
                                                             (##car _%$%e380441380850%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl380443380855%_))
                                                            (_%__kont385987385988%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%g380430380508%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g380430380508%_)))
                                                (_%__match386158386159%_
                                                 _%$%e380432380826%_
                                                 _%$%hd380433380829%_
                                                 _%$%tl380434380831%_
                                                 _%$%e380435380834%_
                                                 _%$%hd380436380837%_
                                                 _%$%tl380437380839%_))
                                            (_%__match386048386049%_
                                             _%$%e380432380826%_
                                             _%$%hd380433380829%_
                                             _%$%tl380434380831%_
                                             _%$%e380435380834%_
                                             _%$%hd380436380837%_
                                             _%$%tl380437380839%_
                                             _%$%e380438380842%_
                                             _%$%hd380439380845%_
                                             _%$%tl380440380847%_))
                                        (_%__match386158386159%_
                                         _%$%e380432380826%_
                                         _%$%hd380433380829%_
                                         _%$%tl380434380831%_
                                         _%$%e380435380834%_
                                         _%$%hd380436380837%_
                                         _%$%tl380437380839%_))))
                                (_%__match386158386159%_
                                 _%$%e380432380826%_
                                 _%$%hd380433380829%_
                                 _%$%tl380434380831%_
                                 _%$%e380435380834%_
                                 _%$%hd380436380837%_
                                 _%$%tl380437380839%_))))
                        (let () (declare (not safe)) (_%$%g380430380508%_)))))
                (let () (declare (not safe)) (_%$%g380430380508%_))))))))
  (define gxc#transfer-proof-annotation%
    (lambda (_%self380382%_ _%expr380383%_)
      (let ((_%self380392%_ _%self380382%_))
        (gxc#__transfer-proof-annotation% _%self380392%_ _%expr380383%_))))
  (define gxc#__opaque-expression-facts
    (lambda (_%expr380322%_ _%facts380323%_ _%context380324%_)
      (let ((_%context380333%_ _%context380324%_))
        (let ((__tmp387456
               (let* ((_%context380345%_ _%context380333%_)
                      (_%facts380348%_ _%facts380323%_)
                      (_%context380352%_ _%context380345%_))
                 (gxc#__before-opaque-operation
                  _%context380352%_
                  _%facts380348%_)))
              (__tmp387455
               (let ()
                 (##fast-call unchecked-slot-ref _%context380333%_ 'effects)))
              (__tmp387454
               (lambda (_%$%g380359380361%_)
                 (let* ((_%stx380364%_ _%expr380322%_)
                        (_%policy380367%_ _%$%g380359380361%_)
                        (_%policy380374%_
                         (let ((_%val380371%_ _%policy380367%_))
                           (if (##structure-direct-instance-of?
                                _%val380371%_
                                'gxc#proof-effect::t)
                               _%val380371%_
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
                                    _%val380371%_))
                                 '#!void)))))
                   (##fast-call
                    gxc#__apply-mentions-effect__%
                    '#f
                    _%policy380374%_
                    _%stx380364%_)))))
          (##fast-call
           gxc#invalidate-proof-facts
           __tmp387456
           __tmp387455
           __tmp387454)))))
  (define gxc#opaque-expression-facts
    (lambda (_%expr380299%_ _%facts380300%_ _%context380301%_)
      (let ((_%context380310%_ _%context380301%_))
        (gxc#__opaque-expression-facts
         _%expr380299%_
         _%facts380300%_
         _%context380310%_))))
  (define gxc#__transfer-field-store
    (lambda (_%self380193%_
             _%expr380194%_
             _%op380195%_
             _%store380196%_
             _%receiver380197%_
             _%value380198%_)
      (let* ((_%self380207%_ _%self380193%_)
             (_%$%store380218380225%_ _%store380196%_)
             (_%$%E380220380228%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"No clause matching"
                         _%$%store380218380225%_
                         '([field . klass])))
                '#!void))
             (_%$%K380221380287%_
              (lambda (_%klass380231%_ _%field380232%_)
                (let* ((_%facts380234%_
                        (##unchecked-structure-ref _%self380207%_ '1 '#f '#f))
                       (_%target380236%_
                        (let ()
                          (##fast-call
                           gxc#proof-alias
                           _%receiver380197%_
                           _%facts380234%_)))
                       (_%term380238%_
                        (let ()
                          (##fast-call gxc#proof-operand _%value380198%_)))
                       (_%out380284%_
                        (if _%term380238%_
                            (let ((__tmp387462
                                   (cons _%field380232%_
                                         (cons _%target380236%_
                                               (cons (let ()
                                                       (##fast-call
                                                        gxc#proof-alias
                                                        _%term380238%_
                                                        _%facts380234%_))
                                                     '()))))
                                  (__tmp387457
                                   (let ((__tmp387461
                                          (gxc#forget-store-facts
                                           _%facts380234%_
                                           (cons _%field380232%_ '())))
                                         (__tmp387459
                                          (let ((__tmp387460
                                                 (##unchecked-structure-ref
                                                  _%self380207%_
                                                  '2
                                                  '#f
                                                  '#f)))
                                            (##fast-call
                                             unchecked-slot-ref
                                             __tmp387460
                                             'effects)))
                                         (__tmp387458
                                          (lambda (_%$%g380239380241%_)
                                            (let* ((_%policy380244%_
                                                    _%$%g380239380241%_)
                                                   (_%name380247%_
                                                    _%op380195%_)
                                                   (_%policy380251%_
                                                    _%policy380244%_))
                                              (##fast-call
                                               gxc#__procedure-has-effect?
                                               _%policy380251%_
                                               _%name380247%_)))))
                                     (##fast-call
                                      gxc#invalidate-proof-facts
                                      __tmp387461
                                      __tmp387459
                                      __tmp387458))))
                              (##fast-call
                               gxc#observe
                               __tmp387462
                               _%expr380194%_
                               __tmp387457))
                            (let* ((_%expr380266%_ _%expr380194%_)
                                   (_%facts380269%_ _%facts380234%_)
                                   (_%context380272%_
                                    (##unchecked-structure-ref
                                     _%self380207%_
                                     '2
                                     '#f
                                     '#f))
                                   (_%context380276%_ _%context380272%_))
                              (gxc#__opaque-expression-facts
                               _%expr380266%_
                               _%facts380269%_
                               _%context380276%_)))))
                  (if _%klass380231%_
                      (let ((__tmp387463
                             (cons 'nominal-type
                                   (cons _%target380236%_
                                         (cons _%klass380231%_ '())))))
                        (##fast-call
                         gxc#observe
                         __tmp387463
                         _%expr380194%_
                         _%out380284%_))
                      _%out380284%_)))))
        (if (pair? _%$%store380218380225%_)
            (let ((_%$%hd380222380290%_ (##car _%$%store380218380225%_))
                  (_%$%tl380223380292%_ (##cdr _%$%store380218380225%_)))
              (let* ((_%field380295%_ _%$%hd380222380290%_)
                     (_%klass380297%_ _%$%tl380223380292%_))
                (declare (not safe))
                (_%$%K380221380287%_ _%klass380297%_ _%field380295%_)))
            (let () (declare (not safe)) (_%$%E380220380228%_))))))
  (define gxc#transfer-field-store
    (lambda (_%self380167%_
             _%expr380168%_
             _%op380169%_
             _%store380170%_
             _%receiver380171%_
             _%value380172%_)
      (let ((_%self380181%_ _%self380167%_))
        (gxc#__transfer-field-store
         _%self380181%_
         _%expr380168%_
         _%op380169%_
         _%store380170%_
         _%receiver380171%_
         _%value380172%_))))
  (define gxc#__transfer-proof-call%
    (lambda (_%self379837%_ _%expr379838%_)
      (let ((_%self379847%_ _%self379837%_))
        (letrec* ((_%context379859%_
                   (##unchecked-structure-ref _%self379847%_ '2 '#f '#f)))
          (let* ((_%__stx386169386170%_ _%expr379838%_)
                 (_%$%g379864379893%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx386169386170%_)))))
            (let ((_%__kont386171386172%_
                   (lambda (_%$%g379866379959%_ _%$%g379867379960%_)
                     (let ((_%op379988%_
                            (let ()
                              (##fast-call
                               gxc#proof-operator
                               _%$%g379867379960%_)))
                           (_%args379989%_
                            (let ((__tmp387464
                                   (lambda (_%$%g379980379983%_
                                            _%$%g379981379985%_)
                                     (cons _%$%g379980379983%_
                                           _%$%g379981379985%_))))
                              (##fast-call
                               foldr__0
                               __tmp387464
                               '()
                               _%$%g379866379959%_))))
                       (if _%op379988%_
                           (let ((_%$e380078%_
                                  (let ((_%$%store379991380026%_
                                         (let* ((_%h380000%_
                                                 (##unchecked-structure-ref
                                                  (let ((__obj387313
                                                         _%context379859%_))
                                                    (if (##structure-direct-instance-of?
                                                         __obj387313
                                                         'gxc#::proof-context::t)
                                                        (##unchecked-structure-ref
                                                         __obj387313
                                                         '8
                                                         '#f
                                                         '#f)
                                                        (##fast-call
                                                         unchecked-slot-ref
                                                         __obj387313
                                                         'indexed)))
                                                  '6
                                                  '#f
                                                  '#f))
                                                (_%key380003%_ _%op379988%_)
                                                (_%key380024%_
                                                 (let ((_%owner380016%_
                                                        _%h380000%_)
                                                       (_%candidate380018%_
                                                        _%key380003%_))
                                                   _%candidate380018%_)))
                                           (##fast-call
                                            __hash-get
                                            _%h380000%_
                                            _%key380024%_))))
                                    (if _%$%store379991380026%_
                                        (let* ((_%store380029%_
                                                _%$%store379991380026%_)
                                               (_%$%_380031380033%_
                                                (##fx= (length _%args379989%_)
                                                       '2)))
                                          (if _%$%_380031380033%_
                                              (let* ((_%_380035%_
                                                      _%$%_380031380033%_)
                                                     (_%$%receiver380036380038%_
                                                      (let ((__tmp387465
                                                             (car _%args379989%_)))
                                                        (##fast-call
                                                         gxc#proof-operand
                                                         __tmp387465))))
                                                (if _%$%receiver380036380038%_
                                                    (let* ((_%receiver380040%_
                                                            _%$%receiver380036380038%_)
                                                           (_%self380043%_
                                                            _%self379847%_)
                                                           (_%expr380046%_
                                                            _%expr379838%_)
                                                           (_%op380049%_
                                                            _%op379988%_)
                                                           (_%store380052%_
                                                            _%store380029%_)
                                                           (_%receiver380055%_
                                                            _%receiver380040%_)
                                                           (_%value380058%_
                                                            (cadr _%args379989%_))
                                                           (_%self380062%_
                                                            _%self380043%_))
                                                      (gxc#__transfer-field-store
                                                       _%self380062%_
                                                       _%expr380046%_
                                                       _%op380049%_
                                                       _%store380052%_
                                                       _%receiver380055%_
                                                       _%value380058%_))
                                                    '#f))
                                              '#f))
                                        '#f))))
                             (if _%$e380078%_
                                 _%$e380078%_
                                 (let ((_%$e380134%_
                                        (if (let* ((_%h380087%_
                                                    (##unchecked-structure-ref
                                                     (let ((__obj387314
                                                            _%context379859%_))
                                                       (if (##structure-direct-instance-of?
                                                            __obj387314
                                                            'gxc#::proof-context::t)
                                                           (##unchecked-structure-ref
                                                            __obj387314
                                                            '8
                                                            '#f
                                                            '#f)
                                                           (##fast-call
                                                            unchecked-slot-ref
                                                            __obj387314
                                                            'indexed)))
                                                     '1
                                                     '#f
                                                     '#f))
                                                   (_%key380090%_ _%op379988%_)
                                                   (_%key380111%_
                                                    (let ((_%owner380103%_
                                                           _%h380087%_)
                                                          (_%candidate380105%_
                                                           _%key380090%_))
                                                      _%candidate380105%_)))
                                              (##fast-call
                                               __hash-get
                                               _%h380087%_
                                               _%key380111%_))
                                            (let ((_%$%call380112380114%_
                                                   (let ((__tmp387466
                                                          (##unchecked-structure-ref
                                                           _%self379847%_
                                                           '1
                                                           '#f
                                                           '#f)))
                                                     (##fast-call
                                                      gxc#proof-call__%
                                                      _%expr379838%_
                                                      __tmp387466))))
                                              (if _%$%call380112380114%_
                                                  (let* ((_%call380116%_
                                                          _%$%call380112380114%_)
                                                         (_%rules380118%_
                                                          (let ((__obj387315
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%context379859%_))
                    (if (##structure-direct-instance-of?
                         __obj387315
                         'gxc#::proof-context::t)
                        (##unchecked-structure-ref __obj387315 '4 '#f '#f)
                        (##fast-call unchecked-slot-ref __obj387315 'rules))))
                 (_%goal380121%_ (cons 'public-call _%call380116%_))
                 (_%rules380125%_ _%rules380118%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     gxc#__inference-obligations
                                                     _%rules380125%_
                                                     _%goal380121%_))
                                                  '#f))
                                            '#f)))
                                   (if _%$e380134%_
                                       (let ((_%checks380137%_ _%$e380134%_))
                                         (let ((__tmp387471
                                                (lambda (_%goal380139%_
                                                         _%out380140%_)
                                                  (let ()
                                                    (##fast-call
                                                     gxc#observe
                                                     _%goal380139%_
                                                     _%expr379838%_
                                                     _%out380140%_))))
                                               (__tmp387467
                                                (let ((__tmp387470
                                                       (##unchecked-structure-ref
                                                        _%self379847%_
                                                        '1
                                                        '#f
                                                        '#f))
                                                      (__tmp387469
                                                       (let ((__obj387316
                                                              _%context379859%_))
                                                         (if (##structure-direct-instance-of?
                                                              __obj387316
                                                              'gxc#::proof-context::t)
                                                             (##unchecked-structure-ref
                                                              __obj387316
                                                              '6
                                                              '#f
                                                              '#f)
                                                             (##fast-call
                                                              unchecked-slot-ref
                                                              __obj387316
                                                              'effects))))
                                                      (__tmp387468
                                                       (lambda (_%$%g380141380143%_)
                                                         (let* ((_%policy380146%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g380141380143%_)
                        (_%name380149%_ _%op379988%_)
                        (_%policy380153%_ _%policy380146%_))
                   (##fast-call
                    gxc#__procedure-has-effect?
                    _%policy380153%_
                    _%name380149%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (##fast-call
                                                   gxc#invalidate-proof-facts
                                                   __tmp387470
                                                   __tmp387469
                                                   __tmp387468))))
                                           (##fast-call
                                            foldl__0
                                            __tmp387471
                                            __tmp387467
                                            _%checks380137%_)))
                                       '#!void))))
                           '#!void))))
                  (_%__kont386175386176%_ (lambda () '#!void)))
              (let ((_%__match386214386215%_
                     (lambda (_%$%e379868379905%_
                              _%$%hd379869379908%_
                              _%$%tl379870379910%_
                              _%$%e379871379913%_
                              _%$%hd379872379916%_
                              _%$%tl379873379918%_
                              _%$%e379874379921%_
                              _%$%hd379875379924%_
                              _%$%tl379876379926%_
                              _%$%e379877379929%_
                              _%$%hd379878379932%_
                              _%$%tl379879379934%_
                              _%__splice386173386174%_
                              _%$%target379880379937%_
                              _%$%tl379882379939%_)
                       (letrec ((_%$%loop379883379942%_
                                 (lambda (_%$%hd379881379945%_
                                          _%$%arg379887379947%_)
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd379881379945%_))
                                       (let ((_%$%e379884379949%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd379881379945%_))))
                                         (let ((_%$%lp-tl379886379954%_
                                                (##cdr _%$%e379884379949%_))
                                               (_%$%lp-hd379885379952%_
                                                (##car _%$%e379884379949%_)))
                                           (let ((__tmp387472
                                                  (cons _%$%lp-hd379885379952%_
                                                        _%$%arg379887379947%_)))
                                             (declare (not safe))
                                             (_%$%loop379883379942%_
                                              _%$%lp-tl379886379954%_
                                              __tmp387472))))
                                       (let ((_%$%arg379888379957%_
                                              (reverse _%$%arg379887379947%_)))
                                         (_%__kont386171386172%_
                                          _%$%arg379888379957%_
                                          _%$%hd379878379932%_))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop379883379942%_
                            _%$%target379880379937%_
                            '()))))))
                (if (let () (##fast-call gx#stx-pair? _%__stx386169386170%_))
                    (let ((_%$%e379868379905%_
                           (let ()
                             (##fast-call gx#stx-e _%__stx386169386170%_))))
                      (let ((_%$%tl379870379910%_ (##cdr _%$%e379868379905%_))
                            (_%$%hd379869379908%_ (##car _%$%e379868379905%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl379870379910%_))
                            (let ((_%$%e379871379913%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl379870379910%_))))
                              (let ((_%$%tl379873379918%_
                                     (##cdr _%$%e379871379913%_))
                                    (_%$%hd379872379916%_
                                     (##car _%$%e379871379913%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd379872379916%_))
                                    (let ((_%$%e379874379921%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd379872379916%_))))
                                      (let ((_%$%tl379876379926%_
                                             (##cdr _%$%e379874379921%_))
                                            (_%$%hd379875379924%_
                                             (##car _%$%e379874379921%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd379875379924%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#ref
                                                   _%$%hd379875379924%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl379876379926%_))
                                                    (let ((_%$%e379877379929%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl379876379926%_))))
                                                      (let ((_%$%tl379879379934%_
                                                             (##cdr _%$%e379877379929%_))
                                                            (_%$%hd379878379932%_
                                                             (##car _%$%e379877379929%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl379879379934%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair/null? _%$%tl379873379918%_))
                        (let ((_%__splice386173386174%_
                               (let ()
                                 (##fast-call
                                  gx#syntax-split-splice->vector
                                  _%$%tl379873379918%_
                                  '0))))
                          (let ((_%$%tl379882379939%_
                                 (##vector-ref _%__splice386173386174%_ '1))
                                (_%$%target379880379937%_
                                 (##vector-ref _%__splice386173386174%_ '0)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl379882379939%_))
                                (_%__match386214386215%_
                                 _%$%e379868379905%_
                                 _%$%hd379869379908%_
                                 _%$%tl379870379910%_
                                 _%$%e379871379913%_
                                 _%$%hd379872379916%_
                                 _%$%tl379873379918%_
                                 _%$%e379874379921%_
                                 _%$%hd379875379924%_
                                 _%$%tl379876379926%_
                                 _%$%e379877379929%_
                                 _%$%hd379878379932%_
                                 _%$%tl379879379934%_
                                 _%__splice386173386174%_
                                 _%$%target379880379937%_
                                 _%$%tl379882379939%_)
                                (_%__kont386175386176%_))))
                        (_%__kont386175386176%_))
                    (_%__kont386175386176%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont386175386176%_))
                                                (_%__kont386175386176%_))
                                            (_%__kont386175386176%_))))
                                    (_%__kont386175386176%_))))
                            (_%__kont386175386176%_))))
                    (_%__kont386175386176%_)))))))))
  (define gxc#transfer-proof-call%
    (lambda (_%self379815%_ _%expr379816%_)
      (let ((_%self379825%_ _%self379815%_))
        (gxc#__transfer-proof-call% _%self379825%_ _%expr379816%_))))
  (define gxc#__transfer-proofs
    (lambda (_%expr379766%_ _%facts379767%_ _%context379768%_)
      (let* ((_%context379777%_ _%context379768%_)
             (_%out379789%_
              (gxc#apply-proof-transfer__%
               '#f
               _%facts379767%_
               _%context379777%_
               _%expr379766%_)))
        (if (eq? _%out379789%_ '#!void)
            (if (##structure-instance-of?
                 (let ()
                   (##fast-call
                    gxc#apply-basic-expression-type
                    _%expr379766%_))
                 'gxc#!abort::t)
                '#f
                (let* ((_%expr379794%_ _%expr379766%_)
                       (_%facts379797%_ _%facts379767%_)
                       (_%context379800%_ _%context379777%_)
                       (_%context379804%_ _%context379800%_))
                  (gxc#__opaque-expression-facts
                   _%expr379794%_
                   _%facts379797%_
                   _%context379804%_)))
            _%out379789%_))))
  (define gxc#transfer-proofs
    (lambda (_%expr379743%_ _%facts379744%_ _%context379745%_)
      (let ((_%context379754%_ _%context379745%_))
        (gxc#__transfer-proofs
         _%expr379743%_
         _%facts379744%_
         _%context379754%_))))
  (define gxc#__observe-predicate
    (lambda (_%self379712%_
             _%pred379713%_
             _%name379714%_
             _%source379715%_
             _%facts379716%_)
      (let ((_%self379725%_ _%self379712%_))
        (let ((__tmp387476
               (lambda (_%call379737%_ _%f379738%_)
                 (let ((__tmp387477 (cons 'true _%call379737%_)))
                   (##fast-call
                    gxc#observe
                    __tmp387477
                    _%source379715%_
                    _%f379738%_))))
              (__tmp387473
               (let ((_%$e379740%_
                      (let ((__tmp387475
                             (let ()
                               (##fast-call
                                unchecked-slot-ref
                                _%self379725%_
                                'predicates)))
                            (__tmp387474
                             (cons _%pred379713%_ (cons _%name379714%_ '()))))
                        (declare (not safe))
                        (__tmp387475 __tmp387474))))
                 (if _%$e379740%_ _%$e379740%_ '()))))
          (##fast-call foldl__0 __tmp387476 _%facts379716%_ __tmp387473)))))
  (define gxc#observe-predicate
    (lambda (_%self379687%_
             _%pred379688%_
             _%name379689%_
             _%source379690%_
             _%facts379691%_)
      (let ((_%self379700%_ _%self379687%_))
        (gxc#__observe-predicate
         _%self379700%_
         _%pred379688%_
         _%name379689%_
         _%source379690%_
         _%facts379691%_))))
  (define gxc#__observe-call-result
    (lambda (_%self379407%_ _%name379408%_ _%rhs379409%_ _%facts379410%_)
      (let* ((_%self379419%_ _%self379407%_)
             (_%__stx386217386218%_ _%rhs379409%_)
             (_%$%g379432379461%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx386217386218%_)))))
        (let ((_%__kont386219386220%_
               (lambda (_%$%g379434379527%_ _%$%g379435379528%_)
                 (let ((_%$e379589%_
                        (if (pair? (let ((__tmp387478
                                          (lambda (_%$%g379549379552%_
                                                   _%$%g379550379554%_)
                                            (cons _%$%g379549379552%_
                                                  _%$%g379550379554%_))))
                                     (##fast-call
                                      foldr__0
                                      __tmp387478
                                      '()
                                      _%$%g379434379527%_)))
                            (let* ((_%h379563%_
                                    (##unchecked-structure-ref
                                     (let ()
                                       (##fast-call
                                        unchecked-slot-ref
                                        _%self379419%_
                                        'indexed))
                                     '3
                                     '#f
                                     '#f))
                                   (_%key379566%_
                                    (let ()
                                      (##fast-call
                                       gxc#proof-operator
                                       _%$%g379435379528%_)))
                                   (_%key379587%_
                                    (let ((_%owner379579%_ _%h379563%_)
                                          (_%candidate379581%_ _%key379566%_))
                                      _%candidate379581%_)))
                              (##fast-call
                               __hash-get
                               _%h379563%_
                               _%key379587%_))
                            '#f)))
                   (if _%$e379589%_
                       (let* ((_%kind379592%_ _%$e379589%_)
                              (_%out379594%_
                               (let ((__tmp387481
                                      (cons _%kind379592%_
                                            (cons _%name379408%_ '())))
                                     (__tmp387479
                                      (let ((__tmp387480
                                             (cons 'mutable
                                                   (cons _%name379408%_ '()))))
                                        (##fast-call
                                         gxc#observe
                                         __tmp387480
                                         _%rhs379409%_
                                         _%facts379410%_))))
                                 (##fast-call
                                  gxc#observe
                                  __tmp387481
                                  _%rhs379409%_
                                  __tmp387479)))
                              (_%$e379603%_
                               (let ((__tmp387482
                                      (car (let ((__tmp387483
                                                  (lambda (_%$%g379595379598%_
                                                           _%$%g379596379600%_)
                                                    (cons _%$%g379595379598%_
                                                          _%$%g379596379600%_))))
                                             (##fast-call
                                              foldr__0
                                              __tmp387483
                                              '()
                                              _%$%g379434379527%_)))))
                                 (##fast-call gxc#proof-operand __tmp387482))))
                         (if _%$e379603%_
                             (let* ((_%n379606%_ _%$e379603%_)
                                    (__tmp387484
                                     (cons 'extent
                                           (cons _%name379408%_
                                                 (cons (let ()
                                                         (##fast-call
                                                          gxc#proof-alias
                                                          _%n379606%_
                                                          _%facts379410%_))
                                                       '())))))
                               (##fast-call
                                gxc#observe
                                __tmp387484
                                _%rhs379409%_
                                _%out379594%_))
                             _%out379594%_))
                       (let ((_%$e379641%_
                              (let* ((_%h379615%_
                                      (##unchecked-structure-ref
                                       (let ()
                                         (##fast-call
                                          unchecked-slot-ref
                                          _%self379419%_
                                          'indexed))
                                       '9
                                       '#f
                                       '#f))
                                     (_%key379618%_
                                      (let ()
                                        (##fast-call
                                         gxc#proof-operator
                                         _%$%g379435379528%_)))
                                     (_%key379639%_
                                      (let ((_%owner379631%_ _%h379615%_)
                                            (_%candidate379633%_
                                             _%key379618%_))
                                        _%candidate379633%_)))
                                (##fast-call
                                 __hash-get
                                 _%h379615%_
                                 _%key379639%_))))
                         (if _%$e379641%_
                             (let ((_%relation379645%_ _%$e379641%_))
                               (let _%loop379648%_ ((_%args379650%_
                                                     (let ((__tmp387494
                                                            (lambda (_%$%g379675379678%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g379676379680%_)
                      (cons _%$%g379675379678%_ _%$%g379676379680%_))))
               (##fast-call foldr__0 __tmp387494 '() _%$%g379434379527%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%pos379651%_ '0)
                                                    (_%terms379652%_ '())
                                                    (_%facts379653%_
                                                     _%facts379410%_))
                                 (if (null? _%args379650%_)
                                     (let ((__tmp387485
                                            (cons _%relation379645%_
                                                  (cons _%name379408%_
                                                        (reverse _%terms379652%_)))))
                                       (##fast-call
                                        gxc#observe
                                        __tmp387485
                                        _%rhs379409%_
                                        _%facts379653%_))
                                     (let* ((_%arg379655%_
                                             (car _%args379650%_))
                                            (_%term379665%_
                                             (let ((_%$e379657%_
                                                    (let ()
                                                      (##fast-call
                                                       gxc#proof-operand
                                                       _%arg379655%_))))
                                               (if _%$e379657%_
                                                   (let ()
                                                     (##fast-call
                                                      gxc#proof-alias
                                                      _%$e379657%_
                                                      _%facts379653%_))
                                                   (cons 'argument
                                                         (cons _%name379408%_
                                                               (cons _%pos379651%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (_%preds379667%_
                                             (let ((__tmp387486
                                                    (let ()
                                                      (##fast-call
                                                       unchecked-slot-ref
                                                       _%self379419%_
                                                       'nominal-predicates))))
                                               (declare (not safe))
                                               (__tmp387486 _%arg379655%_))))
                                       (let ((__tmp387493 (cdr _%args379650%_))
                                             (__tmp387492 (+ _%pos379651%_ '1))
                                             (__tmp387491
                                              (cons _%term379665%_
                                                    _%terms379652%_))
                                             (__tmp387487
                                              (let ((__tmp387489
                                                     (lambda (_%p379670%_
                                                              _%out379671%_)
                                                       (let ((__tmp387490
                                                              (cons 'true
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%p379670%_ (cons _%term379665%_ '())))))
                 (##fast-call
                  gxc#observe
                  __tmp387490
                  _%arg379655%_
                  _%out379671%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (__tmp387488
                                                     (let ((_%$e379673%_
                                                            _%preds379667%_))
                                                       (if _%$e379673%_
                                                           _%$e379673%_
                                                           '()))))
                                                (##fast-call
                                                 foldl__0
                                                 __tmp387489
                                                 _%facts379653%_
                                                 __tmp387488))))
                                         (declare (not safe))
                                         (_%loop379648%_
                                          __tmp387493
                                          __tmp387492
                                          __tmp387491
                                          __tmp387487))))))
                             _%facts379410%_))))))
              (_%__kont386223386224%_ (lambda () _%facts379410%_)))
          (let ((_%__match386266386267%_
                 (lambda (_%$%e379436379473%_
                          _%$%hd379437379476%_
                          _%$%tl379438379478%_
                          _%$%e379439379481%_
                          _%$%hd379440379484%_
                          _%$%tl379441379486%_
                          _%$%e379442379489%_
                          _%$%hd379443379492%_
                          _%$%tl379444379494%_
                          _%$%e379445379497%_
                          _%$%hd379446379500%_
                          _%$%tl379447379502%_
                          _%__splice386221386222%_
                          _%$%target379448379505%_
                          _%$%tl379450379507%_)
                   (letrec ((_%$%loop379451379510%_
                             (lambda (_%$%hd379449379513%_
                                      _%$%arg379455379515%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd379449379513%_))
                                   (let ((_%$%e379452379517%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd379449379513%_))))
                                     (let ((_%$%lp-tl379454379522%_
                                            (##cdr _%$%e379452379517%_))
                                           (_%$%lp-hd379453379520%_
                                            (##car _%$%e379452379517%_)))
                                       (let ((__tmp387495
                                              (cons _%$%lp-hd379453379520%_
                                                    _%$%arg379455379515%_)))
                                         (declare (not safe))
                                         (_%$%loop379451379510%_
                                          _%$%lp-tl379454379522%_
                                          __tmp387495))))
                                   (let ((_%$%arg379456379525%_
                                          (reverse _%$%arg379455379515%_)))
                                     (_%__kont386219386220%_
                                      _%$%arg379456379525%_
                                      _%$%hd379446379500%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop379451379510%_
                        _%$%target379448379505%_
                        '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx386217386218%_))
                (let ((_%$%e379436379473%_
                       (let () (##fast-call gx#stx-e _%__stx386217386218%_))))
                  (let ((_%$%tl379438379478%_ (##cdr _%$%e379436379473%_))
                        (_%$%hd379437379476%_ (##car _%$%e379436379473%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd379437379476%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#call
                               _%$%hd379437379476%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl379438379478%_))
                                (let ((_%$%e379439379481%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl379438379478%_))))
                                  (let ((_%$%tl379441379486%_
                                         (##cdr _%$%e379439379481%_))
                                        (_%$%hd379440379484%_
                                         (##car _%$%e379439379481%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd379440379484%_))
                                        (let ((_%$%e379442379489%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd379440379484%_))))
                                          (let ((_%$%tl379444379494%_
                                                 (##cdr _%$%e379442379489%_))
                                                (_%$%hd379443379492%_
                                                 (##car _%$%e379442379489%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#identifier?
                                                   _%$%hd379443379492%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-eq?
                                                       '%#ref
                                                       _%$%hd379443379492%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl379444379494%_))
                                                        (let ((_%$%e379445379497%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl379444379494%_))))
                  (let ((_%$%tl379447379502%_ (##cdr _%$%e379445379497%_))
                        (_%$%hd379446379500%_ (##car _%$%e379445379497%_)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl379447379502%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-pair/null?
                               _%$%tl379441379486%_))
                            (let ((_%__splice386221386222%_
                                   (let ()
                                     (##fast-call
                                      gx#syntax-split-splice->vector
                                      _%$%tl379441379486%_
                                      '0))))
                              (let ((_%$%tl379450379507%_
                                     (##vector-ref
                                      _%__splice386221386222%_
                                      '1))
                                    (_%$%target379448379505%_
                                     (##vector-ref
                                      _%__splice386221386222%_
                                      '0)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl379450379507%_))
                                    (_%__match386266386267%_
                                     _%$%e379436379473%_
                                     _%$%hd379437379476%_
                                     _%$%tl379438379478%_
                                     _%$%e379439379481%_
                                     _%$%hd379440379484%_
                                     _%$%tl379441379486%_
                                     _%$%e379442379489%_
                                     _%$%hd379443379492%_
                                     _%$%tl379444379494%_
                                     _%$%e379445379497%_
                                     _%$%hd379446379500%_
                                     _%$%tl379447379502%_
                                     _%__splice386221386222%_
                                     _%$%target379448379505%_
                                     _%$%tl379450379507%_)
                                    (_%__kont386223386224%_))))
                            (_%__kont386223386224%_))
                        (_%__kont386223386224%_))))
                (_%__kont386223386224%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont386223386224%_))
                                                (_%__kont386223386224%_))))
                                        (_%__kont386223386224%_))))
                                (_%__kont386223386224%_))
                            (_%__kont386223386224%_))
                        (_%__kont386223386224%_))))
                (_%__kont386223386224%_)))))))
  (define gxc#observe-call-result
    (lambda (_%self379383%_ _%name379384%_ _%rhs379385%_ _%facts379386%_)
      (let ((_%self379395%_ _%self379383%_))
        (gxc#__observe-call-result
         _%self379395%_
         _%name379384%_
         _%rhs379385%_
         _%facts379386%_))))
  (define gxc#::template-shape::t
    (let ((__tmp387497 (list gxc#::false::t))
          (__tmp387496 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::template-shape::t
       '::template-shape
       __tmp387497
       '(facts)
       __tmp387496
       '#f)))
  (define gxc#::template-shape?
    (let () (##fast-call __make-class-predicate gxc#::template-shape::t)))
  (define gxc#make-::template-shape
    (lambda _%$args379380%_
      (##apply make-instance gxc#::template-shape::t _%$args379380%_)))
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
    (let ((__tmp387498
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
      (##fast-call make-atomic-promise __tmp387498)))
  (define gxc#apply-template-shape__%
    (lambda (_%@@keywords379352%_ _%$%facts379349379353%_ _%stx379354%_)
      (let ((_%facts379357%_
             (if (eq? _%$%facts379349379353%_ absent-value)
                 (let ()
                   (declare (not safe))
                   (error '"Missing required keyword argument" 'facts:))
                 _%$%facts379349379353%_)))
        (force gxc#::template-shape-bind-methods!)
        (let* ((_%self379359%_
                (let ((__obj387318 (##structure gxc#::template-shape::t '#f)))
                  (##unchecked-structure-set!
                   __obj387318
                   _%facts379357%_
                   '1
                   '#f
                   '#f)
                  __obj387318))
               (__tmp387499
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self379359%_
                     _%stx379354%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp387499
           gxc#current-compile-method
           _%self379359%_)))))
  (define gxc#apply-template-shape__@
    (letrec ((_g387501_
              (lambda (_g387502_
                       #!optional
                       (_g387504_ '#!missing-argument)
                       #!rest
                       _g387503_)
                (if (##vector? _g387502_)
                    (let _g387505_ ((_g387507_ _g387504_) (_g387508_ #f))
                      (cond ((##not (##pair? _g387507_))
                             (##apply gxc#apply-template-shape__%
                                      #f
                                      absent-value
                                      _g387504_))
                            ((##keyword? (##car _g387507_))
                             (let _g387506_ ((_g387507_ _g387507_)
                                             (_g387500_ absent-value))
                               (if (##pair? _g387507_)
                                   (let ((_g387509_ (##car _g387507_))
                                         (_g387510_ (##cdr _g387507_)))
                                     (cond ((##not (##pair? _g387510_))
                                            (##apply keyword-dispatch
                                                     _g387502_
                                                     _g387501_
                                                     _g387504_))
                                           ((and (##eq? _g387509_ 'facts:)
                                                 (##eq? _g387500_
                                                        absent-value))
                                            (_g387506_
                                             (##cdr _g387510_)
                                             (##car _g387510_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g387502_
                                                     _g387501_
                                                     _g387504_))))
                                   (if _g387508_
                                       (begin
                                         (##set-cdr! _g387508_ '())
                                         (##apply gxc#apply-template-shape__%
                                                  #f
                                                  _g387500_
                                                  _g387504_))
                                       (gxc#apply-template-shape__%
                                        #f
                                        _g387500_)))))
                            ((or (##eq? (##car _g387507_) '#!key)
                                 (##eq? (##car _g387507_) '#!rest))
                             (##apply keyword-dispatch
                                      _g387502_
                                      _g387501_
                                      _g387504_))
                            (else (_g387505_ (##cdr _g387507_) _g387507_))))
                    (##apply gxc#apply-template-shape__%
                             _g387502_
                             (symbolic-table-ref
                              _g387502_
                              'facts:
                              absent-value)
                             (if (##eq? _g387504_ '#!missing-argument)
                                 _g387503_
                                 (##cons _g387504_ _g387503_)))))))
      _g387501_))
  (define gxc#apply-template-shape
    (lambda _%$%args379350379376%_
      (gxc#apply-template-shape__@ '#(facts:) _%$%args379350379376%_)))
  (define gxc#__template-shape-ref%
    (lambda (_%self379224%_ _%stx379225%_)
      (let* ((_%self379234%_ _%self379224%_)
             (_%$%g379246379259%_
              (lambda (_%$%g379247379256%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g379247379256%_))))
             (_%$%g379245379345%_
              (lambda (_%$%g379247379262%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g379247379262%_))
                    (let ((_%$%e379249379264%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g379247379262%_))))
                      (let ((_%$%hd379250379267%_ (##car _%$%e379249379264%_))
                            (_%$%tl379251379269%_ (##cdr _%$%e379249379264%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl379251379269%_))
                            (let ((_%$%e379252379272%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl379251379269%_))))
                              (let ((_%$%hd379253379275%_
                                     (##car _%$%e379252379272%_))
                                    (_%$%tl379254379277%_
                                     (##cdr _%$%e379252379272%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl379254379277%_))
                                    (let ((_%$%name379291379293%_
                                           (let ()
                                             (##fast-call
                                              gxc#proof-reference
                                              _%$%hd379253379275%_))))
                                      (if _%$%name379291379293%_
                                          (let* ((_%name379295%_
                                                  _%$%name379291379293%_)
                                                 (_%$%source379296379298%_
                                                  (let ((__tmp387511
                                                         (##unchecked-structure-ref
                                                          _%self379234%_
                                                          '1
                                                          '#f
                                                          '#f)))
                                                    (##fast-call
                                                     gxc#proof-alias
                                                     _%name379295%_
                                                     __tmp387511))))
                                            (if _%$%source379296379298%_
                                                (let ((_%source379300%_
                                                       _%$%source379296379298%_))
                                                  (let ((__tmp387513
                                                         (lambda (_%p379303%_)
                                                           (let* ((_%$%g379304379314%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##direct-structure-ref
                            _%p379303%_
                            '1
                            gxc#inference-proof::t
                            '#f))
                          (_%$%else379306379322%_ (lambda () '#f))
                          (_%$%K379308379328%_
                           (lambda (_%shape379325%_ _%id379326%_)
                             (if (eq? _%id379326%_ _%source379300%_)
                                 _%shape379325%_
                                 '#f))))
                     (if (pair? _%$%g379304379314%_)
                         (let ((_%$%hd379309379331%_
                                (##car _%$%g379304379314%_))
                               (_%$%tl379310379333%_
                                (##cdr _%$%g379304379314%_)))
                           (if (##eq? _%$%hd379309379331%_ 'template-shape)
                               (if (pair? _%$%tl379310379333%_)
                                   (let ((_%$%hd379311379336%_
                                          (##car _%$%tl379310379333%_))
                                         (_%$%tl379312379338%_
                                          (##cdr _%$%tl379310379333%_)))
                                     (let* ((_%id379341%_ _%$%hd379311379336%_)
                                            (_%shape379343%_
                                             _%$%tl379312379338%_))
                                       (declare (not safe))
                                       (_%$%K379308379328%_
                                        _%shape379343%_
                                        _%id379341%_)))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%else379306379322%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%else379306379322%_))))
                         (let ()
                           (declare (not safe))
                           (_%$%else379306379322%_))))))
                (__tmp387512
                 (##unchecked-structure-ref _%self379234%_ '1 '#f '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     ormap__0
                                                     __tmp387513
                                                     __tmp387512)))
                                                '#f))
                                          '#f))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g379246379259%_
                                       _%$%g379247379262%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g379246379259%_ _%$%g379247379262%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g379246379259%_ _%$%g379247379262%_))))))
        (declare (not safe))
        (_%$%g379245379345%_ _%stx379225%_))))
  (define gxc#template-shape-ref%
    (lambda (_%self379202%_ _%stx379203%_)
      (let ((_%self379212%_ _%self379202%_))
        (gxc#__template-shape-ref% _%self379212%_ _%stx379203%_))))
  (define gxc#__template-shape-annotation%
    (lambda (_%self378986%_ _%stx378987%_)
      (let* ((_%self378996%_ _%self378986%_)
             (_%__stx386269386270%_ _%stx378987%_)
             (_%$%g379009379053%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx386269386270%_)))))
        (let ((_%__kont386271386272%_
               (lambda (_%$%g379011379165%_
                        _%$%g379012379166%_
                        _%$%g379013379167%_
                        _%$%g379014379168%_)
                 (let ((_%$%name379193379195%_
                        (let ()
                          (##fast-call
                           gxc#proof-reference
                           _%$%g379014379168%_))))
                   (if _%$%name379193379195%_
                       (let ((_%name379197%_ _%$%name379193379195%_))
                         (cons (let ((__tmp387514
                                      (##unchecked-structure-ref
                                       _%self378996%_
                                       '1
                                       '#f
                                       '#f)))
                                 (##fast-call
                                  gxc#proof-alias
                                  _%name379197%_
                                  __tmp387514))
                               (cons (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%g379013379167%_))
                                     (cons (let ((__tmp387515
                                                  (cons (let ()
                                                          (##fast-call
                                                           gx#datum->syntax__0
                                                           '#f
                                                           '@type))
                                                        (cons _%$%g379011379165%_
                                                              '()))))
                                             (##fast-call
                                              gxc#basic-expression-type-annotation-typedecl
                                              _%stx378987%_
                                              __tmp387515))
                                           '()))))
                       '#f))))
              (_%__kont386273386274%_
               (lambda (_%$%g379039379082%_)
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self378996%_
                    _%$%g379039379082%_)))))
          (let ((_%__match386342386343%_
                 (lambda (_%$%e379040379058%_
                          _%$%hd379041379061%_
                          _%$%tl379042379063%_
                          _%$%e379043379066%_
                          _%$%hd379044379069%_
                          _%$%tl379045379071%_)
                   (if (let () (##fast-call gx#stx-pair? _%$%tl379045379071%_))
                       (let ((_%$%e379046379074%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl379045379071%_))))
                         (let ((_%$%tl379048379079%_
                                (##cdr _%$%e379046379074%_))
                               (_%$%hd379047379077%_
                                (##car _%$%e379046379074%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl379048379079%_))
                               (_%__kont386273386274%_ _%$%hd379047379077%_)
                               (let ()
                                 (declare (not safe))
                                 (_%$%g379009379053%_)))))
                       (let () (declare (not safe)) (_%$%g379009379053%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx386269386270%_))
                (let ((_%$%e379015379101%_
                       (let () (##fast-call gx#stx-e _%__stx386269386270%_))))
                  (let ((_%$%tl379017379106%_ (##cdr _%$%e379015379101%_))
                        (_%$%hd379016379104%_ (##car _%$%e379015379101%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl379017379106%_))
                        (let ((_%$%e379018379109%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl379017379106%_))))
                          (let ((_%$%tl379020379114%_
                                 (##cdr _%$%e379018379109%_))
                                (_%$%hd379019379112%_
                                 (##car _%$%e379018379109%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd379019379112%_))
                                (let ((_%$%e379021379117%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd379019379112%_))))
                                  (let ((_%$%tl379023379122%_
                                         (##cdr _%$%e379021379117%_))
                                        (_%$%hd379022379120%_
                                         (##car _%$%e379021379117%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd379022379120%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@template-result
                                               _%$%hd379022379120%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl379023379122%_))
                                                (let ((_%$%e379024379125%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl379023379122%_))))
                                                  (let ((_%$%tl379026379130%_
                                                         (##cdr _%$%e379024379125%_))
                                                        (_%$%hd379025379128%_
                                                         (##car _%$%e379024379125%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl379026379130%_))
                                                        (let ((_%$%e379027379133%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl379026379130%_))))
                  (let ((_%$%tl379029379138%_ (##cdr _%$%e379027379133%_))
                        (_%$%hd379028379136%_ (##car _%$%e379027379133%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl379029379138%_))
                        (let ((_%$%e379030379141%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl379029379138%_))))
                          (let ((_%$%tl379032379146%_
                                 (##cdr _%$%e379030379141%_))
                                (_%$%hd379031379144%_
                                 (##car _%$%e379030379141%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl379032379146%_))
                                (let ((_%$%e379033379149%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl379032379146%_))))
                                  (let ((_%$%tl379035379154%_
                                         (##cdr _%$%e379033379149%_))
                                        (_%$%hd379034379152%_
                                         (##car _%$%e379033379149%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl379035379154%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl379020379114%_))
                                            (let ((_%$%e379036379157%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl379020379114%_))))
                                              (let ((_%$%tl379038379162%_
                                                     (##cdr _%$%e379036379157%_))
                                                    (_%$%hd379037379160%_
                                                     (##car _%$%e379036379157%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl379038379162%_))
                                                    (_%__kont386271386272%_
                                                     _%$%hd379034379152%_
                                                     _%$%hd379031379144%_
                                                     _%$%hd379028379136%_
                                                     _%$%hd379025379128%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g379009379053%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g379009379053%_)))
                                        (_%__match386342386343%_
                                         _%$%e379015379101%_
                                         _%$%hd379016379104%_
                                         _%$%tl379017379106%_
                                         _%$%e379018379109%_
                                         _%$%hd379019379112%_
                                         _%$%tl379020379114%_))))
                                (_%__match386342386343%_
                                 _%$%e379015379101%_
                                 _%$%hd379016379104%_
                                 _%$%tl379017379106%_
                                 _%$%e379018379109%_
                                 _%$%hd379019379112%_
                                 _%$%tl379020379114%_))))
                        (_%__match386342386343%_
                         _%$%e379015379101%_
                         _%$%hd379016379104%_
                         _%$%tl379017379106%_
                         _%$%e379018379109%_
                         _%$%hd379019379112%_
                         _%$%tl379020379114%_))))
                (_%__match386342386343%_
                 _%$%e379015379101%_
                 _%$%hd379016379104%_
                 _%$%tl379017379106%_
                 _%$%e379018379109%_
                 _%$%hd379019379112%_
                 _%$%tl379020379114%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match386342386343%_
                                                 _%$%e379015379101%_
                                                 _%$%hd379016379104%_
                                                 _%$%tl379017379106%_
                                                 _%$%e379018379109%_
                                                 _%$%hd379019379112%_
                                                 _%$%tl379020379114%_))
                                            (_%__match386342386343%_
                                             _%$%e379015379101%_
                                             _%$%hd379016379104%_
                                             _%$%tl379017379106%_
                                             _%$%e379018379109%_
                                             _%$%hd379019379112%_
                                             _%$%tl379020379114%_))
                                        (_%__match386342386343%_
                                         _%$%e379015379101%_
                                         _%$%hd379016379104%_
                                         _%$%tl379017379106%_
                                         _%$%e379018379109%_
                                         _%$%hd379019379112%_
                                         _%$%tl379020379114%_))))
                                (_%__match386342386343%_
                                 _%$%e379015379101%_
                                 _%$%hd379016379104%_
                                 _%$%tl379017379106%_
                                 _%$%e379018379109%_
                                 _%$%hd379019379112%_
                                 _%$%tl379020379114%_))))
                        (let () (declare (not safe)) (_%$%g379009379053%_)))))
                (let () (declare (not safe)) (_%$%g379009379053%_))))))))
  (define gxc#template-shape-annotation%
    (lambda (_%self378964%_ _%stx378965%_)
      (let ((_%self378974%_ _%self378964%_))
        (gxc#__template-shape-annotation% _%self378974%_ _%stx378965%_))))
  (define gxc#template-shape-call%
    (lambda (_%self378724%_ _%stx378725%_)
      (let* ((_%__stx386379386380%_ _%stx378725%_)
             (_%$%g378728378748%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx386379386380%_)))))
        (let ((_%__kont386381386382%_
               (lambda (_%$%g378730378792%_ _%$%g378731378793%_)
                 (let* ((_%name378811%_
                         (let ()
                           (##fast-call
                            gxc#proof-operator
                            _%$%g378731378793%_)))
                        (_%projection378813%_
                         (let ()
                           (##fast-call
                            gxc#product-declaration
                            'product-projection
                            _%name378811%_))))
                   (if (or _%projection378813%_
                           (let ()
                             (##fast-call
                              gxc#product-declaration
                              'product-builder
                              _%name378811%_)))
                       (let* ((_%args378819%_ _%$%g378730378792%_)
                              (_%shapes378825%_
                               (map (lambda (_%$%g378820378822%_)
                                      (let ()
                                        (##fast-call
                                         gxc#compile-e__1
                                         _%self378724%_
                                         _%$%g378820378822%_)))
                                    _%args378819%_))
                              (_%source378827%_
                               (let ()
                                 (##fast-call
                                  find
                                  identity
                                  _%shapes378825%_))))
                         (letrec ((_%same-source?378830%_
                                   (lambda (_%shape378956%_)
                                     (let ((_%$e378958%_
                                            (not _%shape378956%_)))
                                       (if _%$e378958%_
                                           _%$e378958%_
                                           (if (eq? (car _%shape378956%_)
                                                    (car _%source378827%_))
                                               (eq? (cadr _%shape378956%_)
                                                    (cadr _%source378827%_))
                                               '#f))))))
                           (if _%source378827%_
                               (if (let ()
                                     (##fast-call
                                      andmap__0
                                      _%same-source?378830%_
                                      _%shapes378825%_))
                                   (let ((_%types378881%_
                                          (map (lambda (_%arg378832%_
                                                        _%shape378833%_)
                                                 (cons _%arg378832%_
                                                       (if _%shape378833%_
                                                           (caddr _%shape378833%_)
                                                           (let* ((_%__stx386353386354%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%arg378832%_)
                          (_%$%g378836378848%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx386353386354%_)))))
                     (let ((_%__kont386355386356%_
                            (lambda ()
                              (let ()
                                (##fast-call
                                 gxc#apply-basic-expression-type
                                 _%arg378832%_))))
                           (_%__kont386357386358%_ (lambda () '#f)))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%__stx386353386354%_))
                           (let ((_%$%e378838378860%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%__stx386353386354%_))))
                             (let ((_%$%tl378840378865%_
                                    (##cdr _%$%e378838378860%_))
                                   (_%$%hd378839378863%_
                                    (##car _%$%e378838378860%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#identifier?
                                      _%$%hd378839378863%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-eq?
                                          '%#quote
                                          _%$%hd378839378863%_))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%tl378840378865%_))
                                           (let ((_%$%e378841378868%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%tl378840378865%_))))
                                             (let ((_%$%tl378843378873%_
                                                    (##cdr _%$%e378841378868%_))
                                                   (_%$%hd378842378871%_
                                                    (##car _%$%e378841378868%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-null?
                                                      _%$%tl378843378873%_))
                                                   (_%__kont386355386356%_)
                                                   (_%__kont386357386358%_))))
                                           (_%__kont386357386358%_))
                                       (_%__kont386357386358%_))
                                   (_%__kont386357386358%_))))
                           (_%__kont386357386358%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               _%args378819%_
                                               _%shapes378825%_)))
                                     (letrec ((_%operand378883%_
                                               (lambda (_%arg378954%_)
                                                 (let ()
                                                   (##fast-call
                                                    agetq__0
                                                    _%arg378954%_
                                                    _%types378881%_)))))
                                       (let ((_%$%type378884378950%_
                                              (let ((_%$e378886%_
                                                     (let ()
                                                       (##fast-call
                                                        gxc#fresh-product-type__%
                                                        _%$%g378731378793%_
                                                        _%args378819%_
                                                        _%operand378883%_))))
                                                (if _%$e378886%_
                                                    _%$e378886%_
                                                    (let ((_%$%_378888378890%_
                                                           _%projection378813%_))
                                                      (if _%$%_378888378890%_
                                                          (let* ((_%_378892%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%_378888378890%_)
                         (_%$%_378893378895%_
                          (##fx= (length _%args378819%_) '1)))
                    (if _%$%_378893378895%_
                        (let* ((_%_378897%_ _%$%_378893378895%_)
                               (_%$%from378898378900%_
                                (let ((__tmp387516 (car _%args378819%_)))
                                  (declare (not safe))
                                  (_%operand378883%_ __tmp387516))))
                          (if _%$%from378898378900%_
                              (let* ((_%from378902%_ _%$%from378898378900%_)
                                     (_%$%product378903378908%_
                                      (let ((_%$e378905%_
                                             (let ()
                                               (##fast-call
                                                gxc#nonempty-spine-type
                                                _%stx378725%_
                                                _%from378902%_))))
                                        (if _%$e378905%_
                                            _%$e378905%_
                                            _%from378902%_))))
                                (if _%$%product378903378908%_
                                    (let* ((_%product378910%_
                                            _%$%product378903378908%_)
                                           (_%$%_378911378913%_
                                            (##structure-instance-of?
                                             _%product378910%_
                                             'gxc#!application::t)))
                                      (if _%$%_378911378913%_
                                          (let* ((_%_378936%_
                                                  _%$%_378911378913%_)
                                                 (_%$%builder378938378940%_
                                                  (let ((__tmp387517
                                                         (car _%projection378813%_)))
                                                    (##fast-call
                                                     gxc#product-declaration
                                                     'product-builder
                                                     __tmp387517))))
                                            (if _%$%builder378938378940%_
                                                (let* ((_%builder378942%_
                                                        _%$%builder378938378940%_)
                                                       (_%$%_378943378945%_
                                                        (eq? (car _%builder378942%_)
                                                             (##structure-ref
                                                              _%product378910%_
                                                              '2
                                                              gxc#!application::t
                                                              '#f))))
                                                  (if _%$%_378943378945%_
                                                      (let ((_%_378947%_
                                                             _%$%_378943378945%_))
                                                        (list-ref
                                                         (##structure-ref
                                                          _%product378910%_
                                                          '4
                                                          gxc#!application::t
                                                          '#f)
                                                         (caddr _%projection378813%_)))
                                                      '#f))
                                                '#f))
                                          '#f))
                                    '#f))
                              '#f))
                        '#f))
                  '#f))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (if _%$%type378884378950%_
                                             (let ((_%type378952%_
                                                    _%$%type378884378950%_))
                                               (cons (car _%source378827%_)
                                                     (cons (cadr _%source378827%_)
                                                           (cons _%type378952%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             '#f))))
                                   '#f)
                               '#f)))
                       '#f))))
              (_%__kont386383386384%_ (lambda () '#f)))
          (if (let () (##fast-call gx#stx-pair? _%__stx386379386380%_))
              (let ((_%$%e378732378760%_
                     (let () (##fast-call gx#stx-e _%__stx386379386380%_))))
                (let ((_%$%tl378734378765%_ (##cdr _%$%e378732378760%_))
                      (_%$%hd378733378763%_ (##car _%$%e378732378760%_)))
                  (if (let () (##fast-call gx#stx-pair? _%$%tl378734378765%_))
                      (let ((_%$%e378735378768%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl378734378765%_))))
                        (let ((_%$%tl378737378773%_
                               (##cdr _%$%e378735378768%_))
                              (_%$%hd378736378771%_
                               (##car _%$%e378735378768%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%hd378736378771%_))
                              (let ((_%$%e378738378776%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%hd378736378771%_))))
                                (let ((_%$%tl378740378781%_
                                       (##cdr _%$%e378738378776%_))
                                      (_%$%hd378739378779%_
                                       (##car _%$%e378738378776%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd378739378779%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#ref
                                             _%$%hd378739378779%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl378740378781%_))
                                              (let ((_%$%e378741378784%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl378740378781%_))))
                                                (let ((_%$%tl378743378789%_
                                                       (##cdr _%$%e378741378784%_))
                                                      (_%$%hd378742378787%_
                                                       (##car _%$%e378741378784%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl378743378789%_))
                                                      (_%__kont386381386382%_
                                                       _%$%tl378737378773%_
                                                       _%$%hd378742378787%_)
                                                      (_%__kont386383386384%_))))
                                              (_%__kont386383386384%_))
                                          (_%__kont386383386384%_))
                                      (_%__kont386383386384%_))))
                              (_%__kont386383386384%_))))
                      (_%__kont386383386384%_))))
              (_%__kont386383386384%_))))))
  (define gxc#structural-value-matches?
    (lambda (_%expr378684%_ _%actual378685%_ _%target378686%_)
      (if (eq? (##structure-ref _%target378686%_ '1 gxc#!type::t '#f) 't)
          '#t
          (if (let ()
                (##fast-call
                 gxc#!invariant-argument=?
                 _%actual378685%_
                 _%target378686%_))
              '#t
              (if (##structure-instance-of? _%actual378685%_ 'gxc#!union::t)
                  (let ((__tmp387519
                         (lambda (_%$%g378690378692%_)
                           (gxc#structural-value-matches?
                            _%expr378684%_
                            _%$%g378690378692%_
                            _%target378686%_)))
                        (__tmp387518
                         (##unchecked-structure-ref
                          _%actual378685%_
                          '2
                          '#f
                          '#f)))
                    (##fast-call andmap__0 __tmp387519 __tmp387518))
                  (if (##structure-instance-of?
                       _%target378686%_
                       'gxc#!nullable::t)
                      (let ((_%$e378696%_
                             (if (##structure-instance-of?
                                  _%actual378685%_
                                  'gxc#!class::t)
                                 (eq? (##unchecked-structure-ref
                                       _%actual378685%_
                                       '1
                                       '#f
                                       '#f)
                                      'false)
                                 '#f)))
                        (if _%$e378696%_
                            _%$e378696%_
                            (gxc#structural-value-matches?
                             _%expr378684%_
                             _%actual378685%_
                             (##unchecked-structure-ref
                              _%target378686%_
                              '2
                              '#f
                              '#f))))
                      (if (##structure-instance-of?
                           _%target378686%_
                           'gxc#!application::t)
                          (let* ((_%family378700%_
                                  (##unchecked-structure-ref
                                   _%target378686%_
                                   '2
                                   '#f
                                   '#f))
                                 (_%$e378702%_
                                  (let ()
                                    (##fast-call
                                     gxc#!application-view
                                     _%actual378685%_
                                     _%family378700%_))))
                            (if _%$e378702%_
                                (let ((_%view378705%_ _%$e378702%_))
                                  (let ((__tmp387522
                                         (lambda (_%$%g378706378709%_
                                                  _%$%g378707378711%_)
                                           (gxc#structural-value-matches?
                                            _%expr378684%_
                                            _%$%g378706378709%_
                                            _%$%g378707378711%_)))
                                        (__tmp387521
                                         (##unchecked-structure-ref
                                          _%view378705%_
                                          '4
                                          '#f
                                          '#f))
                                        (__tmp387520
                                         (##unchecked-structure-ref
                                          _%target378686%_
                                          '4
                                          '#f
                                          '#f)))
                                    (##fast-call
                                     andmap__1
                                     __tmp387522
                                     __tmp387521
                                     __tmp387520)))
                                (let ((_%$e378714%_
                                       (let ()
                                         (##fast-call
                                          gxc#structural-rule
                                          _%family378700%_
                                          'spine-shape))))
                                  (if _%$e378714%_
                                      (let* ((_%shape378717%_ _%$e378714%_)
                                             (_%$e378719%_
                                              (if (##structure-instance-of?
                                                   _%actual378685%_
                                                   'gxc#!class::t)
                                                  (let ((__tmp387523
                                                         (let ((__tmp387524
                                                                (caddr _%shape378717%_)))
                                                           (##fast-call
                                                            gxc#optimizer-resolve-class
                                                            _%expr378684%_
                                                            __tmp387524))))
                                                    (##fast-call
                                                     gxc#!type-subtype?
                                                     _%actual378685%_
                                                     __tmp387523))
                                                  '#f)))
                                        (if _%$e378719%_
                                            _%$e378719%_
                                            (if (##structure-instance-of?
                                                 _%actual378685%_
                                                 'gxc#!application::t)
                                                (if (eq? (##unchecked-structure-ref
                                                          _%actual378685%_
                                                          '2
                                                          '#f
                                                          '#f)
                                                         (car _%shape378717%_))
                                                    (gxc#structural-value-matches?
                                                     _%expr378684%_
                                                     _%actual378685%_
                                                     (let ()
                                                       (##fast-call
                                                        gxc#nonempty-spine-type
                                                        _%expr378684%_
                                                        _%target378686%_)))
                                                    '#f)
                                                '#f)))
                                      '#f))))
                          '#f)))))))
  (define gxc#__bind-rhs
    (lambda (_%self377620%_ _%id377621%_ _%rhs377622%_ _%facts377623%_)
      (let ((_%self377632%_ _%self377620%_))
        (letrec ((_%bind-length377644%_
                  (lambda (_%family378679%_
                           _%container378680%_
                           _%result378681%_
                           _%facts378682%_)
                    (let ((__tmp387527
                           (cons 'extent
                                 (cons _%container378680%_
                                       (cons _%result378681%_ '()))))
                          (__tmp387525
                           (let ((__tmp387526
                                  (cons (##direct-structure-ref
                                         _%family378679%_
                                         '2
                                         gxc#indexed-family::t
                                         '#f)
                                        (cons _%container378680%_ '()))))
                             (##fast-call
                              gxc#observe
                              __tmp387526
                              _%rhs377622%_
                              _%facts378682%_))))
                      (##fast-call
                       gxc#observe
                       __tmp387527
                       _%rhs377622%_
                       __tmp387525)))))
          (if (let () (##fast-call gxc#mutable-binding? _%id377621%_))
              _%facts377623%_
              (let ((_%name377646%_
                     (let ()
                       (##fast-call gxc#identifier-symbol _%id377621%_))))
                (let _%loop377648%_ ((_%expr377650%_ _%rhs377622%_))
                  (let* ((_%__stx386417386418%_ _%expr377650%_)
                         (_%$%g377655377709%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx386417386418%_)))))
                    (let ((_%__kont386419386420%_
                           (lambda (_%$%g377657377969%_
                                    _%$%g377658377970%_
                                    _%$%g377659377971%_)
                             (let ((_%$%owner377993377995%_
                                    (let ()
                                      (##fast-call
                                       gxc#proof-reference
                                       _%$%g377659377971%_))))
                               (if _%$%owner377993377995%_
                                   (let ((_%owner377997%_
                                          _%$%owner377993377995%_))
                                     (set! _%facts377623%_
                                           (let ((__tmp387528
                                                  (cons 'template-input
                                                        (cons (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gxc#proof-alias
                         _%owner377997%_
                         _%facts377623%_))
                      (cons (let () (##fast-call gx#stx-e _%$%g377658377970%_))
                            (cons (let ()
                                    (##fast-call gx#stx-e _%$%g377657377969%_))
                                  (cons _%name377646%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (##fast-call
                                              gxc#observe
                                              __tmp387528
                                              _%rhs377622%_
                                              _%facts377623%_))))
                                   '#f))))
                          (_%__kont386421386422%_
                           (lambda (_%$%g377681377895%_)
                             (let ()
                               (declare (not safe))
                               (_%loop377648%_ _%$%g377681377895%_))))
                          (_%__kont386423386424%_
                           (lambda (_%$%g377691377753%_ _%$%g377692377754%_)
                             (let ((_%$%op377775377777%_
                                    (let ()
                                      (##fast-call
                                       gxc#proof-reference
                                       _%$%g377691377753%_))))
                               (if _%$%op377775377777%_
                                   (let* ((_%op377779%_ _%$%op377775377777%_)
                                          (_%source377781%_
                                           (let ()
                                             (##fast-call
                                              gxc#proof-alias
                                              _%op377779%_
                                              _%facts377623%_))))
                                     (for-each
                                      (lambda (_%p377783%_)
                                        (let* ((_%$%g377784377804%_
                                                (##direct-structure-ref
                                                 _%p377783%_
                                                 '1
                                                 gxc#inference-proof::t
                                                 '#f))
                                               (_%$%else377786377812%_
                                                (lambda () '#!void))
                                               (_%$%K377788377820%_
                                                (lambda (_%id377815%_
                                                         _%index377816%_
                                                         _%family377817%_
                                                         _%owner377818%_)
                                                  (if (eq? _%id377815%_
                                                           _%source377781%_)
                                                      (set! _%facts377623%_
                                                            (let ((__tmp387529
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons 'template-input
                                 (cons _%owner377818%_
                                       (cons _%family377817%_
                                             (cons _%index377816%_
                                                   (cons _%name377646%_
                                                         '())))))))
                      (##fast-call
                       gxc#observe
                       __tmp387529
                       _%rhs377622%_
                       _%facts377623%_)))
              '#!void))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (if (pair? _%$%g377784377804%_)
                                              (let ((_%$%hd377789377823%_
                                                     (##car _%$%g377784377804%_))
                                                    (_%$%tl377790377825%_
                                                     (##cdr _%$%g377784377804%_)))
                                                (if (##eq? _%$%hd377789377823%_
                                                           'template-input)
                                                    (if (pair? _%$%tl377790377825%_)
                                                        (let ((_%$%hd377791377828%_
                                                               (##car _%$%tl377790377825%_))
                                                              (_%$%tl377792377830%_
                                                               (##cdr _%$%tl377790377825%_)))
                                                          (let ((_%owner377833%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd377791377828%_))
                    (if (pair? _%$%tl377792377830%_)
                        (let ((_%$%hd377793377835%_
                               (##car _%$%tl377792377830%_))
                              (_%$%tl377794377837%_
                               (##cdr _%$%tl377792377830%_)))
                          (let ((_%family377840%_ _%$%hd377793377835%_))
                            (if (pair? _%$%tl377794377837%_)
                                (let ((_%$%hd377795377842%_
                                       (##car _%$%tl377794377837%_))
                                      (_%$%tl377796377844%_
                                       (##cdr _%$%tl377794377837%_)))
                                  (if (pair? _%$%hd377795377842%_)
                                      (let ((_%$%hd377799377847%_
                                             (##car _%$%hd377795377842%_))
                                            (_%$%tl377800377849%_
                                             (##cdr _%$%hd377795377842%_)))
                                        (if (##eq? _%$%hd377799377847%_
                                                   'result:)
                                            (if (pair? _%$%tl377800377849%_)
                                                (let ((_%$%hd377801377852%_
                                                       (##car _%$%tl377800377849%_))
                                                      (_%$%tl377802377854%_
                                                       (##cdr _%$%tl377800377849%_)))
                                                  (let ((_%index377857%_
                                                         _%$%hd377801377852%_))
                                                    (if (null? _%$%tl377802377854%_)
                                                        (if (pair? _%$%tl377796377844%_)
                                                            (let ((_%$%hd377797377859%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##car _%$%tl377796377844%_))
                          (_%$%tl377798377861%_ (##cdr _%$%tl377796377844%_)))
                      (let ((_%id377864%_ _%$%hd377797377859%_))
                        (if (null? _%$%tl377798377861%_)
                            (let ()
                              (declare (not safe))
                              (_%$%K377788377820%_
                               _%id377864%_
                               _%index377857%_
                               _%family377840%_
                               _%owner377833%_))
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
                                      _%facts377623%_))
                                   '#f))))
                          (_%__kont386425386426%_ (lambda () '#!void)))
                      (let* ((_%__match386532386533%_
                              (lambda (_%$%e377693377721%_
                                       _%$%hd377694377724%_
                                       _%$%tl377695377726%_
                                       _%$%e377696377729%_
                                       _%$%hd377697377732%_
                                       _%$%tl377698377734%_
                                       _%$%e377699377737%_
                                       _%$%hd377700377740%_
                                       _%$%tl377701377742%_
                                       _%$%e377702377745%_
                                       _%$%hd377703377748%_
                                       _%$%tl377704377750%_)
                                (let ((_%$%g377691377753%_
                                       _%$%hd377703377748%_)
                                      (_%$%g377692377754%_
                                       _%$%hd377694377724%_))
                                  (if (and (pair? _%facts377623%_)
                                           (memq (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%g377692377754%_))
                                                 '(%#call %#call-unchecked)))
                                      (_%__kont386423386424%_
                                       _%$%g377691377753%_
                                       _%$%g377692377754%_)
                                      (_%__kont386425386426%_)))))
                             (_%__match386514386515%_
                              (lambda (_%$%e377693377721%_
                                       _%$%hd377694377724%_
                                       _%$%tl377695377726%_
                                       _%$%e377696377729%_
                                       _%$%hd377697377732%_
                                       _%$%tl377698377734%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd377697377732%_))
                                    (let ((_%$%e377699377737%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd377697377732%_))))
                                      (let ((_%$%tl377701377742%_
                                             (##cdr _%$%e377699377737%_))
                                            (_%$%hd377700377740%_
                                             (##car _%$%e377699377737%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd377700377740%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#ref
                                                   _%$%hd377700377740%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl377701377742%_))
                                                    (let ((_%$%e377702377745%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl377701377742%_))))
                                                      (let ((_%$%tl377704377750%_
                                                             (##cdr _%$%e377702377745%_))
                                                            (_%$%hd377703377748%_
                                                             (##car _%$%e377702377745%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl377704377750%_))
                                                            (_%__match386532386533%_
                                                             _%$%e377693377721%_
                                                             _%$%hd377694377724%_
                                                             _%$%tl377695377726%_
                                                             _%$%e377696377729%_
                                                             _%$%hd377697377732%_
                                                             _%$%tl377698377734%_
                                                             _%$%e377699377737%_
                                                             _%$%hd377700377740%_
                                                             _%$%tl377701377742%_
                                                             _%$%e377702377745%_
                                                             _%$%hd377703377748%_
                                                             _%$%tl377704377750%_)
                                                            (_%__kont386425386426%_))))
                                                    (_%__kont386425386426%_))
                                                (_%__kont386425386426%_))
                                            (_%__kont386425386426%_))))
                                    (_%__kont386425386426%_))))
                             (_%__match386508386509%_
                              (lambda (_%$%e377693377721%_
                                       _%$%hd377694377724%_
                                       _%$%tl377695377726%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl377695377726%_))
                                    (let ((_%$%e377696377729%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl377695377726%_))))
                                      (let ((_%$%tl377698377734%_
                                             (##cdr _%$%e377696377729%_))
                                            (_%$%hd377697377732%_
                                             (##car _%$%e377696377729%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd377697377732%_))
                                            (let ((_%$%e377699377737%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd377697377732%_))))
                                              (let ((_%$%tl377701377742%_
                                                     (##cdr _%$%e377699377737%_))
                                                    (_%$%hd377700377740%_
                                                     (##car _%$%e377699377737%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd377700377740%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '%#ref
                                                           _%$%hd377700377740%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl377701377742%_))
                                                            (let ((_%$%e377702377745%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl377701377742%_))))
                      (let ((_%$%tl377704377750%_ (##cdr _%$%e377702377745%_))
                            (_%$%hd377703377748%_ (##car _%$%e377702377745%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl377704377750%_))
                            (_%__match386532386533%_
                             _%$%e377693377721%_
                             _%$%hd377694377724%_
                             _%$%tl377695377726%_
                             _%$%e377696377729%_
                             _%$%hd377697377732%_
                             _%$%tl377698377734%_
                             _%$%e377699377737%_
                             _%$%hd377700377740%_
                             _%$%tl377701377742%_
                             _%$%e377702377745%_
                             _%$%hd377703377748%_
                             _%$%tl377704377750%_)
                            (_%__kont386425386426%_))))
                    (_%__kont386425386426%_))
                (_%__kont386425386426%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont386425386426%_))))
                                            (_%__kont386425386426%_))))
                                    (_%__kont386425386426%_))))
                             (_%__match386494386495%_
                              (lambda (_%$%e377682377871%_
                                       _%$%hd377683377874%_
                                       _%$%tl377684377876%_
                                       _%$%e377685377879%_
                                       _%$%hd377686377882%_
                                       _%$%tl377687377884%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl377687377884%_))
                                    (let ((_%$%e377688377887%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl377687377884%_))))
                                      (let ((_%$%tl377690377892%_
                                             (##cdr _%$%e377688377887%_))
                                            (_%$%hd377689377890%_
                                             (##car _%$%e377688377887%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl377690377892%_))
                                            (_%__kont386421386422%_
                                             _%$%hd377689377890%_)
                                            (_%__match386514386515%_
                                             _%$%e377682377871%_
                                             _%$%hd377683377874%_
                                             _%$%tl377684377876%_
                                             _%$%e377685377879%_
                                             _%$%hd377686377882%_
                                             _%$%tl377687377884%_))))
                                    (_%__match386514386515%_
                                     _%$%e377682377871%_
                                     _%$%hd377683377874%_
                                     _%$%tl377684377876%_
                                     _%$%e377685377879%_
                                     _%$%hd377686377882%_
                                     _%$%tl377687377884%_)))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx386417386418%_))
                            (let ((_%$%e377660377913%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx386417386418%_))))
                              (let ((_%$%tl377662377918%_
                                     (##cdr _%$%e377660377913%_))
                                    (_%$%hd377661377916%_
                                     (##car _%$%e377660377913%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd377661377916%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#begin-annotation
                                           _%$%hd377661377916%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl377662377918%_))
                                            (let ((_%$%e377663377921%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl377662377918%_))))
                                              (let ((_%$%tl377665377926%_
                                                     (##cdr _%$%e377663377921%_))
                                                    (_%$%hd377664377924%_
                                                     (##car _%$%e377663377921%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd377664377924%_))
                                                    (let ((_%$%e377666377929%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd377664377924%_))))
                                                      (let ((_%$%tl377668377934%_
                                                             (##cdr _%$%e377666377929%_))
                                                            (_%$%hd377667377932%_
                                                             (##car _%$%e377666377929%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd377667377932%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#stx-eq?
                           '@template-result
                           _%$%hd377667377932%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl377668377934%_))
                            (let ((_%$%e377669377937%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl377668377934%_))))
                              (let ((_%$%tl377671377942%_
                                     (##cdr _%$%e377669377937%_))
                                    (_%$%hd377670377940%_
                                     (##car _%$%e377669377937%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl377671377942%_))
                                    (let ((_%$%e377672377945%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl377671377942%_))))
                                      (let ((_%$%tl377674377950%_
                                             (##cdr _%$%e377672377945%_))
                                            (_%$%hd377673377948%_
                                             (##car _%$%e377672377945%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl377674377950%_))
                                            (let ((_%$%e377675377953%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl377674377950%_))))
                                              (let ((_%$%tl377677377958%_
                                                     (##cdr _%$%e377675377953%_))
                                                    (_%$%hd377676377956%_
                                                     (##car _%$%e377675377953%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl377665377926%_))
                                                    (let ((_%$%e377678377961%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl377665377926%_))))
                                                      (let ((_%$%tl377680377966%_
                                                             (##cdr _%$%e377678377961%_))
                                                            (_%$%hd377679377964%_
                                                             (##car _%$%e377678377961%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl377680377966%_))
                                                            (_%__kont386419386420%_
                                                             _%$%hd377676377956%_
                                                             _%$%hd377673377948%_
                                                             _%$%hd377670377940%_)
                                                            (_%__kont386425386426%_))))
                                                    (_%__kont386425386426%_))))
                                            (_%__match386494386495%_
                                             _%$%e377660377913%_
                                             _%$%hd377661377916%_
                                             _%$%tl377662377918%_
                                             _%$%e377663377921%_
                                             _%$%hd377664377924%_
                                             _%$%tl377665377926%_))))
                                    (_%__match386494386495%_
                                     _%$%e377660377913%_
                                     _%$%hd377661377916%_
                                     _%$%tl377662377918%_
                                     _%$%e377663377921%_
                                     _%$%hd377664377924%_
                                     _%$%tl377665377926%_))))
                            (_%__match386494386495%_
                             _%$%e377660377913%_
                             _%$%hd377661377916%_
                             _%$%tl377662377918%_
                             _%$%e377663377921%_
                             _%$%hd377664377924%_
                             _%$%tl377665377926%_))
                        (_%__match386494386495%_
                         _%$%e377660377913%_
                         _%$%hd377661377916%_
                         _%$%tl377662377918%_
                         _%$%e377663377921%_
                         _%$%hd377664377924%_
                         _%$%tl377665377926%_))
                    (_%__match386494386495%_
                     _%$%e377660377913%_
                     _%$%hd377661377916%_
                     _%$%tl377662377918%_
                     _%$%e377663377921%_
                     _%$%hd377664377924%_
                     _%$%tl377665377926%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match386494386495%_
                                                     _%$%e377660377913%_
                                                     _%$%hd377661377916%_
                                                     _%$%tl377662377918%_
                                                     _%$%e377663377921%_
                                                     _%$%hd377664377924%_
                                                     _%$%tl377665377926%_))))
                                            (_%__kont386425386426%_))
                                        (_%__match386508386509%_
                                         _%$%e377660377913%_
                                         _%$%hd377661377916%_
                                         _%$%tl377662377918%_))
                                    (_%__match386508386509%_
                                     _%$%e377660377913%_
                                     _%$%hd377661377916%_
                                     _%$%tl377662377918%_))))
                            (_%__kont386425386426%_))))))
                (let ((_%$%shape378001378003%_
                       (gxc#apply-template-shape__%
                        '#f
                        _%facts377623%_
                        _%rhs377622%_)))
                  (if _%$%shape378001378003%_
                      (let ((_%shape378005%_ _%$%shape378001378003%_))
                        (set! _%facts377623%_
                              (let ((__tmp387530
                                     (cons 'template-shape
                                           (cons _%name377646%_
                                                 _%shape378005%_))))
                                (##fast-call
                                 gxc#observe
                                 __tmp387530
                                 _%rhs377622%_
                                 _%facts377623%_))))
                      '#f))
                (let* ((_%__stx386535386536%_ _%rhs377622%_)
                       (_%$%g378008378021%_
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx386535386536%_)))))
                  (let ((_%__kont386537386538%_
                         (lambda (_%$%g378010378049%_)
                           (let ((_%n378061%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%g378010378049%_))))
                             (set! _%facts377623%_
                                   (let ((__tmp387537
                                          (cons 'integer-literal
                                                (cons _%name377646%_
                                                      (cons _%n378061%_ '()))))
                                         (__tmp387531
                                          (let ((__tmp387536
                                                 (cons 'exact-integer
                                                       (cons _%name377646%_
                                                             '())))
                                                (__tmp387532
                                                 (let ((__tmp387535
                                                        (cons 'at-most
                                                              (cons _%name377646%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%n378061%_ '()))))
               (__tmp387533
                (let ((__tmp387534
                       (cons 'at-most
                             (cons _%n378061%_ (cons _%name377646%_ '())))))
                  (##fast-call
                   gxc#observe
                   __tmp387534
                   _%rhs377622%_
                   _%facts377623%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    gxc#observe
                                                    __tmp387535
                                                    _%rhs377622%_
                                                    __tmp387533))))
                                            (##fast-call
                                             gxc#observe
                                             __tmp387536
                                             _%rhs377622%_
                                             __tmp387532))))
                                     (##fast-call
                                      gxc#observe
                                      __tmp387537
                                      _%rhs377622%_
                                      __tmp387531))))))
                        (_%__kont386539386540%_ (lambda () '#!void)))
                    (let ((_%__match386558386559%_
                           (lambda (_%$%e378011378033%_
                                    _%$%hd378012378036%_
                                    _%$%tl378013378038%_
                                    _%$%e378014378041%_
                                    _%$%hd378015378044%_
                                    _%$%tl378016378046%_)
                             (let ((_%$%g378010378049%_ _%$%hd378015378044%_))
                               (if (exact-integer?
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%g378010378049%_)))
                                   (_%__kont386537386538%_ _%$%g378010378049%_)
                                   (_%__kont386539386540%_))))))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%__stx386535386536%_))
                          (let ((_%$%e378011378033%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%__stx386535386536%_))))
                            (let ((_%$%tl378013378038%_
                                   (##cdr _%$%e378011378033%_))
                                  (_%$%hd378012378036%_
                                   (##car _%$%e378011378033%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd378012378036%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#quote
                                         _%$%hd378012378036%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl378013378038%_))
                                          (let ((_%$%e378014378041%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl378013378038%_))))
                                            (let ((_%$%tl378016378046%_
                                                   (##cdr _%$%e378014378041%_))
                                                  (_%$%hd378015378044%_
                                                   (##car _%$%e378014378041%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl378016378046%_))
                                                  (_%__match386558386559%_
                                                   _%$%e378011378033%_
                                                   _%$%hd378012378036%_
                                                   _%$%tl378013378038%_
                                                   _%$%e378014378041%_
                                                   _%$%hd378015378044%_
                                                   _%$%tl378016378046%_)
                                                  (_%__kont386539386540%_))))
                                          (_%__kont386539386540%_))
                                      (_%__kont386539386540%_))
                                  (_%__kont386539386540%_))))
                          (_%__kont386539386540%_)))))
                (for-each
                 (lambda (_%pred378066%_)
                   (set! _%facts377623%_
                         (let ((__tmp387538
                                (cons 'true
                                      (cons _%pred378066%_
                                            (cons _%name377646%_ '())))))
                           (##fast-call
                            gxc#observe
                            __tmp387538
                            _%rhs377622%_
                            _%facts377623%_))))
                 (let ((_%$e378068%_
                        (let ((__tmp387539
                               (let ()
                                 (##fast-call
                                  unchecked-slot-ref
                                  _%self377632%_
                                  'nominal-predicates))))
                          (declare (not safe))
                          (__tmp387539 _%rhs377622%_))))
                   (if _%$e378068%_ _%$e378068%_ '())))
                (let ((_%$%pred378070378086%_
                       (let* ((_%stx378072%_ _%rhs377622%_)
                              (_%results378075%_
                               (##unchecked-structure-ref
                                (let ()
                                  (##fast-call
                                   unchecked-slot-ref
                                   _%self377632%_
                                   'indexed))
                                '4
                                '#f
                                '#f))
                              (_%results378079%_ _%results378075%_))
                         (##fast-call
                          gxc#__apply-result-predicate__%
                          '#f
                          _%results378079%_
                          _%stx378072%_))))
                  (if _%$%pred378070378086%_
                      (let ((_%pred378088%_ _%$%pred378070378086%_))
                        (set! _%facts377623%_
                              (let* ((_%self378090%_ _%self377632%_)
                                     (_%pred378093%_ _%pred378088%_)
                                     (_%name378096%_ _%name377646%_)
                                     (_%source378099%_ _%rhs377622%_)
                                     (_%facts378102%_ _%facts377623%_)
                                     (_%self378106%_ _%self378090%_))
                                (gxc#__observe-predicate
                                 _%self378106%_
                                 _%pred378093%_
                                 _%name378096%_
                                 _%source378099%_
                                 _%facts378102%_))))
                      '#f))
                (set! _%facts377623%_
                      (let* ((_%self378118%_ _%self377632%_)
                             (_%name378121%_ _%name377646%_)
                             (_%rhs378124%_ _%rhs377622%_)
                             (_%facts378127%_ _%facts377623%_)
                             (_%self378131%_ _%self378118%_))
                        (gxc#__observe-call-result
                         _%self378131%_
                         _%name378121%_
                         _%rhs378124%_
                         _%facts378127%_)))
                (if (pair? _%facts377623%_)
                    (let ((_%$%source378139378141%_
                           (let ()
                             (##fast-call
                              gxc#proof-result-reference
                              _%rhs377622%_))))
                      (if _%$%source378139378141%_
                          (let ((_%source378143%_ _%$%source378139378141%_))
                            (set! _%facts377623%_
                                  (let ((__tmp387540
                                         (cons 'alias
                                               (cons _%name377646%_
                                                     (cons (let ()
                                                             (##fast-call
                                                              gxc#proof-alias
                                                              _%source378143%_
                                                              _%facts377623%_))
                                                           '())))))
                                    (##fast-call
                                     gxc#observe
                                     __tmp387540
                                     _%rhs377622%_
                                     _%facts377623%_))))
                          '#f))
                    '#!void)
                (let* ((_%__stx386561386562%_ _%rhs377622%_)
                       (_%$%g378146378167%_
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx386561386562%_)))))
                  (let ((_%__kont386563386564%_
                         (lambda ()
                           (let ((_%$%binding378220378222%_
                                  (let ()
                                    (##fast-call
                                     gxc#compile-resolve-identifier
                                     _%id377621%_))))
                             (if _%$%binding378220378222%_
                                 (let* ((_%binding378240%_
                                         _%$%binding378220378222%_)
                                        (_%$%props378242378244%_
                                         (##unchecked-structure-ref
                                          _%binding378240%_
                                          '4
                                          '#f
                                          '#f)))
                                   (if _%$%props378242378244%_
                                       (let* ((_%props378246%_
                                               _%$%props378242378244%_)
                                              (_%$%meta378247378249%_
                                               (let ()
                                                 (##fast-call
                                                  pgetq__0
                                                  'erased-type:
                                                  _%props378246%_))))
                                         (if _%$%meta378247378249%_
                                             (let* ((_%meta378251%_
                                                     _%$%meta378247378249%_)
                                                    (_%$%_378252378254%_
                                                     (not (let ()
                                                            (##fast-call
                                                             pgetq__0
                                                             'volatile:
                                                             _%props378246%_)))))
                                               (if _%$%_378252378254%_
                                                   (let* ((_%_378256%_
                                                           _%$%_378252378254%_)
                                                          (_%$%shape378257378259%_
                                                           (let ()
                                                             (##fast-call
                                                              gxc#optimizer-admit-type
                                                              _%id377621%_
                                                              _%meta378251%_))))
                                                     (if _%$%shape378257378259%_
                                                         (let ((_%shape378261%_
                                                                _%$%shape378257378259%_))
                                                           (set! _%facts377623%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ((__tmp387541
                                (cons 'product-shape
                                      (cons (let ()
                                              (##fast-call
                                               gxc#proof-alias
                                               _%name377646%_
                                               _%facts377623%_))
                                            (cons _%shape378261%_
                                                  (cons 'erased: '()))))))
                           (##fast-call
                            gxc#observe
                            __tmp387541
                            _%rhs377622%_
                            _%facts377623%_))))
                 '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#f))
                                             '#f))
                                       '#f))
                                 '#f))))
                        (_%__kont386565386566%_ (lambda () '#!void)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%__stx386561386562%_))
                        (let ((_%$%e378148378179%_
                               (let ()
                                 (##fast-call
                                  gx#stx-e
                                  _%__stx386561386562%_))))
                          (let ((_%$%tl378150378184%_
                                 (##cdr _%$%e378148378179%_))
                                (_%$%hd378149378182%_
                                 (##car _%$%e378148378179%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#identifier?
                                   _%$%hd378149378182%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#begin-annotation
                                       _%$%hd378149378182%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl378150378184%_))
                                        (let ((_%$%e378151378187%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl378150378184%_))))
                                          (let ((_%$%tl378153378192%_
                                                 (##cdr _%$%e378151378187%_))
                                                (_%$%hd378152378190%_
                                                 (##car _%$%e378151378187%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd378152378190%_))
                                                (let ((_%$%e378154378195%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd378152378190%_))))
                                                  (let ((_%$%tl378156378200%_
                                                         (##cdr _%$%e378154378195%_))
                                                        (_%$%hd378155378198%_
                                                         (##car _%$%e378154378195%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd378155378198%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '@type
                                                               _%$%hd378155378198%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl378156378200%_))
                        (let ((_%$%e378157378203%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl378156378200%_))))
                          (let ((_%$%tl378159378208%_
                                 (##cdr _%$%e378157378203%_))
                                (_%$%hd378158378206%_
                                 (##car _%$%e378157378203%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl378159378208%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl378153378192%_))
                                    (let ((_%$%e378160378211%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl378153378192%_))))
                                      (let ((_%$%tl378162378216%_
                                             (##cdr _%$%e378160378211%_))
                                            (_%$%hd378161378214%_
                                             (##car _%$%e378160378211%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl378162378216%_))
                                            (_%__kont386563386564%_)
                                            (_%__kont386565386566%_))))
                                    (_%__kont386565386566%_))
                                (_%__kont386565386566%_))))
                        (_%__kont386565386566%_))
                    (_%__kont386565386566%_))
                (_%__kont386565386566%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont386565386566%_))))
                                        (_%__kont386565386566%_))
                                    (_%__kont386565386566%_))
                                (_%__kont386565386566%_))))
                        (_%__kont386565386566%_))))
                (let ((_%$%type378266378268%_
                       (let ()
                         (##fast-call
                          gxc#optimizer-lookup-type
                          _%name377646%_))))
                  (if _%$%type378266378268%_
                      (let* ((_%type378270%_ _%$%type378266378268%_)
                             (_%$%_378271378311%_
                              (let ((_%$e378273%_
                                     (let ()
                                       (##fast-call
                                        gxc#structural-type?
                                        _%type378270%_))))
                                (if _%$e378273%_
                                    _%$e378273%_
                                    (let* ((_%__stx386611386612%_
                                            _%rhs377622%_)
                                           (_%$%g378277378286%_
                                            (lambda ()
                                              (let ()
                                                (declare (not safe))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%__stx386611386612%_)))))
                                      (let ((_%__kont386613386614%_
                                             (lambda () '#t))
                                            (_%__kont386615386616%_
                                             (lambda () '#f)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%__stx386611386612%_))
                                            (let ((_%$%e378279378298%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%__stx386611386612%_))))
                                              (let ((_%$%tl378281378303%_
                                                     (##cdr _%$%e378279378298%_))
                                                    (_%$%hd378280378301%_
                                                     (##car _%$%e378279378298%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd378280378301%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '%#if
                                                           _%$%hd378280378301%_))
                                                        (_%__kont386613386614%_)
                                                        (_%__kont386615386616%_))
                                                    (_%__kont386615386616%_))))
                                            (_%__kont386615386616%_))))))))
                        (if _%$%_378271378311%_
                            (let* ((_%_378313%_ _%$%_378271378311%_)
                                   (_%$%binding378314378316%_
                                    (let ()
                                      (##fast-call
                                       gxc#compile-resolve-identifier
                                       _%id377621%_))))
                              (if _%$%binding378314378316%_
                                  (let* ((_%binding378323%_
                                          _%$%binding378314378316%_)
                                         (_%$%props378325378330%_
                                          (let ((_%$e378327%_
                                                 (##unchecked-structure-ref
                                                  _%binding378323%_
                                                  '4
                                                  '#f
                                                  '#f)))
                                            (if _%$e378327%_
                                                _%$e378327%_
                                                '()))))
                                    (if _%$%props378325378330%_
                                        (let* ((_%props378332%_
                                                _%$%props378325378330%_)
                                               (_%$%_378333378335%_
                                                (not (let ()
                                                       (##fast-call
                                                        pgetq__0
                                                        'volatile:
                                                        _%props378332%_)))))
                                          (if _%$%_378333378335%_
                                              (let* ((_%_378337%_
                                                      _%$%_378333378335%_)
                                                     (_%$%shape378338378406%_
                                                      (if (let ()
                                                            (##fast-call
                                                             pgetq__0
                                                             'formal:
                                                             _%props378332%_))
                                                          _%type378270%_
                                                          (let* ((_%__stx386629386630%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%rhs377622%_)
                         (_%$%g378341378355%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx386629386630%_)))))
                    (let ((_%__kont386631386632%_
                           (lambda (_%$%g378343378392%_) '#f))
                          (_%__kont386633386634%_
                           (lambda (_%$%g378350378360%_)
                             (gxc#path-operand-type
                              _%self377632%_
                              _%rhs377622%_
                              _%facts377623%_))))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%__stx386629386630%_))
                          (let ((_%$%e378344378376%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%__stx386629386630%_))))
                            (let ((_%$%tl378346378381%_
                                   (##cdr _%$%e378344378376%_))
                                  (_%$%hd378345378379%_
                                   (##car _%$%e378344378376%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd378345378379%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#ref
                                         _%$%hd378345378379%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl378346378381%_))
                                          (let ((_%$%e378347378384%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl378346378381%_))))
                                            (let ((_%$%tl378349378389%_
                                                   (##cdr _%$%e378347378384%_))
                                                  (_%$%hd378348378387%_
                                                   (##car _%$%e378347378384%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl378349378389%_))
                                                  (_%__kont386631386632%_
                                                   _%$%hd378348378387%_)
                                                  (_%__kont386633386634%_
                                                   _%__stx386629386630%_))))
                                          (_%__kont386633386634%_
                                           _%__stx386629386630%_))
                                      (_%__kont386633386634%_
                                       _%__stx386629386630%_))
                                  (_%__kont386633386634%_
                                   _%__stx386629386630%_))))
                          (_%__kont386633386634%_ _%__stx386629386630%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if _%$%shape378338378406%_
                                                    (let* ((_%shape378408%_
                                                            _%$%shape378338378406%_)
                                                           (_%$%_378409378411%_
                                                            (let ()
                                                              (##fast-call
                                                               gxc#structural-type?
                                                               _%shape378408%_))))
                                                      (if _%$%_378409378411%_
                                                          (let ((_%_378413%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%_378409378411%_))
                    (set! _%facts377623%_
                          (let ((__tmp387542
                                 (cons 'product-shape
                                       (cons (let ()
                                               (##fast-call
                                                gxc#proof-alias
                                                _%name377646%_
                                                _%facts377623%_))
                                             (cons _%shape378408%_ '())))))
                            (##fast-call
                             gxc#observe
                             __tmp387542
                             _%rhs377622%_
                             _%facts377623%_))))
                  '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#f))
                                              '#f))
                                        '#f))
                                  '#f))
                            '#f))
                      '#f))
                (set! _%facts377623%_
                      (gxc#bind-projection
                       _%id377621%_
                       _%rhs377622%_
                       _%facts377623%_))
                (let* ((_%$%g378415378433%_
                        (let ()
                          (##fast-call
                           gxc#proof-call__%
                           _%rhs377622%_
                           _%facts377623%_)))
                       (_%$%else378418378534%_
                        (lambda ()
                          (let* ((_%__stx386655386656%_ _%rhs377622%_)
                                 (_%$%g378442378455%_
                                  (lambda ()
                                    (let ()
                                      (declare (not safe))
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; invalid match target"
                                       _%__stx386655386656%_)))))
                            (let ((_%__kont386657386658%_
                                   (lambda (_%$%g378444378483%_)
                                     (let ((_%$e378528%_
                                            (let ((__tmp387544
                                                   (lambda (_%family378498%_)
                                                     (let ((_%$%folder378499378501%_
                                                            (##direct-structure-ref
                                                             _%family378498%_
                                                             '5
                                                             gxc#indexed-family::t
                                                             '#f)))
                                                       (if _%$%folder378499378501%_
                                                           (let* ((_%folder378506%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%folder378499378501%_)
                          (_%value378509%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g378444378483%_))))
                     (if ((car _%folder378506%_) _%value378509%_)
                         (let ((__tmp387545
                                ((cadr _%folder378506%_) _%value378509%_)))
                           (declare (not safe))
                           (_%bind-length377644%_
                            _%family378498%_
                            _%name377646%_
                            __tmp387545
                            _%facts377623%_))
                         '#f))
                   '#f))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (__tmp387543
                                                   (let ((_%h378516%_
                                                          (##unchecked-structure-ref
                                                           (let ()
                                                             (##fast-call
                                                              unchecked-slot-ref
                                                              _%self377632%_
                                                              'indexed))
                                                           '2
                                                           '#f
                                                           '#f)))
                                                     (##fast-call
                                                      __hash-values
                                                      _%h378516%_))))
                                              (##fast-call
                                               ormap__0
                                               __tmp387544
                                               __tmp387543))))
                                       (if _%$e378528%_
                                           _%$e378528%_
                                           _%facts377623%_))))
                                  (_%__kont386659386660%_
                                   (lambda () _%facts377623%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%__stx386655386656%_))
                                  (let ((_%$%e378445378467%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%__stx386655386656%_))))
                                    (let ((_%$%tl378447378472%_
                                           (##cdr _%$%e378445378467%_))
                                          (_%$%hd378446378470%_
                                           (##car _%$%e378445378467%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#identifier?
                                             _%$%hd378446378470%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#quote
                                                 _%$%hd378446378470%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl378447378472%_))
                                                  (let ((_%$%e378448378475%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl378447378472%_))))
                                                    (let ((_%$%tl378450378480%_
                                                           (##cdr _%$%e378448378475%_))
                                                          (_%$%hd378449378478%_
                                                           (##car _%$%e378448378475%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl378450378480%_))
                                                          (_%__kont386657386658%_
                                                           _%$%hd378449378478%_)
                                                          (_%__kont386659386660%_))))
                                                  (_%__kont386659386660%_))
                                              (_%__kont386659386660%_))
                                          (_%__kont386659386660%_))))
                                  (_%__kont386659386660%_)))))))
                  (let ((_%$%K378425378663%_
                         (lambda (_%get378603%_)
                           (let ((_%$e378660%_
                                  (let ((_%$%op378604378639%_
                                         (let* ((_%h378613%_
                                                 (##unchecked-structure-ref
                                                  (let ()
                                                    (##fast-call
                                                     unchecked-slot-ref
                                                     _%self377632%_
                                                     'indexed))
                                                  '1
                                                  '#f
                                                  '#f))
                                                (_%key378616%_ _%get378603%_)
                                                (_%key378637%_
                                                 (let ((_%owner378629%_
                                                        _%h378613%_)
                                                       (_%candidate378631%_
                                                        _%key378616%_))
                                                   _%candidate378631%_)))
                                           (##fast-call
                                            __hash-get
                                            _%h378613%_
                                            _%key378637%_))))
                                    (if _%$%op378604378639%_
                                        (let* ((_%op378642%_
                                                _%$%op378604378639%_)
                                               (_%$%_378644378646%_
                                                (not (##direct-structure-ref
                                                      _%op378642%_
                                                      '3
                                                      gxc#indexed-operation::t
                                                      '#f))))
                                          (if _%$%_378644378646%_
                                              (let* ((_%_378648%_
                                                      _%$%_378644378646%_)
                                                     (_%$%element378649378651%_
                                                      (##unchecked-structure-ref
                                                       (##direct-structure-ref
                                                        _%op378642%_
                                                        '2
                                                        gxc#indexed-operation::t
                                                        '#f)
                                                       '4
                                                       '#f
                                                       '#f)))
                                                (if _%$%element378649378651%_
                                                    (let* ((_%element378656%_
                                                            _%$%element378649378651%_)
                                                           (__tmp387546
                                                            (cons _%element378656%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%name377646%_ '()))))
              (##fast-call
               gxc#observe
               __tmp387546
               _%rhs377622%_
               _%facts377623%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#f))
                                              '#f))
                                        '#f))))
                             (if _%$e378660%_ _%$e378660%_ _%facts377623%_))))
                        (_%$%K378420378583%_
                         (lambda (_%container378538%_ _%op378539%_)
                           (let ((_%$e378575%_
                                  (let* ((_%h378549%_
                                          (##unchecked-structure-ref
                                           (let ()
                                             (##fast-call
                                              unchecked-slot-ref
                                              _%self377632%_
                                              'indexed))
                                           '2
                                           '#f
                                           '#f))
                                         (_%key378552%_ _%op378539%_)
                                         (_%key378573%_
                                          (let ((_%owner378565%_ _%h378549%_)
                                                (_%candidate378567%_
                                                 _%key378552%_))
                                            _%candidate378567%_)))
                                    (##fast-call
                                     __hash-get
                                     _%h378549%_
                                     _%key378573%_))))
                             (if _%$e378575%_
                                 (let* ((_%family378579%_ _%$e378575%_)
                                        (__tmp387547
                                         (let ((__tmp387548
                                                (cons 'fixnum
                                                      (cons _%name377646%_
                                                            '()))))
                                           (##fast-call
                                            gxc#observe
                                            __tmp387548
                                            _%rhs377622%_
                                            _%facts377623%_))))
                                   (declare (not safe))
                                   (_%bind-length377644%_
                                    _%family378579%_
                                    _%container378538%_
                                    _%name377646%_
                                    __tmp387547))
                                 _%facts377623%_)))))
                    (if (pair? _%$%g378415378433%_)
                        (let ((_%$%tl378427378668%_
                               (##cdr _%$%g378415378433%_))
                              (_%$%hd378426378666%_
                               (##car _%$%g378415378433%_)))
                          (if (pair? _%$%tl378427378668%_)
                              (let ((_%$%tl378429378673%_
                                     (##cdr _%$%tl378427378668%_)))
                                (if (pair? _%$%tl378429378673%_)
                                    (let ((_%$%tl378431378676%_
                                           (##cdr _%$%tl378429378673%_)))
                                      (if (null? _%$%tl378431378676%_)
                                          (let ((_%get378671%_
                                                 _%$%hd378426378666%_))
                                            (declare (not safe))
                                            (_%$%K378425378663%_
                                             _%get378671%_))
                                          (let ((_%$%hd378423378593%_
                                                 (##car _%$%tl378427378668%_)))
                                            (declare (not safe))
                                            (_%$%else378418378534%_))))
                                    (let ((_%$%hd378423378593%_
                                           (##car _%$%tl378427378668%_)))
                                      (if (null? _%$%tl378429378673%_)
                                          (let ((_%op378591%_
                                                 _%$%hd378426378666%_)
                                                (_%container378598%_
                                                 _%$%hd378423378593%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%K378420378583%_
                                               _%container378598%_
                                               _%op378591%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%else378418378534%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%else378418378534%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%else378418378534%_)))))))))))
  (define gxc#bind-rhs
    (lambda (_%self377596%_ _%id377597%_ _%rhs377598%_ _%facts377599%_)
      (let ((_%self377608%_ _%self377596%_))
        (gxc#__bind-rhs
         _%self377608%_
         _%id377597%_
         _%rhs377598%_
         _%facts377599%_))))
  (define gxc#__residual-indexed-call
    (lambda (_%expr377552%_
             _%raw377553%_
             _%family377554%_
             _%v377555%_
             _%i377556%_
             _%v-expr377557%_
             _%i-expr377558%_
             _%remaining377559%_)
      (let ((_%family377568%_ _%family377554%_))
        (letrec* ((_%guards377580%_ '())
                  (_%guard!377583%_
                   (lambda (_%goal377593%_ _%test377594%_)
                     (if (member _%goal377593%_ _%remaining377559%_)
                         (begin
                           (set! _%remaining377559%_
                                 (let ()
                                   (##fast-call
                                    remove1
                                    _%goal377593%_
                                    _%remaining377559%_)))
                           (set! _%guards377580%_
                                 (cons _%test377594%_ _%guards377580%_)))
                         '#!void))))
          (if (##unchecked-structure-ref _%family377568%_ '3 '#f '#f)
              (let ((__tmp387550
                     (cons (##unchecked-structure-ref
                            _%family377568%_
                            '2
                            '#f
                            '#f)
                           (cons _%v377555%_ '())))
                    (__tmp387549
                     (cons '%#call
                           (cons (cons '%#ref
                                       (cons (##unchecked-structure-ref
                                              _%family377568%_
                                              '3
                                              '#f
                                              '#f)
                                             '()))
                                 (cons _%v-expr377557%_ '())))))
                (declare (not safe))
                (_%guard!377583%_ __tmp387550 __tmp387549))
              '#!void)
          (let ((__tmp387552 (cons 'mutable (cons _%v377555%_ '())))
                (__tmp387551
                 (cons '%#call
                       (cons (cons '%#ref (cons '##mutable? '()))
                             (cons _%v-expr377557%_ '())))))
            (declare (not safe))
            (_%guard!377583%_ __tmp387552 __tmp387551))
          (let ((__tmp387554 (cons 'fixnum (cons _%i377556%_ '())))
                (__tmp387553
                 (cons '%#call
                       (cons (cons '%#ref (cons 'fixnum? '()))
                             (cons _%i-expr377558%_ '())))))
            (declare (not safe))
            (_%guard!377583%_ __tmp387554 __tmp387553))
          (let ((__tmp387556 (cons 'nonnegative (cons _%i377556%_ '())))
                (__tmp387555
                 (cons '%#call
                       (cons (cons '%#ref (cons '##fx<= '()))
                             (cons (cons '%#quote (cons '0 '()))
                                   (cons _%i-expr377558%_ '()))))))
            (declare (not safe))
            (_%guard!377583%_ __tmp387556 __tmp387555))
          (let ((__tmp387558
                 (cons 'before-end (cons _%v377555%_ (cons _%i377556%_ '()))))
                (__tmp387557
                 (cons '%#call
                       (cons (cons '%#ref (cons '##fx< '()))
                             (cons _%i-expr377558%_
                                   (cons (cons '%#call
                                               (cons (cons '%#ref
                                                           (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%family377568%_
                          '1
                          '#f
                          '#f)
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%v-expr377557%_
                                                           '())))
                                         '()))))))
            (declare (not safe))
            (_%guard!377583%_ __tmp387558 __tmp387557))
          (if (or (pair? _%remaining377559%_) (null? _%guards377580%_))
              _%expr377552%_
              (let* ((_%test377591%_
                      (let ((__tmp387561
                             (lambda (_%guard377588%_ _%success377589%_)
                               (cons '%#if
                                     (cons _%guard377588%_
                                           (cons _%success377589%_
                                                 (cons (cons '%#quote
                                                             (cons '#f '()))
                                                       '()))))))
                            (__tmp387560 (car _%guards377580%_))
                            (__tmp387559 (cdr _%guards377580%_)))
                        (##fast-call
                         foldl__0
                         __tmp387561
                         __tmp387560
                         __tmp387559)))
                     (__tmp387562
                      (cons '%#if
                            (cons _%test377591%_
                                  (cons _%raw377553%_
                                        (cons _%expr377552%_ '()))))))
                (##fast-call
                 gxc#xform-wrap-source
                 __tmp387562
                 _%expr377552%_)))))))
  (define gxc#residual-indexed-call
    (lambda (_%expr377524%_
             _%raw377525%_
             _%family377526%_
             _%v377527%_
             _%i377528%_
             _%v-expr377529%_
             _%i-expr377530%_
             _%remaining377531%_)
      (let ((_%family377540%_ _%family377526%_))
        (gxc#__residual-indexed-call
         _%expr377524%_
         _%raw377525%_
         _%family377540%_
         _%v377527%_
         _%i377528%_
         _%v-expr377529%_
         _%i-expr377530%_
         _%remaining377531%_))))
  (define gxc#__lower-indexed-call
    (lambda (_%expr377296%_
             _%operands377297%_
             _%call377298%_
             _%op377299%_
             _%facts377300%_
             _%rules377301%_
             _%rewrite?377302%_)
      (let* ((_%op377311%_ _%op377299%_) (_%rules377316%_ _%rules377301%_))
        (letrec* ((_%name377326%_ (car _%call377298%_))
                  (_%args377329%_ (cdr _%call377298%_))
                  (_%v377330%_ (car _%args377329%_))
                  (_%i377331%_ (cadr _%args377329%_))
                  (_%v-expr377332%_ (car _%operands377297%_))
                  (_%i-expr377333%_ (cadr _%operands377297%_)))
          (if (let () (##fast-call gxc#compile-target-fixnum? _%i377331%_))
              (begin
                (set! _%facts377300%_
                      (let ((__tmp387563
                             (cons 'fixnum (cons _%i377331%_ '()))))
                        (##fast-call
                         gxc#observe
                         __tmp387563
                         _%expr377296%_
                         _%facts377300%_)))
                (set! _%facts377300%_
                      (let ((__tmp387564
                             (cons (if (negative? _%i377331%_)
                                       'negative
                                       'nonnegative)
                                   (cons _%i377331%_ '()))))
                        (##fast-call
                         gxc#observe
                         __tmp387564
                         _%expr377296%_
                         _%facts377300%_)))
                (for-each
                 (lambda (_%p377335%_)
                   (let* ((_%$%g377336377348%_
                           (##direct-structure-ref
                            _%p377335%_
                            '1
                            gxc#inference-proof::t
                            '#f))
                          (_%$%else377338377356%_ (lambda () '#!void))
                          (_%$%K377340377361%_
                           (lambda (_%n377359%_)
                             (set! _%facts377300%_
                                   (let ((__tmp387565
                                          (cons (if (< _%i377331%_ _%n377359%_)
                                                    'less
                                                    'at-least)
                                                (cons _%i377331%_
                                                      (cons _%n377359%_
                                                            '())))))
                                     (##fast-call
                                      gxc#observe
                                      __tmp387565
                                      _%expr377296%_
                                      _%facts377300%_))))))
                     (if (pair? _%$%g377336377348%_)
                         (let ((_%$%hd377341377364%_
                                (##car _%$%g377336377348%_))
                               (_%$%tl377342377366%_
                                (##cdr _%$%g377336377348%_)))
                           (if (##eq? _%$%hd377341377364%_ 'extent)
                               (if (pair? _%$%tl377342377366%_)
                                   (let ((_%$%tl377344377369%_
                                          (##cdr _%$%tl377342377366%_)))
                                     (if (pair? _%$%tl377344377369%_)
                                         (let ((_%$%hd377345377372%_
                                                (##car _%$%tl377344377369%_))
                                               (_%$%tl377346377374%_
                                                (##cdr _%$%tl377344377369%_)))
                                           (if (fixnum? _%$%hd377345377372%_)
                                               (let ((_%n377377%_
                                                      _%$%hd377345377372%_))
                                                 (if (null? _%$%tl377346377374%_)
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%K377340377361%_
                                                        _%n377377%_))
                                                     '#!void))
                                               '#!void))
                                         '#!void))
                                   '#!void)
                               '#!void))
                         '#!void)))
                 _%facts377300%_))
              '#!void)
          (if (##unchecked-structure-ref _%op377311%_ '3 '#f '#f)
              (let ((_%value377379%_ (caddr _%args377329%_)))
                (set! _%facts377300%_
                      (let ((__tmp387566
                             (cons 'operand (cons _%value377379%_ '()))))
                        (##fast-call
                         gxc#observe
                         __tmp387566
                         _%expr377296%_
                         _%facts377300%_)))
                (if (exact-integer? _%value377379%_)
                    (set! _%facts377300%_
                          (let ((__tmp387569
                                 (cons 'exact-integer
                                       (cons _%value377379%_ '())))
                                (__tmp387567
                                 (let ((__tmp387568
                                        (cons 'at-most
                                              (cons _%value377379%_
                                                    (cons _%value377379%_
                                                          '())))))
                                   (##fast-call
                                    gxc#observe
                                    __tmp387568
                                    _%expr377296%_
                                    _%facts377300%_))))
                            (##fast-call
                             gxc#observe
                             __tmp387569
                             _%expr377296%_
                             __tmp387567)))
                    (if (flonum? _%value377379%_)
                        (set! _%facts377300%_
                              (let ((__tmp387570
                                     (cons 'flonum
                                           (cons _%value377379%_ '()))))
                                (##fast-call
                                 gxc#observe
                                 __tmp387570
                                 _%expr377296%_
                                 _%facts377300%_)))
                        '#!void)))
              '#!void)
          (let* ((_%public377383%_ (cons 'public-call _%call377298%_))
                 (_%requires377400%_
                  (let* ((_%rules377385%_ _%rules377316%_)
                         (_%goal377388%_ _%public377383%_)
                         (_%rules377392%_ _%rules377385%_))
                    (##fast-call
                     gxc#__inference-obligations
                     _%rules377392%_
                     _%goal377388%_)))
                 (_%lowering377417%_
                  (let* ((_%rules377402%_ _%rules377316%_)
                         (_%goal377405%_
                          (cons 'can-lower
                                (cons _%name377326%_
                                      (cons (##unchecked-structure-ref
                                             _%op377311%_
                                             '1
                                             '#f
                                             '#f)
                                            _%args377329%_))))
                         (_%rules377409%_ _%rules377402%_))
                    (##fast-call
                     gxc#__inference-obligations
                     _%rules377409%_
                     _%goal377405%_)))
                 (_%remaining377436%_
                  (filter (lambda (_%goal377419%_)
                            (let* ((_%answer377421%_
                                    (let ()
                                      (##fast-call
                                       gxc#inference-query__0
                                       _%rules377316%_
                                       _%facts377300%_
                                       _%goal377419%_)))
                                   (_%$e377423%_
                                    (##direct-structure-ref
                                     _%answer377421%_
                                     '1
                                     gxc#inference-answer::t
                                     '#f)))
                              (if (eq? 'proven _%$e377423%_)
                                  '#f
                                  (if (eq? 'refuted _%$e377423%_)
                                      (let ((_%p377426%_
                                             (##direct-structure-ref
                                              _%answer377421%_
                                              '2
                                              gxc#inference-answer::t
                                              '#f)))
                                        (let ((__tmp387573
                                               (##string-append
                                                (symbol->string _%name377326%_)
                                                '" precondition is provably false"))
                                              (__tmp387572
                                               (##direct-structure-ref
                                                _%p377426%_
                                                '2
                                                gxc#inference-proof::t
                                                '#f))
                                              (__tmp387571
                                               (map gxc#inference-proof-goal
                                                    (##direct-structure-ref
                                                     _%p377426%_
                                                     '3
                                                     gxc#inference-proof::t
                                                     '#f))))
                                          (declare (not safe))
                                          (gxc#raise-compile-error
                                           __tmp387573
                                           _%expr377296%_
                                           _%goal377419%_
                                           __tmp387572
                                           __tmp387571)))
                                      '#t))))
                          (let ((_%$e377433%_ _%requires377400%_))
                            (if _%$e377433%_ _%$e377433%_ '())))))
            (if (or (not _%rewrite?377302%_)
                    (not _%requires377400%_)
                    (not _%lowering377417%_))
                _%expr377296%_
                (if (let ((__tmp387574
                           (lambda (_%goal377446%_)
                             (or (equal? _%goal377446%_ _%public377383%_)
                                 (eq? (##direct-structure-ref
                                       (let ()
                                         (##fast-call
                                          gxc#inference-query__0
                                          _%rules377316%_
                                          _%facts377300%_
                                          _%goal377446%_))
                                       '1
                                       gxc#inference-answer::t
                                       '#f)
                                      'proven)))))
                      (##fast-call andmap__0 __tmp387574 _%lowering377417%_))
                    (let* ((_%invoke377453%_
                            (cons '%#call
                                  (cons (cons '%#ref
                                              (cons (##unchecked-structure-ref
                                                     _%op377311%_
                                                     '1
                                                     '#f
                                                     '#f)
                                                    '()))
                                        _%operands377297%_)))
                           (_%raw377455%_
                            (if (##unchecked-structure-ref
                                 _%op377311%_
                                 '3
                                 '#f
                                 '#f)
                                (cons '%#begin
                                      (cons _%invoke377453%_
                                            (cons (cons '%#quote
                                                        (cons '#!void '()))
                                                  '())))
                                _%invoke377453%_)))
                      (if (null? _%remaining377436%_)
                          (let ()
                            (##fast-call
                             gxc#xform-wrap-source
                             _%raw377455%_
                             _%expr377296%_))
                          (if (or (let ((__tmp387575
                                         (lambda (_%g377459%_)
                                           (or (equal? _%g377459%_
                                                       (cons 'nonnegative
                                                             (cons _%i377331%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (equal? _%g377459%_
                                                       (cons 'before-end
                                                             (cons _%v377330%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%i377331%_ '()))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (##fast-call
                                     andmap__0
                                     __tmp387575
                                     _%remaining377436%_))
                                  (and (##unchecked-structure-ref
                                        _%op377311%_
                                        '3
                                        '#f
                                        '#f)
                                       (let ((_%$%domain377466377468%_
                                              (##unchecked-structure-ref
                                               (##unchecked-structure-ref
                                                _%op377311%_
                                                '2
                                                '#f
                                                '#f)
                                               '4
                                               '#f
                                               '#f)))
                                         (and _%$%domain377466377468%_
                                              (let ((_%domain377478%_
                                                     _%$%domain377466377468%_))
                                                (if (eq? _%domain377478%_
                                                         'operand)
                                                    '#f
                                                    (let ((_%payload377481%_
                                                           (cons _%domain377478%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (caddr _%args377329%_) '()))))
              (and (member _%payload377481%_ _%requires377400%_)
                   (not (member _%payload377481%_ _%remaining377436%_))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              (let* ((_%expr377484%_ _%expr377296%_)
                                     (_%raw377487%_ _%raw377455%_)
                                     (_%family377490%_
                                      (##unchecked-structure-ref
                                       _%op377311%_
                                       '2
                                       '#f
                                       '#f))
                                     (_%v377493%_ _%v377330%_)
                                     (_%i377496%_ _%i377331%_)
                                     (_%v-expr377499%_ _%v-expr377332%_)
                                     (_%i-expr377502%_ _%i-expr377333%_)
                                     (_%remaining377505%_ _%remaining377436%_)
                                     (_%family377509%_ _%family377490%_))
                                (gxc#__residual-indexed-call
                                 _%expr377484%_
                                 _%raw377487%_
                                 _%family377509%_
                                 _%v377493%_
                                 _%i377496%_
                                 _%v-expr377499%_
                                 _%i-expr377502%_
                                 _%remaining377505%_))
                              _%expr377296%_)))
                    _%expr377296%_)))))))
  (define gxc#lower-indexed-call
    (lambda (_%expr377266%_
             _%operands377267%_
             _%call377268%_
             _%op377269%_
             _%facts377270%_
             _%rules377271%_
             _%rewrite?377272%_)
      (let* ((_%op377281%_ _%op377269%_)
             (_%rules377286%_
              (let ((_g387319_ _%rules377271%_))
                (if (##structure-direct-instance-of? _g387319_ 'HashTable::t)
                    _g387319_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g387319_))))))
        (gxc#__lower-indexed-call
         _%expr377266%_
         _%operands377267%_
         _%call377268%_
         _%op377281%_
         _%facts377270%_
         _%rules377286%_
         _%rewrite?377272%_))))
  (define gxc#__with-proof-facts
    (lambda (_%self377240%_ _%facts377241%_)
      (let ((_%self377250%_ _%self377240%_))
        (if (eq? (let ()
                   (##fast-call unchecked-slot-ref _%self377250%_ 'facts))
                 _%facts377241%_)
            _%self377250%_
            (let ((_%next377262%_
                   (let () (##fast-call __struct-copy _%self377250%_))))
              (let ((__obj387320 _%next377262%_))
                (if (##structure-direct-instance-of?
                     __obj387320
                     'gxc#::proof-context::t)
                    (##unchecked-structure-set!
                     __obj387320
                     _%facts377241%_
                     '1
                     '#f
                     '#f)
                    (##fast-call
                     unchecked-slot-set!
                     __obj387320
                     'facts
                     _%facts377241%_)))
              _%next377262%_)))))
  (define gxc#with-proof-facts
    (lambda (_%self377218%_ _%facts377219%_)
      (let ((_%self377228%_ _%self377218%_))
        (gxc#__with-proof-facts _%self377228%_ _%facts377219%_))))
  (define gxc#__loop-preserves-shape?
    (lambda (_%self377174%_ _%expr377175%_ _%type377176%_)
      (let ((_%self377185%_ _%self377174%_))
        (not (let ((__tmp387577
                    (lambda (_%policy377197%_)
                      (if (let ((__tmp387578
                                 (##direct-structure-ref
                                  _%policy377197%_
                                  '1
                                  gxc#proof-effect::t
                                  '#f)))
                            (##fast-call
                             gxc#shape-affected?
                             _%type377176%_
                             __tmp387578))
                          (let* ((_%stx377199%_ _%expr377175%_)
                                 (_%policy377202%_ _%policy377197%_)
                                 (_%policy377209%_
                                  (let ((_%val377206%_ _%policy377202%_))
                                    (if (##structure-direct-instance-of?
                                         _%val377206%_
                                         'gxc#proof-effect::t)
                                        _%val377206%_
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
                                             _%val377206%_))
                                          '#!void)))))
                            (##fast-call
                             gxc#__apply-mentions-effect__%
                             '#f
                             _%policy377209%_
                             _%stx377199%_))
                          '#f)))
                   (__tmp387576
                    (let ()
                      (##fast-call
                       unchecked-slot-ref
                       _%self377185%_
                       'effects))))
               (##fast-call ormap__0 __tmp387577 __tmp387576))))))
  (define gxc#loop-preserves-shape?
    (lambda (_%self377151%_ _%expr377152%_ _%type377153%_)
      (let ((_%self377162%_ _%self377151%_))
        (gxc#__loop-preserves-shape?
         _%self377162%_
         _%expr377152%_
         _%type377153%_))))
  (define gxc#loop-construction-type__%
    (lambda (_%self377017%_ _%expr377018%_ _%family377019%_)
      (letrec ((_%element-type377021%_
                (lambda (_%field377023%_)
                  (let ((_%$e377114%_
                         (let* ((_%__stx386706386707%_ _%field377023%_)
                                (_%$%g377026377046%_
                                 (lambda ()
                                   (let ()
                                     (declare (not safe))
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%__stx386706386707%_)))))
                           (let ((_%__kont386708386709%_
                                  (lambda (_%$%g377028377090%_
                                           _%$%g377029377091%_)
                                    (let ()
                                      (##fast-call
                                       gxc#fresh-operand-type
                                       _%$%g377029377091%_
                                       _%$%g377028377090%_
                                       _%element-type377021%_))))
                                 (_%__kont386710386711%_ (lambda () '#f)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%__stx386706386707%_))
                                 (let ((_%$%e377030377058%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%__stx386706386707%_))))
                                   (let ((_%$%tl377032377063%_
                                          (##cdr _%$%e377030377058%_))
                                         (_%$%hd377031377061%_
                                          (##car _%$%e377030377058%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#identifier?
                                            _%$%hd377031377061%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-eq?
                                                '%#call
                                                _%$%hd377031377061%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl377032377063%_))
                                                 (let ((_%$%e377033377066%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl377032377063%_))))
                                                   (let ((_%$%tl377035377071%_
                                                          (##cdr _%$%e377033377066%_))
                                                         (_%$%hd377034377069%_
                                                          (##car _%$%e377033377066%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd377034377069%_))
                                                         (let ((_%$%e377036377074%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd377034377069%_))))
                   (let ((_%$%tl377038377079%_ (##cdr _%$%e377036377074%_))
                         (_%$%hd377037377077%_ (##car _%$%e377036377074%_)))
                     (if (let ()
                           (##fast-call gx#identifier? _%$%hd377037377077%_))
                         (if (let ()
                               (##fast-call
                                gx#stx-eq?
                                '%#ref
                                _%$%hd377037377077%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl377038377079%_))
                                 (let ((_%$%e377039377082%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl377038377079%_))))
                                   (let ((_%$%tl377041377087%_
                                          (##cdr _%$%e377039377082%_))
                                         (_%$%hd377040377085%_
                                          (##car _%$%e377039377082%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl377041377087%_))
                                         (_%__kont386708386709%_
                                          _%$%tl377035377071%_
                                          _%$%hd377040377085%_)
                                         (_%__kont386710386711%_))))
                                 (_%__kont386710386711%_))
                             (_%__kont386710386711%_))
                         (_%__kont386710386711%_))))
                 (_%__kont386710386711%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont386710386711%_))
                                             (_%__kont386710386711%_))
                                         (_%__kont386710386711%_))))
                                 (_%__kont386710386711%_))))))
                    (if _%$e377114%_
                        _%$e377114%_
                        (let ((_%type377117%_
                               (let ()
                                 (##fast-call
                                  gxc#soft-operand-type__0
                                  _%field377023%_))))
                          (if (and (let ()
                                     (##fast-call
                                      gxc#structural-type?
                                      _%type377117%_))
                                   (not (let* ((_%self377119%_ _%self377017%_)
                                               (_%expr377122%_ _%expr377018%_)
                                               (_%type377125%_ _%type377117%_)
                                               (_%self377129%_ _%self377119%_))
                                          (gxc#__loop-preserves-shape?
                                           _%self377129%_
                                           _%expr377122%_
                                           _%type377125%_))))
                              (let ()
                                (##fast-call
                                 gxc#without-structure
                                 _%type377117%_))
                              _%type377117%_)))))))
        (let ()
          (##fast-call
           gxc#loop-spine-result
           _%expr377018%_
           _%family377019%_
           _%element-type377021%_)))))
  (define gxc#loop-construction-type__0
    (lambda (_%self377142%_ _%expr377143%_)
      (let ((_%family377145%_ '#f))
        (gxc#loop-construction-type__%
         _%self377142%_
         _%expr377143%_
         _%family377145%_))))
  (define gxc#loop-construction-type
    (lambda (_g387579_ _g387580_ #!optional (_g387581_ '#!missing-argument))
      (cond ((##eq? _g387581_ '#!missing-argument)
             (gxc#loop-construction-type__0 _g387579_ _g387580_))
            (else
             (gxc#loop-construction-type__% _g387579_ _g387580_ _g387581_)))))
  (define gxc#result-expression
    (lambda (_%rhs376943%_)
      (let* ((_%__stx386748386749%_ _%rhs376943%_)
             (_%$%g376946376962%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx386748386749%_)))))
        (let ((_%__kont386750386751%_
               (lambda (_%$%g376948376998%_)
                 (gxc#result-expression _%$%g376948376998%_)))
              (_%__kont386752386753%_ (lambda () _%rhs376943%_)))
          (if (let () (##fast-call gx#stx-pair? _%__stx386748386749%_))
              (let ((_%$%e376949376974%_
                     (let () (##fast-call gx#stx-e _%__stx386748386749%_))))
                (let ((_%$%tl376951376979%_ (##cdr _%$%e376949376974%_))
                      (_%$%hd376950376977%_ (##car _%$%e376949376974%_)))
                  (if (let ()
                        (##fast-call gx#identifier? _%$%hd376950376977%_))
                      (if (let ()
                            (##fast-call
                             gx#stx-eq?
                             '%#let-values
                             _%$%hd376950376977%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl376951376979%_))
                              (let ((_%$%e376952376982%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl376951376979%_))))
                                (let ((_%$%tl376954376987%_
                                       (##cdr _%$%e376952376982%_))
                                      (_%$%hd376953376985%_
                                       (##car _%$%e376952376982%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%hd376953376985%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl376954376987%_))
                                          (let ((_%$%e376955376990%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl376954376987%_))))
                                            (let ((_%$%tl376957376995%_
                                                   (##cdr _%$%e376955376990%_))
                                                  (_%$%hd376956376993%_
                                                   (##car _%$%e376955376990%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl376957376995%_))
                                                  (_%__kont386750386751%_
                                                   _%$%hd376956376993%_)
                                                  (_%__kont386752386753%_))))
                                          (_%__kont386752386753%_))
                                      (_%__kont386752386753%_))))
                              (_%__kont386752386753%_))
                          (_%__kont386752386753%_))
                      (_%__kont386752386753%_))))
              (_%__kont386752386753%_))))))
  (define gxc#::result-ascription::t
    (let ((__tmp387583 (list gxc#::false::t))
          (__tmp387582 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::result-ascription::t
       '::result-ascription
       __tmp387583
       '(context)
       __tmp387582
       '#f)))
  (define gxc#::result-ascription?
    (let () (##fast-call __make-class-predicate gxc#::result-ascription::t)))
  (define gxc#make-::result-ascription
    (lambda _%$args376940%_
      (##apply make-instance gxc#::result-ascription::t _%$args376940%_)))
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
    (let ((__tmp387584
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
      (##fast-call make-atomic-promise __tmp387584)))
  (define gxc#apply-result-ascription__%
    (lambda (_%@@keywords376912%_ _%$%context376909376913%_ _%stx376914%_)
      (let ((_%context376917%_
             (if (eq? _%$%context376909376913%_ absent-value)
                 (let ()
                   (declare (not safe))
                   (error '"Missing required keyword argument" 'context:))
                 _%$%context376909376913%_)))
        (force gxc#::result-ascription-bind-methods!)
        (let* ((_%self376919%_
                (let ((__obj387322
                       (##structure gxc#::result-ascription::t '#f)))
                  (##unchecked-structure-set!
                   __obj387322
                   _%context376917%_
                   '1
                   '#f
                   '#f)
                  __obj387322))
               (__tmp387585
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self376919%_
                     _%stx376914%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp387585
           gxc#current-compile-method
           _%self376919%_)))))
  (define gxc#apply-result-ascription__@
    (letrec ((_g387587_
              (lambda (_g387588_
                       #!optional
                       (_g387590_ '#!missing-argument)
                       #!rest
                       _g387589_)
                (if (##vector? _g387588_)
                    (let _g387591_ ((_g387593_ _g387590_) (_g387594_ #f))
                      (cond ((##not (##pair? _g387593_))
                             (##apply gxc#apply-result-ascription__%
                                      #f
                                      absent-value
                                      _g387590_))
                            ((##keyword? (##car _g387593_))
                             (let _g387592_ ((_g387593_ _g387593_)
                                             (_g387586_ absent-value))
                               (if (##pair? _g387593_)
                                   (let ((_g387595_ (##car _g387593_))
                                         (_g387596_ (##cdr _g387593_)))
                                     (cond ((##not (##pair? _g387596_))
                                            (##apply keyword-dispatch
                                                     _g387588_
                                                     _g387587_
                                                     _g387590_))
                                           ((and (##eq? _g387595_ 'context:)
                                                 (##eq? _g387586_
                                                        absent-value))
                                            (_g387592_
                                             (##cdr _g387596_)
                                             (##car _g387596_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g387588_
                                                     _g387587_
                                                     _g387590_))))
                                   (if _g387594_
                                       (begin
                                         (##set-cdr! _g387594_ '())
                                         (##apply gxc#apply-result-ascription__%
                                                  #f
                                                  _g387586_
                                                  _g387590_))
                                       (gxc#apply-result-ascription__%
                                        #f
                                        _g387586_)))))
                            ((or (##eq? (##car _g387593_) '#!key)
                                 (##eq? (##car _g387593_) '#!rest))
                             (##apply keyword-dispatch
                                      _g387588_
                                      _g387587_
                                      _g387590_))
                            (else (_g387591_ (##cdr _g387593_) _g387593_))))
                    (##apply gxc#apply-result-ascription__%
                             _g387588_
                             (symbolic-table-ref
                              _g387588_
                              'context:
                              absent-value)
                             (if (##eq? _g387590_ '#!missing-argument)
                                 _g387589_
                                 (##cons _g387590_ _g387589_)))))))
      _g387587_))
  (define gxc#apply-result-ascription
    (lambda _%$%args376910376936%_
      (gxc#apply-result-ascription__@ '#(context:) _%$%args376910376936%_)))
  (define gxc#result-lambda-type
    (lambda (_%context376841%_ _%proc376842%_ _%body376843%_)
      (let ((_%$%_376844376846%_
             (##structure-instance-of? _%proc376842%_ 'gxc#!lambda::t)))
        (if _%$%_376844376846%_
            (let* ((_%_376850%_ _%$%_376844376846%_)
                   (_%$%sig376852376854%_
                    (##structure-ref _%proc376842%_ '2 gxc#!procedure::t '#f)))
              (if _%$%sig376852376854%_
                  (let* ((_%sig376857%_ _%$%sig376852376854%_)
                         (_%$%_376859376861%_
                          (not (##unchecked-structure-ref
                                _%sig376857%_
                                '6
                                '#f
                                '#f))))
                    (if _%$%_376859376861%_
                        (let* ((_%_376863%_ _%$%_376859376861%_)
                               (_%$%inferred376864376890%_
                                (let* ((_%where376866%_ _%body376843%_)
                                       (_%signature376869%_ _%sig376857%_)
                                       (_%signature376881%_
                                        _%signature376869%_))
                                  (##fast-call
                                   gxc#__optimizer-signature-return-type
                                   _%where376866%_
                                   _%signature376881%_))))
                          (if _%$%inferred376864376890%_
                              (let* ((_%inferred376892%_
                                      _%$%inferred376864376890%_)
                                     (_%shape376895%_
                                      (gxc#apply-result-ascription__%
                                       '#f
                                       _%context376841%_
                                       _%body376843%_))
                                     (_%type376897%_
                                      (if (let ()
                                            (##fast-call
                                             gxc#structural-type?
                                             _%shape376895%_))
                                          _%shape376895%_
                                          (let ()
                                            (##fast-call
                                             gxc#without-structure
                                             _%inferred376892%_))))
                                     (_%local376899%_
                                      (let ()
                                        (##fast-call
                                         __struct-copy
                                         _%sig376857%_))))
                                (##unchecked-structure-set!
                                 _%local376899%_
                                 (if _%type376897%_
                                     (let ()
                                       (##fast-call
                                        gxc#optimizer-result-type-expression
                                        _%type376897%_))
                                     '#f)
                                 '1
                                 '#f
                                 '#f)
                                (##unchecked-structure-set!
                                 _%local376899%_
                                 (let ()
                                   (##fast-call
                                    gxc#structural-type?
                                    _%shape376895%_))
                                 '6
                                 '#f
                                 '#f)
                                (let ((__obj387323
                                       (##structure
                                        gxc#!lambda::t
                                        '#f
                                        '#f
                                        '#f
                                        '#f
                                        '#f
                                        '#f)))
                                  (let ((__tmp387597
                                         (##structure-ref
                                          _%proc376842%_
                                          '3
                                          gxc#!lambda::t
                                          '#f)))
                                    (##fast-call
                                     gxc#!lambda:::init!__%
                                     '#f
                                     _%local376899%_
                                     __obj387323
                                     __tmp387597
                                     '#f))
                                  __obj387323))
                              '#f))
                        '#f))
                  '#f))
            '#f))))
  (define gxc#__result-ascription-let%
    (lambda (_%self376440%_ _%stx376441%_)
      (let* ((_%self376450%_ _%self376440%_)
             (_%__stx386782386783%_ _%stx376441%_)
             (_%$%g376464376527%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx386782386783%_)))))
        (let ((_%__kont386784386785%_
               (lambda (_%$%g376466376793%_
                        _%$%g376467376794%_
                        _%$%g376468376795%_)
                 (let ((_%path376824%_
                        (let ()
                          (declare (not safe))
                          (gxc#current-compile-path-type))))
                   (let ((_%$%name376825376827%_
                          (let ()
                            (##fast-call
                             gxc#proof-reference
                             _%$%g376468376795%_))))
                     (if _%$%name376825376827%_
                         (let* ((_%name376829%_ _%$%name376825376827%_)
                                (_%$%type376830376832%_
                                 (gxc#result-lambda-type
                                  (##unchecked-structure-ref
                                   _%self376450%_
                                   '1
                                   '#f
                                   '#f)
                                  (let ()
                                    (##fast-call
                                     gxc#optimizer-lookup-type
                                     _%name376829%_))
                                  _%$%g376467376794%_)))
                           (if _%$%type376830376832%_
                               (let ((_%type376834%_ _%$%type376830376832%_))
                                 (set! _%path376824%_
                                       (cons (cons _%name376829%_
                                                   _%type376834%_)
                                             _%path376824%_)))
                               '#f))
                         '#f))
                   (let ((__tmp387598
                          (lambda ()
                            (let ()
                              (##fast-call
                               gxc#compile-e__1
                               _%self376450%_
                               _%$%g376466376793%_)))))
                     (##fast-call
                      call-with-parameters__1
                      __tmp387598
                      gxc#current-compile-path-type
                      _%path376824%_)))))
              (_%__kont386786386787%_
               (lambda (_%$%g376499376595%_
                        _%$%g376500376596%_
                        _%$%g376501376597%_)
                 (let ((_%$e376645%_
                        (gxc#path-operand-type
                         (##unchecked-structure-ref _%self376450%_ '1 '#f '#f)
                         (gxc#result-expression _%$%g376499376595%_)
                         (let* ((_%self376622%_
                                 (##unchecked-structure-ref
                                  _%self376450%_
                                  '1
                                  '#f
                                  '#f))
                                (_%id376625%_ _%$%g376501376597%_)
                                (_%rhs376628%_ _%$%g376500376596%_)
                                (_%facts376631%_ '())
                                (_%self376635%_ _%self376622%_))
                           (gxc#__bind-rhs
                            _%self376635%_
                            _%id376625%_
                            _%rhs376628%_
                            _%facts376631%_)))))
                   (if _%$e376645%_
                       _%$e376645%_
                       (let ((_%$%name376647376649%_
                              (let ()
                                (##fast-call
                                 gxc#proof-reference
                                 _%$%g376501376597%_))))
                         (if _%$%name376647376649%_
                             (let* ((_%name376651%_ _%$%name376647376649%_)
                                    (_%$%_376652376654%_
                                     (eq? _%name376651%_
                                          (let ()
                                            (##fast-call
                                             gxc#proof-result-reference
                                             _%$%g376499376595%_)))))
                               (if _%$%_376652376654%_
                                   (let* ((_%_376656%_ _%$%_376652376654%_)
                                          (_%$%type376657376659%_
                                           (let ()
                                             (##fast-call
                                              gxc#compile-e__1
                                              _%self376450%_
                                              _%$%g376500376596%_))))
                                     (if _%$%type376657376659%_
                                         (let* ((_%type376661%_
                                                 _%$%type376657376659%_)
                                                (_%$%_376662376664%_
                                                 (let ()
                                                   (##fast-call
                                                    gxc#structural-type?
                                                    _%type376661%_))))
                                           (if _%$%_376662376664%_
                                               (let* ((_%_376666%_
                                                       _%$%_376662376664%_)
                                                      (_%$%proof376667376669%_
                                                       (##structure
                                                        gxc#inference-proof::t
                                                        (cons 'product-shape
                                                              (cons _%name376651%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%type376661%_ '())))
                _%$%g376500376596%_
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if _%$%proof376667376669%_
                                                     (let* ((_%proof376681%_
                                                             _%$%proof376667376669%_)
                                                            (_%$%out376683376703%_
                                                             (let* ((_%expr376685%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g376499376595%_)
                            (_%facts376688%_ (cons _%proof376681%_ '()))
                            (_%context376691%_
                             (##unchecked-structure-ref
                              _%self376450%_
                              '1
                              '#f
                              '#f))
                            (_%context376695%_ _%context376691%_))
                       (gxc#__transfer-proofs
                        _%expr376685%_
                        _%facts376688%_
                        _%context376695%_))))
               (if _%$%out376683376703%_
                   (let ((_%out376705%_ _%$%out376683376703%_))
                     (if (memq _%proof376681%_ _%out376705%_)
                         _%type376661%_
                         '#f))
                   '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '#f))
                                               '#f))
                                         '#f))
                                   '#f))
                             '#f))))))
              (_%__kont386788386789%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#apply-body-last-let-values%
                    _%self376450%_
                    _%stx376441%_)))))
          (let* ((_%__match386913386914%_
                  (lambda (_%$%e376502376539%_
                           _%$%hd376503376542%_
                           _%$%tl376504376544%_
                           _%$%e376505376547%_
                           _%$%hd376506376550%_
                           _%$%tl376507376552%_
                           _%$%e376508376555%_
                           _%$%hd376509376558%_
                           _%$%tl376510376560%_
                           _%$%e376511376563%_
                           _%$%hd376512376566%_
                           _%$%tl376513376568%_
                           _%$%e376514376571%_
                           _%$%hd376515376574%_
                           _%$%tl376516376576%_
                           _%$%e376517376579%_
                           _%$%hd376518376582%_
                           _%$%tl376519376584%_
                           _%$%e376520376587%_
                           _%$%hd376521376590%_
                           _%$%tl376522376592%_)
                    (let ((_%$%g376499376595%_ _%$%hd376521376590%_)
                          (_%$%g376500376596%_ _%$%hd376518376582%_)
                          (_%$%g376501376597%_ _%$%hd376515376574%_))
                      (if (let ()
                            (##fast-call gx#identifier? _%$%g376501376597%_))
                          (_%__kont386786386787%_
                           _%$%g376499376595%_
                           _%$%g376500376596%_
                           _%$%g376501376597%_)
                          (_%__kont386788386789%_)))))
                 (_%__match386901386902%_
                  (lambda (_%$%e376502376539%_
                           _%$%hd376503376542%_
                           _%$%tl376504376544%_
                           _%$%e376505376547%_
                           _%$%hd376506376550%_
                           _%$%tl376507376552%_
                           _%$%e376508376555%_
                           _%$%hd376509376558%_
                           _%$%tl376510376560%_
                           _%$%e376511376563%_
                           _%$%hd376512376566%_
                           _%$%tl376513376568%_
                           _%$%e376514376571%_
                           _%$%hd376515376574%_
                           _%$%tl376516376576%_
                           _%$%e376517376579%_
                           _%$%hd376518376582%_
                           _%$%tl376519376584%_)
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl376519376584%_))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl376510376560%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl376507376552%_))
                                (let ((_%$%e376520376587%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl376507376552%_))))
                                  (let ((_%$%tl376522376592%_
                                         (##cdr _%$%e376520376587%_))
                                        (_%$%hd376521376590%_
                                         (##car _%$%e376520376587%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl376522376592%_))
                                        (_%__match386913386914%_
                                         _%$%e376502376539%_
                                         _%$%hd376503376542%_
                                         _%$%tl376504376544%_
                                         _%$%e376505376547%_
                                         _%$%hd376506376550%_
                                         _%$%tl376507376552%_
                                         _%$%e376508376555%_
                                         _%$%hd376509376558%_
                                         _%$%tl376510376560%_
                                         _%$%e376511376563%_
                                         _%$%hd376512376566%_
                                         _%$%tl376513376568%_
                                         _%$%e376514376571%_
                                         _%$%hd376515376574%_
                                         _%$%tl376516376576%_
                                         _%$%e376517376579%_
                                         _%$%hd376518376582%_
                                         _%$%tl376519376584%_
                                         _%$%e376520376587%_
                                         _%$%hd376521376590%_
                                         _%$%tl376522376592%_)
                                        (_%__kont386788386789%_))))
                                (_%__kont386788386789%_))
                            (_%__kont386788386789%_))
                        (_%__kont386788386789%_))))
                 (_%__match386863386864%_
                  (lambda (_%$%e376469376713%_
                           _%$%hd376470376716%_
                           _%$%tl376471376718%_
                           _%$%e376472376721%_
                           _%$%hd376473376724%_
                           _%$%tl376474376726%_
                           _%$%e376475376729%_
                           _%$%hd376476376732%_
                           _%$%tl376477376734%_
                           _%$%e376478376737%_
                           _%$%hd376479376740%_
                           _%$%tl376480376742%_
                           _%$%e376481376745%_
                           _%$%hd376482376748%_
                           _%$%tl376483376750%_
                           _%$%e376484376753%_
                           _%$%hd376485376756%_
                           _%$%tl376486376758%_
                           _%$%e376487376761%_
                           _%$%hd376488376764%_
                           _%$%tl376489376766%_
                           _%$%e376490376769%_
                           _%$%hd376491376772%_
                           _%$%tl376492376774%_
                           _%$%e376493376777%_
                           _%$%hd376494376780%_
                           _%$%tl376495376782%_
                           _%$%e376496376785%_
                           _%$%hd376497376788%_
                           _%$%tl376498376790%_)
                    (let ((_%$%g376466376793%_ _%$%hd376497376788%_)
                          (_%$%g376467376794%_ _%$%hd376494376780%_)
                          (_%$%g376468376795%_ _%$%hd376482376748%_))
                      (if (let ()
                            (##fast-call gx#identifier? _%$%g376468376795%_))
                          (_%__kont386784386785%_
                           _%$%g376466376793%_
                           _%$%g376467376794%_
                           _%$%g376468376795%_)
                          (_%__match386913386914%_
                           _%$%e376469376713%_
                           _%$%hd376470376716%_
                           _%$%tl376471376718%_
                           _%$%e376472376721%_
                           _%$%hd376473376724%_
                           _%$%tl376474376726%_
                           _%$%e376475376729%_
                           _%$%hd376476376732%_
                           _%$%tl376477376734%_
                           _%$%e376478376737%_
                           _%$%hd376479376740%_
                           _%$%tl376480376742%_
                           _%$%e376481376745%_
                           _%$%hd376482376748%_
                           _%$%tl376483376750%_
                           _%$%e376484376753%_
                           _%$%hd376485376756%_
                           _%$%tl376486376758%_
                           _%$%e376496376785%_
                           _%$%hd376497376788%_
                           _%$%tl376498376790%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx386782386783%_))
                (let ((_%$%e376469376713%_
                       (let () (##fast-call gx#stx-e _%__stx386782386783%_))))
                  (let ((_%$%tl376471376718%_ (##cdr _%$%e376469376713%_))
                        (_%$%hd376470376716%_ (##car _%$%e376469376713%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl376471376718%_))
                        (let ((_%$%e376472376721%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl376471376718%_))))
                          (let ((_%$%tl376474376726%_
                                 (##cdr _%$%e376472376721%_))
                                (_%$%hd376473376724%_
                                 (##car _%$%e376472376721%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd376473376724%_))
                                (let ((_%$%e376475376729%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd376473376724%_))))
                                  (let ((_%$%tl376477376734%_
                                         (##cdr _%$%e376475376729%_))
                                        (_%$%hd376476376732%_
                                         (##car _%$%e376475376729%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd376476376732%_))
                                        (let ((_%$%e376478376737%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd376476376732%_))))
                                          (let ((_%$%tl376480376742%_
                                                 (##cdr _%$%e376478376737%_))
                                                (_%$%hd376479376740%_
                                                 (##car _%$%e376478376737%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd376479376740%_))
                                                (let ((_%$%e376481376745%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd376479376740%_))))
                                                  (let ((_%$%tl376483376750%_
                                                         (##cdr _%$%e376481376745%_))
                                                        (_%$%hd376482376748%_
                                                         (##car _%$%e376481376745%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl376483376750%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl376480376742%_))
                                                            (let ((_%$%e376484376753%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl376480376742%_))))
                      (let ((_%$%tl376486376758%_ (##cdr _%$%e376484376753%_))
                            (_%$%hd376485376756%_ (##car _%$%e376484376753%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd376485376756%_))
                            (let ((_%$%e376487376761%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd376485376756%_))))
                              (let ((_%$%tl376489376766%_
                                     (##cdr _%$%e376487376761%_))
                                    (_%$%hd376488376764%_
                                     (##car _%$%e376487376761%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd376488376764%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#lambda
                                           _%$%hd376488376764%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl376489376766%_))
                                            (let ((_%$%e376490376769%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl376489376766%_))))
                                              (let ((_%$%tl376492376774%_
                                                     (##cdr _%$%e376490376769%_))
                                                    (_%$%hd376491376772%_
                                                     (##car _%$%e376490376769%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl376492376774%_))
                                                    (let ((_%$%e376493376777%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl376492376774%_))))
                                                      (let ((_%$%tl376495376782%_
                                                             (##cdr _%$%e376493376777%_))
                                                            (_%$%hd376494376780%_
                                                             (##car _%$%e376493376777%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl376495376782%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-null? _%$%tl376486376758%_))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl376477376734%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl376474376726%_))
                                (let ((_%$%e376496376785%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl376474376726%_))))
                                  (let ((_%$%tl376498376790%_
                                         (##cdr _%$%e376496376785%_))
                                        (_%$%hd376497376788%_
                                         (##car _%$%e376496376785%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl376498376790%_))
                                        (_%__match386863386864%_
                                         _%$%e376469376713%_
                                         _%$%hd376470376716%_
                                         _%$%tl376471376718%_
                                         _%$%e376472376721%_
                                         _%$%hd376473376724%_
                                         _%$%tl376474376726%_
                                         _%$%e376475376729%_
                                         _%$%hd376476376732%_
                                         _%$%tl376477376734%_
                                         _%$%e376478376737%_
                                         _%$%hd376479376740%_
                                         _%$%tl376480376742%_
                                         _%$%e376481376745%_
                                         _%$%hd376482376748%_
                                         _%$%tl376483376750%_
                                         _%$%e376484376753%_
                                         _%$%hd376485376756%_
                                         _%$%tl376486376758%_
                                         _%$%e376487376761%_
                                         _%$%hd376488376764%_
                                         _%$%tl376489376766%_
                                         _%$%e376490376769%_
                                         _%$%hd376491376772%_
                                         _%$%tl376492376774%_
                                         _%$%e376493376777%_
                                         _%$%hd376494376780%_
                                         _%$%tl376495376782%_
                                         _%$%e376496376785%_
                                         _%$%hd376497376788%_
                                         _%$%tl376498376790%_)
                                        (_%__kont386788386789%_))))
                                (_%__kont386788386789%_))
                            (_%__kont386788386789%_))
                        (_%__kont386788386789%_))
                    (_%__match386901386902%_
                     _%$%e376469376713%_
                     _%$%hd376470376716%_
                     _%$%tl376471376718%_
                     _%$%e376472376721%_
                     _%$%hd376473376724%_
                     _%$%tl376474376726%_
                     _%$%e376475376729%_
                     _%$%hd376476376732%_
                     _%$%tl376477376734%_
                     _%$%e376478376737%_
                     _%$%hd376479376740%_
                     _%$%tl376480376742%_
                     _%$%e376481376745%_
                     _%$%hd376482376748%_
                     _%$%tl376483376750%_
                     _%$%e376484376753%_
                     _%$%hd376485376756%_
                     _%$%tl376486376758%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match386901386902%_
                                                     _%$%e376469376713%_
                                                     _%$%hd376470376716%_
                                                     _%$%tl376471376718%_
                                                     _%$%e376472376721%_
                                                     _%$%hd376473376724%_
                                                     _%$%tl376474376726%_
                                                     _%$%e376475376729%_
                                                     _%$%hd376476376732%_
                                                     _%$%tl376477376734%_
                                                     _%$%e376478376737%_
                                                     _%$%hd376479376740%_
                                                     _%$%tl376480376742%_
                                                     _%$%e376481376745%_
                                                     _%$%hd376482376748%_
                                                     _%$%tl376483376750%_
                                                     _%$%e376484376753%_
                                                     _%$%hd376485376756%_
                                                     _%$%tl376486376758%_))))
                                            (_%__match386901386902%_
                                             _%$%e376469376713%_
                                             _%$%hd376470376716%_
                                             _%$%tl376471376718%_
                                             _%$%e376472376721%_
                                             _%$%hd376473376724%_
                                             _%$%tl376474376726%_
                                             _%$%e376475376729%_
                                             _%$%hd376476376732%_
                                             _%$%tl376477376734%_
                                             _%$%e376478376737%_
                                             _%$%hd376479376740%_
                                             _%$%tl376480376742%_
                                             _%$%e376481376745%_
                                             _%$%hd376482376748%_
                                             _%$%tl376483376750%_
                                             _%$%e376484376753%_
                                             _%$%hd376485376756%_
                                             _%$%tl376486376758%_))
                                        (_%__match386901386902%_
                                         _%$%e376469376713%_
                                         _%$%hd376470376716%_
                                         _%$%tl376471376718%_
                                         _%$%e376472376721%_
                                         _%$%hd376473376724%_
                                         _%$%tl376474376726%_
                                         _%$%e376475376729%_
                                         _%$%hd376476376732%_
                                         _%$%tl376477376734%_
                                         _%$%e376478376737%_
                                         _%$%hd376479376740%_
                                         _%$%tl376480376742%_
                                         _%$%e376481376745%_
                                         _%$%hd376482376748%_
                                         _%$%tl376483376750%_
                                         _%$%e376484376753%_
                                         _%$%hd376485376756%_
                                         _%$%tl376486376758%_))
                                    (_%__match386901386902%_
                                     _%$%e376469376713%_
                                     _%$%hd376470376716%_
                                     _%$%tl376471376718%_
                                     _%$%e376472376721%_
                                     _%$%hd376473376724%_
                                     _%$%tl376474376726%_
                                     _%$%e376475376729%_
                                     _%$%hd376476376732%_
                                     _%$%tl376477376734%_
                                     _%$%e376478376737%_
                                     _%$%hd376479376740%_
                                     _%$%tl376480376742%_
                                     _%$%e376481376745%_
                                     _%$%hd376482376748%_
                                     _%$%tl376483376750%_
                                     _%$%e376484376753%_
                                     _%$%hd376485376756%_
                                     _%$%tl376486376758%_))))
                            (_%__match386901386902%_
                             _%$%e376469376713%_
                             _%$%hd376470376716%_
                             _%$%tl376471376718%_
                             _%$%e376472376721%_
                             _%$%hd376473376724%_
                             _%$%tl376474376726%_
                             _%$%e376475376729%_
                             _%$%hd376476376732%_
                             _%$%tl376477376734%_
                             _%$%e376478376737%_
                             _%$%hd376479376740%_
                             _%$%tl376480376742%_
                             _%$%e376481376745%_
                             _%$%hd376482376748%_
                             _%$%tl376483376750%_
                             _%$%e376484376753%_
                             _%$%hd376485376756%_
                             _%$%tl376486376758%_))))
                    (_%__kont386788386789%_))
                (_%__kont386788386789%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont386788386789%_))))
                                        (_%__kont386788386789%_))))
                                (_%__kont386788386789%_))))
                        (_%__kont386788386789%_))))
                (_%__kont386788386789%_)))))))
  (define gxc#result-ascription-let%
    (lambda (_%self376418%_ _%stx376419%_)
      (let ((_%self376428%_ _%self376418%_))
        (gxc#__result-ascription-let% _%self376428%_ _%stx376419%_))))
  (define gxc#__result-ascription-if%
    (lambda (_%self376377%_ _%stx376378%_)
      (let* ((_%self376387%_ _%self376377%_)
             (_%self376399%_
              (##unchecked-structure-ref _%self376387%_ '1 '#f '#f))
             (_%stx376402%_ _%stx376378%_)
             (_%facts376405%_ '())
             (_%self376409%_ _%self376399%_))
        (gxc#__conditional-operand-type
         _%self376409%_
         _%stx376402%_
         _%facts376405%_))))
  (define gxc#result-ascription-if%
    (lambda (_%self376355%_ _%stx376356%_)
      (let ((_%self376365%_ _%self376355%_))
        (gxc#__result-ascription-if% _%self376365%_ _%stx376356%_))))
  (define gxc#optional-spine
    (lambda (_%stx376332%_ _%longer376333%_ _%shorter376334%_)
      (let ((_%$%_376335376337%_
             (##structure-instance-of? _%longer376333%_ 'gxc#!application::t)))
        (if _%$%_376335376337%_
            (let* ((_%_376341%_ _%$%_376335376337%_)
                   (_%$%rule376343376345%_
                    (let ((__tmp387599
                           (##structure-ref
                            _%longer376333%_
                            '2
                            gxc#!application::t
                            '#f)))
                      (##fast-call
                       gxc#structural-rule
                       __tmp387599
                       'spine-extension))))
              (if _%$%rule376343376345%_
                  (let* ((_%rule376347%_ _%$%rule376343376345%_)
                         (_%$%_376348376350%_
                          (eq? (cadr (##structure-ref
                                      _%longer376333%_
                                      '4
                                      gxc#!application::t
                                      '#f))
                               _%shorter376334%_)))
                    (if _%$%_376348376350%_
                        (let* ((_%_376352%_ _%$%_376348376350%_)
                               (__tmp387600 (car _%rule376347%_)))
                          (##fast-call
                           gxc#structural-view
                           _%stx376332%_
                           _%longer376333%_
                           __tmp387600))
                        '#f))
                  '#f))
            '#f))))
  (define gxc#__conditional-operand-type
    (lambda (_%self376194%_ _%stx376195%_ _%facts376196%_)
      (let* ((_%self376205%_ _%self376194%_)
             (_%$%g376217376238%_
              (lambda (_%$%g376218376235%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g376218376235%_))))
             (_%$%g376216376329%_
              (lambda (_%$%g376218376241%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g376218376241%_))
                    (let ((_%$%e376222376243%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g376218376241%_))))
                      (let ((_%$%hd376223376246%_ (##car _%$%e376222376243%_))
                            (_%$%tl376224376248%_ (##cdr _%$%e376222376243%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl376224376248%_))
                            (let ((_%$%e376225376251%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl376224376248%_))))
                              (let ((_%$%hd376226376254%_
                                     (##car _%$%e376225376251%_))
                                    (_%$%tl376227376256%_
                                     (##cdr _%$%e376225376251%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl376227376256%_))
                                    (let ((_%$%e376228376259%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl376227376256%_))))
                                      (let ((_%$%hd376229376262%_
                                             (##car _%$%e376228376259%_))
                                            (_%$%tl376230376264%_
                                             (##cdr _%$%e376228376259%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl376230376264%_))
                                            (let ((_%$%e376231376267%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl376230376264%_))))
                                              (let ((_%$%hd376232376270%_
                                                     (##car _%$%e376231376267%_))
                                                    (_%$%tl376233376272%_
                                                     (##cdr _%$%e376231376267%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl376233376272%_))
                                                    (let ((_g387601_
                                                           (let ((_%val376295%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ((__tmp387602
                                 (let ()
                                   (##fast-call
                                    unchecked-slot-ref
                                    _%self376205%_
                                    'split))))
                            (declare (not safe))
                            (__tmp387602
                             _%$%hd376226376254%_
                             _%facts376196%_))))
                     (if (and (##fx= (if (##values? _%val376295%_)
                                         (##values-length _%val376295%_)
                                         '1)
                                     '2)
                              (let ((_%val376300%_
                                     (let ()
                                       (##fast-call
                                        values-ref
                                        _%val376295%_
                                        '0))))
                                (or (not _%val376300%_)
                                    (let ()
                                      (##fast-call
                                       list-of?__1
                                       gxc#inference-proof?
                                       _%val376300%_))))
                              (let ((_%val376307%_
                                     (let ()
                                       (##fast-call
                                        values-ref
                                        _%val376295%_
                                        '1))))
                                (or (not _%val376307%_)
                                    (let ()
                                      (##fast-call
                                       list-of?__1
                                       gxc#inference-proof?
                                       _%val376307%_)))))
                         _%val376295%_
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
                              _%val376295%_))
                           '#!void)))))
              (begin
                #!void
                (let ((_%then376314%_ (##values-ref _g387601_ 0))
                      (_%else376315%_ (##values-ref _g387601_ 1)))
                  (let ((_%a376317%_
                         (if _%then376314%_
                             (gxc#path-operand-type
                              _%self376205%_
                              _%$%hd376229376262%_
                              _%then376314%_)
                             (let ((__obj387324
                                    (##structure gxc#!abort::t '#f)))
                               (let ()
                                 (##fast-call gxc#!abort:::init! __obj387324))
                               __obj387324)))
                        (_%b376318%_
                         (if _%else376315%_
                             (gxc#path-operand-type
                              _%self376205%_
                              _%$%hd376232376270%_
                              _%else376315%_)
                             (let ((__obj387325
                                    (##structure gxc#!abort::t '#f)))
                               (let ()
                                 (##fast-call gxc#!abort:::init! __obj387325))
                               __obj387325))))
                    (if _%a376317%_
                        (if _%b376318%_
                            (if (or (let ()
                                      (##fast-call
                                       gxc#structural-type?
                                       _%a376317%_))
                                    (let ()
                                      (##fast-call
                                       gxc#structural-type?
                                       _%b376318%_)))
                                (let ((_%$e376323%_
                                       (gxc#optional-spine
                                        _%stx376195%_
                                        _%a376317%_
                                        _%b376318%_)))
                                  (if _%$e376323%_
                                      _%$e376323%_
                                      (let ((_%$e376326%_
                                             (gxc#optional-spine
                                              _%stx376195%_
                                              _%b376318%_
                                              _%a376317%_)))
                                        (if _%$e376326%_
                                            _%$e376326%_
                                            (let ((__tmp387603
                                                   (cons _%a376317%_
                                                         (cons _%b376318%_
                                                               '()))))
                                              (##fast-call
                                               gxc#union-type
                                               __tmp387603))))))
                                (let ()
                                  (##fast-call
                                   gxc#greatest-common-type
                                   _%stx376195%_
                                   _%a376317%_
                                   _%b376318%_)))
                            '#f)
                        '#f)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g376217376238%_
                                                       _%$%g376218376241%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g376217376238%_
                                               _%$%g376218376241%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g376217376238%_
                                       _%$%g376218376241%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g376217376238%_ _%$%g376218376241%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g376217376238%_ _%$%g376218376241%_))))))
        (declare (not safe))
        (_%$%g376216376329%_ _%stx376195%_))))
  (define gxc#conditional-operand-type
    (lambda (_%self376171%_ _%stx376172%_ _%facts376173%_)
      (let ((_%self376182%_ _%self376171%_))
        (gxc#__conditional-operand-type
         _%self376182%_
         _%stx376172%_
         _%facts376173%_))))
  (define gxc#result-operand-type
    (lambda (_%context376091%_ _%expr376092%_)
      (let* ((_%type376094%_
              (let ()
                (##fast-call gxc#apply-basic-expression-type _%expr376092%_)))
             (_%__stx386916386917%_ _%expr376092%_)
             (_%$%g376097376113%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx386916386917%_)))))
        (let ((_%__kont386918386919%_
               (lambda (_%$%g376099376149%_)
                 (let ((_%$e376165%_
                        (gxc#result-lambda-type
                         _%context376091%_
                         (let ()
                           (##fast-call
                            gxc#procedure-operand-type
                            _%expr376092%_
                            _%type376094%_))
                         _%$%g376099376149%_)))
                   (if _%$e376165%_ _%$e376165%_ _%type376094%_))))
              (_%__kont386920386921%_ (lambda () _%type376094%_)))
          (if (let () (##fast-call gx#stx-pair? _%__stx386916386917%_))
              (let ((_%$%e376100376125%_
                     (let () (##fast-call gx#stx-e _%__stx386916386917%_))))
                (let ((_%$%tl376102376130%_ (##cdr _%$%e376100376125%_))
                      (_%$%hd376101376128%_ (##car _%$%e376100376125%_)))
                  (if (let ()
                        (##fast-call gx#identifier? _%$%hd376101376128%_))
                      (if (let ()
                            (##fast-call
                             gx#stx-eq?
                             '%#lambda
                             _%$%hd376101376128%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl376102376130%_))
                              (let ((_%$%e376103376133%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl376102376130%_))))
                                (let ((_%$%tl376105376138%_
                                       (##cdr _%$%e376103376133%_))
                                      (_%$%hd376104376136%_
                                       (##car _%$%e376103376133%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl376105376138%_))
                                      (let ((_%$%e376106376141%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl376105376138%_))))
                                        (let ((_%$%tl376108376146%_
                                               (##cdr _%$%e376106376141%_))
                                              (_%$%hd376107376144%_
                                               (##car _%$%e376106376141%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl376108376146%_))
                                              (_%__kont386918386919%_
                                               _%$%hd376107376144%_)
                                              (_%__kont386920386921%_))))
                                      (_%__kont386920386921%_))))
                              (_%__kont386920386921%_))
                          (_%__kont386920386921%_))
                      (_%__kont386920386921%_))))
              (_%__kont386920386921%_))))))
  (define gxc#__result-ascription-call%
    (lambda (_%self375968%_ _%stx375969%_)
      (let* ((_%self375978%_ _%self375968%_)
             (_%__stx386948386949%_ _%stx375969%_)
             (_%$%g375991376011%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx386948386949%_)))))
        (let ((_%__kont386950386951%_
               (lambda (_%$%g375993376055%_ _%$%g375994376056%_)
                 (let ((_%$e376078%_
                        (let ((__tmp387604
                               (lambda (_%$%g376073376075%_)
                                 (gxc#result-operand-type
                                  (##unchecked-structure-ref
                                   _%self375978%_
                                   '1
                                   '#f
                                   '#f)
                                  _%$%g376073376075%_))))
                          (##fast-call
                           gxc#declared-call-result__%
                           _%$%g375994376056%_
                           _%$%g375993376055%_
                           __tmp387604))))
                   (if _%$e376078%_
                       _%$e376078%_
                       (let ((_%$e376085%_
                              (if (let ()
                                    (##fast-call
                                     gxc#mutable-binding?
                                     _%$%g375994376056%_))
                                  '#f
                                  (let ((__tmp387605
                                         (lambda (_%$%g376080376082%_)
                                           (gxc#path-operand-type
                                            (##unchecked-structure-ref
                                             _%self375978%_
                                             '1
                                             '#f
                                             '#f)
                                            _%$%g376080376082%_
                                            '()))))
                                    (##fast-call
                                     gxc#apply-call-result-rule__%
                                     _%stx375969%_
                                     _%$%g375994376056%_
                                     _%$%g375993376055%_
                                     __tmp387605)))))
                         (if _%$e376085%_
                             _%$e376085%_
                             (let ()
                               (##fast-call
                                gxc#fresh-operand-type
                                _%$%g375994376056%_
                                _%$%g375993376055%_
                                gxc#soft-operand-type))))))))
              (_%__kont386952386953%_ (lambda () '#f)))
          (if (let () (##fast-call gx#stx-pair? _%__stx386948386949%_))
              (let ((_%$%e375995376023%_
                     (let () (##fast-call gx#stx-e _%__stx386948386949%_))))
                (let ((_%$%tl375997376028%_ (##cdr _%$%e375995376023%_))
                      (_%$%hd375996376026%_ (##car _%$%e375995376023%_)))
                  (if (let () (##fast-call gx#stx-pair? _%$%tl375997376028%_))
                      (let ((_%$%e375998376031%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl375997376028%_))))
                        (let ((_%$%tl376000376036%_
                               (##cdr _%$%e375998376031%_))
                              (_%$%hd375999376034%_
                               (##car _%$%e375998376031%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%hd375999376034%_))
                              (let ((_%$%e376001376039%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%hd375999376034%_))))
                                (let ((_%$%tl376003376044%_
                                       (##cdr _%$%e376001376039%_))
                                      (_%$%hd376002376042%_
                                       (##car _%$%e376001376039%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd376002376042%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#ref
                                             _%$%hd376002376042%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl376003376044%_))
                                              (let ((_%$%e376004376047%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl376003376044%_))))
                                                (let ((_%$%tl376006376052%_
                                                       (##cdr _%$%e376004376047%_))
                                                      (_%$%hd376005376050%_
                                                       (##car _%$%e376004376047%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl376006376052%_))
                                                      (_%__kont386950386951%_
                                                       _%$%tl376000376036%_
                                                       _%$%hd376005376050%_)
                                                      (_%__kont386952386953%_))))
                                              (_%__kont386952386953%_))
                                          (_%__kont386952386953%_))
                                      (_%__kont386952386953%_))))
                              (_%__kont386952386953%_))))
                      (_%__kont386952386953%_))))
              (_%__kont386952386953%_))))))
  (define gxc#result-ascription-call%
    (lambda (_%self375946%_ _%stx375947%_)
      (let ((_%self375956%_ _%self375946%_))
        (gxc#__result-ascription-call% _%self375956%_ _%stx375947%_))))
  (define gxc#__result-ascription-annotation%
    (lambda (_%self375730%_ _%stx375731%_)
      (let* ((_%self375740%_ _%self375730%_)
             (_%__stx386986386987%_ _%stx375731%_)
             (_%$%g375754375796%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx386986386987%_)))))
        (let ((_%__kont386988386989%_
               (lambda (_%$%g375756375930%_)
                 (gxc#loop-construction-type__0
                  (##unchecked-structure-ref _%self375740%_ '1 '#f '#f)
                  _%$%g375756375930%_)))
              (_%__kont386990386991%_
               (lambda (_%$%g375766375884%_)
                 (let ((__tmp387606
                        (cons (let ()
                                (##fast-call gx#datum->syntax__0 '#f '@type))
                              (cons _%$%g375766375884%_ '()))))
                   (##fast-call
                    gxc#basic-expression-type-annotation-typedecl
                    _%stx375731%_
                    __tmp387606))))
              (_%__kont386992386993%_
               (lambda (_%$%g375782375825%_)
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self375740%_
                    _%$%g375782375825%_)))))
          (let* ((_%__match387067387068%_
                  (lambda (_%$%e375783375801%_
                           _%$%hd375784375804%_
                           _%$%tl375785375806%_
                           _%$%e375786375809%_
                           _%$%hd375787375812%_
                           _%$%tl375788375814%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl375788375814%_))
                        (let ((_%$%e375789375817%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl375788375814%_))))
                          (let ((_%$%tl375791375822%_
                                 (##cdr _%$%e375789375817%_))
                                (_%$%hd375790375820%_
                                 (##car _%$%e375789375817%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl375791375822%_))
                                (_%__kont386992386993%_ _%$%hd375790375820%_)
                                (let ()
                                  (declare (not safe))
                                  (_%$%g375754375796%_)))))
                        (let () (declare (not safe)) (_%$%g375754375796%_)))))
                 (_%__match387029387030%_
                  (lambda (_%$%e375767375844%_
                           _%$%hd375768375847%_
                           _%$%tl375769375849%_
                           _%$%e375770375852%_
                           _%$%hd375771375855%_
                           _%$%tl375772375857%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd375771375855%_))
                        (let ((_%$%e375773375860%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd375771375855%_))))
                          (let ((_%$%tl375775375865%_
                                 (##cdr _%$%e375773375860%_))
                                (_%$%hd375774375863%_
                                 (##car _%$%e375773375860%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#identifier?
                                   _%$%hd375774375863%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '@type
                                       _%$%hd375774375863%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl375775375865%_))
                                        (let ((_%$%e375776375868%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl375775375865%_))))
                                          (let ((_%$%tl375778375873%_
                                                 (##cdr _%$%e375776375868%_))
                                                (_%$%hd375777375871%_
                                                 (##car _%$%e375776375868%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl375778375873%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl375772375857%_))
                                                    (let ((_%$%e375779375876%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl375772375857%_))))
                                                      (let ((_%$%tl375781375881%_
                                                             (##cdr _%$%e375779375876%_))
                                                            (_%$%hd375780375879%_
                                                             (##car _%$%e375779375876%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl375781375881%_))
                                                            (_%__kont386990386991%_
                                                             _%$%hd375777375871%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%g375754375796%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g375754375796%_)))
                                                (_%__match387067387068%_
                                                 _%$%e375767375844%_
                                                 _%$%hd375768375847%_
                                                 _%$%tl375769375849%_
                                                 _%$%e375770375852%_
                                                 _%$%hd375771375855%_
                                                 _%$%tl375772375857%_))))
                                        (_%__match387067387068%_
                                         _%$%e375767375844%_
                                         _%$%hd375768375847%_
                                         _%$%tl375769375849%_
                                         _%$%e375770375852%_
                                         _%$%hd375771375855%_
                                         _%$%tl375772375857%_))
                                    (_%__match387067387068%_
                                     _%$%e375767375844%_
                                     _%$%hd375768375847%_
                                     _%$%tl375769375849%_
                                     _%$%e375770375852%_
                                     _%$%hd375771375855%_
                                     _%$%tl375772375857%_))
                                (_%__match387067387068%_
                                 _%$%e375767375844%_
                                 _%$%hd375768375847%_
                                 _%$%tl375769375849%_
                                 _%$%e375770375852%_
                                 _%$%hd375771375855%_
                                 _%$%tl375772375857%_))))
                        (_%__match387067387068%_
                         _%$%e375767375844%_
                         _%$%hd375768375847%_
                         _%$%tl375769375849%_
                         _%$%e375770375852%_
                         _%$%hd375771375855%_
                         _%$%tl375772375857%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx386986386987%_))
                (let ((_%$%e375757375906%_
                       (let () (##fast-call gx#stx-e _%__stx386986386987%_))))
                  (let ((_%$%tl375759375911%_ (##cdr _%$%e375757375906%_))
                        (_%$%hd375758375909%_ (##car _%$%e375757375906%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl375759375911%_))
                        (let ((_%$%e375760375914%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl375759375911%_))))
                          (let ((_%$%tl375762375919%_
                                 (##cdr _%$%e375760375914%_))
                                (_%$%hd375761375917%_
                                 (##car _%$%e375760375914%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#identifier?
                                   _%$%hd375761375917%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '@loop
                                       _%$%hd375761375917%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl375762375919%_))
                                        (let ((_%$%e375763375922%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl375762375919%_))))
                                          (let ((_%$%tl375765375927%_
                                                 (##cdr _%$%e375763375922%_))
                                                (_%$%hd375764375925%_
                                                 (##car _%$%e375763375922%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl375765375927%_))
                                                (_%__kont386988386989%_
                                                 _%$%hd375764375925%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g375754375796%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g375754375796%_)))
                                    (_%__match387067387068%_
                                     _%$%e375757375906%_
                                     _%$%hd375758375909%_
                                     _%$%tl375759375911%_
                                     _%$%e375760375914%_
                                     _%$%hd375761375917%_
                                     _%$%tl375762375919%_))
                                (_%__match387029387030%_
                                 _%$%e375757375906%_
                                 _%$%hd375758375909%_
                                 _%$%tl375759375911%_
                                 _%$%e375760375914%_
                                 _%$%hd375761375917%_
                                 _%$%tl375762375919%_))))
                        (let () (declare (not safe)) (_%$%g375754375796%_)))))
                (let () (declare (not safe)) (_%$%g375754375796%_))))))))
  (define gxc#result-ascription-annotation%
    (lambda (_%self375708%_ _%stx375709%_)
      (let ((_%self375718%_ _%self375708%_))
        (gxc#__result-ascription-annotation% _%self375718%_ _%stx375709%_))))
  (define gxc#__proof-operand-context
    (lambda (_%self375621%_ _%operands375622%_)
      (let* ((_%self375631%_ _%self375621%_)
             (_%entry375646%_
              (let ((_%$e375643%_
                     (let ()
                       (##fast-call
                        unchecked-slot-ref
                        _%self375631%_
                        'facts))))
                (if _%$e375643%_ _%$e375643%_ '())))
             (_%facts375664%_
              (if (let ()
                    (##fast-call
                     andmap__0
                     gxc#atomic-operand?
                     _%operands375622%_))
                  _%entry375646%_
                  (let* ((_%context375648%_ _%self375631%_)
                         (_%facts375651%_ _%entry375646%_)
                         (_%context375655%_ _%context375648%_))
                    (gxc#__before-opaque-operation
                     _%context375655%_
                     _%facts375651%_))))
             (_%self375667%_ _%self375631%_)
             (_%facts375698%_
              (let ((__tmp387609
                     (let ()
                       (##fast-call
                        unchecked-slot-ref
                        _%self375631%_
                        'effects)))
                    (__tmp387607
                     (lambda (_%policy375670%_)
                       (let ((__tmp387608
                              (lambda (_%$%g375671375673%_)
                                (let* ((_%stx375676%_ _%$%g375671375673%_)
                                       (_%policy375679%_ _%policy375670%_)
                                       (_%policy375686%_
                                        (let ((_%val375683%_ _%policy375679%_))
                                          (if (##structure-direct-instance-of?
                                               _%val375683%_
                                               'gxc#proof-effect::t)
                                              _%val375683%_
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
                                                   _%val375683%_))
                                                '#!void)))))
                                  (##fast-call
                                   gxc#__apply-mentions-effect__%
                                   '#f
                                   _%policy375686%_
                                   _%stx375676%_)))))
                         (##fast-call
                          ormap__0
                          __tmp387608
                          _%operands375622%_)))))
                (##fast-call
                 gxc#invalidate-proof-facts
                 _%facts375664%_
                 __tmp387609
                 __tmp387607)))
             (_%self375702%_ _%self375667%_))
        (gxc#__with-proof-facts _%self375702%_ _%facts375698%_))))
  (define gxc#proof-operand-context
    (lambda (_%self375599%_ _%operands375600%_)
      (let ((_%self375609%_ _%self375599%_))
        (gxc#__proof-operand-context _%self375609%_ _%operands375600%_))))
  (define gxc#path-reference-type
    (lambda (_%id375502%_ _%facts375503%_ _%nominal?375504%_)
      (let ((_%$%name375505375507%_
             (let () (##fast-call gxc#proof-reference _%id375502%_))))
        (if _%$%name375505375507%_
            (let* ((_%name375509%_ _%$%name375505375507%_)
                   (_%source375511%_
                    (let ()
                      (##fast-call
                       gxc#proof-alias
                       _%name375509%_
                       _%facts375503%_)))
                   (__tmp387610
                    (lambda (_%p375513%_)
                      (let* ((_%$%g375514375534%_
                              (##direct-structure-ref
                               _%p375513%_
                               '1
                               gxc#inference-proof::t
                               '#f))
                             (_%$%else375517375542%_ (lambda () '#f)))
                        (let ((_%$%K375526375577%_
                               (lambda (_%type375574%_ _%id375575%_)
                                 (if (eq? _%id375575%_ _%source375511%_)
                                     _%type375574%_
                                     '#f)))
                              (_%$%K375519375549%_
                               (lambda (_%type375546%_ _%id375547%_)
                                 (if _%nominal?375504%_
                                     (if (eq? _%id375547%_ _%source375511%_)
                                         _%type375546%_
                                         '#f)
                                     '#f))))
                          (if (pair? _%$%g375514375534%_)
                              (let ((_%$%tl375528375582%_
                                     (##cdr _%$%g375514375534%_))
                                    (_%$%hd375527375580%_
                                     (##car _%$%g375514375534%_)))
                                (if (##eq? _%$%hd375527375580%_ 'product-shape)
                                    (if (pair? _%$%tl375528375582%_)
                                        (let ((_%$%tl375530375587%_
                                               (##cdr _%$%tl375528375582%_))
                                              (_%$%hd375529375585%_
                                               (##car _%$%tl375528375582%_)))
                                          (if (pair? _%$%tl375530375587%_)
                                              (let ((_%$%tl375532375594%_
                                                     (##cdr _%$%tl375530375587%_))
                                                    (_%$%hd375531375592%_
                                                     (##car _%$%tl375530375587%_)))
                                                (if (null? _%$%tl375532375594%_)
                                                    (let ((_%id375590%_
                                                           _%$%hd375529375585%_)
                                                          (_%type375597%_
                                                           _%$%hd375531375592%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%K375526375577%_
                                                         _%type375597%_
                                                         _%id375590%_)))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else375517375542%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else375517375542%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else375517375542%_)))
                                    (if (##eq? _%$%hd375527375580%_
                                               'nominal-type)
                                        (if (pair? _%$%tl375528375582%_)
                                            (let ((_%$%tl375523375559%_
                                                   (##cdr _%$%tl375528375582%_))
                                                  (_%$%hd375522375557%_
                                                   (##car _%$%tl375528375582%_)))
                                              (if (pair? _%$%tl375523375559%_)
                                                  (let ((_%$%tl375525375566%_
                                                         (##cdr _%$%tl375523375559%_))
                                                        (_%$%hd375524375564%_
                                                         (##car _%$%tl375523375559%_)))
                                                    (if (null? _%$%tl375525375566%_)
                                                        (let ((_%id375562%_
                                                               _%$%hd375522375557%_)
                                                              (_%type375569%_
                                                               _%$%hd375524375564%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%K375519375549%_
                                                             _%type375569%_
                                                             _%id375562%_)))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%else375517375542%_))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else375517375542%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else375517375542%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else375517375542%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%else375517375542%_))))))))
              (##fast-call ormap__0 __tmp387610 _%facts375503%_))
            '#f))))
  (define gxc#projected-shape
    (lambda (_%expr375318%_ _%facts375319%_)
      (let* ((_%__stx387137387138%_ _%expr375318%_)
             (_%$%g375322375345%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx387137387138%_)))))
        (let ((_%__kont387139387140%_
               (lambda (_%$%g375324375397%_ _%$%g375325375398%_)
                 (let ((_%$%name375417375419%_
                        (let ()
                          (##fast-call
                           gxc#proof-operator
                           _%$%g375325375398%_))))
                   (if _%$%name375417375419%_
                       (let* ((_%name375421%_ _%$%name375417375419%_)
                              (_%$%decl375422375424%_
                               (let ()
                                 (##fast-call
                                  gxc#structural-rule
                                  _%name375421%_
                                  'project-path))))
                         (if _%$%decl375422375424%_
                             (let* ((_%decl375426%_ _%$%decl375422375424%_)
                                    (_%$%source375427375491%_
                                     (let* ((_%__stx387111387112%_
                                             _%$%g375324375397%_)
                                            (_%$%g375430375443%_
                                             (lambda ()
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%__stx387111387112%_)))))
                                       (let ((_%__kont387113387114%_
                                              (lambda (_%$%g375432375471%_)
                                                (gxc#path-reference-type
                                                 _%$%g375432375471%_
                                                 _%facts375319%_
                                                 '#f)))
                                             (_%__kont387115387116%_
                                              (lambda ()
                                                (gxc#projected-shape
                                                 _%$%g375324375397%_
                                                 _%facts375319%_))))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%__stx387111387112%_))
                                             (let ((_%$%e375433375455%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%__stx387111387112%_))))
                                               (let ((_%$%tl375435375460%_
                                                      (##cdr _%$%e375433375455%_))
                                                     (_%$%hd375434375458%_
                                                      (##car _%$%e375433375455%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#identifier?
                                                        _%$%hd375434375458%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-eq?
                                                            '%#ref
                                                            _%$%hd375434375458%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl375435375460%_))
                                                             (let ((_%$%e375436375463%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl375435375460%_))))
                       (let ((_%$%tl375438375468%_ (##cdr _%$%e375436375463%_))
                             (_%$%hd375437375466%_
                              (##car _%$%e375436375463%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl375438375468%_))
                             (_%__kont387113387114%_ _%$%hd375437375466%_)
                             (_%__kont387115387116%_))))
                     (_%__kont387115387116%_))
                 (_%__kont387115387116%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont387115387116%_))))
                                             (_%__kont387115387116%_))))))
                               (if _%$%source375427375491%_
                                   (let* ((_%source375493%_
                                           _%$%source375427375491%_)
                                          (__tmp387611
                                           (lambda (_%result375496%_
                                                    _%_375497%_)
                                             _%result375496%_)))
                                     (##fast-call
                                      gxc#project-path
                                      _%$%g375325375398%_
                                      _%decl375426%_
                                      _%source375493%_
                                      __tmp387611))
                                   '#f))
                             '#f))
                       '#f))))
              (_%__kont387141387142%_ (lambda () '#f)))
          (if (let () (##fast-call gx#stx-pair? _%__stx387137387138%_))
              (let ((_%$%e375326375357%_
                     (let () (##fast-call gx#stx-e _%__stx387137387138%_))))
                (let ((_%$%tl375328375362%_ (##cdr _%$%e375326375357%_))
                      (_%$%hd375327375360%_ (##car _%$%e375326375357%_)))
                  (if (let ()
                        (##fast-call gx#identifier? _%$%hd375327375360%_))
                      (if (let ()
                            (##fast-call
                             gx#stx-eq?
                             '%#call
                             _%$%hd375327375360%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl375328375362%_))
                              (let ((_%$%e375329375365%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl375328375362%_))))
                                (let ((_%$%tl375331375370%_
                                       (##cdr _%$%e375329375365%_))
                                      (_%$%hd375330375368%_
                                       (##car _%$%e375329375365%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%hd375330375368%_))
                                      (let ((_%$%e375332375373%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%hd375330375368%_))))
                                        (let ((_%$%tl375334375378%_
                                               (##cdr _%$%e375332375373%_))
                                              (_%$%hd375333375376%_
                                               (##car _%$%e375332375373%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#identifier?
                                                 _%$%hd375333375376%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-eq?
                                                     '%#ref
                                                     _%$%hd375333375376%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl375334375378%_))
                                                      (let ((_%$%e375335375381%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl375334375378%_))))
                                                        (let ((_%$%tl375337375386%_
                                                               (##cdr _%$%e375335375381%_))
                                                              (_%$%hd375336375384%_
                                                               (##car _%$%e375335375381%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl375337375386%_))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl375331375370%_))
                          (let ((_%$%e375338375389%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl375331375370%_))))
                            (let ((_%$%tl375340375394%_
                                   (##cdr _%$%e375338375389%_))
                                  (_%$%hd375339375392%_
                                   (##car _%$%e375338375389%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl375340375394%_))
                                  (_%__kont387139387140%_
                                   _%$%hd375339375392%_
                                   _%$%hd375336375384%_)
                                  (_%__kont387141387142%_))))
                          (_%__kont387141387142%_))
                      (_%__kont387141387142%_))))
              (_%__kont387141387142%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont387141387142%_))
                                              (_%__kont387141387142%_))))
                                      (_%__kont387141387142%_))))
                              (_%__kont387141387142%_))
                          (_%__kont387141387142%_))
                      (_%__kont387141387142%_))))
              (_%__kont387141387142%_))))))
  (define gxc#bind-projection
    (lambda (_%id375290%_ _%rhs375291%_ _%facts375292%_)
      (let ((_%$e375315%_
             (let ((_%$%_375293375295%_ (pair? _%facts375292%_)))
               (if _%$%_375293375295%_
                   (let* ((_%_375297%_ _%$%_375293375295%_)
                          (_%$%shape375298375300%_
                           (gxc#projected-shape
                            _%rhs375291%_
                            _%facts375292%_)))
                     (if _%$%shape375298375300%_
                         (let* ((_%shape375302%_ _%$%shape375298375300%_)
                                (_%$%_375303375305%_
                                 (let ()
                                   (##fast-call
                                    gxc#structural-type?
                                    _%shape375302%_))))
                           (if _%$%_375303375305%_
                               (let* ((_%_375307%_ _%$%_375303375305%_)
                                      (_%$%name375308375310%_
                                       (let ()
                                         (##fast-call
                                          gxc#proof-reference
                                          _%id375290%_))))
                                 (if _%$%name375308375310%_
                                     (let* ((_%name375312%_
                                             _%$%name375308375310%_)
                                            (__tmp387612
                                             (cons 'product-shape
                                                   (cons _%name375312%_
                                                         (cons _%shape375302%_
                                                               '())))))
                                       (##fast-call
                                        gxc#observe
                                        __tmp387612
                                        _%rhs375291%_
                                        _%facts375292%_))
                                     '#f))
                               '#f))
                         '#f))
                   '#f))))
        (if _%$e375315%_ _%$e375315%_ _%facts375292%_))))
  (define gxc#projection-operand-type
    (lambda (_%self375211%_ _%expr375212%_ _%facts375213%_)
      (let* ((_%type375215%_
              (gxc#path-operand-type
               _%self375211%_
               _%expr375212%_
               _%facts375213%_))
             (_%$e375287%_
              (if (##structure-instance-of? _%type375215%_ 'gxc#!class::t)
                  (let* ((_%__stx387187387188%_ _%expr375212%_)
                         (_%$%g375218375231%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx387187387188%_)))))
                    (let ((_%__kont387189387190%_
                           (lambda (_%$%g375220375259%_)
                             (let ((_%$%shape375272375274%_
                                    (gxc#path-reference-type
                                     _%$%g375220375259%_
                                     _%facts375213%_
                                     '#f)))
                               (if _%$%shape375272375274%_
                                   (let* ((_%shape375276%_
                                           _%$%shape375272375274%_)
                                          (_%$%group375277375279%_
                                           (let ()
                                             (##fast-call
                                              gxc#nonempty-spine-type
                                              _%expr375212%_
                                              _%shape375276%_))))
                                     (if _%$%group375277375279%_
                                         (let ((_%group375281%_
                                                _%$%group375277375279%_))
                                           (if (let ((__tmp387613
                                                      (##unchecked-structure-ref
                                                       _%group375281%_
                                                       '3
                                                       '#f
                                                       '#f)))
                                                 (##fast-call
                                                  gxc#!type-subtype?
                                                  _%type375215%_
                                                  __tmp387613))
                                               _%group375281%_
                                               '#f))
                                         '#f))
                                   '#f))))
                          (_%__kont387191387192%_ (lambda () '#f)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%__stx387187387188%_))
                          (let ((_%$%e375221375243%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%__stx387187387188%_))))
                            (let ((_%$%tl375223375248%_
                                   (##cdr _%$%e375221375243%_))
                                  (_%$%hd375222375246%_
                                   (##car _%$%e375221375243%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd375222375246%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#ref
                                         _%$%hd375222375246%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl375223375248%_))
                                          (let ((_%$%e375224375251%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl375223375248%_))))
                                            (let ((_%$%tl375226375256%_
                                                   (##cdr _%$%e375224375251%_))
                                                  (_%$%hd375225375254%_
                                                   (##car _%$%e375224375251%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl375226375256%_))
                                                  (_%__kont387189387190%_
                                                   _%$%hd375225375254%_)
                                                  (_%__kont387191387192%_))))
                                          (_%__kont387191387192%_))
                                      (_%__kont387191387192%_))
                                  (_%__kont387191387192%_))))
                          (_%__kont387191387192%_))))
                  '#f)))
        (if _%$e375287%_ _%$e375287%_ _%type375215%_))))
  (define gxc#path-operand-type
    (lambda (_%self375036%_ _%expr375037%_ _%facts375038%_)
      (let* ((_%__stx387213387214%_ _%expr375037%_)
             (_%$%g375043375069%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx387213387214%_)))))
        (let ((_%__kont387215387216%_
               (lambda (_%$%g375045375192%_)
                 (let ((_%$e375205%_
                        (gxc#loop-construction-type__0
                         _%self375036%_
                         _%$%g375045375192%_)))
                   (if _%$e375205%_
                       _%$e375205%_
                       (let ()
                         (##fast-call
                          gxc#soft-operand-type__0
                          _%expr375037%_))))))
              (_%__kont387217387218%_
               (lambda ()
                 (let* ((_%self375139%_ _%self375036%_)
                        (_%stx375142%_ _%expr375037%_)
                        (_%facts375145%_ _%facts375038%_)
                        (_%self375149%_ _%self375139%_))
                   (gxc#__conditional-operand-type
                    _%self375149%_
                    _%stx375142%_
                    _%facts375145%_))))
              (_%__kont387219387220%_
               (lambda (_%$%g375058375108%_)
                 (let ((_%$e375121%_
                        (gxc#path-reference-type
                         _%$%g375058375108%_
                         _%facts375038%_
                         '#t)))
                   (if _%$e375121%_
                       _%$e375121%_
                       (let ()
                         (##fast-call
                          gxc#soft-operand-type__0
                          _%expr375037%_))))))
              (_%__kont387221387222%_
               (lambda ()
                 (let ((_%$e375084%_
                        (let ((__tmp387615
                               (lambda (_%$%g375075375077%_)
                                 (gxc#path-operand-type
                                  _%self375036%_
                                  _%$%g375075375077%_
                                  _%facts375038%_)))
                              (__tmp387614
                               (lambda (_%$%g375079375081%_)
                                 (gxc#result-operand-type
                                  _%self375036%_
                                  _%$%g375079375081%_))))
                          (##fast-call
                           gxc#soft-operand-type__%
                           _%expr375037%_
                           __tmp387615
                           __tmp387614))))
                   (if _%$e375084%_
                       _%$e375084%_
                       (gxc#apply-result-ascription__%
                        '#f
                        _%self375036%_
                        _%expr375037%_))))))
          (let* ((_%__match387268387269%_
                  (lambda (_%$%e375059375092%_
                           _%$%hd375060375095%_
                           _%$%tl375061375097%_)
                    (if (let ()
                          (##fast-call gx#stx-eq? '%#ref _%$%hd375060375095%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl375061375097%_))
                            (let ((_%$%e375062375100%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl375061375097%_))))
                              (let ((_%$%tl375064375105%_
                                     (##cdr _%$%e375062375100%_))
                                    (_%$%hd375063375103%_
                                     (##car _%$%e375062375100%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl375064375105%_))
                                    (_%__kont387219387220%_
                                     _%$%hd375063375103%_)
                                    (_%__kont387221387222%_))))
                            (_%__kont387221387222%_))
                        (_%__kont387221387222%_))))
                 (_%__match387258387259%_
                  (lambda (_%$%e375055375129%_
                           _%$%hd375056375132%_
                           _%$%tl375057375134%_)
                    (if (let ()
                          (##fast-call gx#stx-eq? '%#if _%$%hd375056375132%_))
                        (_%__kont387217387218%_)
                        (_%__match387268387269%_
                         _%$%e375055375129%_
                         _%$%hd375056375132%_
                         _%$%tl375057375134%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx387213387214%_))
                (let ((_%$%e375046375168%_
                       (let () (##fast-call gx#stx-e _%__stx387213387214%_))))
                  (let ((_%$%tl375048375173%_ (##cdr _%$%e375046375168%_))
                        (_%$%hd375047375171%_ (##car _%$%e375046375168%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd375047375171%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#begin-annotation
                               _%$%hd375047375171%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl375048375173%_))
                                (let ((_%$%e375049375176%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl375048375173%_))))
                                  (let ((_%$%tl375051375181%_
                                         (##cdr _%$%e375049375176%_))
                                        (_%$%hd375050375179%_
                                         (##car _%$%e375049375176%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd375050375179%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@loop
                                               _%$%hd375050375179%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl375051375181%_))
                                                (let ((_%$%e375052375184%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl375051375181%_))))
                                                  (let ((_%$%tl375054375189%_
                                                         (##cdr _%$%e375052375184%_))
                                                        (_%$%hd375053375187%_
                                                         (##car _%$%e375052375184%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl375054375189%_))
                                                        (_%__kont387215387216%_
                                                         _%$%hd375053375187%_)
                                                        (_%__kont387221387222%_))))
                                                (_%__kont387221387222%_))
                                            (_%__kont387221387222%_))
                                        (_%__kont387221387222%_))))
                                (_%__kont387221387222%_))
                            (_%__match387258387259%_
                             _%$%e375046375168%_
                             _%$%hd375047375171%_
                             _%$%tl375048375173%_))
                        (_%__kont387221387222%_))))
                (_%__kont387221387222%_))))))))
