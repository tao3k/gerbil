(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#arithmetic-entry::t
    (let ((__tmp414729 (list))
          (__tmp414728
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#arithmetic-entry::t
       'arithmetic-entry
       __tmp414729
       '(operator minimum maximum domain direct guarded result obligation)
       __tmp414728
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
    (lambda (_%operator414133%_
             _%minimum414134%_
             _%maximum414135%_
             _%domain414136%_
             _%direct414137%_
             _%guarded414138%_
             _%result414139%_
             _%obligation414140%_)
      (let* ((_%operator414149%_ _%operator414133%_)
             (_%minimum414154%_ _%minimum414134%_)
             (_%maximum414157%_ _%maximum414135%_)
             (_%domain414160%_ _%domain414136%_)
             (_%direct414163%_ _%direct414137%_)
             (_%guarded414166%_ _%guarded414138%_)
             (_%result414169%_ _%result414139%_)
             (_%obligation414172%_ _%obligation414140%_))
        (##structure
         gxc#arithmetic-entry::t
         _%operator414149%_
         _%minimum414154%_
         _%maximum414157%_
         _%domain414160%_
         _%direct414163%_
         _%guarded414166%_
         _%result414169%_
         _%obligation414172%_))))
  (define gxc#make-arithmetic-entry
    (lambda (_%operator414045%_
             _%minimum414046%_
             _%maximum414047%_
             _%domain414048%_
             _%direct414049%_
             _%guarded414050%_
             _%result414051%_
             _%obligation414052%_)
      (let* ((_%operator414064%_
              (let ((_%val414061%_ _%operator414045%_))
                (if (symbol? _%val414061%_)
                    _%val414061%_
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
                         _%val414061%_))
                      '#!void))))
             (_%minimum414072%_
              (let ((_%val414069%_ _%minimum414046%_))
                (if (fixnum? _%val414069%_)
                    _%val414069%_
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
                         _%val414069%_))
                      '#!void))))
             (_%maximum414083%_
              (let ((_%val414075%_ _%maximum414047%_))
                (if (or (not _%val414075%_) (fixnum? _%val414075%_))
                    _%val414075%_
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
                         _%val414075%_))
                      '#!void))))
             (_%domain414089%_
              (let ((_%val414086%_ _%domain414048%_))
                (if (symbol? _%val414086%_)
                    _%val414086%_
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
                         _%val414086%_))
                      '#!void))))
             (_%direct414095%_
              (let ((_%val414092%_ _%direct414049%_))
                (if (symbol? _%val414092%_)
                    _%val414092%_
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
                         _%val414092%_))
                      '#!void))))
             (_%guarded414106%_
              (let ((_%val414098%_ _%guarded414050%_))
                (if (or (not _%val414098%_) (symbol? _%val414098%_))
                    _%val414098%_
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
                         _%val414098%_))
                      '#!void))))
             (_%result414112%_
              (let ((_%val414109%_ _%result414051%_))
                (if (symbol? _%val414109%_)
                    _%val414109%_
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
                         _%val414109%_))
                      '#!void))))
             (_%obligation414123%_
              (let ((_%val414115%_ _%obligation414052%_))
                (if (or (not _%val414115%_) (symbol? _%val414115%_))
                    _%val414115%_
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
                         _%val414115%_))
                      '#!void)))))
        (gxc#__make-arithmetic-entry
         _%operator414064%_
         _%minimum414072%_
         _%maximum414083%_
         _%domain414089%_
         _%direct414095%_
         _%guarded414106%_
         _%result414112%_
         _%obligation414123%_))))
  (define gxc#__arithmetic-entry-operator-set!
    (lambda (_%$obj414020%_ _%operator414021%_)
      (let* ((_%$obj414030%_ _%$obj414020%_)
             (_%operator414035%_ _%operator414021%_))
        (##unchecked-structure-set!
         _%$obj414030%_
         _%operator414035%_
         '1
         '#f
         '#f))))
  (define gxc#arithmetic-entry-operator-set!
    (lambda (_%$obj413988%_ _%operator413989%_)
      (let* ((_%$obj414002%_
              (let ((_%val413999%_ _%$obj413988%_))
                (if (##structure-direct-instance-of?
                     _%val413999%_
                     'gxc#arithmetic-entry::t)
                    _%val413999%_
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
                         _%val413999%_))
                      '#!void))))
             (_%operator414010%_
              (let ((_%val414007%_ _%operator413989%_))
                (if (symbol? _%val414007%_)
                    _%val414007%_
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
                         _%val414007%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-operator-set!
         _%$obj414002%_
         _%operator414010%_))))
  (define gxc#__arithmetic-entry-minimum-set!
    (lambda (_%$obj413963%_ _%minimum413964%_)
      (let* ((_%$obj413973%_ _%$obj413963%_)
             (_%minimum413978%_ _%minimum413964%_))
        (##unchecked-structure-set!
         _%$obj413973%_
         _%minimum413978%_
         '2
         '#f
         '#f))))
  (define gxc#arithmetic-entry-minimum-set!
    (lambda (_%$obj413931%_ _%minimum413932%_)
      (let* ((_%$obj413945%_
              (let ((_%val413942%_ _%$obj413931%_))
                (if (##structure-direct-instance-of?
                     _%val413942%_
                     'gxc#arithmetic-entry::t)
                    _%val413942%_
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
                         _%val413942%_))
                      '#!void))))
             (_%minimum413953%_
              (let ((_%val413950%_ _%minimum413932%_))
                (if (fixnum? _%val413950%_)
                    _%val413950%_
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
                         _%val413950%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-minimum-set!
         _%$obj413945%_
         _%minimum413953%_))))
  (define gxc#__arithmetic-entry-maximum-set!
    (lambda (_%$obj413906%_ _%maximum413907%_)
      (let* ((_%$obj413916%_ _%$obj413906%_)
             (_%maximum413921%_ _%maximum413907%_))
        (##unchecked-structure-set!
         _%$obj413916%_
         _%maximum413921%_
         '3
         '#f
         '#f))))
  (define gxc#arithmetic-entry-maximum-set!
    (lambda (_%$obj413869%_ _%maximum413870%_)
      (let* ((_%$obj413883%_
              (let ((_%val413880%_ _%$obj413869%_))
                (if (##structure-direct-instance-of?
                     _%val413880%_
                     'gxc#arithmetic-entry::t)
                    _%val413880%_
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
                         _%val413880%_))
                      '#!void))))
             (_%maximum413896%_
              (let ((_%val413888%_ _%maximum413870%_))
                (if (or (not _%val413888%_) (fixnum? _%val413888%_))
                    _%val413888%_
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
                         _%val413888%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-maximum-set!
         _%$obj413883%_
         _%maximum413896%_))))
  (define gxc#__arithmetic-entry-domain-set!
    (lambda (_%$obj413844%_ _%domain413845%_)
      (let* ((_%$obj413854%_ _%$obj413844%_)
             (_%domain413859%_ _%domain413845%_))
        (##unchecked-structure-set!
         _%$obj413854%_
         _%domain413859%_
         '4
         '#f
         '#f))))
  (define gxc#arithmetic-entry-domain-set!
    (lambda (_%$obj413812%_ _%domain413813%_)
      (let* ((_%$obj413826%_
              (let ((_%val413823%_ _%$obj413812%_))
                (if (##structure-direct-instance-of?
                     _%val413823%_
                     'gxc#arithmetic-entry::t)
                    _%val413823%_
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
                         _%val413823%_))
                      '#!void))))
             (_%domain413834%_
              (let ((_%val413831%_ _%domain413813%_))
                (if (symbol? _%val413831%_)
                    _%val413831%_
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
                         _%val413831%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-domain-set! _%$obj413826%_ _%domain413834%_))))
  (define gxc#__arithmetic-entry-direct-set!
    (lambda (_%$obj413787%_ _%direct413788%_)
      (let* ((_%$obj413797%_ _%$obj413787%_)
             (_%direct413802%_ _%direct413788%_))
        (##unchecked-structure-set!
         _%$obj413797%_
         _%direct413802%_
         '5
         '#f
         '#f))))
  (define gxc#arithmetic-entry-direct-set!
    (lambda (_%$obj413755%_ _%direct413756%_)
      (let* ((_%$obj413769%_
              (let ((_%val413766%_ _%$obj413755%_))
                (if (##structure-direct-instance-of?
                     _%val413766%_
                     'gxc#arithmetic-entry::t)
                    _%val413766%_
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
                         _%val413766%_))
                      '#!void))))
             (_%direct413777%_
              (let ((_%val413774%_ _%direct413756%_))
                (if (symbol? _%val413774%_)
                    _%val413774%_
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
                         _%val413774%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-direct-set! _%$obj413769%_ _%direct413777%_))))
  (define gxc#__arithmetic-entry-guarded-set!
    (lambda (_%$obj413730%_ _%guarded413731%_)
      (let* ((_%$obj413740%_ _%$obj413730%_)
             (_%guarded413745%_ _%guarded413731%_))
        (##unchecked-structure-set!
         _%$obj413740%_
         _%guarded413745%_
         '6
         '#f
         '#f))))
  (define gxc#arithmetic-entry-guarded-set!
    (lambda (_%$obj413693%_ _%guarded413694%_)
      (let* ((_%$obj413707%_
              (let ((_%val413704%_ _%$obj413693%_))
                (if (##structure-direct-instance-of?
                     _%val413704%_
                     'gxc#arithmetic-entry::t)
                    _%val413704%_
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
                         _%val413704%_))
                      '#!void))))
             (_%guarded413720%_
              (let ((_%val413712%_ _%guarded413694%_))
                (if (or (not _%val413712%_) (symbol? _%val413712%_))
                    _%val413712%_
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
                         _%val413712%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-guarded-set!
         _%$obj413707%_
         _%guarded413720%_))))
  (define gxc#__arithmetic-entry-result-set!
    (lambda (_%$obj413668%_ _%result413669%_)
      (let* ((_%$obj413678%_ _%$obj413668%_)
             (_%result413683%_ _%result413669%_))
        (##unchecked-structure-set!
         _%$obj413678%_
         _%result413683%_
         '7
         '#f
         '#f))))
  (define gxc#arithmetic-entry-result-set!
    (lambda (_%$obj413636%_ _%result413637%_)
      (let* ((_%$obj413650%_
              (let ((_%val413647%_ _%$obj413636%_))
                (if (##structure-direct-instance-of?
                     _%val413647%_
                     'gxc#arithmetic-entry::t)
                    _%val413647%_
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
                         _%val413647%_))
                      '#!void))))
             (_%result413658%_
              (let ((_%val413655%_ _%result413637%_))
                (if (symbol? _%val413655%_)
                    _%val413655%_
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
                         _%val413655%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-result-set! _%$obj413650%_ _%result413658%_))))
  (define gxc#__arithmetic-entry-obligation-set!
    (lambda (_%$obj413611%_ _%obligation413612%_)
      (let* ((_%$obj413621%_ _%$obj413611%_)
             (_%obligation413626%_ _%obligation413612%_))
        (##unchecked-structure-set!
         _%$obj413621%_
         _%obligation413626%_
         '8
         '#f
         '#f))))
  (define gxc#arithmetic-entry-obligation-set!
    (lambda (_%$obj413573%_ _%obligation413575%_)
      (let* ((_%$obj413588%_
              (let ((_%val413585%_ _%$obj413573%_))
                (if (##structure-direct-instance-of?
                     _%val413585%_
                     'gxc#arithmetic-entry::t)
                    _%val413585%_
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
                         _%val413585%_))
                      '#!void))))
             (_%obligation413601%_
              (let ((_%val413593%_ _%obligation413575%_))
                (if (or (not _%val413593%_) (symbol? _%val413593%_))
                    _%val413593%_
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
                         _%val413593%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-obligation-set!
         _%$obj413588%_
         _%obligation413601%_))))
  (define gxc#arithmetic-table::t
    (let ((__tmp414731 (list))
          (__tmp414730
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#arithmetic-table::t
       'arithmetic-table
       __tmp414731
       '(calls results domains)
       __tmp414730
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
    (lambda (_%calls413547%_ _%results413548%_ _%domains413549%_)
      (let* ((_%calls413558%_ _%calls413547%_)
             (_%results413563%_ _%results413548%_))
        (##structure
         gxc#arithmetic-table::t
         _%calls413558%_
         _%results413563%_
         _%domains413549%_))))
  (define gxc#make-arithmetic-table
    (lambda (_%calls413520%_ _%results413521%_ _%domains413522%_)
      (let* ((_%calls413532%_
              (let ((_g414715_ _%calls413520%_))
                (if (##structure-direct-instance-of? _g414715_ 'HashTable::t)
                    _g414715_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g414715_)))))
             (_%results413537%_
              (let ((_g414716_ _%results413521%_))
                (if (##structure-direct-instance-of? _g414716_ 'HashTable::t)
                    _g414716_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g414716_))))))
        (gxc#__make-arithmetic-table
         _%calls413532%_
         _%results413537%_
         _%domains413522%_))))
  (define gxc#__arithmetic-table-calls-set!
    (lambda (_%$obj413495%_ _%calls413496%_)
      (let* ((_%$obj413505%_ _%$obj413495%_) (_%calls413510%_ _%calls413496%_))
        (##unchecked-structure-set!
         _%$obj413505%_
         _%calls413510%_
         '1
         '#f
         '#f))))
  (define gxc#arithmetic-table-calls-set!
    (lambda (_%$obj413466%_ _%calls413467%_)
      (let* ((_%$obj413480%_
              (let ((_%val413477%_ _%$obj413466%_))
                (if (##structure-direct-instance-of?
                     _%val413477%_
                     'gxc#arithmetic-table::t)
                    _%val413477%_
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
                         _%val413477%_))
                      '#!void))))
             (_%calls413485%_
              (let ((_g414717_ _%calls413467%_))
                (if (##structure-direct-instance-of? _g414717_ 'HashTable::t)
                    _g414717_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g414717_))))))
        (gxc#__arithmetic-table-calls-set! _%$obj413480%_ _%calls413485%_))))
  (define gxc#__arithmetic-table-results-set!
    (lambda (_%$obj413441%_ _%results413442%_)
      (let* ((_%$obj413451%_ _%$obj413441%_)
             (_%results413456%_ _%results413442%_))
        (##unchecked-structure-set!
         _%$obj413451%_
         _%results413456%_
         '2
         '#f
         '#f))))
  (define gxc#arithmetic-table-results-set!
    (lambda (_%$obj413411%_ _%results413413%_)
      (let* ((_%$obj413426%_
              (let ((_%val413423%_ _%$obj413411%_))
                (if (##structure-direct-instance-of?
                     _%val413423%_
                     'gxc#arithmetic-table::t)
                    _%val413423%_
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
                         _%val413423%_))
                      '#!void))))
             (_%results413431%_
              (let ((_g414718_ _%results413413%_))
                (if (##structure-direct-instance-of? _g414718_ 'HashTable::t)
                    _g414718_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g414718_))))))
        (gxc#__arithmetic-table-results-set!
         _%$obj413426%_
         _%results413431%_))))
  (define gxc#arithmetic-loop::t
    (let ((__tmp414733 (list))
          (__tmp414732
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#arithmetic-loop::t
       'arithmetic-loop
       __tmp414733
       '(id assertions)
       __tmp414732
       '#f)))
  (define gxc#arithmetic-loop?
    (let () (##fast-call __make-class-predicate gxc#arithmetic-loop::t)))
  (define gxc#make-arithmetic-loop
    (lambda _%$args413408%_
      (##apply make-instance gxc#arithmetic-loop::t _%$args413408%_)))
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
    (let ((__tmp414735 (list gxc#::basic-xform::t))
          (__tmp414734 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::arithmetic::t
       '::arithmetic
       __tmp414735
       '(table rules predicates facts loops)
       __tmp414734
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
    (lambda (_%@@keywords413343%_
             _%$%table413336413344%_
             _%$%rules413337413346%_
             _%$%predicates413338413348%_
             _%$%facts413339413350%_
             _%$%loops413340413352%_)
      (let* ((_%table413355%_
              (if (eq? _%$%table413336413344%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table413336413344%_))
             (_%rules413357%_
              (if (eq? _%$%rules413337413346%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rules:))
                  _%$%rules413337413346%_))
             (_%predicates413359%_
              (if (eq? _%$%predicates413338413348%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'predicates:))
                  _%$%predicates413338413348%_))
             (_%facts413361%_
              (if (eq? _%$%facts413339413350%_ absent-value)
                  '()
                  _%$%facts413339413350%_))
             (_%loops413363%_
              (if (eq? _%$%loops413340413352%_ absent-value)
                  '()
                  _%$%loops413340413352%_))
             (_%table413377%_ _%table413355%_)
             (_%rules413382%_ _%rules413357%_)
             (_%predicates413385%_ _%predicates413359%_))
        (##structure
         gxc#::arithmetic::t
         _%table413377%_
         _%rules413382%_
         _%predicates413385%_
         _%facts413361%_
         _%loops413363%_))))
  (define gxc#__make-::arithmetic__@
    (letrec ((_g414741_
              (lambda (_g414742_
                       #!optional
                       (_g414744_ '#!missing-argument)
                       #!rest
                       _g414743_)
                (if (##vector? _g414742_)
                    (let _g414745_ ((_g414747_ _g414744_) (_g414748_ #f))
                      (cond ((##not (##pair? _g414747_))
                             (##apply gxc#__make-::arithmetic__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g414744_))
                            ((##keyword? (##car _g414747_))
                             (let _g414746_ ((_g414747_ _g414747_)
                                             (_g414736_ absent-value)
                                             (_g414737_ absent-value)
                                             (_g414738_ absent-value)
                                             (_g414739_ absent-value)
                                             (_g414740_ absent-value))
                               (if (##pair? _g414747_)
                                   (let ((_g414749_ (##car _g414747_))
                                         (_g414750_ (##cdr _g414747_)))
                                     (cond ((##not (##pair? _g414750_))
                                            (##apply keyword-dispatch
                                                     _g414742_
                                                     _g414741_
                                                     _g414744_))
                                           ((and (##eq? _g414749_ 'table:)
                                                 (##eq? _g414736_
                                                        absent-value))
                                            (_g414746_
                                             (##cdr _g414750_)
                                             (##car _g414750_)
                                             _g414737_
                                             _g414738_
                                             _g414739_
                                             _g414740_))
                                           ((and (##eq? _g414749_ 'rules:)
                                                 (##eq? _g414737_
                                                        absent-value))
                                            (_g414746_
                                             (##cdr _g414750_)
                                             _g414736_
                                             (##car _g414750_)
                                             _g414738_
                                             _g414739_
                                             _g414740_))
                                           ((and (##eq? _g414749_ 'predicates:)
                                                 (##eq? _g414738_
                                                        absent-value))
                                            (_g414746_
                                             (##cdr _g414750_)
                                             _g414736_
                                             _g414737_
                                             (##car _g414750_)
                                             _g414739_
                                             _g414740_))
                                           ((and (##eq? _g414749_ 'facts:)
                                                 (##eq? _g414739_
                                                        absent-value))
                                            (_g414746_
                                             (##cdr _g414750_)
                                             _g414736_
                                             _g414737_
                                             _g414738_
                                             (##car _g414750_)
                                             _g414740_))
                                           ((and (##eq? _g414749_ 'loops:)
                                                 (##eq? _g414740_
                                                        absent-value))
                                            (_g414746_
                                             (##cdr _g414750_)
                                             _g414736_
                                             _g414737_
                                             _g414738_
                                             _g414739_
                                             (##car _g414750_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g414742_
                                                     _g414741_
                                                     _g414744_))))
                                   (if _g414748_
                                       (begin
                                         (##set-cdr! _g414748_ '())
                                         (##apply gxc#__make-::arithmetic__%
                                                  #f
                                                  _g414736_
                                                  _g414737_
                                                  _g414738_
                                                  _g414739_
                                                  _g414740_
                                                  _g414744_))
                                       (gxc#__make-::arithmetic__%
                                        #f
                                        _g414736_
                                        _g414737_
                                        _g414738_
                                        _g414739_
                                        _g414740_)))))
                            ((or (##eq? (##car _g414747_) '#!key)
                                 (##eq? (##car _g414747_) '#!rest))
                             (##apply keyword-dispatch
                                      _g414742_
                                      _g414741_
                                      _g414744_))
                            (else (_g414745_ (##cdr _g414747_) _g414747_))))
                    (##apply gxc#__make-::arithmetic__%
                             _g414742_
                             (symbolic-table-ref
                              _g414742_
                              'table:
                              absent-value)
                             (symbolic-table-ref
                              _g414742_
                              'rules:
                              absent-value)
                             (symbolic-table-ref
                              _g414742_
                              'predicates:
                              absent-value)
                             (symbolic-table-ref
                              _g414742_
                              'facts:
                              absent-value)
                             (symbolic-table-ref
                              _g414742_
                              'loops:
                              absent-value)
                             (if (##eq? _g414744_ '#!missing-argument)
                                 _g414743_
                                 (##cons _g414744_ _g414743_)))))))
      _g414741_))
  (define gxc#__make-::arithmetic
    (lambda _%$%args413341413405%_
      (gxc#__make-::arithmetic__@
       '#(facts: rules: loops: predicates: table:)
       _%$%args413341413405%_)))
  (define gxc#make-::arithmetic__%
    (lambda (_%@@keywords413262%_
             _%$%table413255413263%_
             _%$%rules413256413265%_
             _%$%predicates413257413267%_
             _%$%facts413258413269%_
             _%$%loops413259413271%_)
      (let* ((_%table413274%_
              (if (eq? _%$%table413255413263%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table413255413263%_))
             (_%rules413276%_
              (if (eq? _%$%rules413256413265%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rules:))
                  _%$%rules413256413265%_))
             (_%predicates413278%_
              (if (eq? _%$%predicates413257413267%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'predicates:))
                  _%$%predicates413257413267%_))
             (_%facts413280%_
              (if (eq? _%$%facts413258413269%_ absent-value)
                  '()
                  _%$%facts413258413269%_))
             (_%loops413283%_
              (if (eq? _%$%loops413259413271%_ absent-value)
                  '()
                  _%$%loops413259413271%_))
             (_%table413301%_
              (let ((_%val413298%_ _%table413274%_))
                (if (##structure-direct-instance-of?
                     _%val413298%_
                     'gxc#arithmetic-table::t)
                    _%val413298%_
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
                         _%val413298%_))
                      '#!void))))
             (_%rules413306%_
              (let ((_g414721_ _%rules413276%_))
                (if (##structure-direct-instance-of? _g414721_ 'HashTable::t)
                    _g414721_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g414721_)))))
             (_%predicates413312%_
              (let ((_%val413309%_ _%predicates413278%_))
                (if (procedure? _%val413309%_)
                    _%val413309%_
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
                         _%val413309%_))
                      '#!void)))))
        (gxc#__make-::arithmetic__%
         '#f
         _%table413301%_
         _%rules413306%_
         _%predicates413312%_
         _%facts413280%_
         _%loops413283%_))))
  (define gxc#make-::arithmetic__@
    (letrec ((_g414756_
              (lambda (_g414757_
                       #!optional
                       (_g414759_ '#!missing-argument)
                       #!rest
                       _g414758_)
                (if (##vector? _g414757_)
                    (let _g414760_ ((_g414762_ _g414759_) (_g414763_ #f))
                      (cond ((##not (##pair? _g414762_))
                             (##apply gxc#make-::arithmetic__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g414759_))
                            ((##keyword? (##car _g414762_))
                             (let _g414761_ ((_g414762_ _g414762_)
                                             (_g414751_ absent-value)
                                             (_g414752_ absent-value)
                                             (_g414753_ absent-value)
                                             (_g414754_ absent-value)
                                             (_g414755_ absent-value))
                               (if (##pair? _g414762_)
                                   (let ((_g414764_ (##car _g414762_))
                                         (_g414765_ (##cdr _g414762_)))
                                     (cond ((##not (##pair? _g414765_))
                                            (##apply keyword-dispatch
                                                     _g414757_
                                                     _g414756_
                                                     _g414759_))
                                           ((and (##eq? _g414764_ 'table:)
                                                 (##eq? _g414751_
                                                        absent-value))
                                            (_g414761_
                                             (##cdr _g414765_)
                                             (##car _g414765_)
                                             _g414752_
                                             _g414753_
                                             _g414754_
                                             _g414755_))
                                           ((and (##eq? _g414764_ 'rules:)
                                                 (##eq? _g414752_
                                                        absent-value))
                                            (_g414761_
                                             (##cdr _g414765_)
                                             _g414751_
                                             (##car _g414765_)
                                             _g414753_
                                             _g414754_
                                             _g414755_))
                                           ((and (##eq? _g414764_ 'predicates:)
                                                 (##eq? _g414753_
                                                        absent-value))
                                            (_g414761_
                                             (##cdr _g414765_)
                                             _g414751_
                                             _g414752_
                                             (##car _g414765_)
                                             _g414754_
                                             _g414755_))
                                           ((and (##eq? _g414764_ 'facts:)
                                                 (##eq? _g414754_
                                                        absent-value))
                                            (_g414761_
                                             (##cdr _g414765_)
                                             _g414751_
                                             _g414752_
                                             _g414753_
                                             (##car _g414765_)
                                             _g414755_))
                                           ((and (##eq? _g414764_ 'loops:)
                                                 (##eq? _g414755_
                                                        absent-value))
                                            (_g414761_
                                             (##cdr _g414765_)
                                             _g414751_
                                             _g414752_
                                             _g414753_
                                             _g414754_
                                             (##car _g414765_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g414757_
                                                     _g414756_
                                                     _g414759_))))
                                   (if _g414763_
                                       (begin
                                         (##set-cdr! _g414763_ '())
                                         (##apply gxc#make-::arithmetic__%
                                                  #f
                                                  _g414751_
                                                  _g414752_
                                                  _g414753_
                                                  _g414754_
                                                  _g414755_
                                                  _g414759_))
                                       (gxc#make-::arithmetic__%
                                        #f
                                        _g414751_
                                        _g414752_
                                        _g414753_
                                        _g414754_
                                        _g414755_)))))
                            ((or (##eq? (##car _g414762_) '#!key)
                                 (##eq? (##car _g414762_) '#!rest))
                             (##apply keyword-dispatch
                                      _g414757_
                                      _g414756_
                                      _g414759_))
                            (else (_g414760_ (##cdr _g414762_) _g414762_))))
                    (##apply gxc#make-::arithmetic__%
                             _g414757_
                             (symbolic-table-ref
                              _g414757_
                              'table:
                              absent-value)
                             (symbolic-table-ref
                              _g414757_
                              'rules:
                              absent-value)
                             (symbolic-table-ref
                              _g414757_
                              'predicates:
                              absent-value)
                             (symbolic-table-ref
                              _g414757_
                              'facts:
                              absent-value)
                             (symbolic-table-ref
                              _g414757_
                              'loops:
                              absent-value)
                             (if (##eq? _g414759_ '#!missing-argument)
                                 _g414758_
                                 (##cons _g414759_ _g414758_)))))))
      _g414756_))
  (define gxc#make-::arithmetic
    (lambda _%$%args413260413332%_
      (gxc#make-::arithmetic__@
       '#(facts: rules: loops: predicates: table:)
       _%$%args413260413332%_)))
  (define gxc#__::arithmetic-table-set!
    (lambda (_%$obj413229%_ _%table413230%_)
      (let* ((_%$obj413239%_ _%$obj413229%_) (_%table413244%_ _%table413230%_))
        (##unchecked-structure-set!
         _%$obj413239%_
         _%table413244%_
         '1
         '#f
         '#f))))
  (define gxc#::arithmetic-table-set!
    (lambda (_%$obj413197%_ _%table413198%_)
      (let* ((_%$obj413211%_
              (let ((_%val413208%_ _%$obj413197%_))
                (if (##structure-direct-instance-of?
                     _%val413208%_
                     'gxc#::arithmetic::t)
                    _%val413208%_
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
                         _%val413208%_))
                      '#!void))))
             (_%table413219%_
              (let ((_%val413216%_ _%table413198%_))
                (if (##structure-direct-instance-of?
                     _%val413216%_
                     'gxc#arithmetic-table::t)
                    _%val413216%_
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
                         _%val413216%_))
                      '#!void)))))
        (gxc#__::arithmetic-table-set! _%$obj413211%_ _%table413219%_))))
  (define gxc#__::arithmetic-rules-set!
    (lambda (_%$obj413172%_ _%rules413173%_)
      (let* ((_%$obj413182%_ _%$obj413172%_) (_%rules413187%_ _%rules413173%_))
        (##unchecked-structure-set!
         _%$obj413182%_
         _%rules413187%_
         '2
         '#f
         '#f))))
  (define gxc#::arithmetic-rules-set!
    (lambda (_%$obj413143%_ _%rules413144%_)
      (let* ((_%$obj413157%_
              (let ((_%val413154%_ _%$obj413143%_))
                (if (##structure-direct-instance-of?
                     _%val413154%_
                     'gxc#::arithmetic::t)
                    _%val413154%_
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
                         _%val413154%_))
                      '#!void))))
             (_%rules413162%_
              (let ((_g414722_ _%rules413144%_))
                (if (##structure-direct-instance-of? _g414722_ 'HashTable::t)
                    _g414722_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g414722_))))))
        (gxc#__::arithmetic-rules-set! _%$obj413157%_ _%rules413162%_))))
  (define gxc#__::arithmetic-predicates-set!
    (lambda (_%$obj413118%_ _%predicates413119%_)
      (let* ((_%$obj413128%_ _%$obj413118%_)
             (_%predicates413133%_ _%predicates413119%_))
        (##unchecked-structure-set!
         _%$obj413128%_
         _%predicates413133%_
         '3
         '#f
         '#f))))
  (define gxc#::arithmetic-predicates-set!
    (lambda (_%$obj413085%_ _%predicates413087%_)
      (let* ((_%$obj413100%_
              (let ((_%val413097%_ _%$obj413085%_))
                (if (##structure-direct-instance-of?
                     _%val413097%_
                     'gxc#::arithmetic::t)
                    _%val413097%_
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
                         _%val413097%_))
                      '#!void))))
             (_%predicates413108%_
              (let ((_%val413105%_ _%predicates413087%_))
                (if (procedure? _%val413105%_)
                    _%val413105%_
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
                         _%val413105%_))
                      '#!void)))))
        (gxc#__::arithmetic-predicates-set!
         _%$obj413100%_
         _%predicates413108%_))))
  (define gxc#::arithmetic-bind-methods!
    (let ((__tmp414766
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
      (##fast-call make-atomic-promise __tmp414766)))
  (define gxc#__apply-arithmetic__%
    (lambda (_%@@keywords412987%_
             _%$%table412982412988%_
             _%$%rules412983412989%_
             _%$%predicates412984412990%_
             _%stx412991%_)
      (let* ((_%table412993%_
              (if (eq? _%$%table412982412988%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table412982412988%_))
             (_%rules412995%_
              (if (eq? _%$%rules412983412989%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rules:))
                  _%$%rules412983412989%_))
             (_%predicates412997%_
              (if (eq? _%$%predicates412984412990%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'predicates:))
                  _%$%predicates412984412990%_))
             (_%table413009%_ _%table412993%_)
             (_%rules413014%_ _%rules412995%_)
             (_%predicates413017%_ _%predicates412997%_))
        (force gxc#::arithmetic-bind-methods!)
        (let* ((_%self413066%_
                (let* ((_%table413027%_ _%table413009%_)
                       (_%rules413030%_ _%rules413014%_)
                       (_%predicates413033%_ _%predicates413017%_)
                       (_%facts413036%_ '())
                       (_%loops413039%_ '())
                       (_%table413046%_
                        (let ((_%val413043%_ _%table413027%_)) _%val413043%_))
                       (_%rules413056%_ _%rules413030%_)
                       (_%predicates413062%_
                        (let ((_%val413059%_ _%predicates413033%_))
                          _%val413059%_)))
                  (gxc#__make-::arithmetic__%
                   '#f
                   _%table413046%_
                   _%rules413056%_
                   _%predicates413062%_
                   _%facts413036%_
                   _%loops413039%_)))
               (__tmp414767
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self413066%_
                     _%stx412991%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp414767
           gxc#current-compile-method
           _%self413066%_)))))
  (define gxc#__apply-arithmetic__@
    (letrec ((_g414771_
              (lambda (_g414772_
                       #!optional
                       (_g414774_ '#!missing-argument)
                       #!rest
                       _g414773_)
                (if (##vector? _g414772_)
                    (let _g414775_ ((_g414777_ _g414774_) (_g414778_ #f))
                      (cond ((##not (##pair? _g414777_))
                             (##apply gxc#__apply-arithmetic__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g414774_))
                            ((##keyword? (##car _g414777_))
                             (let _g414776_ ((_g414777_ _g414777_)
                                             (_g414768_ absent-value)
                                             (_g414769_ absent-value)
                                             (_g414770_ absent-value))
                               (if (##pair? _g414777_)
                                   (let ((_g414779_ (##car _g414777_))
                                         (_g414780_ (##cdr _g414777_)))
                                     (cond ((##not (##pair? _g414780_))
                                            (##apply keyword-dispatch
                                                     _g414772_
                                                     _g414771_
                                                     _g414774_))
                                           ((and (##eq? _g414779_ 'table:)
                                                 (##eq? _g414768_
                                                        absent-value))
                                            (_g414776_
                                             (##cdr _g414780_)
                                             (##car _g414780_)
                                             _g414769_
                                             _g414770_))
                                           ((and (##eq? _g414779_ 'rules:)
                                                 (##eq? _g414769_
                                                        absent-value))
                                            (_g414776_
                                             (##cdr _g414780_)
                                             _g414768_
                                             (##car _g414780_)
                                             _g414770_))
                                           ((and (##eq? _g414779_ 'predicates:)
                                                 (##eq? _g414770_
                                                        absent-value))
                                            (_g414776_
                                             (##cdr _g414780_)
                                             _g414768_
                                             _g414769_
                                             (##car _g414780_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g414772_
                                                     _g414771_
                                                     _g414774_))))
                                   (if _g414778_
                                       (begin
                                         (##set-cdr! _g414778_ '())
                                         (##apply gxc#__apply-arithmetic__%
                                                  #f
                                                  _g414768_
                                                  _g414769_
                                                  _g414770_
                                                  _g414774_))
                                       (gxc#__apply-arithmetic__%
                                        #f
                                        _g414768_
                                        _g414769_
                                        _g414770_)))))
                            ((or (##eq? (##car _g414777_) '#!key)
                                 (##eq? (##car _g414777_) '#!rest))
                             (##apply keyword-dispatch
                                      _g414772_
                                      _g414771_
                                      _g414774_))
                            (else (_g414775_ (##cdr _g414777_) _g414777_))))
                    (##apply gxc#__apply-arithmetic__%
                             _g414772_
                             (symbolic-table-ref
                              _g414772_
                              'table:
                              absent-value)
                             (symbolic-table-ref
                              _g414772_
                              'rules:
                              absent-value)
                             (symbolic-table-ref
                              _g414772_
                              'predicates:
                              absent-value)
                             (if (##eq? _g414774_ '#!missing-argument)
                                 _g414773_
                                 (##cons _g414774_ _g414773_)))))))
      _g414771_))
  (define gxc#__apply-arithmetic
    (lambda _%$%args412985413081%_
      (gxc#__apply-arithmetic__@
       '#(#f table: #f #f rules: predicates:)
       _%$%args412985413081%_)))
  (define gxc#apply-arithmetic__%
    (lambda (_%@@keywords412921%_
             _%$%table412916412922%_
             _%$%rules412917412923%_
             _%$%predicates412918412924%_
             _%stx412925%_)
      (let* ((_%table412928%_
              (if (eq? _%$%table412916412922%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table412916412922%_))
             (_%rules412930%_
              (if (eq? _%$%rules412917412923%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rules:))
                  _%$%rules412917412923%_))
             (_%predicates412932%_
              (if (eq? _%$%predicates412918412924%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'predicates:))
                  _%$%predicates412918412924%_))
             (_%table412947%_
              (let ((_%val412944%_ _%table412928%_))
                (if (##structure-direct-instance-of?
                     _%val412944%_
                     'gxc#arithmetic-table::t)
                    _%val412944%_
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
                         _%val412944%_))
                      '#!void))))
             (_%rules412952%_
              (let ((_g414723_ _%rules412930%_))
                (if (##structure-direct-instance-of? _g414723_ 'HashTable::t)
                    _g414723_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g414723_)))))
             (_%predicates412958%_
              (let ((_%val412955%_ _%predicates412932%_))
                (if (procedure? _%val412955%_)
                    _%val412955%_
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
                         _%val412955%_))
                      '#!void)))))
        (gxc#__apply-arithmetic__%
         '#f
         _%table412947%_
         _%rules412952%_
         _%predicates412958%_
         _%stx412925%_))))
  (define gxc#apply-arithmetic__@
    (letrec ((_g414784_
              (lambda (_g414785_
                       #!optional
                       (_g414787_ '#!missing-argument)
                       #!rest
                       _g414786_)
                (if (##vector? _g414785_)
                    (let _g414788_ ((_g414790_ _g414787_) (_g414791_ #f))
                      (cond ((##not (##pair? _g414790_))
                             (##apply gxc#apply-arithmetic__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g414787_))
                            ((##keyword? (##car _g414790_))
                             (let _g414789_ ((_g414790_ _g414790_)
                                             (_g414781_ absent-value)
                                             (_g414782_ absent-value)
                                             (_g414783_ absent-value))
                               (if (##pair? _g414790_)
                                   (let ((_g414792_ (##car _g414790_))
                                         (_g414793_ (##cdr _g414790_)))
                                     (cond ((##not (##pair? _g414793_))
                                            (##apply keyword-dispatch
                                                     _g414785_
                                                     _g414784_
                                                     _g414787_))
                                           ((and (##eq? _g414792_ 'table:)
                                                 (##eq? _g414781_
                                                        absent-value))
                                            (_g414789_
                                             (##cdr _g414793_)
                                             (##car _g414793_)
                                             _g414782_
                                             _g414783_))
                                           ((and (##eq? _g414792_ 'rules:)
                                                 (##eq? _g414782_
                                                        absent-value))
                                            (_g414789_
                                             (##cdr _g414793_)
                                             _g414781_
                                             (##car _g414793_)
                                             _g414783_))
                                           ((and (##eq? _g414792_ 'predicates:)
                                                 (##eq? _g414783_
                                                        absent-value))
                                            (_g414789_
                                             (##cdr _g414793_)
                                             _g414781_
                                             _g414782_
                                             (##car _g414793_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g414785_
                                                     _g414784_
                                                     _g414787_))))
                                   (if _g414791_
                                       (begin
                                         (##set-cdr! _g414791_ '())
                                         (##apply gxc#apply-arithmetic__%
                                                  #f
                                                  _g414781_
                                                  _g414782_
                                                  _g414783_
                                                  _g414787_))
                                       (gxc#apply-arithmetic__%
                                        #f
                                        _g414781_
                                        _g414782_
                                        _g414783_)))))
                            ((or (##eq? (##car _g414790_) '#!key)
                                 (##eq? (##car _g414790_) '#!rest))
                             (##apply keyword-dispatch
                                      _g414785_
                                      _g414784_
                                      _g414787_))
                            (else (_g414788_ (##cdr _g414790_) _g414790_))))
                    (##apply gxc#apply-arithmetic__%
                             _g414785_
                             (symbolic-table-ref
                              _g414785_
                              'table:
                              absent-value)
                             (symbolic-table-ref
                              _g414785_
                              'rules:
                              absent-value)
                             (symbolic-table-ref
                              _g414785_
                              'predicates:
                              absent-value)
                             (if (##eq? _g414787_ '#!missing-argument)
                                 _g414786_
                                 (##cons _g414787_ _g414786_)))))))
      _g414784_))
  (define gxc#apply-arithmetic
    (lambda _%$%args412919412978%_
      (gxc#apply-arithmetic__@
       '#(#f table: #f #f rules: predicates:)
       _%$%args412919412978%_)))
  (define gxc#__make-arithmetic-context
    (lambda (_%rules412228%_ _%predicates412229%_)
      (let ((_%rules412238%_ _%rules412228%_))
        (let ((_%calls412250%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%results412251%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%domains412252%_ '()))
          (for-each
           (lambda (_%rule412254%_)
             (let* ((_%$%rule412255412285%_ _%rule412254%_)
                    (_%$%else412257412293%_ (lambda () '#!void))
                    (_%$%K412259412519%_
                     (lambda (_%obligation412296%_
                              _%result412297%_
                              _%guarded412298%_
                              _%direct412299%_
                              _%domain412300%_
                              _%maximum412301%_
                              _%minimum412302%_
                              _%name412303%_)
                       (let* ((_%h412319%_ _%calls412250%_)
                              (_%key412322%_ _%name412303%_)
                              (_%update412431%_
                               (lambda (_%$%g412324412326%_)
                                 (cons (let* ((_%operator412329%_
                                               _%name412303%_)
                                              (_%minimum412332%_
                                               _%minimum412302%_)
                                              (_%maximum412335%_
                                               _%maximum412301%_)
                                              (_%domain412338%_
                                               _%domain412300%_)
                                              (_%direct412341%_
                                               _%direct412299%_)
                                              (_%guarded412344%_
                                               _%guarded412298%_)
                                              (_%result412347%_
                                               _%result412297%_)
                                              (_%obligation412350%_
                                               _%obligation412296%_)
                                              (_%operator412357%_
                                               (let ((_%val412354%_
                                                      _%operator412329%_))
                                                 (if (symbol? _%val412354%_)
                                                     _%val412354%_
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
                                                          _%val412354%_))
                                                       '#!void))))
                                              (_%minimum412376%_
                                               (let ((_%val412373%_
                                                      _%minimum412332%_))
                                                 (if (fixnum? _%val412373%_)
                                                     _%val412373%_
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
                                                          _%val412373%_))
                                                       '#!void))))
                                              (_%maximum412387%_
                                               (let ((_%val412379%_
                                                      _%maximum412335%_))
                                                 (if (or (not _%val412379%_)
                                                         (fixnum? _%val412379%_))
                                                     _%val412379%_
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
                  _%val412379%_))
               '#!void))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%domain412393%_
                                               (let ((_%val412390%_
                                                      _%domain412338%_))
                                                 (if (symbol? _%val412390%_)
                                                     _%val412390%_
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
                                                          _%val412390%_))
                                                       '#!void))))
                                              (_%direct412399%_
                                               (let ((_%val412396%_
                                                      _%direct412341%_))
                                                 (if (symbol? _%val412396%_)
                                                     _%val412396%_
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
                                                          _%val412396%_))
                                                       '#!void))))
                                              (_%guarded412410%_
                                               (let ((_%val412402%_
                                                      _%guarded412344%_))
                                                 (if (or (not _%val412402%_)
                                                         (symbol? _%val412402%_))
                                                     _%val412402%_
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
                  _%val412402%_))
               '#!void))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%result412416%_
                                               (let ((_%val412413%_
                                                      _%result412347%_))
                                                 (if (symbol? _%val412413%_)
                                                     _%val412413%_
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
                                                          _%val412413%_))
                                                       '#!void))))
                                              (_%obligation412427%_
                                               (let ((_%val412419%_
                                                      _%obligation412350%_))
                                                 (if (or (not _%val412419%_)
                                                         (symbol? _%val412419%_))
                                                     _%val412419%_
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
                  _%val412419%_))
               '#!void)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (gxc#__make-arithmetic-entry
                                          _%operator412357%_
                                          _%minimum412376%_
                                          _%maximum412387%_
                                          _%domain412393%_
                                          _%direct412399%_
                                          _%guarded412410%_
                                          _%result412416%_
                                          _%obligation412427%_))
                                       _%$%g412324412326%_)))
                              (_%default412434%_ '())
                              (_%key412456%_
                               (let ((_%owner412448%_ _%h412319%_)
                                     (_%candidate412450%_ _%key412322%_))
                                 _%candidate412450%_))
                              (_%update412472%_
                               (let ((_%owner412458%_ _%h412319%_)
                                     (_%candidate412460%_ _%update412431%_))
                                 _%candidate412460%_)))
                         (##fast-call
                          __hash-update!__case1
                          _%h412319%_
                          _%key412456%_
                          _%update412472%_
                          _%default412434%_))
                       (let* ((_%h412479%_ _%results412251%_)
                              (_%key412482%_ _%direct412299%_)
                              (_%value412485%_ _%result412297%_)
                              (_%key412507%_
                               (let ((_%owner412499%_ _%h412479%_)
                                     (_%candidate412501%_ _%key412482%_))
                                 _%candidate412501%_))
                              (_%value412517%_
                               (let ((_%owner412509%_ _%h412479%_)
                                     (_%candidate412511%_ _%value412485%_))
                                 _%candidate412511%_)))
                         (##fast-call
                          __hash-put!
                          _%h412479%_
                          _%key412507%_
                          _%value412517%_))
                       (if (memq _%domain412300%_ _%domains412252%_)
                           '#!void
                           (set! _%domains412252%_
                                 (cons _%domain412300%_ _%domains412252%_))))))
               (if (pair? _%$%rule412255412285%_)
                   (let ((_%$%tl412261412522%_ (##cdr _%$%rule412255412285%_)))
                     (if (pair? _%$%tl412261412522%_)
                         (let ((_%$%hd412262412525%_
                                (##car _%$%tl412261412522%_))
                               (_%$%tl412263412527%_
                                (##cdr _%$%tl412261412522%_)))
                           (if (pair? _%$%hd412262412525%_)
                               (let ((_%$%hd412266412530%_
                                      (##car _%$%hd412262412525%_))
                                     (_%$%tl412267412532%_
                                      (##cdr _%$%hd412262412525%_)))
                                 (if (##eq? _%$%hd412266412530%_
                                            'arithmetic-operation)
                                     (if (pair? _%$%tl412267412532%_)
                                         (let ((_%$%hd412268412535%_
                                                (##car _%$%tl412267412532%_))
                                               (_%$%tl412269412537%_
                                                (##cdr _%$%tl412267412532%_)))
                                           (let ((_%name412540%_
                                                  _%$%hd412268412535%_))
                                             (if (pair? _%$%tl412269412537%_)
                                                 (let ((_%$%hd412270412542%_
                                                        (##car _%$%tl412269412537%_))
                                                       (_%$%tl412271412544%_
                                                        (##cdr _%$%tl412269412537%_)))
                                                   (let ((_%minimum412547%_
                                                          _%$%hd412270412542%_))
                                                     (if (pair? _%$%tl412271412544%_)
                                                         (let ((_%$%hd412272412549%_
                                                                (##car _%$%tl412271412544%_))
                                                               (_%$%tl412273412551%_
                                                                (##cdr _%$%tl412271412544%_)))
                                                           (let ((_%maximum412554%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd412272412549%_))
                     (if (pair? _%$%tl412273412551%_)
                         (let ((_%$%hd412274412556%_
                                (##car _%$%tl412273412551%_))
                               (_%$%tl412275412558%_
                                (##cdr _%$%tl412273412551%_)))
                           (let ((_%domain412561%_ _%$%hd412274412556%_))
                             (if (pair? _%$%tl412275412558%_)
                                 (let ((_%$%hd412276412563%_
                                        (##car _%$%tl412275412558%_))
                                       (_%$%tl412277412565%_
                                        (##cdr _%$%tl412275412558%_)))
                                   (let ((_%direct412568%_
                                          _%$%hd412276412563%_))
                                     (if (pair? _%$%tl412277412565%_)
                                         (let ((_%$%hd412278412570%_
                                                (##car _%$%tl412277412565%_))
                                               (_%$%tl412279412572%_
                                                (##cdr _%$%tl412277412565%_)))
                                           (let ((_%guarded412575%_
                                                  _%$%hd412278412570%_))
                                             (if (pair? _%$%tl412279412572%_)
                                                 (let ((_%$%hd412280412577%_
                                                        (##car _%$%tl412279412572%_))
                                                       (_%$%tl412281412579%_
                                                        (##cdr _%$%tl412279412572%_)))
                                                   (let ((_%result412582%_
                                                          _%$%hd412280412577%_))
                                                     (if (pair? _%$%tl412281412579%_)
                                                         (let ((_%$%hd412282412584%_
                                                                (##car _%$%tl412281412579%_))
                                                               (_%$%tl412283412586%_
                                                                (##cdr _%$%tl412281412579%_)))
                                                           (let ((_%obligation412589%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd412282412584%_))
                     (if (null? _%$%tl412283412586%_)
                         (if (pair? _%$%tl412263412527%_)
                             (let ((_%$%hd412264412591%_
                                    (##car _%$%tl412263412527%_))
                                   (_%$%tl412265412593%_
                                    (##cdr _%$%tl412263412527%_)))
                               (if (null? _%$%hd412264412591%_)
                                   (if (null? _%$%tl412265412593%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K412259412519%_
                                          _%obligation412589%_
                                          _%result412582%_
                                          _%guarded412575%_
                                          _%direct412568%_
                                          _%domain412561%_
                                          _%maximum412554%_
                                          _%minimum412547%_
                                          _%name412540%_))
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
           (let* ((_%h412603%_ _%rules412238%_)
                  (_%key412606%_ 'arithmetic-operation)
                  (_%default412609%_ '())
                  (_%key412631%_
                   (let ((_%owner412623%_ _%h412603%_)
                         (_%candidate412625%_ _%key412606%_))
                     _%candidate412625%_)))
             (##fast-call
              __hash-ref__case1
              _%h412603%_
              _%key412631%_
              _%default412609%_)))
          (for-each
           (lambda (_%rule412633%_)
             (let* ((_%$%rule412634412654%_ _%rule412633%_)
                    (_%$%else412636412662%_ (lambda () '#!void))
                    (_%$%K412638412777%_
                     (lambda (_%domain412665%_
                              _%operator412666%_
                              _%variant412667%_)
                       (for-each
                        (lambda (_%entry412669%_)
                          (if (eq? _%domain412665%_
                                   (##direct-structure-ref
                                    _%entry412669%_
                                    '4
                                    gxc#arithmetic-entry::t
                                    '#f))
                              (let* ((_%h412684%_ _%calls412250%_)
                                     (_%key412687%_ _%variant412667%_)
                                     (_%update412694%_
                                      (lambda (_%$%g412689412691%_)
                                        (cons _%entry412669%_
                                              _%$%g412689412691%_)))
                                     (_%default412697%_ '())
                                     (_%key412722%_
                                      (let ((_%owner412714%_ _%h412684%_)
                                            (_%candidate412716%_
                                             _%key412687%_))
                                        _%candidate412716%_))
                                     (_%update412738%_
                                      (let ((_%owner412724%_ _%h412684%_)
                                            (_%candidate412726%_
                                             _%update412694%_))
                                        _%candidate412726%_)))
                                (##fast-call
                                 __hash-update!__case1
                                 _%h412684%_
                                 _%key412722%_
                                 _%update412738%_
                                 _%default412697%_))
                              '#!void))
                        (let* ((_%h412747%_ _%calls412250%_)
                               (_%key412750%_ _%operator412666%_)
                               (_%default412753%_ '())
                               (_%key412775%_
                                (let ((_%owner412767%_ _%h412747%_)
                                      (_%candidate412769%_ _%key412750%_))
                                  _%candidate412769%_)))
                          (##fast-call
                           __hash-ref__case1
                           _%h412747%_
                           _%key412775%_
                           _%default412753%_))))))
               (if (pair? _%$%rule412634412654%_)
                   (let ((_%$%tl412640412780%_ (##cdr _%$%rule412634412654%_)))
                     (if (pair? _%$%tl412640412780%_)
                         (let ((_%$%hd412641412783%_
                                (##car _%$%tl412640412780%_))
                               (_%$%tl412642412785%_
                                (##cdr _%$%tl412640412780%_)))
                           (if (pair? _%$%hd412641412783%_)
                               (let ((_%$%hd412645412788%_
                                      (##car _%$%hd412641412783%_))
                                     (_%$%tl412646412790%_
                                      (##cdr _%$%hd412641412783%_)))
                                 (if (##eq? _%$%hd412645412788%_
                                            'arithmetic-variant)
                                     (if (pair? _%$%tl412646412790%_)
                                         (let ((_%$%hd412647412793%_
                                                (##car _%$%tl412646412790%_))
                                               (_%$%tl412648412795%_
                                                (##cdr _%$%tl412646412790%_)))
                                           (let ((_%variant412798%_
                                                  _%$%hd412647412793%_))
                                             (if (pair? _%$%tl412648412795%_)
                                                 (let ((_%$%hd412649412800%_
                                                        (##car _%$%tl412648412795%_))
                                                       (_%$%tl412650412802%_
                                                        (##cdr _%$%tl412648412795%_)))
                                                   (let ((_%operator412805%_
                                                          _%$%hd412649412800%_))
                                                     (if (pair? _%$%tl412650412802%_)
                                                         (let ((_%$%hd412651412807%_
                                                                (##car _%$%tl412650412802%_))
                                                               (_%$%tl412652412809%_
                                                                (##cdr _%$%tl412650412802%_)))
                                                           (let ((_%domain412812%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd412651412807%_))
                     (if (null? _%$%tl412652412809%_)
                         (if (pair? _%$%tl412642412785%_)
                             (let ((_%$%hd412643412814%_
                                    (##car _%$%tl412642412785%_))
                                   (_%$%tl412644412816%_
                                    (##cdr _%$%tl412642412785%_)))
                               (if (null? _%$%hd412643412814%_)
                                   (if (null? _%$%tl412644412816%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K412638412777%_
                                          _%domain412812%_
                                          _%operator412805%_
                                          _%variant412798%_))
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
           (let* ((_%h412826%_ _%rules412238%_)
                  (_%key412829%_ 'arithmetic-variant)
                  (_%default412832%_ '())
                  (_%key412854%_
                   (let ((_%owner412846%_ _%h412826%_)
                         (_%candidate412848%_ _%key412829%_))
                     _%candidate412848%_)))
             (##fast-call
              __hash-ref__case1
              _%h412826%_
              _%key412854%_
              _%default412832%_)))
          (if (pair? _%domains412252%_)
              (let* ((_%table412877%_
                      (let* ((_%calls412856%_ _%calls412250%_)
                             (_%results412859%_ _%results412251%_)
                             (_%domains412862%_ _%domains412252%_)
                             (_%calls412866%_ _%calls412856%_)
                             (_%results412873%_ _%results412859%_))
                        (gxc#__make-arithmetic-table
                         _%calls412866%_
                         _%results412873%_
                         _%domains412862%_)))
                     (_%rules412880%_ _%rules412238%_)
                     (_%predicates412883%_ _%predicates412229%_)
                     (_%facts412886%_ '())
                     (_%loops412889%_ '())
                     (_%table412896%_
                      (let ((_%val412893%_ _%table412877%_)) _%val412893%_))
                     (_%rules412905%_ _%rules412880%_)
                     (_%predicates412911%_
                      (let ((_%val412908%_ _%predicates412883%_))
                        (if (procedure? _%val412908%_)
                            _%val412908%_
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
                                 _%val412908%_))
                              '#!void)))))
                (gxc#__make-::arithmetic__%
                 '#f
                 _%table412896%_
                 _%rules412905%_
                 _%predicates412911%_
                 _%facts412886%_
                 _%loops412889%_))
              '#f)))))
  (define gxc#make-arithmetic-context
    (lambda (_%rules412206%_ _%predicates412207%_)
      (let ((_%rules412216%_
             (let ((_g414724_ _%rules412206%_))
               (if (##structure-direct-instance-of? _g414724_ 'HashTable::t)
                   _g414724_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g414724_))))))
        (gxc#__make-arithmetic-context _%rules412216%_ _%predicates412207%_))))
  (define gxc#optimize-arithmetic__%
    (lambda (_%stx412136%_ _%rules412137%_ _%predicates412138%_ _%pass412139%_)
      (if _%pass412139%_
          (let* ((_%stx412141%_ _%stx412136%_)
                 (_%table412144%_
                  (##direct-structure-ref
                   _%pass412139%_
                   '1
                   gxc#::arithmetic::t
                   '#f))
                 (_%rules412147%_ _%rules412137%_)
                 (_%predicates412150%_ _%predicates412138%_)
                 (_%table412157%_
                  (let ((_%val412154%_ _%table412144%_)) _%val412154%_))
                 (_%rules412166%_
                  (let ((_g414725_ _%rules412147%_))
                    (if (##structure-direct-instance-of?
                         _g414725_
                         'HashTable::t)
                        _g414725_
                        (let ()
                          (##fast-call
                           cast-adapt
                           HashTable::interface
                           _g414725_)))))
                 (_%predicates412172%_
                  (let ((_%val412169%_ _%predicates412150%_))
                    (if (procedure? _%val412169%_)
                        _%val412169%_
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
                             _%val412169%_))
                          '#!void)))))
            (gxc#__apply-arithmetic__%
             '#f
             _%table412157%_
             _%rules412166%_
             _%predicates412172%_
             _%stx412141%_))
          _%stx412136%_)))
  (define gxc#optimize-arithmetic__0
    (lambda (_%stx412179%_ _%rules412180%_ _%predicates412181%_)
      (let ((_%pass412199%_
             (let* ((_%rules412183%_ _%rules412180%_)
                    (_%predicates412186%_ _%predicates412181%_)
                    (_%rules412190%_
                     (let ((_g414726_ _%rules412183%_))
                       (if (##structure-direct-instance-of?
                            _g414726_
                            'HashTable::t)
                           _g414726_
                           (let ()
                             (##fast-call
                              cast-adapt
                              HashTable::interface
                              _g414726_))))))
               (gxc#__make-arithmetic-context
                _%rules412190%_
                _%predicates412186%_))))
        (gxc#optimize-arithmetic__%
         _%stx412179%_
         _%rules412180%_
         _%predicates412181%_
         _%pass412199%_))))
  (define gxc#optimize-arithmetic
    (lambda (_g414794_
             _g414795_
             _g414796_
             #!optional
             (_g414797_ '#!missing-argument))
      (cond ((##eq? _g414797_ '#!missing-argument)
             (gxc#optimize-arithmetic__0 _g414794_ _g414795_ _g414796_))
            (else
             (gxc#optimize-arithmetic__%
              _g414794_
              _g414795_
              _g414796_
              _g414797_)))))
  (define gxc#arithmetic-class
    (lambda (_%type412133%_)
      (if (##structure-instance-of? _%type412133%_ 'gxc#!class::t)
          (##unchecked-structure-ref _%type412133%_ '1 '#f '#f)
          '#f)))
  (define gxc#__arithmetic-domain
    (lambda (_%self411981%_ _%expr411982%_)
      (let* ((_%self411991%_ _%self411981%_)
             (_%$e412119%_
              (let* ((_%__stx414208414209%_ _%expr411982%_)
                     (_%$%g412004412023%_
                      (lambda ()
                        (let ()
                          (declare (not safe))
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid match target"
                           _%__stx414208414209%_)))))
                (let ((_%__kont414210414211%_
                       (lambda (_%$%g412006412067%_)
                         (let* ((_%h412090%_
                                 (##unchecked-structure-ref
                                  (##unchecked-structure-ref
                                   _%self411991%_
                                   '1
                                   '#f
                                   '#f)
                                  '2
                                  '#f
                                  '#f))
                                (_%key412093%_
                                 (let ()
                                   (##fast-call
                                    gxc#identifier-symbol
                                    _%$%g412006412067%_)))
                                (_%key412114%_
                                 (let ((_%owner412106%_ _%h412090%_)
                                       (_%candidate412108%_ _%key412093%_))
                                   _%candidate412108%_)))
                           (##fast-call
                            __hash-get
                            _%h412090%_
                            _%key412114%_))))
                      (_%__kont414212414213%_ (lambda () '#f)))
                  (if (let () (##fast-call gx#stx-pair? _%__stx414208414209%_))
                      (let ((_%$%e412007412035%_
                             (let ()
                               (##fast-call gx#stx-e _%__stx414208414209%_))))
                        (let ((_%$%tl412009412040%_
                               (##cdr _%$%e412007412035%_))
                              (_%$%hd412008412038%_
                               (##car _%$%e412007412035%_)))
                          (if (let ()
                                (##fast-call
                                 gx#identifier?
                                 _%$%hd412008412038%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-eq?
                                     '%#call
                                     _%$%hd412008412038%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl412009412040%_))
                                      (let ((_%$%e412010412043%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl412009412040%_))))
                                        (let ((_%$%tl412012412048%_
                                               (##cdr _%$%e412010412043%_))
                                              (_%$%hd412011412046%_
                                               (##car _%$%e412010412043%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%hd412011412046%_))
                                              (let ((_%$%e412013412051%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%hd412011412046%_))))
                                                (let ((_%$%tl412015412056%_
                                                       (##cdr _%$%e412013412051%_))
                                                      (_%$%hd412014412054%_
                                                       (##car _%$%e412013412051%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#identifier?
                                                         _%$%hd412014412054%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-eq?
                                                             '%#ref
                                                             _%$%hd412014412054%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%tl412015412056%_))
                      (let ((_%$%e412016412059%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl412015412056%_))))
                        (let ((_%$%tl412018412064%_
                               (##cdr _%$%e412016412059%_))
                              (_%$%hd412017412062%_
                               (##car _%$%e412016412059%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-null?
                                 _%$%tl412018412064%_))
                              (_%__kont414210414211%_ _%$%hd412017412062%_)
                              (_%__kont414212414213%_))))
                      (_%__kont414212414213%_))
                  (_%__kont414212414213%_))
              (_%__kont414212414213%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont414212414213%_))))
                                      (_%__kont414212414213%_))
                                  (_%__kont414212414213%_))
                              (_%__kont414212414213%_))))
                      (_%__kont414212414213%_))))))
        (if _%$e412119%_
            _%$e412119%_
            (let ((_%nominal412122%_
                   (gxc#arithmetic-class
                    (let ()
                      (##fast-call
                       gxc#apply-basic-expression-type
                       _%expr411982%_)))))
              (if (memq _%nominal412122%_
                        (##unchecked-structure-ref
                         (##unchecked-structure-ref _%self411991%_ '1 '#f '#f)
                         '3
                         '#f
                         '#f))
                  _%nominal412122%_
                  (let ((_%$%term412123412125%_
                         (let ()
                           (##fast-call gxc#proof-operand _%expr411982%_))))
                    (if _%$%term412123412125%_
                        (let ((_%term412127%_ _%$%term412123412125%_))
                          (let ((__tmp414799
                                 (lambda (_%domain412129%_)
                                   (if (let ((__tmp414801
                                              (lambda (_%p412131%_)
                                                (equal? (##unchecked-structure-ref
                                                         _%p412131%_
                                                         '1
                                                         '#f
                                                         '#f)
                                                        (cons _%domain412129%_
                                                              (cons _%term412127%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (__tmp414800
                                              (##unchecked-structure-ref
                                               _%self411991%_
                                               '4
                                               '#f
                                               '#f)))
                                         (##fast-call
                                          find
                                          __tmp414801
                                          __tmp414800))
                                       _%domain412129%_
                                       '#f)))
                                (__tmp414798
                                 (##unchecked-structure-ref
                                  (##unchecked-structure-ref
                                   _%self411991%_
                                   '1
                                   '#f
                                   '#f)
                                  '3
                                  '#f
                                  '#f)))
                            (##fast-call ormap__0 __tmp414799 __tmp414798)))
                        '#f))))))))
  (define gxc#arithmetic-domain
    (lambda (_%self411959%_ _%expr411960%_)
      (let ((_%self411969%_ _%self411959%_))
        (gxc#__arithmetic-domain _%self411969%_ _%expr411960%_))))
  (define gxc#observe-arithmetic-operands
    (lambda (_%terms411949%_ _%domains411950%_ _%test411951%_ _%facts411952%_)
      (let ((__tmp414802
             (lambda (_%term411954%_ _%out411955%_)
               (let ((_%domain411957%_
                      (gxc#arithmetic-class
                       (if (symbol? _%term411954%_)
                           (let ()
                             (##fast-call
                              gxc#optimizer-resolve-type
                              _%term411954%_))
                           (let ((__tmp414803
                                  (cons '%#quote (cons _%term411954%_ '()))))
                             (##fast-call
                              gxc#apply-basic-expression-type
                              __tmp414803))))))
                 (if (memq _%domain411957%_ _%domains411950%_)
                     (let ((__tmp414804
                            (cons _%domain411957%_ (cons _%term411954%_ '()))))
                       (##fast-call
                        gxc#observe
                        __tmp414804
                        _%test411951%_
                        _%out411955%_))
                     _%out411955%_)))))
        (##fast-call foldl__0 __tmp414802 _%facts411952%_ _%terms411949%_))))
  (define gxc#__computed-bound-facts
    (lambda (_%self411534%_ _%test411535%_ _%edge411536%_ _%facts411537%_)
      (let ((_%self411546%_ _%self411534%_))
        (letrec ((_%bound411558%_
                  (lambda (_%op411911%_
                           _%ref411912%_
                           _%expr411913%_
                           _%left?411914%_)
                    (let ((_%$%name411915411917%_
                           (let ()
                             (##fast-call gxc#proof-reference _%ref411912%_))))
                      (if _%$%name411915411917%_
                          (let* ((_%name411919%_ _%$%name411915411917%_)
                                 (_%$%domain411920411939%_
                                  (let* ((_%self411922%_ _%self411546%_)
                                         (_%expr411925%_ _%expr411913%_)
                                         (_%self411929%_ _%self411922%_))
                                    (gxc#__arithmetic-domain
                                     _%self411929%_
                                     _%expr411925%_))))
                            (if _%$%domain411920411939%_
                                (let* ((_%domain411941%_
                                        _%$%domain411920411939%_)
                                       (_%$%value411942411944%_ (##gensym)))
                                  (if _%$%value411942411944%_
                                      (let ((_%value411946%_
                                             _%$%value411942411944%_))
                                        (let ((__tmp414807
                                               (cons _%edge411536%_
                                                     (cons _%op411911%_
                                                           (cons (if _%left?411914%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%name411919%_
                             _%value411946%_)
                         (cons (if _%left?411914%_
                                   _%value411946%_
                                   _%name411919%_)
                               '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (__tmp414805
                                               (let ((__tmp414806
                                                      (cons _%domain411941%_
                                                            (cons _%value411946%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (##fast-call
                                                  gxc#observe
                                                  __tmp414806
                                                  _%test411535%_
                                                  _%facts411537%_))))
                                          (##fast-call
                                           gxc#observe
                                           __tmp414807
                                           _%test411535%_
                                           __tmp414805)))
                                      '#f))
                                '#f))
                          '#f)))))
          (let* ((_%__stx414344414345%_ _%test411535%_)
                 (_%$%g411561411588%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx414344414345%_)))))
            (let ((_%__kont414346414347%_
                   (lambda (_%$%g411563411648%_
                            _%$%g411564411649%_
                            _%$%g411565411650%_)
                     (let ((_%$%name411673411675%_
                            (let ()
                              (##fast-call
                               gxc#proof-operator
                               _%$%g411565411650%_))))
                       (if _%$%name411673411675%_
                           (let* ((_%name411677%_ _%$%name411673411675%_)
                                  (_%$%_411678411714%_
                                   (let* ((_%h411688%_
                                           (##unchecked-structure-ref
                                            (##unchecked-structure-ref
                                             _%self411546%_
                                             '1
                                             '#f
                                             '#f)
                                            '1
                                            '#f
                                            '#f))
                                          (_%key411691%_ _%name411677%_)
                                          (_%key411712%_
                                           (let ((_%owner411704%_ _%h411688%_)
                                                 (_%candidate411706%_
                                                  _%key411691%_))
                                             _%candidate411706%_)))
                                     (##fast-call
                                      __hash-get
                                      _%h411688%_
                                      _%key411712%_))))
                             (if _%$%_411678411714%_
                                 (let* ((_%_411717%_ _%$%_411678411714%_)
                                        (_%__stx414250414251%_
                                         (cons _%$%g411564411649%_
                                               (cons _%$%g411563411648%_ '())))
                                        (_%$%g411723411764%_
                                         (lambda ()
                                           (let ()
                                             (declare (not safe))
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%__stx414250414251%_)))))
                                   (let ((_%__kont414252414253%_
                                          (lambda (_%$%g411725411886%_
                                                   _%$%g411726411887%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%bound411558%_
                                               _%name411677%_
                                               _%$%g411726411887%_
                                               _%$%g411563411648%_
                                               '#t))))
                                         (_%__kont414254414255%_
                                          (lambda (_%$%g411742411822%_
                                                   _%$%g411743411823%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%bound411558%_
                                               _%name411677%_
                                               _%$%g411742411822%_
                                               _%$%g411564411649%_
                                               '#f))))
                                         (_%__kont414256414257%_
                                          (lambda (_%$%g411759411769%_) '#f)))
                                     (let ((_%__match414313414314%_
                                            (lambda (_%$%e411744411782%_
                                                     _%$%hd411745411785%_
                                                     _%$%tl411746411787%_
                                                     _%$%e411747411790%_
                                                     _%$%hd411748411793%_
                                                     _%$%tl411749411795%_)
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-eq?
                                                     '%#call
                                                     _%$%hd411748411793%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl411746411787%_))
                                                      (let ((_%$%e411750411798%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl411746411787%_))))
                                                        (let ((_%$%tl411752411803%_
                                                               (##cdr _%$%e411750411798%_))
                                                              (_%$%hd411751411801%_
                                                               (##car _%$%e411750411798%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%hd411751411801%_))
                      (let ((_%$%e411753411806%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd411751411801%_))))
                        (let ((_%$%tl411755411811%_
                               (##cdr _%$%e411753411806%_))
                              (_%$%hd411754411809%_
                               (##car _%$%e411753411806%_)))
                          (if (let ()
                                (##fast-call
                                 gx#identifier?
                                 _%$%hd411754411809%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-eq?
                                     '%#ref
                                     _%$%hd411754411809%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl411755411811%_))
                                      (let ((_%$%e411756411814%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl411755411811%_))))
                                        (let ((_%$%tl411758411819%_
                                               (##cdr _%$%e411756411814%_))
                                              (_%$%hd411757411817%_
                                               (##car _%$%e411756411814%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl411758411819%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl411752411803%_))
                                                  (_%__kont414254414255%_
                                                   _%$%hd411757411817%_
                                                   _%$%tl411749411795%_)
                                                  (_%__kont414256414257%_
                                                   _%__stx414250414251%_))
                                              (_%__kont414256414257%_
                                               _%__stx414250414251%_))))
                                      (_%__kont414256414257%_
                                       _%__stx414250414251%_))
                                  (_%__kont414256414257%_
                                   _%__stx414250414251%_))
                              (_%__kont414256414257%_ _%__stx414250414251%_))))
                      (_%__kont414256414257%_ _%__stx414250414251%_))))
              (_%__kont414256414257%_ _%__stx414250414251%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont414256414257%_
                                                   _%__stx414250414251%_)))))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%__stx414250414251%_))
                                           (let ((_%$%e411727411846%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%__stx414250414251%_))))
                                             (let ((_%$%tl411729411851%_
                                                    (##cdr _%$%e411727411846%_))
                                                   (_%$%hd411728411849%_
                                                    (##car _%$%e411727411846%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%hd411728411849%_))
                                                   (let ((_%$%e411730411854%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%hd411728411849%_))))
                                                     (let ((_%$%tl411732411859%_
                                                            (##cdr _%$%e411730411854%_))
                                                           (_%$%hd411731411857%_
                                                            (##car _%$%e411730411854%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#identifier?
                                                              _%$%hd411731411857%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-eq? '%#ref _%$%hd411731411857%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl411732411859%_))
                           (let ((_%$%e411733411862%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl411732411859%_))))
                             (let ((_%$%tl411735411867%_
                                    (##cdr _%$%e411733411862%_))
                                   (_%$%hd411734411865%_
                                    (##car _%$%e411733411862%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl411735411867%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%tl411729411851%_))
                                       (let ((_%$%e411736411870%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%tl411729411851%_))))
                                         (let ((_%$%tl411738411875%_
                                                (##cdr _%$%e411736411870%_))
                                               (_%$%hd411737411873%_
                                                (##car _%$%e411736411870%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%hd411737411873%_))
                                               (let ((_%$%e411739411878%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%hd411737411873%_))))
                                                 (let ((_%$%tl411741411883%_
                                                        (##cdr _%$%e411739411878%_))
                                                       (_%$%hd411740411881%_
                                                        (##car _%$%e411739411878%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#identifier?
                                                          _%$%hd411740411881%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-eq?
                                                              '%#call
                                                              _%$%hd411740411881%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-null? _%$%tl411738411875%_))
                       (_%__kont414252414253%_
                        _%$%tl411741411883%_
                        _%$%hd411734411865%_)
                       (_%__kont414256414257%_ _%__stx414250414251%_))
                   (_%__kont414256414257%_ _%__stx414250414251%_))
               (_%__kont414256414257%_ _%__stx414250414251%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%__kont414256414257%_
                                                _%__stx414250414251%_))))
                                       (_%__kont414256414257%_
                                        _%__stx414250414251%_))
                                   (_%__kont414256414257%_
                                    _%__stx414250414251%_))))
                           (_%__kont414256414257%_ _%__stx414250414251%_))
                       (_%__match414313414314%_
                        _%$%e411727411846%_
                        _%$%hd411728411849%_
                        _%$%tl411729411851%_
                        _%$%e411730411854%_
                        _%$%hd411731411857%_
                        _%$%tl411732411859%_))
                   (_%__kont414256414257%_ _%__stx414250414251%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont414256414257%_
                                                    _%__stx414250414251%_))))
                                           (_%__kont414256414257%_
                                            _%__stx414250414251%_)))))
                                 '#f))
                           '#f))))
                  (_%__kont414348414349%_ (lambda () '#f)))
              (if (let () (##fast-call gx#stx-pair? _%__stx414344414345%_))
                  (let ((_%$%e411566411600%_
                         (let ()
                           (##fast-call gx#stx-e _%__stx414344414345%_))))
                    (let ((_%$%tl411568411605%_ (##cdr _%$%e411566411600%_))
                          (_%$%hd411567411603%_ (##car _%$%e411566411600%_)))
                      (if (let ()
                            (##fast-call gx#identifier? _%$%hd411567411603%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-eq?
                                 '%#call
                                 _%$%hd411567411603%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%tl411568411605%_))
                                  (let ((_%$%e411569411608%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%tl411568411605%_))))
                                    (let ((_%$%tl411571411613%_
                                           (##cdr _%$%e411569411608%_))
                                          (_%$%hd411570411611%_
                                           (##car _%$%e411569411608%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%hd411570411611%_))
                                          (let ((_%$%e411572411616%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%hd411570411611%_))))
                                            (let ((_%$%tl411574411621%_
                                                   (##cdr _%$%e411572411616%_))
                                                  (_%$%hd411573411619%_
                                                   (##car _%$%e411572411616%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#identifier?
                                                     _%$%hd411573411619%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-eq?
                                                         '%#ref
                                                         _%$%hd411573411619%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl411574411621%_))
                                                          (let ((_%$%e411575411624%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl411574411621%_))))
                    (let ((_%$%tl411577411629%_ (##cdr _%$%e411575411624%_))
                          (_%$%hd411576411627%_ (##car _%$%e411575411624%_)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl411577411629%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl411571411613%_))
                              (let ((_%$%e411578411632%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl411571411613%_))))
                                (let ((_%$%tl411580411637%_
                                       (##cdr _%$%e411578411632%_))
                                      (_%$%hd411579411635%_
                                       (##car _%$%e411578411632%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl411580411637%_))
                                      (let ((_%$%e411581411640%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl411580411637%_))))
                                        (let ((_%$%tl411583411645%_
                                               (##cdr _%$%e411581411640%_))
                                              (_%$%hd411582411643%_
                                               (##car _%$%e411581411640%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl411583411645%_))
                                              (_%__kont414346414347%_
                                               _%$%hd411582411643%_
                                               _%$%hd411579411635%_
                                               _%$%hd411576411627%_)
                                              (_%__kont414348414349%_))))
                                      (_%__kont414348414349%_))))
                              (_%__kont414348414349%_))
                          (_%__kont414348414349%_))))
                  (_%__kont414348414349%_))
              (_%__kont414348414349%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont414348414349%_))))
                                          (_%__kont414348414349%_))))
                                  (_%__kont414348414349%_))
                              (_%__kont414348414349%_))
                          (_%__kont414348414349%_))))
                  (_%__kont414348414349%_))))))))
  (define gxc#computed-bound-facts
    (lambda (_%self411510%_ _%test411511%_ _%edge411512%_ _%facts411513%_)
      (let ((_%self411522%_ _%self411510%_))
        (gxc#__computed-bound-facts
         _%self411522%_
         _%test411511%_
         _%edge411512%_
         _%facts411513%_))))
  (define gxc#__arithmetic-true-facts
    (lambda (_%self411453%_ _%test411454%_ _%facts411455%_)
      (let ((_%self411464%_ _%self411453%_))
        (let ((_%domains411476%_
               (##unchecked-structure-ref
                (##unchecked-structure-ref _%self411464%_ '1 '#f '#f)
                '3
                '#f
                '#f))
              (_%atoms411479%_
               (let ((__tmp414808
                      (##unchecked-structure-ref _%self411464%_ '3 '#f '#f)))
                 (##fast-call
                  gxc#observed-conjuncts
                  _%test411454%_
                  __tmp414808
                  '#f
                  identity))))
          (for-each
           (lambda (_%atom411481%_)
             (if (let () (##fast-call ormap__0 pair? _%atom411481%_))
                 '#!void
                 (begin
                   (set! _%facts411455%_
                         (gxc#observe-arithmetic-operands
                          (cdr _%atom411481%_)
                          _%domains411476%_
                          _%test411454%_
                          (let ((__tmp414809 (cons 'true _%atom411481%_)))
                            (##fast-call
                             gxc#observe
                             __tmp414809
                             _%test411454%_
                             _%facts411455%_))))
                   (if (##fx= (length _%atom411481%_) '2)
                       (let ((_%domain411483%_
                              (gxc#arithmetic-class
                               (let ((__tmp414810 (car _%atom411481%_)))
                                 (##fast-call
                                  gxc#nominal-predicate-class
                                  __tmp414810)))))
                         (if (memq _%domain411483%_ _%domains411476%_)
                             (set! _%facts411455%_
                                   (let ((__tmp414811
                                          (cons _%domain411483%_
                                                (cons (cadr _%atom411481%_)
                                                      '()))))
                                     (##fast-call
                                      gxc#observe
                                      __tmp414811
                                      _%test411454%_
                                      _%facts411455%_)))
                             '#!void))
                       '#!void))))
           _%atoms411479%_)
          (let ((_%$e411507%_
                 (if (null? _%atoms411479%_)
                     (let* ((_%self411485%_ _%self411464%_)
                            (_%test411488%_ _%test411454%_)
                            (_%edge411491%_ 'true)
                            (_%facts411494%_ _%facts411455%_)
                            (_%self411498%_ _%self411485%_))
                       (gxc#__computed-bound-facts
                        _%self411498%_
                        _%test411488%_
                        _%edge411491%_
                        _%facts411494%_))
                     '#f)))
            (if _%$e411507%_ _%$e411507%_ _%facts411455%_))))))
  (define gxc#arithmetic-true-facts
    (lambda (_%self411430%_ _%test411431%_ _%facts411432%_)
      (let ((_%self411441%_ _%self411430%_))
        (gxc#__arithmetic-true-facts
         _%self411441%_
         _%test411431%_
         _%facts411432%_))))
  (define gxc#__arithmetic-false-context
    (lambda (_%self411293%_ _%test411294%_)
      (let* ((_%self411303%_ _%self411293%_)
             (_%facts411424%_
              (let* ((_%$%g411314411326%_
                      (let () (##fast-call gxc#proof-call__0 _%test411294%_)))
                     (_%$%else411316411360%_
                      (lambda ()
                        (let* ((_%self411334%_ _%self411303%_)
                               (_%test411337%_ _%test411294%_)
                               (_%edge411340%_ 'false)
                               (_%facts411343%_
                                (##unchecked-structure-ref
                                 _%self411303%_
                                 '4
                                 '#f
                                 '#f))
                               (_%self411347%_ _%self411334%_))
                          (gxc#__computed-bound-facts
                           _%self411347%_
                           _%test411337%_
                           _%edge411340%_
                           _%facts411343%_))))
                     (_%$%K411318411400%_
                      (lambda (_%y411363%_ _%x411364%_ _%op411365%_)
                        (if (let* ((_%h411374%_
                                    (##unchecked-structure-ref
                                     (##unchecked-structure-ref
                                      _%self411303%_
                                      '1
                                      '#f
                                      '#f)
                                     '1
                                     '#f
                                     '#f))
                                   (_%key411377%_ _%op411365%_)
                                   (_%key411398%_
                                    (let ((_%owner411390%_ _%h411374%_)
                                          (_%candidate411392%_ _%key411377%_))
                                      _%candidate411392%_)))
                              (##fast-call
                               __hash-get
                               _%h411374%_
                               _%key411398%_))
                            (gxc#observe-arithmetic-operands
                             (cons _%x411364%_ (cons _%y411363%_ '()))
                             (##unchecked-structure-ref
                              (##unchecked-structure-ref
                               _%self411303%_
                               '1
                               '#f
                               '#f)
                              '3
                              '#f
                              '#f)
                             _%test411294%_
                             (let ((__tmp414813
                                    (cons 'false
                                          (cons _%op411365%_
                                                (cons _%x411364%_
                                                      (cons _%y411363%_
                                                            '())))))
                                   (__tmp414812
                                    (##unchecked-structure-ref
                                     _%self411303%_
                                     '4
                                     '#f
                                     '#f)))
                               (##fast-call
                                gxc#observe
                                __tmp414813
                                _%test411294%_
                                __tmp414812)))
                            '#f))))
                (if (pair? _%$%g411314411326%_)
                    (let ((_%$%hd411319411403%_ (##car _%$%g411314411326%_))
                          (_%$%tl411320411405%_ (##cdr _%$%g411314411326%_)))
                      (let ((_%op411408%_ _%$%hd411319411403%_))
                        (if (pair? _%$%tl411320411405%_)
                            (let ((_%$%hd411321411410%_
                                   (##car _%$%tl411320411405%_))
                                  (_%$%tl411322411412%_
                                   (##cdr _%$%tl411320411405%_)))
                              (let ((_%x411415%_ _%$%hd411321411410%_))
                                (if (pair? _%$%tl411322411412%_)
                                    (let ((_%$%hd411323411417%_
                                           (##car _%$%tl411322411412%_))
                                          (_%$%tl411324411419%_
                                           (##cdr _%$%tl411322411412%_)))
                                      (let ((_%y411422%_ _%$%hd411323411417%_))
                                        (if (null? _%$%tl411324411419%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%K411318411400%_
                                               _%y411422%_
                                               _%x411415%_
                                               _%op411408%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else411316411360%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else411316411360%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%else411316411360%_)))))
                    (let () (declare (not safe)) (_%$%else411316411360%_))))))
        (if _%facts411424%_
            (let ((_%other411426%_
                   (let () (##fast-call __struct-copy _%self411303%_))))
              (##unchecked-structure-set!
               _%other411426%_
               _%facts411424%_
               '4
               '#f
               '#f)
              _%other411426%_)
            _%self411303%_))))
  (define gxc#arithmetic-false-context
    (lambda (_%self411271%_ _%test411272%_)
      (let ((_%self411281%_ _%self411271%_))
        (gxc#__arithmetic-false-context _%self411281%_ _%test411272%_))))
  (define gxc#__arithmetic-if%
    (lambda (_%self411125%_ _%stx411126%_)
      (let* ((_%self411135%_ _%self411125%_)
             (_%$%g411147411168%_
              (lambda (_%$%g411148411165%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g411148411165%_))))
             (_%$%g411146411268%_
              (lambda (_%$%g411148411171%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g411148411171%_))
                    (let ((_%$%e411152411173%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g411148411171%_))))
                      (let ((_%$%hd411153411176%_ (##car _%$%e411152411173%_))
                            (_%$%tl411154411178%_ (##cdr _%$%e411152411173%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl411154411178%_))
                            (let ((_%$%e411155411181%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl411154411178%_))))
                              (let ((_%$%hd411156411184%_
                                     (##car _%$%e411155411181%_))
                                    (_%$%tl411157411186%_
                                     (##cdr _%$%e411155411181%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl411157411186%_))
                                    (let ((_%$%e411158411189%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl411157411186%_))))
                                      (let ((_%$%hd411159411192%_
                                             (##car _%$%e411158411189%_))
                                            (_%$%tl411160411194%_
                                             (##cdr _%$%e411158411189%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl411160411194%_))
                                            (let ((_%$%e411161411197%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl411160411194%_))))
                                              (let ((_%$%hd411162411200%_
                                                     (##car _%$%e411161411197%_))
                                                    (_%$%tl411163411202%_
                                                     (##cdr _%$%e411161411197%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl411163411202%_))
                                                    (let ((_g414814_
                                                           (let ()
                                                             (##fast-call
                                                              gxc#expression-path-types
                                                              _%$%hd411156411184%_))))
                                                      (begin
                                                        #!void
                                                        (let ((_%yes-path411225%_
                                                               (##values-ref
                                                                _g414814_
                                                                0))
                                                              (_%no-path411226%_
                                                               (##values-ref
                                                                _g414814_
                                                                1)))
                                                          (let ((_%then411228%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call __struct-copy _%self411135%_))))
                    (##unchecked-structure-set!
                     _%then411228%_
                     (let* ((_%self411233%_ _%self411135%_)
                            (_%test411236%_ _%$%hd411156411184%_)
                            (_%facts411239%_
                             (##unchecked-structure-ref
                              _%self411135%_
                              '4
                              '#f
                              '#f))
                            (_%self411243%_ _%self411233%_))
                       (gxc#__arithmetic-true-facts
                        _%self411243%_
                        _%test411236%_
                        _%facts411239%_))
                     '4
                     '#f
                     '#f)
                    (let ((__tmp414815
                           (cons '%#if
                                 (cons (let ()
                                         (##fast-call
                                          gxc#compile-e__1
                                          _%self411135%_
                                          _%$%hd411156411184%_))
                                       (cons (let ((__tmp414816
                                                    (lambda ()
                                                      (let ()
                                                        (##fast-call
                                                         gxc#compile-e__1
                                                         _%then411228%_
                                                         _%$%hd411159411192%_)))))
                                               (##fast-call
                                                call-with-parameters__1
                                                __tmp414816
                                                gxc#current-compile-path-type
                                                _%yes-path411225%_))
                                             (cons (let ((__tmp414817
                                                          (lambda ()
                                                            (let ((__tmp414818
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let* ((_%self411253%_ _%self411135%_)
                                  (_%test411256%_ _%$%hd411156411184%_)
                                  (_%self411260%_ _%self411253%_))
                             (gxc#__arithmetic-false-context
                              _%self411260%_
                              _%test411256%_))))
                      (##fast-call
                       gxc#compile-e__1
                       __tmp414818
                       _%$%hd411162411200%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      call-with-parameters__1
                                                      __tmp414817
                                                      gxc#current-compile-path-type
                                                      _%no-path411226%_))
                                                   '()))))))
                      (##fast-call
                       gxc#xform-wrap-source
                       __tmp414815
                       _%stx411126%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g411147411168%_
                                                       _%$%g411148411171%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g411147411168%_
                                               _%$%g411148411171%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g411147411168%_
                                       _%$%g411148411171%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g411147411168%_ _%$%g411148411171%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g411147411168%_ _%$%g411148411171%_))))))
        (declare (not safe))
        (_%$%g411146411268%_ _%stx411126%_))))
  (define gxc#arithmetic-if%
    (lambda (_%self411103%_ _%stx411104%_)
      (let ((_%self411113%_ _%self411103%_))
        (gxc#__arithmetic-if% _%self411113%_ _%stx411104%_))))
  (define gxc#__proved-binary-result?
    (lambda (_%self411070%_
             _%entry411071%_
             _%x411072%_
             _%y411073%_
             _%stx411074%_
             _%facts411075%_)
      (let* ((_%self411084%_ _%self411070%_)
             (_%bounds411096%_
              (let ()
                (declare (not safe))
                (gxc#current-compile-fixnum-bounds)))
             (_%facts411098%_
              (let ((__tmp414821
                     (cons 'target-fixnum-range
                           (cons (car _%bounds411096%_)
                                 (cons (cdr _%bounds411096%_) '()))))
                    (__tmp414819
                     (let ((__tmp414820
                            (cons 'binary-operands
                                  (cons _%x411072%_ (cons _%y411073%_ '())))))
                       (##fast-call
                        gxc#observe
                        __tmp414820
                        _%stx411074%_
                        _%facts411075%_))))
                (##fast-call
                 gxc#observe
                 __tmp414821
                 _%stx411074%_
                 __tmp414819))))
        (for-each
         (lambda (_%term411101%_)
           (set! _%facts411098%_
                 (let ((__tmp414822
                        (cons (##direct-structure-ref
                               _%entry411071%_
                               '4
                               gxc#arithmetic-entry::t
                               '#f)
                              (cons _%term411101%_ '()))))
                   (##fast-call
                    gxc#observe
                    __tmp414822
                    _%stx411074%_
                    _%facts411098%_)))
           (if (exact-integer? _%term411101%_)
               (set! _%facts411098%_
                     (let ((__tmp414823
                            (cons 'at-most
                                  (cons _%term411101%_
                                        (cons _%term411101%_ '())))))
                       (##fast-call
                        gxc#observe
                        __tmp414823
                        _%stx411074%_
                        _%facts411098%_)))
               '#!void))
         (cons _%x411072%_ (cons _%y411073%_ '())))
        (eq? (##direct-structure-ref
              (let ((__tmp414825
                     (##unchecked-structure-ref _%self411084%_ '2 '#f '#f))
                    (__tmp414824
                     (cons (##direct-structure-ref
                            _%entry411071%_
                            '8
                            gxc#arithmetic-entry::t
                            '#f)
                           (cons _%x411072%_ (cons _%y411073%_ '())))))
                (##fast-call
                 gxc#inference-query__0
                 __tmp414825
                 _%facts411098%_
                 __tmp414824))
              '1
              gxc#inference-answer::t
              '#f)
             'proven))))
  (define gxc#proved-binary-result?
    (lambda (_%self411044%_
             _%entry411045%_
             _%x411046%_
             _%y411047%_
             _%stx411048%_
             _%facts411049%_)
      (let ((_%self411058%_ _%self411044%_))
        (gxc#__proved-binary-result?
         _%self411058%_
         _%entry411045%_
         _%x411046%_
         _%y411047%_
         _%stx411048%_
         _%facts411049%_))))
  (define gxc#__arithmetic-accepts?
    (lambda (_%entry411019%_ _%count411020%_)
      (let ((_%entry411029%_ _%entry411019%_))
        (if (fx>= _%count411020%_
                  (##unchecked-structure-ref _%entry411029%_ '2 '#f '#f))
            (let ((_%$e411041%_
                   (not (##unchecked-structure-ref
                         _%entry411029%_
                         '3
                         '#f
                         '#f))))
              (if _%$e411041%_
                  _%$e411041%_
                  (fx<= _%count411020%_
                        (##unchecked-structure-ref
                         _%entry411029%_
                         '3
                         '#f
                         '#f))))
            '#f))))
  (define gxc#arithmetic-accepts?
    (lambda (_%entry410997%_ _%count410998%_)
      (let ((_%entry411007%_ _%entry410997%_))
        (gxc#__arithmetic-accepts? _%entry411007%_ _%count410998%_))))
  (define gxc#arithmetic-proof-lowerer
    (lambda (_%pass410784%_)
      (if _%pass410784%_
          (let ((_%calls410786%_
                 (##unchecked-structure-ref
                  (##direct-structure-ref
                   _%pass410784%_
                   '1
                   gxc#::arithmetic::t
                   '#f)
                  '1
                  '#f
                  '#f))
                (_%classes410789%_
                 (##structure-ref
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-optimizer-info))
                  '5
                  gxc#optimizer-info::t
                  '#f)))
            (lambda (_%name410791%_
                     _%expr410792%_
                     _%args410793%_
                     _%facts410794%_)
              (let ((_%$%entries410795410829%_
                     (let* ((_%h410803%_ _%calls410786%_)
                            (_%key410806%_ _%name410791%_)
                            (_%key410827%_
                             (let ((_%owner410819%_ _%h410803%_)
                                   (_%candidate410821%_ _%key410806%_))
                               _%candidate410821%_)))
                       (##fast-call __hash-get _%h410803%_ _%key410827%_))))
                (if _%$%entries410795410829%_
                    (let* ((_%entries410832%_ _%$%entries410795410829%_)
                           (_%$%_410834410836%_
                            (##fx= (length _%args410793%_) '2)))
                      (if _%$%_410834410836%_
                          (let* ((_%_410838%_ _%$%_410834410836%_)
                                 (_%$%entry410839410879%_
                                  (let ((__tmp414826
                                         (lambda (_%entry410841%_)
                                           (let ((_%entry410852%_
                                                  _%entry410841%_))
                                             (if (##unchecked-structure-ref
                                                  _%entry410852%_
                                                  '8
                                                  '#f
                                                  '#f)
                                                 (if (##unchecked-structure-ref
                                                      _%entry410852%_
                                                      '6
                                                      '#f
                                                      '#f)
                                                     '#f
                                                     (let* ((_%entry410864%_
                                                             _%entry410852%_)
                                                            (_%count410867%_
                                                             '2)
                                                            (_%entry410871%_
                                                             _%entry410864%_))
                                                       (gxc#__arithmetic-accepts?
                                                        _%entry410871%_
                                                        _%count410867%_)))
                                                 '#f)))))
                                    (##fast-call
                                     find
                                     __tmp414826
                                     _%entries410832%_))))
                            (if _%$%entry410839410879%_
                                (let* ((_%entry410881%_
                                        _%$%entry410839410879%_)
                                       (_%$%call410882410884%_
                                        (let ()
                                          (##fast-call
                                           gxc#proof-call__%
                                           _%expr410792%_
                                           _%facts410794%_))))
                                  (if _%$%call410882410884%_
                                      (let* ((_%call410886%_
                                              _%$%call410882410884%_)
                                             (_%$%domain410887410889%_
                                              (##direct-structure-ref
                                               _%entry410881%_
                                               '4
                                               gxc#arithmetic-entry::t
                                               '#f)))
                                        (if _%$%domain410887410889%_
                                            (let* ((_%domain410896%_
                                                    _%$%domain410887410889%_)
                                                   (_%$%_410898410917%_
                                                    (let ((__tmp414827
                                                           (lambda (_%arg410900%_)
                                                             (eq? _%domain410896%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let* ((_%self410902%_ _%pass410784%_)
                                 (_%expr410905%_ _%arg410900%_)
                                 (_%self410909%_ _%self410902%_))
                            (gxc#__arithmetic-domain
                             _%self410909%_
                             _%expr410905%_))))))
              (##fast-call andmap__0 __tmp414827 _%args410793%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (if _%$%_410898410917%_
                                                  (let* ((_%_410919%_
                                                          _%$%_410898410917%_)
                                                         (_%$%_410920410954%_
                                                          (let* ((_%self410922%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%pass410784%_)
                         (_%entry410925%_ _%entry410881%_)
                         (_%x410928%_ (cadr _%call410886%_))
                         (_%y410931%_ (caddr _%call410886%_))
                         (_%stx410934%_ _%expr410792%_)
                         (_%facts410937%_ _%facts410794%_)
                         (_%self410941%_ _%self410922%_))
                    (gxc#__proved-binary-result?
                     _%self410941%_
                     _%entry410925%_
                     _%x410928%_
                     _%y410931%_
                     _%stx410934%_
                     _%facts410937%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if _%$%_410920410954%_
                                                        (let ((_%_410956%_
                                                               _%$%_410920410954%_))
                                                          (let ((_%raw410959%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ((__tmp414828
                                (cons '%#call
                                      (cons (cons '%#ref
                                                  (cons (##direct-structure-ref
                                                         _%entry410881%_
                                                         '5
                                                         gxc#arithmetic-entry::t
                                                         '#f)
                                                        '()))
                                            _%args410793%_))))
                           (##fast-call
                            gxc#xform-wrap-source
                            __tmp414828
                            _%expr410792%_)))
                        (_%result410960%_
                         (##direct-structure-ref
                          _%entry410881%_
                          '7
                          gxc#arithmetic-entry::t
                          '#f)))
                    (cons _%raw410959%_
                          (if (eq? _%result410960%_
                                   (gxc#arithmetic-class
                                    (let ()
                                      (##fast-call
                                       gxc#apply-basic-expression-type
                                       _%expr410792%_))))
                              '#f
                              (let* ((_%h410971%_ _%classes410789%_)
                                     (_%key410974%_ _%result410960%_)
                                     (_%key410995%_
                                      (let ((_%owner410987%_ _%h410971%_)
                                            (_%candidate410989%_
                                             _%key410974%_))
                                        _%candidate410989%_)))
                                (##fast-call
                                 __hash-get
                                 _%h410971%_
                                 _%key410995%_))))))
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
    (lambda (_%self410688%_
             _%stx410689%_
             _%entry410690%_
             _%operands410691%_
             _%asserted410692%_)
      (let* ((_%self410701%_ _%self410688%_) (_%entry410706%_ _%entry410690%_))
        (let _%loop410716%_ ((_%left410718%_
                              (let ((_%$e410781%_
                                     (let ((__tmp414834
                                            (car _%operands410691%_)))
                                       (##fast-call
                                        gxc#proof-operand
                                        __tmp414834))))
                                (if _%$e410781%_ _%$e410781%_ (##gensym))))
                             (_%rest410719%_ (cdr _%operands410691%_))
                             (_%steps410720%_ '()))
          (let* ((_%right410725%_
                  (let ((_%$e410722%_
                         (let ((__tmp414829 (car _%rest410719%_)))
                           (##fast-call gxc#proof-operand __tmp414829))))
                    (if _%$e410722%_ _%$e410722%_ (##gensym))))
                 (_%last?410727%_ (null? (cdr _%rest410719%_)))
                 (_%direct?410768%_
                  (let ((_%$e410729%_
                         (if _%last?410727%_
                             (if (##unchecked-structure-ref
                                  _%entry410706%_
                                  '6
                                  '#f
                                  '#f)
                                 (eq? _%asserted410692%_
                                      (##unchecked-structure-ref
                                       _%entry410706%_
                                       '7
                                       '#f
                                       '#f))
                                 '#f)
                             '#f)))
                    (if _%$e410729%_
                        _%$e410729%_
                        (let* ((_%self410732%_ _%self410701%_)
                               (_%entry410735%_ _%entry410706%_)
                               (_%x410738%_ _%left410718%_)
                               (_%y410741%_ _%right410725%_)
                               (_%stx410744%_ _%stx410689%_)
                               (_%facts410747%_
                                (##unchecked-structure-ref
                                 _%self410701%_
                                 '4
                                 '#f
                                 '#f))
                               (_%self410751%_ _%self410732%_))
                          (gxc#__proved-binary-result?
                           _%self410751%_
                           _%entry410735%_
                           _%x410738%_
                           _%y410741%_
                           _%stx410744%_
                           _%facts410747%_)))))
                 (_%op410770%_
                  (if _%direct?410768%_
                      (##unchecked-structure-ref _%entry410706%_ '5 '#f '#f)
                      (##unchecked-structure-ref _%entry410706%_ '6 '#f '#f))))
            (if _%op410770%_
                (if _%last?410727%_
                    (reverse (cons _%op410770%_ _%steps410720%_))
                    (let ((_%literal410773%_
                           (let ((__tmp414830
                                  (##unchecked-structure-ref
                                   _%entry410706%_
                                   '1
                                   '#f
                                   '#f)))
                             (##fast-call
                              gxc#inference-integer-result
                              __tmp414830
                              _%left410718%_
                              _%right410725%_))))
                      (if (or (not _%literal410773%_)
                              (let ()
                                (##fast-call
                                 gxc#compile-target-fixnum?
                                 _%literal410773%_)))
                          (let ((__tmp414833
                                 (let ((_%$e410778%_ _%literal410773%_))
                                   (if _%$e410778%_ _%$e410778%_ (##gensym))))
                                (__tmp414832 (cdr _%rest410719%_))
                                (__tmp414831
                                 (cons _%op410770%_ _%steps410720%_)))
                            (declare (not safe))
                            (_%loop410716%_
                             __tmp414833
                             __tmp414832
                             __tmp414831))
                          '#f)))
                '#f))))))
  (define gxc#arithmetic-fold-steps
    (lambda (_%self410660%_
             _%stx410661%_
             _%entry410662%_
             _%operands410663%_
             _%asserted410664%_)
      (let* ((_%self410673%_ _%self410660%_) (_%entry410678%_ _%entry410662%_))
        (gxc#__arithmetic-fold-steps
         _%self410673%_
         _%stx410661%_
         _%entry410678%_
         _%operands410663%_
         _%asserted410664%_))))
  (define gxc#__emit-arithmetic-fold
    (lambda (_%id410601%_ _%operands410602%_ _%steps410603%_ _%entry410604%_)
      (let ((_%entry410613%_ _%entry410604%_))
        (letrec ((_%fold410625%_
                  (lambda (_%left410646%_ _%rest410647%_ _%steps410648%_)
                    (let ((_%call410650%_
                           (cons '%#call
                                 (cons (cons '%#ref
                                             (cons (car _%steps410648%_) '()))
                                       (cons _%left410646%_
                                             (cons (car _%rest410647%_)
                                                   '()))))))
                      (if (null? (cdr _%steps410648%_))
                          _%call410650%_
                          (if (eq? (car _%steps410648%_)
                                   (##unchecked-structure-ref
                                    _%entry410613%_
                                    '5
                                    '#f
                                    '#f))
                              (let ((__tmp414836 (cdr _%rest410647%_))
                                    (__tmp414835 (cdr _%steps410648%_)))
                                (declare (not safe))
                                (_%fold410625%_
                                 _%call410650%_
                                 __tmp414836
                                 __tmp414835))
                              (let* ((_%value410655%_
                                      (let ()
                                        (##fast-call
                                         gxc#generate-runtime-temporary__0)))
                                     (_%ref410657%_
                                      (cons '%#ref
                                            (cons _%value410655%_ '()))))
                                (cons '%#let-values
                                      (cons (cons (cons (cons _%value410655%_
                                                              '())
                                                        (cons _%call410650%_
                                                              '()))
                                                  '())
                                            (cons (cons '%#if
                                                        (cons _%ref410657%_
                                                              (cons (let ((__tmp414838
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   (cdr _%rest410647%_))
                                  (__tmp414837 (cdr _%steps410648%_)))
                              (declare (not safe))
                              (_%fold410625%_
                               _%ref410657%_
                               __tmp414838
                               __tmp414837))
                            (cons (cons '%#quote (cons '#f '())) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '()))))))))))
          (if (and (null? (cdr _%steps410603%_))
                   (eq? (car _%steps410603%_)
                        (##unchecked-structure-ref
                         _%entry410613%_
                         '5
                         '#f
                         '#f)))
              (cons '%#call
                    (cons (cons '%#ref
                                (cons (##unchecked-structure-ref
                                       _%entry410613%_
                                       '5
                                       '#f
                                       '#f)
                                      '()))
                          _%operands410602%_))
              (let* ((_%ids410629%_
                      (map (lambda (_%_410627%_)
                             (let ()
                               (##fast-call
                                gxc#generate-runtime-temporary__0)))
                           _%operands410602%_))
                     (_%refs410633%_
                      (map (lambda (_%id410631%_)
                             (cons '%#ref (cons _%id410631%_ '())))
                           _%ids410629%_))
                     (_%fast410635%_
                      (let ((__tmp414840 (car _%refs410633%_))
                            (__tmp414839 (cdr _%refs410633%_)))
                        (declare (not safe))
                        (_%fold410625%_
                         __tmp414840
                         __tmp414839
                         _%steps410603%_))))
                (cons '%#let-values
                      (cons (map (lambda (_%id410638%_ _%expr410639%_)
                                   (cons (cons _%id410638%_ '())
                                         (cons _%expr410639%_ '())))
                                 _%ids410629%_
                                 _%operands410602%_)
                            (cons (if (memq (##unchecked-structure-ref
                                             _%entry410613%_
                                             '6
                                             '#f
                                             '#f)
                                            _%steps410603%_)
                                      (let* ((_%value410641%_
                                              (let ()
                                                (##fast-call
                                                 gxc#generate-runtime-temporary__0)))
                                             (_%ref410643%_
                                              (cons '%#ref
                                                    (cons _%value410641%_
                                                          '()))))
                                        (cons '%#let-values
                                              (cons (cons (cons (cons _%value410641%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '())
                        (cons _%fast410635%_ '()))
                  '())
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons '%#if
                                                                (cons _%ref410643%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%ref410643%_
                                    (cons (cons '%#call
                                                (cons (cons '%#ref
                                                            (cons _%id410601%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              _%refs410633%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '()))))
                  '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      _%fast410635%_)
                                  '())))))))))
  (define gxc#emit-arithmetic-fold
    (lambda (_%id410577%_ _%operands410578%_ _%steps410579%_ _%entry410580%_)
      (let ((_%entry410589%_ _%entry410580%_))
        (gxc#__emit-arithmetic-fold
         _%id410577%_
         _%operands410578%_
         _%steps410579%_
         _%entry410589%_))))
  (define gxc#select-arithmetic
    (lambda (_%self410455%_
             _%stx410456%_
             _%id410457%_
             _%args410458%_
             _%entries410459%_
             _%asserted410460%_
             _%domain-of410461%_
             _%use410462%_)
      (let ((_%$%count410463410465%_ (length _%args410458%_)))
        (if _%$%count410463410465%_
            (let* ((_%count410467%_ _%$%count410463410465%_)
                   (_%$%_410468410470%_ (pair? _%args410458%_)))
              (if _%$%_410468410470%_
                  (let* ((_%_410472%_ _%$%_410468410470%_)
                         (_%$%domain410473410475%_
                          (_%domain-of410461%_ (car _%args410458%_))))
                    (if _%$%domain410473410475%_
                        (let* ((_%domain410477%_ _%$%domain410473410475%_)
                               (_%$%entry410478410523%_
                                (let ((__tmp414841
                                       (lambda (_%entry410480%_)
                                         (let ((_%entry410496%_
                                                _%entry410480%_))
                                           (if (eq? _%domain410477%_
                                                    (##unchecked-structure-ref
                                                     _%entry410496%_
                                                     '4
                                                     '#f
                                                     '#f))
                                               (let* ((_%entry410508%_
                                                       _%entry410496%_)
                                                      (_%count410511%_
                                                       _%count410467%_)
                                                      (_%entry410515%_
                                                       _%entry410508%_))
                                                 (gxc#__arithmetic-accepts?
                                                  _%entry410515%_
                                                  _%count410511%_))
                                               '#f)))))
                                  (##fast-call
                                   find
                                   __tmp414841
                                   _%entries410459%_))))
                          (if _%$%entry410478410523%_
                              (let* ((_%entry410525%_ _%$%entry410478410523%_)
                                     (_%$%_410526410530%_
                                      (let ((__tmp414843
                                             (lambda (_%arg410528%_)
                                               (eq? _%domain410477%_
                                                    (_%domain-of410461%_
                                                     _%arg410528%_))))
                                            (__tmp414842 (cdr _%args410458%_)))
                                        (##fast-call
                                         andmap__0
                                         __tmp414843
                                         __tmp414842))))
                                (if _%$%_410526410530%_
                                    (let* ((_%_410532%_ _%$%_410526410530%_)
                                           (_%entry410535%_ _%entry410525%_))
                                      (if (##unchecked-structure-ref
                                           _%entry410535%_
                                           '8
                                           '#f
                                           '#f)
                                          (let ((_%$%steps410542410573%_
                                                 (let* ((_%self410544%_
                                                         _%self410455%_)
                                                        (_%stx410547%_
                                                         _%stx410456%_)
                                                        (_%entry410550%_
                                                         _%entry410535%_)
                                                        (_%operands410553%_
                                                         _%args410458%_)
                                                        (_%asserted410556%_
                                                         (if (eq? (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##fast-call gxc#proof-operator _%id410457%_))
                          (##unchecked-structure-ref
                           _%entry410535%_
                           '1
                           '#f
                           '#f))
                     _%asserted410460%_
                     '#f))
                (_%self410560%_ _%self410544%_)
                (_%entry410569%_ _%entry410550%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (gxc#__arithmetic-fold-steps
                                                    _%self410560%_
                                                    _%stx410547%_
                                                    _%entry410569%_
                                                    _%operands410553%_
                                                    _%asserted410556%_))))
                                            (if _%$%steps410542410573%_
                                                (let ((_%steps410575%_
                                                       _%$%steps410542410573%_))
                                                  (_%use410462%_
                                                   _%entry410535%_
                                                   _%steps410575%_))
                                                '#f))
                                          (_%use410462%_ _%entry410535%_ '#f)))
                                    '#f))
                              '#f))
                        '#f))
                  '#f))
            '#f))))
  (define gxc#__arithmetic-result-domain
    (lambda (_%entry410433%_ _%steps410434%_)
      (let ((_%entry410443%_ _%entry410433%_))
        (if (and _%steps410434%_
                 (memq (##unchecked-structure-ref _%entry410443%_ '6 '#f '#f)
                       _%steps410434%_))
            'guarded
            (##unchecked-structure-ref _%entry410443%_ '7 '#f '#f)))))
  (define gxc#arithmetic-result-domain
    (lambda (_%entry410411%_ _%steps410412%_)
      (let ((_%entry410421%_ _%entry410411%_))
        (gxc#__arithmetic-result-domain _%entry410421%_ _%steps410412%_))))
  (define gxc#arithmetic-result-refiner
    (lambda (_%pass410280%_)
      (if _%pass410280%_
          (let ((_%calls410282%_
                 (##unchecked-structure-ref
                  (##direct-structure-ref
                   _%pass410280%_
                   '1
                   gxc#::arithmetic::t
                   '#f)
                  '1
                  '#f
                  '#f))
                (_%classes410285%_
                 (##structure-ref
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-optimizer-info))
                  '5
                  gxc#optimizer-info::t
                  '#f)))
            (lambda (_%stx410287%_
                     _%id410288%_
                     _%args410289%_
                     _%declared410290%_)
              (let ((_%$%entries410291410325%_
                     (let* ((_%h410299%_ _%calls410282%_)
                            (_%key410302%_
                             (let ()
                               (##fast-call
                                gxc#identifier-symbol
                                _%id410288%_)))
                            (_%key410323%_
                             (let ((_%owner410315%_ _%h410299%_)
                                   (_%candidate410317%_ _%key410302%_))
                               _%candidate410317%_)))
                       (##fast-call __hash-get _%h410299%_ _%key410323%_))))
                (if _%$%entries410291410325%_
                    (let* ((_%entries410328%_ _%$%entries410291410325%_)
                           (_%$%domain410330410332%_
                            (gxc#arithmetic-class _%declared410290%_)))
                      (if _%$%domain410330410332%_
                          (let* ((_%domain410334%_ _%$%domain410330410332%_)
                                 (_%$%_410335410337%_
                                  (not (eq? _%domain410334%_
                                            (##direct-structure-ref
                                             (car _%entries410328%_)
                                             '7
                                             gxc#arithmetic-entry::t
                                             '#f)))))
                            (if _%$%_410335410337%_
                                (let* ((_%_410339%_ _%$%_410335410337%_)
                                       (_%$%_410340410342%_
                                        (let ()
                                          (##fast-call
                                           gxc#proof-operator
                                           _%id410288%_))))
                                  (if _%$%_410340410342%_
                                      (let* ((_%_410344%_ _%$%_410340410342%_)
                                             (_%$%result410345410372%_
                                              (gxc#select-arithmetic
                                               _%pass410280%_
                                               _%stx410287%_
                                               _%id410288%_
                                               _%args410289%_
                                               _%entries410328%_
                                               '#f
                                               (lambda (_%$%g410346410348%_)
                                                 (let* ((_%self410351%_
                                                         _%pass410280%_)
                                                        (_%expr410354%_
                                                         _%$%g410346410348%_)
                                                        (_%self410358%_
                                                         _%self410351%_))
                                                   (gxc#__arithmetic-domain
                                                    _%self410358%_
                                                    _%expr410354%_)))
                                               gxc#arithmetic-result-domain)))
                                        (if _%$%result410345410372%_
                                            (let ((_%result410374%_
                                                   _%$%result410345410372%_))
                                              (if (eq? _%result410374%_
                                                       'guarded)
                                                  '#f
                                                  (let* ((_%h410385%_
                                                          _%classes410285%_)
                                                         (_%key410388%_
                                                          _%result410374%_)
                                                         (_%key410409%_
                                                          (let ((_%owner410401%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%h410385%_)
                        (_%candidate410403%_ _%key410388%_))
                    _%candidate410403%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     __hash-get
                                                     _%h410385%_
                                                     _%key410409%_))))
                                            '#f))
                                      '#f))
                                '#f))
                          '#f))
                    '#f))))
          '#f)))
  (define gxc#lower-arithmetic
    (lambda (_%self410198%_
             _%stx410199%_
             _%id410200%_
             _%args410201%_
             _%entries410202%_
             _%asserted410203%_)
      (let* ((_%args410209%_
              (map (lambda (_%$%g410204410206%_)
                     (let ()
                       (##fast-call
                        gxc#compile-e__1
                        _%self410198%_
                        _%$%g410204410206%_)))
                   _%args410201%_))
             (__tmp414844
              (let ((_%$e410277%_
                     (gxc#select-arithmetic
                      _%self410198%_
                      _%stx410199%_
                      _%id410200%_
                      _%args410209%_
                      _%entries410202%_
                      _%asserted410203%_
                      (lambda (_%$%g410210410212%_)
                        (let* ((_%self410215%_ _%self410198%_)
                               (_%expr410218%_ _%$%g410210410212%_)
                               (_%self410222%_ _%self410215%_))
                          (gxc#__arithmetic-domain
                           _%self410222%_
                           _%expr410218%_)))
                      (lambda (_%entry410232%_ _%steps410233%_)
                        (let ((_%entry410242%_ _%entry410232%_))
                          (if _%steps410233%_
                              (let* ((_%id410254%_ _%id410200%_)
                                     (_%operands410257%_ _%args410209%_)
                                     (_%steps410260%_ _%steps410233%_)
                                     (_%entry410263%_ _%entry410242%_)
                                     (_%entry410267%_ _%entry410263%_))
                                (gxc#__emit-arithmetic-fold
                                 _%id410254%_
                                 _%operands410257%_
                                 _%steps410260%_
                                 _%entry410267%_))
                              (cons '%#call
                                    (cons (cons '%#ref
                                                (cons (##unchecked-structure-ref
                                                       _%entry410242%_
                                                       '5
                                                       '#f
                                                       '#f)
                                                      '()))
                                          _%args410209%_))))))))
                (if _%$e410277%_
                    _%$e410277%_
                    (cons '%#call
                          (cons (cons '%#ref (cons _%id410200%_ '()))
                                _%args410209%_))))))
        (##fast-call gxc#xform-wrap-source __tmp414844 _%stx410199%_))))
  (define gxc#__arithmetic-source-domain
    (lambda (_%self410006%_ _%expr410007%_ _%asserted410008%_)
      (let* ((_%self410017%_ _%self410006%_)
             (_%domain410178%_
              (let* ((_%__stx414400414401%_ _%expr410007%_)
                     (_%$%g410030410050%_
                      (lambda ()
                        (let ()
                          (declare (not safe))
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid match target"
                           _%__stx414400414401%_)))))
                (let ((_%__kont414402414403%_
                       (lambda (_%$%g410032410094%_ _%$%g410033410095%_)
                         (let ((_%$%entries410112410146%_
                                (let* ((_%h410120%_
                                        (##unchecked-structure-ref
                                         (##unchecked-structure-ref
                                          _%self410017%_
                                          '1
                                          '#f
                                          '#f)
                                         '1
                                         '#f
                                         '#f))
                                       (_%key410123%_
                                        (let ()
                                          (##fast-call
                                           gxc#proof-operator
                                           _%$%g410033410095%_)))
                                       (_%key410144%_
                                        (let ((_%owner410136%_ _%h410120%_)
                                              (_%candidate410138%_
                                               _%key410123%_))
                                          _%candidate410138%_)))
                                  (##fast-call
                                   __hash-get
                                   _%h410120%_
                                   _%key410144%_))))
                           (if _%$%entries410112410146%_
                               (let ((_%entries410149%_
                                      _%$%entries410112410146%_))
                                 (gxc#select-arithmetic
                                  _%self410017%_
                                  _%expr410007%_
                                  _%$%g410033410095%_
                                  _%$%g410032410094%_
                                  _%entries410149%_
                                  _%asserted410008%_
                                  (lambda (_%$%g410151410153%_)
                                    (let* ((_%self410156%_ _%self410017%_)
                                           (_%expr410159%_ _%$%g410151410153%_)
                                           (_%asserted410162%_ '#f)
                                           (_%self410166%_ _%self410156%_))
                                      (gxc#__arithmetic-source-domain
                                       _%self410166%_
                                       _%expr410159%_
                                       _%asserted410162%_)))
                                  gxc#arithmetic-result-domain))
                               '#f))))
                      (_%__kont414404414405%_ (lambda () '#f)))
                  (if (let () (##fast-call gx#stx-pair? _%__stx414400414401%_))
                      (let ((_%$%e410034410062%_
                             (let ()
                               (##fast-call gx#stx-e _%__stx414400414401%_))))
                        (let ((_%$%tl410036410067%_
                               (##cdr _%$%e410034410062%_))
                              (_%$%hd410035410065%_
                               (##car _%$%e410034410062%_)))
                          (if (let ()
                                (##fast-call
                                 gx#identifier?
                                 _%$%hd410035410065%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-eq?
                                     '%#call
                                     _%$%hd410035410065%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl410036410067%_))
                                      (let ((_%$%e410037410070%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl410036410067%_))))
                                        (let ((_%$%tl410039410075%_
                                               (##cdr _%$%e410037410070%_))
                                              (_%$%hd410038410073%_
                                               (##car _%$%e410037410070%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%hd410038410073%_))
                                              (let ((_%$%e410040410078%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%hd410038410073%_))))
                                                (let ((_%$%tl410042410083%_
                                                       (##cdr _%$%e410040410078%_))
                                                      (_%$%hd410041410081%_
                                                       (##car _%$%e410040410078%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#identifier?
                                                         _%$%hd410041410081%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-eq?
                                                             '%#ref
                                                             _%$%hd410041410081%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%tl410042410083%_))
                      (let ((_%$%e410043410086%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl410042410083%_))))
                        (let ((_%$%tl410045410091%_
                               (##cdr _%$%e410043410086%_))
                              (_%$%hd410044410089%_
                               (##car _%$%e410043410086%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-null?
                                 _%$%tl410045410091%_))
                              (_%__kont414402414403%_
                               _%$%tl410039410075%_
                               _%$%hd410044410089%_)
                              (_%__kont414404414405%_))))
                      (_%__kont414404414405%_))
                  (_%__kont414404414405%_))
              (_%__kont414404414405%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont414404414405%_))))
                                      (_%__kont414404414405%_))
                                  (_%__kont414404414405%_))
                              (_%__kont414404414405%_))))
                      (_%__kont414404414405%_))))))
        (if (or (not _%domain410178%_) (eq? _%domain410178%_ 'guarded))
            (let* ((_%self410183%_ _%self410017%_)
                   (_%expr410186%_ _%expr410007%_)
                   (_%self410190%_ _%self410183%_))
              (gxc#__arithmetic-domain _%self410190%_ _%expr410186%_))
            _%domain410178%_))))
  (define gxc#arithmetic-source-domain
    (lambda (_%self409983%_ _%expr409984%_ _%asserted409985%_)
      (let ((_%self409994%_ _%self409983%_))
        (gxc#__arithmetic-source-domain
         _%self409994%_
         _%expr409984%_
         _%asserted409985%_))))
  (define gxc#__arithmetic-expression
    (lambda (_%self409792%_ _%stx409793%_ _%asserted409794%_)
      (let* ((_%self409803%_ _%self409792%_)
             (_%__stx414442414443%_ _%stx409793%_)
             (_%$%g409816409845%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx414442414443%_)))))
        (let ((_%__kont414444414445%_
               (lambda (_%$%g409818409911%_ _%$%g409819409912%_)
                 (let ((_%$%entries409933409967%_
                        (let* ((_%h409941%_
                                (##unchecked-structure-ref
                                 (##unchecked-structure-ref
                                  _%self409803%_
                                  '1
                                  '#f
                                  '#f)
                                 '1
                                 '#f
                                 '#f))
                               (_%key409944%_
                                (let ()
                                  (##fast-call
                                   gxc#proof-operator
                                   _%$%g409819409912%_)))
                               (_%key409965%_
                                (let ((_%owner409957%_ _%h409941%_)
                                      (_%candidate409959%_ _%key409944%_))
                                  _%candidate409959%_)))
                          (##fast-call __hash-get _%h409941%_ _%key409965%_))))
                   (if _%$%entries409933409967%_
                       (let ((_%entries409970%_ _%$%entries409933409967%_))
                         (gxc#lower-arithmetic
                          _%self409803%_
                          _%stx409793%_
                          _%$%g409819409912%_
                          (let ((__tmp414845
                                 (lambda (_%$%g409972409975%_
                                          _%$%g409973409977%_)
                                   (cons _%$%g409972409975%_
                                         _%$%g409973409977%_))))
                            (##fast-call
                             foldr__0
                             __tmp414845
                             '()
                             _%$%g409818409911%_))
                          _%entries409970%_
                          _%asserted409794%_))
                       '#f))))
              (_%__kont414448414449%_ (lambda () '#f)))
          (let ((_%__match414491414492%_
                 (lambda (_%$%e409820409857%_
                          _%$%hd409821409860%_
                          _%$%tl409822409862%_
                          _%$%e409823409865%_
                          _%$%hd409824409868%_
                          _%$%tl409825409870%_
                          _%$%e409826409873%_
                          _%$%hd409827409876%_
                          _%$%tl409828409878%_
                          _%$%e409829409881%_
                          _%$%hd409830409884%_
                          _%$%tl409831409886%_
                          _%__splice414446414447%_
                          _%$%target409832409889%_
                          _%$%tl409834409891%_)
                   (letrec ((_%$%loop409835409894%_
                             (lambda (_%$%hd409833409897%_
                                      _%$%arg409839409899%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd409833409897%_))
                                   (let ((_%$%e409836409901%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd409833409897%_))))
                                     (let ((_%$%lp-tl409838409906%_
                                            (##cdr _%$%e409836409901%_))
                                           (_%$%lp-hd409837409904%_
                                            (##car _%$%e409836409901%_)))
                                       (let ((__tmp414846
                                              (cons _%$%lp-hd409837409904%_
                                                    _%$%arg409839409899%_)))
                                         (declare (not safe))
                                         (_%$%loop409835409894%_
                                          _%$%lp-tl409838409906%_
                                          __tmp414846))))
                                   (let ((_%$%arg409840409909%_
                                          (reverse _%$%arg409839409899%_)))
                                     (_%__kont414444414445%_
                                      _%$%arg409840409909%_
                                      _%$%hd409830409884%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop409835409894%_
                        _%$%target409832409889%_
                        '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx414442414443%_))
                (let ((_%$%e409820409857%_
                       (let () (##fast-call gx#stx-e _%__stx414442414443%_))))
                  (let ((_%$%tl409822409862%_ (##cdr _%$%e409820409857%_))
                        (_%$%hd409821409860%_ (##car _%$%e409820409857%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd409821409860%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#call
                               _%$%hd409821409860%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl409822409862%_))
                                (let ((_%$%e409823409865%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl409822409862%_))))
                                  (let ((_%$%tl409825409870%_
                                         (##cdr _%$%e409823409865%_))
                                        (_%$%hd409824409868%_
                                         (##car _%$%e409823409865%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd409824409868%_))
                                        (let ((_%$%e409826409873%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd409824409868%_))))
                                          (let ((_%$%tl409828409878%_
                                                 (##cdr _%$%e409826409873%_))
                                                (_%$%hd409827409876%_
                                                 (##car _%$%e409826409873%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#identifier?
                                                   _%$%hd409827409876%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-eq?
                                                       '%#ref
                                                       _%$%hd409827409876%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl409828409878%_))
                                                        (let ((_%$%e409829409881%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl409828409878%_))))
                  (let ((_%$%tl409831409886%_ (##cdr _%$%e409829409881%_))
                        (_%$%hd409830409884%_ (##car _%$%e409829409881%_)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl409831409886%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-pair/null?
                               _%$%tl409825409870%_))
                            (let ((_%__splice414446414447%_
                                   (let ()
                                     (##fast-call
                                      gx#syntax-split-splice->vector
                                      _%$%tl409825409870%_
                                      '0))))
                              (let ((_%$%tl409834409891%_
                                     (##vector-ref
                                      _%__splice414446414447%_
                                      '1))
                                    (_%$%target409832409889%_
                                     (##vector-ref
                                      _%__splice414446414447%_
                                      '0)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl409834409891%_))
                                    (_%__match414491414492%_
                                     _%$%e409820409857%_
                                     _%$%hd409821409860%_
                                     _%$%tl409822409862%_
                                     _%$%e409823409865%_
                                     _%$%hd409824409868%_
                                     _%$%tl409825409870%_
                                     _%$%e409826409873%_
                                     _%$%hd409827409876%_
                                     _%$%tl409828409878%_
                                     _%$%e409829409881%_
                                     _%$%hd409830409884%_
                                     _%$%tl409831409886%_
                                     _%__splice414446414447%_
                                     _%$%target409832409889%_
                                     _%$%tl409834409891%_)
                                    (_%__kont414448414449%_))))
                            (_%__kont414448414449%_))
                        (_%__kont414448414449%_))))
                (_%__kont414448414449%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont414448414449%_))
                                                (_%__kont414448414449%_))))
                                        (_%__kont414448414449%_))))
                                (_%__kont414448414449%_))
                            (_%__kont414448414449%_))
                        (_%__kont414448414449%_))))
                (_%__kont414448414449%_)))))))
  (define gxc#arithmetic-expression
    (lambda (_%self409769%_ _%stx409770%_ _%asserted409771%_)
      (let ((_%self409780%_ _%self409769%_))
        (gxc#__arithmetic-expression
         _%self409780%_
         _%stx409770%_
         _%asserted409771%_))))
  (define gxc#__arithmetic-annotation%
    (lambda (_%self409510%_ _%stx409511%_)
      (let* ((_%self409520%_ _%self409510%_)
             (_%__stx414494414495%_ _%stx409511%_)
             (_%$%g409533409578%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx414494414495%_)))))
        (let ((_%__kont414496414497%_
               (lambda (_%$%g409535409684%_
                        _%$%g409536409685%_
                        _%$%g409537409686%_)
                 (let ((_%entries409751%_
                        (let* ((_%h409725%_
                                (##unchecked-structure-ref
                                 (##unchecked-structure-ref
                                  _%self409520%_
                                  '1
                                  '#f
                                  '#f)
                                 '1
                                 '#f
                                 '#f))
                               (_%key409728%_
                                (let ()
                                  (##fast-call
                                   gxc#proof-operator
                                   _%$%g409536409685%_)))
                               (_%key409749%_
                                (let ((_%owner409741%_ _%h409725%_)
                                      (_%candidate409743%_ _%key409728%_))
                                  _%candidate409743%_)))
                          (##fast-call __hash-get _%h409725%_ _%key409749%_))))
                   (if _%entries409751%_
                       (let* ((_%asserted409754%_
                               (gxc#arithmetic-class
                                (let ((__tmp414847
                                       (cons (let ()
                                               (##fast-call
                                                gx#datum->syntax__0
                                                '#f
                                                '@type))
                                             (cons _%$%g409537409686%_ '()))))
                                  (##fast-call
                                   gxc#basic-expression-type-annotation-typedecl
                                   _%stx409511%_
                                   __tmp414847))))
                              (_%value409763%_
                               (gxc#lower-arithmetic
                                _%self409520%_
                                (let ()
                                  (##fast-call
                                   gx#stx-list-ref
                                   _%stx409511%_
                                   '2))
                                _%$%g409536409685%_
                                (let ((__tmp414848
                                       (lambda (_%$%g409755409758%_
                                                _%$%g409756409760%_)
                                         (cons _%$%g409755409758%_
                                               _%$%g409756409760%_))))
                                  (##fast-call
                                   foldr__0
                                   __tmp414848
                                   '()
                                   _%$%g409535409684%_))
                                _%entries409751%_
                                _%asserted409754%_))
                              (__tmp414849
                               (cons '%#begin-annotation
                                     (cons (cons (let ()
                                                   (##fast-call
                                                    gx#datum->syntax__0
                                                    '#f
                                                    '@type))
                                                 (cons _%$%g409537409686%_
                                                       '()))
                                           (cons _%value409763%_ '())))))
                         (##fast-call
                          gxc#xform-wrap-source
                          __tmp414849
                          _%stx409511%_))
                       (let ()
                         (##fast-call
                          gxc#xform-begin-annotation%
                          _%self409520%_
                          _%stx409511%_))))))
              (_%__kont414500414501%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#xform-begin-annotation%
                    _%self409520%_
                    _%stx409511%_)))))
          (let ((_%__match414579414580%_
                 (lambda (_%$%e409538409590%_
                          _%$%hd409539409593%_
                          _%$%tl409540409595%_
                          _%$%e409541409598%_
                          _%$%hd409542409601%_
                          _%$%tl409543409603%_
                          _%$%e409544409606%_
                          _%$%hd409545409609%_
                          _%$%tl409546409611%_
                          _%$%e409547409614%_
                          _%$%hd409548409617%_
                          _%$%tl409549409619%_
                          _%$%e409550409622%_
                          _%$%hd409551409625%_
                          _%$%tl409552409627%_
                          _%$%e409553409630%_
                          _%$%hd409554409633%_
                          _%$%tl409555409635%_
                          _%$%e409556409638%_
                          _%$%hd409557409641%_
                          _%$%tl409558409643%_
                          _%$%e409559409646%_
                          _%$%hd409560409649%_
                          _%$%tl409561409651%_
                          _%$%e409562409654%_
                          _%$%hd409563409657%_
                          _%$%tl409564409659%_
                          _%__splice414498414499%_
                          _%$%target409565409662%_
                          _%$%tl409567409664%_)
                   (letrec ((_%$%loop409568409667%_
                             (lambda (_%$%hd409566409670%_
                                      _%$%arg409572409672%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd409566409670%_))
                                   (let ((_%$%e409569409674%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd409566409670%_))))
                                     (let ((_%$%lp-tl409571409679%_
                                            (##cdr _%$%e409569409674%_))
                                           (_%$%lp-hd409570409677%_
                                            (##car _%$%e409569409674%_)))
                                       (let ((__tmp414850
                                              (cons _%$%lp-hd409570409677%_
                                                    _%$%arg409572409672%_)))
                                         (declare (not safe))
                                         (_%$%loop409568409667%_
                                          _%$%lp-tl409571409679%_
                                          __tmp414850))))
                                   (let ((_%$%arg409573409682%_
                                          (reverse _%$%arg409572409672%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl409552409627%_))
                                         (_%__kont414496414497%_
                                          _%$%arg409573409682%_
                                          _%$%hd409563409657%_
                                          _%$%hd409548409617%_)
                                         (_%__kont414500414501%_)))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop409568409667%_
                        _%$%target409565409662%_
                        '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx414494414495%_))
                (let ((_%$%e409538409590%_
                       (let () (##fast-call gx#stx-e _%__stx414494414495%_))))
                  (let ((_%$%tl409540409595%_ (##cdr _%$%e409538409590%_))
                        (_%$%hd409539409593%_ (##car _%$%e409538409590%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl409540409595%_))
                        (let ((_%$%e409541409598%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl409540409595%_))))
                          (let ((_%$%tl409543409603%_
                                 (##cdr _%$%e409541409598%_))
                                (_%$%hd409542409601%_
                                 (##car _%$%e409541409598%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd409542409601%_))
                                (let ((_%$%e409544409606%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd409542409601%_))))
                                  (let ((_%$%tl409546409611%_
                                         (##cdr _%$%e409544409606%_))
                                        (_%$%hd409545409609%_
                                         (##car _%$%e409544409606%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd409545409609%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@type
                                               _%$%hd409545409609%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl409546409611%_))
                                                (let ((_%$%e409547409614%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl409546409611%_))))
                                                  (let ((_%$%tl409549409619%_
                                                         (##cdr _%$%e409547409614%_))
                                                        (_%$%hd409548409617%_
                                                         (##car _%$%e409547409614%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl409549409619%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl409543409603%_))
                                                            (let ((_%$%e409550409622%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl409543409603%_))))
                      (let ((_%$%tl409552409627%_ (##cdr _%$%e409550409622%_))
                            (_%$%hd409551409625%_ (##car _%$%e409550409622%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd409551409625%_))
                            (let ((_%$%e409553409630%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd409551409625%_))))
                              (let ((_%$%tl409555409635%_
                                     (##cdr _%$%e409553409630%_))
                                    (_%$%hd409554409633%_
                                     (##car _%$%e409553409630%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd409554409633%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#call
                                           _%$%hd409554409633%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl409555409635%_))
                                            (let ((_%$%e409556409638%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl409555409635%_))))
                                              (let ((_%$%tl409558409643%_
                                                     (##cdr _%$%e409556409638%_))
                                                    (_%$%hd409557409641%_
                                                     (##car _%$%e409556409638%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd409557409641%_))
                                                    (let ((_%$%e409559409646%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd409557409641%_))))
                                                      (let ((_%$%tl409561409651%_
                                                             (##cdr _%$%e409559409646%_))
                                                            (_%$%hd409560409649%_
                                                             (##car _%$%e409559409646%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd409560409649%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-eq? '%#ref _%$%hd409560409649%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl409561409651%_))
                            (let ((_%$%e409562409654%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl409561409651%_))))
                              (let ((_%$%tl409564409659%_
                                     (##cdr _%$%e409562409654%_))
                                    (_%$%hd409563409657%_
                                     (##car _%$%e409562409654%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl409564409659%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair/null?
                                           _%$%tl409558409643%_))
                                        (let ((_%__splice414498414499%_
                                               (let ()
                                                 (##fast-call
                                                  gx#syntax-split-splice->vector
                                                  _%$%tl409558409643%_
                                                  '0))))
                                          (let ((_%$%tl409567409664%_
                                                 (##vector-ref
                                                  _%__splice414498414499%_
                                                  '1))
                                                (_%$%target409565409662%_
                                                 (##vector-ref
                                                  _%__splice414498414499%_
                                                  '0)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl409567409664%_))
                                                (_%__match414579414580%_
                                                 _%$%e409538409590%_
                                                 _%$%hd409539409593%_
                                                 _%$%tl409540409595%_
                                                 _%$%e409541409598%_
                                                 _%$%hd409542409601%_
                                                 _%$%tl409543409603%_
                                                 _%$%e409544409606%_
                                                 _%$%hd409545409609%_
                                                 _%$%tl409546409611%_
                                                 _%$%e409547409614%_
                                                 _%$%hd409548409617%_
                                                 _%$%tl409549409619%_
                                                 _%$%e409550409622%_
                                                 _%$%hd409551409625%_
                                                 _%$%tl409552409627%_
                                                 _%$%e409553409630%_
                                                 _%$%hd409554409633%_
                                                 _%$%tl409555409635%_
                                                 _%$%e409556409638%_
                                                 _%$%hd409557409641%_
                                                 _%$%tl409558409643%_
                                                 _%$%e409559409646%_
                                                 _%$%hd409560409649%_
                                                 _%$%tl409561409651%_
                                                 _%$%e409562409654%_
                                                 _%$%hd409563409657%_
                                                 _%$%tl409564409659%_
                                                 _%__splice414498414499%_
                                                 _%$%target409565409662%_
                                                 _%$%tl409567409664%_)
                                                (_%__kont414500414501%_))))
                                        (_%__kont414500414501%_))
                                    (_%__kont414500414501%_))))
                            (_%__kont414500414501%_))
                        (_%__kont414500414501%_))
                    (_%__kont414500414501%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont414500414501%_))))
                                            (_%__kont414500414501%_))
                                        (_%__kont414500414501%_))
                                    (_%__kont414500414501%_))))
                            (_%__kont414500414501%_))))
                    (_%__kont414500414501%_))
                (_%__kont414500414501%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont414500414501%_))
                                            (_%__kont414500414501%_))
                                        (_%__kont414500414501%_))))
                                (_%__kont414500414501%_))))
                        (_%__kont414500414501%_))))
                (_%__kont414500414501%_)))))))
  (define gxc#arithmetic-annotation%
    (lambda (_%self409488%_ _%stx409489%_)
      (let ((_%self409498%_ _%self409488%_))
        (gxc#__arithmetic-annotation% _%self409498%_ _%stx409489%_))))
  (define gxc#__loop-for
    (lambda (_%self409464%_ _%id409465%_)
      (let ((_%self409474%_ _%self409464%_))
        (if (pair? (##unchecked-structure-ref _%self409474%_ '5 '#f '#f))
            (let ((__tmp414852
                   (lambda (_%loop409486%_)
                     (let ((__tmp414853
                            (##unchecked-structure-ref
                             _%loop409486%_
                             '1
                             '#f
                             '#f)))
                       (##fast-call
                        gxc#compile-free-identifier=?
                        __tmp414853
                        _%id409465%_))))
                  (__tmp414851
                   (##unchecked-structure-ref _%self409474%_ '5 '#f '#f)))
              (##fast-call find __tmp414852 __tmp414851))
            '#f))))
  (define gxc#loop-for
    (lambda (_%self409442%_ _%id409443%_)
      (let ((_%self409452%_ _%self409442%_))
        (gxc#__loop-for _%self409452%_ _%id409443%_))))
  (define gxc#arithmetic-loop-args
    (lambda (_%self409412%_ _%args409413%_ _%assertions409414%_)
      (map (lambda (_%arg409416%_ _%asserted409417%_)
             (let ((_%$e409439%_
                    (if _%asserted409417%_
                        (let* ((_%self409419%_ _%self409412%_)
                               (_%stx409422%_ _%arg409416%_)
                               (_%asserted409425%_ _%asserted409417%_)
                               (_%self409429%_ _%self409419%_))
                          (gxc#__arithmetic-expression
                           _%self409429%_
                           _%stx409422%_
                           _%asserted409425%_))
                        '#f)))
               (if _%$e409439%_
                   _%$e409439%_
                   (let ()
                     (##fast-call
                      gxc#compile-e__1
                      _%self409412%_
                      _%arg409416%_)))))
           _%args409413%_
           _%assertions409414%_)))
  (define gxc#asserted-formal-domain
    (lambda (_%id409391%_)
      (let ((_%$%binding409392409394%_
             (let ()
               (##fast-call gxc#compile-resolve-identifier _%id409391%_))))
        (if _%$%binding409392409394%_
            (let* ((_%binding409398%_ _%$%binding409392409394%_)
                   (_%$%_409400409402%_
                    (let ((__tmp414854
                           (##unchecked-structure-ref
                            _%binding409398%_
                            '4
                            '#f
                            '#f)))
                      (##fast-call pgetq__0 'asserted-input: __tmp414854))))
              (if _%$%_409400409402%_
                  (let* ((_%_409404%_ _%$%_409400409402%_)
                         (_%$%type409405409407%_
                          (##structure-ref
                           _%binding409398%_
                           '5
                           gx#runtime-binding::t
                           '#f)))
                    (if _%$%type409405409407%_
                        (let ((_%type409409%_ _%$%type409405409407%_))
                          (gxc#arithmetic-class
                           (let ()
                             (##fast-call
                              gxc#optimizer-admit-type
                              _%id409391%_
                              _%type409409%_))))
                        '#f))
                  '#f))
            '#f))))
  (define gxc#arithmetic-loop-facts
    (lambda (_%stx409382%_
             _%formals409383%_
             _%candidates409384%_
             _%facts409385%_)
      (let ((__tmp414855
             (lambda (_%id409387%_ _%type409388%_ _%facts409389%_)
               (if _%type409388%_
                   (let ((__tmp414856
                          (cons _%type409388%_
                                (cons (let ()
                                        (##fast-call
                                         gxc#identifier-symbol
                                         _%id409387%_))
                                      '()))))
                     (##fast-call
                      gxc#observe
                      __tmp414856
                      _%stx409382%_
                      _%facts409389%_))
                   _%facts409389%_))))
        (##fast-call
         foldl__1
         __tmp414855
         _%facts409385%_
         _%formals409383%_
         _%candidates409384%_))))
  (define gxc#__infer-arithmetic-loop-facts
    (lambda (_%self409145%_
             _%stx409146%_
             _%id409147%_
             _%formals409148%_
             _%assertions409149%_
             _%init409150%_
             _%body409151%_)
      (let ((_%self409160%_ _%self409145%_))
        (let ((_%initial409191%_
               (map (lambda (_%id409172%_ _%arg409173%_)
                      (if (let ()
                            (##fast-call gxc#proof-reference _%id409172%_))
                          (let* ((_%self409175%_ _%self409160%_)
                                 (_%expr409178%_ _%arg409173%_)
                                 (_%self409182%_ _%self409175%_))
                            (gxc#__arithmetic-domain
                             _%self409182%_
                             _%expr409178%_))
                          '#f))
                    _%formals409148%_
                    _%init409150%_))
              (_%edges409192%_ '()))
          (letrec ((_%record409194%_
                    (lambda (_%args409354%_ _%tests409355%_)
                      (let ((_%facts409380%_
                             (let ((__tmp414857
                                    (lambda (_%test409357%_ _%facts409358%_)
                                      (let* ((_%self409360%_ _%self409160%_)
                                             (_%test409363%_ _%test409357%_)
                                             (_%facts409366%_ _%facts409358%_)
                                             (_%self409370%_ _%self409360%_))
                                        (gxc#__arithmetic-true-facts
                                         _%self409370%_
                                         _%test409363%_
                                         _%facts409366%_)))))
                               (##fast-call
                                foldl__0
                                __tmp414857
                                '()
                                _%tests409355%_))))
                        (set! _%edges409192%_
                              (cons (cons _%args409354%_ _%facts409380%_)
                                    _%edges409192%_))))))
            (if (or (not (let ()
                           (##fast-call ormap__0 identity _%initial409191%_)))
                    (let* ((_%stx409199%_ _%body409151%_)
                           (_%id409202%_ _%id409147%_)
                           (_%record409205%_ _%record409194%_)
                           (_%record409212%_
                            (let ((_%val409209%_ _%record409205%_))
                              _%val409209%_)))
                      (##fast-call
                       gxc#__find-loop-uses__%
                       '#f
                       _%id409202%_
                       _%record409212%_
                       _%stx409199%_)))
                (##unchecked-structure-ref _%self409160%_ '4 '#f '#f)
                (let* ((_%related409253%_
                        (if (pair? (cdr _%formals409148%_))
                            (if (let ()
                                  (##fast-call
                                   ormap__0
                                   gxc#mutable-binding?
                                   _%formals409148%_))
                                '#f
                                (let* ((_%formals409223%_ _%formals409148%_)
                                       (_%init409226%_ _%init409150%_)
                                       (_%edges409229%_
                                        (map car _%edges409192%_))
                                       (_%rules409232%_
                                        (##unchecked-structure-ref
                                         _%self409160%_
                                         '2
                                         '#f
                                         '#f))
                                       (_%operand409235%_ gxc#proof-operand)
                                       (_%call409238%_ gxc#proof-call)
                                       (_%rules409242%_ _%rules409232%_))
                                  (##fast-call
                                   gxc#__loop-index-relations
                                   _%formals409223%_
                                   _%init409226%_
                                   _%edges409229%_
                                   _%rules409242%_
                                   _%operand409235%_
                                   _%call409238%_)))
                            '#f))
                       (_%entry409255%_
                        (if _%related409253%_
                            (append _%related409253%_
                                    (##unchecked-structure-ref
                                     _%self409160%_
                                     '4
                                     '#f
                                     '#f))
                            (##unchecked-structure-ref
                             _%self409160%_
                             '4
                             '#f
                             '#f))))
                  (let _%retry409258%_ ((_%candidates409260%_
                                         _%initial409191%_))
                    (let* ((_%facts409262%_
                            (gxc#arithmetic-loop-facts
                             _%stx409146%_
                             _%formals409148%_
                             _%candidates409260%_
                             _%entry409255%_))
                           (_%kept409302%_
                            (let ((__tmp414858
                                   (lambda (_%edge409264%_ _%kept409265%_)
                                     (let ((_%at-edge409267%_
                                            (let ()
                                              (##fast-call
                                               __struct-copy
                                               _%self409160%_))))
                                       (##unchecked-structure-set!
                                        _%at-edge409267%_
                                        (append (cdr _%edge409264%_)
                                                _%facts409262%_)
                                        '4
                                        '#f
                                        '#f)
                                       (if (##fx= (length (car _%edge409264%_))
                                                  (length _%formals409148%_))
                                           (map (lambda (_%type409277%_
                                                         _%arg409278%_
                                                         _%asserted409279%_)
                                                  (if _%type409277%_
                                                      (if (eq? _%type409277%_
                                                               (let* ((_%self409281%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%at-edge409267%_)
                              (_%expr409284%_ _%arg409278%_)
                              (_%asserted409287%_ _%asserted409279%_)
                              (_%self409291%_ _%self409281%_))
                         (gxc#__arithmetic-source-domain
                          _%self409291%_
                          _%expr409284%_
                          _%asserted409287%_)))
                  _%type409277%_
                  '#f)
              '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                _%kept409265%_
                                                (car _%edge409264%_)
                                                _%assertions409149%_)
                                           (map (lambda (_%_409300%_) '#f)
                                                _%kept409265%_))))))
                              (##fast-call
                               foldl__0
                               __tmp414858
                               _%candidates409260%_
                               _%edges409192%_))))
                      (if (equal? _%candidates409260%_ _%kept409302%_)
                          (let ()
                            (let ((_%classes409306%_
                                   (##structure-ref
                                    (let ()
                                      (declare (not safe))
                                      (gxc#current-compile-optimizer-info))
                                    '5
                                    gxc#optimizer-info::t
                                    '#f)))
                              (for-each
                               (lambda (_%formal409312%_ _%domain409313%_)
                                 (let ((_%$%type409314409348%_
                                        (if _%domain409313%_
                                            (let* ((_%h409322%_
                                                    _%classes409306%_)
                                                   (_%key409325%_
                                                    _%domain409313%_)
                                                   (_%key409346%_
                                                    (let ((_%owner409338%_
                                                           _%h409322%_)
                                                          (_%candidate409340%_
                                                           _%key409325%_))
                                                      _%candidate409340%_)))
                                              (##fast-call
                                               __hash-get
                                               _%h409322%_
                                               _%key409346%_))
                                            '#f)))
                                   (if _%$%type409314409348%_
                                       (let* ((_%type409350%_
                                               _%$%type409314409348%_)
                                              (__tmp414859
                                               (let ()
                                                 (##fast-call
                                                  gxc#identifier-symbol
                                                  _%formal409312%_))))
                                         (##fast-call
                                          gxc#optimizer-declare-type!__%
                                          __tmp414859
                                          _%type409350%_
                                          '#t))
                                       '#f)))
                               _%formals409148%_
                               _%kept409302%_))
                            _%facts409262%_)
                          (if (let ()
                                (##fast-call ormap__0 identity _%kept409302%_))
                              (let ()
                                (declare (not safe))
                                (_%retry409258%_ _%kept409302%_))
                              _%entry409255%_)))))))))))
  (define gxc#infer-arithmetic-loop-facts
    (lambda (_%self409118%_
             _%stx409119%_
             _%id409120%_
             _%formals409121%_
             _%assertions409122%_
             _%init409123%_
             _%body409124%_)
      (let ((_%self409133%_ _%self409118%_))
        (gxc#__infer-arithmetic-loop-facts
         _%self409133%_
         _%stx409119%_
         _%id409120%_
         _%formals409121%_
         _%assertions409122%_
         _%init409123%_
         _%body409124%_))))
  (define gxc#__arithmetic-named-let
    (lambda (_%self409037%_
             _%stx409038%_
             _%operator409039%_
             _%lambda-expr409040%_
             _%id409041%_
             _%formals409042%_
             _%body409043%_
             _%init409044%_)
      (let* ((_%self409053%_ _%self409037%_)
             (_%assertions409065%_
              (map gxc#asserted-formal-domain _%formals409042%_))
             (_%init409067%_
              (gxc#arithmetic-loop-args
               _%self409053%_
               _%init409044%_
               _%assertions409065%_))
             (_%inner409069%_
              (let () (##fast-call __struct-copy _%self409053%_))))
        (let ((__tmp414862
               (lambda ()
                 (##unchecked-structure-set!
                  _%inner409069%_
                  (let* ((_%self409077%_ _%self409053%_)
                         (_%stx409080%_ _%stx409038%_)
                         (_%id409083%_ _%id409041%_)
                         (_%formals409086%_ _%formals409042%_)
                         (_%assertions409089%_ _%assertions409065%_)
                         (_%init409092%_ _%init409067%_)
                         (_%body409095%_ _%body409043%_)
                         (_%self409099%_ _%self409077%_))
                    (gxc#__infer-arithmetic-loop-facts
                     _%self409099%_
                     _%stx409080%_
                     _%id409083%_
                     _%formals409086%_
                     _%assertions409089%_
                     _%init409092%_
                     _%body409095%_))
                  '4
                  '#f
                  '#f)
                 (##unchecked-structure-set!
                  _%inner409069%_
                  (cons (##structure
                         gxc#arithmetic-loop::t
                         _%id409041%_
                         _%assertions409065%_)
                        (##unchecked-structure-ref _%self409053%_ '5 '#f '#f))
                  '5
                  '#f
                  '#f)
                 (let* ((_%proc409113%_
                         (let ((__tmp414863
                                (cons '%#lambda
                                      (cons _%formals409042%_
                                            (cons (let ()
                                                    (##fast-call
                                                     gxc#compile-e__1
                                                     _%inner409069%_
                                                     _%body409043%_))
                                                  '())))))
                           (##fast-call
                            gxc#xform-wrap-source
                            __tmp414863
                            _%lambda-expr409040%_)))
                        (_%entry409115%_
                         (let ((__tmp414864
                                (cons '%#letrec-values
                                      (cons (cons (cons (cons _%id409041%_ '())
                                                        (cons _%proc409113%_
                                                              '()))
                                                  '())
                                            (cons (cons '%#ref
                                                        (cons _%id409041%_
                                                              '()))
                                                  '())))))
                           (##fast-call
                            gxc#xform-wrap-source
                            __tmp414864
                            _%operator409039%_)))
                        (__tmp414865
                         (cons '%#call (cons _%entry409115%_ _%init409067%_))))
                   (##fast-call
                    gxc#xform-wrap-source
                    __tmp414865
                    _%stx409038%_))))
              (__tmp414860
               (let ((__tmp414861 (cons _%id409041%_ _%formals409042%_)))
                 (##fast-call gxc#xform-let-locals __tmp414861))))
          (##fast-call
           call-with-parameters__1
           __tmp414862
           gxc#current-compile-local-env
           __tmp414860)))))
  (define gxc#arithmetic-named-let
    (lambda (_%self409009%_
             _%stx409010%_
             _%operator409011%_
             _%lambda-expr409012%_
             _%id409013%_
             _%formals409014%_
             _%body409015%_
             _%init409016%_)
      (let ((_%self409025%_ _%self409009%_))
        (gxc#__arithmetic-named-let
         _%self409025%_
         _%stx409010%_
         _%operator409011%_
         _%lambda-expr409012%_
         _%id409013%_
         _%formals409014%_
         _%body409015%_
         _%init409016%_))))
  (define gxc#arithmetic-call%
    (lambda (_%self408464%_ _%stx408465%_)
      (let* ((_%__stx414582414583%_ _%stx408465%_)
             (_%$%g408469408563%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx414582414583%_)))))
        (let ((_%__kont414584414585%_
               (lambda (_%$%g408471408874%_
                        _%$%g408472408875%_
                        _%$%g408473408876%_
                        _%$%g408474408877%_
                        _%$%g408475408878%_)
                 (let* ((_%self408946%_ _%self408464%_)
                        (_%stx408949%_ _%stx408465%_)
                        (_%operator408952%_
                         (let ()
                           (##fast-call gx#stx-list-ref _%stx408465%_ '1)))
                        (_%lambda-expr408962%_
                         (cons (let ()
                                 (##fast-call
                                  gx#datum->syntax__0
                                  '#f
                                  '%#lambda))
                               (cons (let ((__tmp414866
                                            (lambda (_%$%g408954408957%_
                                                     _%$%g408955408959%_)
                                              (cons _%$%g408954408957%_
                                                    _%$%g408955408959%_))))
                                       (##fast-call
                                        foldr__0
                                        __tmp414866
                                        '()
                                        _%$%g408474408877%_))
                                     (cons _%$%g408473408876%_ '()))))
                        (_%id408965%_ _%$%g408475408878%_)
                        (_%formals408975%_
                         (let ((__tmp414867
                                (lambda (_%$%g408967408970%_
                                         _%$%g408968408972%_)
                                  (cons _%$%g408967408970%_
                                        _%$%g408968408972%_))))
                           (##fast-call
                            foldr__0
                            __tmp414867
                            '()
                            _%$%g408474408877%_)))
                        (_%body408978%_ _%$%g408473408876%_)
                        (_%init408988%_
                         (let ((__tmp414868
                                (lambda (_%$%g408980408983%_
                                         _%$%g408981408985%_)
                                  (cons _%$%g408980408983%_
                                        _%$%g408981408985%_))))
                           (##fast-call
                            foldr__0
                            __tmp414868
                            '()
                            _%$%g408471408874%_)))
                        (_%self408992%_ _%self408946%_))
                   (gxc#__arithmetic-named-let
                    _%self408992%_
                    _%stx408949%_
                    _%operator408952%_
                    _%lambda-expr408962%_
                    _%id408965%_
                    _%formals408975%_
                    _%body408978%_
                    _%init408988%_))))
              (_%__kont414590414591%_
               (lambda (_%$%g408536408629%_ _%$%g408537408630%_)
                 (let ((_%$e408667%_
                        (let* ((_%self408652%_ _%self408464%_)
                               (_%id408655%_ _%$%g408537408630%_)
                               (_%self408659%_ _%self408652%_))
                          (gxc#__loop-for _%self408659%_ _%id408655%_))))
                   (if _%$e408667%_
                       (let* ((_%loop408670%_ _%$e408667%_)
                              (_%assertions408672%_
                               (##direct-structure-ref
                                _%loop408670%_
                                '2
                                gxc#arithmetic-loop::t
                                '#f)))
                         (if (##fx= (##length _%assertions408672%_)
                                    (length (let ((__tmp414869
                                                   (lambda (_%$%g408676408679%_
                                                            _%$%g408677408681%_)
                                                     (cons _%$%g408676408679%_
                                                           _%$%g408677408681%_))))
                                              (##fast-call
                                               foldr__0
                                               __tmp414869
                                               '()
                                               _%$%g408536408629%_))))
                             (let ((__tmp414870
                                    (cons '%#call
                                          (cons (cons (let ()
                                                        (##fast-call
                                                         gx#datum->syntax__0
                                                         '#f
                                                         '%#ref))
                                                      (cons _%$%g408537408630%_
                                                            '()))
                                                (gxc#arithmetic-loop-args
                                                 _%self408464%_
                                                 (let ((__tmp414871
                                                        (lambda (_%$%g408683408686%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g408684408688%_)
                  (cons _%$%g408683408686%_ _%$%g408684408688%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    foldr__0
                                                    __tmp414871
                                                    '()
                                                    _%$%g408536408629%_))
                                                 _%assertions408672%_)))))
                               (##fast-call
                                gxc#xform-wrap-source
                                __tmp414870
                                _%stx408465%_))
                             (let ()
                               (##fast-call
                                gxc#xform-operands
                                _%self408464%_
                                _%stx408465%_))))
                       (let ((_%$e408709%_
                              (let* ((_%self408691%_ _%self408464%_)
                                     (_%stx408694%_ _%stx408465%_)
                                     (_%asserted408697%_ '#f)
                                     (_%self408701%_ _%self408691%_))
                                (gxc#__arithmetic-expression
                                 _%self408701%_
                                 _%stx408694%_
                                 _%asserted408697%_))))
                         (if _%$e408709%_
                             _%$e408709%_
                             (let ()
                               (##fast-call
                                gxc#xform-operands
                                _%self408464%_
                                _%stx408465%_))))))))
              (_%__kont414594414595%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#xform-operands
                    _%self408464%_
                    _%stx408465%_)))))
          (let* ((_%__match414711414712%_
                  (lambda (_%$%e408538408575%_
                           _%$%hd408539408578%_
                           _%$%tl408540408580%_
                           _%$%e408541408583%_
                           _%$%hd408542408586%_
                           _%$%tl408543408588%_
                           _%$%e408544408591%_
                           _%$%hd408545408594%_
                           _%$%tl408546408596%_
                           _%$%e408547408599%_
                           _%$%hd408548408602%_
                           _%$%tl408549408604%_
                           _%__splice414592414593%_
                           _%$%target408550408607%_
                           _%$%tl408552408609%_)
                    (letrec ((_%$%loop408553408612%_
                              (lambda (_%$%hd408551408615%_
                                       _%$%arg408557408617%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd408551408615%_))
                                    (let ((_%$%e408554408619%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd408551408615%_))))
                                      (let ((_%$%lp-tl408556408624%_
                                             (##cdr _%$%e408554408619%_))
                                            (_%$%lp-hd408555408622%_
                                             (##car _%$%e408554408619%_)))
                                        (let ((__tmp414872
                                               (cons _%$%lp-hd408555408622%_
                                                     _%$%arg408557408617%_)))
                                          (declare (not safe))
                                          (_%$%loop408553408612%_
                                           _%$%lp-tl408556408624%_
                                           __tmp414872))))
                                    (let ((_%$%arg408558408627%_
                                           (reverse _%$%arg408557408617%_)))
                                      (_%__kont414590414591%_
                                       _%$%arg408558408627%_
                                       _%$%hd408548408602%_))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop408553408612%_
                         _%$%target408550408607%_
                         '())))))
                 (_%__match414693414694%_
                  (lambda (_%$%e408538408575%_
                           _%$%hd408539408578%_
                           _%$%tl408540408580%_
                           _%$%e408541408583%_
                           _%$%hd408542408586%_
                           _%$%tl408543408588%_
                           _%$%e408544408591%_
                           _%$%hd408545408594%_
                           _%$%tl408546408596%_)
                    (if (let ()
                          (##fast-call gx#stx-eq? '%#ref _%$%hd408545408594%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl408546408596%_))
                            (let ((_%$%e408547408599%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl408546408596%_))))
                              (let ((_%$%tl408549408604%_
                                     (##cdr _%$%e408547408599%_))
                                    (_%$%hd408548408602%_
                                     (##car _%$%e408547408599%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl408549408604%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair/null?
                                           _%$%tl408543408588%_))
                                        (let ((_%__splice414592414593%_
                                               (let ()
                                                 (##fast-call
                                                  gx#syntax-split-splice->vector
                                                  _%$%tl408543408588%_
                                                  '0))))
                                          (let ((_%$%tl408552408609%_
                                                 (##vector-ref
                                                  _%__splice414592414593%_
                                                  '1))
                                                (_%$%target408550408607%_
                                                 (##vector-ref
                                                  _%__splice414592414593%_
                                                  '0)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl408552408609%_))
                                                (_%__match414711414712%_
                                                 _%$%e408538408575%_
                                                 _%$%hd408539408578%_
                                                 _%$%tl408540408580%_
                                                 _%$%e408541408583%_
                                                 _%$%hd408542408586%_
                                                 _%$%tl408543408588%_
                                                 _%$%e408544408591%_
                                                 _%$%hd408545408594%_
                                                 _%$%tl408546408596%_
                                                 _%$%e408547408599%_
                                                 _%$%hd408548408602%_
                                                 _%$%tl408549408604%_
                                                 _%__splice414592414593%_
                                                 _%$%target408550408607%_
                                                 _%$%tl408552408609%_)
                                                (_%__kont414594414595%_))))
                                        (_%__kont414594414595%_))
                                    (_%__kont414594414595%_))))
                            (_%__kont414594414595%_))
                        (_%__kont414594414595%_))))
                 (_%__match414673414674%_
                  (lambda (_%$%e408476408718%_
                           _%$%hd408477408721%_
                           _%$%tl408478408723%_
                           _%$%e408479408726%_
                           _%$%hd408480408729%_
                           _%$%tl408481408731%_
                           _%$%e408482408734%_
                           _%$%hd408483408737%_
                           _%$%tl408484408739%_
                           _%$%e408485408742%_
                           _%$%hd408486408745%_
                           _%$%tl408487408747%_
                           _%$%e408488408750%_
                           _%$%hd408489408753%_
                           _%$%tl408490408755%_
                           _%$%e408491408758%_
                           _%$%hd408492408761%_
                           _%$%tl408493408763%_
                           _%$%e408494408766%_
                           _%$%hd408495408769%_
                           _%$%tl408496408771%_
                           _%$%e408497408774%_
                           _%$%hd408498408777%_
                           _%$%tl408499408779%_
                           _%$%e408500408782%_
                           _%$%hd408501408785%_
                           _%$%tl408502408787%_
                           _%$%e408503408790%_
                           _%$%hd408504408793%_
                           _%$%tl408505408795%_
                           _%__splice414586414587%_
                           _%$%target408506408798%_
                           _%$%tl408508408800%_)
                    (letrec ((_%$%loop408509408803%_
                              (lambda (_%$%hd408507408806%_
                                       _%$%formal408513408808%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd408507408806%_))
                                    (let ((_%$%e408510408810%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd408507408806%_))))
                                      (let ((_%$%lp-tl408512408815%_
                                             (##cdr _%$%e408510408810%_))
                                            (_%$%lp-hd408511408813%_
                                             (##car _%$%e408510408810%_)))
                                        (let ((__tmp414873
                                               (cons _%$%lp-hd408511408813%_
                                                     _%$%formal408513408808%_)))
                                          (declare (not safe))
                                          (_%$%loop408509408803%_
                                           _%$%lp-tl408512408815%_
                                           __tmp414873))))
                                    (let ((_%$%formal408514408818%_
                                           (reverse _%$%formal408513408808%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl408505408795%_))
                                          (let ((_%$%e408515408820%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl408505408795%_))))
                                            (let ((_%$%tl408517408825%_
                                                   (##cdr _%$%e408515408820%_))
                                                  (_%$%hd408516408823%_
                                                   (##car _%$%e408515408820%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl408517408825%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl408499408779%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl408490408755%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%tl408487408747%_))
                      (let ((_%$%e408518408828%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl408487408747%_))))
                        (let ((_%$%tl408520408833%_
                               (##cdr _%$%e408518408828%_))
                              (_%$%hd408519408831%_
                               (##car _%$%e408518408828%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%hd408519408831%_))
                              (let ((_%$%e408521408836%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%hd408519408831%_))))
                                (let ((_%$%tl408523408841%_
                                       (##cdr _%$%e408521408836%_))
                                      (_%$%hd408522408839%_
                                       (##car _%$%e408521408836%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd408522408839%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#ref
                                             _%$%hd408522408839%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl408523408841%_))
                                              (let ((_%$%e408524408844%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl408523408841%_))))
                                                (let ((_%$%tl408526408849%_
                                                       (##cdr _%$%e408524408844%_))
                                                      (_%$%hd408525408847%_
                                                       (##car _%$%e408524408844%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl408526408849%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl408520408833%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair/null?
                         _%$%tl408481408731%_))
                      (let ((_%__splice414588414589%_
                             (let ()
                               (##fast-call
                                gx#syntax-split-splice->vector
                                _%$%tl408481408731%_
                                '0))))
                        (let ((_%$%tl408529408854%_
                               (##vector-ref _%__splice414588414589%_ '1))
                              (_%$%target408527408852%_
                               (##vector-ref _%__splice414588414589%_ '0)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-null?
                                 _%$%tl408529408854%_))
                              (letrec ((_%$%loop408530408857%_
                                        (lambda (_%$%hd408528408860%_
                                                 _%$%init408534408862%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%hd408528408860%_))
                                              (let ((_%$%e408531408864%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%hd408528408860%_))))
                                                (let ((_%$%lp-tl408533408869%_
                                                       (##cdr _%$%e408531408864%_))
                                                      (_%$%lp-hd408532408867%_
                                                       (##car _%$%e408531408864%_)))
                                                  (let ((__tmp414874
                                                         (cons _%$%lp-hd408532408867%_
                                                               _%$%init408534408862%_)))
                                                    (declare (not safe))
                                                    (_%$%loop408530408857%_
                                                     _%$%lp-tl408533408869%_
                                                     __tmp414874))))
                                              (let ((_%$%init408535408872%_
                                                     (reverse _%$%init408534408862%_)))
                                                (let ((_%$%g408471408874%_
                                                       _%$%init408535408872%_)
                                                      (_%$%g408472408875%_
                                                       _%$%hd408525408847%_)
                                                      (_%$%g408473408876%_
                                                       _%$%hd408516408823%_)
                                                      (_%$%g408474408877%_
                                                       _%$%formal408514408818%_)
                                                      (_%$%g408475408878%_
                                                       _%$%hd408495408769%_))
                                                  (if (and (let ()
                                                             (##fast-call
                                                              gxc#compile-free-identifier=?
                                                              _%$%g408475408878%_
                                                              _%$%g408472408875%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call
                          gxc#mutable-binding?
                          _%$%g408475408878%_))
                       '#f
                       (and (let ((__tmp414875
                                   (let ((__tmp414876
                                          (lambda (_%$%g408924408927%_
                                                   _%$%g408925408929%_)
                                            (cons _%$%g408924408927%_
                                                  _%$%g408925408929%_))))
                                     (##fast-call
                                      foldr__0
                                      __tmp414876
                                      '()
                                      _%$%g408474408877%_))))
                              (##fast-call
                               andmap__0
                               gx#identifier?
                               __tmp414875))
                            (##fx= (length (let ((__tmp414877
                                                  (lambda (_%$%g408931408934%_
                                                           _%$%g408932408936%_)
                                                    (cons _%$%g408931408934%_
                                                          _%$%g408932408936%_))))
                                             (##fast-call
                                              foldr__0
                                              __tmp414877
                                              '()
                                              _%$%g408474408877%_)))
                                   (length (let ((__tmp414878
                                                  (lambda (_%$%g408938408941%_
                                                           _%$%g408939408943%_)
                                                    (cons _%$%g408938408941%_
                                                          _%$%g408939408943%_))))
                                             (##fast-call
                                              foldr__0
                                              __tmp414878
                                              '()
                                              _%$%g408471408874%_)))))))
              (_%__kont414584414585%_
               _%$%g408471408874%_
               _%$%g408472408875%_
               _%$%g408473408876%_
               _%$%g408474408877%_
               _%$%g408475408878%_)
              (_%__kont414594414595%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                (let ()
                                  (declare (not safe))
                                  (_%$%loop408530408857%_
                                   _%$%target408527408852%_
                                   '())))
                              (_%__kont414594414595%_))))
                      (_%__kont414594414595%_))
                  (_%__kont414594414595%_))
              (_%__kont414594414595%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont414594414595%_))
                                          (_%__kont414594414595%_))
                                      (_%__kont414594414595%_))))
                              (_%__kont414594414595%_))))
                      (_%__kont414594414595%_))
                  (_%__kont414594414595%_))
              (_%__kont414594414595%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont414594414595%_))))
                                          (_%__kont414594414595%_)))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop408509408803%_
                         _%$%target408506408798%_
                         '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx414582414583%_))
                (let ((_%$%e408476408718%_
                       (let () (##fast-call gx#stx-e _%__stx414582414583%_))))
                  (let ((_%$%tl408478408723%_ (##cdr _%$%e408476408718%_))
                        (_%$%hd408477408721%_ (##car _%$%e408476408718%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl408478408723%_))
                        (let ((_%$%e408479408726%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl408478408723%_))))
                          (let ((_%$%tl408481408731%_
                                 (##cdr _%$%e408479408726%_))
                                (_%$%hd408480408729%_
                                 (##car _%$%e408479408726%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd408480408729%_))
                                (let ((_%$%e408482408734%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd408480408729%_))))
                                  (let ((_%$%tl408484408739%_
                                         (##cdr _%$%e408482408734%_))
                                        (_%$%hd408483408737%_
                                         (##car _%$%e408482408734%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd408483408737%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#letrec-values
                                               _%$%hd408483408737%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl408484408739%_))
                                                (let ((_%$%e408485408742%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl408484408739%_))))
                                                  (let ((_%$%tl408487408747%_
                                                         (##cdr _%$%e408485408742%_))
                                                        (_%$%hd408486408745%_
                                                         (##car _%$%e408485408742%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd408486408745%_))
                                                        (let ((_%$%e408488408750%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd408486408745%_))))
                  (let ((_%$%tl408490408755%_ (##cdr _%$%e408488408750%_))
                        (_%$%hd408489408753%_ (##car _%$%e408488408750%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd408489408753%_))
                        (let ((_%$%e408491408758%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd408489408753%_))))
                          (let ((_%$%tl408493408763%_
                                 (##cdr _%$%e408491408758%_))
                                (_%$%hd408492408761%_
                                 (##car _%$%e408491408758%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd408492408761%_))
                                (let ((_%$%e408494408766%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd408492408761%_))))
                                  (let ((_%$%tl408496408771%_
                                         (##cdr _%$%e408494408766%_))
                                        (_%$%hd408495408769%_
                                         (##car _%$%e408494408766%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl408496408771%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl408493408763%_))
                                            (let ((_%$%e408497408774%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl408493408763%_))))
                                              (let ((_%$%tl408499408779%_
                                                     (##cdr _%$%e408497408774%_))
                                                    (_%$%hd408498408777%_
                                                     (##car _%$%e408497408774%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd408498408777%_))
                                                    (let ((_%$%e408500408782%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd408498408777%_))))
                                                      (let ((_%$%tl408502408787%_
                                                             (##cdr _%$%e408500408782%_))
                                                            (_%$%hd408501408785%_
                                                             (##car _%$%e408500408782%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd408501408785%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#stx-eq?
                           '%#lambda
                           _%$%hd408501408785%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl408502408787%_))
                            (let ((_%$%e408503408790%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl408502408787%_))))
                              (let ((_%$%tl408505408795%_
                                     (##cdr _%$%e408503408790%_))
                                    (_%$%hd408504408793%_
                                     (##car _%$%e408503408790%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%hd408504408793%_))
                                    (let ((_%__splice414586414587%_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice->vector
                                              _%$%hd408504408793%_
                                              '0))))
                                      (let ((_%$%tl408508408800%_
                                             (##vector-ref
                                              _%__splice414586414587%_
                                              '1))
                                            (_%$%target408506408798%_
                                             (##vector-ref
                                              _%__splice414586414587%_
                                              '0)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl408508408800%_))
                                            (_%__match414673414674%_
                                             _%$%e408476408718%_
                                             _%$%hd408477408721%_
                                             _%$%tl408478408723%_
                                             _%$%e408479408726%_
                                             _%$%hd408480408729%_
                                             _%$%tl408481408731%_
                                             _%$%e408482408734%_
                                             _%$%hd408483408737%_
                                             _%$%tl408484408739%_
                                             _%$%e408485408742%_
                                             _%$%hd408486408745%_
                                             _%$%tl408487408747%_
                                             _%$%e408488408750%_
                                             _%$%hd408489408753%_
                                             _%$%tl408490408755%_
                                             _%$%e408491408758%_
                                             _%$%hd408492408761%_
                                             _%$%tl408493408763%_
                                             _%$%e408494408766%_
                                             _%$%hd408495408769%_
                                             _%$%tl408496408771%_
                                             _%$%e408497408774%_
                                             _%$%hd408498408777%_
                                             _%$%tl408499408779%_
                                             _%$%e408500408782%_
                                             _%$%hd408501408785%_
                                             _%$%tl408502408787%_
                                             _%$%e408503408790%_
                                             _%$%hd408504408793%_
                                             _%$%tl408505408795%_
                                             _%__splice414586414587%_
                                             _%$%target408506408798%_
                                             _%$%tl408508408800%_)
                                            (_%__kont414594414595%_))))
                                    (_%__kont414594414595%_))))
                            (_%__kont414594414595%_))
                        (_%__kont414594414595%_))
                    (_%__kont414594414595%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont414594414595%_))))
                                            (_%__kont414594414595%_))
                                        (_%__kont414594414595%_))))
                                (_%__kont414594414595%_))))
                        (_%__kont414594414595%_))))
                (_%__kont414594414595%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont414594414595%_))
                                            (_%__match414693414694%_
                                             _%$%e408476408718%_
                                             _%$%hd408477408721%_
                                             _%$%tl408478408723%_
                                             _%$%e408479408726%_
                                             _%$%hd408480408729%_
                                             _%$%tl408481408731%_
                                             _%$%e408482408734%_
                                             _%$%hd408483408737%_
                                             _%$%tl408484408739%_))
                                        (_%__kont414594414595%_))))
                                (_%__kont414594414595%_))))
                        (_%__kont414594414595%_))))
                (_%__kont414594414595%_))))))))
