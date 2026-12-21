(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#arithmetic-entry::t
    (let ((__tmp415522 (list))
          (__tmp415521
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#arithmetic-entry::t
       'arithmetic-entry
       __tmp415522
       '(operator minimum maximum domain direct guarded result obligation)
       __tmp415521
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
    (lambda (_%operator414926%_
             _%minimum414927%_
             _%maximum414928%_
             _%domain414929%_
             _%direct414930%_
             _%guarded414931%_
             _%result414932%_
             _%obligation414933%_)
      (let* ((_%operator414942%_ _%operator414926%_)
             (_%minimum414947%_ _%minimum414927%_)
             (_%maximum414950%_ _%maximum414928%_)
             (_%domain414953%_ _%domain414929%_)
             (_%direct414956%_ _%direct414930%_)
             (_%guarded414959%_ _%guarded414931%_)
             (_%result414962%_ _%result414932%_)
             (_%obligation414965%_ _%obligation414933%_))
        (##structure
         gxc#arithmetic-entry::t
         _%operator414942%_
         _%minimum414947%_
         _%maximum414950%_
         _%domain414953%_
         _%direct414956%_
         _%guarded414959%_
         _%result414962%_
         _%obligation414965%_))))
  (define gxc#make-arithmetic-entry
    (lambda (_%operator414838%_
             _%minimum414839%_
             _%maximum414840%_
             _%domain414841%_
             _%direct414842%_
             _%guarded414843%_
             _%result414844%_
             _%obligation414845%_)
      (let* ((_%operator414857%_
              (let ((_%val414854%_ _%operator414838%_))
                (if (symbol? _%val414854%_)
                    _%val414854%_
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
                         _%val414854%_))
                      '#!void))))
             (_%minimum414865%_
              (let ((_%val414862%_ _%minimum414839%_))
                (if (fixnum? _%val414862%_)
                    _%val414862%_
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
                         _%val414862%_))
                      '#!void))))
             (_%maximum414876%_
              (let ((_%val414868%_ _%maximum414840%_))
                (if (or (not _%val414868%_) (fixnum? _%val414868%_))
                    _%val414868%_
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
                         _%val414868%_))
                      '#!void))))
             (_%domain414882%_
              (let ((_%val414879%_ _%domain414841%_))
                (if (symbol? _%val414879%_)
                    _%val414879%_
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
                         _%val414879%_))
                      '#!void))))
             (_%direct414888%_
              (let ((_%val414885%_ _%direct414842%_))
                (if (symbol? _%val414885%_)
                    _%val414885%_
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
                         _%val414885%_))
                      '#!void))))
             (_%guarded414899%_
              (let ((_%val414891%_ _%guarded414843%_))
                (if (or (not _%val414891%_) (symbol? _%val414891%_))
                    _%val414891%_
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
                         _%val414891%_))
                      '#!void))))
             (_%result414905%_
              (let ((_%val414902%_ _%result414844%_))
                (if (symbol? _%val414902%_)
                    _%val414902%_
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
                         _%val414902%_))
                      '#!void))))
             (_%obligation414916%_
              (let ((_%val414908%_ _%obligation414845%_))
                (if (or (not _%val414908%_) (symbol? _%val414908%_))
                    _%val414908%_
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
                         _%val414908%_))
                      '#!void)))))
        (gxc#__make-arithmetic-entry
         _%operator414857%_
         _%minimum414865%_
         _%maximum414876%_
         _%domain414882%_
         _%direct414888%_
         _%guarded414899%_
         _%result414905%_
         _%obligation414916%_))))
  (define gxc#__arithmetic-entry-operator-set!
    (lambda (_%$obj414813%_ _%operator414814%_)
      (let* ((_%$obj414823%_ _%$obj414813%_)
             (_%operator414828%_ _%operator414814%_))
        (##unchecked-structure-set!
         _%$obj414823%_
         _%operator414828%_
         '1
         '#f
         '#f))))
  (define gxc#arithmetic-entry-operator-set!
    (lambda (_%$obj414781%_ _%operator414782%_)
      (let* ((_%$obj414795%_
              (let ((_%val414792%_ _%$obj414781%_))
                (if (##structure-direct-instance-of?
                     _%val414792%_
                     'gxc#arithmetic-entry::t)
                    _%val414792%_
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
                         _%val414792%_))
                      '#!void))))
             (_%operator414803%_
              (let ((_%val414800%_ _%operator414782%_))
                (if (symbol? _%val414800%_)
                    _%val414800%_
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
                         _%val414800%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-operator-set!
         _%$obj414795%_
         _%operator414803%_))))
  (define gxc#__arithmetic-entry-minimum-set!
    (lambda (_%$obj414756%_ _%minimum414757%_)
      (let* ((_%$obj414766%_ _%$obj414756%_)
             (_%minimum414771%_ _%minimum414757%_))
        (##unchecked-structure-set!
         _%$obj414766%_
         _%minimum414771%_
         '2
         '#f
         '#f))))
  (define gxc#arithmetic-entry-minimum-set!
    (lambda (_%$obj414724%_ _%minimum414725%_)
      (let* ((_%$obj414738%_
              (let ((_%val414735%_ _%$obj414724%_))
                (if (##structure-direct-instance-of?
                     _%val414735%_
                     'gxc#arithmetic-entry::t)
                    _%val414735%_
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
                         _%val414735%_))
                      '#!void))))
             (_%minimum414746%_
              (let ((_%val414743%_ _%minimum414725%_))
                (if (fixnum? _%val414743%_)
                    _%val414743%_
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
                         _%val414743%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-minimum-set!
         _%$obj414738%_
         _%minimum414746%_))))
  (define gxc#__arithmetic-entry-maximum-set!
    (lambda (_%$obj414699%_ _%maximum414700%_)
      (let* ((_%$obj414709%_ _%$obj414699%_)
             (_%maximum414714%_ _%maximum414700%_))
        (##unchecked-structure-set!
         _%$obj414709%_
         _%maximum414714%_
         '3
         '#f
         '#f))))
  (define gxc#arithmetic-entry-maximum-set!
    (lambda (_%$obj414662%_ _%maximum414663%_)
      (let* ((_%$obj414676%_
              (let ((_%val414673%_ _%$obj414662%_))
                (if (##structure-direct-instance-of?
                     _%val414673%_
                     'gxc#arithmetic-entry::t)
                    _%val414673%_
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
                         _%val414673%_))
                      '#!void))))
             (_%maximum414689%_
              (let ((_%val414681%_ _%maximum414663%_))
                (if (or (not _%val414681%_) (fixnum? _%val414681%_))
                    _%val414681%_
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
                         _%val414681%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-maximum-set!
         _%$obj414676%_
         _%maximum414689%_))))
  (define gxc#__arithmetic-entry-domain-set!
    (lambda (_%$obj414637%_ _%domain414638%_)
      (let* ((_%$obj414647%_ _%$obj414637%_)
             (_%domain414652%_ _%domain414638%_))
        (##unchecked-structure-set!
         _%$obj414647%_
         _%domain414652%_
         '4
         '#f
         '#f))))
  (define gxc#arithmetic-entry-domain-set!
    (lambda (_%$obj414605%_ _%domain414606%_)
      (let* ((_%$obj414619%_
              (let ((_%val414616%_ _%$obj414605%_))
                (if (##structure-direct-instance-of?
                     _%val414616%_
                     'gxc#arithmetic-entry::t)
                    _%val414616%_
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
                         _%val414616%_))
                      '#!void))))
             (_%domain414627%_
              (let ((_%val414624%_ _%domain414606%_))
                (if (symbol? _%val414624%_)
                    _%val414624%_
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
                         _%val414624%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-domain-set! _%$obj414619%_ _%domain414627%_))))
  (define gxc#__arithmetic-entry-direct-set!
    (lambda (_%$obj414580%_ _%direct414581%_)
      (let* ((_%$obj414590%_ _%$obj414580%_)
             (_%direct414595%_ _%direct414581%_))
        (##unchecked-structure-set!
         _%$obj414590%_
         _%direct414595%_
         '5
         '#f
         '#f))))
  (define gxc#arithmetic-entry-direct-set!
    (lambda (_%$obj414548%_ _%direct414549%_)
      (let* ((_%$obj414562%_
              (let ((_%val414559%_ _%$obj414548%_))
                (if (##structure-direct-instance-of?
                     _%val414559%_
                     'gxc#arithmetic-entry::t)
                    _%val414559%_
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
                         _%val414559%_))
                      '#!void))))
             (_%direct414570%_
              (let ((_%val414567%_ _%direct414549%_))
                (if (symbol? _%val414567%_)
                    _%val414567%_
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
                         _%val414567%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-direct-set! _%$obj414562%_ _%direct414570%_))))
  (define gxc#__arithmetic-entry-guarded-set!
    (lambda (_%$obj414523%_ _%guarded414524%_)
      (let* ((_%$obj414533%_ _%$obj414523%_)
             (_%guarded414538%_ _%guarded414524%_))
        (##unchecked-structure-set!
         _%$obj414533%_
         _%guarded414538%_
         '6
         '#f
         '#f))))
  (define gxc#arithmetic-entry-guarded-set!
    (lambda (_%$obj414486%_ _%guarded414487%_)
      (let* ((_%$obj414500%_
              (let ((_%val414497%_ _%$obj414486%_))
                (if (##structure-direct-instance-of?
                     _%val414497%_
                     'gxc#arithmetic-entry::t)
                    _%val414497%_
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
                         _%val414497%_))
                      '#!void))))
             (_%guarded414513%_
              (let ((_%val414505%_ _%guarded414487%_))
                (if (or (not _%val414505%_) (symbol? _%val414505%_))
                    _%val414505%_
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
                         _%val414505%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-guarded-set!
         _%$obj414500%_
         _%guarded414513%_))))
  (define gxc#__arithmetic-entry-result-set!
    (lambda (_%$obj414461%_ _%result414462%_)
      (let* ((_%$obj414471%_ _%$obj414461%_)
             (_%result414476%_ _%result414462%_))
        (##unchecked-structure-set!
         _%$obj414471%_
         _%result414476%_
         '7
         '#f
         '#f))))
  (define gxc#arithmetic-entry-result-set!
    (lambda (_%$obj414429%_ _%result414430%_)
      (let* ((_%$obj414443%_
              (let ((_%val414440%_ _%$obj414429%_))
                (if (##structure-direct-instance-of?
                     _%val414440%_
                     'gxc#arithmetic-entry::t)
                    _%val414440%_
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
                         _%val414440%_))
                      '#!void))))
             (_%result414451%_
              (let ((_%val414448%_ _%result414430%_))
                (if (symbol? _%val414448%_)
                    _%val414448%_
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
                         _%val414448%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-result-set! _%$obj414443%_ _%result414451%_))))
  (define gxc#__arithmetic-entry-obligation-set!
    (lambda (_%$obj414404%_ _%obligation414405%_)
      (let* ((_%$obj414414%_ _%$obj414404%_)
             (_%obligation414419%_ _%obligation414405%_))
        (##unchecked-structure-set!
         _%$obj414414%_
         _%obligation414419%_
         '8
         '#f
         '#f))))
  (define gxc#arithmetic-entry-obligation-set!
    (lambda (_%$obj414366%_ _%obligation414368%_)
      (let* ((_%$obj414381%_
              (let ((_%val414378%_ _%$obj414366%_))
                (if (##structure-direct-instance-of?
                     _%val414378%_
                     'gxc#arithmetic-entry::t)
                    _%val414378%_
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
                         _%val414378%_))
                      '#!void))))
             (_%obligation414394%_
              (let ((_%val414386%_ _%obligation414368%_))
                (if (or (not _%val414386%_) (symbol? _%val414386%_))
                    _%val414386%_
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
                         _%val414386%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-obligation-set!
         _%$obj414381%_
         _%obligation414394%_))))
  (define gxc#arithmetic-table::t
    (let ((__tmp415524 (list))
          (__tmp415523
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#arithmetic-table::t
       'arithmetic-table
       __tmp415524
       '(calls results domains)
       __tmp415523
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
    (lambda (_%calls414340%_ _%results414341%_ _%domains414342%_)
      (let* ((_%calls414351%_ _%calls414340%_)
             (_%results414356%_ _%results414341%_))
        (##structure
         gxc#arithmetic-table::t
         _%calls414351%_
         _%results414356%_
         _%domains414342%_))))
  (define gxc#make-arithmetic-table
    (lambda (_%calls414313%_ _%results414314%_ _%domains414315%_)
      (let* ((_%calls414325%_
              (let ((_g415508_ _%calls414313%_))
                (if (##structure-direct-instance-of? _g415508_ 'HashTable::t)
                    _g415508_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g415508_)))))
             (_%results414330%_
              (let ((_g415509_ _%results414314%_))
                (if (##structure-direct-instance-of? _g415509_ 'HashTable::t)
                    _g415509_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g415509_))))))
        (gxc#__make-arithmetic-table
         _%calls414325%_
         _%results414330%_
         _%domains414315%_))))
  (define gxc#__arithmetic-table-calls-set!
    (lambda (_%$obj414288%_ _%calls414289%_)
      (let* ((_%$obj414298%_ _%$obj414288%_) (_%calls414303%_ _%calls414289%_))
        (##unchecked-structure-set!
         _%$obj414298%_
         _%calls414303%_
         '1
         '#f
         '#f))))
  (define gxc#arithmetic-table-calls-set!
    (lambda (_%$obj414259%_ _%calls414260%_)
      (let* ((_%$obj414273%_
              (let ((_%val414270%_ _%$obj414259%_))
                (if (##structure-direct-instance-of?
                     _%val414270%_
                     'gxc#arithmetic-table::t)
                    _%val414270%_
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
                         _%val414270%_))
                      '#!void))))
             (_%calls414278%_
              (let ((_g415510_ _%calls414260%_))
                (if (##structure-direct-instance-of? _g415510_ 'HashTable::t)
                    _g415510_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g415510_))))))
        (gxc#__arithmetic-table-calls-set! _%$obj414273%_ _%calls414278%_))))
  (define gxc#__arithmetic-table-results-set!
    (lambda (_%$obj414234%_ _%results414235%_)
      (let* ((_%$obj414244%_ _%$obj414234%_)
             (_%results414249%_ _%results414235%_))
        (##unchecked-structure-set!
         _%$obj414244%_
         _%results414249%_
         '2
         '#f
         '#f))))
  (define gxc#arithmetic-table-results-set!
    (lambda (_%$obj414204%_ _%results414206%_)
      (let* ((_%$obj414219%_
              (let ((_%val414216%_ _%$obj414204%_))
                (if (##structure-direct-instance-of?
                     _%val414216%_
                     'gxc#arithmetic-table::t)
                    _%val414216%_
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
                         _%val414216%_))
                      '#!void))))
             (_%results414224%_
              (let ((_g415511_ _%results414206%_))
                (if (##structure-direct-instance-of? _g415511_ 'HashTable::t)
                    _g415511_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g415511_))))))
        (gxc#__arithmetic-table-results-set!
         _%$obj414219%_
         _%results414224%_))))
  (define gxc#arithmetic-loop::t
    (let ((__tmp415526 (list))
          (__tmp415525
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#arithmetic-loop::t
       'arithmetic-loop
       __tmp415526
       '(id assertions)
       __tmp415525
       '#f)))
  (define gxc#arithmetic-loop?
    (let () (##fast-call __make-class-predicate gxc#arithmetic-loop::t)))
  (define gxc#make-arithmetic-loop
    (lambda _%$args414201%_
      (##apply make-instance gxc#arithmetic-loop::t _%$args414201%_)))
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
    (let ((__tmp415528 (list gxc#::basic-xform::t))
          (__tmp415527 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::arithmetic::t
       '::arithmetic
       __tmp415528
       '(table rules predicates facts loops)
       __tmp415527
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
    (lambda (_%@@keywords414136%_
             _%$%table414129414137%_
             _%$%rules414130414139%_
             _%$%predicates414131414141%_
             _%$%facts414132414143%_
             _%$%loops414133414145%_)
      (let* ((_%table414148%_
              (if (eq? _%$%table414129414137%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table414129414137%_))
             (_%rules414150%_
              (if (eq? _%$%rules414130414139%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rules:))
                  _%$%rules414130414139%_))
             (_%predicates414152%_
              (if (eq? _%$%predicates414131414141%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'predicates:))
                  _%$%predicates414131414141%_))
             (_%facts414154%_
              (if (eq? _%$%facts414132414143%_ absent-value)
                  '()
                  _%$%facts414132414143%_))
             (_%loops414156%_
              (if (eq? _%$%loops414133414145%_ absent-value)
                  '()
                  _%$%loops414133414145%_))
             (_%table414170%_ _%table414148%_)
             (_%rules414175%_ _%rules414150%_)
             (_%predicates414178%_ _%predicates414152%_))
        (##structure
         gxc#::arithmetic::t
         _%table414170%_
         _%rules414175%_
         _%predicates414178%_
         _%facts414154%_
         _%loops414156%_))))
  (define gxc#__make-::arithmetic__@
    (letrec ((_g415534_
              (lambda (_g415535_
                       #!optional
                       (_g415537_ '#!missing-argument)
                       #!rest
                       _g415536_)
                (if (##vector? _g415535_)
                    (let _g415538_ ((_g415540_ _g415537_) (_g415541_ #f))
                      (cond ((##not (##pair? _g415540_))
                             (##apply gxc#__make-::arithmetic__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g415537_))
                            ((##keyword? (##car _g415540_))
                             (let _g415539_ ((_g415540_ _g415540_)
                                             (_g415529_ absent-value)
                                             (_g415530_ absent-value)
                                             (_g415531_ absent-value)
                                             (_g415532_ absent-value)
                                             (_g415533_ absent-value))
                               (if (##pair? _g415540_)
                                   (let ((_g415542_ (##car _g415540_))
                                         (_g415543_ (##cdr _g415540_)))
                                     (cond ((##not (##pair? _g415543_))
                                            (##apply keyword-dispatch
                                                     _g415535_
                                                     _g415534_
                                                     _g415537_))
                                           ((and (##eq? _g415542_ 'table:)
                                                 (##eq? _g415529_
                                                        absent-value))
                                            (_g415539_
                                             (##cdr _g415543_)
                                             (##car _g415543_)
                                             _g415530_
                                             _g415531_
                                             _g415532_
                                             _g415533_))
                                           ((and (##eq? _g415542_ 'rules:)
                                                 (##eq? _g415530_
                                                        absent-value))
                                            (_g415539_
                                             (##cdr _g415543_)
                                             _g415529_
                                             (##car _g415543_)
                                             _g415531_
                                             _g415532_
                                             _g415533_))
                                           ((and (##eq? _g415542_ 'predicates:)
                                                 (##eq? _g415531_
                                                        absent-value))
                                            (_g415539_
                                             (##cdr _g415543_)
                                             _g415529_
                                             _g415530_
                                             (##car _g415543_)
                                             _g415532_
                                             _g415533_))
                                           ((and (##eq? _g415542_ 'facts:)
                                                 (##eq? _g415532_
                                                        absent-value))
                                            (_g415539_
                                             (##cdr _g415543_)
                                             _g415529_
                                             _g415530_
                                             _g415531_
                                             (##car _g415543_)
                                             _g415533_))
                                           ((and (##eq? _g415542_ 'loops:)
                                                 (##eq? _g415533_
                                                        absent-value))
                                            (_g415539_
                                             (##cdr _g415543_)
                                             _g415529_
                                             _g415530_
                                             _g415531_
                                             _g415532_
                                             (##car _g415543_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g415535_
                                                     _g415534_
                                                     _g415537_))))
                                   (if _g415541_
                                       (begin
                                         (##set-cdr! _g415541_ '())
                                         (##apply gxc#__make-::arithmetic__%
                                                  #f
                                                  _g415529_
                                                  _g415530_
                                                  _g415531_
                                                  _g415532_
                                                  _g415533_
                                                  _g415537_))
                                       (gxc#__make-::arithmetic__%
                                        #f
                                        _g415529_
                                        _g415530_
                                        _g415531_
                                        _g415532_
                                        _g415533_)))))
                            ((or (##eq? (##car _g415540_) '#!key)
                                 (##eq? (##car _g415540_) '#!rest))
                             (##apply keyword-dispatch
                                      _g415535_
                                      _g415534_
                                      _g415537_))
                            (else (_g415538_ (##cdr _g415540_) _g415540_))))
                    (##apply gxc#__make-::arithmetic__%
                             _g415535_
                             (symbolic-table-ref
                              _g415535_
                              'table:
                              absent-value)
                             (symbolic-table-ref
                              _g415535_
                              'rules:
                              absent-value)
                             (symbolic-table-ref
                              _g415535_
                              'predicates:
                              absent-value)
                             (symbolic-table-ref
                              _g415535_
                              'facts:
                              absent-value)
                             (symbolic-table-ref
                              _g415535_
                              'loops:
                              absent-value)
                             (if (##eq? _g415537_ '#!missing-argument)
                                 _g415536_
                                 (##cons _g415537_ _g415536_)))))))
      _g415534_))
  (define gxc#__make-::arithmetic
    (lambda _%$%args414134414198%_
      (gxc#__make-::arithmetic__@
       '#(facts: rules: loops: predicates: table:)
       _%$%args414134414198%_)))
  (define gxc#make-::arithmetic__%
    (lambda (_%@@keywords414055%_
             _%$%table414048414056%_
             _%$%rules414049414058%_
             _%$%predicates414050414060%_
             _%$%facts414051414062%_
             _%$%loops414052414064%_)
      (let* ((_%table414067%_
              (if (eq? _%$%table414048414056%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table414048414056%_))
             (_%rules414069%_
              (if (eq? _%$%rules414049414058%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rules:))
                  _%$%rules414049414058%_))
             (_%predicates414071%_
              (if (eq? _%$%predicates414050414060%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'predicates:))
                  _%$%predicates414050414060%_))
             (_%facts414073%_
              (if (eq? _%$%facts414051414062%_ absent-value)
                  '()
                  _%$%facts414051414062%_))
             (_%loops414076%_
              (if (eq? _%$%loops414052414064%_ absent-value)
                  '()
                  _%$%loops414052414064%_))
             (_%table414094%_
              (let ((_%val414091%_ _%table414067%_))
                (if (##structure-direct-instance-of?
                     _%val414091%_
                     'gxc#arithmetic-table::t)
                    _%val414091%_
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
                         _%val414091%_))
                      '#!void))))
             (_%rules414099%_
              (let ((_g415514_ _%rules414069%_))
                (if (##structure-direct-instance-of? _g415514_ 'HashTable::t)
                    _g415514_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g415514_)))))
             (_%predicates414105%_
              (let ((_%val414102%_ _%predicates414071%_))
                (if (procedure? _%val414102%_)
                    _%val414102%_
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
                         _%val414102%_))
                      '#!void)))))
        (gxc#__make-::arithmetic__%
         '#f
         _%table414094%_
         _%rules414099%_
         _%predicates414105%_
         _%facts414073%_
         _%loops414076%_))))
  (define gxc#make-::arithmetic__@
    (letrec ((_g415549_
              (lambda (_g415550_
                       #!optional
                       (_g415552_ '#!missing-argument)
                       #!rest
                       _g415551_)
                (if (##vector? _g415550_)
                    (let _g415553_ ((_g415555_ _g415552_) (_g415556_ #f))
                      (cond ((##not (##pair? _g415555_))
                             (##apply gxc#make-::arithmetic__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g415552_))
                            ((##keyword? (##car _g415555_))
                             (let _g415554_ ((_g415555_ _g415555_)
                                             (_g415544_ absent-value)
                                             (_g415545_ absent-value)
                                             (_g415546_ absent-value)
                                             (_g415547_ absent-value)
                                             (_g415548_ absent-value))
                               (if (##pair? _g415555_)
                                   (let ((_g415557_ (##car _g415555_))
                                         (_g415558_ (##cdr _g415555_)))
                                     (cond ((##not (##pair? _g415558_))
                                            (##apply keyword-dispatch
                                                     _g415550_
                                                     _g415549_
                                                     _g415552_))
                                           ((and (##eq? _g415557_ 'table:)
                                                 (##eq? _g415544_
                                                        absent-value))
                                            (_g415554_
                                             (##cdr _g415558_)
                                             (##car _g415558_)
                                             _g415545_
                                             _g415546_
                                             _g415547_
                                             _g415548_))
                                           ((and (##eq? _g415557_ 'rules:)
                                                 (##eq? _g415545_
                                                        absent-value))
                                            (_g415554_
                                             (##cdr _g415558_)
                                             _g415544_
                                             (##car _g415558_)
                                             _g415546_
                                             _g415547_
                                             _g415548_))
                                           ((and (##eq? _g415557_ 'predicates:)
                                                 (##eq? _g415546_
                                                        absent-value))
                                            (_g415554_
                                             (##cdr _g415558_)
                                             _g415544_
                                             _g415545_
                                             (##car _g415558_)
                                             _g415547_
                                             _g415548_))
                                           ((and (##eq? _g415557_ 'facts:)
                                                 (##eq? _g415547_
                                                        absent-value))
                                            (_g415554_
                                             (##cdr _g415558_)
                                             _g415544_
                                             _g415545_
                                             _g415546_
                                             (##car _g415558_)
                                             _g415548_))
                                           ((and (##eq? _g415557_ 'loops:)
                                                 (##eq? _g415548_
                                                        absent-value))
                                            (_g415554_
                                             (##cdr _g415558_)
                                             _g415544_
                                             _g415545_
                                             _g415546_
                                             _g415547_
                                             (##car _g415558_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g415550_
                                                     _g415549_
                                                     _g415552_))))
                                   (if _g415556_
                                       (begin
                                         (##set-cdr! _g415556_ '())
                                         (##apply gxc#make-::arithmetic__%
                                                  #f
                                                  _g415544_
                                                  _g415545_
                                                  _g415546_
                                                  _g415547_
                                                  _g415548_
                                                  _g415552_))
                                       (gxc#make-::arithmetic__%
                                        #f
                                        _g415544_
                                        _g415545_
                                        _g415546_
                                        _g415547_
                                        _g415548_)))))
                            ((or (##eq? (##car _g415555_) '#!key)
                                 (##eq? (##car _g415555_) '#!rest))
                             (##apply keyword-dispatch
                                      _g415550_
                                      _g415549_
                                      _g415552_))
                            (else (_g415553_ (##cdr _g415555_) _g415555_))))
                    (##apply gxc#make-::arithmetic__%
                             _g415550_
                             (symbolic-table-ref
                              _g415550_
                              'table:
                              absent-value)
                             (symbolic-table-ref
                              _g415550_
                              'rules:
                              absent-value)
                             (symbolic-table-ref
                              _g415550_
                              'predicates:
                              absent-value)
                             (symbolic-table-ref
                              _g415550_
                              'facts:
                              absent-value)
                             (symbolic-table-ref
                              _g415550_
                              'loops:
                              absent-value)
                             (if (##eq? _g415552_ '#!missing-argument)
                                 _g415551_
                                 (##cons _g415552_ _g415551_)))))))
      _g415549_))
  (define gxc#make-::arithmetic
    (lambda _%$%args414053414125%_
      (gxc#make-::arithmetic__@
       '#(facts: rules: loops: predicates: table:)
       _%$%args414053414125%_)))
  (define gxc#__::arithmetic-table-set!
    (lambda (_%$obj414022%_ _%table414023%_)
      (let* ((_%$obj414032%_ _%$obj414022%_) (_%table414037%_ _%table414023%_))
        (##unchecked-structure-set!
         _%$obj414032%_
         _%table414037%_
         '1
         '#f
         '#f))))
  (define gxc#::arithmetic-table-set!
    (lambda (_%$obj413990%_ _%table413991%_)
      (let* ((_%$obj414004%_
              (let ((_%val414001%_ _%$obj413990%_))
                (if (##structure-direct-instance-of?
                     _%val414001%_
                     'gxc#::arithmetic::t)
                    _%val414001%_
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
                         _%val414001%_))
                      '#!void))))
             (_%table414012%_
              (let ((_%val414009%_ _%table413991%_))
                (if (##structure-direct-instance-of?
                     _%val414009%_
                     'gxc#arithmetic-table::t)
                    _%val414009%_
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
                         _%val414009%_))
                      '#!void)))))
        (gxc#__::arithmetic-table-set! _%$obj414004%_ _%table414012%_))))
  (define gxc#__::arithmetic-rules-set!
    (lambda (_%$obj413965%_ _%rules413966%_)
      (let* ((_%$obj413975%_ _%$obj413965%_) (_%rules413980%_ _%rules413966%_))
        (##unchecked-structure-set!
         _%$obj413975%_
         _%rules413980%_
         '2
         '#f
         '#f))))
  (define gxc#::arithmetic-rules-set!
    (lambda (_%$obj413936%_ _%rules413937%_)
      (let* ((_%$obj413950%_
              (let ((_%val413947%_ _%$obj413936%_))
                (if (##structure-direct-instance-of?
                     _%val413947%_
                     'gxc#::arithmetic::t)
                    _%val413947%_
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
                         _%val413947%_))
                      '#!void))))
             (_%rules413955%_
              (let ((_g415515_ _%rules413937%_))
                (if (##structure-direct-instance-of? _g415515_ 'HashTable::t)
                    _g415515_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g415515_))))))
        (gxc#__::arithmetic-rules-set! _%$obj413950%_ _%rules413955%_))))
  (define gxc#__::arithmetic-predicates-set!
    (lambda (_%$obj413911%_ _%predicates413912%_)
      (let* ((_%$obj413921%_ _%$obj413911%_)
             (_%predicates413926%_ _%predicates413912%_))
        (##unchecked-structure-set!
         _%$obj413921%_
         _%predicates413926%_
         '3
         '#f
         '#f))))
  (define gxc#::arithmetic-predicates-set!
    (lambda (_%$obj413878%_ _%predicates413880%_)
      (let* ((_%$obj413893%_
              (let ((_%val413890%_ _%$obj413878%_))
                (if (##structure-direct-instance-of?
                     _%val413890%_
                     'gxc#::arithmetic::t)
                    _%val413890%_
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
                         _%val413890%_))
                      '#!void))))
             (_%predicates413901%_
              (let ((_%val413898%_ _%predicates413880%_))
                (if (procedure? _%val413898%_)
                    _%val413898%_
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
                         _%val413898%_))
                      '#!void)))))
        (gxc#__::arithmetic-predicates-set!
         _%$obj413893%_
         _%predicates413901%_))))
  (define gxc#::arithmetic-bind-methods!
    (let ((__tmp415559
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
      (##fast-call make-atomic-promise __tmp415559)))
  (define gxc#__apply-arithmetic__%
    (lambda (_%@@keywords413780%_
             _%$%table413775413781%_
             _%$%rules413776413782%_
             _%$%predicates413777413783%_
             _%stx413784%_)
      (let* ((_%table413786%_
              (if (eq? _%$%table413775413781%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table413775413781%_))
             (_%rules413788%_
              (if (eq? _%$%rules413776413782%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rules:))
                  _%$%rules413776413782%_))
             (_%predicates413790%_
              (if (eq? _%$%predicates413777413783%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'predicates:))
                  _%$%predicates413777413783%_))
             (_%table413802%_ _%table413786%_)
             (_%rules413807%_ _%rules413788%_)
             (_%predicates413810%_ _%predicates413790%_))
        (force gxc#::arithmetic-bind-methods!)
        (let* ((_%self413859%_
                (let* ((_%table413820%_ _%table413802%_)
                       (_%rules413823%_ _%rules413807%_)
                       (_%predicates413826%_ _%predicates413810%_)
                       (_%facts413829%_ '())
                       (_%loops413832%_ '())
                       (_%table413839%_
                        (let ((_%val413836%_ _%table413820%_)) _%val413836%_))
                       (_%rules413849%_ _%rules413823%_)
                       (_%predicates413855%_
                        (let ((_%val413852%_ _%predicates413826%_))
                          _%val413852%_)))
                  (gxc#__make-::arithmetic__%
                   '#f
                   _%table413839%_
                   _%rules413849%_
                   _%predicates413855%_
                   _%facts413829%_
                   _%loops413832%_)))
               (__tmp415560
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self413859%_
                     _%stx413784%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp415560
           gxc#current-compile-method
           _%self413859%_)))))
  (define gxc#__apply-arithmetic__@
    (letrec ((_g415564_
              (lambda (_g415565_
                       #!optional
                       (_g415567_ '#!missing-argument)
                       #!rest
                       _g415566_)
                (if (##vector? _g415565_)
                    (let _g415568_ ((_g415570_ _g415567_) (_g415571_ #f))
                      (cond ((##not (##pair? _g415570_))
                             (##apply gxc#__apply-arithmetic__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g415567_))
                            ((##keyword? (##car _g415570_))
                             (let _g415569_ ((_g415570_ _g415570_)
                                             (_g415561_ absent-value)
                                             (_g415562_ absent-value)
                                             (_g415563_ absent-value))
                               (if (##pair? _g415570_)
                                   (let ((_g415572_ (##car _g415570_))
                                         (_g415573_ (##cdr _g415570_)))
                                     (cond ((##not (##pair? _g415573_))
                                            (##apply keyword-dispatch
                                                     _g415565_
                                                     _g415564_
                                                     _g415567_))
                                           ((and (##eq? _g415572_ 'table:)
                                                 (##eq? _g415561_
                                                        absent-value))
                                            (_g415569_
                                             (##cdr _g415573_)
                                             (##car _g415573_)
                                             _g415562_
                                             _g415563_))
                                           ((and (##eq? _g415572_ 'rules:)
                                                 (##eq? _g415562_
                                                        absent-value))
                                            (_g415569_
                                             (##cdr _g415573_)
                                             _g415561_
                                             (##car _g415573_)
                                             _g415563_))
                                           ((and (##eq? _g415572_ 'predicates:)
                                                 (##eq? _g415563_
                                                        absent-value))
                                            (_g415569_
                                             (##cdr _g415573_)
                                             _g415561_
                                             _g415562_
                                             (##car _g415573_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g415565_
                                                     _g415564_
                                                     _g415567_))))
                                   (if _g415571_
                                       (begin
                                         (##set-cdr! _g415571_ '())
                                         (##apply gxc#__apply-arithmetic__%
                                                  #f
                                                  _g415561_
                                                  _g415562_
                                                  _g415563_
                                                  _g415567_))
                                       (gxc#__apply-arithmetic__%
                                        #f
                                        _g415561_
                                        _g415562_
                                        _g415563_)))))
                            ((or (##eq? (##car _g415570_) '#!key)
                                 (##eq? (##car _g415570_) '#!rest))
                             (##apply keyword-dispatch
                                      _g415565_
                                      _g415564_
                                      _g415567_))
                            (else (_g415568_ (##cdr _g415570_) _g415570_))))
                    (##apply gxc#__apply-arithmetic__%
                             _g415565_
                             (symbolic-table-ref
                              _g415565_
                              'table:
                              absent-value)
                             (symbolic-table-ref
                              _g415565_
                              'rules:
                              absent-value)
                             (symbolic-table-ref
                              _g415565_
                              'predicates:
                              absent-value)
                             (if (##eq? _g415567_ '#!missing-argument)
                                 _g415566_
                                 (##cons _g415567_ _g415566_)))))))
      _g415564_))
  (define gxc#__apply-arithmetic
    (lambda _%$%args413778413874%_
      (gxc#__apply-arithmetic__@
       '#(#f table: #f #f rules: predicates:)
       _%$%args413778413874%_)))
  (define gxc#apply-arithmetic__%
    (lambda (_%@@keywords413714%_
             _%$%table413709413715%_
             _%$%rules413710413716%_
             _%$%predicates413711413717%_
             _%stx413718%_)
      (let* ((_%table413721%_
              (if (eq? _%$%table413709413715%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table413709413715%_))
             (_%rules413723%_
              (if (eq? _%$%rules413710413716%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rules:))
                  _%$%rules413710413716%_))
             (_%predicates413725%_
              (if (eq? _%$%predicates413711413717%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'predicates:))
                  _%$%predicates413711413717%_))
             (_%table413740%_
              (let ((_%val413737%_ _%table413721%_))
                (if (##structure-direct-instance-of?
                     _%val413737%_
                     'gxc#arithmetic-table::t)
                    _%val413737%_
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
                         _%val413737%_))
                      '#!void))))
             (_%rules413745%_
              (let ((_g415516_ _%rules413723%_))
                (if (##structure-direct-instance-of? _g415516_ 'HashTable::t)
                    _g415516_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g415516_)))))
             (_%predicates413751%_
              (let ((_%val413748%_ _%predicates413725%_))
                (if (procedure? _%val413748%_)
                    _%val413748%_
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
                         _%val413748%_))
                      '#!void)))))
        (gxc#__apply-arithmetic__%
         '#f
         _%table413740%_
         _%rules413745%_
         _%predicates413751%_
         _%stx413718%_))))
  (define gxc#apply-arithmetic__@
    (letrec ((_g415577_
              (lambda (_g415578_
                       #!optional
                       (_g415580_ '#!missing-argument)
                       #!rest
                       _g415579_)
                (if (##vector? _g415578_)
                    (let _g415581_ ((_g415583_ _g415580_) (_g415584_ #f))
                      (cond ((##not (##pair? _g415583_))
                             (##apply gxc#apply-arithmetic__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g415580_))
                            ((##keyword? (##car _g415583_))
                             (let _g415582_ ((_g415583_ _g415583_)
                                             (_g415574_ absent-value)
                                             (_g415575_ absent-value)
                                             (_g415576_ absent-value))
                               (if (##pair? _g415583_)
                                   (let ((_g415585_ (##car _g415583_))
                                         (_g415586_ (##cdr _g415583_)))
                                     (cond ((##not (##pair? _g415586_))
                                            (##apply keyword-dispatch
                                                     _g415578_
                                                     _g415577_
                                                     _g415580_))
                                           ((and (##eq? _g415585_ 'table:)
                                                 (##eq? _g415574_
                                                        absent-value))
                                            (_g415582_
                                             (##cdr _g415586_)
                                             (##car _g415586_)
                                             _g415575_
                                             _g415576_))
                                           ((and (##eq? _g415585_ 'rules:)
                                                 (##eq? _g415575_
                                                        absent-value))
                                            (_g415582_
                                             (##cdr _g415586_)
                                             _g415574_
                                             (##car _g415586_)
                                             _g415576_))
                                           ((and (##eq? _g415585_ 'predicates:)
                                                 (##eq? _g415576_
                                                        absent-value))
                                            (_g415582_
                                             (##cdr _g415586_)
                                             _g415574_
                                             _g415575_
                                             (##car _g415586_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g415578_
                                                     _g415577_
                                                     _g415580_))))
                                   (if _g415584_
                                       (begin
                                         (##set-cdr! _g415584_ '())
                                         (##apply gxc#apply-arithmetic__%
                                                  #f
                                                  _g415574_
                                                  _g415575_
                                                  _g415576_
                                                  _g415580_))
                                       (gxc#apply-arithmetic__%
                                        #f
                                        _g415574_
                                        _g415575_
                                        _g415576_)))))
                            ((or (##eq? (##car _g415583_) '#!key)
                                 (##eq? (##car _g415583_) '#!rest))
                             (##apply keyword-dispatch
                                      _g415578_
                                      _g415577_
                                      _g415580_))
                            (else (_g415581_ (##cdr _g415583_) _g415583_))))
                    (##apply gxc#apply-arithmetic__%
                             _g415578_
                             (symbolic-table-ref
                              _g415578_
                              'table:
                              absent-value)
                             (symbolic-table-ref
                              _g415578_
                              'rules:
                              absent-value)
                             (symbolic-table-ref
                              _g415578_
                              'predicates:
                              absent-value)
                             (if (##eq? _g415580_ '#!missing-argument)
                                 _g415579_
                                 (##cons _g415580_ _g415579_)))))))
      _g415577_))
  (define gxc#apply-arithmetic
    (lambda _%$%args413712413771%_
      (gxc#apply-arithmetic__@
       '#(#f table: #f #f rules: predicates:)
       _%$%args413712413771%_)))
  (define gxc#__make-arithmetic-context
    (lambda (_%rules413021%_ _%predicates413022%_)
      (let ((_%rules413031%_ _%rules413021%_))
        (let ((_%calls413043%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%results413044%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%domains413045%_ '()))
          (for-each
           (lambda (_%rule413047%_)
             (let* ((_%$%rule413048413078%_ _%rule413047%_)
                    (_%$%else413050413086%_ (lambda () '#!void))
                    (_%$%K413052413312%_
                     (lambda (_%obligation413089%_
                              _%result413090%_
                              _%guarded413091%_
                              _%direct413092%_
                              _%domain413093%_
                              _%maximum413094%_
                              _%minimum413095%_
                              _%name413096%_)
                       (let* ((_%h413112%_ _%calls413043%_)
                              (_%key413115%_ _%name413096%_)
                              (_%update413224%_
                               (lambda (_%$%g413117413119%_)
                                 (cons (let* ((_%operator413122%_
                                               _%name413096%_)
                                              (_%minimum413125%_
                                               _%minimum413095%_)
                                              (_%maximum413128%_
                                               _%maximum413094%_)
                                              (_%domain413131%_
                                               _%domain413093%_)
                                              (_%direct413134%_
                                               _%direct413092%_)
                                              (_%guarded413137%_
                                               _%guarded413091%_)
                                              (_%result413140%_
                                               _%result413090%_)
                                              (_%obligation413143%_
                                               _%obligation413089%_)
                                              (_%operator413150%_
                                               (let ((_%val413147%_
                                                      _%operator413122%_))
                                                 (if (symbol? _%val413147%_)
                                                     _%val413147%_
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
                                                          _%val413147%_))
                                                       '#!void))))
                                              (_%minimum413169%_
                                               (let ((_%val413166%_
                                                      _%minimum413125%_))
                                                 (if (fixnum? _%val413166%_)
                                                     _%val413166%_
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
                                                          _%val413166%_))
                                                       '#!void))))
                                              (_%maximum413180%_
                                               (let ((_%val413172%_
                                                      _%maximum413128%_))
                                                 (if (or (not _%val413172%_)
                                                         (fixnum? _%val413172%_))
                                                     _%val413172%_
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
                  _%val413172%_))
               '#!void))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%domain413186%_
                                               (let ((_%val413183%_
                                                      _%domain413131%_))
                                                 (if (symbol? _%val413183%_)
                                                     _%val413183%_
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
                                                          _%val413183%_))
                                                       '#!void))))
                                              (_%direct413192%_
                                               (let ((_%val413189%_
                                                      _%direct413134%_))
                                                 (if (symbol? _%val413189%_)
                                                     _%val413189%_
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
                                                          _%val413189%_))
                                                       '#!void))))
                                              (_%guarded413203%_
                                               (let ((_%val413195%_
                                                      _%guarded413137%_))
                                                 (if (or (not _%val413195%_)
                                                         (symbol? _%val413195%_))
                                                     _%val413195%_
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
                  _%val413195%_))
               '#!void))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%result413209%_
                                               (let ((_%val413206%_
                                                      _%result413140%_))
                                                 (if (symbol? _%val413206%_)
                                                     _%val413206%_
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
                                                          _%val413206%_))
                                                       '#!void))))
                                              (_%obligation413220%_
                                               (let ((_%val413212%_
                                                      _%obligation413143%_))
                                                 (if (or (not _%val413212%_)
                                                         (symbol? _%val413212%_))
                                                     _%val413212%_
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
                  _%val413212%_))
               '#!void)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (gxc#__make-arithmetic-entry
                                          _%operator413150%_
                                          _%minimum413169%_
                                          _%maximum413180%_
                                          _%domain413186%_
                                          _%direct413192%_
                                          _%guarded413203%_
                                          _%result413209%_
                                          _%obligation413220%_))
                                       _%$%g413117413119%_)))
                              (_%default413227%_ '())
                              (_%key413249%_
                               (let ((_%owner413241%_ _%h413112%_)
                                     (_%candidate413243%_ _%key413115%_))
                                 _%candidate413243%_))
                              (_%update413265%_
                               (let ((_%owner413251%_ _%h413112%_)
                                     (_%candidate413253%_ _%update413224%_))
                                 _%candidate413253%_)))
                         (##fast-call
                          __hash-update!__case1
                          _%h413112%_
                          _%key413249%_
                          _%update413265%_
                          _%default413227%_))
                       (let* ((_%h413272%_ _%results413044%_)
                              (_%key413275%_ _%direct413092%_)
                              (_%value413278%_ _%result413090%_)
                              (_%key413300%_
                               (let ((_%owner413292%_ _%h413272%_)
                                     (_%candidate413294%_ _%key413275%_))
                                 _%candidate413294%_))
                              (_%value413310%_
                               (let ((_%owner413302%_ _%h413272%_)
                                     (_%candidate413304%_ _%value413278%_))
                                 _%candidate413304%_)))
                         (##fast-call
                          __hash-put!
                          _%h413272%_
                          _%key413300%_
                          _%value413310%_))
                       (if (memq _%domain413093%_ _%domains413045%_)
                           '#!void
                           (set! _%domains413045%_
                                 (cons _%domain413093%_ _%domains413045%_))))))
               (if (pair? _%$%rule413048413078%_)
                   (let ((_%$%tl413054413315%_ (##cdr _%$%rule413048413078%_)))
                     (if (pair? _%$%tl413054413315%_)
                         (let ((_%$%hd413055413318%_
                                (##car _%$%tl413054413315%_))
                               (_%$%tl413056413320%_
                                (##cdr _%$%tl413054413315%_)))
                           (if (pair? _%$%hd413055413318%_)
                               (let ((_%$%hd413059413323%_
                                      (##car _%$%hd413055413318%_))
                                     (_%$%tl413060413325%_
                                      (##cdr _%$%hd413055413318%_)))
                                 (if (##eq? _%$%hd413059413323%_
                                            'arithmetic-operation)
                                     (if (pair? _%$%tl413060413325%_)
                                         (let ((_%$%hd413061413328%_
                                                (##car _%$%tl413060413325%_))
                                               (_%$%tl413062413330%_
                                                (##cdr _%$%tl413060413325%_)))
                                           (let ((_%name413333%_
                                                  _%$%hd413061413328%_))
                                             (if (pair? _%$%tl413062413330%_)
                                                 (let ((_%$%hd413063413335%_
                                                        (##car _%$%tl413062413330%_))
                                                       (_%$%tl413064413337%_
                                                        (##cdr _%$%tl413062413330%_)))
                                                   (let ((_%minimum413340%_
                                                          _%$%hd413063413335%_))
                                                     (if (pair? _%$%tl413064413337%_)
                                                         (let ((_%$%hd413065413342%_
                                                                (##car _%$%tl413064413337%_))
                                                               (_%$%tl413066413344%_
                                                                (##cdr _%$%tl413064413337%_)))
                                                           (let ((_%maximum413347%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd413065413342%_))
                     (if (pair? _%$%tl413066413344%_)
                         (let ((_%$%hd413067413349%_
                                (##car _%$%tl413066413344%_))
                               (_%$%tl413068413351%_
                                (##cdr _%$%tl413066413344%_)))
                           (let ((_%domain413354%_ _%$%hd413067413349%_))
                             (if (pair? _%$%tl413068413351%_)
                                 (let ((_%$%hd413069413356%_
                                        (##car _%$%tl413068413351%_))
                                       (_%$%tl413070413358%_
                                        (##cdr _%$%tl413068413351%_)))
                                   (let ((_%direct413361%_
                                          _%$%hd413069413356%_))
                                     (if (pair? _%$%tl413070413358%_)
                                         (let ((_%$%hd413071413363%_
                                                (##car _%$%tl413070413358%_))
                                               (_%$%tl413072413365%_
                                                (##cdr _%$%tl413070413358%_)))
                                           (let ((_%guarded413368%_
                                                  _%$%hd413071413363%_))
                                             (if (pair? _%$%tl413072413365%_)
                                                 (let ((_%$%hd413073413370%_
                                                        (##car _%$%tl413072413365%_))
                                                       (_%$%tl413074413372%_
                                                        (##cdr _%$%tl413072413365%_)))
                                                   (let ((_%result413375%_
                                                          _%$%hd413073413370%_))
                                                     (if (pair? _%$%tl413074413372%_)
                                                         (let ((_%$%hd413075413377%_
                                                                (##car _%$%tl413074413372%_))
                                                               (_%$%tl413076413379%_
                                                                (##cdr _%$%tl413074413372%_)))
                                                           (let ((_%obligation413382%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd413075413377%_))
                     (if (null? _%$%tl413076413379%_)
                         (if (pair? _%$%tl413056413320%_)
                             (let ((_%$%hd413057413384%_
                                    (##car _%$%tl413056413320%_))
                                   (_%$%tl413058413386%_
                                    (##cdr _%$%tl413056413320%_)))
                               (if (null? _%$%hd413057413384%_)
                                   (if (null? _%$%tl413058413386%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K413052413312%_
                                          _%obligation413382%_
                                          _%result413375%_
                                          _%guarded413368%_
                                          _%direct413361%_
                                          _%domain413354%_
                                          _%maximum413347%_
                                          _%minimum413340%_
                                          _%name413333%_))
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
           (let* ((_%h413396%_ _%rules413031%_)
                  (_%key413399%_ 'arithmetic-operation)
                  (_%default413402%_ '())
                  (_%key413424%_
                   (let ((_%owner413416%_ _%h413396%_)
                         (_%candidate413418%_ _%key413399%_))
                     _%candidate413418%_)))
             (##fast-call
              __hash-ref__case1
              _%h413396%_
              _%key413424%_
              _%default413402%_)))
          (for-each
           (lambda (_%rule413426%_)
             (let* ((_%$%rule413427413447%_ _%rule413426%_)
                    (_%$%else413429413455%_ (lambda () '#!void))
                    (_%$%K413431413570%_
                     (lambda (_%domain413458%_
                              _%operator413459%_
                              _%variant413460%_)
                       (for-each
                        (lambda (_%entry413462%_)
                          (if (eq? _%domain413458%_
                                   (##direct-structure-ref
                                    _%entry413462%_
                                    '4
                                    gxc#arithmetic-entry::t
                                    '#f))
                              (let* ((_%h413477%_ _%calls413043%_)
                                     (_%key413480%_ _%variant413460%_)
                                     (_%update413487%_
                                      (lambda (_%$%g413482413484%_)
                                        (cons _%entry413462%_
                                              _%$%g413482413484%_)))
                                     (_%default413490%_ '())
                                     (_%key413515%_
                                      (let ((_%owner413507%_ _%h413477%_)
                                            (_%candidate413509%_
                                             _%key413480%_))
                                        _%candidate413509%_))
                                     (_%update413531%_
                                      (let ((_%owner413517%_ _%h413477%_)
                                            (_%candidate413519%_
                                             _%update413487%_))
                                        _%candidate413519%_)))
                                (##fast-call
                                 __hash-update!__case1
                                 _%h413477%_
                                 _%key413515%_
                                 _%update413531%_
                                 _%default413490%_))
                              '#!void))
                        (let* ((_%h413540%_ _%calls413043%_)
                               (_%key413543%_ _%operator413459%_)
                               (_%default413546%_ '())
                               (_%key413568%_
                                (let ((_%owner413560%_ _%h413540%_)
                                      (_%candidate413562%_ _%key413543%_))
                                  _%candidate413562%_)))
                          (##fast-call
                           __hash-ref__case1
                           _%h413540%_
                           _%key413568%_
                           _%default413546%_))))))
               (if (pair? _%$%rule413427413447%_)
                   (let ((_%$%tl413433413573%_ (##cdr _%$%rule413427413447%_)))
                     (if (pair? _%$%tl413433413573%_)
                         (let ((_%$%hd413434413576%_
                                (##car _%$%tl413433413573%_))
                               (_%$%tl413435413578%_
                                (##cdr _%$%tl413433413573%_)))
                           (if (pair? _%$%hd413434413576%_)
                               (let ((_%$%hd413438413581%_
                                      (##car _%$%hd413434413576%_))
                                     (_%$%tl413439413583%_
                                      (##cdr _%$%hd413434413576%_)))
                                 (if (##eq? _%$%hd413438413581%_
                                            'arithmetic-variant)
                                     (if (pair? _%$%tl413439413583%_)
                                         (let ((_%$%hd413440413586%_
                                                (##car _%$%tl413439413583%_))
                                               (_%$%tl413441413588%_
                                                (##cdr _%$%tl413439413583%_)))
                                           (let ((_%variant413591%_
                                                  _%$%hd413440413586%_))
                                             (if (pair? _%$%tl413441413588%_)
                                                 (let ((_%$%hd413442413593%_
                                                        (##car _%$%tl413441413588%_))
                                                       (_%$%tl413443413595%_
                                                        (##cdr _%$%tl413441413588%_)))
                                                   (let ((_%operator413598%_
                                                          _%$%hd413442413593%_))
                                                     (if (pair? _%$%tl413443413595%_)
                                                         (let ((_%$%hd413444413600%_
                                                                (##car _%$%tl413443413595%_))
                                                               (_%$%tl413445413602%_
                                                                (##cdr _%$%tl413443413595%_)))
                                                           (let ((_%domain413605%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd413444413600%_))
                     (if (null? _%$%tl413445413602%_)
                         (if (pair? _%$%tl413435413578%_)
                             (let ((_%$%hd413436413607%_
                                    (##car _%$%tl413435413578%_))
                                   (_%$%tl413437413609%_
                                    (##cdr _%$%tl413435413578%_)))
                               (if (null? _%$%hd413436413607%_)
                                   (if (null? _%$%tl413437413609%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K413431413570%_
                                          _%domain413605%_
                                          _%operator413598%_
                                          _%variant413591%_))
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
           (let* ((_%h413619%_ _%rules413031%_)
                  (_%key413622%_ 'arithmetic-variant)
                  (_%default413625%_ '())
                  (_%key413647%_
                   (let ((_%owner413639%_ _%h413619%_)
                         (_%candidate413641%_ _%key413622%_))
                     _%candidate413641%_)))
             (##fast-call
              __hash-ref__case1
              _%h413619%_
              _%key413647%_
              _%default413625%_)))
          (if (pair? _%domains413045%_)
              (let* ((_%table413670%_
                      (let* ((_%calls413649%_ _%calls413043%_)
                             (_%results413652%_ _%results413044%_)
                             (_%domains413655%_ _%domains413045%_)
                             (_%calls413659%_ _%calls413649%_)
                             (_%results413666%_ _%results413652%_))
                        (gxc#__make-arithmetic-table
                         _%calls413659%_
                         _%results413666%_
                         _%domains413655%_)))
                     (_%rules413673%_ _%rules413031%_)
                     (_%predicates413676%_ _%predicates413022%_)
                     (_%facts413679%_ '())
                     (_%loops413682%_ '())
                     (_%table413689%_
                      (let ((_%val413686%_ _%table413670%_)) _%val413686%_))
                     (_%rules413698%_ _%rules413673%_)
                     (_%predicates413704%_
                      (let ((_%val413701%_ _%predicates413676%_))
                        (if (procedure? _%val413701%_)
                            _%val413701%_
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
                                 _%val413701%_))
                              '#!void)))))
                (gxc#__make-::arithmetic__%
                 '#f
                 _%table413689%_
                 _%rules413698%_
                 _%predicates413704%_
                 _%facts413679%_
                 _%loops413682%_))
              '#f)))))
  (define gxc#make-arithmetic-context
    (lambda (_%rules412999%_ _%predicates413000%_)
      (let ((_%rules413009%_
             (let ((_g415517_ _%rules412999%_))
               (if (##structure-direct-instance-of? _g415517_ 'HashTable::t)
                   _g415517_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g415517_))))))
        (gxc#__make-arithmetic-context _%rules413009%_ _%predicates413000%_))))
  (define gxc#optimize-arithmetic__%
    (lambda (_%stx412929%_ _%rules412930%_ _%predicates412931%_ _%pass412932%_)
      (if _%pass412932%_
          (let* ((_%stx412934%_ _%stx412929%_)
                 (_%table412937%_
                  (##direct-structure-ref
                   _%pass412932%_
                   '1
                   gxc#::arithmetic::t
                   '#f))
                 (_%rules412940%_ _%rules412930%_)
                 (_%predicates412943%_ _%predicates412931%_)
                 (_%table412950%_
                  (let ((_%val412947%_ _%table412937%_)) _%val412947%_))
                 (_%rules412959%_
                  (let ((_g415518_ _%rules412940%_))
                    (if (##structure-direct-instance-of?
                         _g415518_
                         'HashTable::t)
                        _g415518_
                        (let ()
                          (##fast-call
                           cast-adapt
                           HashTable::interface
                           _g415518_)))))
                 (_%predicates412965%_
                  (let ((_%val412962%_ _%predicates412943%_))
                    (if (procedure? _%val412962%_)
                        _%val412962%_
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
                             _%val412962%_))
                          '#!void)))))
            (gxc#__apply-arithmetic__%
             '#f
             _%table412950%_
             _%rules412959%_
             _%predicates412965%_
             _%stx412934%_))
          _%stx412929%_)))
  (define gxc#optimize-arithmetic__0
    (lambda (_%stx412972%_ _%rules412973%_ _%predicates412974%_)
      (let ((_%pass412992%_
             (let* ((_%rules412976%_ _%rules412973%_)
                    (_%predicates412979%_ _%predicates412974%_)
                    (_%rules412983%_
                     (let ((_g415519_ _%rules412976%_))
                       (if (##structure-direct-instance-of?
                            _g415519_
                            'HashTable::t)
                           _g415519_
                           (let ()
                             (##fast-call
                              cast-adapt
                              HashTable::interface
                              _g415519_))))))
               (gxc#__make-arithmetic-context
                _%rules412983%_
                _%predicates412979%_))))
        (gxc#optimize-arithmetic__%
         _%stx412972%_
         _%rules412973%_
         _%predicates412974%_
         _%pass412992%_))))
  (define gxc#optimize-arithmetic
    (lambda (_g415587_
             _g415588_
             _g415589_
             #!optional
             (_g415590_ '#!missing-argument))
      (cond ((##eq? _g415590_ '#!missing-argument)
             (gxc#optimize-arithmetic__0 _g415587_ _g415588_ _g415589_))
            (else
             (gxc#optimize-arithmetic__%
              _g415587_
              _g415588_
              _g415589_
              _g415590_)))))
  (define gxc#arithmetic-class
    (lambda (_%type412926%_)
      (if (##structure-instance-of? _%type412926%_ 'gxc#!class::t)
          (##unchecked-structure-ref _%type412926%_ '1 '#f '#f)
          '#f)))
  (define gxc#__arithmetic-domain
    (lambda (_%self412774%_ _%expr412775%_)
      (let* ((_%self412784%_ _%self412774%_)
             (_%$e412912%_
              (let* ((_%__stx415001415002%_ _%expr412775%_)
                     (_%$%g412797412816%_
                      (lambda ()
                        (let ()
                          (declare (not safe))
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid match target"
                           _%__stx415001415002%_)))))
                (let ((_%__kont415003415004%_
                       (lambda (_%$%g412799412860%_)
                         (let* ((_%h412883%_
                                 (##unchecked-structure-ref
                                  (##unchecked-structure-ref
                                   _%self412784%_
                                   '1
                                   '#f
                                   '#f)
                                  '2
                                  '#f
                                  '#f))
                                (_%key412886%_
                                 (let ()
                                   (##fast-call
                                    gxc#identifier-symbol
                                    _%$%g412799412860%_)))
                                (_%key412907%_
                                 (let ((_%owner412899%_ _%h412883%_)
                                       (_%candidate412901%_ _%key412886%_))
                                   _%candidate412901%_)))
                           (##fast-call
                            __hash-get
                            _%h412883%_
                            _%key412907%_))))
                      (_%__kont415005415006%_ (lambda () '#f)))
                  (if (let () (##fast-call gx#stx-pair? _%__stx415001415002%_))
                      (let ((_%$%e412800412828%_
                             (let ()
                               (##fast-call gx#stx-e _%__stx415001415002%_))))
                        (let ((_%$%tl412802412833%_
                               (##cdr _%$%e412800412828%_))
                              (_%$%hd412801412831%_
                               (##car _%$%e412800412828%_)))
                          (if (let ()
                                (##fast-call
                                 gx#identifier?
                                 _%$%hd412801412831%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-eq?
                                     '%#call
                                     _%$%hd412801412831%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl412802412833%_))
                                      (let ((_%$%e412803412836%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl412802412833%_))))
                                        (let ((_%$%tl412805412841%_
                                               (##cdr _%$%e412803412836%_))
                                              (_%$%hd412804412839%_
                                               (##car _%$%e412803412836%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%hd412804412839%_))
                                              (let ((_%$%e412806412844%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%hd412804412839%_))))
                                                (let ((_%$%tl412808412849%_
                                                       (##cdr _%$%e412806412844%_))
                                                      (_%$%hd412807412847%_
                                                       (##car _%$%e412806412844%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#identifier?
                                                         _%$%hd412807412847%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-eq?
                                                             '%#ref
                                                             _%$%hd412807412847%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%tl412808412849%_))
                      (let ((_%$%e412809412852%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl412808412849%_))))
                        (let ((_%$%tl412811412857%_
                               (##cdr _%$%e412809412852%_))
                              (_%$%hd412810412855%_
                               (##car _%$%e412809412852%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-null?
                                 _%$%tl412811412857%_))
                              (_%__kont415003415004%_ _%$%hd412810412855%_)
                              (_%__kont415005415006%_))))
                      (_%__kont415005415006%_))
                  (_%__kont415005415006%_))
              (_%__kont415005415006%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont415005415006%_))))
                                      (_%__kont415005415006%_))
                                  (_%__kont415005415006%_))
                              (_%__kont415005415006%_))))
                      (_%__kont415005415006%_))))))
        (if _%$e412912%_
            _%$e412912%_
            (let ((_%nominal412915%_
                   (gxc#arithmetic-class
                    (let ()
                      (##fast-call
                       gxc#apply-basic-expression-type
                       _%expr412775%_)))))
              (if (memq _%nominal412915%_
                        (##unchecked-structure-ref
                         (##unchecked-structure-ref _%self412784%_ '1 '#f '#f)
                         '3
                         '#f
                         '#f))
                  _%nominal412915%_
                  (let ((_%$%term412916412918%_
                         (let ()
                           (##fast-call gxc#proof-operand _%expr412775%_))))
                    (if _%$%term412916412918%_
                        (let ((_%term412920%_ _%$%term412916412918%_))
                          (let ((__tmp415592
                                 (lambda (_%domain412922%_)
                                   (if (let ((__tmp415594
                                              (lambda (_%p412924%_)
                                                (equal? (##unchecked-structure-ref
                                                         _%p412924%_
                                                         '1
                                                         '#f
                                                         '#f)
                                                        (cons _%domain412922%_
                                                              (cons _%term412920%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (__tmp415593
                                              (##unchecked-structure-ref
                                               _%self412784%_
                                               '4
                                               '#f
                                               '#f)))
                                         (##fast-call
                                          find
                                          __tmp415594
                                          __tmp415593))
                                       _%domain412922%_
                                       '#f)))
                                (__tmp415591
                                 (##unchecked-structure-ref
                                  (##unchecked-structure-ref
                                   _%self412784%_
                                   '1
                                   '#f
                                   '#f)
                                  '3
                                  '#f
                                  '#f)))
                            (##fast-call ormap__0 __tmp415592 __tmp415591)))
                        '#f))))))))
  (define gxc#arithmetic-domain
    (lambda (_%self412752%_ _%expr412753%_)
      (let ((_%self412762%_ _%self412752%_))
        (gxc#__arithmetic-domain _%self412762%_ _%expr412753%_))))
  (define gxc#observe-arithmetic-operands
    (lambda (_%terms412742%_ _%domains412743%_ _%test412744%_ _%facts412745%_)
      (let ((__tmp415595
             (lambda (_%term412747%_ _%out412748%_)
               (let ((_%domain412750%_
                      (gxc#arithmetic-class
                       (if (symbol? _%term412747%_)
                           (let ()
                             (##fast-call
                              gxc#optimizer-resolve-type
                              _%term412747%_))
                           (let ((__tmp415596
                                  (cons '%#quote (cons _%term412747%_ '()))))
                             (##fast-call
                              gxc#apply-basic-expression-type
                              __tmp415596))))))
                 (if (memq _%domain412750%_ _%domains412743%_)
                     (let ((__tmp415597
                            (cons _%domain412750%_ (cons _%term412747%_ '()))))
                       (##fast-call
                        gxc#observe
                        __tmp415597
                        _%test412744%_
                        _%out412748%_))
                     _%out412748%_)))))
        (##fast-call foldl__0 __tmp415595 _%facts412745%_ _%terms412742%_))))
  (define gxc#__computed-bound-facts
    (lambda (_%self412327%_ _%test412328%_ _%edge412329%_ _%facts412330%_)
      (let ((_%self412339%_ _%self412327%_))
        (letrec ((_%bound412351%_
                  (lambda (_%op412704%_
                           _%ref412705%_
                           _%expr412706%_
                           _%left?412707%_)
                    (let ((_%$%name412708412710%_
                           (let ()
                             (##fast-call gxc#proof-reference _%ref412705%_))))
                      (if _%$%name412708412710%_
                          (let* ((_%name412712%_ _%$%name412708412710%_)
                                 (_%$%domain412713412732%_
                                  (let* ((_%self412715%_ _%self412339%_)
                                         (_%expr412718%_ _%expr412706%_)
                                         (_%self412722%_ _%self412715%_))
                                    (gxc#__arithmetic-domain
                                     _%self412722%_
                                     _%expr412718%_))))
                            (if _%$%domain412713412732%_
                                (let* ((_%domain412734%_
                                        _%$%domain412713412732%_)
                                       (_%$%value412735412737%_ (##gensym)))
                                  (if _%$%value412735412737%_
                                      (let ((_%value412739%_
                                             _%$%value412735412737%_))
                                        (let ((__tmp415600
                                               (cons _%edge412329%_
                                                     (cons _%op412704%_
                                                           (cons (if _%left?412707%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%name412712%_
                             _%value412739%_)
                         (cons (if _%left?412707%_
                                   _%value412739%_
                                   _%name412712%_)
                               '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (__tmp415598
                                               (let ((__tmp415599
                                                      (cons _%domain412734%_
                                                            (cons _%value412739%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (##fast-call
                                                  gxc#observe
                                                  __tmp415599
                                                  _%test412328%_
                                                  _%facts412330%_))))
                                          (##fast-call
                                           gxc#observe
                                           __tmp415600
                                           _%test412328%_
                                           __tmp415598)))
                                      '#f))
                                '#f))
                          '#f)))))
          (let* ((_%__stx415137415138%_ _%test412328%_)
                 (_%$%g412354412381%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx415137415138%_)))))
            (let ((_%__kont415139415140%_
                   (lambda (_%$%g412356412441%_
                            _%$%g412357412442%_
                            _%$%g412358412443%_)
                     (let ((_%$%name412466412468%_
                            (let ()
                              (##fast-call
                               gxc#proof-operator
                               _%$%g412358412443%_))))
                       (if _%$%name412466412468%_
                           (let* ((_%name412470%_ _%$%name412466412468%_)
                                  (_%$%_412471412507%_
                                   (let* ((_%h412481%_
                                           (##unchecked-structure-ref
                                            (##unchecked-structure-ref
                                             _%self412339%_
                                             '1
                                             '#f
                                             '#f)
                                            '1
                                            '#f
                                            '#f))
                                          (_%key412484%_ _%name412470%_)
                                          (_%key412505%_
                                           (let ((_%owner412497%_ _%h412481%_)
                                                 (_%candidate412499%_
                                                  _%key412484%_))
                                             _%candidate412499%_)))
                                     (##fast-call
                                      __hash-get
                                      _%h412481%_
                                      _%key412505%_))))
                             (if _%$%_412471412507%_
                                 (let* ((_%_412510%_ _%$%_412471412507%_)
                                        (_%__stx415043415044%_
                                         (cons _%$%g412357412442%_
                                               (cons _%$%g412356412441%_ '())))
                                        (_%$%g412516412557%_
                                         (lambda ()
                                           (let ()
                                             (declare (not safe))
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%__stx415043415044%_)))))
                                   (let ((_%__kont415045415046%_
                                          (lambda (_%$%g412518412679%_
                                                   _%$%g412519412680%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%bound412351%_
                                               _%name412470%_
                                               _%$%g412519412680%_
                                               _%$%g412356412441%_
                                               '#t))))
                                         (_%__kont415047415048%_
                                          (lambda (_%$%g412535412615%_
                                                   _%$%g412536412616%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%bound412351%_
                                               _%name412470%_
                                               _%$%g412535412615%_
                                               _%$%g412357412442%_
                                               '#f))))
                                         (_%__kont415049415050%_
                                          (lambda (_%$%g412552412562%_) '#f)))
                                     (let ((_%__match415106415107%_
                                            (lambda (_%$%e412537412575%_
                                                     _%$%hd412538412578%_
                                                     _%$%tl412539412580%_
                                                     _%$%e412540412583%_
                                                     _%$%hd412541412586%_
                                                     _%$%tl412542412588%_)
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-eq?
                                                     '%#call
                                                     _%$%hd412541412586%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl412539412580%_))
                                                      (let ((_%$%e412543412591%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl412539412580%_))))
                                                        (let ((_%$%tl412545412596%_
                                                               (##cdr _%$%e412543412591%_))
                                                              (_%$%hd412544412594%_
                                                               (##car _%$%e412543412591%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%hd412544412594%_))
                      (let ((_%$%e412546412599%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd412544412594%_))))
                        (let ((_%$%tl412548412604%_
                               (##cdr _%$%e412546412599%_))
                              (_%$%hd412547412602%_
                               (##car _%$%e412546412599%_)))
                          (if (let ()
                                (##fast-call
                                 gx#identifier?
                                 _%$%hd412547412602%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-eq?
                                     '%#ref
                                     _%$%hd412547412602%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl412548412604%_))
                                      (let ((_%$%e412549412607%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl412548412604%_))))
                                        (let ((_%$%tl412551412612%_
                                               (##cdr _%$%e412549412607%_))
                                              (_%$%hd412550412610%_
                                               (##car _%$%e412549412607%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl412551412612%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl412545412596%_))
                                                  (_%__kont415047415048%_
                                                   _%$%hd412550412610%_
                                                   _%$%tl412542412588%_)
                                                  (_%__kont415049415050%_
                                                   _%__stx415043415044%_))
                                              (_%__kont415049415050%_
                                               _%__stx415043415044%_))))
                                      (_%__kont415049415050%_
                                       _%__stx415043415044%_))
                                  (_%__kont415049415050%_
                                   _%__stx415043415044%_))
                              (_%__kont415049415050%_ _%__stx415043415044%_))))
                      (_%__kont415049415050%_ _%__stx415043415044%_))))
              (_%__kont415049415050%_ _%__stx415043415044%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont415049415050%_
                                                   _%__stx415043415044%_)))))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%__stx415043415044%_))
                                           (let ((_%$%e412520412639%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%__stx415043415044%_))))
                                             (let ((_%$%tl412522412644%_
                                                    (##cdr _%$%e412520412639%_))
                                                   (_%$%hd412521412642%_
                                                    (##car _%$%e412520412639%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%hd412521412642%_))
                                                   (let ((_%$%e412523412647%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%hd412521412642%_))))
                                                     (let ((_%$%tl412525412652%_
                                                            (##cdr _%$%e412523412647%_))
                                                           (_%$%hd412524412650%_
                                                            (##car _%$%e412523412647%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#identifier?
                                                              _%$%hd412524412650%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-eq? '%#ref _%$%hd412524412650%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl412525412652%_))
                           (let ((_%$%e412526412655%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl412525412652%_))))
                             (let ((_%$%tl412528412660%_
                                    (##cdr _%$%e412526412655%_))
                                   (_%$%hd412527412658%_
                                    (##car _%$%e412526412655%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl412528412660%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%tl412522412644%_))
                                       (let ((_%$%e412529412663%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%tl412522412644%_))))
                                         (let ((_%$%tl412531412668%_
                                                (##cdr _%$%e412529412663%_))
                                               (_%$%hd412530412666%_
                                                (##car _%$%e412529412663%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%hd412530412666%_))
                                               (let ((_%$%e412532412671%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%hd412530412666%_))))
                                                 (let ((_%$%tl412534412676%_
                                                        (##cdr _%$%e412532412671%_))
                                                       (_%$%hd412533412674%_
                                                        (##car _%$%e412532412671%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#identifier?
                                                          _%$%hd412533412674%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-eq?
                                                              '%#call
                                                              _%$%hd412533412674%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-null? _%$%tl412531412668%_))
                       (_%__kont415045415046%_
                        _%$%tl412534412676%_
                        _%$%hd412527412658%_)
                       (_%__kont415049415050%_ _%__stx415043415044%_))
                   (_%__kont415049415050%_ _%__stx415043415044%_))
               (_%__kont415049415050%_ _%__stx415043415044%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%__kont415049415050%_
                                                _%__stx415043415044%_))))
                                       (_%__kont415049415050%_
                                        _%__stx415043415044%_))
                                   (_%__kont415049415050%_
                                    _%__stx415043415044%_))))
                           (_%__kont415049415050%_ _%__stx415043415044%_))
                       (_%__match415106415107%_
                        _%$%e412520412639%_
                        _%$%hd412521412642%_
                        _%$%tl412522412644%_
                        _%$%e412523412647%_
                        _%$%hd412524412650%_
                        _%$%tl412525412652%_))
                   (_%__kont415049415050%_ _%__stx415043415044%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont415049415050%_
                                                    _%__stx415043415044%_))))
                                           (_%__kont415049415050%_
                                            _%__stx415043415044%_)))))
                                 '#f))
                           '#f))))
                  (_%__kont415141415142%_ (lambda () '#f)))
              (if (let () (##fast-call gx#stx-pair? _%__stx415137415138%_))
                  (let ((_%$%e412359412393%_
                         (let ()
                           (##fast-call gx#stx-e _%__stx415137415138%_))))
                    (let ((_%$%tl412361412398%_ (##cdr _%$%e412359412393%_))
                          (_%$%hd412360412396%_ (##car _%$%e412359412393%_)))
                      (if (let ()
                            (##fast-call gx#identifier? _%$%hd412360412396%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-eq?
                                 '%#call
                                 _%$%hd412360412396%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%tl412361412398%_))
                                  (let ((_%$%e412362412401%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%tl412361412398%_))))
                                    (let ((_%$%tl412364412406%_
                                           (##cdr _%$%e412362412401%_))
                                          (_%$%hd412363412404%_
                                           (##car _%$%e412362412401%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%hd412363412404%_))
                                          (let ((_%$%e412365412409%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%hd412363412404%_))))
                                            (let ((_%$%tl412367412414%_
                                                   (##cdr _%$%e412365412409%_))
                                                  (_%$%hd412366412412%_
                                                   (##car _%$%e412365412409%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#identifier?
                                                     _%$%hd412366412412%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-eq?
                                                         '%#ref
                                                         _%$%hd412366412412%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl412367412414%_))
                                                          (let ((_%$%e412368412417%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl412367412414%_))))
                    (let ((_%$%tl412370412422%_ (##cdr _%$%e412368412417%_))
                          (_%$%hd412369412420%_ (##car _%$%e412368412417%_)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl412370412422%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl412364412406%_))
                              (let ((_%$%e412371412425%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl412364412406%_))))
                                (let ((_%$%tl412373412430%_
                                       (##cdr _%$%e412371412425%_))
                                      (_%$%hd412372412428%_
                                       (##car _%$%e412371412425%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl412373412430%_))
                                      (let ((_%$%e412374412433%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl412373412430%_))))
                                        (let ((_%$%tl412376412438%_
                                               (##cdr _%$%e412374412433%_))
                                              (_%$%hd412375412436%_
                                               (##car _%$%e412374412433%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl412376412438%_))
                                              (_%__kont415139415140%_
                                               _%$%hd412375412436%_
                                               _%$%hd412372412428%_
                                               _%$%hd412369412420%_)
                                              (_%__kont415141415142%_))))
                                      (_%__kont415141415142%_))))
                              (_%__kont415141415142%_))
                          (_%__kont415141415142%_))))
                  (_%__kont415141415142%_))
              (_%__kont415141415142%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont415141415142%_))))
                                          (_%__kont415141415142%_))))
                                  (_%__kont415141415142%_))
                              (_%__kont415141415142%_))
                          (_%__kont415141415142%_))))
                  (_%__kont415141415142%_))))))))
  (define gxc#computed-bound-facts
    (lambda (_%self412303%_ _%test412304%_ _%edge412305%_ _%facts412306%_)
      (let ((_%self412315%_ _%self412303%_))
        (gxc#__computed-bound-facts
         _%self412315%_
         _%test412304%_
         _%edge412305%_
         _%facts412306%_))))
  (define gxc#__arithmetic-true-facts
    (lambda (_%self412246%_ _%test412247%_ _%facts412248%_)
      (let ((_%self412257%_ _%self412246%_))
        (let ((_%domains412269%_
               (##unchecked-structure-ref
                (##unchecked-structure-ref _%self412257%_ '1 '#f '#f)
                '3
                '#f
                '#f))
              (_%atoms412272%_
               (let ((__tmp415601
                      (##unchecked-structure-ref _%self412257%_ '3 '#f '#f)))
                 (##fast-call
                  gxc#observed-conjuncts
                  _%test412247%_
                  __tmp415601
                  '#f
                  identity))))
          (for-each
           (lambda (_%atom412274%_)
             (if (let () (##fast-call ormap__0 pair? _%atom412274%_))
                 '#!void
                 (begin
                   (set! _%facts412248%_
                         (gxc#observe-arithmetic-operands
                          (cdr _%atom412274%_)
                          _%domains412269%_
                          _%test412247%_
                          (let ((__tmp415602 (cons 'true _%atom412274%_)))
                            (##fast-call
                             gxc#observe
                             __tmp415602
                             _%test412247%_
                             _%facts412248%_))))
                   (if (##fx= (length _%atom412274%_) '2)
                       (let ((_%domain412276%_
                              (gxc#arithmetic-class
                               (let ((__tmp415603 (car _%atom412274%_)))
                                 (##fast-call
                                  gxc#nominal-predicate-class
                                  __tmp415603)))))
                         (if (memq _%domain412276%_ _%domains412269%_)
                             (set! _%facts412248%_
                                   (let ((__tmp415604
                                          (cons _%domain412276%_
                                                (cons (cadr _%atom412274%_)
                                                      '()))))
                                     (##fast-call
                                      gxc#observe
                                      __tmp415604
                                      _%test412247%_
                                      _%facts412248%_)))
                             '#!void))
                       '#!void))))
           _%atoms412272%_)
          (let ((_%$e412300%_
                 (if (null? _%atoms412272%_)
                     (let* ((_%self412278%_ _%self412257%_)
                            (_%test412281%_ _%test412247%_)
                            (_%edge412284%_ 'true)
                            (_%facts412287%_ _%facts412248%_)
                            (_%self412291%_ _%self412278%_))
                       (gxc#__computed-bound-facts
                        _%self412291%_
                        _%test412281%_
                        _%edge412284%_
                        _%facts412287%_))
                     '#f)))
            (if _%$e412300%_ _%$e412300%_ _%facts412248%_))))))
  (define gxc#arithmetic-true-facts
    (lambda (_%self412223%_ _%test412224%_ _%facts412225%_)
      (let ((_%self412234%_ _%self412223%_))
        (gxc#__arithmetic-true-facts
         _%self412234%_
         _%test412224%_
         _%facts412225%_))))
  (define gxc#__arithmetic-false-context
    (lambda (_%self412086%_ _%test412087%_)
      (let* ((_%self412096%_ _%self412086%_)
             (_%facts412217%_
              (let* ((_%$%g412107412119%_
                      (let () (##fast-call gxc#proof-call__0 _%test412087%_)))
                     (_%$%else412109412153%_
                      (lambda ()
                        (let* ((_%self412127%_ _%self412096%_)
                               (_%test412130%_ _%test412087%_)
                               (_%edge412133%_ 'false)
                               (_%facts412136%_
                                (##unchecked-structure-ref
                                 _%self412096%_
                                 '4
                                 '#f
                                 '#f))
                               (_%self412140%_ _%self412127%_))
                          (gxc#__computed-bound-facts
                           _%self412140%_
                           _%test412130%_
                           _%edge412133%_
                           _%facts412136%_))))
                     (_%$%K412111412193%_
                      (lambda (_%y412156%_ _%x412157%_ _%op412158%_)
                        (if (let* ((_%h412167%_
                                    (##unchecked-structure-ref
                                     (##unchecked-structure-ref
                                      _%self412096%_
                                      '1
                                      '#f
                                      '#f)
                                     '1
                                     '#f
                                     '#f))
                                   (_%key412170%_ _%op412158%_)
                                   (_%key412191%_
                                    (let ((_%owner412183%_ _%h412167%_)
                                          (_%candidate412185%_ _%key412170%_))
                                      _%candidate412185%_)))
                              (##fast-call
                               __hash-get
                               _%h412167%_
                               _%key412191%_))
                            (gxc#observe-arithmetic-operands
                             (cons _%x412157%_ (cons _%y412156%_ '()))
                             (##unchecked-structure-ref
                              (##unchecked-structure-ref
                               _%self412096%_
                               '1
                               '#f
                               '#f)
                              '3
                              '#f
                              '#f)
                             _%test412087%_
                             (let ((__tmp415606
                                    (cons 'false
                                          (cons _%op412158%_
                                                (cons _%x412157%_
                                                      (cons _%y412156%_
                                                            '())))))
                                   (__tmp415605
                                    (##unchecked-structure-ref
                                     _%self412096%_
                                     '4
                                     '#f
                                     '#f)))
                               (##fast-call
                                gxc#observe
                                __tmp415606
                                _%test412087%_
                                __tmp415605)))
                            '#f))))
                (if (pair? _%$%g412107412119%_)
                    (let ((_%$%hd412112412196%_ (##car _%$%g412107412119%_))
                          (_%$%tl412113412198%_ (##cdr _%$%g412107412119%_)))
                      (let ((_%op412201%_ _%$%hd412112412196%_))
                        (if (pair? _%$%tl412113412198%_)
                            (let ((_%$%hd412114412203%_
                                   (##car _%$%tl412113412198%_))
                                  (_%$%tl412115412205%_
                                   (##cdr _%$%tl412113412198%_)))
                              (let ((_%x412208%_ _%$%hd412114412203%_))
                                (if (pair? _%$%tl412115412205%_)
                                    (let ((_%$%hd412116412210%_
                                           (##car _%$%tl412115412205%_))
                                          (_%$%tl412117412212%_
                                           (##cdr _%$%tl412115412205%_)))
                                      (let ((_%y412215%_ _%$%hd412116412210%_))
                                        (if (null? _%$%tl412117412212%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%K412111412193%_
                                               _%y412215%_
                                               _%x412208%_
                                               _%op412201%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else412109412153%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else412109412153%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%else412109412153%_)))))
                    (let () (declare (not safe)) (_%$%else412109412153%_))))))
        (if _%facts412217%_
            (let ((_%other412219%_
                   (let () (##fast-call __struct-copy _%self412096%_))))
              (##unchecked-structure-set!
               _%other412219%_
               _%facts412217%_
               '4
               '#f
               '#f)
              _%other412219%_)
            _%self412096%_))))
  (define gxc#arithmetic-false-context
    (lambda (_%self412064%_ _%test412065%_)
      (let ((_%self412074%_ _%self412064%_))
        (gxc#__arithmetic-false-context _%self412074%_ _%test412065%_))))
  (define gxc#__arithmetic-if%
    (lambda (_%self411918%_ _%stx411919%_)
      (let* ((_%self411928%_ _%self411918%_)
             (_%$%g411940411961%_
              (lambda (_%$%g411941411958%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g411941411958%_))))
             (_%$%g411939412061%_
              (lambda (_%$%g411941411964%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g411941411964%_))
                    (let ((_%$%e411945411966%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g411941411964%_))))
                      (let ((_%$%hd411946411969%_ (##car _%$%e411945411966%_))
                            (_%$%tl411947411971%_ (##cdr _%$%e411945411966%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl411947411971%_))
                            (let ((_%$%e411948411974%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl411947411971%_))))
                              (let ((_%$%hd411949411977%_
                                     (##car _%$%e411948411974%_))
                                    (_%$%tl411950411979%_
                                     (##cdr _%$%e411948411974%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl411950411979%_))
                                    (let ((_%$%e411951411982%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl411950411979%_))))
                                      (let ((_%$%hd411952411985%_
                                             (##car _%$%e411951411982%_))
                                            (_%$%tl411953411987%_
                                             (##cdr _%$%e411951411982%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl411953411987%_))
                                            (let ((_%$%e411954411990%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl411953411987%_))))
                                              (let ((_%$%hd411955411993%_
                                                     (##car _%$%e411954411990%_))
                                                    (_%$%tl411956411995%_
                                                     (##cdr _%$%e411954411990%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl411956411995%_))
                                                    (let ((_g415607_
                                                           (let ()
                                                             (##fast-call
                                                              gxc#expression-path-types
                                                              _%$%hd411949411977%_))))
                                                      (begin
                                                        #!void
                                                        (let ((_%yes-path412018%_
                                                               (##values-ref
                                                                _g415607_
                                                                0))
                                                              (_%no-path412019%_
                                                               (##values-ref
                                                                _g415607_
                                                                1)))
                                                          (let ((_%then412021%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call __struct-copy _%self411928%_))))
                    (##unchecked-structure-set!
                     _%then412021%_
                     (let* ((_%self412026%_ _%self411928%_)
                            (_%test412029%_ _%$%hd411949411977%_)
                            (_%facts412032%_
                             (##unchecked-structure-ref
                              _%self411928%_
                              '4
                              '#f
                              '#f))
                            (_%self412036%_ _%self412026%_))
                       (gxc#__arithmetic-true-facts
                        _%self412036%_
                        _%test412029%_
                        _%facts412032%_))
                     '4
                     '#f
                     '#f)
                    (let ((__tmp415608
                           (cons '%#if
                                 (cons (let ()
                                         (##fast-call
                                          gxc#compile-e__1
                                          _%self411928%_
                                          _%$%hd411949411977%_))
                                       (cons (let ((__tmp415609
                                                    (lambda ()
                                                      (let ()
                                                        (##fast-call
                                                         gxc#compile-e__1
                                                         _%then412021%_
                                                         _%$%hd411952411985%_)))))
                                               (##fast-call
                                                call-with-parameters__1
                                                __tmp415609
                                                gxc#current-compile-path-type
                                                _%yes-path412018%_))
                                             (cons (let ((__tmp415610
                                                          (lambda ()
                                                            (let ((__tmp415611
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let* ((_%self412046%_ _%self411928%_)
                                  (_%test412049%_ _%$%hd411949411977%_)
                                  (_%self412053%_ _%self412046%_))
                             (gxc#__arithmetic-false-context
                              _%self412053%_
                              _%test412049%_))))
                      (##fast-call
                       gxc#compile-e__1
                       __tmp415611
                       _%$%hd411955411993%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      call-with-parameters__1
                                                      __tmp415610
                                                      gxc#current-compile-path-type
                                                      _%no-path412019%_))
                                                   '()))))))
                      (##fast-call
                       gxc#xform-wrap-source
                       __tmp415608
                       _%stx411919%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g411940411961%_
                                                       _%$%g411941411964%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g411940411961%_
                                               _%$%g411941411964%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g411940411961%_
                                       _%$%g411941411964%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g411940411961%_ _%$%g411941411964%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g411940411961%_ _%$%g411941411964%_))))))
        (declare (not safe))
        (_%$%g411939412061%_ _%stx411919%_))))
  (define gxc#arithmetic-if%
    (lambda (_%self411896%_ _%stx411897%_)
      (let ((_%self411906%_ _%self411896%_))
        (gxc#__arithmetic-if% _%self411906%_ _%stx411897%_))))
  (define gxc#__proved-binary-result?
    (lambda (_%self411863%_
             _%entry411864%_
             _%x411865%_
             _%y411866%_
             _%stx411867%_
             _%facts411868%_)
      (let* ((_%self411877%_ _%self411863%_)
             (_%bounds411889%_
              (let ()
                (declare (not safe))
                (gxc#current-compile-fixnum-bounds)))
             (_%facts411891%_
              (let ((__tmp415614
                     (cons 'target-fixnum-range
                           (cons (car _%bounds411889%_)
                                 (cons (cdr _%bounds411889%_) '()))))
                    (__tmp415612
                     (let ((__tmp415613
                            (cons 'binary-operands
                                  (cons _%x411865%_ (cons _%y411866%_ '())))))
                       (##fast-call
                        gxc#observe
                        __tmp415613
                        _%stx411867%_
                        _%facts411868%_))))
                (##fast-call
                 gxc#observe
                 __tmp415614
                 _%stx411867%_
                 __tmp415612))))
        (for-each
         (lambda (_%term411894%_)
           (set! _%facts411891%_
                 (let ((__tmp415615
                        (cons (##direct-structure-ref
                               _%entry411864%_
                               '4
                               gxc#arithmetic-entry::t
                               '#f)
                              (cons _%term411894%_ '()))))
                   (##fast-call
                    gxc#observe
                    __tmp415615
                    _%stx411867%_
                    _%facts411891%_)))
           (if (exact-integer? _%term411894%_)
               (set! _%facts411891%_
                     (let ((__tmp415616
                            (cons 'at-most
                                  (cons _%term411894%_
                                        (cons _%term411894%_ '())))))
                       (##fast-call
                        gxc#observe
                        __tmp415616
                        _%stx411867%_
                        _%facts411891%_)))
               '#!void))
         (cons _%x411865%_ (cons _%y411866%_ '())))
        (eq? (##direct-structure-ref
              (let ((__tmp415618
                     (##unchecked-structure-ref _%self411877%_ '2 '#f '#f))
                    (__tmp415617
                     (cons (##direct-structure-ref
                            _%entry411864%_
                            '8
                            gxc#arithmetic-entry::t
                            '#f)
                           (cons _%x411865%_ (cons _%y411866%_ '())))))
                (##fast-call
                 gxc#inference-query__0
                 __tmp415618
                 _%facts411891%_
                 __tmp415617))
              '1
              gxc#inference-answer::t
              '#f)
             'proven))))
  (define gxc#proved-binary-result?
    (lambda (_%self411837%_
             _%entry411838%_
             _%x411839%_
             _%y411840%_
             _%stx411841%_
             _%facts411842%_)
      (let ((_%self411851%_ _%self411837%_))
        (gxc#__proved-binary-result?
         _%self411851%_
         _%entry411838%_
         _%x411839%_
         _%y411840%_
         _%stx411841%_
         _%facts411842%_))))
  (define gxc#__arithmetic-accepts?
    (lambda (_%entry411812%_ _%count411813%_)
      (let ((_%entry411822%_ _%entry411812%_))
        (if (fx>= _%count411813%_
                  (##unchecked-structure-ref _%entry411822%_ '2 '#f '#f))
            (let ((_%$e411834%_
                   (not (##unchecked-structure-ref
                         _%entry411822%_
                         '3
                         '#f
                         '#f))))
              (if _%$e411834%_
                  _%$e411834%_
                  (fx<= _%count411813%_
                        (##unchecked-structure-ref
                         _%entry411822%_
                         '3
                         '#f
                         '#f))))
            '#f))))
  (define gxc#arithmetic-accepts?
    (lambda (_%entry411790%_ _%count411791%_)
      (let ((_%entry411800%_ _%entry411790%_))
        (gxc#__arithmetic-accepts? _%entry411800%_ _%count411791%_))))
  (define gxc#arithmetic-proof-lowerer
    (lambda (_%pass411577%_)
      (if _%pass411577%_
          (let ((_%calls411579%_
                 (##unchecked-structure-ref
                  (##direct-structure-ref
                   _%pass411577%_
                   '1
                   gxc#::arithmetic::t
                   '#f)
                  '1
                  '#f
                  '#f))
                (_%classes411582%_
                 (##structure-ref
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-optimizer-info))
                  '5
                  gxc#optimizer-info::t
                  '#f)))
            (lambda (_%name411584%_
                     _%expr411585%_
                     _%args411586%_
                     _%facts411587%_)
              (let ((_%$%entries411588411622%_
                     (let* ((_%h411596%_ _%calls411579%_)
                            (_%key411599%_ _%name411584%_)
                            (_%key411620%_
                             (let ((_%owner411612%_ _%h411596%_)
                                   (_%candidate411614%_ _%key411599%_))
                               _%candidate411614%_)))
                       (##fast-call __hash-get _%h411596%_ _%key411620%_))))
                (if _%$%entries411588411622%_
                    (let* ((_%entries411625%_ _%$%entries411588411622%_)
                           (_%$%_411627411629%_
                            (##fx= (length _%args411586%_) '2)))
                      (if _%$%_411627411629%_
                          (let* ((_%_411631%_ _%$%_411627411629%_)
                                 (_%$%entry411632411672%_
                                  (let ((__tmp415619
                                         (lambda (_%entry411634%_)
                                           (let ((_%entry411645%_
                                                  _%entry411634%_))
                                             (if (##unchecked-structure-ref
                                                  _%entry411645%_
                                                  '8
                                                  '#f
                                                  '#f)
                                                 (if (##unchecked-structure-ref
                                                      _%entry411645%_
                                                      '6
                                                      '#f
                                                      '#f)
                                                     '#f
                                                     (let* ((_%entry411657%_
                                                             _%entry411645%_)
                                                            (_%count411660%_
                                                             '2)
                                                            (_%entry411664%_
                                                             _%entry411657%_))
                                                       (gxc#__arithmetic-accepts?
                                                        _%entry411664%_
                                                        _%count411660%_)))
                                                 '#f)))))
                                    (##fast-call
                                     find
                                     __tmp415619
                                     _%entries411625%_))))
                            (if _%$%entry411632411672%_
                                (let* ((_%entry411674%_
                                        _%$%entry411632411672%_)
                                       (_%$%call411675411677%_
                                        (let ()
                                          (##fast-call
                                           gxc#proof-call__%
                                           _%expr411585%_
                                           _%facts411587%_))))
                                  (if _%$%call411675411677%_
                                      (let* ((_%call411679%_
                                              _%$%call411675411677%_)
                                             (_%$%domain411680411682%_
                                              (##direct-structure-ref
                                               _%entry411674%_
                                               '4
                                               gxc#arithmetic-entry::t
                                               '#f)))
                                        (if _%$%domain411680411682%_
                                            (let* ((_%domain411689%_
                                                    _%$%domain411680411682%_)
                                                   (_%$%_411691411710%_
                                                    (let ((__tmp415620
                                                           (lambda (_%arg411693%_)
                                                             (eq? _%domain411689%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let* ((_%self411695%_ _%pass411577%_)
                                 (_%expr411698%_ _%arg411693%_)
                                 (_%self411702%_ _%self411695%_))
                            (gxc#__arithmetic-domain
                             _%self411702%_
                             _%expr411698%_))))))
              (##fast-call andmap__0 __tmp415620 _%args411586%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (if _%$%_411691411710%_
                                                  (let* ((_%_411712%_
                                                          _%$%_411691411710%_)
                                                         (_%$%_411713411747%_
                                                          (let* ((_%self411715%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%pass411577%_)
                         (_%entry411718%_ _%entry411674%_)
                         (_%x411721%_ (cadr _%call411679%_))
                         (_%y411724%_ (caddr _%call411679%_))
                         (_%stx411727%_ _%expr411585%_)
                         (_%facts411730%_ _%facts411587%_)
                         (_%self411734%_ _%self411715%_))
                    (gxc#__proved-binary-result?
                     _%self411734%_
                     _%entry411718%_
                     _%x411721%_
                     _%y411724%_
                     _%stx411727%_
                     _%facts411730%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if _%$%_411713411747%_
                                                        (let ((_%_411749%_
                                                               _%$%_411713411747%_))
                                                          (let ((_%raw411752%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ((__tmp415621
                                (cons '%#call
                                      (cons (cons '%#ref
                                                  (cons (##direct-structure-ref
                                                         _%entry411674%_
                                                         '5
                                                         gxc#arithmetic-entry::t
                                                         '#f)
                                                        '()))
                                            _%args411586%_))))
                           (##fast-call
                            gxc#xform-wrap-source
                            __tmp415621
                            _%expr411585%_)))
                        (_%result411753%_
                         (##direct-structure-ref
                          _%entry411674%_
                          '7
                          gxc#arithmetic-entry::t
                          '#f)))
                    (cons _%raw411752%_
                          (if (eq? _%result411753%_
                                   (gxc#arithmetic-class
                                    (let ()
                                      (##fast-call
                                       gxc#apply-basic-expression-type
                                       _%expr411585%_))))
                              '#f
                              (let* ((_%h411764%_ _%classes411582%_)
                                     (_%key411767%_ _%result411753%_)
                                     (_%key411788%_
                                      (let ((_%owner411780%_ _%h411764%_)
                                            (_%candidate411782%_
                                             _%key411767%_))
                                        _%candidate411782%_)))
                                (##fast-call
                                 __hash-get
                                 _%h411764%_
                                 _%key411788%_))))))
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
    (lambda (_%self411481%_
             _%stx411482%_
             _%entry411483%_
             _%operands411484%_
             _%asserted411485%_)
      (let* ((_%self411494%_ _%self411481%_) (_%entry411499%_ _%entry411483%_))
        (let _%loop411509%_ ((_%left411511%_
                              (let ((_%$e411574%_
                                     (let ((__tmp415627
                                            (car _%operands411484%_)))
                                       (##fast-call
                                        gxc#proof-operand
                                        __tmp415627))))
                                (if _%$e411574%_ _%$e411574%_ (##gensym))))
                             (_%rest411512%_ (cdr _%operands411484%_))
                             (_%steps411513%_ '()))
          (let* ((_%right411518%_
                  (let ((_%$e411515%_
                         (let ((__tmp415622 (car _%rest411512%_)))
                           (##fast-call gxc#proof-operand __tmp415622))))
                    (if _%$e411515%_ _%$e411515%_ (##gensym))))
                 (_%last?411520%_ (null? (cdr _%rest411512%_)))
                 (_%direct?411561%_
                  (let ((_%$e411522%_
                         (if _%last?411520%_
                             (if (##unchecked-structure-ref
                                  _%entry411499%_
                                  '6
                                  '#f
                                  '#f)
                                 (eq? _%asserted411485%_
                                      (##unchecked-structure-ref
                                       _%entry411499%_
                                       '7
                                       '#f
                                       '#f))
                                 '#f)
                             '#f)))
                    (if _%$e411522%_
                        _%$e411522%_
                        (let* ((_%self411525%_ _%self411494%_)
                               (_%entry411528%_ _%entry411499%_)
                               (_%x411531%_ _%left411511%_)
                               (_%y411534%_ _%right411518%_)
                               (_%stx411537%_ _%stx411482%_)
                               (_%facts411540%_
                                (##unchecked-structure-ref
                                 _%self411494%_
                                 '4
                                 '#f
                                 '#f))
                               (_%self411544%_ _%self411525%_))
                          (gxc#__proved-binary-result?
                           _%self411544%_
                           _%entry411528%_
                           _%x411531%_
                           _%y411534%_
                           _%stx411537%_
                           _%facts411540%_)))))
                 (_%op411563%_
                  (if _%direct?411561%_
                      (##unchecked-structure-ref _%entry411499%_ '5 '#f '#f)
                      (##unchecked-structure-ref _%entry411499%_ '6 '#f '#f))))
            (if _%op411563%_
                (if _%last?411520%_
                    (reverse (cons _%op411563%_ _%steps411513%_))
                    (let ((_%literal411566%_
                           (let ((__tmp415623
                                  (##unchecked-structure-ref
                                   _%entry411499%_
                                   '1
                                   '#f
                                   '#f)))
                             (##fast-call
                              gxc#inference-integer-result
                              __tmp415623
                              _%left411511%_
                              _%right411518%_))))
                      (if (or (not _%literal411566%_)
                              (let ()
                                (##fast-call
                                 gxc#compile-target-fixnum?
                                 _%literal411566%_)))
                          (let ((__tmp415626
                                 (let ((_%$e411571%_ _%literal411566%_))
                                   (if _%$e411571%_ _%$e411571%_ (##gensym))))
                                (__tmp415625 (cdr _%rest411512%_))
                                (__tmp415624
                                 (cons _%op411563%_ _%steps411513%_)))
                            (declare (not safe))
                            (_%loop411509%_
                             __tmp415626
                             __tmp415625
                             __tmp415624))
                          '#f)))
                '#f))))))
  (define gxc#arithmetic-fold-steps
    (lambda (_%self411453%_
             _%stx411454%_
             _%entry411455%_
             _%operands411456%_
             _%asserted411457%_)
      (let* ((_%self411466%_ _%self411453%_) (_%entry411471%_ _%entry411455%_))
        (gxc#__arithmetic-fold-steps
         _%self411466%_
         _%stx411454%_
         _%entry411471%_
         _%operands411456%_
         _%asserted411457%_))))
  (define gxc#__emit-arithmetic-fold
    (lambda (_%id411394%_ _%operands411395%_ _%steps411396%_ _%entry411397%_)
      (let ((_%entry411406%_ _%entry411397%_))
        (letrec ((_%fold411418%_
                  (lambda (_%left411439%_ _%rest411440%_ _%steps411441%_)
                    (let ((_%call411443%_
                           (cons '%#call
                                 (cons (cons '%#ref
                                             (cons (car _%steps411441%_) '()))
                                       (cons _%left411439%_
                                             (cons (car _%rest411440%_)
                                                   '()))))))
                      (if (null? (cdr _%steps411441%_))
                          _%call411443%_
                          (if (eq? (car _%steps411441%_)
                                   (##unchecked-structure-ref
                                    _%entry411406%_
                                    '5
                                    '#f
                                    '#f))
                              (let ((__tmp415629 (cdr _%rest411440%_))
                                    (__tmp415628 (cdr _%steps411441%_)))
                                (declare (not safe))
                                (_%fold411418%_
                                 _%call411443%_
                                 __tmp415629
                                 __tmp415628))
                              (let* ((_%value411448%_
                                      (let ()
                                        (##fast-call
                                         gxc#generate-runtime-temporary__0)))
                                     (_%ref411450%_
                                      (cons '%#ref
                                            (cons _%value411448%_ '()))))
                                (cons '%#let-values
                                      (cons (cons (cons (cons _%value411448%_
                                                              '())
                                                        (cons _%call411443%_
                                                              '()))
                                                  '())
                                            (cons (cons '%#if
                                                        (cons _%ref411450%_
                                                              (cons (let ((__tmp415631
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   (cdr _%rest411440%_))
                                  (__tmp415630 (cdr _%steps411441%_)))
                              (declare (not safe))
                              (_%fold411418%_
                               _%ref411450%_
                               __tmp415631
                               __tmp415630))
                            (cons (cons '%#quote (cons '#f '())) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '()))))))))))
          (if (and (null? (cdr _%steps411396%_))
                   (eq? (car _%steps411396%_)
                        (##unchecked-structure-ref
                         _%entry411406%_
                         '5
                         '#f
                         '#f)))
              (cons '%#call
                    (cons (cons '%#ref
                                (cons (##unchecked-structure-ref
                                       _%entry411406%_
                                       '5
                                       '#f
                                       '#f)
                                      '()))
                          _%operands411395%_))
              (let* ((_%ids411422%_
                      (map (lambda (_%_411420%_)
                             (let ()
                               (##fast-call
                                gxc#generate-runtime-temporary__0)))
                           _%operands411395%_))
                     (_%refs411426%_
                      (map (lambda (_%id411424%_)
                             (cons '%#ref (cons _%id411424%_ '())))
                           _%ids411422%_))
                     (_%fast411428%_
                      (let ((__tmp415633 (car _%refs411426%_))
                            (__tmp415632 (cdr _%refs411426%_)))
                        (declare (not safe))
                        (_%fold411418%_
                         __tmp415633
                         __tmp415632
                         _%steps411396%_))))
                (cons '%#let-values
                      (cons (map (lambda (_%id411431%_ _%expr411432%_)
                                   (cons (cons _%id411431%_ '())
                                         (cons _%expr411432%_ '())))
                                 _%ids411422%_
                                 _%operands411395%_)
                            (cons (if (memq (##unchecked-structure-ref
                                             _%entry411406%_
                                             '6
                                             '#f
                                             '#f)
                                            _%steps411396%_)
                                      (let* ((_%value411434%_
                                              (let ()
                                                (##fast-call
                                                 gxc#generate-runtime-temporary__0)))
                                             (_%ref411436%_
                                              (cons '%#ref
                                                    (cons _%value411434%_
                                                          '()))))
                                        (cons '%#let-values
                                              (cons (cons (cons (cons _%value411434%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '())
                        (cons _%fast411428%_ '()))
                  '())
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons '%#if
                                                                (cons _%ref411436%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%ref411436%_
                                    (cons (cons '%#call
                                                (cons (cons '%#ref
                                                            (cons _%id411394%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              _%refs411426%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '()))))
                  '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      _%fast411428%_)
                                  '())))))))))
  (define gxc#emit-arithmetic-fold
    (lambda (_%id411370%_ _%operands411371%_ _%steps411372%_ _%entry411373%_)
      (let ((_%entry411382%_ _%entry411373%_))
        (gxc#__emit-arithmetic-fold
         _%id411370%_
         _%operands411371%_
         _%steps411372%_
         _%entry411382%_))))
  (define gxc#select-arithmetic
    (lambda (_%self411248%_
             _%stx411249%_
             _%id411250%_
             _%args411251%_
             _%entries411252%_
             _%asserted411253%_
             _%domain-of411254%_
             _%use411255%_)
      (let ((_%$%count411256411258%_ (length _%args411251%_)))
        (if _%$%count411256411258%_
            (let* ((_%count411260%_ _%$%count411256411258%_)
                   (_%$%_411261411263%_ (pair? _%args411251%_)))
              (if _%$%_411261411263%_
                  (let* ((_%_411265%_ _%$%_411261411263%_)
                         (_%$%domain411266411268%_
                          (_%domain-of411254%_ (car _%args411251%_))))
                    (if _%$%domain411266411268%_
                        (let* ((_%domain411270%_ _%$%domain411266411268%_)
                               (_%$%entry411271411316%_
                                (let ((__tmp415634
                                       (lambda (_%entry411273%_)
                                         (let ((_%entry411289%_
                                                _%entry411273%_))
                                           (if (eq? _%domain411270%_
                                                    (##unchecked-structure-ref
                                                     _%entry411289%_
                                                     '4
                                                     '#f
                                                     '#f))
                                               (let* ((_%entry411301%_
                                                       _%entry411289%_)
                                                      (_%count411304%_
                                                       _%count411260%_)
                                                      (_%entry411308%_
                                                       _%entry411301%_))
                                                 (gxc#__arithmetic-accepts?
                                                  _%entry411308%_
                                                  _%count411304%_))
                                               '#f)))))
                                  (##fast-call
                                   find
                                   __tmp415634
                                   _%entries411252%_))))
                          (if _%$%entry411271411316%_
                              (let* ((_%entry411318%_ _%$%entry411271411316%_)
                                     (_%$%_411319411323%_
                                      (let ((__tmp415636
                                             (lambda (_%arg411321%_)
                                               (eq? _%domain411270%_
                                                    (_%domain-of411254%_
                                                     _%arg411321%_))))
                                            (__tmp415635 (cdr _%args411251%_)))
                                        (##fast-call
                                         andmap__0
                                         __tmp415636
                                         __tmp415635))))
                                (if _%$%_411319411323%_
                                    (let* ((_%_411325%_ _%$%_411319411323%_)
                                           (_%entry411328%_ _%entry411318%_))
                                      (if (##unchecked-structure-ref
                                           _%entry411328%_
                                           '8
                                           '#f
                                           '#f)
                                          (let ((_%$%steps411335411366%_
                                                 (let* ((_%self411337%_
                                                         _%self411248%_)
                                                        (_%stx411340%_
                                                         _%stx411249%_)
                                                        (_%entry411343%_
                                                         _%entry411328%_)
                                                        (_%operands411346%_
                                                         _%args411251%_)
                                                        (_%asserted411349%_
                                                         (if (eq? (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##fast-call gxc#proof-operator _%id411250%_))
                          (##unchecked-structure-ref
                           _%entry411328%_
                           '1
                           '#f
                           '#f))
                     _%asserted411253%_
                     '#f))
                (_%self411353%_ _%self411337%_)
                (_%entry411362%_ _%entry411343%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (gxc#__arithmetic-fold-steps
                                                    _%self411353%_
                                                    _%stx411340%_
                                                    _%entry411362%_
                                                    _%operands411346%_
                                                    _%asserted411349%_))))
                                            (if _%$%steps411335411366%_
                                                (let ((_%steps411368%_
                                                       _%$%steps411335411366%_))
                                                  (_%use411255%_
                                                   _%entry411328%_
                                                   _%steps411368%_))
                                                '#f))
                                          (_%use411255%_ _%entry411328%_ '#f)))
                                    '#f))
                              '#f))
                        '#f))
                  '#f))
            '#f))))
  (define gxc#__arithmetic-result-domain
    (lambda (_%entry411226%_ _%steps411227%_)
      (let ((_%entry411236%_ _%entry411226%_))
        (if (and _%steps411227%_
                 (memq (##unchecked-structure-ref _%entry411236%_ '6 '#f '#f)
                       _%steps411227%_))
            'guarded
            (##unchecked-structure-ref _%entry411236%_ '7 '#f '#f)))))
  (define gxc#arithmetic-result-domain
    (lambda (_%entry411204%_ _%steps411205%_)
      (let ((_%entry411214%_ _%entry411204%_))
        (gxc#__arithmetic-result-domain _%entry411214%_ _%steps411205%_))))
  (define gxc#arithmetic-result-refiner
    (lambda (_%pass411073%_)
      (if _%pass411073%_
          (let ((_%calls411075%_
                 (##unchecked-structure-ref
                  (##direct-structure-ref
                   _%pass411073%_
                   '1
                   gxc#::arithmetic::t
                   '#f)
                  '1
                  '#f
                  '#f))
                (_%classes411078%_
                 (##structure-ref
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-optimizer-info))
                  '5
                  gxc#optimizer-info::t
                  '#f)))
            (lambda (_%stx411080%_
                     _%id411081%_
                     _%args411082%_
                     _%declared411083%_)
              (let ((_%$%entries411084411118%_
                     (let* ((_%h411092%_ _%calls411075%_)
                            (_%key411095%_
                             (let ()
                               (##fast-call
                                gxc#identifier-symbol
                                _%id411081%_)))
                            (_%key411116%_
                             (let ((_%owner411108%_ _%h411092%_)
                                   (_%candidate411110%_ _%key411095%_))
                               _%candidate411110%_)))
                       (##fast-call __hash-get _%h411092%_ _%key411116%_))))
                (if _%$%entries411084411118%_
                    (let* ((_%entries411121%_ _%$%entries411084411118%_)
                           (_%$%domain411123411125%_
                            (gxc#arithmetic-class _%declared411083%_)))
                      (if _%$%domain411123411125%_
                          (let* ((_%domain411127%_ _%$%domain411123411125%_)
                                 (_%$%_411128411130%_
                                  (not (eq? _%domain411127%_
                                            (##direct-structure-ref
                                             (car _%entries411121%_)
                                             '7
                                             gxc#arithmetic-entry::t
                                             '#f)))))
                            (if _%$%_411128411130%_
                                (let* ((_%_411132%_ _%$%_411128411130%_)
                                       (_%$%_411133411135%_
                                        (let ()
                                          (##fast-call
                                           gxc#proof-operator
                                           _%id411081%_))))
                                  (if _%$%_411133411135%_
                                      (let* ((_%_411137%_ _%$%_411133411135%_)
                                             (_%$%result411138411165%_
                                              (gxc#select-arithmetic
                                               _%pass411073%_
                                               _%stx411080%_
                                               _%id411081%_
                                               _%args411082%_
                                               _%entries411121%_
                                               '#f
                                               (lambda (_%$%g411139411141%_)
                                                 (let* ((_%self411144%_
                                                         _%pass411073%_)
                                                        (_%expr411147%_
                                                         _%$%g411139411141%_)
                                                        (_%self411151%_
                                                         _%self411144%_))
                                                   (gxc#__arithmetic-domain
                                                    _%self411151%_
                                                    _%expr411147%_)))
                                               gxc#arithmetic-result-domain)))
                                        (if _%$%result411138411165%_
                                            (let ((_%result411167%_
                                                   _%$%result411138411165%_))
                                              (if (eq? _%result411167%_
                                                       'guarded)
                                                  '#f
                                                  (let* ((_%h411178%_
                                                          _%classes411078%_)
                                                         (_%key411181%_
                                                          _%result411167%_)
                                                         (_%key411202%_
                                                          (let ((_%owner411194%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%h411178%_)
                        (_%candidate411196%_ _%key411181%_))
                    _%candidate411196%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     __hash-get
                                                     _%h411178%_
                                                     _%key411202%_))))
                                            '#f))
                                      '#f))
                                '#f))
                          '#f))
                    '#f))))
          '#f)))
  (define gxc#lower-arithmetic
    (lambda (_%self410991%_
             _%stx410992%_
             _%id410993%_
             _%args410994%_
             _%entries410995%_
             _%asserted410996%_)
      (let* ((_%args411002%_
              (map (lambda (_%$%g410997410999%_)
                     (let ()
                       (##fast-call
                        gxc#compile-e__1
                        _%self410991%_
                        _%$%g410997410999%_)))
                   _%args410994%_))
             (__tmp415637
              (let ((_%$e411070%_
                     (gxc#select-arithmetic
                      _%self410991%_
                      _%stx410992%_
                      _%id410993%_
                      _%args411002%_
                      _%entries410995%_
                      _%asserted410996%_
                      (lambda (_%$%g411003411005%_)
                        (let* ((_%self411008%_ _%self410991%_)
                               (_%expr411011%_ _%$%g411003411005%_)
                               (_%self411015%_ _%self411008%_))
                          (gxc#__arithmetic-domain
                           _%self411015%_
                           _%expr411011%_)))
                      (lambda (_%entry411025%_ _%steps411026%_)
                        (let ((_%entry411035%_ _%entry411025%_))
                          (if _%steps411026%_
                              (let* ((_%id411047%_ _%id410993%_)
                                     (_%operands411050%_ _%args411002%_)
                                     (_%steps411053%_ _%steps411026%_)
                                     (_%entry411056%_ _%entry411035%_)
                                     (_%entry411060%_ _%entry411056%_))
                                (gxc#__emit-arithmetic-fold
                                 _%id411047%_
                                 _%operands411050%_
                                 _%steps411053%_
                                 _%entry411060%_))
                              (cons '%#call
                                    (cons (cons '%#ref
                                                (cons (##unchecked-structure-ref
                                                       _%entry411035%_
                                                       '5
                                                       '#f
                                                       '#f)
                                                      '()))
                                          _%args411002%_))))))))
                (if _%$e411070%_
                    _%$e411070%_
                    (cons '%#call
                          (cons (cons '%#ref (cons _%id410993%_ '()))
                                _%args411002%_))))))
        (##fast-call gxc#xform-wrap-source __tmp415637 _%stx410992%_))))
  (define gxc#__arithmetic-source-domain
    (lambda (_%self410799%_ _%expr410800%_ _%asserted410801%_)
      (let* ((_%self410810%_ _%self410799%_)
             (_%domain410971%_
              (let* ((_%__stx415193415194%_ _%expr410800%_)
                     (_%$%g410823410843%_
                      (lambda ()
                        (let ()
                          (declare (not safe))
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid match target"
                           _%__stx415193415194%_)))))
                (let ((_%__kont415195415196%_
                       (lambda (_%$%g410825410887%_ _%$%g410826410888%_)
                         (let ((_%$%entries410905410939%_
                                (let* ((_%h410913%_
                                        (##unchecked-structure-ref
                                         (##unchecked-structure-ref
                                          _%self410810%_
                                          '1
                                          '#f
                                          '#f)
                                         '1
                                         '#f
                                         '#f))
                                       (_%key410916%_
                                        (let ()
                                          (##fast-call
                                           gxc#proof-operator
                                           _%$%g410826410888%_)))
                                       (_%key410937%_
                                        (let ((_%owner410929%_ _%h410913%_)
                                              (_%candidate410931%_
                                               _%key410916%_))
                                          _%candidate410931%_)))
                                  (##fast-call
                                   __hash-get
                                   _%h410913%_
                                   _%key410937%_))))
                           (if _%$%entries410905410939%_
                               (let ((_%entries410942%_
                                      _%$%entries410905410939%_))
                                 (gxc#select-arithmetic
                                  _%self410810%_
                                  _%expr410800%_
                                  _%$%g410826410888%_
                                  _%$%g410825410887%_
                                  _%entries410942%_
                                  _%asserted410801%_
                                  (lambda (_%$%g410944410946%_)
                                    (let* ((_%self410949%_ _%self410810%_)
                                           (_%expr410952%_ _%$%g410944410946%_)
                                           (_%asserted410955%_ '#f)
                                           (_%self410959%_ _%self410949%_))
                                      (gxc#__arithmetic-source-domain
                                       _%self410959%_
                                       _%expr410952%_
                                       _%asserted410955%_)))
                                  gxc#arithmetic-result-domain))
                               '#f))))
                      (_%__kont415197415198%_ (lambda () '#f)))
                  (if (let () (##fast-call gx#stx-pair? _%__stx415193415194%_))
                      (let ((_%$%e410827410855%_
                             (let ()
                               (##fast-call gx#stx-e _%__stx415193415194%_))))
                        (let ((_%$%tl410829410860%_
                               (##cdr _%$%e410827410855%_))
                              (_%$%hd410828410858%_
                               (##car _%$%e410827410855%_)))
                          (if (let ()
                                (##fast-call
                                 gx#identifier?
                                 _%$%hd410828410858%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-eq?
                                     '%#call
                                     _%$%hd410828410858%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl410829410860%_))
                                      (let ((_%$%e410830410863%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl410829410860%_))))
                                        (let ((_%$%tl410832410868%_
                                               (##cdr _%$%e410830410863%_))
                                              (_%$%hd410831410866%_
                                               (##car _%$%e410830410863%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%hd410831410866%_))
                                              (let ((_%$%e410833410871%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%hd410831410866%_))))
                                                (let ((_%$%tl410835410876%_
                                                       (##cdr _%$%e410833410871%_))
                                                      (_%$%hd410834410874%_
                                                       (##car _%$%e410833410871%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#identifier?
                                                         _%$%hd410834410874%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-eq?
                                                             '%#ref
                                                             _%$%hd410834410874%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%tl410835410876%_))
                      (let ((_%$%e410836410879%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl410835410876%_))))
                        (let ((_%$%tl410838410884%_
                               (##cdr _%$%e410836410879%_))
                              (_%$%hd410837410882%_
                               (##car _%$%e410836410879%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-null?
                                 _%$%tl410838410884%_))
                              (_%__kont415195415196%_
                               _%$%tl410832410868%_
                               _%$%hd410837410882%_)
                              (_%__kont415197415198%_))))
                      (_%__kont415197415198%_))
                  (_%__kont415197415198%_))
              (_%__kont415197415198%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont415197415198%_))))
                                      (_%__kont415197415198%_))
                                  (_%__kont415197415198%_))
                              (_%__kont415197415198%_))))
                      (_%__kont415197415198%_))))))
        (if (or (not _%domain410971%_) (eq? _%domain410971%_ 'guarded))
            (let* ((_%self410976%_ _%self410810%_)
                   (_%expr410979%_ _%expr410800%_)
                   (_%self410983%_ _%self410976%_))
              (gxc#__arithmetic-domain _%self410983%_ _%expr410979%_))
            _%domain410971%_))))
  (define gxc#arithmetic-source-domain
    (lambda (_%self410776%_ _%expr410777%_ _%asserted410778%_)
      (let ((_%self410787%_ _%self410776%_))
        (gxc#__arithmetic-source-domain
         _%self410787%_
         _%expr410777%_
         _%asserted410778%_))))
  (define gxc#__arithmetic-expression
    (lambda (_%self410585%_ _%stx410586%_ _%asserted410587%_)
      (let* ((_%self410596%_ _%self410585%_)
             (_%__stx415235415236%_ _%stx410586%_)
             (_%$%g410609410638%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx415235415236%_)))))
        (let ((_%__kont415237415238%_
               (lambda (_%$%g410611410704%_ _%$%g410612410705%_)
                 (let ((_%$%entries410726410760%_
                        (let* ((_%h410734%_
                                (##unchecked-structure-ref
                                 (##unchecked-structure-ref
                                  _%self410596%_
                                  '1
                                  '#f
                                  '#f)
                                 '1
                                 '#f
                                 '#f))
                               (_%key410737%_
                                (let ()
                                  (##fast-call
                                   gxc#proof-operator
                                   _%$%g410612410705%_)))
                               (_%key410758%_
                                (let ((_%owner410750%_ _%h410734%_)
                                      (_%candidate410752%_ _%key410737%_))
                                  _%candidate410752%_)))
                          (##fast-call __hash-get _%h410734%_ _%key410758%_))))
                   (if _%$%entries410726410760%_
                       (let ((_%entries410763%_ _%$%entries410726410760%_))
                         (gxc#lower-arithmetic
                          _%self410596%_
                          _%stx410586%_
                          _%$%g410612410705%_
                          (let ((__tmp415638
                                 (lambda (_%$%g410765410768%_
                                          _%$%g410766410770%_)
                                   (cons _%$%g410765410768%_
                                         _%$%g410766410770%_))))
                            (##fast-call
                             foldr__0
                             __tmp415638
                             '()
                             _%$%g410611410704%_))
                          _%entries410763%_
                          _%asserted410587%_))
                       '#f))))
              (_%__kont415241415242%_ (lambda () '#f)))
          (let ((_%__match415284415285%_
                 (lambda (_%$%e410613410650%_
                          _%$%hd410614410653%_
                          _%$%tl410615410655%_
                          _%$%e410616410658%_
                          _%$%hd410617410661%_
                          _%$%tl410618410663%_
                          _%$%e410619410666%_
                          _%$%hd410620410669%_
                          _%$%tl410621410671%_
                          _%$%e410622410674%_
                          _%$%hd410623410677%_
                          _%$%tl410624410679%_
                          _%__splice415239415240%_
                          _%$%target410625410682%_
                          _%$%tl410627410684%_)
                   (letrec ((_%$%loop410628410687%_
                             (lambda (_%$%hd410626410690%_
                                      _%$%arg410632410692%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd410626410690%_))
                                   (let ((_%$%e410629410694%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd410626410690%_))))
                                     (let ((_%$%lp-tl410631410699%_
                                            (##cdr _%$%e410629410694%_))
                                           (_%$%lp-hd410630410697%_
                                            (##car _%$%e410629410694%_)))
                                       (let ((__tmp415639
                                              (cons _%$%lp-hd410630410697%_
                                                    _%$%arg410632410692%_)))
                                         (declare (not safe))
                                         (_%$%loop410628410687%_
                                          _%$%lp-tl410631410699%_
                                          __tmp415639))))
                                   (let ((_%$%arg410633410702%_
                                          (reverse _%$%arg410632410692%_)))
                                     (_%__kont415237415238%_
                                      _%$%arg410633410702%_
                                      _%$%hd410623410677%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop410628410687%_
                        _%$%target410625410682%_
                        '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx415235415236%_))
                (let ((_%$%e410613410650%_
                       (let () (##fast-call gx#stx-e _%__stx415235415236%_))))
                  (let ((_%$%tl410615410655%_ (##cdr _%$%e410613410650%_))
                        (_%$%hd410614410653%_ (##car _%$%e410613410650%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd410614410653%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#call
                               _%$%hd410614410653%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl410615410655%_))
                                (let ((_%$%e410616410658%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl410615410655%_))))
                                  (let ((_%$%tl410618410663%_
                                         (##cdr _%$%e410616410658%_))
                                        (_%$%hd410617410661%_
                                         (##car _%$%e410616410658%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd410617410661%_))
                                        (let ((_%$%e410619410666%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd410617410661%_))))
                                          (let ((_%$%tl410621410671%_
                                                 (##cdr _%$%e410619410666%_))
                                                (_%$%hd410620410669%_
                                                 (##car _%$%e410619410666%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#identifier?
                                                   _%$%hd410620410669%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-eq?
                                                       '%#ref
                                                       _%$%hd410620410669%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl410621410671%_))
                                                        (let ((_%$%e410622410674%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl410621410671%_))))
                  (let ((_%$%tl410624410679%_ (##cdr _%$%e410622410674%_))
                        (_%$%hd410623410677%_ (##car _%$%e410622410674%_)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl410624410679%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-pair/null?
                               _%$%tl410618410663%_))
                            (let ((_%__splice415239415240%_
                                   (let ()
                                     (##fast-call
                                      gx#syntax-split-splice->vector
                                      _%$%tl410618410663%_
                                      '0))))
                              (let ((_%$%tl410627410684%_
                                     (##vector-ref
                                      _%__splice415239415240%_
                                      '1))
                                    (_%$%target410625410682%_
                                     (##vector-ref
                                      _%__splice415239415240%_
                                      '0)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl410627410684%_))
                                    (_%__match415284415285%_
                                     _%$%e410613410650%_
                                     _%$%hd410614410653%_
                                     _%$%tl410615410655%_
                                     _%$%e410616410658%_
                                     _%$%hd410617410661%_
                                     _%$%tl410618410663%_
                                     _%$%e410619410666%_
                                     _%$%hd410620410669%_
                                     _%$%tl410621410671%_
                                     _%$%e410622410674%_
                                     _%$%hd410623410677%_
                                     _%$%tl410624410679%_
                                     _%__splice415239415240%_
                                     _%$%target410625410682%_
                                     _%$%tl410627410684%_)
                                    (_%__kont415241415242%_))))
                            (_%__kont415241415242%_))
                        (_%__kont415241415242%_))))
                (_%__kont415241415242%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont415241415242%_))
                                                (_%__kont415241415242%_))))
                                        (_%__kont415241415242%_))))
                                (_%__kont415241415242%_))
                            (_%__kont415241415242%_))
                        (_%__kont415241415242%_))))
                (_%__kont415241415242%_)))))))
  (define gxc#arithmetic-expression
    (lambda (_%self410562%_ _%stx410563%_ _%asserted410564%_)
      (let ((_%self410573%_ _%self410562%_))
        (gxc#__arithmetic-expression
         _%self410573%_
         _%stx410563%_
         _%asserted410564%_))))
  (define gxc#__arithmetic-annotation%
    (lambda (_%self410303%_ _%stx410304%_)
      (let* ((_%self410313%_ _%self410303%_)
             (_%__stx415287415288%_ _%stx410304%_)
             (_%$%g410326410371%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx415287415288%_)))))
        (let ((_%__kont415289415290%_
               (lambda (_%$%g410328410477%_
                        _%$%g410329410478%_
                        _%$%g410330410479%_)
                 (let ((_%entries410544%_
                        (let* ((_%h410518%_
                                (##unchecked-structure-ref
                                 (##unchecked-structure-ref
                                  _%self410313%_
                                  '1
                                  '#f
                                  '#f)
                                 '1
                                 '#f
                                 '#f))
                               (_%key410521%_
                                (let ()
                                  (##fast-call
                                   gxc#proof-operator
                                   _%$%g410329410478%_)))
                               (_%key410542%_
                                (let ((_%owner410534%_ _%h410518%_)
                                      (_%candidate410536%_ _%key410521%_))
                                  _%candidate410536%_)))
                          (##fast-call __hash-get _%h410518%_ _%key410542%_))))
                   (if _%entries410544%_
                       (let* ((_%asserted410547%_
                               (gxc#arithmetic-class
                                (let ((__tmp415640
                                       (cons (let ()
                                               (##fast-call
                                                gx#datum->syntax__0
                                                '#f
                                                '@type))
                                             (cons _%$%g410330410479%_ '()))))
                                  (##fast-call
                                   gxc#basic-expression-type-annotation-typedecl
                                   _%stx410304%_
                                   __tmp415640))))
                              (_%value410556%_
                               (gxc#lower-arithmetic
                                _%self410313%_
                                (let ()
                                  (##fast-call
                                   gx#stx-list-ref
                                   _%stx410304%_
                                   '2))
                                _%$%g410329410478%_
                                (let ((__tmp415641
                                       (lambda (_%$%g410548410551%_
                                                _%$%g410549410553%_)
                                         (cons _%$%g410548410551%_
                                               _%$%g410549410553%_))))
                                  (##fast-call
                                   foldr__0
                                   __tmp415641
                                   '()
                                   _%$%g410328410477%_))
                                _%entries410544%_
                                _%asserted410547%_))
                              (__tmp415642
                               (cons '%#begin-annotation
                                     (cons (cons (let ()
                                                   (##fast-call
                                                    gx#datum->syntax__0
                                                    '#f
                                                    '@type))
                                                 (cons _%$%g410330410479%_
                                                       '()))
                                           (cons _%value410556%_ '())))))
                         (##fast-call
                          gxc#xform-wrap-source
                          __tmp415642
                          _%stx410304%_))
                       (let ()
                         (##fast-call
                          gxc#xform-begin-annotation%
                          _%self410313%_
                          _%stx410304%_))))))
              (_%__kont415293415294%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#xform-begin-annotation%
                    _%self410313%_
                    _%stx410304%_)))))
          (let ((_%__match415372415373%_
                 (lambda (_%$%e410331410383%_
                          _%$%hd410332410386%_
                          _%$%tl410333410388%_
                          _%$%e410334410391%_
                          _%$%hd410335410394%_
                          _%$%tl410336410396%_
                          _%$%e410337410399%_
                          _%$%hd410338410402%_
                          _%$%tl410339410404%_
                          _%$%e410340410407%_
                          _%$%hd410341410410%_
                          _%$%tl410342410412%_
                          _%$%e410343410415%_
                          _%$%hd410344410418%_
                          _%$%tl410345410420%_
                          _%$%e410346410423%_
                          _%$%hd410347410426%_
                          _%$%tl410348410428%_
                          _%$%e410349410431%_
                          _%$%hd410350410434%_
                          _%$%tl410351410436%_
                          _%$%e410352410439%_
                          _%$%hd410353410442%_
                          _%$%tl410354410444%_
                          _%$%e410355410447%_
                          _%$%hd410356410450%_
                          _%$%tl410357410452%_
                          _%__splice415291415292%_
                          _%$%target410358410455%_
                          _%$%tl410360410457%_)
                   (letrec ((_%$%loop410361410460%_
                             (lambda (_%$%hd410359410463%_
                                      _%$%arg410365410465%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd410359410463%_))
                                   (let ((_%$%e410362410467%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd410359410463%_))))
                                     (let ((_%$%lp-tl410364410472%_
                                            (##cdr _%$%e410362410467%_))
                                           (_%$%lp-hd410363410470%_
                                            (##car _%$%e410362410467%_)))
                                       (let ((__tmp415643
                                              (cons _%$%lp-hd410363410470%_
                                                    _%$%arg410365410465%_)))
                                         (declare (not safe))
                                         (_%$%loop410361410460%_
                                          _%$%lp-tl410364410472%_
                                          __tmp415643))))
                                   (let ((_%$%arg410366410475%_
                                          (reverse _%$%arg410365410465%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl410345410420%_))
                                         (_%__kont415289415290%_
                                          _%$%arg410366410475%_
                                          _%$%hd410356410450%_
                                          _%$%hd410341410410%_)
                                         (_%__kont415293415294%_)))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop410361410460%_
                        _%$%target410358410455%_
                        '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx415287415288%_))
                (let ((_%$%e410331410383%_
                       (let () (##fast-call gx#stx-e _%__stx415287415288%_))))
                  (let ((_%$%tl410333410388%_ (##cdr _%$%e410331410383%_))
                        (_%$%hd410332410386%_ (##car _%$%e410331410383%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl410333410388%_))
                        (let ((_%$%e410334410391%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl410333410388%_))))
                          (let ((_%$%tl410336410396%_
                                 (##cdr _%$%e410334410391%_))
                                (_%$%hd410335410394%_
                                 (##car _%$%e410334410391%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd410335410394%_))
                                (let ((_%$%e410337410399%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd410335410394%_))))
                                  (let ((_%$%tl410339410404%_
                                         (##cdr _%$%e410337410399%_))
                                        (_%$%hd410338410402%_
                                         (##car _%$%e410337410399%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd410338410402%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@type
                                               _%$%hd410338410402%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl410339410404%_))
                                                (let ((_%$%e410340410407%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl410339410404%_))))
                                                  (let ((_%$%tl410342410412%_
                                                         (##cdr _%$%e410340410407%_))
                                                        (_%$%hd410341410410%_
                                                         (##car _%$%e410340410407%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl410342410412%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl410336410396%_))
                                                            (let ((_%$%e410343410415%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl410336410396%_))))
                      (let ((_%$%tl410345410420%_ (##cdr _%$%e410343410415%_))
                            (_%$%hd410344410418%_ (##car _%$%e410343410415%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd410344410418%_))
                            (let ((_%$%e410346410423%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd410344410418%_))))
                              (let ((_%$%tl410348410428%_
                                     (##cdr _%$%e410346410423%_))
                                    (_%$%hd410347410426%_
                                     (##car _%$%e410346410423%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd410347410426%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#call
                                           _%$%hd410347410426%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl410348410428%_))
                                            (let ((_%$%e410349410431%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl410348410428%_))))
                                              (let ((_%$%tl410351410436%_
                                                     (##cdr _%$%e410349410431%_))
                                                    (_%$%hd410350410434%_
                                                     (##car _%$%e410349410431%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd410350410434%_))
                                                    (let ((_%$%e410352410439%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd410350410434%_))))
                                                      (let ((_%$%tl410354410444%_
                                                             (##cdr _%$%e410352410439%_))
                                                            (_%$%hd410353410442%_
                                                             (##car _%$%e410352410439%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd410353410442%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-eq? '%#ref _%$%hd410353410442%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl410354410444%_))
                            (let ((_%$%e410355410447%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl410354410444%_))))
                              (let ((_%$%tl410357410452%_
                                     (##cdr _%$%e410355410447%_))
                                    (_%$%hd410356410450%_
                                     (##car _%$%e410355410447%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl410357410452%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair/null?
                                           _%$%tl410351410436%_))
                                        (let ((_%__splice415291415292%_
                                               (let ()
                                                 (##fast-call
                                                  gx#syntax-split-splice->vector
                                                  _%$%tl410351410436%_
                                                  '0))))
                                          (let ((_%$%tl410360410457%_
                                                 (##vector-ref
                                                  _%__splice415291415292%_
                                                  '1))
                                                (_%$%target410358410455%_
                                                 (##vector-ref
                                                  _%__splice415291415292%_
                                                  '0)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl410360410457%_))
                                                (_%__match415372415373%_
                                                 _%$%e410331410383%_
                                                 _%$%hd410332410386%_
                                                 _%$%tl410333410388%_
                                                 _%$%e410334410391%_
                                                 _%$%hd410335410394%_
                                                 _%$%tl410336410396%_
                                                 _%$%e410337410399%_
                                                 _%$%hd410338410402%_
                                                 _%$%tl410339410404%_
                                                 _%$%e410340410407%_
                                                 _%$%hd410341410410%_
                                                 _%$%tl410342410412%_
                                                 _%$%e410343410415%_
                                                 _%$%hd410344410418%_
                                                 _%$%tl410345410420%_
                                                 _%$%e410346410423%_
                                                 _%$%hd410347410426%_
                                                 _%$%tl410348410428%_
                                                 _%$%e410349410431%_
                                                 _%$%hd410350410434%_
                                                 _%$%tl410351410436%_
                                                 _%$%e410352410439%_
                                                 _%$%hd410353410442%_
                                                 _%$%tl410354410444%_
                                                 _%$%e410355410447%_
                                                 _%$%hd410356410450%_
                                                 _%$%tl410357410452%_
                                                 _%__splice415291415292%_
                                                 _%$%target410358410455%_
                                                 _%$%tl410360410457%_)
                                                (_%__kont415293415294%_))))
                                        (_%__kont415293415294%_))
                                    (_%__kont415293415294%_))))
                            (_%__kont415293415294%_))
                        (_%__kont415293415294%_))
                    (_%__kont415293415294%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont415293415294%_))))
                                            (_%__kont415293415294%_))
                                        (_%__kont415293415294%_))
                                    (_%__kont415293415294%_))))
                            (_%__kont415293415294%_))))
                    (_%__kont415293415294%_))
                (_%__kont415293415294%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont415293415294%_))
                                            (_%__kont415293415294%_))
                                        (_%__kont415293415294%_))))
                                (_%__kont415293415294%_))))
                        (_%__kont415293415294%_))))
                (_%__kont415293415294%_)))))))
  (define gxc#arithmetic-annotation%
    (lambda (_%self410281%_ _%stx410282%_)
      (let ((_%self410291%_ _%self410281%_))
        (gxc#__arithmetic-annotation% _%self410291%_ _%stx410282%_))))
  (define gxc#__loop-for
    (lambda (_%self410257%_ _%id410258%_)
      (let ((_%self410267%_ _%self410257%_))
        (if (pair? (##unchecked-structure-ref _%self410267%_ '5 '#f '#f))
            (let ((__tmp415645
                   (lambda (_%loop410279%_)
                     (let ((__tmp415646
                            (##unchecked-structure-ref
                             _%loop410279%_
                             '1
                             '#f
                             '#f)))
                       (##fast-call
                        gxc#compile-free-identifier=?
                        __tmp415646
                        _%id410258%_))))
                  (__tmp415644
                   (##unchecked-structure-ref _%self410267%_ '5 '#f '#f)))
              (##fast-call find __tmp415645 __tmp415644))
            '#f))))
  (define gxc#loop-for
    (lambda (_%self410235%_ _%id410236%_)
      (let ((_%self410245%_ _%self410235%_))
        (gxc#__loop-for _%self410245%_ _%id410236%_))))
  (define gxc#arithmetic-loop-args
    (lambda (_%self410205%_ _%args410206%_ _%assertions410207%_)
      (map (lambda (_%arg410209%_ _%asserted410210%_)
             (let ((_%$e410232%_
                    (if _%asserted410210%_
                        (let* ((_%self410212%_ _%self410205%_)
                               (_%stx410215%_ _%arg410209%_)
                               (_%asserted410218%_ _%asserted410210%_)
                               (_%self410222%_ _%self410212%_))
                          (gxc#__arithmetic-expression
                           _%self410222%_
                           _%stx410215%_
                           _%asserted410218%_))
                        '#f)))
               (if _%$e410232%_
                   _%$e410232%_
                   (let ()
                     (##fast-call
                      gxc#compile-e__1
                      _%self410205%_
                      _%arg410209%_)))))
           _%args410206%_
           _%assertions410207%_)))
  (define gxc#asserted-formal-domain
    (lambda (_%id410184%_)
      (let ((_%$%binding410185410187%_
             (let ()
               (##fast-call gxc#compile-resolve-identifier _%id410184%_))))
        (if _%$%binding410185410187%_
            (let* ((_%binding410191%_ _%$%binding410185410187%_)
                   (_%$%_410193410195%_
                    (let ((__tmp415647
                           (##unchecked-structure-ref
                            _%binding410191%_
                            '4
                            '#f
                            '#f)))
                      (##fast-call pgetq__0 'asserted-input: __tmp415647))))
              (if _%$%_410193410195%_
                  (let* ((_%_410197%_ _%$%_410193410195%_)
                         (_%$%type410198410200%_
                          (##structure-ref
                           _%binding410191%_
                           '5
                           gx#runtime-binding::t
                           '#f)))
                    (if _%$%type410198410200%_
                        (let ((_%type410202%_ _%$%type410198410200%_))
                          (gxc#arithmetic-class
                           (let ()
                             (##fast-call
                              gxc#optimizer-admit-type
                              _%id410184%_
                              _%type410202%_))))
                        '#f))
                  '#f))
            '#f))))
  (define gxc#arithmetic-loop-facts
    (lambda (_%stx410175%_
             _%formals410176%_
             _%candidates410177%_
             _%facts410178%_)
      (let ((__tmp415648
             (lambda (_%id410180%_ _%type410181%_ _%facts410182%_)
               (if _%type410181%_
                   (let ((__tmp415649
                          (cons _%type410181%_
                                (cons (let ()
                                        (##fast-call
                                         gxc#identifier-symbol
                                         _%id410180%_))
                                      '()))))
                     (##fast-call
                      gxc#observe
                      __tmp415649
                      _%stx410175%_
                      _%facts410182%_))
                   _%facts410182%_))))
        (##fast-call
         foldl__1
         __tmp415648
         _%facts410178%_
         _%formals410176%_
         _%candidates410177%_))))
  (define gxc#__infer-arithmetic-loop-facts
    (lambda (_%self409938%_
             _%stx409939%_
             _%id409940%_
             _%formals409941%_
             _%assertions409942%_
             _%init409943%_
             _%body409944%_)
      (let ((_%self409953%_ _%self409938%_))
        (let ((_%initial409984%_
               (map (lambda (_%id409965%_ _%arg409966%_)
                      (if (let ()
                            (##fast-call gxc#proof-reference _%id409965%_))
                          (let* ((_%self409968%_ _%self409953%_)
                                 (_%expr409971%_ _%arg409966%_)
                                 (_%self409975%_ _%self409968%_))
                            (gxc#__arithmetic-domain
                             _%self409975%_
                             _%expr409971%_))
                          '#f))
                    _%formals409941%_
                    _%init409943%_))
              (_%edges409985%_ '()))
          (letrec ((_%record409987%_
                    (lambda (_%args410147%_ _%tests410148%_)
                      (let ((_%facts410173%_
                             (let ((__tmp415650
                                    (lambda (_%test410150%_ _%facts410151%_)
                                      (let* ((_%self410153%_ _%self409953%_)
                                             (_%test410156%_ _%test410150%_)
                                             (_%facts410159%_ _%facts410151%_)
                                             (_%self410163%_ _%self410153%_))
                                        (gxc#__arithmetic-true-facts
                                         _%self410163%_
                                         _%test410156%_
                                         _%facts410159%_)))))
                               (##fast-call
                                foldl__0
                                __tmp415650
                                '()
                                _%tests410148%_))))
                        (set! _%edges409985%_
                              (cons (cons _%args410147%_ _%facts410173%_)
                                    _%edges409985%_))))))
            (if (or (not (let ()
                           (##fast-call ormap__0 identity _%initial409984%_)))
                    (let* ((_%stx409992%_ _%body409944%_)
                           (_%id409995%_ _%id409940%_)
                           (_%record409998%_ _%record409987%_)
                           (_%record410005%_
                            (let ((_%val410002%_ _%record409998%_))
                              _%val410002%_)))
                      (##fast-call
                       gxc#__find-loop-uses__%
                       '#f
                       _%id409995%_
                       _%record410005%_
                       _%stx409992%_)))
                (##unchecked-structure-ref _%self409953%_ '4 '#f '#f)
                (let* ((_%related410046%_
                        (if (pair? (cdr _%formals409941%_))
                            (if (let ()
                                  (##fast-call
                                   ormap__0
                                   gxc#mutable-binding?
                                   _%formals409941%_))
                                '#f
                                (let* ((_%formals410016%_ _%formals409941%_)
                                       (_%init410019%_ _%init409943%_)
                                       (_%edges410022%_
                                        (map car _%edges409985%_))
                                       (_%rules410025%_
                                        (##unchecked-structure-ref
                                         _%self409953%_
                                         '2
                                         '#f
                                         '#f))
                                       (_%operand410028%_ gxc#proof-operand)
                                       (_%call410031%_ gxc#proof-call)
                                       (_%rules410035%_ _%rules410025%_))
                                  (##fast-call
                                   gxc#__loop-index-relations
                                   _%formals410016%_
                                   _%init410019%_
                                   _%edges410022%_
                                   _%rules410035%_
                                   _%operand410028%_
                                   _%call410031%_)))
                            '#f))
                       (_%entry410048%_
                        (if _%related410046%_
                            (append _%related410046%_
                                    (##unchecked-structure-ref
                                     _%self409953%_
                                     '4
                                     '#f
                                     '#f))
                            (##unchecked-structure-ref
                             _%self409953%_
                             '4
                             '#f
                             '#f))))
                  (let _%retry410051%_ ((_%candidates410053%_
                                         _%initial409984%_))
                    (let* ((_%facts410055%_
                            (gxc#arithmetic-loop-facts
                             _%stx409939%_
                             _%formals409941%_
                             _%candidates410053%_
                             _%entry410048%_))
                           (_%kept410095%_
                            (let ((__tmp415651
                                   (lambda (_%edge410057%_ _%kept410058%_)
                                     (let ((_%at-edge410060%_
                                            (let ()
                                              (##fast-call
                                               __struct-copy
                                               _%self409953%_))))
                                       (##unchecked-structure-set!
                                        _%at-edge410060%_
                                        (append (cdr _%edge410057%_)
                                                _%facts410055%_)
                                        '4
                                        '#f
                                        '#f)
                                       (if (##fx= (length (car _%edge410057%_))
                                                  (length _%formals409941%_))
                                           (map (lambda (_%type410070%_
                                                         _%arg410071%_
                                                         _%asserted410072%_)
                                                  (if _%type410070%_
                                                      (if (eq? _%type410070%_
                                                               (let* ((_%self410074%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%at-edge410060%_)
                              (_%expr410077%_ _%arg410071%_)
                              (_%asserted410080%_ _%asserted410072%_)
                              (_%self410084%_ _%self410074%_))
                         (gxc#__arithmetic-source-domain
                          _%self410084%_
                          _%expr410077%_
                          _%asserted410080%_)))
                  _%type410070%_
                  '#f)
              '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                _%kept410058%_
                                                (car _%edge410057%_)
                                                _%assertions409942%_)
                                           (map (lambda (_%_410093%_) '#f)
                                                _%kept410058%_))))))
                              (##fast-call
                               foldl__0
                               __tmp415651
                               _%candidates410053%_
                               _%edges409985%_))))
                      (if (equal? _%candidates410053%_ _%kept410095%_)
                          (let ()
                            (let ((_%classes410099%_
                                   (##structure-ref
                                    (let ()
                                      (declare (not safe))
                                      (gxc#current-compile-optimizer-info))
                                    '5
                                    gxc#optimizer-info::t
                                    '#f)))
                              (for-each
                               (lambda (_%formal410105%_ _%domain410106%_)
                                 (let ((_%$%type410107410141%_
                                        (if _%domain410106%_
                                            (let* ((_%h410115%_
                                                    _%classes410099%_)
                                                   (_%key410118%_
                                                    _%domain410106%_)
                                                   (_%key410139%_
                                                    (let ((_%owner410131%_
                                                           _%h410115%_)
                                                          (_%candidate410133%_
                                                           _%key410118%_))
                                                      _%candidate410133%_)))
                                              (##fast-call
                                               __hash-get
                                               _%h410115%_
                                               _%key410139%_))
                                            '#f)))
                                   (if _%$%type410107410141%_
                                       (let* ((_%type410143%_
                                               _%$%type410107410141%_)
                                              (__tmp415652
                                               (let ()
                                                 (##fast-call
                                                  gxc#identifier-symbol
                                                  _%formal410105%_))))
                                         (##fast-call
                                          gxc#optimizer-declare-type!__%
                                          __tmp415652
                                          _%type410143%_
                                          '#t))
                                       '#f)))
                               _%formals409941%_
                               _%kept410095%_))
                            _%facts410055%_)
                          (if (let ()
                                (##fast-call ormap__0 identity _%kept410095%_))
                              (let ()
                                (declare (not safe))
                                (_%retry410051%_ _%kept410095%_))
                              _%entry410048%_)))))))))))
  (define gxc#infer-arithmetic-loop-facts
    (lambda (_%self409911%_
             _%stx409912%_
             _%id409913%_
             _%formals409914%_
             _%assertions409915%_
             _%init409916%_
             _%body409917%_)
      (let ((_%self409926%_ _%self409911%_))
        (gxc#__infer-arithmetic-loop-facts
         _%self409926%_
         _%stx409912%_
         _%id409913%_
         _%formals409914%_
         _%assertions409915%_
         _%init409916%_
         _%body409917%_))))
  (define gxc#__arithmetic-named-let
    (lambda (_%self409830%_
             _%stx409831%_
             _%operator409832%_
             _%lambda-expr409833%_
             _%id409834%_
             _%formals409835%_
             _%body409836%_
             _%init409837%_)
      (let* ((_%self409846%_ _%self409830%_)
             (_%assertions409858%_
              (map gxc#asserted-formal-domain _%formals409835%_))
             (_%init409860%_
              (gxc#arithmetic-loop-args
               _%self409846%_
               _%init409837%_
               _%assertions409858%_))
             (_%inner409862%_
              (let () (##fast-call __struct-copy _%self409846%_))))
        (let ((__tmp415655
               (lambda ()
                 (##unchecked-structure-set!
                  _%inner409862%_
                  (let* ((_%self409870%_ _%self409846%_)
                         (_%stx409873%_ _%stx409831%_)
                         (_%id409876%_ _%id409834%_)
                         (_%formals409879%_ _%formals409835%_)
                         (_%assertions409882%_ _%assertions409858%_)
                         (_%init409885%_ _%init409860%_)
                         (_%body409888%_ _%body409836%_)
                         (_%self409892%_ _%self409870%_))
                    (gxc#__infer-arithmetic-loop-facts
                     _%self409892%_
                     _%stx409873%_
                     _%id409876%_
                     _%formals409879%_
                     _%assertions409882%_
                     _%init409885%_
                     _%body409888%_))
                  '4
                  '#f
                  '#f)
                 (##unchecked-structure-set!
                  _%inner409862%_
                  (cons (##structure
                         gxc#arithmetic-loop::t
                         _%id409834%_
                         _%assertions409858%_)
                        (##unchecked-structure-ref _%self409846%_ '5 '#f '#f))
                  '5
                  '#f
                  '#f)
                 (let* ((_%proc409906%_
                         (let ((__tmp415656
                                (cons '%#lambda
                                      (cons _%formals409835%_
                                            (cons (let ()
                                                    (##fast-call
                                                     gxc#compile-e__1
                                                     _%inner409862%_
                                                     _%body409836%_))
                                                  '())))))
                           (##fast-call
                            gxc#xform-wrap-source
                            __tmp415656
                            _%lambda-expr409833%_)))
                        (_%entry409908%_
                         (let ((__tmp415657
                                (cons '%#letrec-values
                                      (cons (cons (cons (cons _%id409834%_ '())
                                                        (cons _%proc409906%_
                                                              '()))
                                                  '())
                                            (cons (cons '%#ref
                                                        (cons _%id409834%_
                                                              '()))
                                                  '())))))
                           (##fast-call
                            gxc#xform-wrap-source
                            __tmp415657
                            _%operator409832%_)))
                        (__tmp415658
                         (cons '%#call (cons _%entry409908%_ _%init409860%_))))
                   (##fast-call
                    gxc#xform-wrap-source
                    __tmp415658
                    _%stx409831%_))))
              (__tmp415653
               (let ((__tmp415654 (cons _%id409834%_ _%formals409835%_)))
                 (##fast-call gxc#xform-let-locals __tmp415654))))
          (##fast-call
           call-with-parameters__1
           __tmp415655
           gxc#current-compile-local-env
           __tmp415653)))))
  (define gxc#arithmetic-named-let
    (lambda (_%self409802%_
             _%stx409803%_
             _%operator409804%_
             _%lambda-expr409805%_
             _%id409806%_
             _%formals409807%_
             _%body409808%_
             _%init409809%_)
      (let ((_%self409818%_ _%self409802%_))
        (gxc#__arithmetic-named-let
         _%self409818%_
         _%stx409803%_
         _%operator409804%_
         _%lambda-expr409805%_
         _%id409806%_
         _%formals409807%_
         _%body409808%_
         _%init409809%_))))
  (define gxc#arithmetic-call%
    (lambda (_%self409257%_ _%stx409258%_)
      (let* ((_%__stx415375415376%_ _%stx409258%_)
             (_%$%g409262409356%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx415375415376%_)))))
        (let ((_%__kont415377415378%_
               (lambda (_%$%g409264409667%_
                        _%$%g409265409668%_
                        _%$%g409266409669%_
                        _%$%g409267409670%_
                        _%$%g409268409671%_)
                 (let* ((_%self409739%_ _%self409257%_)
                        (_%stx409742%_ _%stx409258%_)
                        (_%operator409745%_
                         (let ()
                           (##fast-call gx#stx-list-ref _%stx409258%_ '1)))
                        (_%lambda-expr409755%_
                         (cons (let ()
                                 (##fast-call
                                  gx#datum->syntax__0
                                  '#f
                                  '%#lambda))
                               (cons (let ((__tmp415659
                                            (lambda (_%$%g409747409750%_
                                                     _%$%g409748409752%_)
                                              (cons _%$%g409747409750%_
                                                    _%$%g409748409752%_))))
                                       (##fast-call
                                        foldr__0
                                        __tmp415659
                                        '()
                                        _%$%g409267409670%_))
                                     (cons _%$%g409266409669%_ '()))))
                        (_%id409758%_ _%$%g409268409671%_)
                        (_%formals409768%_
                         (let ((__tmp415660
                                (lambda (_%$%g409760409763%_
                                         _%$%g409761409765%_)
                                  (cons _%$%g409760409763%_
                                        _%$%g409761409765%_))))
                           (##fast-call
                            foldr__0
                            __tmp415660
                            '()
                            _%$%g409267409670%_)))
                        (_%body409771%_ _%$%g409266409669%_)
                        (_%init409781%_
                         (let ((__tmp415661
                                (lambda (_%$%g409773409776%_
                                         _%$%g409774409778%_)
                                  (cons _%$%g409773409776%_
                                        _%$%g409774409778%_))))
                           (##fast-call
                            foldr__0
                            __tmp415661
                            '()
                            _%$%g409264409667%_)))
                        (_%self409785%_ _%self409739%_))
                   (gxc#__arithmetic-named-let
                    _%self409785%_
                    _%stx409742%_
                    _%operator409745%_
                    _%lambda-expr409755%_
                    _%id409758%_
                    _%formals409768%_
                    _%body409771%_
                    _%init409781%_))))
              (_%__kont415383415384%_
               (lambda (_%$%g409329409422%_ _%$%g409330409423%_)
                 (let ((_%$e409460%_
                        (let* ((_%self409445%_ _%self409257%_)
                               (_%id409448%_ _%$%g409330409423%_)
                               (_%self409452%_ _%self409445%_))
                          (gxc#__loop-for _%self409452%_ _%id409448%_))))
                   (if _%$e409460%_
                       (let* ((_%loop409463%_ _%$e409460%_)
                              (_%assertions409465%_
                               (##direct-structure-ref
                                _%loop409463%_
                                '2
                                gxc#arithmetic-loop::t
                                '#f)))
                         (if (##fx= (##length _%assertions409465%_)
                                    (length (let ((__tmp415662
                                                   (lambda (_%$%g409469409472%_
                                                            _%$%g409470409474%_)
                                                     (cons _%$%g409469409472%_
                                                           _%$%g409470409474%_))))
                                              (##fast-call
                                               foldr__0
                                               __tmp415662
                                               '()
                                               _%$%g409329409422%_))))
                             (let ((__tmp415663
                                    (cons '%#call
                                          (cons (cons (let ()
                                                        (##fast-call
                                                         gx#datum->syntax__0
                                                         '#f
                                                         '%#ref))
                                                      (cons _%$%g409330409423%_
                                                            '()))
                                                (gxc#arithmetic-loop-args
                                                 _%self409257%_
                                                 (let ((__tmp415664
                                                        (lambda (_%$%g409476409479%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g409477409481%_)
                  (cons _%$%g409476409479%_ _%$%g409477409481%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    foldr__0
                                                    __tmp415664
                                                    '()
                                                    _%$%g409329409422%_))
                                                 _%assertions409465%_)))))
                               (##fast-call
                                gxc#xform-wrap-source
                                __tmp415663
                                _%stx409258%_))
                             (let ()
                               (##fast-call
                                gxc#xform-operands
                                _%self409257%_
                                _%stx409258%_))))
                       (let ((_%$e409502%_
                              (let* ((_%self409484%_ _%self409257%_)
                                     (_%stx409487%_ _%stx409258%_)
                                     (_%asserted409490%_ '#f)
                                     (_%self409494%_ _%self409484%_))
                                (gxc#__arithmetic-expression
                                 _%self409494%_
                                 _%stx409487%_
                                 _%asserted409490%_))))
                         (if _%$e409502%_
                             _%$e409502%_
                             (let ()
                               (##fast-call
                                gxc#xform-operands
                                _%self409257%_
                                _%stx409258%_))))))))
              (_%__kont415387415388%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#xform-operands
                    _%self409257%_
                    _%stx409258%_)))))
          (let* ((_%__match415504415505%_
                  (lambda (_%$%e409331409368%_
                           _%$%hd409332409371%_
                           _%$%tl409333409373%_
                           _%$%e409334409376%_
                           _%$%hd409335409379%_
                           _%$%tl409336409381%_
                           _%$%e409337409384%_
                           _%$%hd409338409387%_
                           _%$%tl409339409389%_
                           _%$%e409340409392%_
                           _%$%hd409341409395%_
                           _%$%tl409342409397%_
                           _%__splice415385415386%_
                           _%$%target409343409400%_
                           _%$%tl409345409402%_)
                    (letrec ((_%$%loop409346409405%_
                              (lambda (_%$%hd409344409408%_
                                       _%$%arg409350409410%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd409344409408%_))
                                    (let ((_%$%e409347409412%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd409344409408%_))))
                                      (let ((_%$%lp-tl409349409417%_
                                             (##cdr _%$%e409347409412%_))
                                            (_%$%lp-hd409348409415%_
                                             (##car _%$%e409347409412%_)))
                                        (let ((__tmp415665
                                               (cons _%$%lp-hd409348409415%_
                                                     _%$%arg409350409410%_)))
                                          (declare (not safe))
                                          (_%$%loop409346409405%_
                                           _%$%lp-tl409349409417%_
                                           __tmp415665))))
                                    (let ((_%$%arg409351409420%_
                                           (reverse _%$%arg409350409410%_)))
                                      (_%__kont415383415384%_
                                       _%$%arg409351409420%_
                                       _%$%hd409341409395%_))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop409346409405%_
                         _%$%target409343409400%_
                         '())))))
                 (_%__match415486415487%_
                  (lambda (_%$%e409331409368%_
                           _%$%hd409332409371%_
                           _%$%tl409333409373%_
                           _%$%e409334409376%_
                           _%$%hd409335409379%_
                           _%$%tl409336409381%_
                           _%$%e409337409384%_
                           _%$%hd409338409387%_
                           _%$%tl409339409389%_)
                    (if (let ()
                          (##fast-call gx#stx-eq? '%#ref _%$%hd409338409387%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl409339409389%_))
                            (let ((_%$%e409340409392%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl409339409389%_))))
                              (let ((_%$%tl409342409397%_
                                     (##cdr _%$%e409340409392%_))
                                    (_%$%hd409341409395%_
                                     (##car _%$%e409340409392%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl409342409397%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair/null?
                                           _%$%tl409336409381%_))
                                        (let ((_%__splice415385415386%_
                                               (let ()
                                                 (##fast-call
                                                  gx#syntax-split-splice->vector
                                                  _%$%tl409336409381%_
                                                  '0))))
                                          (let ((_%$%tl409345409402%_
                                                 (##vector-ref
                                                  _%__splice415385415386%_
                                                  '1))
                                                (_%$%target409343409400%_
                                                 (##vector-ref
                                                  _%__splice415385415386%_
                                                  '0)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl409345409402%_))
                                                (_%__match415504415505%_
                                                 _%$%e409331409368%_
                                                 _%$%hd409332409371%_
                                                 _%$%tl409333409373%_
                                                 _%$%e409334409376%_
                                                 _%$%hd409335409379%_
                                                 _%$%tl409336409381%_
                                                 _%$%e409337409384%_
                                                 _%$%hd409338409387%_
                                                 _%$%tl409339409389%_
                                                 _%$%e409340409392%_
                                                 _%$%hd409341409395%_
                                                 _%$%tl409342409397%_
                                                 _%__splice415385415386%_
                                                 _%$%target409343409400%_
                                                 _%$%tl409345409402%_)
                                                (_%__kont415387415388%_))))
                                        (_%__kont415387415388%_))
                                    (_%__kont415387415388%_))))
                            (_%__kont415387415388%_))
                        (_%__kont415387415388%_))))
                 (_%__match415466415467%_
                  (lambda (_%$%e409269409511%_
                           _%$%hd409270409514%_
                           _%$%tl409271409516%_
                           _%$%e409272409519%_
                           _%$%hd409273409522%_
                           _%$%tl409274409524%_
                           _%$%e409275409527%_
                           _%$%hd409276409530%_
                           _%$%tl409277409532%_
                           _%$%e409278409535%_
                           _%$%hd409279409538%_
                           _%$%tl409280409540%_
                           _%$%e409281409543%_
                           _%$%hd409282409546%_
                           _%$%tl409283409548%_
                           _%$%e409284409551%_
                           _%$%hd409285409554%_
                           _%$%tl409286409556%_
                           _%$%e409287409559%_
                           _%$%hd409288409562%_
                           _%$%tl409289409564%_
                           _%$%e409290409567%_
                           _%$%hd409291409570%_
                           _%$%tl409292409572%_
                           _%$%e409293409575%_
                           _%$%hd409294409578%_
                           _%$%tl409295409580%_
                           _%$%e409296409583%_
                           _%$%hd409297409586%_
                           _%$%tl409298409588%_
                           _%__splice415379415380%_
                           _%$%target409299409591%_
                           _%$%tl409301409593%_)
                    (letrec ((_%$%loop409302409596%_
                              (lambda (_%$%hd409300409599%_
                                       _%$%formal409306409601%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd409300409599%_))
                                    (let ((_%$%e409303409603%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd409300409599%_))))
                                      (let ((_%$%lp-tl409305409608%_
                                             (##cdr _%$%e409303409603%_))
                                            (_%$%lp-hd409304409606%_
                                             (##car _%$%e409303409603%_)))
                                        (let ((__tmp415666
                                               (cons _%$%lp-hd409304409606%_
                                                     _%$%formal409306409601%_)))
                                          (declare (not safe))
                                          (_%$%loop409302409596%_
                                           _%$%lp-tl409305409608%_
                                           __tmp415666))))
                                    (let ((_%$%formal409307409611%_
                                           (reverse _%$%formal409306409601%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl409298409588%_))
                                          (let ((_%$%e409308409613%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl409298409588%_))))
                                            (let ((_%$%tl409310409618%_
                                                   (##cdr _%$%e409308409613%_))
                                                  (_%$%hd409309409616%_
                                                   (##car _%$%e409308409613%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl409310409618%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl409292409572%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl409283409548%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%tl409280409540%_))
                      (let ((_%$%e409311409621%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl409280409540%_))))
                        (let ((_%$%tl409313409626%_
                               (##cdr _%$%e409311409621%_))
                              (_%$%hd409312409624%_
                               (##car _%$%e409311409621%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%hd409312409624%_))
                              (let ((_%$%e409314409629%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%hd409312409624%_))))
                                (let ((_%$%tl409316409634%_
                                       (##cdr _%$%e409314409629%_))
                                      (_%$%hd409315409632%_
                                       (##car _%$%e409314409629%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd409315409632%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#ref
                                             _%$%hd409315409632%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl409316409634%_))
                                              (let ((_%$%e409317409637%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl409316409634%_))))
                                                (let ((_%$%tl409319409642%_
                                                       (##cdr _%$%e409317409637%_))
                                                      (_%$%hd409318409640%_
                                                       (##car _%$%e409317409637%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl409319409642%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl409313409626%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair/null?
                         _%$%tl409274409524%_))
                      (let ((_%__splice415381415382%_
                             (let ()
                               (##fast-call
                                gx#syntax-split-splice->vector
                                _%$%tl409274409524%_
                                '0))))
                        (let ((_%$%tl409322409647%_
                               (##vector-ref _%__splice415381415382%_ '1))
                              (_%$%target409320409645%_
                               (##vector-ref _%__splice415381415382%_ '0)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-null?
                                 _%$%tl409322409647%_))
                              (letrec ((_%$%loop409323409650%_
                                        (lambda (_%$%hd409321409653%_
                                                 _%$%init409327409655%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%hd409321409653%_))
                                              (let ((_%$%e409324409657%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%hd409321409653%_))))
                                                (let ((_%$%lp-tl409326409662%_
                                                       (##cdr _%$%e409324409657%_))
                                                      (_%$%lp-hd409325409660%_
                                                       (##car _%$%e409324409657%_)))
                                                  (let ((__tmp415667
                                                         (cons _%$%lp-hd409325409660%_
                                                               _%$%init409327409655%_)))
                                                    (declare (not safe))
                                                    (_%$%loop409323409650%_
                                                     _%$%lp-tl409326409662%_
                                                     __tmp415667))))
                                              (let ((_%$%init409328409665%_
                                                     (reverse _%$%init409327409655%_)))
                                                (let ((_%$%g409264409667%_
                                                       _%$%init409328409665%_)
                                                      (_%$%g409265409668%_
                                                       _%$%hd409318409640%_)
                                                      (_%$%g409266409669%_
                                                       _%$%hd409309409616%_)
                                                      (_%$%g409267409670%_
                                                       _%$%formal409307409611%_)
                                                      (_%$%g409268409671%_
                                                       _%$%hd409288409562%_))
                                                  (if (and (let ()
                                                             (##fast-call
                                                              gxc#compile-free-identifier=?
                                                              _%$%g409268409671%_
                                                              _%$%g409265409668%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call
                          gxc#mutable-binding?
                          _%$%g409268409671%_))
                       '#f
                       (and (let ((__tmp415668
                                   (let ((__tmp415669
                                          (lambda (_%$%g409717409720%_
                                                   _%$%g409718409722%_)
                                            (cons _%$%g409717409720%_
                                                  _%$%g409718409722%_))))
                                     (##fast-call
                                      foldr__0
                                      __tmp415669
                                      '()
                                      _%$%g409267409670%_))))
                              (##fast-call
                               andmap__0
                               gx#identifier?
                               __tmp415668))
                            (##fx= (length (let ((__tmp415670
                                                  (lambda (_%$%g409724409727%_
                                                           _%$%g409725409729%_)
                                                    (cons _%$%g409724409727%_
                                                          _%$%g409725409729%_))))
                                             (##fast-call
                                              foldr__0
                                              __tmp415670
                                              '()
                                              _%$%g409267409670%_)))
                                   (length (let ((__tmp415671
                                                  (lambda (_%$%g409731409734%_
                                                           _%$%g409732409736%_)
                                                    (cons _%$%g409731409734%_
                                                          _%$%g409732409736%_))))
                                             (##fast-call
                                              foldr__0
                                              __tmp415671
                                              '()
                                              _%$%g409264409667%_)))))))
              (_%__kont415377415378%_
               _%$%g409264409667%_
               _%$%g409265409668%_
               _%$%g409266409669%_
               _%$%g409267409670%_
               _%$%g409268409671%_)
              (_%__kont415387415388%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                (let ()
                                  (declare (not safe))
                                  (_%$%loop409323409650%_
                                   _%$%target409320409645%_
                                   '())))
                              (_%__kont415387415388%_))))
                      (_%__kont415387415388%_))
                  (_%__kont415387415388%_))
              (_%__kont415387415388%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont415387415388%_))
                                          (_%__kont415387415388%_))
                                      (_%__kont415387415388%_))))
                              (_%__kont415387415388%_))))
                      (_%__kont415387415388%_))
                  (_%__kont415387415388%_))
              (_%__kont415387415388%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont415387415388%_))))
                                          (_%__kont415387415388%_)))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop409302409596%_
                         _%$%target409299409591%_
                         '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx415375415376%_))
                (let ((_%$%e409269409511%_
                       (let () (##fast-call gx#stx-e _%__stx415375415376%_))))
                  (let ((_%$%tl409271409516%_ (##cdr _%$%e409269409511%_))
                        (_%$%hd409270409514%_ (##car _%$%e409269409511%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl409271409516%_))
                        (let ((_%$%e409272409519%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl409271409516%_))))
                          (let ((_%$%tl409274409524%_
                                 (##cdr _%$%e409272409519%_))
                                (_%$%hd409273409522%_
                                 (##car _%$%e409272409519%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd409273409522%_))
                                (let ((_%$%e409275409527%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd409273409522%_))))
                                  (let ((_%$%tl409277409532%_
                                         (##cdr _%$%e409275409527%_))
                                        (_%$%hd409276409530%_
                                         (##car _%$%e409275409527%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd409276409530%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#letrec-values
                                               _%$%hd409276409530%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl409277409532%_))
                                                (let ((_%$%e409278409535%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl409277409532%_))))
                                                  (let ((_%$%tl409280409540%_
                                                         (##cdr _%$%e409278409535%_))
                                                        (_%$%hd409279409538%_
                                                         (##car _%$%e409278409535%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd409279409538%_))
                                                        (let ((_%$%e409281409543%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd409279409538%_))))
                  (let ((_%$%tl409283409548%_ (##cdr _%$%e409281409543%_))
                        (_%$%hd409282409546%_ (##car _%$%e409281409543%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd409282409546%_))
                        (let ((_%$%e409284409551%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd409282409546%_))))
                          (let ((_%$%tl409286409556%_
                                 (##cdr _%$%e409284409551%_))
                                (_%$%hd409285409554%_
                                 (##car _%$%e409284409551%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd409285409554%_))
                                (let ((_%$%e409287409559%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd409285409554%_))))
                                  (let ((_%$%tl409289409564%_
                                         (##cdr _%$%e409287409559%_))
                                        (_%$%hd409288409562%_
                                         (##car _%$%e409287409559%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl409289409564%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl409286409556%_))
                                            (let ((_%$%e409290409567%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl409286409556%_))))
                                              (let ((_%$%tl409292409572%_
                                                     (##cdr _%$%e409290409567%_))
                                                    (_%$%hd409291409570%_
                                                     (##car _%$%e409290409567%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd409291409570%_))
                                                    (let ((_%$%e409293409575%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd409291409570%_))))
                                                      (let ((_%$%tl409295409580%_
                                                             (##cdr _%$%e409293409575%_))
                                                            (_%$%hd409294409578%_
                                                             (##car _%$%e409293409575%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd409294409578%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#stx-eq?
                           '%#lambda
                           _%$%hd409294409578%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl409295409580%_))
                            (let ((_%$%e409296409583%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl409295409580%_))))
                              (let ((_%$%tl409298409588%_
                                     (##cdr _%$%e409296409583%_))
                                    (_%$%hd409297409586%_
                                     (##car _%$%e409296409583%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%hd409297409586%_))
                                    (let ((_%__splice415379415380%_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice->vector
                                              _%$%hd409297409586%_
                                              '0))))
                                      (let ((_%$%tl409301409593%_
                                             (##vector-ref
                                              _%__splice415379415380%_
                                              '1))
                                            (_%$%target409299409591%_
                                             (##vector-ref
                                              _%__splice415379415380%_
                                              '0)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl409301409593%_))
                                            (_%__match415466415467%_
                                             _%$%e409269409511%_
                                             _%$%hd409270409514%_
                                             _%$%tl409271409516%_
                                             _%$%e409272409519%_
                                             _%$%hd409273409522%_
                                             _%$%tl409274409524%_
                                             _%$%e409275409527%_
                                             _%$%hd409276409530%_
                                             _%$%tl409277409532%_
                                             _%$%e409278409535%_
                                             _%$%hd409279409538%_
                                             _%$%tl409280409540%_
                                             _%$%e409281409543%_
                                             _%$%hd409282409546%_
                                             _%$%tl409283409548%_
                                             _%$%e409284409551%_
                                             _%$%hd409285409554%_
                                             _%$%tl409286409556%_
                                             _%$%e409287409559%_
                                             _%$%hd409288409562%_
                                             _%$%tl409289409564%_
                                             _%$%e409290409567%_
                                             _%$%hd409291409570%_
                                             _%$%tl409292409572%_
                                             _%$%e409293409575%_
                                             _%$%hd409294409578%_
                                             _%$%tl409295409580%_
                                             _%$%e409296409583%_
                                             _%$%hd409297409586%_
                                             _%$%tl409298409588%_
                                             _%__splice415379415380%_
                                             _%$%target409299409591%_
                                             _%$%tl409301409593%_)
                                            (_%__kont415387415388%_))))
                                    (_%__kont415387415388%_))))
                            (_%__kont415387415388%_))
                        (_%__kont415387415388%_))
                    (_%__kont415387415388%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont415387415388%_))))
                                            (_%__kont415387415388%_))
                                        (_%__kont415387415388%_))))
                                (_%__kont415387415388%_))))
                        (_%__kont415387415388%_))))
                (_%__kont415387415388%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont415387415388%_))
                                            (_%__match415486415487%_
                                             _%$%e409269409511%_
                                             _%$%hd409270409514%_
                                             _%$%tl409271409516%_
                                             _%$%e409272409519%_
                                             _%$%hd409273409522%_
                                             _%$%tl409274409524%_
                                             _%$%e409275409527%_
                                             _%$%hd409276409530%_
                                             _%$%tl409277409532%_))
                                        (_%__kont415387415388%_))))
                                (_%__kont415387415388%_))))
                        (_%__kont415387415388%_))))
                (_%__kont415387415388%_))))))))
