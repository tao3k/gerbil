(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#arithmetic-entry::t
    (let ((__tmp414529 (list))
          (__tmp414528
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#arithmetic-entry::t
       'arithmetic-entry
       __tmp414529
       '(operator minimum maximum domain direct guarded result obligation)
       __tmp414528
       '#f)))
  (define gxc#arithmetic-entry?
    (let () (##fast-call __make-class-predicate gxc#arithmetic-entry::t)))
  (define gxc#arithmetic-entry-operator
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-entry::t
       'operator)))
  (define gxc#arithmetic-entry-minimum
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-entry::t
       'minimum)))
  (define gxc#arithmetic-entry-maximum
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-entry::t
       'maximum)))
  (define gxc#arithmetic-entry-domain
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-entry::t
       'domain)))
  (define gxc#arithmetic-entry-direct
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-entry::t
       'direct)))
  (define gxc#arithmetic-entry-guarded
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-entry::t
       'guarded)))
  (define gxc#arithmetic-entry-result
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-entry::t
       'result)))
  (define gxc#arithmetic-entry-obligation
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-entry::t
       'obligation)))
  (define gxc#arithmetic-entry-unchecked-operator-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#arithmetic-entry::t
       'operator)))
  (define gxc#arithmetic-entry-unchecked-minimum-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#arithmetic-entry::t
       'minimum)))
  (define gxc#arithmetic-entry-unchecked-maximum-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#arithmetic-entry::t
       'maximum)))
  (define gxc#arithmetic-entry-unchecked-domain-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#arithmetic-entry::t 'domain)))
  (define gxc#arithmetic-entry-unchecked-direct-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#arithmetic-entry::t 'direct)))
  (define gxc#arithmetic-entry-unchecked-guarded-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#arithmetic-entry::t
       'guarded)))
  (define gxc#arithmetic-entry-unchecked-result-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#arithmetic-entry::t 'result)))
  (define gxc#arithmetic-entry-unchecked-obligation-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#arithmetic-entry::t
       'obligation)))
  (define gxc#&arithmetic-entry-operator
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-entry::t
       'operator)))
  (define gxc#&arithmetic-entry-minimum
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-entry::t
       'minimum)))
  (define gxc#&arithmetic-entry-maximum
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-entry::t
       'maximum)))
  (define gxc#&arithmetic-entry-domain
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-entry::t
       'domain)))
  (define gxc#&arithmetic-entry-direct
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-entry::t
       'direct)))
  (define gxc#&arithmetic-entry-guarded
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-entry::t
       'guarded)))
  (define gxc#&arithmetic-entry-result
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-entry::t
       'result)))
  (define gxc#&arithmetic-entry-obligation
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-entry::t
       'obligation)))
  (define gxc#&arithmetic-entry-unchecked-operator-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-entry::t
       'operator)))
  (define gxc#&arithmetic-entry-unchecked-minimum-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-entry::t
       'minimum)))
  (define gxc#&arithmetic-entry-unchecked-maximum-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-entry::t
       'maximum)))
  (define gxc#&arithmetic-entry-unchecked-domain-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-entry::t
       'domain)))
  (define gxc#&arithmetic-entry-unchecked-direct-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-entry::t
       'direct)))
  (define gxc#&arithmetic-entry-unchecked-guarded-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-entry::t
       'guarded)))
  (define gxc#&arithmetic-entry-unchecked-result-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-entry::t
       'result)))
  (define gxc#&arithmetic-entry-unchecked-obligation-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-entry::t
       'obligation)))
  (define gxc#__make-arithmetic-entry
    (lambda (_%operator413933%_
             _%minimum413934%_
             _%maximum413935%_
             _%domain413936%_
             _%direct413937%_
             _%guarded413938%_
             _%result413939%_
             _%obligation413940%_)
      (let* ((_%operator413949%_ _%operator413933%_)
             (_%minimum413954%_ _%minimum413934%_)
             (_%maximum413957%_ _%maximum413935%_)
             (_%domain413960%_ _%domain413936%_)
             (_%direct413963%_ _%direct413937%_)
             (_%guarded413966%_ _%guarded413938%_)
             (_%result413969%_ _%result413939%_)
             (_%obligation413972%_ _%obligation413940%_))
        (##structure
         gxc#arithmetic-entry::t
         _%operator413949%_
         _%minimum413954%_
         _%maximum413957%_
         _%domain413960%_
         _%direct413963%_
         _%guarded413966%_
         _%result413969%_
         _%obligation413972%_))))
  (define gxc#make-arithmetic-entry
    (lambda (_%operator413845%_
             _%minimum413846%_
             _%maximum413847%_
             _%domain413848%_
             _%direct413849%_
             _%guarded413850%_
             _%result413851%_
             _%obligation413852%_)
      (let* ((_%operator413864%_
              (let ((_%val413861%_ _%operator413845%_))
                (if (symbol? _%val413861%_)
                    _%val413861%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val413861%_))
                      '#!void))))
             (_%minimum413872%_
              (let ((_%val413869%_ _%minimum413846%_))
                (if (fixnum? _%val413869%_)
                    _%val413869%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val413869%_))
                      '#!void))))
             (_%maximum413883%_
              (let ((_%val413875%_ _%maximum413847%_))
                (if (or (not _%val413875%_) (fixnum? _%val413875%_))
                    _%val413875%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         'value:
                         _%val413875%_))
                      '#!void))))
             (_%domain413889%_
              (let ((_%val413886%_ _%domain413848%_))
                (if (symbol? _%val413886%_)
                    _%val413886%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val413886%_))
                      '#!void))))
             (_%direct413895%_
              (let ((_%val413892%_ _%direct413849%_))
                (if (symbol? _%val413892%_)
                    _%val413892%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val413892%_))
                      '#!void))))
             (_%guarded413906%_
              (let ((_%val413898%_ _%guarded413850%_))
                (if (or (not _%val413898%_) (symbol? _%val413898%_))
                    _%val413898%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '((lambda (val) (or (not val) (symbol? val))) val)
                         'value:
                         _%val413898%_))
                      '#!void))))
             (_%result413912%_
              (let ((_%val413909%_ _%result413851%_))
                (if (symbol? _%val413909%_)
                    _%val413909%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val413909%_))
                      '#!void))))
             (_%obligation413923%_
              (let ((_%val413915%_ _%obligation413852%_))
                (if (or (not _%val413915%_) (symbol? _%val413915%_))
                    _%val413915%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '((lambda (val) (or (not val) (symbol? val))) val)
                         'value:
                         _%val413915%_))
                      '#!void)))))
        (gxc#__make-arithmetic-entry
         _%operator413864%_
         _%minimum413872%_
         _%maximum413883%_
         _%domain413889%_
         _%direct413895%_
         _%guarded413906%_
         _%result413912%_
         _%obligation413923%_))))
  (define gxc#__arithmetic-entry-operator-set!
    (lambda (_%$obj413820%_ _%operator413821%_)
      (let* ((_%$obj413830%_ _%$obj413820%_)
             (_%operator413835%_ _%operator413821%_))
        (##unchecked-structure-set!
         _%$obj413830%_
         _%operator413835%_
         '1
         '#f
         '#f))))
  (define gxc#arithmetic-entry-operator-set!
    (lambda (_%$obj413788%_ _%operator413789%_)
      (let* ((_%$obj413802%_
              (let ((_%val413799%_ _%$obj413788%_))
                (if (##structure-direct-instance-of?
                     _%val413799%_
                     'gxc#arithmetic-entry::t)
                    _%val413799%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(arithmetic-entry? val)
                         'value:
                         _%val413799%_))
                      '#!void))))
             (_%operator413810%_
              (let ((_%val413807%_ _%operator413789%_))
                (if (symbol? _%val413807%_)
                    _%val413807%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val413807%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-operator-set!
         _%$obj413802%_
         _%operator413810%_))))
  (define gxc#__arithmetic-entry-minimum-set!
    (lambda (_%$obj413763%_ _%minimum413764%_)
      (let* ((_%$obj413773%_ _%$obj413763%_)
             (_%minimum413778%_ _%minimum413764%_))
        (##unchecked-structure-set!
         _%$obj413773%_
         _%minimum413778%_
         '2
         '#f
         '#f))))
  (define gxc#arithmetic-entry-minimum-set!
    (lambda (_%$obj413731%_ _%minimum413732%_)
      (let* ((_%$obj413745%_
              (let ((_%val413742%_ _%$obj413731%_))
                (if (##structure-direct-instance-of?
                     _%val413742%_
                     'gxc#arithmetic-entry::t)
                    _%val413742%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(arithmetic-entry? val)
                         'value:
                         _%val413742%_))
                      '#!void))))
             (_%minimum413753%_
              (let ((_%val413750%_ _%minimum413732%_))
                (if (fixnum? _%val413750%_)
                    _%val413750%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val413750%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-minimum-set!
         _%$obj413745%_
         _%minimum413753%_))))
  (define gxc#__arithmetic-entry-maximum-set!
    (lambda (_%$obj413706%_ _%maximum413707%_)
      (let* ((_%$obj413716%_ _%$obj413706%_)
             (_%maximum413721%_ _%maximum413707%_))
        (##unchecked-structure-set!
         _%$obj413716%_
         _%maximum413721%_
         '3
         '#f
         '#f))))
  (define gxc#arithmetic-entry-maximum-set!
    (lambda (_%$obj413669%_ _%maximum413670%_)
      (let* ((_%$obj413683%_
              (let ((_%val413680%_ _%$obj413669%_))
                (if (##structure-direct-instance-of?
                     _%val413680%_
                     'gxc#arithmetic-entry::t)
                    _%val413680%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(arithmetic-entry? val)
                         'value:
                         _%val413680%_))
                      '#!void))))
             (_%maximum413696%_
              (let ((_%val413688%_ _%maximum413670%_))
                (if (or (not _%val413688%_) (fixnum? _%val413688%_))
                    _%val413688%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         'value:
                         _%val413688%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-maximum-set!
         _%$obj413683%_
         _%maximum413696%_))))
  (define gxc#__arithmetic-entry-domain-set!
    (lambda (_%$obj413644%_ _%domain413645%_)
      (let* ((_%$obj413654%_ _%$obj413644%_)
             (_%domain413659%_ _%domain413645%_))
        (##unchecked-structure-set!
         _%$obj413654%_
         _%domain413659%_
         '4
         '#f
         '#f))))
  (define gxc#arithmetic-entry-domain-set!
    (lambda (_%$obj413612%_ _%domain413613%_)
      (let* ((_%$obj413626%_
              (let ((_%val413623%_ _%$obj413612%_))
                (if (##structure-direct-instance-of?
                     _%val413623%_
                     'gxc#arithmetic-entry::t)
                    _%val413623%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(arithmetic-entry? val)
                         'value:
                         _%val413623%_))
                      '#!void))))
             (_%domain413634%_
              (let ((_%val413631%_ _%domain413613%_))
                (if (symbol? _%val413631%_)
                    _%val413631%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val413631%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-domain-set! _%$obj413626%_ _%domain413634%_))))
  (define gxc#__arithmetic-entry-direct-set!
    (lambda (_%$obj413587%_ _%direct413588%_)
      (let* ((_%$obj413597%_ _%$obj413587%_)
             (_%direct413602%_ _%direct413588%_))
        (##unchecked-structure-set!
         _%$obj413597%_
         _%direct413602%_
         '5
         '#f
         '#f))))
  (define gxc#arithmetic-entry-direct-set!
    (lambda (_%$obj413555%_ _%direct413556%_)
      (let* ((_%$obj413569%_
              (let ((_%val413566%_ _%$obj413555%_))
                (if (##structure-direct-instance-of?
                     _%val413566%_
                     'gxc#arithmetic-entry::t)
                    _%val413566%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(arithmetic-entry? val)
                         'value:
                         _%val413566%_))
                      '#!void))))
             (_%direct413577%_
              (let ((_%val413574%_ _%direct413556%_))
                (if (symbol? _%val413574%_)
                    _%val413574%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val413574%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-direct-set! _%$obj413569%_ _%direct413577%_))))
  (define gxc#__arithmetic-entry-guarded-set!
    (lambda (_%$obj413530%_ _%guarded413531%_)
      (let* ((_%$obj413540%_ _%$obj413530%_)
             (_%guarded413545%_ _%guarded413531%_))
        (##unchecked-structure-set!
         _%$obj413540%_
         _%guarded413545%_
         '6
         '#f
         '#f))))
  (define gxc#arithmetic-entry-guarded-set!
    (lambda (_%$obj413493%_ _%guarded413494%_)
      (let* ((_%$obj413507%_
              (let ((_%val413504%_ _%$obj413493%_))
                (if (##structure-direct-instance-of?
                     _%val413504%_
                     'gxc#arithmetic-entry::t)
                    _%val413504%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(arithmetic-entry? val)
                         'value:
                         _%val413504%_))
                      '#!void))))
             (_%guarded413520%_
              (let ((_%val413512%_ _%guarded413494%_))
                (if (or (not _%val413512%_) (symbol? _%val413512%_))
                    _%val413512%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '((lambda (val) (or (not val) (symbol? val))) val)
                         'value:
                         _%val413512%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-guarded-set!
         _%$obj413507%_
         _%guarded413520%_))))
  (define gxc#__arithmetic-entry-result-set!
    (lambda (_%$obj413468%_ _%result413469%_)
      (let* ((_%$obj413478%_ _%$obj413468%_)
             (_%result413483%_ _%result413469%_))
        (##unchecked-structure-set!
         _%$obj413478%_
         _%result413483%_
         '7
         '#f
         '#f))))
  (define gxc#arithmetic-entry-result-set!
    (lambda (_%$obj413436%_ _%result413437%_)
      (let* ((_%$obj413450%_
              (let ((_%val413447%_ _%$obj413436%_))
                (if (##structure-direct-instance-of?
                     _%val413447%_
                     'gxc#arithmetic-entry::t)
                    _%val413447%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(arithmetic-entry? val)
                         'value:
                         _%val413447%_))
                      '#!void))))
             (_%result413458%_
              (let ((_%val413455%_ _%result413437%_))
                (if (symbol? _%val413455%_)
                    _%val413455%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val413455%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-result-set! _%$obj413450%_ _%result413458%_))))
  (define gxc#__arithmetic-entry-obligation-set!
    (lambda (_%$obj413411%_ _%obligation413412%_)
      (let* ((_%$obj413421%_ _%$obj413411%_)
             (_%obligation413426%_ _%obligation413412%_))
        (##unchecked-structure-set!
         _%$obj413421%_
         _%obligation413426%_
         '8
         '#f
         '#f))))
  (define gxc#arithmetic-entry-obligation-set!
    (lambda (_%$obj413373%_ _%obligation413375%_)
      (let* ((_%$obj413388%_
              (let ((_%val413385%_ _%$obj413373%_))
                (if (##structure-direct-instance-of?
                     _%val413385%_
                     'gxc#arithmetic-entry::t)
                    _%val413385%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(arithmetic-entry? val)
                         'value:
                         _%val413385%_))
                      '#!void))))
             (_%obligation413401%_
              (let ((_%val413393%_ _%obligation413375%_))
                (if (or (not _%val413393%_) (symbol? _%val413393%_))
                    _%val413393%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '((lambda (val) (or (not val) (symbol? val))) val)
                         'value:
                         _%val413393%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-obligation-set!
         _%$obj413388%_
         _%obligation413401%_))))
  (define gxc#arithmetic-table::t
    (let ((__tmp414531 (list))
          (__tmp414530
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#arithmetic-table::t
       'arithmetic-table
       __tmp414531
       '(calls results domains)
       __tmp414530
       '#f)))
  (define gxc#arithmetic-table?
    (let () (##fast-call __make-class-predicate gxc#arithmetic-table::t)))
  (define gxc#arithmetic-table-calls
    (let ()
      (##fast-call __make-class-slot-accessor gxc#arithmetic-table::t 'calls)))
  (define gxc#arithmetic-table-results
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-table::t
       'results)))
  (define gxc#arithmetic-table-domains
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-table::t
       'domains)))
  (define gxc#arithmetic-table-unchecked-calls-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#arithmetic-table::t 'calls)))
  (define gxc#arithmetic-table-unchecked-results-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#arithmetic-table::t
       'results)))
  (define gxc#arithmetic-table-domains-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#arithmetic-table::t
       'domains)))
  (define gxc#&arithmetic-table-calls
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-table::t
       'calls)))
  (define gxc#&arithmetic-table-results
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-table::t
       'results)))
  (define gxc#&arithmetic-table-domains
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-table::t
       'domains)))
  (define gxc#&arithmetic-table-unchecked-calls-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-table::t
       'calls)))
  (define gxc#&arithmetic-table-unchecked-results-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-table::t
       'results)))
  (define gxc#&arithmetic-table-domains-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-table::t
       'domains)))
  (define gxc#__make-arithmetic-table
    (lambda (_%calls413347%_ _%results413348%_ _%domains413349%_)
      (let* ((_%calls413358%_ _%calls413347%_)
             (_%results413363%_ _%results413348%_))
        (##structure
         gxc#arithmetic-table::t
         _%calls413358%_
         _%results413363%_
         _%domains413349%_))))
  (define gxc#make-arithmetic-table
    (lambda (_%calls413320%_ _%results413321%_ _%domains413322%_)
      (let* ((_%calls413332%_
              (let ((_g414515_ _%calls413320%_))
                (if (##structure-direct-instance-of? _g414515_ 'HashTable::t)
                    _g414515_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g414515_)))))
             (_%results413337%_
              (let ((_g414516_ _%results413321%_))
                (if (##structure-direct-instance-of? _g414516_ 'HashTable::t)
                    _g414516_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g414516_))))))
        (gxc#__make-arithmetic-table
         _%calls413332%_
         _%results413337%_
         _%domains413322%_))))
  (define gxc#__arithmetic-table-calls-set!
    (lambda (_%$obj413295%_ _%calls413296%_)
      (let* ((_%$obj413305%_ _%$obj413295%_) (_%calls413310%_ _%calls413296%_))
        (##unchecked-structure-set!
         _%$obj413305%_
         _%calls413310%_
         '1
         '#f
         '#f))))
  (define gxc#arithmetic-table-calls-set!
    (lambda (_%$obj413266%_ _%calls413267%_)
      (let* ((_%$obj413280%_
              (let ((_%val413277%_ _%$obj413266%_))
                (if (##structure-direct-instance-of?
                     _%val413277%_
                     'gxc#arithmetic-table::t)
                    _%val413277%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(arithmetic-table? val)
                         'value:
                         _%val413277%_))
                      '#!void))))
             (_%calls413285%_
              (let ((_g414517_ _%calls413267%_))
                (if (##structure-direct-instance-of? _g414517_ 'HashTable::t)
                    _g414517_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g414517_))))))
        (gxc#__arithmetic-table-calls-set! _%$obj413280%_ _%calls413285%_))))
  (define gxc#__arithmetic-table-results-set!
    (lambda (_%$obj413241%_ _%results413242%_)
      (let* ((_%$obj413251%_ _%$obj413241%_)
             (_%results413256%_ _%results413242%_))
        (##unchecked-structure-set!
         _%$obj413251%_
         _%results413256%_
         '2
         '#f
         '#f))))
  (define gxc#arithmetic-table-results-set!
    (lambda (_%$obj413211%_ _%results413213%_)
      (let* ((_%$obj413226%_
              (let ((_%val413223%_ _%$obj413211%_))
                (if (##structure-direct-instance-of?
                     _%val413223%_
                     'gxc#arithmetic-table::t)
                    _%val413223%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(arithmetic-table? val)
                         'value:
                         _%val413223%_))
                      '#!void))))
             (_%results413231%_
              (let ((_g414518_ _%results413213%_))
                (if (##structure-direct-instance-of? _g414518_ 'HashTable::t)
                    _g414518_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g414518_))))))
        (gxc#__arithmetic-table-results-set!
         _%$obj413226%_
         _%results413231%_))))
  (define gxc#arithmetic-loop::t
    (let ((__tmp414533 (list))
          (__tmp414532
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#arithmetic-loop::t
       'arithmetic-loop
       __tmp414533
       '(id assertions)
       __tmp414532
       '#f)))
  (define gxc#arithmetic-loop?
    (let () (##fast-call __make-class-predicate gxc#arithmetic-loop::t)))
  (define gxc#make-arithmetic-loop
    (lambda _%$args413208%_
      (##apply make-instance gxc#arithmetic-loop::t _%$args413208%_)))
  (define gxc#arithmetic-loop-id
    (let ()
      (##fast-call __make-class-slot-accessor gxc#arithmetic-loop::t 'id)))
  (define gxc#arithmetic-loop-assertions
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-loop::t
       'assertions)))
  (define gxc#arithmetic-loop-id-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#arithmetic-loop::t 'id)))
  (define gxc#arithmetic-loop-assertions-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#arithmetic-loop::t
       'assertions)))
  (define gxc#&arithmetic-loop-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-loop::t
       'id)))
  (define gxc#&arithmetic-loop-assertions
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-loop::t
       'assertions)))
  (define gxc#&arithmetic-loop-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-loop::t
       'id)))
  (define gxc#&arithmetic-loop-assertions-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-loop::t
       'assertions)))
  (define gxc#::arithmetic::t
    (let ((__tmp414535 (list gxc#::basic-xform::t))
          (__tmp414534 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::arithmetic::t
       '::arithmetic
       __tmp414535
       '(table rules predicates facts loops)
       __tmp414534
       '#f)))
  (define gxc#::arithmetic?
    (let () (##fast-call __make-class-predicate gxc#::arithmetic::t)))
  (define gxc#::arithmetic-table
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::arithmetic::t 'table)))
  (define gxc#::arithmetic-rules
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::arithmetic::t 'rules)))
  (define gxc#::arithmetic-predicates
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::arithmetic::t
       'predicates)))
  (define gxc#::arithmetic-facts
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::arithmetic::t 'facts)))
  (define gxc#::arithmetic-loops
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::arithmetic::t 'loops)))
  (define gxc#::arithmetic-unchecked-table-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::arithmetic::t 'table)))
  (define gxc#::arithmetic-unchecked-rules-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::arithmetic::t 'rules)))
  (define gxc#::arithmetic-unchecked-predicates-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::arithmetic::t 'predicates)))
  (define gxc#::arithmetic-facts-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::arithmetic::t 'facts)))
  (define gxc#::arithmetic-loops-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::arithmetic::t 'loops)))
  (define gxc#&::arithmetic-table
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::arithmetic::t
       'table)))
  (define gxc#&::arithmetic-rules
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::arithmetic::t
       'rules)))
  (define gxc#&::arithmetic-predicates
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::arithmetic::t
       'predicates)))
  (define gxc#&::arithmetic-facts
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::arithmetic::t
       'facts)))
  (define gxc#&::arithmetic-loops
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::arithmetic::t
       'loops)))
  (define gxc#&::arithmetic-unchecked-table-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::arithmetic::t
       'table)))
  (define gxc#&::arithmetic-unchecked-rules-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::arithmetic::t
       'rules)))
  (define gxc#&::arithmetic-unchecked-predicates-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::arithmetic::t
       'predicates)))
  (define gxc#&::arithmetic-facts-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::arithmetic::t
       'facts)))
  (define gxc#&::arithmetic-loops-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::arithmetic::t
       'loops)))
  (define gxc#__make-::arithmetic__%
    (lambda (_%@@keywords413143%_
             _%$%table413136413144%_
             _%$%rules413137413146%_
             _%$%predicates413138413148%_
             _%$%facts413139413150%_
             _%$%loops413140413152%_)
      (let* ((_%table413155%_
              (if (eq? _%$%table413136413144%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table413136413144%_))
             (_%rules413157%_
              (if (eq? _%$%rules413137413146%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rules:))
                  _%$%rules413137413146%_))
             (_%predicates413159%_
              (if (eq? _%$%predicates413138413148%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'predicates:))
                  _%$%predicates413138413148%_))
             (_%facts413161%_
              (if (eq? _%$%facts413139413150%_ absent-value)
                  '()
                  _%$%facts413139413150%_))
             (_%loops413163%_
              (if (eq? _%$%loops413140413152%_ absent-value)
                  '()
                  _%$%loops413140413152%_))
             (_%table413177%_ _%table413155%_)
             (_%rules413182%_ _%rules413157%_)
             (_%predicates413185%_ _%predicates413159%_))
        (##structure
         gxc#::arithmetic::t
         _%table413177%_
         _%rules413182%_
         _%predicates413185%_
         _%facts413161%_
         _%loops413163%_))))
  (define gxc#__make-::arithmetic__@
    (letrec ((_g414541_
              (lambda (_g414542_
                       #!optional
                       (_g414544_ '#!missing-argument)
                       #!rest
                       _g414543_)
                (if (##vector? _g414542_)
                    (let _g414545_ ((_g414547_ _g414544_) (_g414548_ #f))
                      (cond ((##not (##pair? _g414547_))
                             (##apply gxc#__make-::arithmetic__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g414544_))
                            ((##keyword? (##car _g414547_))
                             (let _g414546_ ((_g414547_ _g414547_)
                                             (_g414536_ absent-value)
                                             (_g414537_ absent-value)
                                             (_g414538_ absent-value)
                                             (_g414539_ absent-value)
                                             (_g414540_ absent-value))
                               (if (##pair? _g414547_)
                                   (let ((_g414549_ (##car _g414547_))
                                         (_g414550_ (##cdr _g414547_)))
                                     (cond ((##not (##pair? _g414550_))
                                            (##apply keyword-dispatch
                                                     _g414542_
                                                     _g414541_
                                                     _g414544_))
                                           ((and (##eq? _g414549_ 'table:)
                                                 (##eq? _g414536_
                                                        absent-value))
                                            (_g414546_
                                             (##cdr _g414550_)
                                             (##car _g414550_)
                                             _g414537_
                                             _g414538_
                                             _g414539_
                                             _g414540_))
                                           ((and (##eq? _g414549_ 'rules:)
                                                 (##eq? _g414537_
                                                        absent-value))
                                            (_g414546_
                                             (##cdr _g414550_)
                                             _g414536_
                                             (##car _g414550_)
                                             _g414538_
                                             _g414539_
                                             _g414540_))
                                           ((and (##eq? _g414549_ 'predicates:)
                                                 (##eq? _g414538_
                                                        absent-value))
                                            (_g414546_
                                             (##cdr _g414550_)
                                             _g414536_
                                             _g414537_
                                             (##car _g414550_)
                                             _g414539_
                                             _g414540_))
                                           ((and (##eq? _g414549_ 'facts:)
                                                 (##eq? _g414539_
                                                        absent-value))
                                            (_g414546_
                                             (##cdr _g414550_)
                                             _g414536_
                                             _g414537_
                                             _g414538_
                                             (##car _g414550_)
                                             _g414540_))
                                           ((and (##eq? _g414549_ 'loops:)
                                                 (##eq? _g414540_
                                                        absent-value))
                                            (_g414546_
                                             (##cdr _g414550_)
                                             _g414536_
                                             _g414537_
                                             _g414538_
                                             _g414539_
                                             (##car _g414550_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g414542_
                                                     _g414541_
                                                     _g414544_))))
                                   (if _g414548_
                                       (begin
                                         (##set-cdr! _g414548_ '())
                                         (##apply gxc#__make-::arithmetic__%
                                                  #f
                                                  _g414536_
                                                  _g414537_
                                                  _g414538_
                                                  _g414539_
                                                  _g414540_
                                                  _g414544_))
                                       (gxc#__make-::arithmetic__%
                                        #f
                                        _g414536_
                                        _g414537_
                                        _g414538_
                                        _g414539_
                                        _g414540_)))))
                            ((or (##eq? (##car _g414547_) '#!key)
                                 (##eq? (##car _g414547_) '#!rest))
                             (##apply keyword-dispatch
                                      _g414542_
                                      _g414541_
                                      _g414544_))
                            (else (_g414545_ (##cdr _g414547_) _g414547_))))
                    (##apply gxc#__make-::arithmetic__%
                             _g414542_
                             (symbolic-table-ref
                              _g414542_
                              'table:
                              absent-value)
                             (symbolic-table-ref
                              _g414542_
                              'rules:
                              absent-value)
                             (symbolic-table-ref
                              _g414542_
                              'predicates:
                              absent-value)
                             (symbolic-table-ref
                              _g414542_
                              'facts:
                              absent-value)
                             (symbolic-table-ref
                              _g414542_
                              'loops:
                              absent-value)
                             (if (##eq? _g414544_ '#!missing-argument)
                                 _g414543_
                                 (##cons _g414544_ _g414543_)))))))
      _g414541_))
  (define gxc#__make-::arithmetic
    (lambda _%$%args413141413205%_
      (gxc#__make-::arithmetic__@
       '#(facts: rules: loops: predicates: table:)
       _%$%args413141413205%_)))
  (define gxc#make-::arithmetic__%
    (lambda (_%@@keywords413062%_
             _%$%table413055413063%_
             _%$%rules413056413065%_
             _%$%predicates413057413067%_
             _%$%facts413058413069%_
             _%$%loops413059413071%_)
      (let* ((_%table413074%_
              (if (eq? _%$%table413055413063%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table413055413063%_))
             (_%rules413076%_
              (if (eq? _%$%rules413056413065%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rules:))
                  _%$%rules413056413065%_))
             (_%predicates413078%_
              (if (eq? _%$%predicates413057413067%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'predicates:))
                  _%$%predicates413057413067%_))
             (_%facts413080%_
              (if (eq? _%$%facts413058413069%_ absent-value)
                  '()
                  _%$%facts413058413069%_))
             (_%loops413083%_
              (if (eq? _%$%loops413059413071%_ absent-value)
                  '()
                  _%$%loops413059413071%_))
             (_%table413101%_
              (let ((_%val413098%_ _%table413074%_))
                (if (##structure-direct-instance-of?
                     _%val413098%_
                     'gxc#arithmetic-table::t)
                    _%val413098%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(arithmetic-table? val)
                         'value:
                         _%val413098%_))
                      '#!void))))
             (_%rules413106%_
              (let ((_g414521_ _%rules413076%_))
                (if (##structure-direct-instance-of? _g414521_ 'HashTable::t)
                    _g414521_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g414521_)))))
             (_%predicates413112%_
              (let ((_%val413109%_ _%predicates413078%_))
                (if (procedure? _%val413109%_)
                    _%val413109%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val413109%_))
                      '#!void)))))
        (gxc#__make-::arithmetic__%
         '#f
         _%table413101%_
         _%rules413106%_
         _%predicates413112%_
         _%facts413080%_
         _%loops413083%_))))
  (define gxc#make-::arithmetic__@
    (letrec ((_g414556_
              (lambda (_g414557_
                       #!optional
                       (_g414559_ '#!missing-argument)
                       #!rest
                       _g414558_)
                (if (##vector? _g414557_)
                    (let _g414560_ ((_g414562_ _g414559_) (_g414563_ #f))
                      (cond ((##not (##pair? _g414562_))
                             (##apply gxc#make-::arithmetic__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g414559_))
                            ((##keyword? (##car _g414562_))
                             (let _g414561_ ((_g414562_ _g414562_)
                                             (_g414551_ absent-value)
                                             (_g414552_ absent-value)
                                             (_g414553_ absent-value)
                                             (_g414554_ absent-value)
                                             (_g414555_ absent-value))
                               (if (##pair? _g414562_)
                                   (let ((_g414564_ (##car _g414562_))
                                         (_g414565_ (##cdr _g414562_)))
                                     (cond ((##not (##pair? _g414565_))
                                            (##apply keyword-dispatch
                                                     _g414557_
                                                     _g414556_
                                                     _g414559_))
                                           ((and (##eq? _g414564_ 'table:)
                                                 (##eq? _g414551_
                                                        absent-value))
                                            (_g414561_
                                             (##cdr _g414565_)
                                             (##car _g414565_)
                                             _g414552_
                                             _g414553_
                                             _g414554_
                                             _g414555_))
                                           ((and (##eq? _g414564_ 'rules:)
                                                 (##eq? _g414552_
                                                        absent-value))
                                            (_g414561_
                                             (##cdr _g414565_)
                                             _g414551_
                                             (##car _g414565_)
                                             _g414553_
                                             _g414554_
                                             _g414555_))
                                           ((and (##eq? _g414564_ 'predicates:)
                                                 (##eq? _g414553_
                                                        absent-value))
                                            (_g414561_
                                             (##cdr _g414565_)
                                             _g414551_
                                             _g414552_
                                             (##car _g414565_)
                                             _g414554_
                                             _g414555_))
                                           ((and (##eq? _g414564_ 'facts:)
                                                 (##eq? _g414554_
                                                        absent-value))
                                            (_g414561_
                                             (##cdr _g414565_)
                                             _g414551_
                                             _g414552_
                                             _g414553_
                                             (##car _g414565_)
                                             _g414555_))
                                           ((and (##eq? _g414564_ 'loops:)
                                                 (##eq? _g414555_
                                                        absent-value))
                                            (_g414561_
                                             (##cdr _g414565_)
                                             _g414551_
                                             _g414552_
                                             _g414553_
                                             _g414554_
                                             (##car _g414565_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g414557_
                                                     _g414556_
                                                     _g414559_))))
                                   (if _g414563_
                                       (begin
                                         (##set-cdr! _g414563_ '())
                                         (##apply gxc#make-::arithmetic__%
                                                  #f
                                                  _g414551_
                                                  _g414552_
                                                  _g414553_
                                                  _g414554_
                                                  _g414555_
                                                  _g414559_))
                                       (gxc#make-::arithmetic__%
                                        #f
                                        _g414551_
                                        _g414552_
                                        _g414553_
                                        _g414554_
                                        _g414555_)))))
                            ((or (##eq? (##car _g414562_) '#!key)
                                 (##eq? (##car _g414562_) '#!rest))
                             (##apply keyword-dispatch
                                      _g414557_
                                      _g414556_
                                      _g414559_))
                            (else (_g414560_ (##cdr _g414562_) _g414562_))))
                    (##apply gxc#make-::arithmetic__%
                             _g414557_
                             (symbolic-table-ref
                              _g414557_
                              'table:
                              absent-value)
                             (symbolic-table-ref
                              _g414557_
                              'rules:
                              absent-value)
                             (symbolic-table-ref
                              _g414557_
                              'predicates:
                              absent-value)
                             (symbolic-table-ref
                              _g414557_
                              'facts:
                              absent-value)
                             (symbolic-table-ref
                              _g414557_
                              'loops:
                              absent-value)
                             (if (##eq? _g414559_ '#!missing-argument)
                                 _g414558_
                                 (##cons _g414559_ _g414558_)))))))
      _g414556_))
  (define gxc#make-::arithmetic
    (lambda _%$%args413060413132%_
      (gxc#make-::arithmetic__@
       '#(facts: rules: loops: predicates: table:)
       _%$%args413060413132%_)))
  (define gxc#__::arithmetic-table-set!
    (lambda (_%$obj413029%_ _%table413030%_)
      (let* ((_%$obj413039%_ _%$obj413029%_) (_%table413044%_ _%table413030%_))
        (##unchecked-structure-set!
         _%$obj413039%_
         _%table413044%_
         '1
         '#f
         '#f))))
  (define gxc#::arithmetic-table-set!
    (lambda (_%$obj412997%_ _%table412998%_)
      (let* ((_%$obj413011%_
              (let ((_%val413008%_ _%$obj412997%_))
                (if (##structure-direct-instance-of?
                     _%val413008%_
                     'gxc#::arithmetic::t)
                    _%val413008%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(::arithmetic? val)
                         'value:
                         _%val413008%_))
                      '#!void))))
             (_%table413019%_
              (let ((_%val413016%_ _%table412998%_))
                (if (##structure-direct-instance-of?
                     _%val413016%_
                     'gxc#arithmetic-table::t)
                    _%val413016%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(arithmetic-table? val)
                         'value:
                         _%val413016%_))
                      '#!void)))))
        (gxc#__::arithmetic-table-set! _%$obj413011%_ _%table413019%_))))
  (define gxc#__::arithmetic-rules-set!
    (lambda (_%$obj412972%_ _%rules412973%_)
      (let* ((_%$obj412982%_ _%$obj412972%_) (_%rules412987%_ _%rules412973%_))
        (##unchecked-structure-set!
         _%$obj412982%_
         _%rules412987%_
         '2
         '#f
         '#f))))
  (define gxc#::arithmetic-rules-set!
    (lambda (_%$obj412943%_ _%rules412944%_)
      (let* ((_%$obj412957%_
              (let ((_%val412954%_ _%$obj412943%_))
                (if (##structure-direct-instance-of?
                     _%val412954%_
                     'gxc#::arithmetic::t)
                    _%val412954%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(::arithmetic? val)
                         'value:
                         _%val412954%_))
                      '#!void))))
             (_%rules412962%_
              (let ((_g414522_ _%rules412944%_))
                (if (##structure-direct-instance-of? _g414522_ 'HashTable::t)
                    _g414522_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g414522_))))))
        (gxc#__::arithmetic-rules-set! _%$obj412957%_ _%rules412962%_))))
  (define gxc#__::arithmetic-predicates-set!
    (lambda (_%$obj412918%_ _%predicates412919%_)
      (let* ((_%$obj412928%_ _%$obj412918%_)
             (_%predicates412933%_ _%predicates412919%_))
        (##unchecked-structure-set!
         _%$obj412928%_
         _%predicates412933%_
         '3
         '#f
         '#f))))
  (define gxc#::arithmetic-predicates-set!
    (lambda (_%$obj412885%_ _%predicates412887%_)
      (let* ((_%$obj412900%_
              (let ((_%val412897%_ _%$obj412885%_))
                (if (##structure-direct-instance-of?
                     _%val412897%_
                     'gxc#::arithmetic::t)
                    _%val412897%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(::arithmetic? val)
                         'value:
                         _%val412897%_))
                      '#!void))))
             (_%predicates412908%_
              (let ((_%val412905%_ _%predicates412887%_))
                (if (procedure? _%val412905%_)
                    _%val412905%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val412905%_))
                      '#!void)))))
        (gxc#__::arithmetic-predicates-set!
         _%$obj412900%_
         _%predicates412908%_))))
  (define gxc#::arithmetic-bind-methods!
    (let ((__tmp414566
           (lambda ()
             (force gxc#::basic-xform-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::arithmetic::t
                '%#if
                gxc#arithmetic-if%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::arithmetic::t
                '%#call
                gxc#arithmetic-call%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::arithmetic::t
                '%#begin-annotation
                gxc#arithmetic-annotation%))
             (let () (##fast-call __seal-class! gxc#::arithmetic::t)))))
      (##fast-call make-atomic-promise __tmp414566)))
  (define gxc#__apply-arithmetic__%
    (lambda (_%@@keywords412787%_
             _%$%table412782412788%_
             _%$%rules412783412789%_
             _%$%predicates412784412790%_
             _%stx412791%_)
      (let* ((_%table412793%_
              (if (eq? _%$%table412782412788%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table412782412788%_))
             (_%rules412795%_
              (if (eq? _%$%rules412783412789%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rules:))
                  _%$%rules412783412789%_))
             (_%predicates412797%_
              (if (eq? _%$%predicates412784412790%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'predicates:))
                  _%$%predicates412784412790%_))
             (_%table412809%_ _%table412793%_)
             (_%rules412814%_ _%rules412795%_)
             (_%predicates412817%_ _%predicates412797%_))
        (force gxc#::arithmetic-bind-methods!)
        (let* ((_%self412866%_
                (let* ((_%table412827%_ _%table412809%_)
                       (_%rules412830%_ _%rules412814%_)
                       (_%predicates412833%_ _%predicates412817%_)
                       (_%facts412836%_ '())
                       (_%loops412839%_ '())
                       (_%table412846%_
                        (let ((_%val412843%_ _%table412827%_)) _%val412843%_))
                       (_%rules412856%_ _%rules412830%_)
                       (_%predicates412862%_
                        (let ((_%val412859%_ _%predicates412833%_))
                          _%val412859%_)))
                  (gxc#__make-::arithmetic__%
                   '#f
                   _%table412846%_
                   _%rules412856%_
                   _%predicates412862%_
                   _%facts412836%_
                   _%loops412839%_)))
               (__tmp414567
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self412866%_
                     _%stx412791%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp414567
           gxc#current-compile-method
           _%self412866%_)))))
  (define gxc#__apply-arithmetic__@
    (letrec ((_g414571_
              (lambda (_g414572_
                       #!optional
                       (_g414574_ '#!missing-argument)
                       #!rest
                       _g414573_)
                (if (##vector? _g414572_)
                    (let _g414575_ ((_g414577_ _g414574_) (_g414578_ #f))
                      (cond ((##not (##pair? _g414577_))
                             (##apply gxc#__apply-arithmetic__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g414574_))
                            ((##keyword? (##car _g414577_))
                             (let _g414576_ ((_g414577_ _g414577_)
                                             (_g414568_ absent-value)
                                             (_g414569_ absent-value)
                                             (_g414570_ absent-value))
                               (if (##pair? _g414577_)
                                   (let ((_g414579_ (##car _g414577_))
                                         (_g414580_ (##cdr _g414577_)))
                                     (cond ((##not (##pair? _g414580_))
                                            (##apply keyword-dispatch
                                                     _g414572_
                                                     _g414571_
                                                     _g414574_))
                                           ((and (##eq? _g414579_ 'table:)
                                                 (##eq? _g414568_
                                                        absent-value))
                                            (_g414576_
                                             (##cdr _g414580_)
                                             (##car _g414580_)
                                             _g414569_
                                             _g414570_))
                                           ((and (##eq? _g414579_ 'rules:)
                                                 (##eq? _g414569_
                                                        absent-value))
                                            (_g414576_
                                             (##cdr _g414580_)
                                             _g414568_
                                             (##car _g414580_)
                                             _g414570_))
                                           ((and (##eq? _g414579_ 'predicates:)
                                                 (##eq? _g414570_
                                                        absent-value))
                                            (_g414576_
                                             (##cdr _g414580_)
                                             _g414568_
                                             _g414569_
                                             (##car _g414580_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g414572_
                                                     _g414571_
                                                     _g414574_))))
                                   (if _g414578_
                                       (begin
                                         (##set-cdr! _g414578_ '())
                                         (##apply gxc#__apply-arithmetic__%
                                                  #f
                                                  _g414568_
                                                  _g414569_
                                                  _g414570_
                                                  _g414574_))
                                       (gxc#__apply-arithmetic__%
                                        #f
                                        _g414568_
                                        _g414569_
                                        _g414570_)))))
                            ((or (##eq? (##car _g414577_) '#!key)
                                 (##eq? (##car _g414577_) '#!rest))
                             (##apply keyword-dispatch
                                      _g414572_
                                      _g414571_
                                      _g414574_))
                            (else (_g414575_ (##cdr _g414577_) _g414577_))))
                    (##apply gxc#__apply-arithmetic__%
                             _g414572_
                             (symbolic-table-ref
                              _g414572_
                              'table:
                              absent-value)
                             (symbolic-table-ref
                              _g414572_
                              'rules:
                              absent-value)
                             (symbolic-table-ref
                              _g414572_
                              'predicates:
                              absent-value)
                             (if (##eq? _g414574_ '#!missing-argument)
                                 _g414573_
                                 (##cons _g414574_ _g414573_)))))))
      _g414571_))
  (define gxc#__apply-arithmetic
    (lambda _%$%args412785412881%_
      (gxc#__apply-arithmetic__@
       '#(#f table: #f #f rules: predicates:)
       _%$%args412785412881%_)))
  (define gxc#apply-arithmetic__%
    (lambda (_%@@keywords412721%_
             _%$%table412716412722%_
             _%$%rules412717412723%_
             _%$%predicates412718412724%_
             _%stx412725%_)
      (let* ((_%table412728%_
              (if (eq? _%$%table412716412722%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table412716412722%_))
             (_%rules412730%_
              (if (eq? _%$%rules412717412723%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rules:))
                  _%$%rules412717412723%_))
             (_%predicates412732%_
              (if (eq? _%$%predicates412718412724%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'predicates:))
                  _%$%predicates412718412724%_))
             (_%table412747%_
              (let ((_%val412744%_ _%table412728%_))
                (if (##structure-direct-instance-of?
                     _%val412744%_
                     'gxc#arithmetic-table::t)
                    _%val412744%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-arithmetic.ss\"@34.45-34.50"
                         'contract:
                         '(arithmetic-table? val)
                         'value:
                         _%val412744%_))
                      '#!void))))
             (_%rules412752%_
              (let ((_g414523_ _%rules412730%_))
                (if (##structure-direct-instance-of? _g414523_ 'HashTable::t)
                    _g414523_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g414523_)))))
             (_%predicates412758%_
              (let ((_%val412755%_ _%predicates412732%_))
                (if (procedure? _%val412755%_)
                    _%val412755%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val412755%_))
                      '#!void)))))
        (gxc#__apply-arithmetic__%
         '#f
         _%table412747%_
         _%rules412752%_
         _%predicates412758%_
         _%stx412725%_))))
  (define gxc#apply-arithmetic__@
    (letrec ((_g414584_
              (lambda (_g414585_
                       #!optional
                       (_g414587_ '#!missing-argument)
                       #!rest
                       _g414586_)
                (if (##vector? _g414585_)
                    (let _g414588_ ((_g414590_ _g414587_) (_g414591_ #f))
                      (cond ((##not (##pair? _g414590_))
                             (##apply gxc#apply-arithmetic__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g414587_))
                            ((##keyword? (##car _g414590_))
                             (let _g414589_ ((_g414590_ _g414590_)
                                             (_g414581_ absent-value)
                                             (_g414582_ absent-value)
                                             (_g414583_ absent-value))
                               (if (##pair? _g414590_)
                                   (let ((_g414592_ (##car _g414590_))
                                         (_g414593_ (##cdr _g414590_)))
                                     (cond ((##not (##pair? _g414593_))
                                            (##apply keyword-dispatch
                                                     _g414585_
                                                     _g414584_
                                                     _g414587_))
                                           ((and (##eq? _g414592_ 'table:)
                                                 (##eq? _g414581_
                                                        absent-value))
                                            (_g414589_
                                             (##cdr _g414593_)
                                             (##car _g414593_)
                                             _g414582_
                                             _g414583_))
                                           ((and (##eq? _g414592_ 'rules:)
                                                 (##eq? _g414582_
                                                        absent-value))
                                            (_g414589_
                                             (##cdr _g414593_)
                                             _g414581_
                                             (##car _g414593_)
                                             _g414583_))
                                           ((and (##eq? _g414592_ 'predicates:)
                                                 (##eq? _g414583_
                                                        absent-value))
                                            (_g414589_
                                             (##cdr _g414593_)
                                             _g414581_
                                             _g414582_
                                             (##car _g414593_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g414585_
                                                     _g414584_
                                                     _g414587_))))
                                   (if _g414591_
                                       (begin
                                         (##set-cdr! _g414591_ '())
                                         (##apply gxc#apply-arithmetic__%
                                                  #f
                                                  _g414581_
                                                  _g414582_
                                                  _g414583_
                                                  _g414587_))
                                       (gxc#apply-arithmetic__%
                                        #f
                                        _g414581_
                                        _g414582_
                                        _g414583_)))))
                            ((or (##eq? (##car _g414590_) '#!key)
                                 (##eq? (##car _g414590_) '#!rest))
                             (##apply keyword-dispatch
                                      _g414585_
                                      _g414584_
                                      _g414587_))
                            (else (_g414588_ (##cdr _g414590_) _g414590_))))
                    (##apply gxc#apply-arithmetic__%
                             _g414585_
                             (symbolic-table-ref
                              _g414585_
                              'table:
                              absent-value)
                             (symbolic-table-ref
                              _g414585_
                              'rules:
                              absent-value)
                             (symbolic-table-ref
                              _g414585_
                              'predicates:
                              absent-value)
                             (if (##eq? _g414587_ '#!missing-argument)
                                 _g414586_
                                 (##cons _g414587_ _g414586_)))))))
      _g414584_))
  (define gxc#apply-arithmetic
    (lambda _%$%args412719412778%_
      (gxc#apply-arithmetic__@
       '#(#f table: #f #f rules: predicates:)
       _%$%args412719412778%_)))
  (define gxc#__make-arithmetic-context
    (lambda (_%rules412028%_ _%predicates412029%_)
      (let ((_%rules412038%_ _%rules412028%_))
        (let ((_%calls412050%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%results412051%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%domains412052%_ '()))
          (for-each
           (lambda (_%rule412054%_)
             (let* ((_%$%rule412055412085%_ _%rule412054%_)
                    (_%$%else412057412093%_ (lambda () '#!void))
                    (_%$%K412059412319%_
                     (lambda (_%obligation412096%_
                              _%result412097%_
                              _%guarded412098%_
                              _%direct412099%_
                              _%domain412100%_
                              _%maximum412101%_
                              _%minimum412102%_
                              _%name412103%_)
                       (let* ((_%h412119%_ _%calls412050%_)
                              (_%key412122%_ _%name412103%_)
                              (_%update412231%_
                               (lambda (_%$%g412124412126%_)
                                 (cons (let* ((_%operator412129%_
                                               _%name412103%_)
                                              (_%minimum412132%_
                                               _%minimum412102%_)
                                              (_%maximum412135%_
                                               _%maximum412101%_)
                                              (_%domain412138%_
                                               _%domain412100%_)
                                              (_%direct412141%_
                                               _%direct412099%_)
                                              (_%guarded412144%_
                                               _%guarded412098%_)
                                              (_%result412147%_
                                               _%result412097%_)
                                              (_%obligation412150%_
                                               _%obligation412096%_)
                                              (_%operator412157%_
                                               (let ((_%val412154%_
                                                      _%operator412129%_))
                                                 (if (symbol? _%val412154%_)
                                                     _%val412154%_
                                                     (begin
                                                       (let ()
                                                         (declare (not safe))
                                                         (raise-contract-violation-error
                                                          '"contract violation"
                                                          'context:
                                                          'gerbil/compiler/optimize-arithmetic
                                                          'contract:
                                                          '(symbol? val)
                                                          'value:
                                                          _%val412154%_))
                                                       '#!void))))
                                              (_%minimum412176%_
                                               (let ((_%val412173%_
                                                      _%minimum412132%_))
                                                 (if (fixnum? _%val412173%_)
                                                     _%val412173%_
                                                     (begin
                                                       (let ()
                                                         (declare (not safe))
                                                         (raise-contract-violation-error
                                                          '"contract violation"
                                                          'context:
                                                          'gerbil/compiler/optimize-arithmetic
                                                          'contract:
                                                          '(fixnum? val)
                                                          'value:
                                                          _%val412173%_))
                                                       '#!void))))
                                              (_%maximum412187%_
                                               (let ((_%val412179%_
                                                      _%maximum412135%_))
                                                 (if (or (not _%val412179%_)
                                                         (fixnum? _%val412179%_))
                                                     _%val412179%_
                                                     (begin
                                                       (let ()
                                                         (declare (not safe))
                                                         (raise-contract-violation-error
                                                          '"contract violation"
                                                          'context:
                                                          'gerbil/compiler/optimize-arithmetic
                                                          'contract:
                                                          '((lambda (val)
                                                              (or (not val)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (fixnum? val)))
                    val)
                  'value:
                  _%val412179%_))
               '#!void))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%domain412193%_
                                               (let ((_%val412190%_
                                                      _%domain412138%_))
                                                 (if (symbol? _%val412190%_)
                                                     _%val412190%_
                                                     (begin
                                                       (let ()
                                                         (declare (not safe))
                                                         (raise-contract-violation-error
                                                          '"contract violation"
                                                          'context:
                                                          'gerbil/compiler/optimize-arithmetic
                                                          'contract:
                                                          '(symbol? val)
                                                          'value:
                                                          _%val412190%_))
                                                       '#!void))))
                                              (_%direct412199%_
                                               (let ((_%val412196%_
                                                      _%direct412141%_))
                                                 (if (symbol? _%val412196%_)
                                                     _%val412196%_
                                                     (begin
                                                       (let ()
                                                         (declare (not safe))
                                                         (raise-contract-violation-error
                                                          '"contract violation"
                                                          'context:
                                                          'gerbil/compiler/optimize-arithmetic
                                                          'contract:
                                                          '(symbol? val)
                                                          'value:
                                                          _%val412196%_))
                                                       '#!void))))
                                              (_%guarded412210%_
                                               (let ((_%val412202%_
                                                      _%guarded412144%_))
                                                 (if (or (not _%val412202%_)
                                                         (symbol? _%val412202%_))
                                                     _%val412202%_
                                                     (begin
                                                       (let ()
                                                         (declare (not safe))
                                                         (raise-contract-violation-error
                                                          '"contract violation"
                                                          'context:
                                                          'gerbil/compiler/optimize-arithmetic
                                                          'contract:
                                                          '((lambda (val)
                                                              (or (not val)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (symbol? val)))
                    val)
                  'value:
                  _%val412202%_))
               '#!void))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%result412216%_
                                               (let ((_%val412213%_
                                                      _%result412147%_))
                                                 (if (symbol? _%val412213%_)
                                                     _%val412213%_
                                                     (begin
                                                       (let ()
                                                         (declare (not safe))
                                                         (raise-contract-violation-error
                                                          '"contract violation"
                                                          'context:
                                                          'gerbil/compiler/optimize-arithmetic
                                                          'contract:
                                                          '(symbol? val)
                                                          'value:
                                                          _%val412213%_))
                                                       '#!void))))
                                              (_%obligation412227%_
                                               (let ((_%val412219%_
                                                      _%obligation412150%_))
                                                 (if (or (not _%val412219%_)
                                                         (symbol? _%val412219%_))
                                                     _%val412219%_
                                                     (begin
                                                       (let ()
                                                         (declare (not safe))
                                                         (raise-contract-violation-error
                                                          '"contract violation"
                                                          'context:
                                                          'gerbil/compiler/optimize-arithmetic
                                                          'contract:
                                                          '((lambda (val)
                                                              (or (not val)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (symbol? val)))
                    val)
                  'value:
                  _%val412219%_))
               '#!void)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (gxc#__make-arithmetic-entry
                                          _%operator412157%_
                                          _%minimum412176%_
                                          _%maximum412187%_
                                          _%domain412193%_
                                          _%direct412199%_
                                          _%guarded412210%_
                                          _%result412216%_
                                          _%obligation412227%_))
                                       _%$%g412124412126%_)))
                              (_%default412234%_ '())
                              (_%key412256%_
                               (let ((_%owner412248%_ _%h412119%_)
                                     (_%candidate412250%_ _%key412122%_))
                                 _%candidate412250%_))
                              (_%update412272%_
                               (let ((_%owner412258%_ _%h412119%_)
                                     (_%candidate412260%_ _%update412231%_))
                                 _%candidate412260%_)))
                         (##fast-call
                          __hash-update!__case1
                          _%h412119%_
                          _%key412256%_
                          _%update412272%_
                          _%default412234%_))
                       (let* ((_%h412279%_ _%results412051%_)
                              (_%key412282%_ _%direct412099%_)
                              (_%value412285%_ _%result412097%_)
                              (_%key412307%_
                               (let ((_%owner412299%_ _%h412279%_)
                                     (_%candidate412301%_ _%key412282%_))
                                 _%candidate412301%_))
                              (_%value412317%_
                               (let ((_%owner412309%_ _%h412279%_)
                                     (_%candidate412311%_ _%value412285%_))
                                 _%candidate412311%_)))
                         (##fast-call
                          __hash-put!
                          _%h412279%_
                          _%key412307%_
                          _%value412317%_))
                       (if (memq _%domain412100%_ _%domains412052%_)
                           '#!void
                           (set! _%domains412052%_
                                 (cons _%domain412100%_ _%domains412052%_))))))
               (if (pair? _%$%rule412055412085%_)
                   (let ((_%$%tl412061412322%_ (##cdr _%$%rule412055412085%_)))
                     (if (pair? _%$%tl412061412322%_)
                         (let ((_%$%hd412062412325%_
                                (##car _%$%tl412061412322%_))
                               (_%$%tl412063412327%_
                                (##cdr _%$%tl412061412322%_)))
                           (if (pair? _%$%hd412062412325%_)
                               (let ((_%$%hd412066412330%_
                                      (##car _%$%hd412062412325%_))
                                     (_%$%tl412067412332%_
                                      (##cdr _%$%hd412062412325%_)))
                                 (if (##eq? _%$%hd412066412330%_
                                            'arithmetic-operation)
                                     (if (pair? _%$%tl412067412332%_)
                                         (let ((_%$%hd412068412335%_
                                                (##car _%$%tl412067412332%_))
                                               (_%$%tl412069412337%_
                                                (##cdr _%$%tl412067412332%_)))
                                           (let ((_%name412340%_
                                                  _%$%hd412068412335%_))
                                             (if (pair? _%$%tl412069412337%_)
                                                 (let ((_%$%hd412070412342%_
                                                        (##car _%$%tl412069412337%_))
                                                       (_%$%tl412071412344%_
                                                        (##cdr _%$%tl412069412337%_)))
                                                   (let ((_%minimum412347%_
                                                          _%$%hd412070412342%_))
                                                     (if (pair? _%$%tl412071412344%_)
                                                         (let ((_%$%hd412072412349%_
                                                                (##car _%$%tl412071412344%_))
                                                               (_%$%tl412073412351%_
                                                                (##cdr _%$%tl412071412344%_)))
                                                           (let ((_%maximum412354%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd412072412349%_))
                     (if (pair? _%$%tl412073412351%_)
                         (let ((_%$%hd412074412356%_
                                (##car _%$%tl412073412351%_))
                               (_%$%tl412075412358%_
                                (##cdr _%$%tl412073412351%_)))
                           (let ((_%domain412361%_ _%$%hd412074412356%_))
                             (if (pair? _%$%tl412075412358%_)
                                 (let ((_%$%hd412076412363%_
                                        (##car _%$%tl412075412358%_))
                                       (_%$%tl412077412365%_
                                        (##cdr _%$%tl412075412358%_)))
                                   (let ((_%direct412368%_
                                          _%$%hd412076412363%_))
                                     (if (pair? _%$%tl412077412365%_)
                                         (let ((_%$%hd412078412370%_
                                                (##car _%$%tl412077412365%_))
                                               (_%$%tl412079412372%_
                                                (##cdr _%$%tl412077412365%_)))
                                           (let ((_%guarded412375%_
                                                  _%$%hd412078412370%_))
                                             (if (pair? _%$%tl412079412372%_)
                                                 (let ((_%$%hd412080412377%_
                                                        (##car _%$%tl412079412372%_))
                                                       (_%$%tl412081412379%_
                                                        (##cdr _%$%tl412079412372%_)))
                                                   (let ((_%result412382%_
                                                          _%$%hd412080412377%_))
                                                     (if (pair? _%$%tl412081412379%_)
                                                         (let ((_%$%hd412082412384%_
                                                                (##car _%$%tl412081412379%_))
                                                               (_%$%tl412083412386%_
                                                                (##cdr _%$%tl412081412379%_)))
                                                           (let ((_%obligation412389%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd412082412384%_))
                     (if (null? _%$%tl412083412386%_)
                         (if (pair? _%$%tl412063412327%_)
                             (let ((_%$%hd412064412391%_
                                    (##car _%$%tl412063412327%_))
                                   (_%$%tl412065412393%_
                                    (##cdr _%$%tl412063412327%_)))
                               (if (null? _%$%hd412064412391%_)
                                   (if (null? _%$%tl412065412393%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K412059412319%_
                                          _%obligation412389%_
                                          _%result412382%_
                                          _%guarded412375%_
                                          _%direct412368%_
                                          _%domain412361%_
                                          _%maximum412354%_
                                          _%minimum412347%_
                                          _%name412340%_))
                                       '#!void)
                                   '#!void))
                             '#!void)
                         '#!void)))
                 '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '#!void)))
                                         '#!void)))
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
           (let* ((_%h412403%_ _%rules412038%_)
                  (_%key412406%_ 'arithmetic-operation)
                  (_%default412409%_ '())
                  (_%key412431%_
                   (let ((_%owner412423%_ _%h412403%_)
                         (_%candidate412425%_ _%key412406%_))
                     _%candidate412425%_)))
             (##fast-call
              __hash-ref__case1
              _%h412403%_
              _%key412431%_
              _%default412409%_)))
          (for-each
           (lambda (_%rule412433%_)
             (let* ((_%$%rule412434412454%_ _%rule412433%_)
                    (_%$%else412436412462%_ (lambda () '#!void))
                    (_%$%K412438412577%_
                     (lambda (_%domain412465%_
                              _%operator412466%_
                              _%variant412467%_)
                       (for-each
                        (lambda (_%entry412469%_)
                          (if (eq? _%domain412465%_
                                   (##direct-structure-ref
                                    _%entry412469%_
                                    '4
                                    gxc#arithmetic-entry::t
                                    '#f))
                              (let* ((_%h412484%_ _%calls412050%_)
                                     (_%key412487%_ _%variant412467%_)
                                     (_%update412494%_
                                      (lambda (_%$%g412489412491%_)
                                        (cons _%entry412469%_
                                              _%$%g412489412491%_)))
                                     (_%default412497%_ '())
                                     (_%key412522%_
                                      (let ((_%owner412514%_ _%h412484%_)
                                            (_%candidate412516%_
                                             _%key412487%_))
                                        _%candidate412516%_))
                                     (_%update412538%_
                                      (let ((_%owner412524%_ _%h412484%_)
                                            (_%candidate412526%_
                                             _%update412494%_))
                                        _%candidate412526%_)))
                                (##fast-call
                                 __hash-update!__case1
                                 _%h412484%_
                                 _%key412522%_
                                 _%update412538%_
                                 _%default412497%_))
                              '#!void))
                        (let* ((_%h412547%_ _%calls412050%_)
                               (_%key412550%_ _%operator412466%_)
                               (_%default412553%_ '())
                               (_%key412575%_
                                (let ((_%owner412567%_ _%h412547%_)
                                      (_%candidate412569%_ _%key412550%_))
                                  _%candidate412569%_)))
                          (##fast-call
                           __hash-ref__case1
                           _%h412547%_
                           _%key412575%_
                           _%default412553%_))))))
               (if (pair? _%$%rule412434412454%_)
                   (let ((_%$%tl412440412580%_ (##cdr _%$%rule412434412454%_)))
                     (if (pair? _%$%tl412440412580%_)
                         (let ((_%$%hd412441412583%_
                                (##car _%$%tl412440412580%_))
                               (_%$%tl412442412585%_
                                (##cdr _%$%tl412440412580%_)))
                           (if (pair? _%$%hd412441412583%_)
                               (let ((_%$%hd412445412588%_
                                      (##car _%$%hd412441412583%_))
                                     (_%$%tl412446412590%_
                                      (##cdr _%$%hd412441412583%_)))
                                 (if (##eq? _%$%hd412445412588%_
                                            'arithmetic-variant)
                                     (if (pair? _%$%tl412446412590%_)
                                         (let ((_%$%hd412447412593%_
                                                (##car _%$%tl412446412590%_))
                                               (_%$%tl412448412595%_
                                                (##cdr _%$%tl412446412590%_)))
                                           (let ((_%variant412598%_
                                                  _%$%hd412447412593%_))
                                             (if (pair? _%$%tl412448412595%_)
                                                 (let ((_%$%hd412449412600%_
                                                        (##car _%$%tl412448412595%_))
                                                       (_%$%tl412450412602%_
                                                        (##cdr _%$%tl412448412595%_)))
                                                   (let ((_%operator412605%_
                                                          _%$%hd412449412600%_))
                                                     (if (pair? _%$%tl412450412602%_)
                                                         (let ((_%$%hd412451412607%_
                                                                (##car _%$%tl412450412602%_))
                                                               (_%$%tl412452412609%_
                                                                (##cdr _%$%tl412450412602%_)))
                                                           (let ((_%domain412612%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd412451412607%_))
                     (if (null? _%$%tl412452412609%_)
                         (if (pair? _%$%tl412442412585%_)
                             (let ((_%$%hd412443412614%_
                                    (##car _%$%tl412442412585%_))
                                   (_%$%tl412444412616%_
                                    (##cdr _%$%tl412442412585%_)))
                               (if (null? _%$%hd412443412614%_)
                                   (if (null? _%$%tl412444412616%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K412438412577%_
                                          _%domain412612%_
                                          _%operator412605%_
                                          _%variant412598%_))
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
           (let* ((_%h412626%_ _%rules412038%_)
                  (_%key412629%_ 'arithmetic-variant)
                  (_%default412632%_ '())
                  (_%key412654%_
                   (let ((_%owner412646%_ _%h412626%_)
                         (_%candidate412648%_ _%key412629%_))
                     _%candidate412648%_)))
             (##fast-call
              __hash-ref__case1
              _%h412626%_
              _%key412654%_
              _%default412632%_)))
          (if (pair? _%domains412052%_)
              (let* ((_%table412677%_
                      (let* ((_%calls412656%_ _%calls412050%_)
                             (_%results412659%_ _%results412051%_)
                             (_%domains412662%_ _%domains412052%_)
                             (_%calls412666%_ _%calls412656%_)
                             (_%results412673%_ _%results412659%_))
                        (gxc#__make-arithmetic-table
                         _%calls412666%_
                         _%results412673%_
                         _%domains412662%_)))
                     (_%rules412680%_ _%rules412038%_)
                     (_%predicates412683%_ _%predicates412029%_)
                     (_%facts412686%_ '())
                     (_%loops412689%_ '())
                     (_%table412696%_
                      (let ((_%val412693%_ _%table412677%_)) _%val412693%_))
                     (_%rules412705%_ _%rules412680%_)
                     (_%predicates412711%_
                      (let ((_%val412708%_ _%predicates412683%_))
                        (if (procedure? _%val412708%_)
                            _%val412708%_
                            (begin
                              (let ()
                                (declare (not safe))
                                (raise-contract-violation-error
                                 '"contract violation"
                                 'context:
                                 'gerbil/compiler/optimize-arithmetic
                                 'contract:
                                 '(procedure? val)
                                 'value:
                                 _%val412708%_))
                              '#!void)))))
                (gxc#__make-::arithmetic__%
                 '#f
                 _%table412696%_
                 _%rules412705%_
                 _%predicates412711%_
                 _%facts412686%_
                 _%loops412689%_))
              '#f)))))
  (define gxc#make-arithmetic-context
    (lambda (_%rules412006%_ _%predicates412007%_)
      (let ((_%rules412016%_
             (let ((_g414524_ _%rules412006%_))
               (if (##structure-direct-instance-of? _g414524_ 'HashTable::t)
                   _g414524_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g414524_))))))
        (gxc#__make-arithmetic-context _%rules412016%_ _%predicates412007%_))))
  (define gxc#optimize-arithmetic__%
    (lambda (_%stx411936%_ _%rules411937%_ _%predicates411938%_ _%pass411939%_)
      (if _%pass411939%_
          (let* ((_%stx411941%_ _%stx411936%_)
                 (_%table411944%_
                  (##direct-structure-ref
                   _%pass411939%_
                   '1
                   gxc#::arithmetic::t
                   '#f))
                 (_%rules411947%_ _%rules411937%_)
                 (_%predicates411950%_ _%predicates411938%_)
                 (_%table411957%_
                  (let ((_%val411954%_ _%table411944%_)) _%val411954%_))
                 (_%rules411966%_
                  (let ((_g414525_ _%rules411947%_))
                    (if (##structure-direct-instance-of?
                         _g414525_
                         'HashTable::t)
                        _g414525_
                        (let ()
                          (##fast-call
                           cast-adapt
                           HashTable::interface
                           _g414525_)))))
                 (_%predicates411972%_
                  (let ((_%val411969%_ _%predicates411950%_))
                    (if (procedure? _%val411969%_)
                        _%val411969%_
                        (begin
                          (let ()
                            (declare (not safe))
                            (raise-contract-violation-error
                             '"contract violation"
                             'context:
                             'gerbil/compiler/optimize-arithmetic
                             'contract:
                             '(procedure? val)
                             'value:
                             _%val411969%_))
                          '#!void)))))
            (gxc#__apply-arithmetic__%
             '#f
             _%table411957%_
             _%rules411966%_
             _%predicates411972%_
             _%stx411941%_))
          _%stx411936%_)))
  (define gxc#optimize-arithmetic__0
    (lambda (_%stx411979%_ _%rules411980%_ _%predicates411981%_)
      (let ((_%pass411999%_
             (let* ((_%rules411983%_ _%rules411980%_)
                    (_%predicates411986%_ _%predicates411981%_)
                    (_%rules411990%_
                     (let ((_g414526_ _%rules411983%_))
                       (if (##structure-direct-instance-of?
                            _g414526_
                            'HashTable::t)
                           _g414526_
                           (let ()
                             (##fast-call
                              cast-adapt
                              HashTable::interface
                              _g414526_))))))
               (gxc#__make-arithmetic-context
                _%rules411990%_
                _%predicates411986%_))))
        (gxc#optimize-arithmetic__%
         _%stx411979%_
         _%rules411980%_
         _%predicates411981%_
         _%pass411999%_))))
  (define gxc#optimize-arithmetic
    (lambda (_g414594_
             _g414595_
             _g414596_
             #!optional
             (_g414597_ '#!missing-argument))
      (cond ((##eq? _g414597_ '#!missing-argument)
             (gxc#optimize-arithmetic__0 _g414594_ _g414595_ _g414596_))
            (else
             (gxc#optimize-arithmetic__%
              _g414594_
              _g414595_
              _g414596_
              _g414597_)))))
  (define gxc#arithmetic-class
    (lambda (_%type411933%_)
      (if (##structure-instance-of? _%type411933%_ 'gxc#!class::t)
          (##unchecked-structure-ref _%type411933%_ '1 '#f '#f)
          '#f)))
  (define gxc#__arithmetic-domain
    (lambda (_%self411781%_ _%expr411782%_)
      (let* ((_%self411791%_ _%self411781%_)
             (_%$e411919%_
              (let* ((_%__stx414008414009%_ _%expr411782%_)
                     (_%$%g411804411823%_
                      (lambda ()
                        (let ()
                          (declare (not safe))
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid match target"
                           _%__stx414008414009%_)))))
                (let ((_%__kont414010414011%_
                       (lambda (_%$%g411806411867%_)
                         (let* ((_%h411890%_
                                 (##unchecked-structure-ref
                                  (##unchecked-structure-ref
                                   _%self411791%_
                                   '1
                                   '#f
                                   '#f)
                                  '2
                                  '#f
                                  '#f))
                                (_%key411893%_
                                 (let ()
                                   (##fast-call
                                    gxc#identifier-symbol
                                    _%$%g411806411867%_)))
                                (_%key411914%_
                                 (let ((_%owner411906%_ _%h411890%_)
                                       (_%candidate411908%_ _%key411893%_))
                                   _%candidate411908%_)))
                           (##fast-call
                            __hash-get
                            _%h411890%_
                            _%key411914%_))))
                      (_%__kont414012414013%_ (lambda () '#f)))
                  (if (let () (##fast-call gx#stx-pair? _%__stx414008414009%_))
                      (let ((_%$%e411807411835%_
                             (let ()
                               (##fast-call gx#stx-e _%__stx414008414009%_))))
                        (let ((_%$%tl411809411840%_
                               (##cdr _%$%e411807411835%_))
                              (_%$%hd411808411838%_
                               (##car _%$%e411807411835%_)))
                          (if (let ()
                                (##fast-call
                                 gx#identifier?
                                 _%$%hd411808411838%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-eq?
                                     '%#call
                                     _%$%hd411808411838%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl411809411840%_))
                                      (let ((_%$%e411810411843%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl411809411840%_))))
                                        (let ((_%$%tl411812411848%_
                                               (##cdr _%$%e411810411843%_))
                                              (_%$%hd411811411846%_
                                               (##car _%$%e411810411843%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%hd411811411846%_))
                                              (let ((_%$%e411813411851%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%hd411811411846%_))))
                                                (let ((_%$%tl411815411856%_
                                                       (##cdr _%$%e411813411851%_))
                                                      (_%$%hd411814411854%_
                                                       (##car _%$%e411813411851%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#identifier?
                                                         _%$%hd411814411854%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-eq?
                                                             '%#ref
                                                             _%$%hd411814411854%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%tl411815411856%_))
                      (let ((_%$%e411816411859%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl411815411856%_))))
                        (let ((_%$%tl411818411864%_
                               (##cdr _%$%e411816411859%_))
                              (_%$%hd411817411862%_
                               (##car _%$%e411816411859%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-null?
                                 _%$%tl411818411864%_))
                              (_%__kont414010414011%_ _%$%hd411817411862%_)
                              (_%__kont414012414013%_))))
                      (_%__kont414012414013%_))
                  (_%__kont414012414013%_))
              (_%__kont414012414013%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont414012414013%_))))
                                      (_%__kont414012414013%_))
                                  (_%__kont414012414013%_))
                              (_%__kont414012414013%_))))
                      (_%__kont414012414013%_))))))
        (if _%$e411919%_
            _%$e411919%_
            (let ((_%nominal411922%_
                   (gxc#arithmetic-class
                    (let ()
                      (##fast-call
                       gxc#apply-basic-expression-type
                       _%expr411782%_)))))
              (if (memq _%nominal411922%_
                        (##unchecked-structure-ref
                         (##unchecked-structure-ref _%self411791%_ '1 '#f '#f)
                         '3
                         '#f
                         '#f))
                  _%nominal411922%_
                  (let ((_%$%term411923411925%_
                         (let ()
                           (##fast-call gxc#proof-operand _%expr411782%_))))
                    (if _%$%term411923411925%_
                        (let ((_%term411927%_ _%$%term411923411925%_))
                          (let ((__tmp414599
                                 (lambda (_%domain411929%_)
                                   (if (let ((__tmp414601
                                              (lambda (_%p411931%_)
                                                (equal? (##unchecked-structure-ref
                                                         _%p411931%_
                                                         '1
                                                         '#f
                                                         '#f)
                                                        (cons _%domain411929%_
                                                              (cons _%term411927%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (__tmp414600
                                              (##unchecked-structure-ref
                                               _%self411791%_
                                               '4
                                               '#f
                                               '#f)))
                                         (##fast-call
                                          find
                                          __tmp414601
                                          __tmp414600))
                                       _%domain411929%_
                                       '#f)))
                                (__tmp414598
                                 (##unchecked-structure-ref
                                  (##unchecked-structure-ref
                                   _%self411791%_
                                   '1
                                   '#f
                                   '#f)
                                  '3
                                  '#f
                                  '#f)))
                            (##fast-call ormap__0 __tmp414599 __tmp414598)))
                        '#f))))))))
  (define gxc#arithmetic-domain
    (lambda (_%self411759%_ _%expr411760%_)
      (let ((_%self411769%_ _%self411759%_))
        (gxc#__arithmetic-domain _%self411769%_ _%expr411760%_))))
  (define gxc#observe-arithmetic-operands
    (lambda (_%terms411749%_ _%domains411750%_ _%test411751%_ _%facts411752%_)
      (let ((__tmp414602
             (lambda (_%term411754%_ _%out411755%_)
               (let ((_%domain411757%_
                      (gxc#arithmetic-class
                       (if (symbol? _%term411754%_)
                           (let ()
                             (##fast-call
                              gxc#optimizer-resolve-type
                              _%term411754%_))
                           (let ((__tmp414603
                                  (cons '%#quote (cons _%term411754%_ '()))))
                             (##fast-call
                              gxc#apply-basic-expression-type
                              __tmp414603))))))
                 (if (memq _%domain411757%_ _%domains411750%_)
                     (let ((__tmp414604
                            (cons _%domain411757%_ (cons _%term411754%_ '()))))
                       (##fast-call
                        gxc#observe
                        __tmp414604
                        _%test411751%_
                        _%out411755%_))
                     _%out411755%_)))))
        (##fast-call foldl__0 __tmp414602 _%facts411752%_ _%terms411749%_))))
  (define gxc#__computed-bound-facts
    (lambda (_%self411334%_ _%test411335%_ _%edge411336%_ _%facts411337%_)
      (let ((_%self411346%_ _%self411334%_))
        (letrec ((_%bound411358%_
                  (lambda (_%op411711%_
                           _%ref411712%_
                           _%expr411713%_
                           _%left?411714%_)
                    (let ((_%$%name411715411717%_
                           (let ()
                             (##fast-call gxc#proof-reference _%ref411712%_))))
                      (if _%$%name411715411717%_
                          (let* ((_%name411719%_ _%$%name411715411717%_)
                                 (_%$%domain411720411739%_
                                  (let* ((_%self411722%_ _%self411346%_)
                                         (_%expr411725%_ _%expr411713%_)
                                         (_%self411729%_ _%self411722%_))
                                    (gxc#__arithmetic-domain
                                     _%self411729%_
                                     _%expr411725%_))))
                            (if _%$%domain411720411739%_
                                (let* ((_%domain411741%_
                                        _%$%domain411720411739%_)
                                       (_%$%value411742411744%_ (##gensym)))
                                  (if _%$%value411742411744%_
                                      (let ((_%value411746%_
                                             _%$%value411742411744%_))
                                        (let ((__tmp414607
                                               (cons _%edge411336%_
                                                     (cons _%op411711%_
                                                           (cons (if _%left?411714%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%name411719%_
                             _%value411746%_)
                         (cons (if _%left?411714%_
                                   _%value411746%_
                                   _%name411719%_)
                               '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (__tmp414605
                                               (let ((__tmp414606
                                                      (cons _%domain411741%_
                                                            (cons _%value411746%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (##fast-call
                                                  gxc#observe
                                                  __tmp414606
                                                  _%test411335%_
                                                  _%facts411337%_))))
                                          (##fast-call
                                           gxc#observe
                                           __tmp414607
                                           _%test411335%_
                                           __tmp414605)))
                                      '#f))
                                '#f))
                          '#f)))))
          (let* ((_%__stx414144414145%_ _%test411335%_)
                 (_%$%g411361411388%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx414144414145%_)))))
            (let ((_%__kont414146414147%_
                   (lambda (_%$%g411363411448%_
                            _%$%g411364411449%_
                            _%$%g411365411450%_)
                     (let ((_%$%name411473411475%_
                            (let ()
                              (##fast-call
                               gxc#proof-operator
                               _%$%g411365411450%_))))
                       (if _%$%name411473411475%_
                           (let* ((_%name411477%_ _%$%name411473411475%_)
                                  (_%$%_411478411514%_
                                   (let* ((_%h411488%_
                                           (##unchecked-structure-ref
                                            (##unchecked-structure-ref
                                             _%self411346%_
                                             '1
                                             '#f
                                             '#f)
                                            '1
                                            '#f
                                            '#f))
                                          (_%key411491%_ _%name411477%_)
                                          (_%key411512%_
                                           (let ((_%owner411504%_ _%h411488%_)
                                                 (_%candidate411506%_
                                                  _%key411491%_))
                                             _%candidate411506%_)))
                                     (##fast-call
                                      __hash-get
                                      _%h411488%_
                                      _%key411512%_))))
                             (if _%$%_411478411514%_
                                 (let* ((_%_411517%_ _%$%_411478411514%_)
                                        (_%__stx414050414051%_
                                         (cons _%$%g411364411449%_
                                               (cons _%$%g411363411448%_ '())))
                                        (_%$%g411523411564%_
                                         (lambda ()
                                           (let ()
                                             (declare (not safe))
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%__stx414050414051%_)))))
                                   (let ((_%__kont414052414053%_
                                          (lambda (_%$%g411525411686%_
                                                   _%$%g411526411687%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%bound411358%_
                                               _%name411477%_
                                               _%$%g411526411687%_
                                               _%$%g411363411448%_
                                               '#t))))
                                         (_%__kont414054414055%_
                                          (lambda (_%$%g411542411622%_
                                                   _%$%g411543411623%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%bound411358%_
                                               _%name411477%_
                                               _%$%g411542411622%_
                                               _%$%g411364411449%_
                                               '#f))))
                                         (_%__kont414056414057%_
                                          (lambda (_%$%g411559411569%_) '#f)))
                                     (let ((_%__match414113414114%_
                                            (lambda (_%$%e411544411582%_
                                                     _%$%hd411545411585%_
                                                     _%$%tl411546411587%_
                                                     _%$%e411547411590%_
                                                     _%$%hd411548411593%_
                                                     _%$%tl411549411595%_)
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-eq?
                                                     '%#call
                                                     _%$%hd411548411593%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl411546411587%_))
                                                      (let ((_%$%e411550411598%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl411546411587%_))))
                                                        (let ((_%$%tl411552411603%_
                                                               (##cdr _%$%e411550411598%_))
                                                              (_%$%hd411551411601%_
                                                               (##car _%$%e411550411598%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%hd411551411601%_))
                      (let ((_%$%e411553411606%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd411551411601%_))))
                        (let ((_%$%tl411555411611%_
                               (##cdr _%$%e411553411606%_))
                              (_%$%hd411554411609%_
                               (##car _%$%e411553411606%_)))
                          (if (let ()
                                (##fast-call
                                 gx#identifier?
                                 _%$%hd411554411609%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-eq?
                                     '%#ref
                                     _%$%hd411554411609%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl411555411611%_))
                                      (let ((_%$%e411556411614%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl411555411611%_))))
                                        (let ((_%$%tl411558411619%_
                                               (##cdr _%$%e411556411614%_))
                                              (_%$%hd411557411617%_
                                               (##car _%$%e411556411614%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl411558411619%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl411552411603%_))
                                                  (_%__kont414054414055%_
                                                   _%$%hd411557411617%_
                                                   _%$%tl411549411595%_)
                                                  (_%__kont414056414057%_
                                                   _%__stx414050414051%_))
                                              (_%__kont414056414057%_
                                               _%__stx414050414051%_))))
                                      (_%__kont414056414057%_
                                       _%__stx414050414051%_))
                                  (_%__kont414056414057%_
                                   _%__stx414050414051%_))
                              (_%__kont414056414057%_ _%__stx414050414051%_))))
                      (_%__kont414056414057%_ _%__stx414050414051%_))))
              (_%__kont414056414057%_ _%__stx414050414051%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont414056414057%_
                                                   _%__stx414050414051%_)))))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%__stx414050414051%_))
                                           (let ((_%$%e411527411646%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%__stx414050414051%_))))
                                             (let ((_%$%tl411529411651%_
                                                    (##cdr _%$%e411527411646%_))
                                                   (_%$%hd411528411649%_
                                                    (##car _%$%e411527411646%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%hd411528411649%_))
                                                   (let ((_%$%e411530411654%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%hd411528411649%_))))
                                                     (let ((_%$%tl411532411659%_
                                                            (##cdr _%$%e411530411654%_))
                                                           (_%$%hd411531411657%_
                                                            (##car _%$%e411530411654%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#identifier?
                                                              _%$%hd411531411657%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-eq? '%#ref _%$%hd411531411657%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl411532411659%_))
                           (let ((_%$%e411533411662%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl411532411659%_))))
                             (let ((_%$%tl411535411667%_
                                    (##cdr _%$%e411533411662%_))
                                   (_%$%hd411534411665%_
                                    (##car _%$%e411533411662%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl411535411667%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%tl411529411651%_))
                                       (let ((_%$%e411536411670%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%tl411529411651%_))))
                                         (let ((_%$%tl411538411675%_
                                                (##cdr _%$%e411536411670%_))
                                               (_%$%hd411537411673%_
                                                (##car _%$%e411536411670%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%hd411537411673%_))
                                               (let ((_%$%e411539411678%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%hd411537411673%_))))
                                                 (let ((_%$%tl411541411683%_
                                                        (##cdr _%$%e411539411678%_))
                                                       (_%$%hd411540411681%_
                                                        (##car _%$%e411539411678%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#identifier?
                                                          _%$%hd411540411681%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-eq?
                                                              '%#call
                                                              _%$%hd411540411681%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-null? _%$%tl411538411675%_))
                       (_%__kont414052414053%_
                        _%$%tl411541411683%_
                        _%$%hd411534411665%_)
                       (_%__kont414056414057%_ _%__stx414050414051%_))
                   (_%__kont414056414057%_ _%__stx414050414051%_))
               (_%__kont414056414057%_ _%__stx414050414051%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%__kont414056414057%_
                                                _%__stx414050414051%_))))
                                       (_%__kont414056414057%_
                                        _%__stx414050414051%_))
                                   (_%__kont414056414057%_
                                    _%__stx414050414051%_))))
                           (_%__kont414056414057%_ _%__stx414050414051%_))
                       (_%__match414113414114%_
                        _%$%e411527411646%_
                        _%$%hd411528411649%_
                        _%$%tl411529411651%_
                        _%$%e411530411654%_
                        _%$%hd411531411657%_
                        _%$%tl411532411659%_))
                   (_%__kont414056414057%_ _%__stx414050414051%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont414056414057%_
                                                    _%__stx414050414051%_))))
                                           (_%__kont414056414057%_
                                            _%__stx414050414051%_)))))
                                 '#f))
                           '#f))))
                  (_%__kont414148414149%_ (lambda () '#f)))
              (if (let () (##fast-call gx#stx-pair? _%__stx414144414145%_))
                  (let ((_%$%e411366411400%_
                         (let ()
                           (##fast-call gx#stx-e _%__stx414144414145%_))))
                    (let ((_%$%tl411368411405%_ (##cdr _%$%e411366411400%_))
                          (_%$%hd411367411403%_ (##car _%$%e411366411400%_)))
                      (if (let ()
                            (##fast-call gx#identifier? _%$%hd411367411403%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-eq?
                                 '%#call
                                 _%$%hd411367411403%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%tl411368411405%_))
                                  (let ((_%$%e411369411408%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%tl411368411405%_))))
                                    (let ((_%$%tl411371411413%_
                                           (##cdr _%$%e411369411408%_))
                                          (_%$%hd411370411411%_
                                           (##car _%$%e411369411408%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%hd411370411411%_))
                                          (let ((_%$%e411372411416%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%hd411370411411%_))))
                                            (let ((_%$%tl411374411421%_
                                                   (##cdr _%$%e411372411416%_))
                                                  (_%$%hd411373411419%_
                                                   (##car _%$%e411372411416%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#identifier?
                                                     _%$%hd411373411419%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-eq?
                                                         '%#ref
                                                         _%$%hd411373411419%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl411374411421%_))
                                                          (let ((_%$%e411375411424%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl411374411421%_))))
                    (let ((_%$%tl411377411429%_ (##cdr _%$%e411375411424%_))
                          (_%$%hd411376411427%_ (##car _%$%e411375411424%_)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl411377411429%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl411371411413%_))
                              (let ((_%$%e411378411432%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl411371411413%_))))
                                (let ((_%$%tl411380411437%_
                                       (##cdr _%$%e411378411432%_))
                                      (_%$%hd411379411435%_
                                       (##car _%$%e411378411432%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl411380411437%_))
                                      (let ((_%$%e411381411440%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl411380411437%_))))
                                        (let ((_%$%tl411383411445%_
                                               (##cdr _%$%e411381411440%_))
                                              (_%$%hd411382411443%_
                                               (##car _%$%e411381411440%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl411383411445%_))
                                              (_%__kont414146414147%_
                                               _%$%hd411382411443%_
                                               _%$%hd411379411435%_
                                               _%$%hd411376411427%_)
                                              (_%__kont414148414149%_))))
                                      (_%__kont414148414149%_))))
                              (_%__kont414148414149%_))
                          (_%__kont414148414149%_))))
                  (_%__kont414148414149%_))
              (_%__kont414148414149%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont414148414149%_))))
                                          (_%__kont414148414149%_))))
                                  (_%__kont414148414149%_))
                              (_%__kont414148414149%_))
                          (_%__kont414148414149%_))))
                  (_%__kont414148414149%_))))))))
  (define gxc#computed-bound-facts
    (lambda (_%self411310%_ _%test411311%_ _%edge411312%_ _%facts411313%_)
      (let ((_%self411322%_ _%self411310%_))
        (gxc#__computed-bound-facts
         _%self411322%_
         _%test411311%_
         _%edge411312%_
         _%facts411313%_))))
  (define gxc#__arithmetic-true-facts
    (lambda (_%self411253%_ _%test411254%_ _%facts411255%_)
      (let ((_%self411264%_ _%self411253%_))
        (let ((_%domains411276%_
               (##unchecked-structure-ref
                (##unchecked-structure-ref _%self411264%_ '1 '#f '#f)
                '3
                '#f
                '#f))
              (_%atoms411279%_
               (let ((__tmp414608
                      (##unchecked-structure-ref _%self411264%_ '3 '#f '#f)))
                 (##fast-call
                  gxc#observed-conjuncts
                  _%test411254%_
                  __tmp414608
                  '#f
                  identity))))
          (for-each
           (lambda (_%atom411281%_)
             (if (let () (##fast-call ormap__0 pair? _%atom411281%_))
                 '#!void
                 (begin
                   (set! _%facts411255%_
                         (gxc#observe-arithmetic-operands
                          (cdr _%atom411281%_)
                          _%domains411276%_
                          _%test411254%_
                          (let ((__tmp414609 (cons 'true _%atom411281%_)))
                            (##fast-call
                             gxc#observe
                             __tmp414609
                             _%test411254%_
                             _%facts411255%_))))
                   (if (##fx= (length _%atom411281%_) '2)
                       (let ((_%domain411283%_
                              (gxc#arithmetic-class
                               (let ((__tmp414610 (car _%atom411281%_)))
                                 (##fast-call
                                  gxc#nominal-predicate-class
                                  __tmp414610)))))
                         (if (memq _%domain411283%_ _%domains411276%_)
                             (set! _%facts411255%_
                                   (let ((__tmp414611
                                          (cons _%domain411283%_
                                                (cons (cadr _%atom411281%_)
                                                      '()))))
                                     (##fast-call
                                      gxc#observe
                                      __tmp414611
                                      _%test411254%_
                                      _%facts411255%_)))
                             '#!void))
                       '#!void))))
           _%atoms411279%_)
          (let ((_%$e411307%_
                 (if (null? _%atoms411279%_)
                     (let* ((_%self411285%_ _%self411264%_)
                            (_%test411288%_ _%test411254%_)
                            (_%edge411291%_ 'true)
                            (_%facts411294%_ _%facts411255%_)
                            (_%self411298%_ _%self411285%_))
                       (gxc#__computed-bound-facts
                        _%self411298%_
                        _%test411288%_
                        _%edge411291%_
                        _%facts411294%_))
                     '#f)))
            (if _%$e411307%_ _%$e411307%_ _%facts411255%_))))))
  (define gxc#arithmetic-true-facts
    (lambda (_%self411230%_ _%test411231%_ _%facts411232%_)
      (let ((_%self411241%_ _%self411230%_))
        (gxc#__arithmetic-true-facts
         _%self411241%_
         _%test411231%_
         _%facts411232%_))))
  (define gxc#__arithmetic-false-context
    (lambda (_%self411093%_ _%test411094%_)
      (let* ((_%self411103%_ _%self411093%_)
             (_%facts411224%_
              (let* ((_%$%g411114411126%_
                      (let () (##fast-call gxc#proof-call__0 _%test411094%_)))
                     (_%$%else411116411160%_
                      (lambda ()
                        (let* ((_%self411134%_ _%self411103%_)
                               (_%test411137%_ _%test411094%_)
                               (_%edge411140%_ 'false)
                               (_%facts411143%_
                                (##unchecked-structure-ref
                                 _%self411103%_
                                 '4
                                 '#f
                                 '#f))
                               (_%self411147%_ _%self411134%_))
                          (gxc#__computed-bound-facts
                           _%self411147%_
                           _%test411137%_
                           _%edge411140%_
                           _%facts411143%_))))
                     (_%$%K411118411200%_
                      (lambda (_%y411163%_ _%x411164%_ _%op411165%_)
                        (if (let* ((_%h411174%_
                                    (##unchecked-structure-ref
                                     (##unchecked-structure-ref
                                      _%self411103%_
                                      '1
                                      '#f
                                      '#f)
                                     '1
                                     '#f
                                     '#f))
                                   (_%key411177%_ _%op411165%_)
                                   (_%key411198%_
                                    (let ((_%owner411190%_ _%h411174%_)
                                          (_%candidate411192%_ _%key411177%_))
                                      _%candidate411192%_)))
                              (##fast-call
                               __hash-get
                               _%h411174%_
                               _%key411198%_))
                            (gxc#observe-arithmetic-operands
                             (cons _%x411164%_ (cons _%y411163%_ '()))
                             (##unchecked-structure-ref
                              (##unchecked-structure-ref
                               _%self411103%_
                               '1
                               '#f
                               '#f)
                              '3
                              '#f
                              '#f)
                             _%test411094%_
                             (let ((__tmp414613
                                    (cons 'false
                                          (cons _%op411165%_
                                                (cons _%x411164%_
                                                      (cons _%y411163%_
                                                            '())))))
                                   (__tmp414612
                                    (##unchecked-structure-ref
                                     _%self411103%_
                                     '4
                                     '#f
                                     '#f)))
                               (##fast-call
                                gxc#observe
                                __tmp414613
                                _%test411094%_
                                __tmp414612)))
                            '#f))))
                (if (pair? _%$%g411114411126%_)
                    (let ((_%$%hd411119411203%_ (##car _%$%g411114411126%_))
                          (_%$%tl411120411205%_ (##cdr _%$%g411114411126%_)))
                      (let ((_%op411208%_ _%$%hd411119411203%_))
                        (if (pair? _%$%tl411120411205%_)
                            (let ((_%$%hd411121411210%_
                                   (##car _%$%tl411120411205%_))
                                  (_%$%tl411122411212%_
                                   (##cdr _%$%tl411120411205%_)))
                              (let ((_%x411215%_ _%$%hd411121411210%_))
                                (if (pair? _%$%tl411122411212%_)
                                    (let ((_%$%hd411123411217%_
                                           (##car _%$%tl411122411212%_))
                                          (_%$%tl411124411219%_
                                           (##cdr _%$%tl411122411212%_)))
                                      (let ((_%y411222%_ _%$%hd411123411217%_))
                                        (if (null? _%$%tl411124411219%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%K411118411200%_
                                               _%y411222%_
                                               _%x411215%_
                                               _%op411208%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else411116411160%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else411116411160%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%else411116411160%_)))))
                    (let () (declare (not safe)) (_%$%else411116411160%_))))))
        (if _%facts411224%_
            (let ((_%other411226%_
                   (let () (##fast-call __struct-copy _%self411103%_))))
              (##unchecked-structure-set!
               _%other411226%_
               _%facts411224%_
               '4
               '#f
               '#f)
              _%other411226%_)
            _%self411103%_))))
  (define gxc#arithmetic-false-context
    (lambda (_%self411071%_ _%test411072%_)
      (let ((_%self411081%_ _%self411071%_))
        (gxc#__arithmetic-false-context _%self411081%_ _%test411072%_))))
  (define gxc#__arithmetic-if%
    (lambda (_%self410925%_ _%stx410926%_)
      (let* ((_%self410935%_ _%self410925%_)
             (_%$%g410947410968%_
              (lambda (_%$%g410948410965%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g410948410965%_))))
             (_%$%g410946411068%_
              (lambda (_%$%g410948410971%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g410948410971%_))
                    (let ((_%$%e410952410973%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g410948410971%_))))
                      (let ((_%$%hd410953410976%_ (##car _%$%e410952410973%_))
                            (_%$%tl410954410978%_ (##cdr _%$%e410952410973%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl410954410978%_))
                            (let ((_%$%e410955410981%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl410954410978%_))))
                              (let ((_%$%hd410956410984%_
                                     (##car _%$%e410955410981%_))
                                    (_%$%tl410957410986%_
                                     (##cdr _%$%e410955410981%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl410957410986%_))
                                    (let ((_%$%e410958410989%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl410957410986%_))))
                                      (let ((_%$%hd410959410992%_
                                             (##car _%$%e410958410989%_))
                                            (_%$%tl410960410994%_
                                             (##cdr _%$%e410958410989%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl410960410994%_))
                                            (let ((_%$%e410961410997%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl410960410994%_))))
                                              (let ((_%$%hd410962411000%_
                                                     (##car _%$%e410961410997%_))
                                                    (_%$%tl410963411002%_
                                                     (##cdr _%$%e410961410997%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl410963411002%_))
                                                    (let ((_g414614_
                                                           (let ()
                                                             (##fast-call
                                                              gxc#expression-path-types
                                                              _%$%hd410956410984%_))))
                                                      (begin
                                                        #!void
                                                        (let ((_%yes-path411025%_
                                                               (##values-ref
                                                                _g414614_
                                                                0))
                                                              (_%no-path411026%_
                                                               (##values-ref
                                                                _g414614_
                                                                1)))
                                                          (let ((_%then411028%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call __struct-copy _%self410935%_))))
                    (##unchecked-structure-set!
                     _%then411028%_
                     (let* ((_%self411033%_ _%self410935%_)
                            (_%test411036%_ _%$%hd410956410984%_)
                            (_%facts411039%_
                             (##unchecked-structure-ref
                              _%self410935%_
                              '4
                              '#f
                              '#f))
                            (_%self411043%_ _%self411033%_))
                       (gxc#__arithmetic-true-facts
                        _%self411043%_
                        _%test411036%_
                        _%facts411039%_))
                     '4
                     '#f
                     '#f)
                    (let ((__tmp414615
                           (cons '%#if
                                 (cons (let ()
                                         (##fast-call
                                          gxc#compile-e__1
                                          _%self410935%_
                                          _%$%hd410956410984%_))
                                       (cons (let ((__tmp414616
                                                    (lambda ()
                                                      (let ()
                                                        (##fast-call
                                                         gxc#compile-e__1
                                                         _%then411028%_
                                                         _%$%hd410959410992%_)))))
                                               (##fast-call
                                                call-with-parameters__1
                                                __tmp414616
                                                gxc#current-compile-path-type
                                                _%yes-path411025%_))
                                             (cons (let ((__tmp414617
                                                          (lambda ()
                                                            (let ((__tmp414618
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let* ((_%self411053%_ _%self410935%_)
                                  (_%test411056%_ _%$%hd410956410984%_)
                                  (_%self411060%_ _%self411053%_))
                             (gxc#__arithmetic-false-context
                              _%self411060%_
                              _%test411056%_))))
                      (##fast-call
                       gxc#compile-e__1
                       __tmp414618
                       _%$%hd410962411000%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      call-with-parameters__1
                                                      __tmp414617
                                                      gxc#current-compile-path-type
                                                      _%no-path411026%_))
                                                   '()))))))
                      (##fast-call
                       gxc#xform-wrap-source
                       __tmp414615
                       _%stx410926%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g410947410968%_
                                                       _%$%g410948410971%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g410947410968%_
                                               _%$%g410948410971%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g410947410968%_
                                       _%$%g410948410971%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g410947410968%_ _%$%g410948410971%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g410947410968%_ _%$%g410948410971%_))))))
        (declare (not safe))
        (_%$%g410946411068%_ _%stx410926%_))))
  (define gxc#arithmetic-if%
    (lambda (_%self410903%_ _%stx410904%_)
      (let ((_%self410913%_ _%self410903%_))
        (gxc#__arithmetic-if% _%self410913%_ _%stx410904%_))))
  (define gxc#__proved-binary-result?
    (lambda (_%self410870%_
             _%entry410871%_
             _%x410872%_
             _%y410873%_
             _%stx410874%_
             _%facts410875%_)
      (let* ((_%self410884%_ _%self410870%_)
             (_%bounds410896%_
              (let ()
                (declare (not safe))
                (gxc#current-compile-fixnum-bounds)))
             (_%facts410898%_
              (let ((__tmp414621
                     (cons 'target-fixnum-range
                           (cons (car _%bounds410896%_)
                                 (cons (cdr _%bounds410896%_) '()))))
                    (__tmp414619
                     (let ((__tmp414620
                            (cons 'binary-operands
                                  (cons _%x410872%_ (cons _%y410873%_ '())))))
                       (##fast-call
                        gxc#observe
                        __tmp414620
                        _%stx410874%_
                        _%facts410875%_))))
                (##fast-call
                 gxc#observe
                 __tmp414621
                 _%stx410874%_
                 __tmp414619))))
        (for-each
         (lambda (_%term410901%_)
           (set! _%facts410898%_
                 (let ((__tmp414622
                        (cons (##direct-structure-ref
                               _%entry410871%_
                               '4
                               gxc#arithmetic-entry::t
                               '#f)
                              (cons _%term410901%_ '()))))
                   (##fast-call
                    gxc#observe
                    __tmp414622
                    _%stx410874%_
                    _%facts410898%_)))
           (if (exact-integer? _%term410901%_)
               (set! _%facts410898%_
                     (let ((__tmp414623
                            (cons 'at-most
                                  (cons _%term410901%_
                                        (cons _%term410901%_ '())))))
                       (##fast-call
                        gxc#observe
                        __tmp414623
                        _%stx410874%_
                        _%facts410898%_)))
               '#!void))
         (cons _%x410872%_ (cons _%y410873%_ '())))
        (eq? (##direct-structure-ref
              (let ((__tmp414625
                     (##unchecked-structure-ref _%self410884%_ '2 '#f '#f))
                    (__tmp414624
                     (cons (##direct-structure-ref
                            _%entry410871%_
                            '8
                            gxc#arithmetic-entry::t
                            '#f)
                           (cons _%x410872%_ (cons _%y410873%_ '())))))
                (##fast-call
                 gxc#inference-query__0
                 __tmp414625
                 _%facts410898%_
                 __tmp414624))
              '1
              gxc#inference-answer::t
              '#f)
             'proven))))
  (define gxc#proved-binary-result?
    (lambda (_%self410844%_
             _%entry410845%_
             _%x410846%_
             _%y410847%_
             _%stx410848%_
             _%facts410849%_)
      (let ((_%self410858%_ _%self410844%_))
        (gxc#__proved-binary-result?
         _%self410858%_
         _%entry410845%_
         _%x410846%_
         _%y410847%_
         _%stx410848%_
         _%facts410849%_))))
  (define gxc#__arithmetic-accepts?
    (lambda (_%entry410819%_ _%count410820%_)
      (let ((_%entry410829%_ _%entry410819%_))
        (if (fx>= _%count410820%_
                  (##unchecked-structure-ref _%entry410829%_ '2 '#f '#f))
            (let ((_%$e410841%_
                   (not (##unchecked-structure-ref
                         _%entry410829%_
                         '3
                         '#f
                         '#f))))
              (if _%$e410841%_
                  _%$e410841%_
                  (fx<= _%count410820%_
                        (##unchecked-structure-ref
                         _%entry410829%_
                         '3
                         '#f
                         '#f))))
            '#f))))
  (define gxc#arithmetic-accepts?
    (lambda (_%entry410797%_ _%count410798%_)
      (let ((_%entry410807%_ _%entry410797%_))
        (gxc#__arithmetic-accepts? _%entry410807%_ _%count410798%_))))
  (define gxc#arithmetic-proof-lowerer
    (lambda (_%pass410584%_)
      (if _%pass410584%_
          (let ((_%calls410586%_
                 (##unchecked-structure-ref
                  (##direct-structure-ref
                   _%pass410584%_
                   '1
                   gxc#::arithmetic::t
                   '#f)
                  '1
                  '#f
                  '#f))
                (_%classes410589%_
                 (##structure-ref
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-optimizer-info))
                  '5
                  gxc#optimizer-info::t
                  '#f)))
            (lambda (_%name410591%_
                     _%expr410592%_
                     _%args410593%_
                     _%facts410594%_)
              (let ((_%$%entries410595410629%_
                     (let* ((_%h410603%_ _%calls410586%_)
                            (_%key410606%_ _%name410591%_)
                            (_%key410627%_
                             (let ((_%owner410619%_ _%h410603%_)
                                   (_%candidate410621%_ _%key410606%_))
                               _%candidate410621%_)))
                       (##fast-call __hash-get _%h410603%_ _%key410627%_))))
                (if _%$%entries410595410629%_
                    (let* ((_%entries410632%_ _%$%entries410595410629%_)
                           (_%$%_410634410636%_
                            (##fx= (length _%args410593%_) '2)))
                      (if _%$%_410634410636%_
                          (let* ((_%_410638%_ _%$%_410634410636%_)
                                 (_%$%entry410639410679%_
                                  (let ((__tmp414626
                                         (lambda (_%entry410641%_)
                                           (let ((_%entry410652%_
                                                  _%entry410641%_))
                                             (if (##unchecked-structure-ref
                                                  _%entry410652%_
                                                  '8
                                                  '#f
                                                  '#f)
                                                 (if (##unchecked-structure-ref
                                                      _%entry410652%_
                                                      '6
                                                      '#f
                                                      '#f)
                                                     '#f
                                                     (let* ((_%entry410664%_
                                                             _%entry410652%_)
                                                            (_%count410667%_
                                                             '2)
                                                            (_%entry410671%_
                                                             _%entry410664%_))
                                                       (gxc#__arithmetic-accepts?
                                                        _%entry410671%_
                                                        _%count410667%_)))
                                                 '#f)))))
                                    (##fast-call
                                     find
                                     __tmp414626
                                     _%entries410632%_))))
                            (if _%$%entry410639410679%_
                                (let* ((_%entry410681%_
                                        _%$%entry410639410679%_)
                                       (_%$%call410682410684%_
                                        (let ()
                                          (##fast-call
                                           gxc#proof-call__%
                                           _%expr410592%_
                                           _%facts410594%_))))
                                  (if _%$%call410682410684%_
                                      (let* ((_%call410686%_
                                              _%$%call410682410684%_)
                                             (_%$%domain410687410689%_
                                              (##direct-structure-ref
                                               _%entry410681%_
                                               '4
                                               gxc#arithmetic-entry::t
                                               '#f)))
                                        (if _%$%domain410687410689%_
                                            (let* ((_%domain410696%_
                                                    _%$%domain410687410689%_)
                                                   (_%$%_410698410717%_
                                                    (let ((__tmp414627
                                                           (lambda (_%arg410700%_)
                                                             (eq? _%domain410696%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let* ((_%self410702%_ _%pass410584%_)
                                 (_%expr410705%_ _%arg410700%_)
                                 (_%self410709%_ _%self410702%_))
                            (gxc#__arithmetic-domain
                             _%self410709%_
                             _%expr410705%_))))))
              (##fast-call andmap__0 __tmp414627 _%args410593%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (if _%$%_410698410717%_
                                                  (let* ((_%_410719%_
                                                          _%$%_410698410717%_)
                                                         (_%$%_410720410754%_
                                                          (let* ((_%self410722%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%pass410584%_)
                         (_%entry410725%_ _%entry410681%_)
                         (_%x410728%_ (cadr _%call410686%_))
                         (_%y410731%_ (caddr _%call410686%_))
                         (_%stx410734%_ _%expr410592%_)
                         (_%facts410737%_ _%facts410594%_)
                         (_%self410741%_ _%self410722%_))
                    (gxc#__proved-binary-result?
                     _%self410741%_
                     _%entry410725%_
                     _%x410728%_
                     _%y410731%_
                     _%stx410734%_
                     _%facts410737%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if _%$%_410720410754%_
                                                        (let ((_%_410756%_
                                                               _%$%_410720410754%_))
                                                          (let ((_%raw410759%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ((__tmp414628
                                (cons '%#call
                                      (cons (cons '%#ref
                                                  (cons (##direct-structure-ref
                                                         _%entry410681%_
                                                         '5
                                                         gxc#arithmetic-entry::t
                                                         '#f)
                                                        '()))
                                            _%args410593%_))))
                           (##fast-call
                            gxc#xform-wrap-source
                            __tmp414628
                            _%expr410592%_)))
                        (_%result410760%_
                         (##direct-structure-ref
                          _%entry410681%_
                          '7
                          gxc#arithmetic-entry::t
                          '#f)))
                    (cons _%raw410759%_
                          (if (eq? _%result410760%_
                                   (gxc#arithmetic-class
                                    (let ()
                                      (##fast-call
                                       gxc#apply-basic-expression-type
                                       _%expr410592%_))))
                              '#f
                              (let* ((_%h410771%_ _%classes410589%_)
                                     (_%key410774%_ _%result410760%_)
                                     (_%key410795%_
                                      (let ((_%owner410787%_ _%h410771%_)
                                            (_%candidate410789%_
                                             _%key410774%_))
                                        _%candidate410789%_)))
                                (##fast-call
                                 __hash-get
                                 _%h410771%_
                                 _%key410795%_))))))
                '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '#f))
                                            '#f))
                                      '#f))
                                '#f))
                          '#f))
                    '#f))))
          '#f)))
  (define gxc#__arithmetic-fold-steps
    (lambda (_%self410488%_
             _%stx410489%_
             _%entry410490%_
             _%operands410491%_
             _%asserted410492%_)
      (let* ((_%self410501%_ _%self410488%_) (_%entry410506%_ _%entry410490%_))
        (let _%loop410516%_ ((_%left410518%_
                              (let ((_%$e410581%_
                                     (let ((__tmp414634
                                            (car _%operands410491%_)))
                                       (##fast-call
                                        gxc#proof-operand
                                        __tmp414634))))
                                (if _%$e410581%_ _%$e410581%_ (##gensym))))
                             (_%rest410519%_ (cdr _%operands410491%_))
                             (_%steps410520%_ '()))
          (let* ((_%right410525%_
                  (let ((_%$e410522%_
                         (let ((__tmp414629 (car _%rest410519%_)))
                           (##fast-call gxc#proof-operand __tmp414629))))
                    (if _%$e410522%_ _%$e410522%_ (##gensym))))
                 (_%last?410527%_ (null? (cdr _%rest410519%_)))
                 (_%direct?410568%_
                  (let ((_%$e410529%_
                         (if _%last?410527%_
                             (if (##unchecked-structure-ref
                                  _%entry410506%_
                                  '6
                                  '#f
                                  '#f)
                                 (eq? _%asserted410492%_
                                      (##unchecked-structure-ref
                                       _%entry410506%_
                                       '7
                                       '#f
                                       '#f))
                                 '#f)
                             '#f)))
                    (if _%$e410529%_
                        _%$e410529%_
                        (let* ((_%self410532%_ _%self410501%_)
                               (_%entry410535%_ _%entry410506%_)
                               (_%x410538%_ _%left410518%_)
                               (_%y410541%_ _%right410525%_)
                               (_%stx410544%_ _%stx410489%_)
                               (_%facts410547%_
                                (##unchecked-structure-ref
                                 _%self410501%_
                                 '4
                                 '#f
                                 '#f))
                               (_%self410551%_ _%self410532%_))
                          (gxc#__proved-binary-result?
                           _%self410551%_
                           _%entry410535%_
                           _%x410538%_
                           _%y410541%_
                           _%stx410544%_
                           _%facts410547%_)))))
                 (_%op410570%_
                  (if _%direct?410568%_
                      (##unchecked-structure-ref _%entry410506%_ '5 '#f '#f)
                      (##unchecked-structure-ref _%entry410506%_ '6 '#f '#f))))
            (if _%op410570%_
                (if _%last?410527%_
                    (reverse (cons _%op410570%_ _%steps410520%_))
                    (let ((_%literal410573%_
                           (let ((__tmp414630
                                  (##unchecked-structure-ref
                                   _%entry410506%_
                                   '1
                                   '#f
                                   '#f)))
                             (##fast-call
                              gxc#inference-integer-result
                              __tmp414630
                              _%left410518%_
                              _%right410525%_))))
                      (if (or (not _%literal410573%_)
                              (let ()
                                (##fast-call
                                 gxc#compile-target-fixnum?
                                 _%literal410573%_)))
                          (let ((__tmp414633
                                 (let ((_%$e410578%_ _%literal410573%_))
                                   (if _%$e410578%_ _%$e410578%_ (##gensym))))
                                (__tmp414632 (cdr _%rest410519%_))
                                (__tmp414631
                                 (cons _%op410570%_ _%steps410520%_)))
                            (declare (not safe))
                            (_%loop410516%_
                             __tmp414633
                             __tmp414632
                             __tmp414631))
                          '#f)))
                '#f))))))
  (define gxc#arithmetic-fold-steps
    (lambda (_%self410460%_
             _%stx410461%_
             _%entry410462%_
             _%operands410463%_
             _%asserted410464%_)
      (let* ((_%self410473%_ _%self410460%_) (_%entry410478%_ _%entry410462%_))
        (gxc#__arithmetic-fold-steps
         _%self410473%_
         _%stx410461%_
         _%entry410478%_
         _%operands410463%_
         _%asserted410464%_))))
  (define gxc#__emit-arithmetic-fold
    (lambda (_%id410401%_ _%operands410402%_ _%steps410403%_ _%entry410404%_)
      (let ((_%entry410413%_ _%entry410404%_))
        (letrec ((_%fold410425%_
                  (lambda (_%left410446%_ _%rest410447%_ _%steps410448%_)
                    (let ((_%call410450%_
                           (cons '%#call
                                 (cons (cons '%#ref
                                             (cons (car _%steps410448%_) '()))
                                       (cons _%left410446%_
                                             (cons (car _%rest410447%_)
                                                   '()))))))
                      (if (null? (cdr _%steps410448%_))
                          _%call410450%_
                          (if (eq? (car _%steps410448%_)
                                   (##unchecked-structure-ref
                                    _%entry410413%_
                                    '5
                                    '#f
                                    '#f))
                              (let ((__tmp414636 (cdr _%rest410447%_))
                                    (__tmp414635 (cdr _%steps410448%_)))
                                (declare (not safe))
                                (_%fold410425%_
                                 _%call410450%_
                                 __tmp414636
                                 __tmp414635))
                              (let* ((_%value410455%_
                                      (let ()
                                        (##fast-call
                                         gxc#generate-runtime-temporary__0)))
                                     (_%ref410457%_
                                      (cons '%#ref
                                            (cons _%value410455%_ '()))))
                                (cons '%#let-values
                                      (cons (cons (cons (cons _%value410455%_
                                                              '())
                                                        (cons _%call410450%_
                                                              '()))
                                                  '())
                                            (cons (cons '%#if
                                                        (cons _%ref410457%_
                                                              (cons (let ((__tmp414638
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   (cdr _%rest410447%_))
                                  (__tmp414637 (cdr _%steps410448%_)))
                              (declare (not safe))
                              (_%fold410425%_
                               _%ref410457%_
                               __tmp414638
                               __tmp414637))
                            (cons (cons '%#quote (cons '#f '())) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '()))))))))))
          (if (and (null? (cdr _%steps410403%_))
                   (eq? (car _%steps410403%_)
                        (##unchecked-structure-ref
                         _%entry410413%_
                         '5
                         '#f
                         '#f)))
              (cons '%#call
                    (cons (cons '%#ref
                                (cons (##unchecked-structure-ref
                                       _%entry410413%_
                                       '5
                                       '#f
                                       '#f)
                                      '()))
                          _%operands410402%_))
              (let* ((_%ids410429%_
                      (map (lambda (_%_410427%_)
                             (let ()
                               (##fast-call
                                gxc#generate-runtime-temporary__0)))
                           _%operands410402%_))
                     (_%refs410433%_
                      (map (lambda (_%id410431%_)
                             (cons '%#ref (cons _%id410431%_ '())))
                           _%ids410429%_))
                     (_%fast410435%_
                      (let ((__tmp414640 (car _%refs410433%_))
                            (__tmp414639 (cdr _%refs410433%_)))
                        (declare (not safe))
                        (_%fold410425%_
                         __tmp414640
                         __tmp414639
                         _%steps410403%_))))
                (cons '%#let-values
                      (cons (map (lambda (_%id410438%_ _%expr410439%_)
                                   (cons (cons _%id410438%_ '())
                                         (cons _%expr410439%_ '())))
                                 _%ids410429%_
                                 _%operands410402%_)
                            (cons (if (memq (##unchecked-structure-ref
                                             _%entry410413%_
                                             '6
                                             '#f
                                             '#f)
                                            _%steps410403%_)
                                      (let* ((_%value410441%_
                                              (let ()
                                                (##fast-call
                                                 gxc#generate-runtime-temporary__0)))
                                             (_%ref410443%_
                                              (cons '%#ref
                                                    (cons _%value410441%_
                                                          '()))))
                                        (cons '%#let-values
                                              (cons (cons (cons (cons _%value410441%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '())
                        (cons _%fast410435%_ '()))
                  '())
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons '%#if
                                                                (cons _%ref410443%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%ref410443%_
                                    (cons (cons '%#call
                                                (cons (cons '%#ref
                                                            (cons _%id410401%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              _%refs410433%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '()))))
                  '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      _%fast410435%_)
                                  '())))))))))
  (define gxc#emit-arithmetic-fold
    (lambda (_%id410377%_ _%operands410378%_ _%steps410379%_ _%entry410380%_)
      (let ((_%entry410389%_ _%entry410380%_))
        (gxc#__emit-arithmetic-fold
         _%id410377%_
         _%operands410378%_
         _%steps410379%_
         _%entry410389%_))))
  (define gxc#select-arithmetic
    (lambda (_%self410255%_
             _%stx410256%_
             _%id410257%_
             _%args410258%_
             _%entries410259%_
             _%asserted410260%_
             _%domain-of410261%_
             _%use410262%_)
      (let ((_%$%count410263410265%_ (length _%args410258%_)))
        (if _%$%count410263410265%_
            (let* ((_%count410267%_ _%$%count410263410265%_)
                   (_%$%_410268410270%_ (pair? _%args410258%_)))
              (if _%$%_410268410270%_
                  (let* ((_%_410272%_ _%$%_410268410270%_)
                         (_%$%domain410273410275%_
                          (_%domain-of410261%_ (car _%args410258%_))))
                    (if _%$%domain410273410275%_
                        (let* ((_%domain410277%_ _%$%domain410273410275%_)
                               (_%$%entry410278410323%_
                                (let ((__tmp414641
                                       (lambda (_%entry410280%_)
                                         (let ((_%entry410296%_
                                                _%entry410280%_))
                                           (if (eq? _%domain410277%_
                                                    (##unchecked-structure-ref
                                                     _%entry410296%_
                                                     '4
                                                     '#f
                                                     '#f))
                                               (let* ((_%entry410308%_
                                                       _%entry410296%_)
                                                      (_%count410311%_
                                                       _%count410267%_)
                                                      (_%entry410315%_
                                                       _%entry410308%_))
                                                 (gxc#__arithmetic-accepts?
                                                  _%entry410315%_
                                                  _%count410311%_))
                                               '#f)))))
                                  (##fast-call
                                   find
                                   __tmp414641
                                   _%entries410259%_))))
                          (if _%$%entry410278410323%_
                              (let* ((_%entry410325%_ _%$%entry410278410323%_)
                                     (_%$%_410326410330%_
                                      (let ((__tmp414643
                                             (lambda (_%arg410328%_)
                                               (eq? _%domain410277%_
                                                    (_%domain-of410261%_
                                                     _%arg410328%_))))
                                            (__tmp414642 (cdr _%args410258%_)))
                                        (##fast-call
                                         andmap__0
                                         __tmp414643
                                         __tmp414642))))
                                (if _%$%_410326410330%_
                                    (let* ((_%_410332%_ _%$%_410326410330%_)
                                           (_%entry410335%_ _%entry410325%_))
                                      (if (##unchecked-structure-ref
                                           _%entry410335%_
                                           '8
                                           '#f
                                           '#f)
                                          (let ((_%$%steps410342410373%_
                                                 (let* ((_%self410344%_
                                                         _%self410255%_)
                                                        (_%stx410347%_
                                                         _%stx410256%_)
                                                        (_%entry410350%_
                                                         _%entry410335%_)
                                                        (_%operands410353%_
                                                         _%args410258%_)
                                                        (_%asserted410356%_
                                                         (if (eq? (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##fast-call gxc#proof-operator _%id410257%_))
                          (##unchecked-structure-ref
                           _%entry410335%_
                           '1
                           '#f
                           '#f))
                     _%asserted410260%_
                     '#f))
                (_%self410360%_ _%self410344%_)
                (_%entry410369%_ _%entry410350%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (gxc#__arithmetic-fold-steps
                                                    _%self410360%_
                                                    _%stx410347%_
                                                    _%entry410369%_
                                                    _%operands410353%_
                                                    _%asserted410356%_))))
                                            (if _%$%steps410342410373%_
                                                (let ((_%steps410375%_
                                                       _%$%steps410342410373%_))
                                                  (_%use410262%_
                                                   _%entry410335%_
                                                   _%steps410375%_))
                                                '#f))
                                          (_%use410262%_ _%entry410335%_ '#f)))
                                    '#f))
                              '#f))
                        '#f))
                  '#f))
            '#f))))
  (define gxc#__arithmetic-result-domain
    (lambda (_%entry410233%_ _%steps410234%_)
      (let ((_%entry410243%_ _%entry410233%_))
        (if (and _%steps410234%_
                 (memq (##unchecked-structure-ref _%entry410243%_ '6 '#f '#f)
                       _%steps410234%_))
            'guarded
            (##unchecked-structure-ref _%entry410243%_ '7 '#f '#f)))))
  (define gxc#arithmetic-result-domain
    (lambda (_%entry410211%_ _%steps410212%_)
      (let ((_%entry410221%_ _%entry410211%_))
        (gxc#__arithmetic-result-domain _%entry410221%_ _%steps410212%_))))
  (define gxc#arithmetic-result-refiner
    (lambda (_%pass410080%_)
      (if _%pass410080%_
          (let ((_%calls410082%_
                 (##unchecked-structure-ref
                  (##direct-structure-ref
                   _%pass410080%_
                   '1
                   gxc#::arithmetic::t
                   '#f)
                  '1
                  '#f
                  '#f))
                (_%classes410085%_
                 (##structure-ref
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-optimizer-info))
                  '5
                  gxc#optimizer-info::t
                  '#f)))
            (lambda (_%stx410087%_
                     _%id410088%_
                     _%args410089%_
                     _%declared410090%_)
              (let ((_%$%entries410091410125%_
                     (let* ((_%h410099%_ _%calls410082%_)
                            (_%key410102%_
                             (let ()
                               (##fast-call
                                gxc#identifier-symbol
                                _%id410088%_)))
                            (_%key410123%_
                             (let ((_%owner410115%_ _%h410099%_)
                                   (_%candidate410117%_ _%key410102%_))
                               _%candidate410117%_)))
                       (##fast-call __hash-get _%h410099%_ _%key410123%_))))
                (if _%$%entries410091410125%_
                    (let* ((_%entries410128%_ _%$%entries410091410125%_)
                           (_%$%domain410130410132%_
                            (gxc#arithmetic-class _%declared410090%_)))
                      (if _%$%domain410130410132%_
                          (let* ((_%domain410134%_ _%$%domain410130410132%_)
                                 (_%$%_410135410137%_
                                  (not (eq? _%domain410134%_
                                            (##direct-structure-ref
                                             (car _%entries410128%_)
                                             '7
                                             gxc#arithmetic-entry::t
                                             '#f)))))
                            (if _%$%_410135410137%_
                                (let* ((_%_410139%_ _%$%_410135410137%_)
                                       (_%$%_410140410142%_
                                        (let ()
                                          (##fast-call
                                           gxc#proof-operator
                                           _%id410088%_))))
                                  (if _%$%_410140410142%_
                                      (let* ((_%_410144%_ _%$%_410140410142%_)
                                             (_%$%result410145410172%_
                                              (gxc#select-arithmetic
                                               _%pass410080%_
                                               _%stx410087%_
                                               _%id410088%_
                                               _%args410089%_
                                               _%entries410128%_
                                               '#f
                                               (lambda (_%$%g410146410148%_)
                                                 (let* ((_%self410151%_
                                                         _%pass410080%_)
                                                        (_%expr410154%_
                                                         _%$%g410146410148%_)
                                                        (_%self410158%_
                                                         _%self410151%_))
                                                   (gxc#__arithmetic-domain
                                                    _%self410158%_
                                                    _%expr410154%_)))
                                               gxc#arithmetic-result-domain)))
                                        (if _%$%result410145410172%_
                                            (let ((_%result410174%_
                                                   _%$%result410145410172%_))
                                              (if (eq? _%result410174%_
                                                       'guarded)
                                                  '#f
                                                  (let* ((_%h410185%_
                                                          _%classes410085%_)
                                                         (_%key410188%_
                                                          _%result410174%_)
                                                         (_%key410209%_
                                                          (let ((_%owner410201%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%h410185%_)
                        (_%candidate410203%_ _%key410188%_))
                    _%candidate410203%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     __hash-get
                                                     _%h410185%_
                                                     _%key410209%_))))
                                            '#f))
                                      '#f))
                                '#f))
                          '#f))
                    '#f))))
          '#f)))
  (define gxc#lower-arithmetic
    (lambda (_%self409998%_
             _%stx409999%_
             _%id410000%_
             _%args410001%_
             _%entries410002%_
             _%asserted410003%_)
      (let* ((_%args410009%_
              (map (lambda (_%$%g410004410006%_)
                     (let ()
                       (##fast-call
                        gxc#compile-e__1
                        _%self409998%_
                        _%$%g410004410006%_)))
                   _%args410001%_))
             (__tmp414644
              (let ((_%$e410077%_
                     (gxc#select-arithmetic
                      _%self409998%_
                      _%stx409999%_
                      _%id410000%_
                      _%args410009%_
                      _%entries410002%_
                      _%asserted410003%_
                      (lambda (_%$%g410010410012%_)
                        (let* ((_%self410015%_ _%self409998%_)
                               (_%expr410018%_ _%$%g410010410012%_)
                               (_%self410022%_ _%self410015%_))
                          (gxc#__arithmetic-domain
                           _%self410022%_
                           _%expr410018%_)))
                      (lambda (_%entry410032%_ _%steps410033%_)
                        (let ((_%entry410042%_ _%entry410032%_))
                          (if _%steps410033%_
                              (let* ((_%id410054%_ _%id410000%_)
                                     (_%operands410057%_ _%args410009%_)
                                     (_%steps410060%_ _%steps410033%_)
                                     (_%entry410063%_ _%entry410042%_)
                                     (_%entry410067%_ _%entry410063%_))
                                (gxc#__emit-arithmetic-fold
                                 _%id410054%_
                                 _%operands410057%_
                                 _%steps410060%_
                                 _%entry410067%_))
                              (cons '%#call
                                    (cons (cons '%#ref
                                                (cons (##unchecked-structure-ref
                                                       _%entry410042%_
                                                       '5
                                                       '#f
                                                       '#f)
                                                      '()))
                                          _%args410009%_))))))))
                (if _%$e410077%_
                    _%$e410077%_
                    (cons '%#call
                          (cons (cons '%#ref (cons _%id410000%_ '()))
                                _%args410009%_))))))
        (##fast-call gxc#xform-wrap-source __tmp414644 _%stx409999%_))))
  (define gxc#__arithmetic-source-domain
    (lambda (_%self409806%_ _%expr409807%_ _%asserted409808%_)
      (let* ((_%self409817%_ _%self409806%_)
             (_%domain409978%_
              (let* ((_%__stx414200414201%_ _%expr409807%_)
                     (_%$%g409830409850%_
                      (lambda ()
                        (let ()
                          (declare (not safe))
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid match target"
                           _%__stx414200414201%_)))))
                (let ((_%__kont414202414203%_
                       (lambda (_%$%g409832409894%_ _%$%g409833409895%_)
                         (let ((_%$%entries409912409946%_
                                (let* ((_%h409920%_
                                        (##unchecked-structure-ref
                                         (##unchecked-structure-ref
                                          _%self409817%_
                                          '1
                                          '#f
                                          '#f)
                                         '1
                                         '#f
                                         '#f))
                                       (_%key409923%_
                                        (let ()
                                          (##fast-call
                                           gxc#proof-operator
                                           _%$%g409833409895%_)))
                                       (_%key409944%_
                                        (let ((_%owner409936%_ _%h409920%_)
                                              (_%candidate409938%_
                                               _%key409923%_))
                                          _%candidate409938%_)))
                                  (##fast-call
                                   __hash-get
                                   _%h409920%_
                                   _%key409944%_))))
                           (if _%$%entries409912409946%_
                               (let ((_%entries409949%_
                                      _%$%entries409912409946%_))
                                 (gxc#select-arithmetic
                                  _%self409817%_
                                  _%expr409807%_
                                  _%$%g409833409895%_
                                  _%$%g409832409894%_
                                  _%entries409949%_
                                  _%asserted409808%_
                                  (lambda (_%$%g409951409953%_)
                                    (let* ((_%self409956%_ _%self409817%_)
                                           (_%expr409959%_ _%$%g409951409953%_)
                                           (_%asserted409962%_ '#f)
                                           (_%self409966%_ _%self409956%_))
                                      (gxc#__arithmetic-source-domain
                                       _%self409966%_
                                       _%expr409959%_
                                       _%asserted409962%_)))
                                  gxc#arithmetic-result-domain))
                               '#f))))
                      (_%__kont414204414205%_ (lambda () '#f)))
                  (if (let () (##fast-call gx#stx-pair? _%__stx414200414201%_))
                      (let ((_%$%e409834409862%_
                             (let ()
                               (##fast-call gx#stx-e _%__stx414200414201%_))))
                        (let ((_%$%tl409836409867%_
                               (##cdr _%$%e409834409862%_))
                              (_%$%hd409835409865%_
                               (##car _%$%e409834409862%_)))
                          (if (let ()
                                (##fast-call
                                 gx#identifier?
                                 _%$%hd409835409865%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-eq?
                                     '%#call
                                     _%$%hd409835409865%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl409836409867%_))
                                      (let ((_%$%e409837409870%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl409836409867%_))))
                                        (let ((_%$%tl409839409875%_
                                               (##cdr _%$%e409837409870%_))
                                              (_%$%hd409838409873%_
                                               (##car _%$%e409837409870%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%hd409838409873%_))
                                              (let ((_%$%e409840409878%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%hd409838409873%_))))
                                                (let ((_%$%tl409842409883%_
                                                       (##cdr _%$%e409840409878%_))
                                                      (_%$%hd409841409881%_
                                                       (##car _%$%e409840409878%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#identifier?
                                                         _%$%hd409841409881%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-eq?
                                                             '%#ref
                                                             _%$%hd409841409881%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%tl409842409883%_))
                      (let ((_%$%e409843409886%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl409842409883%_))))
                        (let ((_%$%tl409845409891%_
                               (##cdr _%$%e409843409886%_))
                              (_%$%hd409844409889%_
                               (##car _%$%e409843409886%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-null?
                                 _%$%tl409845409891%_))
                              (_%__kont414202414203%_
                               _%$%tl409839409875%_
                               _%$%hd409844409889%_)
                              (_%__kont414204414205%_))))
                      (_%__kont414204414205%_))
                  (_%__kont414204414205%_))
              (_%__kont414204414205%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont414204414205%_))))
                                      (_%__kont414204414205%_))
                                  (_%__kont414204414205%_))
                              (_%__kont414204414205%_))))
                      (_%__kont414204414205%_))))))
        (if (or (not _%domain409978%_) (eq? _%domain409978%_ 'guarded))
            (let* ((_%self409983%_ _%self409817%_)
                   (_%expr409986%_ _%expr409807%_)
                   (_%self409990%_ _%self409983%_))
              (gxc#__arithmetic-domain _%self409990%_ _%expr409986%_))
            _%domain409978%_))))
  (define gxc#arithmetic-source-domain
    (lambda (_%self409783%_ _%expr409784%_ _%asserted409785%_)
      (let ((_%self409794%_ _%self409783%_))
        (gxc#__arithmetic-source-domain
         _%self409794%_
         _%expr409784%_
         _%asserted409785%_))))
  (define gxc#__arithmetic-expression
    (lambda (_%self409592%_ _%stx409593%_ _%asserted409594%_)
      (let* ((_%self409603%_ _%self409592%_)
             (_%__stx414242414243%_ _%stx409593%_)
             (_%$%g409616409645%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx414242414243%_)))))
        (let ((_%__kont414244414245%_
               (lambda (_%$%g409618409711%_ _%$%g409619409712%_)
                 (let ((_%$%entries409733409767%_
                        (let* ((_%h409741%_
                                (##unchecked-structure-ref
                                 (##unchecked-structure-ref
                                  _%self409603%_
                                  '1
                                  '#f
                                  '#f)
                                 '1
                                 '#f
                                 '#f))
                               (_%key409744%_
                                (let ()
                                  (##fast-call
                                   gxc#proof-operator
                                   _%$%g409619409712%_)))
                               (_%key409765%_
                                (let ((_%owner409757%_ _%h409741%_)
                                      (_%candidate409759%_ _%key409744%_))
                                  _%candidate409759%_)))
                          (##fast-call __hash-get _%h409741%_ _%key409765%_))))
                   (if _%$%entries409733409767%_
                       (let ((_%entries409770%_ _%$%entries409733409767%_))
                         (gxc#lower-arithmetic
                          _%self409603%_
                          _%stx409593%_
                          _%$%g409619409712%_
                          (let ((__tmp414645
                                 (lambda (_%$%g409772409775%_
                                          _%$%g409773409777%_)
                                   (cons _%$%g409772409775%_
                                         _%$%g409773409777%_))))
                            (##fast-call
                             foldr__0
                             __tmp414645
                             '()
                             _%$%g409618409711%_))
                          _%entries409770%_
                          _%asserted409594%_))
                       '#f))))
              (_%__kont414248414249%_ (lambda () '#f)))
          (let ((_%__match414291414292%_
                 (lambda (_%$%e409620409657%_
                          _%$%hd409621409660%_
                          _%$%tl409622409662%_
                          _%$%e409623409665%_
                          _%$%hd409624409668%_
                          _%$%tl409625409670%_
                          _%$%e409626409673%_
                          _%$%hd409627409676%_
                          _%$%tl409628409678%_
                          _%$%e409629409681%_
                          _%$%hd409630409684%_
                          _%$%tl409631409686%_
                          _%__splice414246414247%_
                          _%$%target409632409689%_
                          _%$%tl409634409691%_)
                   (letrec ((_%$%loop409635409694%_
                             (lambda (_%$%hd409633409697%_
                                      _%$%arg409639409699%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd409633409697%_))
                                   (let ((_%$%e409636409701%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd409633409697%_))))
                                     (let ((_%$%lp-tl409638409706%_
                                            (##cdr _%$%e409636409701%_))
                                           (_%$%lp-hd409637409704%_
                                            (##car _%$%e409636409701%_)))
                                       (let ((__tmp414646
                                              (cons _%$%lp-hd409637409704%_
                                                    _%$%arg409639409699%_)))
                                         (declare (not safe))
                                         (_%$%loop409635409694%_
                                          _%$%lp-tl409638409706%_
                                          __tmp414646))))
                                   (let ((_%$%arg409640409709%_
                                          (reverse _%$%arg409639409699%_)))
                                     (_%__kont414244414245%_
                                      _%$%arg409640409709%_
                                      _%$%hd409630409684%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop409635409694%_
                        _%$%target409632409689%_
                        '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx414242414243%_))
                (let ((_%$%e409620409657%_
                       (let () (##fast-call gx#stx-e _%__stx414242414243%_))))
                  (let ((_%$%tl409622409662%_ (##cdr _%$%e409620409657%_))
                        (_%$%hd409621409660%_ (##car _%$%e409620409657%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd409621409660%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#call
                               _%$%hd409621409660%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl409622409662%_))
                                (let ((_%$%e409623409665%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl409622409662%_))))
                                  (let ((_%$%tl409625409670%_
                                         (##cdr _%$%e409623409665%_))
                                        (_%$%hd409624409668%_
                                         (##car _%$%e409623409665%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd409624409668%_))
                                        (let ((_%$%e409626409673%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd409624409668%_))))
                                          (let ((_%$%tl409628409678%_
                                                 (##cdr _%$%e409626409673%_))
                                                (_%$%hd409627409676%_
                                                 (##car _%$%e409626409673%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#identifier?
                                                   _%$%hd409627409676%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-eq?
                                                       '%#ref
                                                       _%$%hd409627409676%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl409628409678%_))
                                                        (let ((_%$%e409629409681%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl409628409678%_))))
                  (let ((_%$%tl409631409686%_ (##cdr _%$%e409629409681%_))
                        (_%$%hd409630409684%_ (##car _%$%e409629409681%_)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl409631409686%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-pair/null?
                               _%$%tl409625409670%_))
                            (let ((_%__splice414246414247%_
                                   (let ()
                                     (##fast-call
                                      gx#syntax-split-splice->vector
                                      _%$%tl409625409670%_
                                      '0))))
                              (let ((_%$%tl409634409691%_
                                     (##vector-ref
                                      _%__splice414246414247%_
                                      '1))
                                    (_%$%target409632409689%_
                                     (##vector-ref
                                      _%__splice414246414247%_
                                      '0)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl409634409691%_))
                                    (_%__match414291414292%_
                                     _%$%e409620409657%_
                                     _%$%hd409621409660%_
                                     _%$%tl409622409662%_
                                     _%$%e409623409665%_
                                     _%$%hd409624409668%_
                                     _%$%tl409625409670%_
                                     _%$%e409626409673%_
                                     _%$%hd409627409676%_
                                     _%$%tl409628409678%_
                                     _%$%e409629409681%_
                                     _%$%hd409630409684%_
                                     _%$%tl409631409686%_
                                     _%__splice414246414247%_
                                     _%$%target409632409689%_
                                     _%$%tl409634409691%_)
                                    (_%__kont414248414249%_))))
                            (_%__kont414248414249%_))
                        (_%__kont414248414249%_))))
                (_%__kont414248414249%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont414248414249%_))
                                                (_%__kont414248414249%_))))
                                        (_%__kont414248414249%_))))
                                (_%__kont414248414249%_))
                            (_%__kont414248414249%_))
                        (_%__kont414248414249%_))))
                (_%__kont414248414249%_)))))))
  (define gxc#arithmetic-expression
    (lambda (_%self409569%_ _%stx409570%_ _%asserted409571%_)
      (let ((_%self409580%_ _%self409569%_))
        (gxc#__arithmetic-expression
         _%self409580%_
         _%stx409570%_
         _%asserted409571%_))))
  (define gxc#__arithmetic-annotation%
    (lambda (_%self409310%_ _%stx409311%_)
      (let* ((_%self409320%_ _%self409310%_)
             (_%__stx414294414295%_ _%stx409311%_)
             (_%$%g409333409378%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx414294414295%_)))))
        (let ((_%__kont414296414297%_
               (lambda (_%$%g409335409484%_
                        _%$%g409336409485%_
                        _%$%g409337409486%_)
                 (let ((_%entries409551%_
                        (let* ((_%h409525%_
                                (##unchecked-structure-ref
                                 (##unchecked-structure-ref
                                  _%self409320%_
                                  '1
                                  '#f
                                  '#f)
                                 '1
                                 '#f
                                 '#f))
                               (_%key409528%_
                                (let ()
                                  (##fast-call
                                   gxc#proof-operator
                                   _%$%g409336409485%_)))
                               (_%key409549%_
                                (let ((_%owner409541%_ _%h409525%_)
                                      (_%candidate409543%_ _%key409528%_))
                                  _%candidate409543%_)))
                          (##fast-call __hash-get _%h409525%_ _%key409549%_))))
                   (if _%entries409551%_
                       (let* ((_%asserted409554%_
                               (gxc#arithmetic-class
                                (let ((__tmp414647
                                       (cons (let ()
                                               (##fast-call
                                                gx#datum->syntax__0
                                                '#f
                                                '@type))
                                             (cons _%$%g409337409486%_ '()))))
                                  (##fast-call
                                   gxc#basic-expression-type-annotation-typedecl
                                   _%stx409311%_
                                   __tmp414647))))
                              (_%value409563%_
                               (gxc#lower-arithmetic
                                _%self409320%_
                                (let ()
                                  (##fast-call
                                   gx#stx-list-ref
                                   _%stx409311%_
                                   '2))
                                _%$%g409336409485%_
                                (let ((__tmp414648
                                       (lambda (_%$%g409555409558%_
                                                _%$%g409556409560%_)
                                         (cons _%$%g409555409558%_
                                               _%$%g409556409560%_))))
                                  (##fast-call
                                   foldr__0
                                   __tmp414648
                                   '()
                                   _%$%g409335409484%_))
                                _%entries409551%_
                                _%asserted409554%_))
                              (__tmp414649
                               (cons '%#begin-annotation
                                     (cons (cons (let ()
                                                   (##fast-call
                                                    gx#datum->syntax__0
                                                    '#f
                                                    '@type))
                                                 (cons _%$%g409337409486%_
                                                       '()))
                                           (cons _%value409563%_ '())))))
                         (##fast-call
                          gxc#xform-wrap-source
                          __tmp414649
                          _%stx409311%_))
                       (let ()
                         (##fast-call
                          gxc#xform-begin-annotation%
                          _%self409320%_
                          _%stx409311%_))))))
              (_%__kont414300414301%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#xform-begin-annotation%
                    _%self409320%_
                    _%stx409311%_)))))
          (let ((_%__match414379414380%_
                 (lambda (_%$%e409338409390%_
                          _%$%hd409339409393%_
                          _%$%tl409340409395%_
                          _%$%e409341409398%_
                          _%$%hd409342409401%_
                          _%$%tl409343409403%_
                          _%$%e409344409406%_
                          _%$%hd409345409409%_
                          _%$%tl409346409411%_
                          _%$%e409347409414%_
                          _%$%hd409348409417%_
                          _%$%tl409349409419%_
                          _%$%e409350409422%_
                          _%$%hd409351409425%_
                          _%$%tl409352409427%_
                          _%$%e409353409430%_
                          _%$%hd409354409433%_
                          _%$%tl409355409435%_
                          _%$%e409356409438%_
                          _%$%hd409357409441%_
                          _%$%tl409358409443%_
                          _%$%e409359409446%_
                          _%$%hd409360409449%_
                          _%$%tl409361409451%_
                          _%$%e409362409454%_
                          _%$%hd409363409457%_
                          _%$%tl409364409459%_
                          _%__splice414298414299%_
                          _%$%target409365409462%_
                          _%$%tl409367409464%_)
                   (letrec ((_%$%loop409368409467%_
                             (lambda (_%$%hd409366409470%_
                                      _%$%arg409372409472%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd409366409470%_))
                                   (let ((_%$%e409369409474%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd409366409470%_))))
                                     (let ((_%$%lp-tl409371409479%_
                                            (##cdr _%$%e409369409474%_))
                                           (_%$%lp-hd409370409477%_
                                            (##car _%$%e409369409474%_)))
                                       (let ((__tmp414650
                                              (cons _%$%lp-hd409370409477%_
                                                    _%$%arg409372409472%_)))
                                         (declare (not safe))
                                         (_%$%loop409368409467%_
                                          _%$%lp-tl409371409479%_
                                          __tmp414650))))
                                   (let ((_%$%arg409373409482%_
                                          (reverse _%$%arg409372409472%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl409352409427%_))
                                         (_%__kont414296414297%_
                                          _%$%arg409373409482%_
                                          _%$%hd409363409457%_
                                          _%$%hd409348409417%_)
                                         (_%__kont414300414301%_)))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop409368409467%_
                        _%$%target409365409462%_
                        '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx414294414295%_))
                (let ((_%$%e409338409390%_
                       (let () (##fast-call gx#stx-e _%__stx414294414295%_))))
                  (let ((_%$%tl409340409395%_ (##cdr _%$%e409338409390%_))
                        (_%$%hd409339409393%_ (##car _%$%e409338409390%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl409340409395%_))
                        (let ((_%$%e409341409398%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl409340409395%_))))
                          (let ((_%$%tl409343409403%_
                                 (##cdr _%$%e409341409398%_))
                                (_%$%hd409342409401%_
                                 (##car _%$%e409341409398%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd409342409401%_))
                                (let ((_%$%e409344409406%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd409342409401%_))))
                                  (let ((_%$%tl409346409411%_
                                         (##cdr _%$%e409344409406%_))
                                        (_%$%hd409345409409%_
                                         (##car _%$%e409344409406%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd409345409409%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@type
                                               _%$%hd409345409409%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl409346409411%_))
                                                (let ((_%$%e409347409414%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl409346409411%_))))
                                                  (let ((_%$%tl409349409419%_
                                                         (##cdr _%$%e409347409414%_))
                                                        (_%$%hd409348409417%_
                                                         (##car _%$%e409347409414%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl409349409419%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl409343409403%_))
                                                            (let ((_%$%e409350409422%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl409343409403%_))))
                      (let ((_%$%tl409352409427%_ (##cdr _%$%e409350409422%_))
                            (_%$%hd409351409425%_ (##car _%$%e409350409422%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd409351409425%_))
                            (let ((_%$%e409353409430%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd409351409425%_))))
                              (let ((_%$%tl409355409435%_
                                     (##cdr _%$%e409353409430%_))
                                    (_%$%hd409354409433%_
                                     (##car _%$%e409353409430%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd409354409433%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#call
                                           _%$%hd409354409433%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl409355409435%_))
                                            (let ((_%$%e409356409438%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl409355409435%_))))
                                              (let ((_%$%tl409358409443%_
                                                     (##cdr _%$%e409356409438%_))
                                                    (_%$%hd409357409441%_
                                                     (##car _%$%e409356409438%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd409357409441%_))
                                                    (let ((_%$%e409359409446%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd409357409441%_))))
                                                      (let ((_%$%tl409361409451%_
                                                             (##cdr _%$%e409359409446%_))
                                                            (_%$%hd409360409449%_
                                                             (##car _%$%e409359409446%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd409360409449%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-eq? '%#ref _%$%hd409360409449%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl409361409451%_))
                            (let ((_%$%e409362409454%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl409361409451%_))))
                              (let ((_%$%tl409364409459%_
                                     (##cdr _%$%e409362409454%_))
                                    (_%$%hd409363409457%_
                                     (##car _%$%e409362409454%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl409364409459%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair/null?
                                           _%$%tl409358409443%_))
                                        (let ((_%__splice414298414299%_
                                               (let ()
                                                 (##fast-call
                                                  gx#syntax-split-splice->vector
                                                  _%$%tl409358409443%_
                                                  '0))))
                                          (let ((_%$%tl409367409464%_
                                                 (##vector-ref
                                                  _%__splice414298414299%_
                                                  '1))
                                                (_%$%target409365409462%_
                                                 (##vector-ref
                                                  _%__splice414298414299%_
                                                  '0)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl409367409464%_))
                                                (_%__match414379414380%_
                                                 _%$%e409338409390%_
                                                 _%$%hd409339409393%_
                                                 _%$%tl409340409395%_
                                                 _%$%e409341409398%_
                                                 _%$%hd409342409401%_
                                                 _%$%tl409343409403%_
                                                 _%$%e409344409406%_
                                                 _%$%hd409345409409%_
                                                 _%$%tl409346409411%_
                                                 _%$%e409347409414%_
                                                 _%$%hd409348409417%_
                                                 _%$%tl409349409419%_
                                                 _%$%e409350409422%_
                                                 _%$%hd409351409425%_
                                                 _%$%tl409352409427%_
                                                 _%$%e409353409430%_
                                                 _%$%hd409354409433%_
                                                 _%$%tl409355409435%_
                                                 _%$%e409356409438%_
                                                 _%$%hd409357409441%_
                                                 _%$%tl409358409443%_
                                                 _%$%e409359409446%_
                                                 _%$%hd409360409449%_
                                                 _%$%tl409361409451%_
                                                 _%$%e409362409454%_
                                                 _%$%hd409363409457%_
                                                 _%$%tl409364409459%_
                                                 _%__splice414298414299%_
                                                 _%$%target409365409462%_
                                                 _%$%tl409367409464%_)
                                                (_%__kont414300414301%_))))
                                        (_%__kont414300414301%_))
                                    (_%__kont414300414301%_))))
                            (_%__kont414300414301%_))
                        (_%__kont414300414301%_))
                    (_%__kont414300414301%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont414300414301%_))))
                                            (_%__kont414300414301%_))
                                        (_%__kont414300414301%_))
                                    (_%__kont414300414301%_))))
                            (_%__kont414300414301%_))))
                    (_%__kont414300414301%_))
                (_%__kont414300414301%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont414300414301%_))
                                            (_%__kont414300414301%_))
                                        (_%__kont414300414301%_))))
                                (_%__kont414300414301%_))))
                        (_%__kont414300414301%_))))
                (_%__kont414300414301%_)))))))
  (define gxc#arithmetic-annotation%
    (lambda (_%self409288%_ _%stx409289%_)
      (let ((_%self409298%_ _%self409288%_))
        (gxc#__arithmetic-annotation% _%self409298%_ _%stx409289%_))))
  (define gxc#__loop-for
    (lambda (_%self409264%_ _%id409265%_)
      (let ((_%self409274%_ _%self409264%_))
        (if (pair? (##unchecked-structure-ref _%self409274%_ '5 '#f '#f))
            (let ((__tmp414652
                   (lambda (_%loop409286%_)
                     (let ((__tmp414653
                            (##unchecked-structure-ref
                             _%loop409286%_
                             '1
                             '#f
                             '#f)))
                       (##fast-call
                        gxc#compile-free-identifier=?
                        __tmp414653
                        _%id409265%_))))
                  (__tmp414651
                   (##unchecked-structure-ref _%self409274%_ '5 '#f '#f)))
              (##fast-call find __tmp414652 __tmp414651))
            '#f))))
  (define gxc#loop-for
    (lambda (_%self409242%_ _%id409243%_)
      (let ((_%self409252%_ _%self409242%_))
        (gxc#__loop-for _%self409252%_ _%id409243%_))))
  (define gxc#arithmetic-loop-args
    (lambda (_%self409212%_ _%args409213%_ _%assertions409214%_)
      (map (lambda (_%arg409216%_ _%asserted409217%_)
             (let ((_%$e409239%_
                    (if _%asserted409217%_
                        (let* ((_%self409219%_ _%self409212%_)
                               (_%stx409222%_ _%arg409216%_)
                               (_%asserted409225%_ _%asserted409217%_)
                               (_%self409229%_ _%self409219%_))
                          (gxc#__arithmetic-expression
                           _%self409229%_
                           _%stx409222%_
                           _%asserted409225%_))
                        '#f)))
               (if _%$e409239%_
                   _%$e409239%_
                   (let ()
                     (##fast-call
                      gxc#compile-e__1
                      _%self409212%_
                      _%arg409216%_)))))
           _%args409213%_
           _%assertions409214%_)))
  (define gxc#asserted-formal-domain
    (lambda (_%id409191%_)
      (let ((_%$%binding409192409194%_
             (let ()
               (##fast-call gxc#compile-resolve-identifier _%id409191%_))))
        (if _%$%binding409192409194%_
            (let* ((_%binding409198%_ _%$%binding409192409194%_)
                   (_%$%_409200409202%_
                    (let ((__tmp414654
                           (##unchecked-structure-ref
                            _%binding409198%_
                            '4
                            '#f
                            '#f)))
                      (##fast-call pgetq__0 'asserted-input: __tmp414654))))
              (if _%$%_409200409202%_
                  (let* ((_%_409204%_ _%$%_409200409202%_)
                         (_%$%type409205409207%_
                          (##structure-ref
                           _%binding409198%_
                           '5
                           gx#runtime-binding::t
                           '#f)))
                    (if _%$%type409205409207%_
                        (let ((_%type409209%_ _%$%type409205409207%_))
                          (gxc#arithmetic-class
                           (let ()
                             (##fast-call
                              gxc#optimizer-admit-type
                              _%id409191%_
                              _%type409209%_))))
                        '#f))
                  '#f))
            '#f))))
  (define gxc#arithmetic-loop-facts
    (lambda (_%stx409182%_
             _%formals409183%_
             _%candidates409184%_
             _%facts409185%_)
      (let ((__tmp414655
             (lambda (_%id409187%_ _%type409188%_ _%facts409189%_)
               (if _%type409188%_
                   (let ((__tmp414656
                          (cons _%type409188%_
                                (cons (let ()
                                        (##fast-call
                                         gxc#identifier-symbol
                                         _%id409187%_))
                                      '()))))
                     (##fast-call
                      gxc#observe
                      __tmp414656
                      _%stx409182%_
                      _%facts409189%_))
                   _%facts409189%_))))
        (##fast-call
         foldl__1
         __tmp414655
         _%facts409185%_
         _%formals409183%_
         _%candidates409184%_))))
  (define gxc#__infer-arithmetic-loop-facts
    (lambda (_%self408945%_
             _%stx408946%_
             _%id408947%_
             _%formals408948%_
             _%assertions408949%_
             _%init408950%_
             _%body408951%_)
      (let ((_%self408960%_ _%self408945%_))
        (let ((_%initial408991%_
               (map (lambda (_%id408972%_ _%arg408973%_)
                      (if (let ()
                            (##fast-call gxc#proof-reference _%id408972%_))
                          (let* ((_%self408975%_ _%self408960%_)
                                 (_%expr408978%_ _%arg408973%_)
                                 (_%self408982%_ _%self408975%_))
                            (gxc#__arithmetic-domain
                             _%self408982%_
                             _%expr408978%_))
                          '#f))
                    _%formals408948%_
                    _%init408950%_))
              (_%edges408992%_ '()))
          (letrec ((_%record408994%_
                    (lambda (_%args409154%_ _%tests409155%_)
                      (let ((_%facts409180%_
                             (let ((__tmp414657
                                    (lambda (_%test409157%_ _%facts409158%_)
                                      (let* ((_%self409160%_ _%self408960%_)
                                             (_%test409163%_ _%test409157%_)
                                             (_%facts409166%_ _%facts409158%_)
                                             (_%self409170%_ _%self409160%_))
                                        (gxc#__arithmetic-true-facts
                                         _%self409170%_
                                         _%test409163%_
                                         _%facts409166%_)))))
                               (##fast-call
                                foldl__0
                                __tmp414657
                                '()
                                _%tests409155%_))))
                        (set! _%edges408992%_
                              (cons (cons _%args409154%_ _%facts409180%_)
                                    _%edges408992%_))))))
            (if (or (not (let ()
                           (##fast-call ormap__0 identity _%initial408991%_)))
                    (let* ((_%stx408999%_ _%body408951%_)
                           (_%id409002%_ _%id408947%_)
                           (_%record409005%_ _%record408994%_)
                           (_%record409012%_
                            (let ((_%val409009%_ _%record409005%_))
                              _%val409009%_)))
                      (##fast-call
                       gxc#__find-loop-uses__%
                       '#f
                       _%id409002%_
                       _%record409012%_
                       _%stx408999%_)))
                (##unchecked-structure-ref _%self408960%_ '4 '#f '#f)
                (let* ((_%related409053%_
                        (if (pair? (cdr _%formals408948%_))
                            (if (let ()
                                  (##fast-call
                                   ormap__0
                                   gxc#mutable-binding?
                                   _%formals408948%_))
                                '#f
                                (let* ((_%formals409023%_ _%formals408948%_)
                                       (_%init409026%_ _%init408950%_)
                                       (_%edges409029%_
                                        (map car _%edges408992%_))
                                       (_%rules409032%_
                                        (##unchecked-structure-ref
                                         _%self408960%_
                                         '2
                                         '#f
                                         '#f))
                                       (_%operand409035%_ gxc#proof-operand)
                                       (_%call409038%_ gxc#proof-call)
                                       (_%rules409042%_ _%rules409032%_))
                                  (##fast-call
                                   gxc#__loop-index-relations
                                   _%formals409023%_
                                   _%init409026%_
                                   _%edges409029%_
                                   _%rules409042%_
                                   _%operand409035%_
                                   _%call409038%_)))
                            '#f))
                       (_%entry409055%_
                        (if _%related409053%_
                            (append _%related409053%_
                                    (##unchecked-structure-ref
                                     _%self408960%_
                                     '4
                                     '#f
                                     '#f))
                            (##unchecked-structure-ref
                             _%self408960%_
                             '4
                             '#f
                             '#f))))
                  (let _%retry409058%_ ((_%candidates409060%_
                                         _%initial408991%_))
                    (let* ((_%facts409062%_
                            (gxc#arithmetic-loop-facts
                             _%stx408946%_
                             _%formals408948%_
                             _%candidates409060%_
                             _%entry409055%_))
                           (_%kept409102%_
                            (let ((__tmp414658
                                   (lambda (_%edge409064%_ _%kept409065%_)
                                     (let ((_%at-edge409067%_
                                            (let ()
                                              (##fast-call
                                               __struct-copy
                                               _%self408960%_))))
                                       (##unchecked-structure-set!
                                        _%at-edge409067%_
                                        (append (cdr _%edge409064%_)
                                                _%facts409062%_)
                                        '4
                                        '#f
                                        '#f)
                                       (if (##fx= (length (car _%edge409064%_))
                                                  (length _%formals408948%_))
                                           (map (lambda (_%type409077%_
                                                         _%arg409078%_
                                                         _%asserted409079%_)
                                                  (if _%type409077%_
                                                      (if (eq? _%type409077%_
                                                               (let* ((_%self409081%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%at-edge409067%_)
                              (_%expr409084%_ _%arg409078%_)
                              (_%asserted409087%_ _%asserted409079%_)
                              (_%self409091%_ _%self409081%_))
                         (gxc#__arithmetic-source-domain
                          _%self409091%_
                          _%expr409084%_
                          _%asserted409087%_)))
                  _%type409077%_
                  '#f)
              '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                _%kept409065%_
                                                (car _%edge409064%_)
                                                _%assertions408949%_)
                                           (map (lambda (_%_409100%_) '#f)
                                                _%kept409065%_))))))
                              (##fast-call
                               foldl__0
                               __tmp414658
                               _%candidates409060%_
                               _%edges408992%_))))
                      (if (equal? _%candidates409060%_ _%kept409102%_)
                          (let ()
                            (let ((_%classes409106%_
                                   (##structure-ref
                                    (let ()
                                      (declare (not safe))
                                      (gxc#current-compile-optimizer-info))
                                    '5
                                    gxc#optimizer-info::t
                                    '#f)))
                              (for-each
                               (lambda (_%formal409112%_ _%domain409113%_)
                                 (let ((_%$%type409114409148%_
                                        (if _%domain409113%_
                                            (let* ((_%h409122%_
                                                    _%classes409106%_)
                                                   (_%key409125%_
                                                    _%domain409113%_)
                                                   (_%key409146%_
                                                    (let ((_%owner409138%_
                                                           _%h409122%_)
                                                          (_%candidate409140%_
                                                           _%key409125%_))
                                                      _%candidate409140%_)))
                                              (##fast-call
                                               __hash-get
                                               _%h409122%_
                                               _%key409146%_))
                                            '#f)))
                                   (if _%$%type409114409148%_
                                       (let* ((_%type409150%_
                                               _%$%type409114409148%_)
                                              (__tmp414659
                                               (let ()
                                                 (##fast-call
                                                  gxc#identifier-symbol
                                                  _%formal409112%_))))
                                         (##fast-call
                                          gxc#optimizer-declare-type!__%
                                          __tmp414659
                                          _%type409150%_
                                          '#t))
                                       '#f)))
                               _%formals408948%_
                               _%kept409102%_))
                            _%facts409062%_)
                          (if (let ()
                                (##fast-call ormap__0 identity _%kept409102%_))
                              (let ()
                                (declare (not safe))
                                (_%retry409058%_ _%kept409102%_))
                              _%entry409055%_)))))))))))
  (define gxc#infer-arithmetic-loop-facts
    (lambda (_%self408918%_
             _%stx408919%_
             _%id408920%_
             _%formals408921%_
             _%assertions408922%_
             _%init408923%_
             _%body408924%_)
      (let ((_%self408933%_ _%self408918%_))
        (gxc#__infer-arithmetic-loop-facts
         _%self408933%_
         _%stx408919%_
         _%id408920%_
         _%formals408921%_
         _%assertions408922%_
         _%init408923%_
         _%body408924%_))))
  (define gxc#__arithmetic-named-let
    (lambda (_%self408837%_
             _%stx408838%_
             _%operator408839%_
             _%lambda-expr408840%_
             _%id408841%_
             _%formals408842%_
             _%body408843%_
             _%init408844%_)
      (let* ((_%self408853%_ _%self408837%_)
             (_%assertions408865%_
              (map gxc#asserted-formal-domain _%formals408842%_))
             (_%init408867%_
              (gxc#arithmetic-loop-args
               _%self408853%_
               _%init408844%_
               _%assertions408865%_))
             (_%inner408869%_
              (let () (##fast-call __struct-copy _%self408853%_))))
        (let ((__tmp414662
               (lambda ()
                 (##unchecked-structure-set!
                  _%inner408869%_
                  (let* ((_%self408877%_ _%self408853%_)
                         (_%stx408880%_ _%stx408838%_)
                         (_%id408883%_ _%id408841%_)
                         (_%formals408886%_ _%formals408842%_)
                         (_%assertions408889%_ _%assertions408865%_)
                         (_%init408892%_ _%init408867%_)
                         (_%body408895%_ _%body408843%_)
                         (_%self408899%_ _%self408877%_))
                    (gxc#__infer-arithmetic-loop-facts
                     _%self408899%_
                     _%stx408880%_
                     _%id408883%_
                     _%formals408886%_
                     _%assertions408889%_
                     _%init408892%_
                     _%body408895%_))
                  '4
                  '#f
                  '#f)
                 (##unchecked-structure-set!
                  _%inner408869%_
                  (cons (##structure
                         gxc#arithmetic-loop::t
                         _%id408841%_
                         _%assertions408865%_)
                        (##unchecked-structure-ref _%self408853%_ '5 '#f '#f))
                  '5
                  '#f
                  '#f)
                 (let* ((_%proc408913%_
                         (let ((__tmp414663
                                (cons '%#lambda
                                      (cons _%formals408842%_
                                            (cons (let ()
                                                    (##fast-call
                                                     gxc#compile-e__1
                                                     _%inner408869%_
                                                     _%body408843%_))
                                                  '())))))
                           (##fast-call
                            gxc#xform-wrap-source
                            __tmp414663
                            _%lambda-expr408840%_)))
                        (_%entry408915%_
                         (let ((__tmp414664
                                (cons '%#letrec-values
                                      (cons (cons (cons (cons _%id408841%_ '())
                                                        (cons _%proc408913%_
                                                              '()))
                                                  '())
                                            (cons (cons '%#ref
                                                        (cons _%id408841%_
                                                              '()))
                                                  '())))))
                           (##fast-call
                            gxc#xform-wrap-source
                            __tmp414664
                            _%operator408839%_)))
                        (__tmp414665
                         (cons '%#call (cons _%entry408915%_ _%init408867%_))))
                   (##fast-call
                    gxc#xform-wrap-source
                    __tmp414665
                    _%stx408838%_))))
              (__tmp414660
               (let ((__tmp414661 (cons _%id408841%_ _%formals408842%_)))
                 (##fast-call gxc#xform-let-locals __tmp414661))))
          (##fast-call
           call-with-parameters__1
           __tmp414662
           gxc#current-compile-local-env
           __tmp414660)))))
  (define gxc#arithmetic-named-let
    (lambda (_%self408809%_
             _%stx408810%_
             _%operator408811%_
             _%lambda-expr408812%_
             _%id408813%_
             _%formals408814%_
             _%body408815%_
             _%init408816%_)
      (let ((_%self408825%_ _%self408809%_))
        (gxc#__arithmetic-named-let
         _%self408825%_
         _%stx408810%_
         _%operator408811%_
         _%lambda-expr408812%_
         _%id408813%_
         _%formals408814%_
         _%body408815%_
         _%init408816%_))))
  (define gxc#arithmetic-call%
    (lambda (_%self408264%_ _%stx408265%_)
      (let* ((_%__stx414382414383%_ _%stx408265%_)
             (_%$%g408269408363%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx414382414383%_)))))
        (let ((_%__kont414384414385%_
               (lambda (_%$%g408271408674%_
                        _%$%g408272408675%_
                        _%$%g408273408676%_
                        _%$%g408274408677%_
                        _%$%g408275408678%_)
                 (let* ((_%self408746%_ _%self408264%_)
                        (_%stx408749%_ _%stx408265%_)
                        (_%operator408752%_
                         (let ()
                           (##fast-call gx#stx-list-ref _%stx408265%_ '1)))
                        (_%lambda-expr408762%_
                         (cons (let ()
                                 (##fast-call
                                  gx#datum->syntax__0
                                  '#f
                                  '%#lambda))
                               (cons (let ((__tmp414666
                                            (lambda (_%$%g408754408757%_
                                                     _%$%g408755408759%_)
                                              (cons _%$%g408754408757%_
                                                    _%$%g408755408759%_))))
                                       (##fast-call
                                        foldr__0
                                        __tmp414666
                                        '()
                                        _%$%g408274408677%_))
                                     (cons _%$%g408273408676%_ '()))))
                        (_%id408765%_ _%$%g408275408678%_)
                        (_%formals408775%_
                         (let ((__tmp414667
                                (lambda (_%$%g408767408770%_
                                         _%$%g408768408772%_)
                                  (cons _%$%g408767408770%_
                                        _%$%g408768408772%_))))
                           (##fast-call
                            foldr__0
                            __tmp414667
                            '()
                            _%$%g408274408677%_)))
                        (_%body408778%_ _%$%g408273408676%_)
                        (_%init408788%_
                         (let ((__tmp414668
                                (lambda (_%$%g408780408783%_
                                         _%$%g408781408785%_)
                                  (cons _%$%g408780408783%_
                                        _%$%g408781408785%_))))
                           (##fast-call
                            foldr__0
                            __tmp414668
                            '()
                            _%$%g408271408674%_)))
                        (_%self408792%_ _%self408746%_))
                   (gxc#__arithmetic-named-let
                    _%self408792%_
                    _%stx408749%_
                    _%operator408752%_
                    _%lambda-expr408762%_
                    _%id408765%_
                    _%formals408775%_
                    _%body408778%_
                    _%init408788%_))))
              (_%__kont414390414391%_
               (lambda (_%$%g408336408429%_ _%$%g408337408430%_)
                 (let ((_%$e408467%_
                        (let* ((_%self408452%_ _%self408264%_)
                               (_%id408455%_ _%$%g408337408430%_)
                               (_%self408459%_ _%self408452%_))
                          (gxc#__loop-for _%self408459%_ _%id408455%_))))
                   (if _%$e408467%_
                       (let* ((_%loop408470%_ _%$e408467%_)
                              (_%assertions408472%_
                               (##direct-structure-ref
                                _%loop408470%_
                                '2
                                gxc#arithmetic-loop::t
                                '#f)))
                         (if (##fx= (##length _%assertions408472%_)
                                    (length (let ((__tmp414669
                                                   (lambda (_%$%g408476408479%_
                                                            _%$%g408477408481%_)
                                                     (cons _%$%g408476408479%_
                                                           _%$%g408477408481%_))))
                                              (##fast-call
                                               foldr__0
                                               __tmp414669
                                               '()
                                               _%$%g408336408429%_))))
                             (let ((__tmp414670
                                    (cons '%#call
                                          (cons (cons (let ()
                                                        (##fast-call
                                                         gx#datum->syntax__0
                                                         '#f
                                                         '%#ref))
                                                      (cons _%$%g408337408430%_
                                                            '()))
                                                (gxc#arithmetic-loop-args
                                                 _%self408264%_
                                                 (let ((__tmp414671
                                                        (lambda (_%$%g408483408486%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g408484408488%_)
                  (cons _%$%g408483408486%_ _%$%g408484408488%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    foldr__0
                                                    __tmp414671
                                                    '()
                                                    _%$%g408336408429%_))
                                                 _%assertions408472%_)))))
                               (##fast-call
                                gxc#xform-wrap-source
                                __tmp414670
                                _%stx408265%_))
                             (let ()
                               (##fast-call
                                gxc#xform-operands
                                _%self408264%_
                                _%stx408265%_))))
                       (let ((_%$e408509%_
                              (let* ((_%self408491%_ _%self408264%_)
                                     (_%stx408494%_ _%stx408265%_)
                                     (_%asserted408497%_ '#f)
                                     (_%self408501%_ _%self408491%_))
                                (gxc#__arithmetic-expression
                                 _%self408501%_
                                 _%stx408494%_
                                 _%asserted408497%_))))
                         (if _%$e408509%_
                             _%$e408509%_
                             (let ()
                               (##fast-call
                                gxc#xform-operands
                                _%self408264%_
                                _%stx408265%_))))))))
              (_%__kont414394414395%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#xform-operands
                    _%self408264%_
                    _%stx408265%_)))))
          (let* ((_%__match414511414512%_
                  (lambda (_%$%e408338408375%_
                           _%$%hd408339408378%_
                           _%$%tl408340408380%_
                           _%$%e408341408383%_
                           _%$%hd408342408386%_
                           _%$%tl408343408388%_
                           _%$%e408344408391%_
                           _%$%hd408345408394%_
                           _%$%tl408346408396%_
                           _%$%e408347408399%_
                           _%$%hd408348408402%_
                           _%$%tl408349408404%_
                           _%__splice414392414393%_
                           _%$%target408350408407%_
                           _%$%tl408352408409%_)
                    (letrec ((_%$%loop408353408412%_
                              (lambda (_%$%hd408351408415%_
                                       _%$%arg408357408417%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd408351408415%_))
                                    (let ((_%$%e408354408419%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd408351408415%_))))
                                      (let ((_%$%lp-tl408356408424%_
                                             (##cdr _%$%e408354408419%_))
                                            (_%$%lp-hd408355408422%_
                                             (##car _%$%e408354408419%_)))
                                        (let ((__tmp414672
                                               (cons _%$%lp-hd408355408422%_
                                                     _%$%arg408357408417%_)))
                                          (declare (not safe))
                                          (_%$%loop408353408412%_
                                           _%$%lp-tl408356408424%_
                                           __tmp414672))))
                                    (let ((_%$%arg408358408427%_
                                           (reverse _%$%arg408357408417%_)))
                                      (_%__kont414390414391%_
                                       _%$%arg408358408427%_
                                       _%$%hd408348408402%_))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop408353408412%_
                         _%$%target408350408407%_
                         '())))))
                 (_%__match414493414494%_
                  (lambda (_%$%e408338408375%_
                           _%$%hd408339408378%_
                           _%$%tl408340408380%_
                           _%$%e408341408383%_
                           _%$%hd408342408386%_
                           _%$%tl408343408388%_
                           _%$%e408344408391%_
                           _%$%hd408345408394%_
                           _%$%tl408346408396%_)
                    (if (let ()
                          (##fast-call gx#stx-eq? '%#ref _%$%hd408345408394%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl408346408396%_))
                            (let ((_%$%e408347408399%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl408346408396%_))))
                              (let ((_%$%tl408349408404%_
                                     (##cdr _%$%e408347408399%_))
                                    (_%$%hd408348408402%_
                                     (##car _%$%e408347408399%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl408349408404%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair/null?
                                           _%$%tl408343408388%_))
                                        (let ((_%__splice414392414393%_
                                               (let ()
                                                 (##fast-call
                                                  gx#syntax-split-splice->vector
                                                  _%$%tl408343408388%_
                                                  '0))))
                                          (let ((_%$%tl408352408409%_
                                                 (##vector-ref
                                                  _%__splice414392414393%_
                                                  '1))
                                                (_%$%target408350408407%_
                                                 (##vector-ref
                                                  _%__splice414392414393%_
                                                  '0)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl408352408409%_))
                                                (_%__match414511414512%_
                                                 _%$%e408338408375%_
                                                 _%$%hd408339408378%_
                                                 _%$%tl408340408380%_
                                                 _%$%e408341408383%_
                                                 _%$%hd408342408386%_
                                                 _%$%tl408343408388%_
                                                 _%$%e408344408391%_
                                                 _%$%hd408345408394%_
                                                 _%$%tl408346408396%_
                                                 _%$%e408347408399%_
                                                 _%$%hd408348408402%_
                                                 _%$%tl408349408404%_
                                                 _%__splice414392414393%_
                                                 _%$%target408350408407%_
                                                 _%$%tl408352408409%_)
                                                (_%__kont414394414395%_))))
                                        (_%__kont414394414395%_))
                                    (_%__kont414394414395%_))))
                            (_%__kont414394414395%_))
                        (_%__kont414394414395%_))))
                 (_%__match414473414474%_
                  (lambda (_%$%e408276408518%_
                           _%$%hd408277408521%_
                           _%$%tl408278408523%_
                           _%$%e408279408526%_
                           _%$%hd408280408529%_
                           _%$%tl408281408531%_
                           _%$%e408282408534%_
                           _%$%hd408283408537%_
                           _%$%tl408284408539%_
                           _%$%e408285408542%_
                           _%$%hd408286408545%_
                           _%$%tl408287408547%_
                           _%$%e408288408550%_
                           _%$%hd408289408553%_
                           _%$%tl408290408555%_
                           _%$%e408291408558%_
                           _%$%hd408292408561%_
                           _%$%tl408293408563%_
                           _%$%e408294408566%_
                           _%$%hd408295408569%_
                           _%$%tl408296408571%_
                           _%$%e408297408574%_
                           _%$%hd408298408577%_
                           _%$%tl408299408579%_
                           _%$%e408300408582%_
                           _%$%hd408301408585%_
                           _%$%tl408302408587%_
                           _%$%e408303408590%_
                           _%$%hd408304408593%_
                           _%$%tl408305408595%_
                           _%__splice414386414387%_
                           _%$%target408306408598%_
                           _%$%tl408308408600%_)
                    (letrec ((_%$%loop408309408603%_
                              (lambda (_%$%hd408307408606%_
                                       _%$%formal408313408608%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd408307408606%_))
                                    (let ((_%$%e408310408610%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd408307408606%_))))
                                      (let ((_%$%lp-tl408312408615%_
                                             (##cdr _%$%e408310408610%_))
                                            (_%$%lp-hd408311408613%_
                                             (##car _%$%e408310408610%_)))
                                        (let ((__tmp414673
                                               (cons _%$%lp-hd408311408613%_
                                                     _%$%formal408313408608%_)))
                                          (declare (not safe))
                                          (_%$%loop408309408603%_
                                           _%$%lp-tl408312408615%_
                                           __tmp414673))))
                                    (let ((_%$%formal408314408618%_
                                           (reverse _%$%formal408313408608%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl408305408595%_))
                                          (let ((_%$%e408315408620%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl408305408595%_))))
                                            (let ((_%$%tl408317408625%_
                                                   (##cdr _%$%e408315408620%_))
                                                  (_%$%hd408316408623%_
                                                   (##car _%$%e408315408620%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl408317408625%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl408299408579%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl408290408555%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%tl408287408547%_))
                      (let ((_%$%e408318408628%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl408287408547%_))))
                        (let ((_%$%tl408320408633%_
                               (##cdr _%$%e408318408628%_))
                              (_%$%hd408319408631%_
                               (##car _%$%e408318408628%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%hd408319408631%_))
                              (let ((_%$%e408321408636%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%hd408319408631%_))))
                                (let ((_%$%tl408323408641%_
                                       (##cdr _%$%e408321408636%_))
                                      (_%$%hd408322408639%_
                                       (##car _%$%e408321408636%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd408322408639%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#ref
                                             _%$%hd408322408639%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl408323408641%_))
                                              (let ((_%$%e408324408644%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl408323408641%_))))
                                                (let ((_%$%tl408326408649%_
                                                       (##cdr _%$%e408324408644%_))
                                                      (_%$%hd408325408647%_
                                                       (##car _%$%e408324408644%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl408326408649%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl408320408633%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair/null?
                         _%$%tl408281408531%_))
                      (let ((_%__splice414388414389%_
                             (let ()
                               (##fast-call
                                gx#syntax-split-splice->vector
                                _%$%tl408281408531%_
                                '0))))
                        (let ((_%$%tl408329408654%_
                               (##vector-ref _%__splice414388414389%_ '1))
                              (_%$%target408327408652%_
                               (##vector-ref _%__splice414388414389%_ '0)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-null?
                                 _%$%tl408329408654%_))
                              (letrec ((_%$%loop408330408657%_
                                        (lambda (_%$%hd408328408660%_
                                                 _%$%init408334408662%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%hd408328408660%_))
                                              (let ((_%$%e408331408664%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%hd408328408660%_))))
                                                (let ((_%$%lp-tl408333408669%_
                                                       (##cdr _%$%e408331408664%_))
                                                      (_%$%lp-hd408332408667%_
                                                       (##car _%$%e408331408664%_)))
                                                  (let ((__tmp414674
                                                         (cons _%$%lp-hd408332408667%_
                                                               _%$%init408334408662%_)))
                                                    (declare (not safe))
                                                    (_%$%loop408330408657%_
                                                     _%$%lp-tl408333408669%_
                                                     __tmp414674))))
                                              (let ((_%$%init408335408672%_
                                                     (reverse _%$%init408334408662%_)))
                                                (let ((_%$%g408271408674%_
                                                       _%$%init408335408672%_)
                                                      (_%$%g408272408675%_
                                                       _%$%hd408325408647%_)
                                                      (_%$%g408273408676%_
                                                       _%$%hd408316408623%_)
                                                      (_%$%g408274408677%_
                                                       _%$%formal408314408618%_)
                                                      (_%$%g408275408678%_
                                                       _%$%hd408295408569%_))
                                                  (if (and (let ()
                                                             (##fast-call
                                                              gxc#compile-free-identifier=?
                                                              _%$%g408275408678%_
                                                              _%$%g408272408675%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call
                          gxc#mutable-binding?
                          _%$%g408275408678%_))
                       '#f
                       (and (let ((__tmp414675
                                   (let ((__tmp414676
                                          (lambda (_%$%g408724408727%_
                                                   _%$%g408725408729%_)
                                            (cons _%$%g408724408727%_
                                                  _%$%g408725408729%_))))
                                     (##fast-call
                                      foldr__0
                                      __tmp414676
                                      '()
                                      _%$%g408274408677%_))))
                              (##fast-call
                               andmap__0
                               gx#identifier?
                               __tmp414675))
                            (##fx= (length (let ((__tmp414677
                                                  (lambda (_%$%g408731408734%_
                                                           _%$%g408732408736%_)
                                                    (cons _%$%g408731408734%_
                                                          _%$%g408732408736%_))))
                                             (##fast-call
                                              foldr__0
                                              __tmp414677
                                              '()
                                              _%$%g408274408677%_)))
                                   (length (let ((__tmp414678
                                                  (lambda (_%$%g408738408741%_
                                                           _%$%g408739408743%_)
                                                    (cons _%$%g408738408741%_
                                                          _%$%g408739408743%_))))
                                             (##fast-call
                                              foldr__0
                                              __tmp414678
                                              '()
                                              _%$%g408271408674%_)))))))
              (_%__kont414384414385%_
               _%$%g408271408674%_
               _%$%g408272408675%_
               _%$%g408273408676%_
               _%$%g408274408677%_
               _%$%g408275408678%_)
              (_%__kont414394414395%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                (let ()
                                  (declare (not safe))
                                  (_%$%loop408330408657%_
                                   _%$%target408327408652%_
                                   '())))
                              (_%__kont414394414395%_))))
                      (_%__kont414394414395%_))
                  (_%__kont414394414395%_))
              (_%__kont414394414395%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont414394414395%_))
                                          (_%__kont414394414395%_))
                                      (_%__kont414394414395%_))))
                              (_%__kont414394414395%_))))
                      (_%__kont414394414395%_))
                  (_%__kont414394414395%_))
              (_%__kont414394414395%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont414394414395%_))))
                                          (_%__kont414394414395%_)))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop408309408603%_
                         _%$%target408306408598%_
                         '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx414382414383%_))
                (let ((_%$%e408276408518%_
                       (let () (##fast-call gx#stx-e _%__stx414382414383%_))))
                  (let ((_%$%tl408278408523%_ (##cdr _%$%e408276408518%_))
                        (_%$%hd408277408521%_ (##car _%$%e408276408518%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl408278408523%_))
                        (let ((_%$%e408279408526%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl408278408523%_))))
                          (let ((_%$%tl408281408531%_
                                 (##cdr _%$%e408279408526%_))
                                (_%$%hd408280408529%_
                                 (##car _%$%e408279408526%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd408280408529%_))
                                (let ((_%$%e408282408534%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd408280408529%_))))
                                  (let ((_%$%tl408284408539%_
                                         (##cdr _%$%e408282408534%_))
                                        (_%$%hd408283408537%_
                                         (##car _%$%e408282408534%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd408283408537%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#letrec-values
                                               _%$%hd408283408537%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl408284408539%_))
                                                (let ((_%$%e408285408542%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl408284408539%_))))
                                                  (let ((_%$%tl408287408547%_
                                                         (##cdr _%$%e408285408542%_))
                                                        (_%$%hd408286408545%_
                                                         (##car _%$%e408285408542%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd408286408545%_))
                                                        (let ((_%$%e408288408550%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd408286408545%_))))
                  (let ((_%$%tl408290408555%_ (##cdr _%$%e408288408550%_))
                        (_%$%hd408289408553%_ (##car _%$%e408288408550%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd408289408553%_))
                        (let ((_%$%e408291408558%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd408289408553%_))))
                          (let ((_%$%tl408293408563%_
                                 (##cdr _%$%e408291408558%_))
                                (_%$%hd408292408561%_
                                 (##car _%$%e408291408558%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd408292408561%_))
                                (let ((_%$%e408294408566%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd408292408561%_))))
                                  (let ((_%$%tl408296408571%_
                                         (##cdr _%$%e408294408566%_))
                                        (_%$%hd408295408569%_
                                         (##car _%$%e408294408566%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl408296408571%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl408293408563%_))
                                            (let ((_%$%e408297408574%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl408293408563%_))))
                                              (let ((_%$%tl408299408579%_
                                                     (##cdr _%$%e408297408574%_))
                                                    (_%$%hd408298408577%_
                                                     (##car _%$%e408297408574%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd408298408577%_))
                                                    (let ((_%$%e408300408582%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd408298408577%_))))
                                                      (let ((_%$%tl408302408587%_
                                                             (##cdr _%$%e408300408582%_))
                                                            (_%$%hd408301408585%_
                                                             (##car _%$%e408300408582%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd408301408585%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#stx-eq?
                           '%#lambda
                           _%$%hd408301408585%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl408302408587%_))
                            (let ((_%$%e408303408590%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl408302408587%_))))
                              (let ((_%$%tl408305408595%_
                                     (##cdr _%$%e408303408590%_))
                                    (_%$%hd408304408593%_
                                     (##car _%$%e408303408590%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%hd408304408593%_))
                                    (let ((_%__splice414386414387%_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice->vector
                                              _%$%hd408304408593%_
                                              '0))))
                                      (let ((_%$%tl408308408600%_
                                             (##vector-ref
                                              _%__splice414386414387%_
                                              '1))
                                            (_%$%target408306408598%_
                                             (##vector-ref
                                              _%__splice414386414387%_
                                              '0)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl408308408600%_))
                                            (_%__match414473414474%_
                                             _%$%e408276408518%_
                                             _%$%hd408277408521%_
                                             _%$%tl408278408523%_
                                             _%$%e408279408526%_
                                             _%$%hd408280408529%_
                                             _%$%tl408281408531%_
                                             _%$%e408282408534%_
                                             _%$%hd408283408537%_
                                             _%$%tl408284408539%_
                                             _%$%e408285408542%_
                                             _%$%hd408286408545%_
                                             _%$%tl408287408547%_
                                             _%$%e408288408550%_
                                             _%$%hd408289408553%_
                                             _%$%tl408290408555%_
                                             _%$%e408291408558%_
                                             _%$%hd408292408561%_
                                             _%$%tl408293408563%_
                                             _%$%e408294408566%_
                                             _%$%hd408295408569%_
                                             _%$%tl408296408571%_
                                             _%$%e408297408574%_
                                             _%$%hd408298408577%_
                                             _%$%tl408299408579%_
                                             _%$%e408300408582%_
                                             _%$%hd408301408585%_
                                             _%$%tl408302408587%_
                                             _%$%e408303408590%_
                                             _%$%hd408304408593%_
                                             _%$%tl408305408595%_
                                             _%__splice414386414387%_
                                             _%$%target408306408598%_
                                             _%$%tl408308408600%_)
                                            (_%__kont414394414395%_))))
                                    (_%__kont414394414395%_))))
                            (_%__kont414394414395%_))
                        (_%__kont414394414395%_))
                    (_%__kont414394414395%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont414394414395%_))))
                                            (_%__kont414394414395%_))
                                        (_%__kont414394414395%_))))
                                (_%__kont414394414395%_))))
                        (_%__kont414394414395%_))))
                (_%__kont414394414395%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont414394414395%_))
                                            (_%__match414493414494%_
                                             _%$%e408276408518%_
                                             _%$%hd408277408521%_
                                             _%$%tl408278408523%_
                                             _%$%e408279408526%_
                                             _%$%hd408280408529%_
                                             _%$%tl408281408531%_
                                             _%$%e408282408534%_
                                             _%$%hd408283408537%_
                                             _%$%tl408284408539%_))
                                        (_%__kont414394414395%_))))
                                (_%__kont414394414395%_))))
                        (_%__kont414394414395%_))))
                (_%__kont414394414395%_))))))))
