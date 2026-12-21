(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define type-flag-opaque '1)
  (define type-flag-extensible '2)
  (define type-flag-macros '4)
  (define type-flag-concrete '8)
  (define type-flag-id '16)
  (define class-type-flag-struct '1024)
  (define class-type-flag-sealed '2048)
  (define class-type-flag-metaclass '4096)
  (define class-type-flag-system '8192)
  (define class-type-flag-acyclic '16384)
  (define t::t
    (let ((_%flags198178%_
           (##fxior type-flag-extensible type-flag-id class-type-flag-system))
          (_%properties198179%_ '((direct-slots:) (system: . #t)))
          (_%slot-table198180%_
           (let () (##fast-call make-symbolic-table__% '#f '0))))
      (##structure
       '#f
       't
       't
       _%flags198178%_
       '#f
       '#()
       '()
       '#(#f)
       _%slot-table198180%_
       _%properties198179%_
       '#f
       '#f
       '#f
       '#f
       '#f)))
  (define class::t
    (let* ((_%slots198137%_
            '(id name
                 flags
                 super
                 fields
                 precedence-list
                 slot-vector
                 slot-table
                 properties
                 constructor
                 methods
                 specializer
                 interface
                 initializer))
           (_%slot-vector198139%_ (list->vector (cons '#f _%slots198137%_)))
           (_%slot-table198163%_
            (let ((_%slot-table198141%_
                   (let () (##fast-call make-symbolic-table__% '#f '0))))
              (for-each
               (lambda (_%slot198143%_ _%field198144%_)
                 (let ()
                   (##fast-call
                    symbolic-table-set!
                    _%slot-table198141%_
                    _%slot198143%_
                    _%field198144%_))
                 (let ((__tmp199771
                        (let* ((_%sym198146%_ _%slot198143%_)
                               (_%sym198153%_
                                (let ((_%val198150%_ _%sym198146%_))
                                  (if (symbol? _%val198150%_)
                                      _%val198150%_
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (raise-contract-violation-error
                                           '"contract violation"
                                           'context:
                                           'gerbil/runtime/mop
                                           'contract:
                                           '(symbol? val)
                                           'value:
                                           _%val198150%_))
                                        '#!void)))))
                          (##fast-call __symbol->keyword _%sym198153%_))))
                   (##fast-call
                    symbolic-table-set!
                    _%slot-table198141%_
                    __tmp199771
                    _%field198144%_)))
               _%slots198137%_
               (##iota (length _%slots198137%_) '1))
              _%slot-table198141%_))
           (_%flags198165%_
            (##fxior type-flag-extensible
                     type-flag-concrete
                     type-flag-id
                     class-type-flag-struct))
           (_%fields198171%_
            (list->vector
             (let ((_g199760_ append)
                   (_g199761_
                    (map (lambda (_%$%g198166198168%_)
                           (list _%$%g198166198168%_ '5 '#f))
                         (drop _%slots198137%_ '5))))
               (if (list? _g199761_)
                   (##apply _g199760_ _g199761_)
                   (apply _g199760_ _g199761_)))))
           (_%properties198173%_
            (cons (cons 'direct-slots: _%slots198137%_) '((struct: . #t))))
           (_%t198175%_
            (##structure
             '#f
             'class
             'class
             _%flags198165%_
             ##type-type
             _%fields198171%_
             (cons t::t '())
             _%slot-vector198139%_
             _%slot-table198163%_
             _%properties198173%_
             '#f
             '#f
             '#f
             '#f
             '#f)))
      (##structure-type-set! _%t198175%_ _%t198175%_)
      _%t198175%_))
  (##structure-type-set! t::t class::t)
  (define object::t
    (let ((_%flags198133%_
           (##fxior type-flag-extensible type-flag-id class-type-flag-system))
          (_%properties198134%_ '((direct-slots:) (system: . #t)))
          (_%slot-table198135%_
           (let () (##fast-call make-symbolic-table__% '#f '0))))
      (##structure
       class::t
       'object
       'object
       _%flags198133%_
       '#f
       '#()
       (cons t::t '())
       '#(#f)
       _%slot-table198135%_
       _%properties198134%_
       '#f
       '#f
       '#f
       '#f
       '#f)))
  (define __class-type
    (lambda (_%klass198112%_)
      (let ((_%klass198121%_ _%klass198112%_))
        (##structure-type _%klass198121%_))))
  (define class-type
    (lambda (_%klass198088%_)
      (let ((_%klass198100%_
             (let ((_%val198097%_ _%klass198088%_))
               (if (##structure-instance-of? _%val198097%_ 'class)
                   _%val198097%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@170.19-170.24"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val198097%_))
                     '#!void)))))
        (__class-type _%klass198100%_))))
  (define class-type?
    (lambda (_%obj198086%_) (##structure-instance-of? _%obj198086%_ 'class)))
  (define __class-type=?
    (lambda (_%x198061%_ _%y198062%_)
      (let* ((_%x198071%_ _%x198061%_) (_%y198076%_ _%y198062%_))
        (eq? (##unchecked-structure-ref _%x198071%_ '1 '#f '#f)
             (##unchecked-structure-ref _%y198076%_ '1 '#f '#f)))))
  (define class-type=?
    (lambda (_%x198030%_ _%y198031%_)
      (let* ((_%x198043%_
              (let ((_%val198040%_ _%x198030%_))
                (if (##structure-instance-of? _%val198040%_ 'class)
                    _%val198040%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@179.21-179.22"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val198040%_))
                      '#!void))))
             (_%y198051%_
              (let ((_%val198048%_ _%y198031%_))
                (if (##structure-instance-of? _%val198048%_ 'class)
                    _%val198048%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@179.34-179.35"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val198048%_))
                      '#!void)))))
        (__class-type=? _%x198043%_ _%y198051%_))))
  (define @contract-type-opaque?-type-1
    (lambda (_%type198028%_) (##type? _%type198028%_)))
  (define __type-opaque?
    (lambda (_%type197977%_)
      (let ((_%type197986%_ _%type197977%_))
        (##fx= (##fxand (##type-flags _%type197986%_) type-flag-opaque)
               type-flag-opaque))))
  (define type-opaque?
    (lambda (_%type197925%_)
      (if (##type? _%type197925%_)
          (let ((_%type197935%_ _%type197925%_))
            (__type-opaque? _%type197935%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/mop.ss\"@193.21-193.25"
               'contract:
               '##type?
               'value:
               _%type197925%_))
            '#!void))))
  (define __class-type-opaque?
    (lambda (_%klass197904%_)
      (let ((_%klass197913%_ _%klass197904%_))
        (##fx= (##fxand (##type-flags _%klass197913%_) type-flag-opaque)
               type-flag-opaque))))
  (define class-type-opaque?
    (lambda (_%klass197880%_)
      (let ((_%klass197892%_
             (let ((_%val197889%_ _%klass197880%_))
               (if (##structure-instance-of? _%val197889%_ 'class)
                   _%val197889%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@195.27-195.32"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val197889%_))
                     '#!void)))))
        (__class-type-opaque? _%klass197892%_))))
  (define @contract-type-extensible?-type-1
    (lambda (_%type197878%_) (##type? _%type197878%_)))
  (define __type-extensible?
    (lambda (_%type197827%_)
      (let ((_%type197836%_ _%type197827%_))
        (##fx= (##fxand (##type-flags _%type197836%_) type-flag-extensible)
               type-flag-extensible))))
  (define type-extensible?
    (lambda (_%type197775%_)
      (if (##type? _%type197775%_)
          (let ((_%type197785%_ _%type197775%_))
            (__type-extensible? _%type197785%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/mop.ss\"@197.25-197.29"
               'contract:
               '##type?
               'value:
               _%type197775%_))
            '#!void))))
  (define __class-type-final?
    (lambda (_%type197754%_)
      (let ((_%type197763%_ _%type197754%_))
        (##fx= (##fxand (##type-flags _%type197763%_) type-flag-extensible)
               '0))))
  (define class-type-final?
    (lambda (_%type197730%_)
      (let ((_%type197742%_
             (let ((_%val197739%_ _%type197730%_))
               (if (##structure-instance-of? _%val197739%_ 'class)
                   _%val197739%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@199.26-199.30"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val197739%_))
                     '#!void)))))
        (__class-type-final? _%type197742%_))))
  (define __class-type-abstract?
    (lambda (_%klass197709%_)
      (let ((_%klass197718%_ _%klass197709%_))
        (##fx= (##fxand (##type-flags _%klass197718%_) type-flag-concrete)
               '0))))
  (define class-type-abstract?
    (lambda (_%klass197685%_)
      (let ((_%klass197697%_
             (let ((_%val197694%_ _%klass197685%_))
               (if (##structure-instance-of? _%val197694%_ 'class)
                   _%val197694%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@201.35-201.40"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val197694%_))
                     '#!void)))))
        (__class-type-abstract? _%klass197697%_))))
  (define __class-type-struct?
    (lambda (_%klass197664%_)
      (let ((_%klass197673%_ _%klass197664%_))
        (##fx= (##fxand (##type-flags _%klass197673%_) class-type-flag-struct)
               class-type-flag-struct))))
  (define class-type-struct?
    (lambda (_%klass197640%_)
      (let ((_%klass197652%_
             (let ((_%val197649%_ _%klass197640%_))
               (if (##structure-instance-of? _%val197649%_ 'class)
                   _%val197649%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@203.27-203.32"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val197649%_))
                     '#!void)))))
        (__class-type-struct? _%klass197652%_))))
  (define __class-type-sealed?
    (lambda (_%klass197619%_)
      (let ((_%klass197628%_ _%klass197619%_))
        (##fx= (##fxand (##type-flags _%klass197628%_) class-type-flag-sealed)
               class-type-flag-sealed))))
  (define class-type-sealed?
    (lambda (_%klass197595%_)
      (let ((_%klass197607%_
             (let ((_%val197604%_ _%klass197595%_))
               (if (##structure-instance-of? _%val197604%_ 'class)
                   _%val197604%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@205.27-205.32"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val197604%_))
                     '#!void)))))
        (__class-type-sealed? _%klass197607%_))))
  (define __class-type-metaclass?
    (lambda (_%klass197574%_)
      (let ((_%klass197583%_ _%klass197574%_))
        (##fx= (##fxand (##type-flags _%klass197583%_)
                        class-type-flag-metaclass)
               class-type-flag-metaclass))))
  (define class-type-metaclass?
    (lambda (_%klass197550%_)
      (let ((_%klass197562%_
             (let ((_%val197559%_ _%klass197550%_))
               (if (##structure-instance-of? _%val197559%_ 'class)
                   _%val197559%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@207.30-207.35"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val197559%_))
                     '#!void)))))
        (__class-type-metaclass? _%klass197562%_))))
  (define __class-type-system?
    (lambda (_%klass197529%_)
      (let ((_%klass197538%_ _%klass197529%_))
        (##fx= (##fxand (##type-flags _%klass197538%_) class-type-flag-system)
               class-type-flag-system))))
  (define class-type-system?
    (lambda (_%klass197505%_)
      (let ((_%klass197517%_
             (let ((_%val197514%_ _%klass197505%_))
               (if (##structure-instance-of? _%val197514%_ 'class)
                   _%val197514%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@209.27-209.32"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val197514%_))
                     '#!void)))))
        (__class-type-system? _%klass197517%_))))
  (define __class-type-acyclic?
    (lambda (_%klass197484%_)
      (let ((_%klass197493%_ _%klass197484%_))
        (##fx= (##fxand (##type-flags _%klass197493%_) class-type-flag-acyclic)
               class-type-flag-acyclic))))
  (define class-type-acyclic?
    (lambda (_%klass197460%_)
      (let ((_%klass197472%_
             (let ((_%val197469%_ _%klass197460%_))
               (if (##structure-instance-of? _%val197469%_ 'class)
                   _%val197469%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@211.28-211.33"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val197469%_))
                     '#!void)))))
        (__class-type-acyclic? _%klass197472%_))))
  (define make-class-type-descriptor
    (lambda (_%type-id197215%_
             _%type-name197216%_
             _%type-super197217%_
             _%precedence-list197218%_
             _%slot-vector197219%_
             _%properties197220%_
             _%constructor197221%_
             _%slot-table197222%_
             _%methods197223%_)
      (letrec ((_%make-props!197226%_
                (lambda (_%key197385%_ _%transparent?197386%_)
                  (letrec* ((_%ht197388%_
                             (let ()
                               (##fast-call make-symbolic-table__% '#f '0)))
                            (_%put-slots!197391%_
                             (lambda (_%ht197453%_ _%slots197454%_)
                               (for-each
                                (lambda (_%$%g197455197457%_)
                                  (let ()
                                    (##fast-call
                                     symbolic-table-set!
                                     _%ht197453%_
                                     _%$%g197455197457%_
                                     '#t)))
                                _%slots197454%_)))
                            (_%put-all-new-slots!197392%_
                             (lambda (_%ht197423%_)
                               (let ((_%first197425%_
                                      (if (##structure-instance-of?
                                           _%type-super197217%_
                                           'class)
                                          (##vector-length
                                           (##unchecked-structure-ref
                                            _%type-super197217%_
                                            '7
                                            '#f
                                            '#f))
                                          '1)))
                                 (let _%lp197427%_ ((_%i197429%_
                                                     _%first197425%_))
                                   (let ((_%i197441%_ _%i197429%_))
                                     (if (##fx< _%i197441%_
                                                (##vector-length
                                                 _%slot-vector197219%_))
                                         (begin
                                           (let ((__tmp199772
                                                  (##vector-ref
                                                   _%slot-vector197219%_
                                                   _%i197441%_)))
                                             (##fast-call
                                              symbolic-table-set!
                                              _%ht197423%_
                                              __tmp199772
                                              '#t))
                                           (let ((__tmp199773
                                                  (##fx+ _%i197441%_ '1)))
                                             (declare (not safe))
                                             (_%lp197427%_ __tmp199773)))
                                         '#!void))))))
                            (_%put-alist!197393%_
                             (lambda (_%ht197414%_
                                      _%key197415%_
                                      _%alist197416%_)
                               (let ((_%$e197418%_
                                      (let ()
                                        (##fast-call
                                         agetq__case1
                                         _%key197415%_
                                         _%alist197416%_
                                         _%transparent?197386%_))))
                                 (if _%$e197418%_
                                     (let ((_%v197421%_ _%$e197418%_))
                                       (if (eq? _%v197421%_ '#t)
                                           (let ()
                                             (declare (not safe))
                                             (_%put-all-new-slots!197392%_
                                              _%ht197414%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%put-slots!197391%_
                                              _%ht197414%_
                                              _%v197421%_))))
                                     '#!void)))))
                    (let ()
                      (declare (not safe))
                      (_%put-alist!197393%_
                       _%ht197388%_
                       _%key197385%_
                       _%properties197220%_))
                    (for-each
                     (lambda (_%mixin197395%_)
                       (let ((_%alist197397%_
                              (##structure-ref
                               _%mixin197395%_
                               '9
                               class::t
                               '#f)))
                         (if (eq? '#t
                                  (let ()
                                    (##fast-call
                                     agetq__case1
                                     _%key197385%_
                                     _%alist197397%_
                                     _%transparent?197386%_)))
                             (let ((__tmp199774
                                    (let* ((_%klass197399%_ _%mixin197395%_)
                                           (_%klass197406%_
                                            (let ((_%val197403%_
                                                   _%klass197399%_))
                                              (if (##structure-instance-of?
                                                   _%val197403%_
                                                   'class)
                                                  _%val197403%_
                                                  (begin
                                                    (let ()
                                                      (declare (not safe))
                                                      (raise-contract-violation-error
                                                       '"contract violation"
                                                       'context:
                                                       'gerbil/runtime/mop
                                                       'contract:
                                                       '(class-type? val)
                                                       'value:
                                                       _%val197403%_))
                                                    '#!void)))))
                                      (__class-type-slot-list
                                       _%klass197406%_))))
                               (declare (not safe))
                               (_%put-slots!197391%_ _%ht197388%_ __tmp199774))
                             (let ()
                               (declare (not safe))
                               (_%put-alist!197393%_
                                _%ht197388%_
                                _%key197385%_
                                _%alist197397%_)))))
                     _%precedence-list197218%_)
                    _%ht197388%_)))
               (_%all-slots-property?197227%_
                (lambda (_%key197380%_ _%transparent?197381%_)
                  (let ((_%entry197383%_
                         (assq _%key197380%_ _%properties197220%_)))
                    (if _%entry197383%_
                        (eq? (##cdr _%entry197383%_) '#t)
                        _%transparent?197381%_)))))
        (let* ((_%transparent?197244%_
                (let ((__tmp199775
                       (if _%type-super197217%_
                           (not (let ((_%type197229%_ _%type-super197217%_))
                                  (if (##type? _%type197229%_)
                                      (let ((_%type197234%_ _%type197229%_))
                                        (__type-opaque? _%type197234%_))
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (raise-contract-violation-error
                                           '"contract violation"
                                           'context:
                                           'gerbil/runtime/mop
                                           'contract:
                                           '##type?
                                           'value:
                                           _%type197229%_))
                                        '#!void))))
                           '#t)))
                  (##fast-call
                   agetq__case1
                   'transparent:
                   _%properties197220%_
                   __tmp199775)))
               (_%all-slots-printable?197246%_
                (let ()
                  (declare (not safe))
                  (_%all-slots-property?197227%_
                   'print:
                   _%transparent?197244%_)))
               (_%printable197248%_
                (if _%all-slots-printable?197246%_
                    '#f
                    (let ()
                      (declare (not safe))
                      (_%make-props!197226%_ 'print: _%transparent?197244%_))))
               (_%all-slots-equalable?197250%_
                (let ()
                  (declare (not safe))
                  (_%all-slots-property?197227%_
                   'equal:
                   _%transparent?197244%_)))
               (_%equalable197252%_
                (if _%all-slots-equalable?197250%_
                    '#f
                    (let ()
                      (declare (not safe))
                      (_%make-props!197226%_ 'equal: _%transparent?197244%_))))
               (_%first-new-field197254%_
                (if (##structure-instance-of? _%type-super197217%_ 'class)
                    (##vector-length
                     (##unchecked-structure-ref
                      _%type-super197217%_
                      '7
                      '#f
                      '#f))
                    '1))
               (_%field-info-length197256%_
                (##fx* '3
                       (##fx- (##vector-length _%slot-vector197219%_)
                              _%first-new-field197254%_)))
               (_%field-info197258%_
                (##make-vector _%field-info-length197256%_ '#f))
               (_%_197307%_
                (let _%loop197260%_ ((_%i197262%_ _%first-new-field197254%_)
                                     (_%j197263%_ '0))
                  (let* ((_%i197281%_ _%i197262%_) (_%j197286%_ _%j197263%_))
                    (if (##fx< _%j197286%_ _%field-info-length197256%_)
                        (let* ((_%slot197296%_
                                (##vector-ref
                                 _%slot-vector197219%_
                                 _%i197281%_))
                               (_%flags197304%_
                                (##fxior (if (or _%all-slots-printable?197246%_
                                                 (let ()
                                                   (##fast-call
                                                    symbolic-table-ref
                                                    _%printable197248%_
                                                    _%slot197296%_
                                                    '#f)))
                                             '0
                                             '1)
                                         (if (or _%all-slots-equalable?197250%_
                                                 (let ()
                                                   (##fast-call
                                                    symbolic-table-ref
                                                    _%equalable197252%_
                                                    _%slot197296%_
                                                    '#f)))
                                             '0
                                             '4))))
                          (vector-set!
                           _%field-info197258%_
                           _%j197286%_
                           _%slot197296%_)
                          (vector-set!
                           _%field-info197258%_
                           (##fx+ _%j197286%_ '1)
                           _%flags197304%_)
                          (let ((__tmp199777 (##fx+ _%i197281%_ '1))
                                (__tmp199776 (##fx+ _%j197286%_ '3)))
                            (declare (not safe))
                            (_%loop197260%_ __tmp199777 __tmp199776)))
                        '#!void))))
               (_%struct?197309%_
                (let () (##fast-call agetq__0 'struct: _%properties197220%_)))
               (_%final?197311%_
                (let () (##fast-call agetq__0 'final: _%properties197220%_)))
               (_%metaclass197318%_
                (let ((_%$%metaclass197312197314%_
                       (let ()
                         (##fast-call
                          agetq__0
                          'metaclass:
                          _%properties197220%_))))
                  (if _%$%metaclass197312197314%_
                      (let ((_%metaclass197316%_ _%$%metaclass197312197314%_))
                        (if (##structure-instance-of?
                             _%metaclass197316%_
                             'class)
                            '#!void
                            (error '"metaclass is not a class type"
                                   'class:
                                   _%type-id197215%_
                                   'metaclass:
                                   _%metaclass197316%_))
                        _%metaclass197316%_)
                      '#f)))
               (_%system?197320%_
                (let () (##fast-call agetq__0 'system: _%properties197220%_)))
               (_%opaque?197355%_
                (let ((_%$e197326%_
                       (let ((_%eq-entry197322%_
                              (assq 'equal: _%properties197220%_)))
                         (if _%eq-entry197322%_
                             (not (##cdr _%eq-entry197322%_))
                             (let ((_%tr-entry197324%_
                                    (assq 'transparent: _%properties197220%_)))
                               (if _%tr-entry197324%_
                                   (not (##cdr _%tr-entry197324%_))
                                   '#f))))))
                  (if _%$e197326%_
                      _%$e197326%_
                      (let* ((_%f197346%_ type-opaque?)
                             (_%lst197349%_
                              (let ()
                                (##fast-call
                                 agetq__case1
                                 'direct-supers:
                                 _%properties197220%_
                                 '()))))
                        (##fast-call
                         __ormap__case0
                         _%f197346%_
                         _%lst197349%_)))))
               (_%acyclic?197357%_
                (let () (##fast-call agetq__0 'acyclic: _%properties197220%_)))
               (_%type-flags197362%_
                (##fxior type-flag-id
                         (if (or _%system?197320%_
                                 (let ()
                                   (##fast-call
                                    agetq__0
                                    'abstract:
                                    _%properties197220%_)))
                             '0
                             type-flag-concrete)
                         (if _%final?197311%_ '0 type-flag-extensible)
                         (if _%opaque?197355%_ type-flag-opaque '0)
                         (if _%struct?197309%_ class-type-flag-struct '0)
                         (if _%metaclass197318%_ class-type-flag-metaclass '0)
                         (if _%system?197320%_ class-type-flag-system '0)
                         (if _%acyclic?197357%_ class-type-flag-acyclic '0)))
               (_%precedence-list197370%_
                (let ((_%$e197364%_ (memq t::t _%precedence-list197218%_)))
                  (if _%$e197364%_
                      (let ((_%tail197367%_ _%$e197364%_))
                        (if (null? (cdr _%tail197367%_))
                            _%precedence-list197218%_
                            (error '"BUG: t::t is not last in the precedence list"
                                   'precedence-list:
                                   _%precedence-list197218%_)))
                      (append _%precedence-list197218%_ (cons t::t '())))))
               (_%klass197375%_
                (if _%metaclass197318%_
                    (let ((_%val197372%_
                           (make-instance
                            _%metaclass197318%_
                            _%type-id197215%_
                            _%type-name197216%_
                            _%type-flags197362%_
                            _%type-super197217%_
                            _%field-info197258%_
                            _%precedence-list197370%_
                            _%slot-vector197219%_
                            _%slot-table197222%_
                            _%properties197220%_
                            _%constructor197221%_
                            _%methods197223%_
                            '#f
                            '#f
                            '#f)))
                      (if (##structure-instance-of? _%val197372%_ 'class)
                          _%val197372%_
                          (begin
                            (let ()
                              (declare (not safe))
                              (raise-contract-violation-error
                               '"contract violation"
                               'context:
                               '"\"gerbil/runtime/mop.ss\"@332.16-335.40"
                               'contract:
                               '(class-type? val)
                               'value:
                               _%val197372%_))
                            '#!void)))
                    (##structure
                     class::t
                     _%type-id197215%_
                     _%type-name197216%_
                     _%type-flags197362%_
                     _%type-super197217%_
                     _%field-info197258%_
                     _%precedence-list197370%_
                     _%slot-vector197219%_
                     _%slot-table197222%_
                     _%properties197220%_
                     _%constructor197221%_
                     _%methods197223%_
                     '#f
                     '#f
                     '#f))))
          (for-each
           (lambda (_%super197378%_)
             (__register-subclass! _%super197378%_ _%klass197375%_))
           (let ()
             (##fast-call
              agetq__case1
              'direct-supers:
              _%properties197220%_
              '())))
          _%klass197375%_))))
  (define __register-subclass!
    (lambda (_%parent197182%_ _%klass197183%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again197187%_ ((_%spin197190%_ '0))
          (if (##fx= (##vector-cas! __class-type-properties-lock '0 '1 '0) '0)
              (##vector-set! __class-type-properties-lock '1 (current-thread))
              (if (##fx< _%spin197190%_ '10)
                  (let ()
                    (##thread-yield!)
                    (let ((__tmp199778 (##fx+ _%spin197190%_ '1)))
                      (declare (not safe))
                      (_%again197187%_ __tmp199778)))
                  (let ((_%owner197196%_
                         (##vector-ref __class-type-properties-lock '1)))
                    (if (eq? _%owner197196%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner197196%_)
                            (let ()
                              (##thread-yield!)
                              (let ()
                                (declare (not safe))
                                (_%again197187%_ '0)))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r197210%_
             (let* ((_%props197202%_
                     (##unchecked-structure-ref _%parent197182%_ '9 '#f '#f))
                    (_%$e197204%_ (assq 'subclasses: _%props197202%_)))
               (if _%$e197204%_
                   (let ((_%entry197207%_ _%$e197204%_))
                     (##set-cdr!
                      _%entry197207%_
                      (cons _%klass197183%_ (##cdr _%entry197207%_))))
                   (##unchecked-structure-set!
                    _%parent197182%_
                    (cons (cons 'subclasses: (cons _%klass197183%_ '()))
                          _%props197202%_)
                    '9
                    '#f
                    '#f)))))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! __class-type-properties-lock '1 '#f)
            (##vector-cas! __class-type-properties-lock '0 '0 '1)))
        _%$r197210%_)))
  (define class-type-id
    (lambda (_%klass197180%_)
      (##structure-ref _%klass197180%_ '1 class::t 'id)))
  (define &class-type-id
    (lambda (_%klass197178%_)
      (##unchecked-structure-ref _%klass197178%_ '1 class::t 'id)))
  (define class-type-id-set!
    (lambda (_%klass197175%_ _%val197176%_)
      (##structure-set! _%klass197175%_ _%val197176%_ '1 class::t 'id)))
  (define &class-type-id-set!
    (lambda (_%klass197170%_ _%val197172%_)
      (##unchecked-structure-set!
       _%klass197170%_
       _%val197172%_
       '1
       class::t
       'id)))
  (define class-type-name
    (lambda (_%klass197168%_)
      (##structure-ref _%klass197168%_ '2 class::t 'name)))
  (define &class-type-name
    (lambda (_%klass197166%_)
      (##unchecked-structure-ref _%klass197166%_ '2 class::t 'name)))
  (define class-type-name-set!
    (lambda (_%klass197163%_ _%val197164%_)
      (##structure-set! _%klass197163%_ _%val197164%_ '2 class::t 'name)))
  (define &class-type-name-set!
    (lambda (_%klass197158%_ _%val197160%_)
      (##unchecked-structure-set!
       _%klass197158%_
       _%val197160%_
       '2
       class::t
       'name)))
  (define class-type-flags
    (lambda (_%klass197156%_)
      (##structure-ref _%klass197156%_ '3 class::t 'flags)))
  (define &class-type-flags
    (lambda (_%klass197154%_)
      (##unchecked-structure-ref _%klass197154%_ '3 class::t 'flags)))
  (define class-type-flags-set!
    (lambda (_%klass197151%_ _%val197152%_)
      (##structure-set! _%klass197151%_ _%val197152%_ '3 class::t 'flags)))
  (define &class-type-flags-set!
    (lambda (_%klass197146%_ _%val197148%_)
      (##unchecked-structure-set!
       _%klass197146%_
       _%val197148%_
       '3
       class::t
       'flags)))
  (define class-type-super
    (lambda (_%klass197144%_)
      (##structure-ref _%klass197144%_ '4 class::t 'super)))
  (define &class-type-super
    (lambda (_%klass197142%_)
      (##unchecked-structure-ref _%klass197142%_ '4 class::t 'super)))
  (define class-type-super-set!
    (lambda (_%klass197139%_ _%val197140%_)
      (##structure-set! _%klass197139%_ _%val197140%_ '4 class::t 'super)))
  (define &class-type-super-set!
    (lambda (_%klass197134%_ _%val197136%_)
      (##unchecked-structure-set!
       _%klass197134%_
       _%val197136%_
       '4
       class::t
       'super)))
  (define class-type-fields
    (lambda (_%klass197132%_)
      (##structure-ref _%klass197132%_ '5 class::t 'fields)))
  (define &class-type-fields
    (lambda (_%klass197130%_)
      (##unchecked-structure-ref _%klass197130%_ '5 class::t 'fields)))
  (define class-type-fields-set!
    (lambda (_%klass197127%_ _%val197128%_)
      (##structure-set! _%klass197127%_ _%val197128%_ '5 class::t 'fields)))
  (define &class-type-fields-set!
    (lambda (_%klass197122%_ _%val197124%_)
      (##unchecked-structure-set!
       _%klass197122%_
       _%val197124%_
       '5
       class::t
       'fields)))
  (define class-type-precedence-list
    (lambda (_%klass197120%_)
      (##structure-ref _%klass197120%_ '6 class::t 'precedence-list)))
  (define &class-type-precedence-list
    (lambda (_%klass197118%_)
      (##unchecked-structure-ref
       _%klass197118%_
       '6
       class::t
       'precedence-list)))
  (define class-type-precedence-list-set!
    (lambda (_%klass197115%_ _%val197116%_)
      (##structure-set!
       _%klass197115%_
       _%val197116%_
       '6
       class::t
       'precedence-list)))
  (define &class-type-precedence-list-set!
    (lambda (_%klass197110%_ _%val197112%_)
      (##unchecked-structure-set!
       _%klass197110%_
       _%val197112%_
       '6
       class::t
       'precedence-list)))
  (define class-type-slot-vector
    (lambda (_%klass197108%_)
      (##structure-ref _%klass197108%_ '7 class::t 'slot-vector)))
  (define &class-type-slot-vector
    (lambda (_%klass197106%_)
      (##unchecked-structure-ref _%klass197106%_ '7 class::t 'slot-vector)))
  (define class-type-slot-vector-set!
    (lambda (_%klass197103%_ _%val197104%_)
      (##structure-set!
       _%klass197103%_
       _%val197104%_
       '7
       class::t
       'slot-vector)))
  (define &class-type-slot-vector-set!
    (lambda (_%klass197098%_ _%val197100%_)
      (##unchecked-structure-set!
       _%klass197098%_
       _%val197100%_
       '7
       class::t
       'slot-vector)))
  (define class-type-slot-table
    (lambda (_%klass197096%_)
      (##structure-ref _%klass197096%_ '8 class::t 'slot-table)))
  (define &class-type-slot-table
    (lambda (_%klass197094%_)
      (##unchecked-structure-ref _%klass197094%_ '8 class::t 'slot-table)))
  (define class-type-slot-table-set!
    (lambda (_%klass197091%_ _%val197092%_)
      (##structure-set!
       _%klass197091%_
       _%val197092%_
       '8
       class::t
       'slot-table)))
  (define &class-type-slot-table-set!
    (lambda (_%klass197086%_ _%val197088%_)
      (##unchecked-structure-set!
       _%klass197086%_
       _%val197088%_
       '8
       class::t
       'slot-table)))
  (define class-type-properties
    (lambda (_%klass197084%_)
      (##structure-ref _%klass197084%_ '9 class::t 'properties)))
  (define &class-type-properties
    (lambda (_%klass197082%_)
      (##unchecked-structure-ref _%klass197082%_ '9 class::t 'properties)))
  (define class-type-properties-set!
    (lambda (_%klass197079%_ _%val197080%_)
      (##structure-set!
       _%klass197079%_
       _%val197080%_
       '9
       class::t
       'properties)))
  (define &class-type-properties-set!
    (lambda (_%klass197074%_ _%val197076%_)
      (##unchecked-structure-set!
       _%klass197074%_
       _%val197076%_
       '9
       class::t
       'properties)))
  (define class-type-constructor
    (lambda (_%klass197072%_)
      (##structure-ref _%klass197072%_ '10 class::t 'constructor)))
  (define &class-type-constructor
    (lambda (_%klass197070%_)
      (##unchecked-structure-ref _%klass197070%_ '10 class::t 'constructor)))
  (define class-type-constructor-set!
    (lambda (_%klass197067%_ _%val197068%_)
      (##structure-set!
       _%klass197067%_
       _%val197068%_
       '10
       class::t
       'constructor)))
  (define &class-type-constructor-set!
    (lambda (_%klass197062%_ _%val197064%_)
      (##unchecked-structure-set!
       _%klass197062%_
       _%val197064%_
       '10
       class::t
       'constructor)))
  (define class-type-methods
    (lambda (_%klass197060%_)
      (##structure-ref _%klass197060%_ '11 class::t 'methods)))
  (define &class-type-methods
    (lambda (_%klass197058%_)
      (##unchecked-structure-ref _%klass197058%_ '11 class::t 'methods)))
  (define class-type-methods-set!
    (lambda (_%klass197055%_ _%val197056%_)
      (##structure-set! _%klass197055%_ _%val197056%_ '11 class::t 'methods)))
  (define &class-type-methods-set!
    (lambda (_%klass197050%_ _%val197052%_)
      (##unchecked-structure-set!
       _%klass197050%_
       _%val197052%_
       '11
       class::t
       'methods)))
  (define class-type-specializer
    (lambda (_%klass197048%_)
      (##structure-ref _%klass197048%_ '12 class::t 'specializer)))
  (define &class-type-specializer
    (lambda (_%klass197046%_)
      (##unchecked-structure-ref _%klass197046%_ '12 class::t 'specializer)))
  (define class-type-specializer-set!
    (lambda (_%klass197043%_ _%val197044%_)
      (##structure-set!
       _%klass197043%_
       _%val197044%_
       '12
       class::t
       'specializer)))
  (define &class-type-specializer-set!
    (lambda (_%klass197038%_ _%val197040%_)
      (##unchecked-structure-set!
       _%klass197038%_
       _%val197040%_
       '12
       class::t
       'specializer)))
  (define class-type-interface
    (lambda (_%klass197036%_)
      (##structure-ref _%klass197036%_ '13 class::t 'interface)))
  (define &class-type-interface
    (lambda (_%klass197034%_)
      (##unchecked-structure-ref _%klass197034%_ '13 class::t 'interface)))
  (define class-type-interface-set!
    (lambda (_%klass197031%_ _%val197032%_)
      (##structure-set!
       _%klass197031%_
       _%val197032%_
       '13
       class::t
       'interface)))
  (define &class-type-interface-set!
    (lambda (_%klass197026%_ _%val197028%_)
      (##unchecked-structure-set!
       _%klass197026%_
       _%val197028%_
       '13
       class::t
       'interface)))
  (define class-type-initializer
    (lambda (_%klass197024%_)
      (##structure-ref _%klass197024%_ '14 class::t 'initializer)))
  (define &class-type-initializer
    (lambda (_%klass197022%_)
      (##unchecked-structure-ref _%klass197022%_ '14 class::t 'initializer)))
  (define class-type-initializer-set!
    (lambda (_%klass197019%_ _%val197020%_)
      (##structure-set!
       _%klass197019%_
       _%val197020%_
       '14
       class::t
       'initializer)))
  (define &class-type-initializer-set!
    (lambda (_%klass197014%_ _%val197016%_)
      (##unchecked-structure-set!
       _%klass197014%_
       _%val197016%_
       '14
       class::t
       'initializer)))
  (define type-field-list
    (lambda (_%type196894%_)
      (letrec ((_%__fields->list196901%_
                (lambda (_%fields196964%_)
                  (let* ((_%fields196973%_ _%fields196964%_)
                         (_%fields-len196985%_
                          (##vector-length _%fields196973%_)))
                    (let _%loop196987%_ ((_%i196989%_ '0) (_%r196990%_ '()))
                      (let ((_%i197002%_ _%i196989%_))
                        (if (##fx< _%i197002%_ _%fields-len196985%_)
                            (let ((__tmp199780 (##fx+ _%i197002%_ '3))
                                  (__tmp199779
                                   (cons (vector-ref
                                          _%fields196973%_
                                          _%i197002%_)
                                         _%r196990%_)))
                              (declare (not safe))
                              (_%loop196987%_ __tmp199780 __tmp199779))
                            (reverse! _%r196990%_)))))))
               (_%fields->list196902%_
                (lambda (_%fields196943%_)
                  (let ((_%fields196952%_ _%fields196943%_))
                    (declare (not safe))
                    (_%__fields->list196901%_ _%fields196952%_)))))
        (let _%loop196904%_ ((_%type196906%_ _%type196894%_))
          (if (##type? _%type196906%_)
              (if (eq? _%type196906%_ ##type-type)
                  '()
                  (let ((_%$e196910%_ (##type-super _%type196906%_)))
                    (if _%$e196910%_
                        (let ((_%super196913%_ _%$e196910%_))
                          (append (let ()
                                    (declare (not safe))
                                    (_%loop196904%_ _%super196913%_))
                                  (let* ((_%fields196915%_
                                          (##type-fields _%type196906%_))
                                         (_%fields196919%_ _%fields196915%_))
                                    (declare (not safe))
                                    (_%__fields->list196901%_
                                     _%fields196919%_))))
                        (let* ((_%fields196931%_
                                (##type-fields _%type196906%_))
                               (_%fields196935%_ _%fields196931%_))
                          (declare (not safe))
                          (_%__fields->list196901%_ _%fields196935%_)))))
              '())))))
  (define __class-type-field-list
    (lambda (_%klass196849%_)
      (let ((_%klass196858%_ _%klass196849%_))
        (letrec ((_%get-fields!196870%_
                  (lambda (_%klass196885%_ _%type196886%_)
                    (let ((_%fields196888%_ (type-field-list _%type196886%_)))
                      (##structure-set!
                       _%klass196885%_
                       (cons (cons 'fields: _%fields196888%_)
                             (##structure-ref _%klass196885%_ '9 class::t '#f))
                       '9
                       class::t
                       '#f)
                      _%fields196888%_))))
          (let* ((_%props196872%_
                  (##unchecked-structure-ref _%klass196858%_ '9 '#f '#f))
                 (_%$e196874%_
                  (let () (##fast-call agetq__0 'fields: _%props196872%_))))
            (if _%$e196874%_
                _%$e196874%_
                (let ((_%$e196877%_
                       (let ()
                         (##fast-call
                          agetq__0
                          'system-type:
                          _%props196872%_))))
                  (if _%$e196877%_
                      (let ()
                        (declare (not safe))
                        (_%get-fields!196870%_ _%klass196858%_ _%$e196877%_))
                      (let ()
                        (declare (not safe))
                        (_%get-fields!196870%_
                         _%klass196858%_
                         _%klass196858%_))))))))))
  (define class-type-field-list
    (lambda (_%klass196825%_)
      (let ((_%klass196837%_
             (let ((_%val196834%_ _%klass196825%_))
               (if (##structure-instance-of? _%val196834%_ 'class)
                   _%val196834%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@429.30-429.35"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val196834%_))
                     '#!void)))))
        (__class-type-field-list _%klass196837%_))))
  (define __class-type-slot-list
    (lambda (_%klass196804%_)
      (let ((_%klass196813%_ _%klass196804%_))
        (vector->list
         (##unchecked-structure-ref _%klass196813%_ '7 '#f '#f)
         '1))))
  (define class-type-slot-list
    (lambda (_%klass196780%_)
      (let ((_%klass196792%_
             (let ((_%val196789%_ _%klass196780%_))
               (if (##structure-instance-of? _%val196789%_ 'class)
                   _%val196789%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@445.29-445.34"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val196789%_))
                     '#!void)))))
        (__class-type-slot-list _%klass196792%_))))
  (define __class-type-field-count
    (lambda (_%klass196759%_)
      (let ((_%klass196768%_ _%klass196759%_))
        (##fx- (##vector-length
                (##unchecked-structure-ref _%klass196768%_ '7 '#f '#f))
               '1))))
  (define class-type-field-count
    (lambda (_%klass196735%_)
      (let ((_%klass196747%_
             (let ((_%val196744%_ _%klass196735%_))
               (if (##structure-instance-of? _%val196744%_ 'class)
                   _%val196744%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@448.31-448.36"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val196744%_))
                     '#!void)))))
        (__class-type-field-count _%klass196747%_))))
  (define __class-type-seal!
    (lambda (_%klass196692%_)
      (let ((_%klass196701%_ _%klass196692%_))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again196715%_ ((_%spin196718%_ '0))
            (if (##fx= (##vector-cas! __class-type-properties-lock '0 '1 '0)
                       '0)
                (##vector-set!
                 __class-type-properties-lock
                 '1
                 (current-thread))
                (if (##fx< _%spin196718%_ '10)
                    (let ()
                      (##thread-yield!)
                      (let ((__tmp199781 (##fx+ _%spin196718%_ '1)))
                        (declare (not safe))
                        (_%again196715%_ __tmp199781)))
                    (let ((_%owner196724%_
                           (##vector-ref __class-type-properties-lock '1)))
                      (if (eq? _%owner196724%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner196724%_)
                              (let ()
                                (##thread-yield!)
                                (let ()
                                  (declare (not safe))
                                  (_%again196715%_ '0)))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r196730%_
               (begin
                 (##unchecked-structure-set!
                  _%klass196701%_
                  (##fxior class-type-flag-sealed
                           (##type-flags _%klass196701%_))
                  '3
                  class::t
                  class-type-seal!)
                 (##unchecked-structure-set!
                  _%klass196701%_
                  '#f
                  '14
                  '#f
                  '#f))))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! __class-type-properties-lock '1 '#f)
              (##vector-cas! __class-type-properties-lock '0 '0 '1)))
          _%$r196730%_)
        '#!void)))
  (define class-type-seal!
    (lambda (_%klass196668%_)
      (let ((_%klass196680%_
             (let ((_%val196677%_ _%klass196668%_))
               (if (##structure-instance-of? _%val196677%_ 'class)
                   _%val196677%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@450.25-450.30"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val196677%_))
                     '#!void)))))
        (__class-type-seal! _%klass196680%_))))
  (define __class-type-properties-lock (vector '0 '#f))
  (define __class-type-properties-put!
    (lambda (_%klass196618%_ _%key196619%_ _%val196620%_)
      (let* ((_%klass196629%_ _%klass196618%_) (_%key196634%_ _%key196619%_))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again196646%_ ((_%spin196649%_ '0))
            (if (##fx= (##vector-cas! __class-type-properties-lock '0 '1 '0)
                       '0)
                (##vector-set!
                 __class-type-properties-lock
                 '1
                 (current-thread))
                (if (##fx< _%spin196649%_ '10)
                    (let ()
                      (##thread-yield!)
                      (let ((__tmp199782 (##fx+ _%spin196649%_ '1)))
                        (declare (not safe))
                        (_%again196646%_ __tmp199782)))
                    (let ((_%owner196655%_
                           (##vector-ref __class-type-properties-lock '1)))
                      (if (eq? _%owner196655%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner196655%_)
                              (let ()
                                (##thread-yield!)
                                (let ()
                                  (declare (not safe))
                                  (_%again196646%_ '0)))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r196663%_
               (let ((_%props196661%_
                      (##unchecked-structure-ref _%klass196629%_ '9 '#f '#f)))
                 (if (assq _%key196634%_ _%props196661%_)
                     '#!void
                     (##unchecked-structure-set!
                      _%klass196629%_
                      (cons (cons _%key196634%_ _%val196620%_) _%props196661%_)
                      '9
                      '#f
                      '#f)))))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! __class-type-properties-lock '1 '#f)
              (##vector-cas! __class-type-properties-lock '0 '0 '1)))
          _%$r196663%_))))
  (define class-type-properties-put!
    (lambda (_%klass196586%_ _%key196587%_ _%val196588%_)
      (let* ((_%klass196600%_
              (let ((_%val196597%_ _%klass196586%_))
                (if (##structure-instance-of? _%val196597%_ 'class)
                    _%val196597%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@462.35-462.40"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val196597%_))
                      '#!void))))
             (_%key196608%_
              (let ((_%val196605%_ _%key196587%_))
                (if (keyword? _%val196605%_)
                    _%val196605%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@462.52-462.55"
                         'contract:
                         '(keyword? val)
                         'value:
                         _%val196605%_))
                      '#!void)))))
        (__class-type-properties-put!
         _%klass196600%_
         _%key196608%_
         _%val196588%_))))
  (define __class-type-printable-slots
    (lambda (_%klass196450%_)
      (let ((_%klass196459%_ _%klass196450%_))
        (letrec ((_%get-field-vector196471%_
                  (lambda (_%type196570%_)
                    (let _%loop196572%_ ((_%type196574%_ _%type196570%_))
                      (let* ((_%fields196576%_ (##type-fields _%type196574%_))
                             (_%$e196578%_ (##type-super _%type196574%_)))
                        (if _%$e196578%_
                            (let* ((_%super196581%_ _%$e196578%_)
                                   (_%super-fields196583%_
                                    (let ()
                                      (declare (not safe))
                                      (_%loop196572%_ _%super196581%_))))
                              (vector-append
                               _%super-fields196583%_
                               _%fields196576%_))
                            _%fields196576%_)))))
                 (_%get-printable-slot-alist196472%_
                  (lambda (_%type196524%_)
                    (let* ((_%fields196526%_
                            (let ()
                              (declare (not safe))
                              (_%get-field-vector196471%_ _%type196524%_)))
                           (_%count196528%_ (vector-length _%fields196526%_)))
                      (let _%loop196531%_ ((_%i196533%_ '0)
                                           (_%offset196534%_ '1)
                                           (_%r196535%_ '()))
                        (let* ((_%i196549%_ _%i196533%_)
                               (_%offset196554%_ _%offset196534%_))
                          (if (##fx< _%i196549%_ _%count196528%_)
                              (let ((_%slot-name196564%_
                                     (vector-ref _%fields196526%_ _%i196549%_))
                                    (_%slot-flags196565%_
                                     (vector-ref
                                      _%fields196526%_
                                      (##fx+ _%i196549%_ '1)))
                                    (_%next-i196566%_ (##fx+ _%i196549%_ '3)))
                                (if (##fx= (fxand _%slot-flags196565%_ '1) '0)
                                    (let ((__tmp199784
                                           (##fx+ _%offset196554%_ '1))
                                          (__tmp199783
                                           (cons (cons _%slot-name196564%_
                                                       _%offset196554%_)
                                                 _%r196535%_)))
                                      (declare (not safe))
                                      (_%loop196531%_
                                       _%next-i196566%_
                                       __tmp199784
                                       __tmp199783))
                                    (let ((__tmp199785
                                           (##fx+ _%offset196554%_ '1)))
                                      (declare (not safe))
                                      (_%loop196531%_
                                       _%next-i196566%_
                                       __tmp199785
                                       _%r196535%_))))
                              (reverse! _%r196535%_)))))))
                 (_%get-printable-slots!196473%_
                  (lambda (_%klass196488%_ _%type196489%_)
                    (let ((_%printable196491%_
                           (let ()
                             (declare (not safe))
                             (_%get-printable-slot-alist196472%_
                              _%type196489%_))))
                      (let* ((_%klass196493%_ _%klass196488%_)
                             (_%key196496%_ 'printable-slots:)
                             (_%val196499%_ _%printable196491%_)
                             (_%klass196506%_
                              (let ((_%val196503%_ _%klass196493%_))
                                (if (##structure-instance-of?
                                     _%val196503%_
                                     'class)
                                    _%val196503%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         'gerbil/runtime/mop
                                         'contract:
                                         '(class-type? val)
                                         'value:
                                         _%val196503%_))
                                      '#!void))))
                             (_%key196520%_
                              (let ((_%val196517%_ _%key196496%_))
                                _%val196517%_)))
                        (__class-type-properties-put!
                         _%klass196506%_
                         _%key196520%_
                         _%val196499%_))
                      _%printable196491%_))))
          (let* ((_%props196475%_
                  (##unchecked-structure-ref _%klass196459%_ '9 '#f '#f))
                 (_%$e196477%_
                  (let ()
                    (##fast-call agetq__0 'printable-slots: _%props196475%_))))
            (if _%$e196477%_
                _%$e196477%_
                (let ((_%$e196480%_
                       (let ()
                         (##fast-call
                          agetq__0
                          'system-type:
                          _%props196475%_))))
                  (if _%$e196480%_
                      (let ()
                        (declare (not safe))
                        (_%get-printable-slots!196473%_
                         _%klass196459%_
                         _%$e196480%_))
                      (let ()
                        (declare (not safe))
                        (_%get-printable-slots!196473%_
                         _%klass196459%_
                         _%klass196459%_))))))))))
  (define class-type-printable-slots
    (lambda (_%klass196426%_)
      (let ((_%klass196438%_
             (let ((_%val196435%_ _%klass196426%_))
               (if (##structure-instance-of? _%val196435%_ 'class)
                   _%val196435%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@471.35-471.40"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val196435%_))
                     '#!void)))))
        (__class-type-printable-slots _%klass196438%_))))
  (define __substruct?
    (lambda (_%maybe-sub-struct196391%_ _%maybe-super-struct196392%_)
      (let* ((_%maybe-sub-struct196401%_ _%maybe-sub-struct196391%_)
             (_%maybe-super-struct196406%_ _%maybe-super-struct196392%_)
             (_%maybe-super-struct-id196416%_
              (##type-id _%maybe-super-struct196406%_)))
        (let _%lp196418%_ ((_%super-struct196420%_ _%maybe-sub-struct196401%_))
          (if _%super-struct196420%_
              (if (eq? _%maybe-super-struct-id196416%_
                       (##type-id _%super-struct196420%_))
                  '#t
                  (let ((__tmp199786 (##type-super _%super-struct196420%_)))
                    (declare (not safe))
                    (_%lp196418%_ __tmp199786)))
              '#f)))))
  (define substruct?
    (lambda (_%maybe-sub-struct196360%_ _%maybe-super-struct196361%_)
      (let* ((_%maybe-sub-struct196373%_
              (let ((_%val196370%_ _%maybe-sub-struct196360%_))
                (if (##structure-instance-of? _%val196370%_ 'class)
                    _%val196370%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@517.19-517.35"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val196370%_))
                      '#!void))))
             (_%maybe-super-struct196381%_
              (let ((_%val196378%_ _%maybe-super-struct196361%_))
                (if (##structure-instance-of? _%val196378%_ 'class)
                    _%val196378%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@517.47-517.65"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val196378%_))
                      '#!void)))))
        (__substruct?
         _%maybe-sub-struct196373%_
         _%maybe-super-struct196381%_))))
  (define base-struct/1
    (lambda (_%klass196340%_)
      (if (##structure-instance-of? _%klass196340%_ 'class)
          (if (let* ((_%klass196343%_ _%klass196340%_)
                     (_%klass196350%_
                      (let ((_%val196347%_ _%klass196343%_)) _%val196347%_)))
                (__class-type-struct? _%klass196350%_))
              _%klass196340%_
              (##type-super _%klass196340%_))
          (if _%klass196340%_
              (error '"not a class or false" _%klass196340%_)
              '#f))))
  (define base-struct/2
    (lambda (_%klass1196275%_ _%klass2196276%_)
      (let ((_%s1196278%_ (base-struct/1 _%klass1196275%_))
            (_%s2196279%_ (base-struct/1 _%klass2196276%_)))
        (if (or (not _%s1196278%_)
                (and _%s2196279%_
                     (let* ((_%maybe-sub-struct196284%_ _%s1196278%_)
                            (_%maybe-super-struct196287%_ _%s2196279%_)
                            (_%maybe-sub-struct196294%_
                             (let ((_%val196291%_ _%maybe-sub-struct196284%_))
                               (if (##structure-instance-of?
                                    _%val196291%_
                                    'class)
                                   _%val196291%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (raise-contract-violation-error
                                        '"contract violation"
                                        'context:
                                        'gerbil/runtime/mop
                                        'contract:
                                        '(class-type? val)
                                        'value:
                                        _%val196291%_))
                                     '#!void))))
                            (_%maybe-super-struct196306%_
                             (let ((_%val196303%_
                                    _%maybe-super-struct196287%_))
                               (if (##structure-instance-of?
                                    _%val196303%_
                                    'class)
                                   _%val196303%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (raise-contract-violation-error
                                        '"contract violation"
                                        'context:
                                        'gerbil/runtime/mop
                                        'contract:
                                        '(class-type? val)
                                        'value:
                                        _%val196303%_))
                                     '#!void)))))
                       (__substruct?
                        _%maybe-sub-struct196294%_
                        _%maybe-super-struct196306%_))))
            _%s2196279%_
            (if (or (not _%s2196279%_)
                    (and _%s1196278%_
                         (let* ((_%maybe-sub-struct196314%_ _%s2196279%_)
                                (_%maybe-super-struct196317%_ _%s1196278%_)
                                (_%maybe-sub-struct196324%_
                                 (let ((_%val196321%_
                                        _%maybe-sub-struct196314%_))
                                   (if (##structure-instance-of?
                                        _%val196321%_
                                        'class)
                                       _%val196321%_
                                       (begin
                                         (let ()
                                           (declare (not safe))
                                           (raise-contract-violation-error
                                            '"contract violation"
                                            'context:
                                            'gerbil/runtime/mop
                                            'contract:
                                            '(class-type? val)
                                            'value:
                                            _%val196321%_))
                                         '#!void))))
                                (_%maybe-super-struct196334%_
                                 (let ((_%val196331%_
                                        _%maybe-super-struct196317%_))
                                   (if (##structure-instance-of?
                                        _%val196331%_
                                        'class)
                                       _%val196331%_
                                       (begin
                                         (let ()
                                           (declare (not safe))
                                           (raise-contract-violation-error
                                            '"contract violation"
                                            'context:
                                            'gerbil/runtime/mop
                                            'contract:
                                            '(class-type? val)
                                            'value:
                                            _%val196331%_))
                                         '#!void)))))
                           (__substruct?
                            _%maybe-sub-struct196324%_
                            _%maybe-super-struct196334%_))))
                _%s1196278%_
                (error '"bad mixin: incompatible struct bases"
                       _%klass1196275%_
                       _%klass2196276%_
                       _%s1196278%_
                       _%s2196279%_))))))
  (define base-struct/list
    (lambda (_%all-supers196130%_)
      (let* ((_%$%all-supers196131196156%_ _%all-supers196130%_)
             (_%$%E196136196160%_
              (lambda ()
                (error '"No clause matching"
                       _%$%all-supers196131196156%_
                       '([])
                       '([x])
                       '([x y])
                       '([x y ...]))
                '#!void)))
        (let ((_%$%K196154196272%_ (lambda () '#f))
              (_%$%K196151196258%_
               (lambda (_%x196256%_) (base-struct/1 _%x196256%_)))
              (_%$%K196146196235%_
               (lambda (_%y196232%_ _%x196233%_)
                 (base-struct/2 _%x196233%_ _%y196232%_)))
              (_%$%K196137196197%_
               (lambda (_%y196164%_ _%x196165%_)
                 (let* ((_%f196185%_ base-struct/2)
                        (_%iv196188%_ _%x196165%_)
                        (_%lst196191%_ _%y196164%_))
                   (##fast-call
                    __foldr__case0
                    _%f196185%_
                    _%iv196188%_
                    _%lst196191%_)))))
          (let* ((_%__match199614199615%_
                  (lambda (_%$%hd196138196200%_ _%$%tl196139196202%_)
                    (let ((_%x196205%_ _%$%hd196138196200%_))
                      (letrec ((_%$%splice-rest196141196207%_
                                (lambda (_%$%rest196145196214%_ _%y196216%_)
                                  (if (null? _%$%rest196145196214%_)
                                      (let ()
                                        (declare (not safe))
                                        (_%$%K196137196197%_
                                         _%y196216%_
                                         _%x196205%_))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%E196136196160%_)))))
                               (_%$%splice-try196143196209%_
                                (lambda (_%$%hd196144196218%_
                                         _%$%rest196145196220%_
                                         _%$%y196140196221%_)
                                  (let ((_%y196223%_ _%$%hd196144196218%_))
                                    (let ((__tmp199788
                                           (##cdr _%$%rest196145196220%_))
                                          (__tmp199787
                                           (cons _%y196223%_
                                                 _%$%y196140196221%_)))
                                      (declare (not safe))
                                      (_%$%splice-loop196142196211%_
                                       __tmp199788
                                       __tmp199787)))))
                               (_%$%splice-loop196142196211%_
                                (lambda (_%$%rest196145196225%_
                                         _%$%y196140196226%_)
                                  (if (pair? _%$%rest196145196225%_)
                                      (let ((__tmp199789
                                             (##car _%$%rest196145196225%_)))
                                        (declare (not safe))
                                        (_%$%splice-try196143196209%_
                                         __tmp199789
                                         _%$%rest196145196225%_
                                         _%$%y196140196226%_))
                                      (let ((__tmp199790
                                             (reverse _%$%y196140196226%_)))
                                        (declare (not safe))
                                        (_%$%splice-rest196141196207%_
                                         _%$%rest196145196225%_
                                         __tmp199790))))))
                        (let ()
                          (declare (not safe))
                          (_%$%splice-loop196142196211%_
                           _%$%tl196139196202%_
                           '()))))))
                 (_%$%try-match196133196268%_
                  (lambda ()
                    (if (pair? _%$%all-supers196131196156%_)
                        (let ((_%$%tl196153196263%_
                               (##cdr _%$%all-supers196131196156%_))
                              (_%$%hd196152196261%_
                               (##car _%$%all-supers196131196156%_)))
                          (if (null? _%$%tl196153196263%_)
                              (let ((_%x196266%_ _%$%hd196152196261%_))
                                (base-struct/1 _%x196266%_))
                              (if (pair? _%$%tl196153196263%_)
                                  (let ((_%$%tl196150196247%_
                                         (##cdr _%$%tl196153196263%_))
                                        (_%$%hd196149196245%_
                                         (##car _%$%tl196153196263%_)))
                                    (if (null? _%$%tl196150196247%_)
                                        (let ((_%x196243%_
                                               _%$%hd196152196261%_)
                                              (_%y196250%_
                                               _%$%hd196149196245%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K196146196235%_
                                             _%y196250%_
                                             _%x196243%_)))
                                        (_%__match199614199615%_
                                         _%$%hd196152196261%_
                                         _%$%tl196153196263%_)))
                                  (_%__match199614199615%_
                                   _%$%hd196152196261%_
                                   _%$%tl196153196263%_))))
                        (let () (declare (not safe)) (_%$%E196136196160%_))))))
            (if (null? _%$%all-supers196131196156%_)
                (let () (declare (not safe)) (_%$%K196154196272%_))
                (let ()
                  (declare (not safe))
                  (_%$%try-match196133196268%_))))))))
  (define base-struct
    (lambda _%all-supers196128%_ (base-struct/list _%all-supers196128%_)))
  (define find-super-constructor
    (lambda (_%super196079%_)
      (let _%lp196081%_ ((_%rest196083%_ _%super196079%_)
                         (_%constructor196084%_ '#f))
        (let* ((_%$%rest196085196093%_ _%rest196083%_)
               (_%$%else196087196101%_ (lambda () _%constructor196084%_))
               (_%$%K196089196116%_
                (lambda (_%rest196104%_ _%hd196105%_)
                  (let ((_%$e196107%_
                         (##unchecked-structure-ref _%hd196105%_ '10 '#f '#f)))
                    (if _%$e196107%_
                        (let ((_%xconstructor196110%_ _%$e196107%_))
                          (if (or (not _%constructor196084%_)
                                  (eq? _%constructor196084%_
                                       _%xconstructor196110%_))
                              (let ()
                                (declare (not safe))
                                (_%lp196081%_
                                 _%rest196104%_
                                 _%xconstructor196110%_))
                              (error '"conflicting implicit constructors"
                                     _%constructor196084%_
                                     _%xconstructor196110%_)))
                        (let ()
                          (declare (not safe))
                          (_%lp196081%_
                           _%rest196104%_
                           _%constructor196084%_)))))))
          (if (pair? _%$%rest196085196093%_)
              (let ((_%$%hd196090196119%_ (##car _%$%rest196085196093%_))
                    (_%$%tl196091196121%_ (##cdr _%$%rest196085196093%_)))
                (let* ((_%hd196124%_ _%$%hd196090196119%_)
                       (_%rest196126%_ _%$%tl196091196121%_))
                  (declare (not safe))
                  (_%$%K196089196116%_ _%rest196126%_ _%hd196124%_)))
              (let () (declare (not safe)) (_%$%else196087196101%_)))))))
  (define compute-class-slots
    (lambda (_%class-precedence-list196071%_ _%direct-slots196072%_)
      (let ((__tmp199792
             (lambda (_%mixin196074%_)
               (let ((__tmp199793
                      (##unchecked-structure-ref _%mixin196074%_ '9 '#f '#f)))
                 (##fast-call agetq__case1 'direct-slots: __tmp199793 '()))))
            (__tmp199791
             (lambda (_%slot-list196076%_ _%slot-table196077%_)
               (values (list->vector _%slot-list196076%_)
                       _%slot-table196077%_))))
        (##fast-call
         c4-compute-class-slots
         _%class-precedence-list196071%_
         _%direct-slots196072%_
         __tmp199792
         __tmp199791))))
  (define @contract-make-class-type-constructor-1
    (lambda (_%id196041%_
             _%name196042%_
             _%direct-supers196043%_
             _%direct-slots196044%_
             _%properties196045%_
             _%constructor196046%_)
      (let* ((_%id196048%_ _%id196041%_)
             (_%name196052%_ _%name196042%_)
             (_%direct-supers196055%_ _%direct-supers196043%_)
             (_%direct-slots196058%_ _%direct-slots196044%_)
             (_%properties196061%_ _%properties196045%_)
             (_%$e196068%_ (not _%constructor196046%_)))
        (if _%$e196068%_ _%$e196068%_ (symbol? _%constructor196046%_)))))
  (define __make-class-type
    (lambda (_%id195808%_
             _%name195809%_
             _%direct-supers195810%_
             _%direct-slots195811%_
             _%properties195812%_
             _%constructor195813%_)
      (let* ((_%id195822%_ _%id195808%_)
             (_%name195827%_ _%name195809%_)
             (_%direct-supers195830%_ _%direct-supers195810%_)
             (_%direct-slots195833%_ _%direct-slots195811%_)
             (_%properties195836%_ _%properties195812%_)
             (_%constructor195839%_ _%constructor195813%_))
        (let ((_%$e195896%_
               (let* ((_%pred195887%_ (lambda (_%$obj195884%_) (not '#t)))
                      (_%lst195890%_ _%direct-supers195830%_))
                 (##fast-call __find _%pred195887%_ _%lst195890%_))))
          (if _%$e195896%_
              (error '"Illegal super class; not a class descriptor"
                     _%$e195896%_)
              (let ((_%$e195916%_
                     (let* ((_%pred195907%_ __class-type-final?)
                            (_%lst195910%_ _%direct-supers195830%_))
                       (##fast-call __find _%pred195907%_ _%lst195910%_))))
                (if _%$e195916%_
                    (error '"Cannot extend final class" _%$e195916%_)
                    '#!void))))
        (let ((_g199794_ (compute-precedence-list _%direct-supers195830%_)))
          (begin
            #!void
            (let ((_%precedence-list195923%_ (##values-ref _g199794_ 0))
                  (_%struct-super195924%_ (##values-ref _g199794_ 1)))
              (let ((_g199795_
                     (compute-class-slots
                      _%precedence-list195923%_
                      _%direct-slots195833%_)))
                (begin
                  (let ((_g199796_
                         (if (##values? _g199795_)
                             (##values-length _g199795_)
                             1)))
                    (if (not (##fx= _g199796_ 2))
                        (error "Context expects 2 values" _g199796_)))
                  (let ((_%slot-vector195926%_ (##values-ref _g199795_ 0))
                        (_%slot-table195927%_ (##values-ref _g199795_ 1)))
                    (let* ((_%properties195929%_
                            (cons (cons 'direct-slots: _%direct-slots195833%_)
                                  (cons (cons 'direct-supers:
                                              _%direct-supers195830%_)
                                        _%properties195836%_)))
                           (_%constructor*195934%_
                            (let ((_%$e195931%_ _%constructor195839%_))
                              (if _%$e195931%_
                                  _%$e195931%_
                                  (find-super-constructor
                                   _%direct-supers195830%_))))
                           (_%precedence-list196038%_
                            (if (or (let ()
                                      (##fast-call
                                       agetq__0
                                       'system:
                                       _%properties195929%_))
                                    (memq object::t _%precedence-list195923%_))
                                _%precedence-list195923%_
                                (let _%loop195939%_ ((_%tail195941%_
                                                      _%precedence-list195923%_)
                                                     (_%head195942%_ '()))
                                  (let* ((_%$%tail195943195951%_
                                          _%tail195941%_)
                                         (_%$%else195945195993%_
                                          (lambda ()
                                            (let* ((_%f195981%_ cons)
                                                   (_%iv195984%_
                                                    (cons object::t
                                                          (cons t::t '())))
                                                   (_%lst195987%_
                                                    _%head195942%_))
                                              (##fast-call
                                               __foldl__case0
                                               _%f195981%_
                                               _%iv195984%_
                                               _%lst195987%_))))
                                         (_%$%K195947196026%_
                                          (lambda (_%rest195996%_ _%hd195997%_)
                                            (if (eq? _%hd195997%_ t::t)
                                                (let* ((_%f196014%_ cons)
                                                       (_%iv196017%_
                                                        (cons object::t
                                                              _%tail195941%_))
                                                       (_%lst196020%_
                                                        _%head195942%_))
                                                  (##fast-call
                                                   __foldl__case0
                                                   _%f196014%_
                                                   _%iv196017%_
                                                   _%lst196020%_))
                                                (let ((__tmp199797
                                                       (cons _%hd195997%_
                                                             _%head195942%_)))
                                                  (declare (not safe))
                                                  (_%loop195939%_
                                                   _%rest195996%_
                                                   __tmp199797))))))
                                    (if (pair? _%$%tail195943195951%_)
                                        (let ((_%$%hd195948196029%_
                                               (##car _%$%tail195943195951%_))
                                              (_%$%tl195949196031%_
                                               (##cdr _%$%tail195943195951%_)))
                                          (let* ((_%hd196034%_
                                                  _%$%hd195948196029%_)
                                                 (_%rest196036%_
                                                  _%$%tl195949196031%_))
                                            (declare (not safe))
                                            (_%$%K195947196026%_
                                             _%rest196036%_
                                             _%hd196034%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else195945195993%_))))))))
                      (make-class-type-descriptor
                       _%id195822%_
                       _%name195827%_
                       _%struct-super195924%_
                       _%precedence-list196038%_
                       _%slot-vector195926%_
                       _%properties195929%_
                       _%constructor*195934%_
                       _%slot-table195927%_
                       '#f)))))))))))
  (define make-class-type
    (lambda (_%id195707%_
             _%name195708%_
             _%direct-supers195709%_
             _%direct-slots195710%_
             _%properties195711%_
             _%constructor195712%_)
      (let* ((_%id195724%_
              (let ((_%val195721%_ _%id195707%_))
                (if (symbol? _%val195721%_)
                    _%val195721%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@593.24-593.26"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val195721%_))
                      '#!void))))
             (_%name195732%_
              (let ((_%val195729%_ _%name195708%_))
                (if (symbol? _%val195729%_)
                    _%val195729%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@594.24-594.28"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val195729%_))
                      '#!void))))
             (_%direct-supers195740%_
              (let ((_%val195735%_ _%direct-supers195709%_))
                (if (let ()
                      (##fast-call list-of?__1 class-type? _%val195735%_))
                    _%val195735%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@595.24-595.37"
                         'contract:
                         '((lambda (val)
                             (and (true val) (list-of? class-type? val)))
                           val)
                         'value:
                         _%val195735%_))
                      '#!void))))
             (_%direct-slots195748%_
              (let ((_%val195743%_ _%direct-slots195710%_))
                (if (let () (##fast-call list-of?__1 symbol? _%val195743%_))
                    _%val195743%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@596.24-596.36"
                         'contract:
                         '((lambda (val)
                             (and (true val) (list-of? symbol? val)))
                           val)
                         'value:
                         _%val195743%_))
                      '#!void))))
             (_%properties195758%_
              (let ((_%val195751%_ _%properties195711%_))
                (if (let ((__tmp199798
                           (lambda (_%val195756%_)
                             (and (pair? _%val195756%_) '#t))))
                      (##fast-call list-of?__1 __tmp199798 _%val195751%_))
                    _%val195751%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@597.24-597.34"
                         'contract:
                         '((lambda (val)
                             (and (true val)
                                  (list-of?
                                   (lambda (val)
                                     (and (pair? val)
                                          (pair-fields? true true val)))
                                   val)))
                           val)
                         'value:
                         _%val195751%_))
                      '#!void)))))
        (if (or (not _%constructor195712%_) (symbol? _%constructor195712%_))
            (let ((_%constructor195768%_ _%constructor195712%_))
              (__make-class-type
               _%id195724%_
               _%name195732%_
               _%direct-supers195740%_
               _%direct-slots195748%_
               _%properties195758%_
               _%constructor195768%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 '"\"gerbil/runtime/mop.ss\"@598.24-598.35"
                 'contract:
                 '(? (or not symbol?))
                 'value:
                 _%constructor195712%_))
              '#!void)))))
  (define __class-precedence-list
    (lambda (_%klass195686%_)
      (let ((_%klass195695%_ _%klass195686%_))
        (cons _%klass195695%_
              (##unchecked-structure-ref _%klass195695%_ '6 '#f '#f)))))
  (define class-precedence-list
    (lambda (_%klass195662%_)
      (let ((_%klass195674%_
             (let ((_%val195671%_ _%klass195662%_))
               (if (##structure-instance-of? _%val195671%_ 'class)
                   _%val195671%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@631.30-631.35"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val195671%_))
                     '#!void)))))
        (__class-precedence-list _%klass195674%_))))
  (define compute-precedence-list
    (lambda (_%direct-supers195660%_)
      (let ()
        (##fast-call
         c4-linearize__%
         '#f
         class-precedence-list
         class-type-struct?
         eq?
         ##type-name
         '()
         _%direct-supers195660%_))))
  (define __make-class-predicate
    (lambda (_%klass195575%_)
      (let* ((_%klass195584%_ _%klass195575%_)
             (_%tid195596%_ (##type-id _%klass195584%_)))
        (if (let* ((_%type195598%_ _%klass195584%_)
                   (_%type195605%_
                    (let ((_%val195602%_ _%type195598%_)) _%val195602%_)))
              (__class-type-final? _%type195605%_))
            (lambda (_%$%g195613195615%_)
              (##structure-direct-instance-of?
               _%$%g195613195615%_
               _%tid195596%_))
            (if (let* ((_%klass195618%_ _%klass195584%_)
                       (_%klass195625%_
                        (let ((_%val195622%_ _%klass195618%_)) _%val195622%_)))
                  (__class-type-struct? _%klass195625%_))
                (lambda (_%$%g195631195633%_)
                  (##structure-instance-of? _%$%g195631195633%_ _%tid195596%_))
                (lambda (_%$%g195636195638%_)
                  (let* ((_%klass195641%_ _%klass195584%_)
                         (_%obj195644%_ _%$%g195636195638%_)
                         (_%klass195651%_
                          (let ((_%val195648%_ _%klass195641%_))
                            _%val195648%_)))
                    (__class-instance? _%klass195651%_ _%obj195644%_))))))))
  (define make-class-predicate
    (lambda (_%klass195551%_)
      (let ((_%klass195563%_
             (let ((_%val195560%_ _%klass195551%_))
               (if (##structure-instance-of? _%val195560%_ 'class)
                   _%val195560%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@644.29-644.34"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val195560%_))
                     '#!void)))))
        (__make-class-predicate _%klass195563%_))))
  (define __make-class-slot-accessor
    (lambda (_%klass195487%_ _%slot195488%_)
      (let* ((_%klass195497%_ _%klass195487%_)
             (_%slot195502%_ _%slot195488%_)
             (_%field195512%_
              (let ((__tmp199799
                     (##unchecked-structure-ref _%klass195497%_ '8 '#f '#f)))
                (##fast-call
                 symbolic-table-ref
                 __tmp199799
                 _%slot195502%_
                 '#f))))
        (if _%field195512%_
            (if (let* ((_%type195516%_ _%klass195497%_)
                       (_%type195523%_
                        (let ((_%val195520%_ _%type195516%_)) _%val195520%_)))
                  (__class-type-final? _%type195523%_))
                (make-final-slot-accessor
                 _%klass195497%_
                 _%slot195502%_
                 _%field195512%_)
                (if (let* ((_%klass195532%_ _%klass195497%_)
                           (_%klass195539%_
                            (let ((_%val195536%_ _%klass195532%_))
                              _%val195536%_)))
                      (__class-type-struct? _%klass195539%_))
                    (make-struct-slot-accessor
                     _%klass195497%_
                     _%slot195502%_
                     _%field195512%_)
                    (if (let ((_%strukt195546%_
                               (base-struct/1 _%klass195497%_)))
                          (and (##structure-instance-of?
                                _%strukt195546%_
                                'class)
                               (##fx< _%field195512%_
                                      (##vector-length
                                       (##unchecked-structure-ref
                                        _%strukt195546%_
                                        '7
                                        '#f
                                        '#f)))))
                        (make-struct-subclass-slot-accessor
                         _%klass195497%_
                         _%slot195502%_
                         _%field195512%_)
                        (make-class-cached-slot-accessor
                         _%klass195497%_
                         _%slot195502%_
                         _%field195512%_))))
            (let ()
              (error '"unknown slot"
                     'class:
                     _%klass195497%_
                     'slot:
                     _%slot195502%_)
              '#!void)))))
  (define make-class-slot-accessor
    (lambda (_%klass195456%_ _%slot195457%_)
      (let* ((_%klass195469%_
              (let ((_%val195466%_ _%klass195456%_))
                (if (##structure-instance-of? _%val195466%_ 'class)
                    _%val195466%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@675.33-675.38"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val195466%_))
                      '#!void))))
             (_%slot195477%_
              (let ((_%val195474%_ _%slot195457%_))
                (if (symbol? _%val195474%_)
                    _%val195474%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@675.50-675.54"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val195474%_))
                      '#!void)))))
        (__make-class-slot-accessor _%klass195469%_ _%slot195477%_))))
  (define __make-class-slot-mutator
    (lambda (_%klass195392%_ _%slot195393%_)
      (let* ((_%klass195402%_ _%klass195392%_)
             (_%slot195407%_ _%slot195393%_)
             (_%field195417%_
              (let ((__tmp199800
                     (##unchecked-structure-ref _%klass195402%_ '8 '#f '#f)))
                (##fast-call
                 symbolic-table-ref
                 __tmp199800
                 _%slot195407%_
                 '#f))))
        (if _%field195417%_
            (if (let* ((_%type195421%_ _%klass195402%_)
                       (_%type195428%_
                        (let ((_%val195425%_ _%type195421%_)) _%val195425%_)))
                  (__class-type-final? _%type195428%_))
                (make-final-slot-mutator
                 _%klass195402%_
                 _%slot195407%_
                 _%field195417%_)
                (if (let* ((_%klass195437%_ _%klass195402%_)
                           (_%klass195444%_
                            (let ((_%val195441%_ _%klass195437%_))
                              _%val195441%_)))
                      (__class-type-struct? _%klass195444%_))
                    (make-struct-slot-mutator
                     _%klass195402%_
                     _%slot195407%_
                     _%field195417%_)
                    (if (let ((_%strukt195451%_
                               (base-struct/1 _%klass195402%_)))
                          (and (##structure-instance-of?
                                _%strukt195451%_
                                'class)
                               (##fx< _%field195417%_
                                      (##vector-length
                                       (##unchecked-structure-ref
                                        _%strukt195451%_
                                        '7
                                        '#f
                                        '#f)))))
                        (make-struct-subclass-slot-mutator
                         _%klass195402%_
                         _%slot195407%_
                         _%field195417%_)
                        (make-class-cached-slot-mutator
                         _%klass195402%_
                         _%slot195407%_
                         _%field195417%_))))
            (let ()
              (error '"unknown slot"
                     'class:
                     _%klass195402%_
                     'slot:
                     _%slot195407%_)
              '#!void)))))
  (define make-class-slot-mutator
    (lambda (_%klass195361%_ _%slot195362%_)
      (let* ((_%klass195374%_
              (let ((_%val195371%_ _%klass195361%_))
                (if (##structure-instance-of? _%val195371%_ 'class)
                    _%val195371%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@683.32-683.37"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val195371%_))
                      '#!void))))
             (_%slot195382%_
              (let ((_%val195379%_ _%slot195362%_))
                (if (symbol? _%val195379%_)
                    _%val195379%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@683.49-683.53"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val195379%_))
                      '#!void)))))
        (__make-class-slot-mutator _%klass195374%_ _%slot195382%_))))
  (define __make-class-slot-unchecked-accessor
    (lambda (_%klass195297%_ _%slot195298%_)
      (let* ((_%klass195307%_ _%klass195297%_)
             (_%slot195312%_ _%slot195298%_)
             (_%field195322%_
              (let ((__tmp199801
                     (##unchecked-structure-ref _%klass195307%_ '8 '#f '#f)))
                (##fast-call
                 symbolic-table-ref
                 __tmp199801
                 _%slot195312%_
                 '#f))))
        (if _%field195322%_
            (if (let* ((_%type195326%_ _%klass195307%_)
                       (_%type195333%_
                        (let ((_%val195330%_ _%type195326%_)) _%val195330%_)))
                  (__class-type-final? _%type195333%_))
                (make-struct-slot-unchecked-accessor
                 _%klass195307%_
                 _%slot195312%_
                 _%field195322%_)
                (if (let* ((_%klass195342%_ _%klass195307%_)
                           (_%klass195349%_
                            (let ((_%val195346%_ _%klass195342%_))
                              _%val195346%_)))
                      (__class-type-struct? _%klass195349%_))
                    (make-struct-slot-unchecked-accessor
                     _%klass195307%_
                     _%slot195312%_
                     _%field195322%_)
                    (if (let ((_%strukt195356%_
                               (base-struct/1 _%klass195307%_)))
                          (and (##structure-instance-of?
                                _%strukt195356%_
                                'class)
                               (##fx< _%field195322%_
                                      (##vector-length
                                       (##unchecked-structure-ref
                                        _%strukt195356%_
                                        '7
                                        '#f
                                        '#f)))))
                        (make-struct-slot-unchecked-accessor
                         _%klass195307%_
                         _%slot195312%_
                         _%field195322%_)
                        (make-class-cached-slot-unchecked-accessor
                         _%klass195307%_
                         _%slot195312%_
                         _%field195322%_))))
            (let ()
              (error '"unknown slot"
                     'class:
                     _%klass195307%_
                     'slot:
                     _%slot195312%_)
              '#!void)))))
  (define make-class-slot-unchecked-accessor
    (lambda (_%klass195266%_ _%slot195267%_)
      (let* ((_%klass195279%_
              (let ((_%val195276%_ _%klass195266%_))
                (if (##structure-instance-of? _%val195276%_ 'class)
                    _%val195276%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@691.43-691.48"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val195276%_))
                      '#!void))))
             (_%slot195287%_
              (let ((_%val195284%_ _%slot195267%_))
                (if (symbol? _%val195284%_)
                    _%val195284%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@691.60-691.64"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val195284%_))
                      '#!void)))))
        (__make-class-slot-unchecked-accessor
         _%klass195279%_
         _%slot195287%_))))
  (define __make-class-slot-unchecked-mutator
    (lambda (_%klass195202%_ _%slot195203%_)
      (let* ((_%klass195212%_ _%klass195202%_)
             (_%slot195217%_ _%slot195203%_)
             (_%field195227%_
              (let ((__tmp199802
                     (##unchecked-structure-ref _%klass195212%_ '8 '#f '#f)))
                (##fast-call
                 symbolic-table-ref
                 __tmp199802
                 _%slot195217%_
                 '#f))))
        (if _%field195227%_
            (if (let* ((_%type195231%_ _%klass195212%_)
                       (_%type195238%_
                        (let ((_%val195235%_ _%type195231%_)) _%val195235%_)))
                  (__class-type-final? _%type195238%_))
                (make-struct-slot-unchecked-mutator
                 _%klass195212%_
                 _%slot195217%_
                 _%field195227%_)
                (if (let* ((_%klass195247%_ _%klass195212%_)
                           (_%klass195254%_
                            (let ((_%val195251%_ _%klass195247%_))
                              _%val195251%_)))
                      (__class-type-struct? _%klass195254%_))
                    (make-struct-slot-unchecked-mutator
                     _%klass195212%_
                     _%slot195217%_
                     _%field195227%_)
                    (if (let ((_%strukt195261%_
                               (base-struct/1 _%klass195212%_)))
                          (and (##structure-instance-of?
                                _%strukt195261%_
                                'class)
                               (##fx< _%field195227%_
                                      (##vector-length
                                       (##unchecked-structure-ref
                                        _%strukt195261%_
                                        '7
                                        '#f
                                        '#f)))))
                        (make-struct-slot-unchecked-mutator
                         _%klass195212%_
                         _%slot195217%_
                         _%field195227%_)
                        (make-class-cached-slot-unchecked-mutator
                         _%klass195212%_
                         _%slot195217%_
                         _%field195227%_))))
            (let ()
              (error '"unknown slot"
                     'class:
                     _%klass195212%_
                     'slot:
                     _%slot195217%_)
              '#!void)))))
  (define make-class-slot-unchecked-mutator
    (lambda (_%klass195171%_ _%slot195172%_)
      (let* ((_%klass195184%_
              (let ((_%val195181%_ _%klass195171%_))
                (if (##structure-instance-of? _%val195181%_ 'class)
                    _%val195181%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@699.42-699.47"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val195181%_))
                      '#!void))))
             (_%slot195192%_
              (let ((_%val195189%_ _%slot195172%_))
                (if (symbol? _%val195189%_)
                    _%val195189%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@699.59-699.63"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val195189%_))
                      '#!void)))))
        (__make-class-slot-unchecked-mutator _%klass195184%_ _%slot195192%_))))
  (define not-an-instance__%
    (lambda (_%object195155%_ _%class195156%_ _%slot195157%_)
      (apply error
             '"not an instance"
             'object:
             _%object195155%_
             'class:
             _%class195156%_
             (if _%slot195157%_ (cons 'slot: (cons _%slot195157%_ '())) '()))))
  (define not-an-instance__0
    (lambda (_%object195162%_ _%class195163%_)
      (let ((_%slot195165%_ '#f))
        (not-an-instance__% _%object195162%_ _%class195163%_ _%slot195165%_))))
  (define not-an-instance
    (lambda (_g199803_ _g199804_ #!optional (_g199805_ '#!missing-argument))
      (cond ((##eq? _g199805_ '#!missing-argument)
             (not-an-instance__0 _g199803_ _g199804_))
            (else (not-an-instance__% _g199803_ _g199804_ _g199805_)))))
  (define make-final-slot-accessor
    (lambda (_%klass195148%_ _%slot195149%_ _%field195150%_)
      (lambda (_%obj195152%_)
        (##direct-structure-ref
         _%obj195152%_
         _%field195150%_
         _%klass195148%_
         _%slot195149%_))))
  (define make-final-slot-mutator
    (lambda (_%klass195141%_ _%slot195142%_ _%field195143%_)
      (lambda (_%obj195145%_ _%val195146%_)
        (##direct-structure-set!
         _%obj195145%_
         _%val195146%_
         _%field195143%_
         _%klass195141%_
         _%slot195142%_))))
  (define make-struct-slot-accessor
    (lambda (_%klass195135%_ _%slot195136%_ _%field195137%_)
      (lambda (_%obj195139%_)
        (##structure-ref
         _%obj195139%_
         _%field195137%_
         _%klass195135%_
         _%slot195136%_))))
  (define make-struct-slot-mutator
    (lambda (_%klass195128%_ _%slot195129%_ _%field195130%_)
      (lambda (_%obj195132%_ _%val195133%_)
        (##structure-set!
         _%obj195132%_
         _%val195133%_
         _%field195130%_
         _%klass195128%_
         _%slot195129%_))))
  (define make-struct-slot-unchecked-accessor
    (lambda (_%klass195122%_ _%slot195123%_ _%field195124%_)
      (lambda (_%obj195126%_)
        (##unchecked-structure-ref
         _%obj195126%_
         _%field195124%_
         _%klass195122%_
         _%slot195123%_))))
  (define make-struct-slot-unchecked-mutator
    (lambda (_%klass195115%_ _%slot195116%_ _%field195117%_)
      (lambda (_%obj195119%_ _%val195120%_)
        (##unchecked-structure-set!
         _%obj195119%_
         _%val195120%_
         _%field195117%_
         _%klass195115%_
         _%slot195116%_))))
  (define make-struct-subclass-slot-accessor
    (lambda (_%klass195090%_ _%slot195091%_ _%field195092%_)
      (lambda (_%obj195094%_)
        (if (let* ((_%klass195096%_ _%klass195090%_)
                   (_%obj195099%_ _%obj195094%_)
                   (_%klass195106%_
                    (let ((_%val195103%_ _%klass195096%_))
                      (if (##structure-instance-of? _%val195103%_ 'class)
                          _%val195103%_
                          (begin
                            (let ()
                              (declare (not safe))
                              (raise-contract-violation-error
                               '"contract violation"
                               'context:
                               'gerbil/runtime/mop
                               'contract:
                               '(class-type? val)
                               'value:
                               _%val195103%_))
                            '#!void)))))
              (__class-instance? _%klass195106%_ _%obj195099%_))
            (unchecked-field-ref _%obj195094%_ _%field195092%_)
            (not-an-instance__%
             _%obj195094%_
             _%klass195090%_
             _%slot195091%_)))))
  (define make-struct-subclass-slot-mutator
    (lambda (_%klass195064%_ _%slot195065%_ _%field195066%_)
      (lambda (_%obj195068%_ _%val195069%_)
        (if (let* ((_%klass195071%_ _%klass195064%_)
                   (_%obj195074%_ _%obj195068%_)
                   (_%klass195081%_
                    (let ((_%val195078%_ _%klass195071%_))
                      (if (##structure-instance-of? _%val195078%_ 'class)
                          _%val195078%_
                          (begin
                            (let ()
                              (declare (not safe))
                              (raise-contract-violation-error
                               '"contract violation"
                               'context:
                               'gerbil/runtime/mop
                               'contract:
                               '(class-type? val)
                               'value:
                               _%val195078%_))
                            '#!void)))))
              (__class-instance? _%klass195081%_ _%obj195074%_))
            (unchecked-field-set! _%obj195068%_ _%field195066%_ _%val195069%_)
            (not-an-instance__%
             _%obj195068%_
             _%klass195064%_
             _%slot195065%_)))))
  (define make-class-cached-slot-accessor
    (lambda (_%klass195019%_ _%slot195020%_ _%field195021%_)
      (lambda (_%obj195023%_)
        (if (let* ((_%klass195025%_ _%klass195019%_)
                   (_%obj195028%_ _%obj195023%_)
                   (_%klass195035%_
                    (let ((_%val195032%_ _%klass195025%_))
                      (if (##structure-instance-of? _%val195032%_ 'class)
                          _%val195032%_
                          (begin
                            (let ()
                              (declare (not safe))
                              (raise-contract-violation-error
                               '"contract violation"
                               'context:
                               'gerbil/runtime/mop
                               'contract:
                               '(class-type? val)
                               'value:
                               _%val195032%_))
                            '#!void)))))
              (__direct-instance? _%klass195035%_ _%obj195028%_))
            (unchecked-field-ref _%obj195023%_ _%field195021%_)
            (if (let* ((_%klass195045%_ _%klass195019%_)
                       (_%obj195048%_ _%obj195023%_)
                       (_%klass195055%_
                        (let ((_%val195052%_ _%klass195045%_))
                          (if (##structure-instance-of? _%val195052%_ 'class)
                              _%val195052%_
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"contract violation"
                                   'context:
                                   'gerbil/runtime/mop
                                   'contract:
                                   '(class-type? val)
                                   'value:
                                   _%val195052%_))
                                '#!void)))))
                  (__class-instance? _%klass195055%_ _%obj195048%_))
                (unchecked-slot-ref _%obj195023%_ _%slot195020%_)
                (not-an-instance__%
                 _%obj195023%_
                 _%klass195019%_
                 _%slot195020%_))))))
  (define make-class-cached-slot-mutator
    (lambda (_%klass194973%_ _%slot194974%_ _%field194975%_)
      (lambda (_%obj194977%_ _%val194978%_)
        (if (let* ((_%klass194980%_ _%klass194973%_)
                   (_%obj194983%_ _%obj194977%_)
                   (_%klass194990%_
                    (let ((_%val194987%_ _%klass194980%_))
                      (if (##structure-instance-of? _%val194987%_ 'class)
                          _%val194987%_
                          (begin
                            (let ()
                              (declare (not safe))
                              (raise-contract-violation-error
                               '"contract violation"
                               'context:
                               'gerbil/runtime/mop
                               'contract:
                               '(class-type? val)
                               'value:
                               _%val194987%_))
                            '#!void)))))
              (__direct-instance? _%klass194990%_ _%obj194983%_))
            (unchecked-field-set! _%obj194977%_ _%field194975%_ _%val194978%_)
            (if (let* ((_%klass195000%_ _%klass194973%_)
                       (_%obj195003%_ _%obj194977%_)
                       (_%klass195010%_
                        (let ((_%val195007%_ _%klass195000%_))
                          (if (##structure-instance-of? _%val195007%_ 'class)
                              _%val195007%_
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"contract violation"
                                   'context:
                                   'gerbil/runtime/mop
                                   'contract:
                                   '(class-type? val)
                                   'value:
                                   _%val195007%_))
                                '#!void)))))
                  (__class-instance? _%klass195010%_ _%obj195003%_))
                (unchecked-slot-set!
                 _%obj194977%_
                 _%slot194974%_
                 _%val194978%_)
                (not-an-instance__%
                 _%obj194977%_
                 _%klass194973%_
                 _%slot194974%_))))))
  (define make-class-cached-slot-unchecked-accessor
    (lambda (_%klass194948%_ _%slot194949%_ _%field194950%_)
      (lambda (_%obj194952%_)
        (if (let* ((_%klass194954%_ _%klass194948%_)
                   (_%obj194957%_ _%obj194952%_)
                   (_%klass194964%_
                    (let ((_%val194961%_ _%klass194954%_))
                      (if (##structure-instance-of? _%val194961%_ 'class)
                          _%val194961%_
                          (begin
                            (let ()
                              (declare (not safe))
                              (raise-contract-violation-error
                               '"contract violation"
                               'context:
                               'gerbil/runtime/mop
                               'contract:
                               '(class-type? val)
                               'value:
                               _%val194961%_))
                            '#!void)))))
              (__direct-instance? _%klass194964%_ _%obj194957%_))
            (unchecked-field-ref _%obj194952%_ _%field194950%_)
            (unchecked-slot-ref _%obj194952%_ _%slot194949%_)))))
  (define make-class-cached-slot-unchecked-mutator
    (lambda (_%klass194922%_ _%slot194923%_ _%field194924%_)
      (lambda (_%obj194926%_ _%val194927%_)
        (if (let* ((_%klass194929%_ _%klass194922%_)
                   (_%obj194932%_ _%obj194926%_)
                   (_%klass194939%_
                    (let ((_%val194936%_ _%klass194929%_))
                      (if (##structure-instance-of? _%val194936%_ 'class)
                          _%val194936%_
                          (begin
                            (let ()
                              (declare (not safe))
                              (raise-contract-violation-error
                               '"contract violation"
                               'context:
                               'gerbil/runtime/mop
                               'contract:
                               '(class-type? val)
                               'value:
                               _%val194936%_))
                            '#!void)))))
              (__direct-instance? _%klass194939%_ _%obj194932%_))
            (unchecked-field-set! _%obj194926%_ _%field194924%_ _%val194927%_)
            (unchecked-slot-set!
             _%obj194926%_
             _%slot194923%_
             _%val194927%_)))))
  (define __class-slot-offset
    (lambda (_%klass194897%_ _%slot194898%_)
      (let* ((_%klass194907%_ _%klass194897%_)
             (_%slot194912%_ _%slot194898%_)
             (__tmp199806
              (##unchecked-structure-ref _%klass194907%_ '8 '#f '#f)))
        (##fast-call symbolic-table-ref __tmp199806 _%slot194912%_ '#f))))
  (define class-slot-offset
    (lambda (_%klass194866%_ _%slot194867%_)
      (let* ((_%klass194879%_
              (let ((_%val194876%_ _%klass194866%_))
                (if (##structure-instance-of? _%val194876%_ 'class)
                    _%val194876%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@761.26-761.31"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val194876%_))
                      '#!void))))
             (_%slot194887%_
              (let ((_%val194884%_ _%slot194867%_))
                (if (let () (##fast-call symbolic? _%val194884%_))
                    _%val194884%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@761.43-761.47"
                         'contract:
                         '(symbolic? val)
                         'value:
                         _%val194884%_))
                      '#!void)))))
        (__class-slot-offset _%klass194879%_ _%slot194887%_))))
  (define __class-slot-ref
    (lambda (_%klass194784%_ _%obj194785%_ _%slot194786%_)
      (let* ((_%klass194795%_ _%klass194784%_)
             (_%slot194800%_ _%slot194786%_)
             (_%off194864%_
              (let ((_%actual194810%_
                     (if (##structure? _%obj194785%_)
                         (##structure-type _%obj194785%_)
                         '#f)))
                (if (and (##structure-instance-of? _%actual194810%_ 'class)
                         (let* ((_%maybe-sub-class194813%_ _%actual194810%_)
                                (_%maybe-super-class194816%_ _%klass194795%_)
                                (_%maybe-sub-class194823%_
                                 (let ((_%val194820%_
                                        _%maybe-sub-class194813%_))
                                   _%val194820%_))
                                (_%maybe-super-class194834%_
                                 (let ((_%val194831%_
                                        _%maybe-super-class194816%_))
                                   _%val194831%_)))
                           (__subclass?
                            _%maybe-sub-class194823%_
                            _%maybe-super-class194834%_)))
                    (let ((_%$e194861%_
                           (let* ((_%klass194838%_ _%actual194810%_)
                                  (_%slot194841%_ _%slot194800%_)
                                  (_%klass194848%_
                                   (let ((_%val194845%_ _%klass194838%_))
                                     _%val194845%_))
                                  (_%slot194857%_
                                   (let ((_%val194854%_ _%slot194841%_))
                                     (if (let ()
                                           (##fast-call
                                            symbolic?
                                            _%val194854%_))
                                         _%val194854%_
                                         (begin
                                           (let ()
                                             (declare (not safe))
                                             (raise-contract-violation-error
                                              '"contract violation"
                                              'context:
                                              'gerbil/runtime/mop
                                              'contract:
                                              '(symbolic? val)
                                              'value:
                                              _%val194854%_))
                                           '#!void)))))
                             (__class-slot-offset
                              _%klass194848%_
                              _%slot194857%_))))
                      (if _%$e194861%_
                          _%$e194861%_
                          (__slot-error _%obj194785%_ _%slot194800%_)))
                    (not-an-instance__0 _%obj194785%_ _%klass194795%_)))))
        (##unchecked-structure-ref
         _%obj194785%_
         _%off194864%_
         _%klass194795%_
         _%slot194800%_))))
  (define class-slot-ref
    (lambda (_%klass194752%_ _%obj194753%_ _%slot194754%_)
      (let* ((_%klass194766%_
              (let ((_%val194763%_ _%klass194752%_))
                (if (##structure-instance-of? _%val194763%_ 'class)
                    _%val194763%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@770.23-770.28"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val194763%_))
                      '#!void))))
             (_%slot194774%_
              (let ((_%val194771%_ _%slot194754%_))
                (if (let () (##fast-call symbolic? _%val194771%_))
                    _%val194771%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@770.44-770.48"
                         'contract:
                         '(symbolic? val)
                         'value:
                         _%val194771%_))
                      '#!void)))))
        (__class-slot-ref _%klass194766%_ _%obj194753%_ _%slot194774%_))))
  (define __class-slot-set!
    (lambda (_%klass194669%_ _%obj194670%_ _%slot194671%_ _%val194672%_)
      (let* ((_%klass194681%_ _%klass194669%_)
             (_%slot194686%_ _%slot194671%_)
             (_%off194750%_
              (let ((_%actual194696%_
                     (if (##structure? _%obj194670%_)
                         (##structure-type _%obj194670%_)
                         '#f)))
                (if (and (##structure-instance-of? _%actual194696%_ 'class)
                         (let* ((_%maybe-sub-class194699%_ _%actual194696%_)
                                (_%maybe-super-class194702%_ _%klass194681%_)
                                (_%maybe-sub-class194709%_
                                 (let ((_%val194706%_
                                        _%maybe-sub-class194699%_))
                                   _%val194706%_))
                                (_%maybe-super-class194720%_
                                 (let ((_%val194717%_
                                        _%maybe-super-class194702%_))
                                   _%val194717%_)))
                           (__subclass?
                            _%maybe-sub-class194709%_
                            _%maybe-super-class194720%_)))
                    (let ((_%$e194747%_
                           (let* ((_%klass194724%_ _%actual194696%_)
                                  (_%slot194727%_ _%slot194686%_)
                                  (_%klass194734%_
                                   (let ((_%val194731%_ _%klass194724%_))
                                     _%val194731%_))
                                  (_%slot194743%_
                                   (let ((_%val194740%_ _%slot194727%_))
                                     (if (let ()
                                           (##fast-call
                                            symbolic?
                                            _%val194740%_))
                                         _%val194740%_
                                         (begin
                                           (let ()
                                             (declare (not safe))
                                             (raise-contract-violation-error
                                              '"contract violation"
                                              'context:
                                              'gerbil/runtime/mop
                                              'contract:
                                              '(symbolic? val)
                                              'value:
                                              _%val194740%_))
                                           '#!void)))))
                             (__class-slot-offset
                              _%klass194734%_
                              _%slot194743%_))))
                      (if _%$e194747%_
                          _%$e194747%_
                          (__slot-error _%obj194670%_ _%slot194686%_)))
                    (not-an-instance__0 _%obj194670%_ _%klass194681%_)))))
        (##unchecked-structure-set!
         _%obj194670%_
         _%val194672%_
         _%off194750%_
         _%klass194681%_
         _%slot194686%_))))
  (define class-slot-set!
    (lambda (_%klass194636%_ _%obj194637%_ _%slot194638%_ _%val194639%_)
      (let* ((_%klass194651%_
              (let ((_%val194648%_ _%klass194636%_))
                (if (##structure-instance-of? _%val194648%_ 'class)
                    _%val194648%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@774.24-774.29"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val194648%_))
                      '#!void))))
             (_%slot194659%_
              (let ((_%val194656%_ _%slot194638%_))
                (if (let () (##fast-call symbolic? _%val194656%_))
                    _%val194656%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@774.45-774.49"
                         'contract:
                         '(symbolic? val)
                         'value:
                         _%val194656%_))
                      '#!void)))))
        (__class-slot-set!
         _%klass194651%_
         _%obj194637%_
         _%slot194659%_
         _%val194639%_))))
  (define unchecked-field-ref
    (lambda (_%obj194633%_ _%off194634%_)
      (##unchecked-structure-ref _%obj194633%_ _%off194634%_ '#f '#f)))
  (define unchecked-field-set!
    (lambda (_%obj194629%_ _%off194630%_ _%val194631%_)
      (##unchecked-structure-set!
       _%obj194629%_
       _%val194631%_
       _%off194630%_
       '#f
       '#f)))
  (define unchecked-slot-ref
    (lambda (_%obj194626%_ _%slot194627%_)
      (unchecked-field-ref
       _%obj194626%_
       (__class-slot-offset (##structure-type _%obj194626%_) _%slot194627%_))))
  (define unchecked-slot-set!
    (lambda (_%obj194622%_ _%slot194623%_ _%val194624%_)
      (unchecked-field-set!
       _%obj194622%_
       (__class-slot-offset (##structure-type _%obj194622%_) _%slot194623%_)
       _%val194624%_)))
  (define __slot-error
    (lambda (_%obj194619%_ _%slot194620%_)
      (error '"Cannot find slot"
             'object:
             _%obj194619%_
             'slot:
             _%slot194620%_)))
  (define __slot-ref__%
    (lambda (_%obj194547%_ _%slot194548%_ _%E194549%_)
      (let* ((_%slot194558%_ _%slot194548%_)
             (_%E194563%_ _%E194549%_)
             (_%klass194573%_ (class-of _%obj194547%_))
             (_%$e194601%_
              (let* ((_%klass194578%_ _%klass194573%_)
                     (_%slot194581%_ _%slot194558%_)
                     (_%klass194588%_
                      (let ((_%val194585%_ _%klass194578%_)) _%val194585%_))
                     (_%slot194597%_
                      (let ((_%val194594%_ _%slot194581%_))
                        (if (let () (##fast-call symbolic? _%val194594%_))
                            _%val194594%_
                            (begin
                              (let ()
                                (declare (not safe))
                                (raise-contract-violation-error
                                 '"contract violation"
                                 'context:
                                 'gerbil/runtime/mop
                                 'contract:
                                 '(symbolic? val)
                                 'value:
                                 _%val194594%_))
                              '#!void)))))
                (__class-slot-offset _%klass194588%_ _%slot194597%_))))
        (if _%$e194601%_
            (let ((_%off194604%_ _%$e194601%_))
              (unchecked-field-ref _%obj194547%_ _%off194604%_))
            (let ()
              (declare (not safe))
              (_%E194563%_ _%obj194547%_ _%slot194558%_))))))
  (define __slot-ref__0
    (lambda (_%obj194610%_ _%slot194611%_)
      (let ((_%E194613%_ __slot-error))
        (__slot-ref__% _%obj194610%_ _%slot194611%_ _%E194613%_))))
  (define __slot-ref
    (lambda (_g199807_ _g199808_ #!optional (_g199809_ '#!missing-argument))
      (cond ((##eq? _g199809_ '#!missing-argument)
             (__slot-ref__0 _g199807_ _g199808_))
            (else (__slot-ref__% _g199807_ _g199808_ _g199809_)))))
  (define slot-ref__%
    (lambda (_%obj194502%_ _%slot194503%_ _%E194504%_)
      (let* ((_%slot194516%_
              (let ((_%val194513%_ _%slot194503%_))
                (if (symbol? _%val194513%_)
                    _%val194513%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@798.21-798.25"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val194513%_))
                      '#!void))))
             (_%E194524%_
              (let ((_%val194521%_ _%E194504%_))
                (if (procedure? _%val194521%_)
                    _%val194521%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@798.38-798.39"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val194521%_))
                      '#!void)))))
        (__slot-ref__% _%obj194502%_ _%slot194516%_ _%E194524%_))))
  (define slot-ref__0
    (lambda (_%obj194537%_ _%slot194538%_)
      (let ((_%E194540%_ __slot-error))
        (slot-ref__% _%obj194537%_ _%slot194538%_ _%E194540%_))))
  (define slot-ref
    (lambda (_g199810_ _g199811_ #!optional (_g199812_ '#!missing-argument))
      (cond ((##eq? _g199812_ '#!missing-argument)
             (slot-ref__0 _g199810_ _g199811_))
            (else (slot-ref__% _g199810_ _g199811_ _g199812_)))))
  (define __slot-set!__%
    (lambda (_%obj194426%_ _%slot194427%_ _%val194428%_ _%E194429%_)
      (let* ((_%slot194438%_ _%slot194427%_)
             (_%E194443%_ _%E194429%_)
             (_%klass194453%_ (class-of _%obj194426%_))
             (_%$e194481%_
              (let* ((_%klass194458%_ _%klass194453%_)
                     (_%slot194461%_ _%slot194438%_)
                     (_%klass194468%_
                      (let ((_%val194465%_ _%klass194458%_)) _%val194465%_))
                     (_%slot194477%_
                      (let ((_%val194474%_ _%slot194461%_))
                        (if (let () (##fast-call symbolic? _%val194474%_))
                            _%val194474%_
                            (begin
                              (let ()
                                (declare (not safe))
                                (raise-contract-violation-error
                                 '"contract violation"
                                 'context:
                                 'gerbil/runtime/mop
                                 'contract:
                                 '(symbolic? val)
                                 'value:
                                 _%val194474%_))
                              '#!void)))))
                (__class-slot-offset _%klass194468%_ _%slot194477%_))))
        (if _%$e194481%_
            (let ((_%off194484%_ _%$e194481%_))
              (unchecked-field-set! _%obj194426%_ _%off194484%_ _%val194428%_))
            (let ()
              (declare (not safe))
              (_%E194443%_ _%obj194426%_ _%slot194438%_))))))
  (define __slot-set!__0
    (lambda (_%obj194490%_ _%slot194491%_ _%val194492%_)
      (let ((_%E194494%_ __slot-error))
        (__slot-set!__%
         _%obj194490%_
         _%slot194491%_
         _%val194492%_
         _%E194494%_))))
  (define __slot-set!
    (lambda (_g199813_
             _g199814_
             _g199815_
             #!optional
             (_g199816_ '#!missing-argument))
      (cond ((##eq? _g199816_ '#!missing-argument)
             (__slot-set!__0 _g199813_ _g199814_ _g199815_))
            (else (__slot-set!__% _g199813_ _g199814_ _g199815_ _g199816_)))))
  (define slot-set!__%
    (lambda (_%obj194378%_ _%slot194379%_ _%val194380%_ _%E194381%_)
      (let* ((_%slot194393%_
              (let ((_%val194390%_ _%slot194379%_))
                (if (symbol? _%val194390%_)
                    _%val194390%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@800.22-800.26"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val194390%_))
                      '#!void))))
             (_%E194401%_
              (let ((_%val194398%_ _%E194381%_))
                (if (procedure? _%val194398%_)
                    _%val194398%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@800.43-800.44"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val194398%_))
                      '#!void)))))
        (__slot-set!__%
         _%obj194378%_
         _%slot194393%_
         _%val194380%_
         _%E194401%_))))
  (define slot-set!__0
    (lambda (_%obj194414%_ _%slot194415%_ _%val194416%_)
      (let ((_%E194418%_ __slot-error))
        (slot-set!__%
         _%obj194414%_
         _%slot194415%_
         _%val194416%_
         _%E194418%_))))
  (define slot-set!
    (lambda (_g199817_
             _g199818_
             _g199819_
             #!optional
             (_g199820_ '#!missing-argument))
      (cond ((##eq? _g199820_ '#!missing-argument)
             (slot-set!__0 _g199817_ _g199818_ _g199819_))
            (else (slot-set!__% _g199817_ _g199818_ _g199819_ _g199820_)))))
  (define __subclass?
    (lambda (_%maybe-sub-class194322%_ _%maybe-super-class194323%_)
      (let* ((_%maybe-sub-class194332%_ _%maybe-sub-class194322%_)
             (_%maybe-super-class194337%_ _%maybe-super-class194323%_)
             (_%maybe-super-class-id194347%_
              (##type-id _%maybe-super-class194337%_))
             (_%$e194349%_
              (eq? _%maybe-super-class-id194347%_
                   (##type-id _%maybe-sub-class194332%_))))
        (if _%$e194349%_
            _%$e194349%_
            (let* ((_%f194368%_
                    (lambda (_%super-class194366%_)
                      (eq? (##type-id _%super-class194366%_)
                           _%maybe-super-class-id194347%_)))
                   (_%lst194371%_
                    (##unchecked-structure-ref
                     _%maybe-sub-class194332%_
                     '6
                     '#f
                     '#f)))
              (##fast-call __ormap__case0 _%f194368%_ _%lst194371%_))))))
  (define subclass?
    (lambda (_%maybe-sub-class194291%_ _%maybe-super-class194292%_)
      (let* ((_%maybe-sub-class194304%_
              (let ((_%val194301%_ _%maybe-sub-class194291%_))
                (if (##structure-instance-of? _%val194301%_ 'class)
                    _%val194301%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@806.18-806.33"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val194301%_))
                      '#!void))))
             (_%maybe-super-class194312%_
              (let ((_%val194309%_ _%maybe-super-class194292%_))
                (if (##structure-instance-of? _%val194309%_ 'class)
                    _%val194309%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@806.45-806.62"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val194309%_))
                      '#!void)))))
        (__subclass? _%maybe-sub-class194304%_ _%maybe-super-class194312%_))))
  (define object?
    (lambda (_%o194288%_)
      (if (##structure? _%o194288%_)
          (##structure-instance-of? (##structure-type _%o194288%_) 'class)
          '#f)))
  (define __direct-instance?
    (lambda (_%klass194266%_ _%obj194267%_)
      (let ((_%klass194276%_ _%klass194266%_))
        (##structure-direct-instance-of?
         _%obj194267%_
         (##type-id _%klass194276%_)))))
  (define direct-instance?
    (lambda (_%klass194241%_ _%obj194242%_)
      (let ((_%klass194254%_
             (let ((_%val194251%_ _%klass194241%_))
               (if (##structure-instance-of? _%val194251%_ 'class)
                   _%val194251%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@818.25-818.30"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val194251%_))
                     '#!void)))))
        (__direct-instance? _%klass194254%_ _%obj194242%_))))
  (define __struct-instance?
    (lambda (_%klass194219%_ _%obj194220%_)
      (let ((_%klass194229%_ _%klass194219%_))
        (##structure-instance-of? _%obj194220%_ (##type-id _%klass194229%_)))))
  (define struct-instance?
    (lambda (_%klass194194%_ _%obj194195%_)
      (let ((_%klass194207%_
             (let ((_%val194204%_ _%klass194194%_))
               (if (##structure-instance-of? _%val194204%_ 'class)
                   _%val194204%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@829.25-829.30"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val194204%_))
                     '#!void)))))
        (__struct-instance? _%klass194207%_ _%obj194195%_))))
  (define __class-instance?
    (lambda (_%klass194145%_ _%obj194146%_)
      (let* ((_%klass194155%_ _%klass194145%_)
             (_%type194167%_ (class-of _%obj194146%_))
             (_%maybe-sub-class194171%_ _%type194167%_)
             (_%maybe-super-class194174%_ _%klass194155%_)
             (_%maybe-sub-class194181%_
              (let ((_%val194178%_ _%maybe-sub-class194171%_)) _%val194178%_))
             (_%maybe-super-class194190%_
              (let ((_%val194187%_ _%maybe-super-class194174%_))
                _%val194187%_)))
        (__subclass? _%maybe-sub-class194181%_ _%maybe-super-class194190%_))))
  (define class-instance?
    (lambda (_%klass194120%_ _%obj194121%_)
      (let ((_%klass194133%_
             (let ((_%val194130%_ _%klass194120%_))
               (if (##structure-instance-of? _%val194130%_ 'class)
                   _%val194130%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@840.24-840.29"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val194130%_))
                     '#!void)))))
        (__class-instance? _%klass194133%_ _%obj194121%_))))
  (define __make-object
    (lambda (_%klass194116%_ _%k194117%_)
      (__object-fill! (##make-structure _%klass194116%_ _%k194117%_) '#f)))
  (define __object-class
    (lambda (_%obj194095%_)
      (let ((_%obj194104%_ _%obj194095%_)) (##structure-type _%obj194104%_))))
  (define object-class
    (lambda (_%obj194071%_)
      (let ((_%obj194083%_
             (let ((_%val194080%_ _%obj194071%_))
               (if (object? _%val194080%_)
                   _%val194080%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@863.21-863.24"
                        'contract:
                        '(object? val)
                        'value:
                        _%val194080%_))
                     '#!void)))))
        (__object-class _%obj194083%_))))
  (define __object-fill!
    (lambda (_%obj194024%_ _%fill194025%_)
      (let ((_%obj194034%_ _%obj194024%_))
        (let _%loop194046%_ ((_%i194048%_
                              (##fx- (##structure-length _%obj194034%_) '1)))
          (let ((_%i194059%_ _%i194048%_))
            (if (##fx> _%i194059%_ '0)
                (begin
                  (##unchecked-structure-set!
                   _%obj194034%_
                   _%fill194025%_
                   _%i194059%_
                   '#f
                   '#f)
                  (let ((__tmp199821 (##fx- _%i194059%_ '1)))
                    (declare (not safe))
                    (_%loop194046%_ __tmp199821)))
                _%obj194034%_))))))
  (define object-fill!
    (lambda (_%obj193999%_ _%fill194000%_)
      (let ((_%obj194012%_
             (let ((_%val194009%_ _%obj193999%_))
               (if (object? _%val194009%_)
                   _%val194009%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@867.21-867.24"
                        'contract:
                        '(object? val)
                        'value:
                        _%val194009%_))
                     '#!void)))))
        (__object-fill! _%obj194012%_ _%fill194000%_))))
  (define __new-instance
    (lambda (_%klass193957%_)
      (let ((_%klass193966%_ _%klass193957%_))
        (let ((_%type193978%_ _%klass193966%_))
          (if (let* ((_%klass193983%_ _%type193978%_)
                     (_%val193996%_
                      (let ((_%klass193990%_
                             (let ((_%val193987%_ _%klass193983%_))
                               _%val193987%_)))
                        (##fx= (##fxand (##type-flags _%klass193990%_)
                                        type-flag-concrete)
                               '0))))
                _%val193996%_)
              (error '"cannot instantiate abstract class"
                     'class:
                     _%type193978%_)
              '#!void))
        (let ((__obj199762
               (##make-structure
                _%klass193966%_
                (##vector-length
                 (##unchecked-structure-ref _%klass193966%_ '7 '#f '#f)))))
          (__object-fill! __obj199762 '#f)
          __obj199762))))
  (define new-instance
    (lambda (_%klass193933%_)
      (let ((_%klass193945%_
             (let ((_%val193942%_ _%klass193933%_))
               (if (##structure-instance-of? _%val193942%_ 'class)
                   _%val193942%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@885.21-885.26"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val193942%_))
                     '#!void)))))
        (__new-instance _%klass193945%_))))
  (define __make-instance
    (lambda (_%klass193814%_ . _%args193815%_)
      (let* ((_%klass193824%_ _%klass193814%_)
             (_%$e193836%_
              (##unchecked-structure-ref _%klass193824%_ '10 '#f '#f)))
        (if _%$e193836%_
            (let* ((_%kons-id193839%_ _%$e193836%_)
                   (_%obj193841%_ (__new-instance _%klass193824%_)))
              (___constructor-init!
               _%klass193824%_
               _%kons-id193839%_
               _%obj193841%_
               _%args193815%_)
              _%obj193841%_)
            (if (let* ((_%klass193847%_ _%klass193824%_)
                       (_%klass193854%_
                        (let ((_%val193851%_ _%klass193847%_)) _%val193851%_)))
                  (__class-type-metaclass? _%klass193854%_))
                (let ((_%obj193861%_ (__new-instance _%klass193824%_)))
                  (__metaclass-instance-init!
                   _%klass193824%_
                   _%obj193861%_
                   _%args193815%_)
                  _%obj193861%_)
                (if (let* ((_%klass193865%_ _%klass193824%_)
                           (_%klass193872%_
                            (let ((_%val193869%_ _%klass193865%_))
                              _%val193869%_)))
                      (__class-type-struct? _%klass193872%_))
                    (if (##fx= (let* ((_%klass193883%_ _%klass193824%_)
                                      (_%klass193890%_
                                       (let ((_%val193887%_ _%klass193883%_))
                                         _%val193887%_)))
                                 (__class-type-field-count _%klass193890%_))
                               (length _%args193815%_))
                        (let ()
                          (let ((_%type193897%_ _%klass193824%_))
                            (if (let* ((_%klass193902%_ _%type193897%_)
                                       (_%val193915%_
                                        (let ((_%klass193909%_
                                               (let ((_%val193906%_
                                                      _%klass193902%_))
                                                 _%val193906%_)))
                                          (##fx= (##fxand (##type-flags
                                                           _%klass193909%_)
                                                          type-flag-concrete)
                                                 '0))))
                                  _%val193915%_)
                                (error '"cannot instantiate abstract class"
                                       'class:
                                       _%type193897%_)
                                '#!void))
                          (apply ##structure _%klass193824%_ _%args193815%_))
                        (let ()
                          (error '"arguments don't match object size"
                                 'class:
                                 _%klass193824%_
                                 'slots:
                                 (let* ((_%klass193919%_ _%klass193824%_)
                                        (_%klass193926%_
                                         (let ((_%val193923%_ _%klass193919%_))
                                           _%val193923%_)))
                                   (__class-type-slot-list _%klass193926%_))
                                 'args:
                                 _%args193815%_)
                          '#!void))
                    (let ((_%obj193879%_ (__new-instance _%klass193824%_)))
                      (___class-instance-init!
                       _%klass193824%_
                       _%obj193879%_
                       _%args193815%_)
                      _%obj193879%_)))))))
  (define make-instance
    (lambda (_%klass193789%_ . _%args193790%_)
      (let ((_%klass193802%_
             (let ((_%val193799%_ _%klass193789%_))
               (if (##structure-instance-of? _%val193799%_ 'class)
                   _%val193799%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@890.22-890.27"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val193799%_))
                     '#!void)))))
        (##apply __make-instance _%klass193802%_ _%args193790%_))))
  (define make-class-instance make-instance)
  (define __struct-instance-init!
    (lambda (_%obj193767%_ . _%args193768%_)
      (let ((_%obj193777%_ _%obj193767%_))
        (if (##fx< (length _%args193768%_) (##structure-length _%obj193777%_))
            (___struct-instance-init! _%obj193777%_ _%args193768%_)
            (error '"too many arguments for struct"
                   'object:
                   _%obj193777%_
                   'args:
                   _%args193768%_))
        '#!void)))
  (define struct-instance-init!
    (lambda (_%obj193742%_ . _%args193743%_)
      (let ((_%obj193755%_
             (let ((_%val193752%_ _%obj193742%_))
               (if (object? _%val193752%_)
                   _%val193752%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@917.30-917.33"
                        'contract:
                        '(object? val)
                        'value:
                        _%val193752%_))
                     '#!void)))))
        (##apply __struct-instance-init! _%obj193755%_ _%args193743%_))))
  (define ___struct-instance-init!
    (lambda (_%obj193680%_ _%args193681%_)
      (let _%lp193683%_ ((_%k193685%_ '1) (_%rest193686%_ _%args193681%_))
        (let* ((_%k193697%_ _%k193685%_)
               (_%$%rest193708193716%_ _%rest193686%_)
               (_%$%else193710193724%_ (lambda () _%obj193680%_))
               (_%$%K193712193730%_
                (lambda (_%rest193727%_ _%hd193728%_)
                  (unchecked-field-set! _%obj193680%_ _%k193697%_ _%hd193728%_)
                  (let ((__tmp199822 (##fx+ _%k193697%_ '1)))
                    (declare (not safe))
                    (_%lp193683%_ __tmp199822 _%rest193727%_)))))
          (if (pair? _%$%rest193708193716%_)
              (let ((_%$%hd193713193733%_ (##car _%$%rest193708193716%_))
                    (_%$%tl193714193735%_ (##cdr _%$%rest193708193716%_)))
                (let* ((_%hd193738%_ _%$%hd193713193733%_)
                       (_%rest193740%_ _%$%tl193714193735%_))
                  (declare (not safe))
                  (_%$%K193712193730%_ _%rest193740%_ _%hd193738%_)))
              (let () (declare (not safe)) (_%$%else193710193724%_)))))))
  (define __class-instance-init!
    (lambda (_%obj193658%_ . _%args193659%_)
      (let ((_%obj193668%_ _%obj193658%_))
        (___class-instance-init!
         (##structure-type _%obj193668%_)
         _%obj193668%_
         _%args193659%_)
        '#!void)))
  (define class-instance-init!
    (lambda (_%obj193633%_ . _%args193634%_)
      (let ((_%obj193646%_
             (let ((_%val193643%_ _%obj193633%_))
               (if (object? _%val193643%_)
                   _%val193643%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@957.29-957.32"
                        'contract:
                        '(object? val)
                        'value:
                        _%val193643%_))
                     '#!void)))))
        (##apply __class-instance-init! _%obj193646%_ _%args193634%_))))
  (define ___class-instance-init!
    (lambda (_%klass193575%_ _%obj193576%_ _%args193577%_)
      (let _%lp193579%_ ((_%rest193581%_ _%args193577%_))
        (let* ((_%$%rest193582193592%_ _%rest193581%_)
               (_%$%else193584193600%_
                (lambda ()
                  (if (null? _%rest193581%_)
                      _%obj193576%_
                      (error '"unexpected class initializer arguments"
                             'class:
                             _%klass193575%_
                             'rest:
                             _%rest193581%_))))
               (_%$%K193586193614%_
                (lambda (_%rest193603%_ _%val193604%_ _%key193605%_)
                  (if (keyword? _%key193605%_)
                      (let ((_%$e193608%_
                             (__class-slot-offset
                              _%klass193575%_
                              _%key193605%_)))
                        (if _%$e193608%_
                            (let ((_%off193611%_ _%$e193608%_))
                              (unchecked-field-set!
                               _%obj193576%_
                               _%off193611%_
                               _%val193604%_)
                              (let ()
                                (declare (not safe))
                                (_%lp193579%_ _%rest193603%_)))
                            (error '"unknown slot"
                                   'class:
                                   _%klass193575%_
                                   'slot:
                                   _%key193605%_)))
                      (error '"non keyword slot initializer"
                             'slot:
                             _%key193605%_)))))
          (if (pair? _%$%rest193582193592%_)
              (let ((_%$%hd193587193617%_ (##car _%$%rest193582193592%_))
                    (_%$%tl193588193619%_ (##cdr _%$%rest193582193592%_)))
                (let ((_%key193622%_ _%$%hd193587193617%_))
                  (if (pair? _%$%tl193588193619%_)
                      (let ((_%$%hd193589193624%_ (##car _%$%tl193588193619%_))
                            (_%$%tl193590193626%_
                             (##cdr _%$%tl193588193619%_)))
                        (let* ((_%val193629%_ _%$%hd193589193624%_)
                               (_%rest193631%_ _%$%tl193590193626%_))
                          (declare (not safe))
                          (_%$%K193586193614%_
                           _%rest193631%_
                           _%val193629%_
                           _%key193622%_)))
                      (let () (declare (not safe)) (_%$%else193584193600%_)))))
              (let () (declare (not safe)) (_%$%else193584193600%_)))))))
  (define __metaclass-instance-init!
    (lambda (_%klass193571%_ _%obj193572%_ _%args193573%_)
      (let ((_g199763_ call-method)
            (_g199764_ _%klass193571%_)
            (_g199765_ 'instance-init!)
            (_g199766_ _%obj193572%_)
            (_g199767_ _%args193573%_))
        (if (list? _g199767_)
            (##apply _g199763_ _g199764_ _g199765_ _g199766_ _g199767_)
            (apply _g199763_ _g199764_ _g199765_ _g199766_ _g199767_)))))
  (define __constructor-init!
    (lambda (_%klass193541%_ _%kons-id193542%_ _%obj193543%_ . _%args193544%_)
      (let* ((_%klass193553%_ _%klass193541%_)
             (_%kons-id193558%_ _%kons-id193542%_)
             (_%obj193561%_ _%obj193543%_))
        (___constructor-init!
         _%klass193553%_
         _%kons-id193558%_
         _%obj193561%_
         _%args193544%_)
        '#!void)))
  (define constructor-init!
    (lambda (_%klass193502%_ _%kons-id193503%_ _%obj193504%_ . _%args193505%_)
      (let* ((_%klass193517%_
              (let ((_%val193514%_ _%klass193502%_))
                (if (##structure-instance-of? _%val193514%_ 'class)
                    _%val193514%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@981.26-981.31"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val193514%_))
                      '#!void))))
             (_%kons-id193525%_
              (let ((_%val193522%_ _%kons-id193503%_))
                (if (symbol? _%val193522%_)
                    _%val193522%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@981.43-981.50"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val193522%_))
                      '#!void))))
             (_%obj193531%_
              (let ((_%val193528%_ _%obj193504%_))
                (if (object? _%val193528%_)
                    _%val193528%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@981.63-981.66"
                         'contract:
                         '(object? val)
                         'value:
                         _%val193528%_))
                      '#!void)))))
        (##apply __constructor-init!
                 _%klass193517%_
                 _%kons-id193525%_
                 _%obj193531%_
                 _%args193505%_))))
  (define ___constructor-init!
    (lambda (_%klass193491%_ _%kons-id193492%_ _%obj193493%_ _%args193494%_)
      (let ((_%$e193496%_
             (if (eq? _%kons-id193492%_
                      (##unchecked-structure-ref _%klass193491%_ '10 '#f '#f))
                 (__class-initializer _%klass193491%_ _%obj193493%_)
                 (__find-method
                  _%klass193491%_
                  _%obj193493%_
                  _%kons-id193492%_))))
        (if _%$e193496%_
            (let ((_%kons193499%_ _%$e193496%_))
              (let ((_g199768_ _%kons193499%_)
                    (_g199769_ _%obj193493%_)
                    (_g199770_ _%args193494%_))
                (if (list? _g199770_)
                    (##apply _g199768_ _g199769_ _g199770_)
                    (apply _g199768_ _g199769_ _g199770_)))
              _%obj193493%_)
            (error '"missing constructor"
                   'class:
                   _%klass193491%_
                   'method:
                   _%kons-id193492%_)))))
  (define __struct-copy
    (lambda (_%struct193470%_)
      (let ((_%struct193479%_ _%struct193470%_))
        (##structure-copy _%struct193479%_))))
  (define struct-copy
    (lambda (_%struct193446%_)
      (let ((_%struct193458%_
             (let ((_%val193455%_ _%struct193446%_))
               (if (object? _%val193455%_)
                   _%val193455%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@997.20-997.26"
                        'contract:
                        '(object? val)
                        'value:
                        _%val193455%_))
                     '#!void)))))
        (__struct-copy _%struct193458%_))))
  (define __struct->list
    (lambda (_%obj193417%_)
      (let* ((_%obj193426%_ _%obj193417%_)
             (_%len193438%_ (##structure-length _%obj193426%_)))
        (let _%recur193442%_ ((_%i193444%_ '0))
          (if (##fx< _%i193444%_ _%len193438%_)
              (cons (##unchecked-structure-ref
                     _%obj193426%_
                     _%i193444%_
                     '#f
                     '#f)
                    (let ((__tmp199823 (##fx+ _%i193444%_ '1)))
                      (declare (not safe))
                      (_%recur193442%_ __tmp199823)))
              '())))))
  (define struct->list
    (lambda (_%obj193393%_)
      (let ((_%obj193405%_
             (let ((_%val193402%_ _%obj193393%_))
               (if (object? _%val193402%_)
                   _%val193402%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@1001.21-1001.24"
                        'contract:
                        '(object? val)
                        'value:
                        _%val193402%_))
                     '#!void)))))
        (__struct->list _%obj193405%_))))
  (define __class->list
    (lambda (_%obj193323%_)
      (let* ((_%obj193332%_ _%obj193323%_)
             (_%klass193344%_ (##structure-type _%obj193332%_))
             (_%slot-vector193346%_
              (##unchecked-structure-ref _%klass193344%_ '7 '#f '#f)))
        (let _%loop193348%_ ((_%index193350%_
                              (##fx- (##vector-length _%slot-vector193346%_)
                                     '1))
                             (_%plist193351%_ '()))
          (let ((_%index193364%_ _%index193350%_))
            (if (##fx< _%index193364%_ '1)
                (cons _%klass193344%_ _%plist193351%_)
                (let ((_%slot193376%_
                       (##vector-ref _%slot-vector193346%_ _%index193364%_)))
                  (let ((__tmp199825 (##fx- _%index193364%_ '1))
                        (__tmp199824
                         (cons (let* ((_%sym193378%_ _%slot193376%_)
                                      (_%sym193385%_
                                       (let ((_%val193382%_ _%sym193378%_))
                                         (if (symbol? _%val193382%_)
                                             _%val193382%_
                                             (begin
                                               (let ()
                                                 (declare (not safe))
                                                 (raise-contract-violation-error
                                                  '"contract violation"
                                                  'context:
                                                  'gerbil/runtime/mop
                                                  'contract:
                                                  '(symbol? val)
                                                  'value:
                                                  _%val193382%_))
                                               '#!void)))))
                                 (##fast-call __symbol->keyword _%sym193385%_))
                               (cons (unchecked-field-ref
                                      _%obj193332%_
                                      _%index193364%_)
                                     _%plist193351%_))))
                    (declare (not safe))
                    (_%loop193348%_ __tmp199825 __tmp199824)))))))))
  (define class->list
    (lambda (_%obj193299%_)
      (let ((_%obj193311%_
             (let ((_%val193308%_ _%obj193299%_))
               (if (object? _%val193308%_)
                   _%val193308%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@1010.20-1010.23"
                        'contract:
                        '(object? val)
                        'value:
                        _%val193308%_))
                     '#!void)))))
        (__class->list _%obj193311%_))))
  (define __call-method
    (lambda (_%obj193252%_ _%id193253%_ . _%args193254%_)
      (let* ((_%id193263%_ _%id193253%_)
             (_%$e193293%_
              (let* ((_%obj193275%_ _%obj193252%_)
                     (_%id193278%_ _%id193263%_)
                     (_%id193285%_
                      (let ((_%val193282%_ _%id193278%_)) _%val193282%_)))
                (__method-ref _%obj193275%_ _%id193285%_))))
        (if _%$e193293%_
            (let ((_%method193296%_ _%$e193293%_))
              (##apply _%method193296%_ _%obj193252%_ _%args193254%_))
            (error '"cannot find method"
                   'object:
                   _%obj193252%_
                   'method:
                   _%id193263%_)))))
  (define call-method
    (lambda (_%obj193226%_ _%id193227%_ . _%args193228%_)
      (let ((_%id193240%_
             (let ((_%val193237%_ _%id193227%_))
               (if (symbol? _%val193237%_)
                   _%val193237%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@1025.24-1025.26"
                        'contract:
                        '(symbol? val)
                        'value:
                        _%val193237%_))
                     '#!void)))))
        (##apply __call-method _%obj193226%_ _%id193240%_ _%args193228%_))))
  (define __method-ref
    (lambda (_%obj193176%_ _%id193177%_)
      (let* ((_%id193186%_ _%id193177%_)
             (_%klass193198%_ (class-of _%obj193176%_))
             (_%obj193201%_ _%obj193176%_)
             (_%id193204%_ _%id193186%_)
             (_%klass193211%_
              (let ((_%val193208%_ _%klass193198%_)) _%val193208%_))
             (_%id193222%_ (let ((_%val193219%_ _%id193204%_)) _%val193219%_)))
        (__find-method _%klass193211%_ _%obj193201%_ _%id193222%_))))
  (define method-ref
    (lambda (_%obj193151%_ _%id193152%_)
      (let ((_%id193164%_
             (let ((_%val193161%_ _%id193152%_))
               (if (symbol? _%val193161%_)
                   _%val193161%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@1051.23-1051.25"
                        'contract:
                        '(symbol? val)
                        'value:
                        _%val193161%_))
                     '#!void)))))
        (__method-ref _%obj193151%_ _%id193164%_))))
  (define checked-method-ref
    (lambda (_%obj193127%_ _%id193128%_)
      (let ((_%$e193148%_
             (let* ((_%obj193130%_ _%obj193127%_)
                    (_%id193133%_ _%id193128%_)
                    (_%id193140%_
                     (let ((_%val193137%_ _%id193133%_))
                       (if (symbol? _%val193137%_)
                           _%val193137%_
                           (begin
                             (let ()
                               (declare (not safe))
                               (raise-contract-violation-error
                                '"contract violation"
                                'context:
                                'gerbil/runtime/mop
                                'contract:
                                '(symbol? val)
                                'value:
                                _%val193137%_))
                             '#!void)))))
               (__method-ref _%obj193130%_ _%id193140%_))))
        (if _%$e193148%_
            _%$e193148%_
            (begin
              (error '"missing method"
                     'object:
                     _%obj193127%_
                     'method:
                     _%id193128%_)
              '#!void)))))
  (define __bound-method-ref
    (lambda (_%obj193079%_ _%id193080%_)
      (let* ((_%id193089%_ _%id193080%_)
             (_%$e193119%_
              (let* ((_%obj193101%_ _%obj193079%_)
                     (_%id193104%_ _%id193089%_)
                     (_%id193111%_
                      (let ((_%val193108%_ _%id193104%_)) _%val193108%_)))
                (__method-ref _%obj193101%_ _%id193111%_))))
        (if _%$e193119%_
            (let ((_%method193122%_ _%$e193119%_))
              (lambda _%args193124%_
                (##apply _%method193122%_ _%obj193079%_ _%args193124%_)))
            '#f))))
  (define bound-method-ref
    (lambda (_%obj193054%_ _%id193055%_)
      (let ((_%id193067%_
             (let ((_%val193064%_ _%id193055%_))
               (if (symbol? _%val193064%_)
                   _%val193064%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@1058.29-1058.31"
                        'contract:
                        '(symbol? val)
                        'value:
                        _%val193064%_))
                     '#!void)))))
        (__bound-method-ref _%obj193054%_ _%id193067%_))))
  (define __checked-bound-method-ref
    (lambda (_%obj193028%_ _%id193029%_)
      (let* ((_%id193038%_ _%id193029%_)
             (_%method193050%_
              (checked-method-ref _%obj193028%_ _%id193038%_)))
        (lambda _%args193052%_
          (##apply _%method193050%_ _%obj193028%_ _%args193052%_)))))
  (define checked-bound-method-ref
    (lambda (_%obj193003%_ _%id193004%_)
      (let ((_%id193016%_
             (let ((_%val193013%_ _%id193004%_))
               (if (symbol? _%val193013%_)
                   _%val193013%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@1066.37-1066.39"
                        'contract:
                        '(symbol? val)
                        'value:
                        _%val193013%_))
                     '#!void)))))
        (__checked-bound-method-ref _%obj193003%_ _%id193016%_))))
  (define __find-method
    (lambda (_%klass192886%_ _%obj192887%_ _%id192888%_)
      (let* ((_%klass192897%_ _%klass192886%_) (_%id192902%_ _%id192888%_))
        (if (let* ((_%klass192912%_ _%klass192897%_)
                   (_%klass192919%_
                    (let ((_%val192916%_ _%klass192912%_)) _%val192916%_)))
              (__class-type-sealed? _%klass192919%_))
            (let ((_%tab192941%_
                   (let* ((_%klass192927%_ _%klass192897%_)
                          (_%klass192934%_
                           (let ((_%val192931%_ _%klass192927%_))
                             _%val192931%_)))
                     (__specialize-class _%klass192934%_))))
              (##fast-call symbolic-table-ref _%tab192941%_ _%id192902%_ '#f))
            (let ((_%$e192970%_
                   (let* ((_%klass192943%_ _%klass192897%_)
                          (_%obj192946%_ _%obj192887%_)
                          (_%id192949%_ _%id192902%_)
                          (_%klass192956%_
                           (let ((_%val192953%_ _%klass192943%_))
                             _%val192953%_))
                          (_%id192966%_
                           (let ((_%val192963%_ _%id192949%_)) _%val192963%_)))
                     (__direct-method-ref
                      _%klass192956%_
                      _%obj192946%_
                      _%id192966%_))))
              (if _%$e192970%_
                  _%$e192970%_
                  (let* ((_%klass192974%_ _%klass192897%_)
                         (_%obj192977%_ _%obj192887%_)
                         (_%id192980%_ _%id192902%_)
                         (_%klass192987%_
                          (let ((_%val192984%_ _%klass192974%_))
                            _%val192984%_))
                         (_%id192999%_
                          (let ((_%val192996%_ _%id192980%_)) _%val192996%_)))
                    (__mixin-method-ref
                     _%klass192987%_
                     _%obj192977%_
                     _%id192999%_))))))))
  (define find-method
    (lambda (_%klass192854%_ _%obj192855%_ _%id192856%_)
      (let* ((_%klass192868%_
              (let ((_%val192865%_ _%klass192854%_))
                (if (##structure-instance-of? _%val192865%_ 'class)
                    _%val192865%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@1071.20-1071.25"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val192865%_))
                      '#!void))))
             (_%id192876%_
              (let ((_%val192873%_ _%id192856%_))
                (if (symbol? _%val192873%_)
                    _%val192873%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@1073.20-1073.22"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val192873%_))
                      '#!void)))))
        (__find-method _%klass192868%_ _%obj192855%_ _%id192876%_))))
  (define __class-initializer
    (lambda (_%klass192847%_ _%obj192848%_)
      (let ((_%$e192851%_
             (##unchecked-structure-ref _%klass192847%_ '14 '#f '#f)))
        (if _%$e192851%_
            _%$e192851%_
            (__resolve-class-initializer _%klass192847%_ _%obj192848%_)))))
  (define __resolve-class-initializer
    (lambda (_%klass192690%_ _%obj192691%_)
      (let ((_%id192693%_
             (##unchecked-structure-ref _%klass192690%_ '10 '#f '#f)))
        (if (or (let* ((_%klass192695%_ _%klass192690%_)
                       (_%klass192702%_
                        (let ((_%val192699%_ _%klass192695%_))
                          (if (##structure-instance-of? _%val192699%_ 'class)
                              _%val192699%_
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"contract violation"
                                   'context:
                                   'gerbil/runtime/mop
                                   'contract:
                                   '(class-type? val)
                                   'value:
                                   _%val192699%_))
                                '#!void)))))
                  (__class-type-sealed? _%klass192702%_))
                (let* ((_%klass192713%_ _%klass192690%_)
                       (_%klass192720%_
                        (let ((_%val192717%_ _%klass192713%_))
                          (if (##structure-instance-of? _%val192717%_ 'class)
                              _%val192717%_
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"contract violation"
                                   'context:
                                   'gerbil/runtime/mop
                                   'contract:
                                   '(class-type? val)
                                   'value:
                                   _%val192717%_))
                                '#!void)))))
                  (__class-type-metaclass? _%klass192720%_))
                (let* ((_%f192742%_ class-type-metaclass?)
                       (_%lst192745%_
                        (##unchecked-structure-ref
                         _%klass192690%_
                         '6
                         '#f
                         '#f)))
                  (##fast-call __ormap__case0 _%f192742%_ _%lst192745%_)))
            (__find-method _%klass192690%_ _%obj192691%_ _%id192693%_)
            (begin
              (let ()
                (declare (not interrupts-enabled))
                (let _%again192753%_ ((_%spin192756%_ '0))
                  (if (##fx= (##vector-cas!
                              __class-type-properties-lock
                              '0
                              '1
                              '0)
                             '0)
                      (##vector-set!
                       __class-type-properties-lock
                       '1
                       (current-thread))
                      (if (##fx< _%spin192756%_ '10)
                          (let ()
                            (##thread-yield!)
                            (let ((__tmp199826 (##fx+ _%spin192756%_ '1)))
                              (declare (not safe))
                              (_%again192753%_ __tmp199826)))
                          (let ((_%owner192762%_
                                 (##vector-ref
                                  __class-type-properties-lock
                                  '1)))
                            (if (eq? _%owner192762%_ (macro-current-thread))
                                (##thread-deadlock-action!)
                                (if (macro-thread-end-condvar _%owner192762%_)
                                    (let ()
                                      (##thread-yield!)
                                      (let ()
                                        (declare (not safe))
                                        (_%again192753%_ '0)))
                                    (##thread-deadlock-action!))))))))
              (let ((_%$r192842%_
                     (let ((_%method192826%_
                            (let ((_%$e192795%_
                                   (let* ((_%klass192768%_ _%klass192690%_)
                                          (_%obj192771%_ _%obj192691%_)
                                          (_%id192774%_ _%id192693%_)
                                          (_%klass192781%_
                                           (let ((_%val192778%_
                                                  _%klass192768%_))
                                             (if (##structure-instance-of?
                                                  _%val192778%_
                                                  'class)
                                                 _%val192778%_
                                                 (begin
                                                   (let ()
                                                     (declare (not safe))
                                                     (raise-contract-violation-error
                                                      '"contract violation"
                                                      'context:
                                                      'gerbil/runtime/mop
                                                      'contract:
                                                      '(class-type? val)
                                                      'value:
                                                      _%val192778%_))
                                                   '#!void))))
                                          (_%id192791%_
                                           (let ((_%val192788%_ _%id192774%_))
                                             (if (symbol? _%val192788%_)
                                                 _%val192788%_
                                                 (begin
                                                   (let ()
                                                     (declare (not safe))
                                                     (raise-contract-violation-error
                                                      '"contract violation"
                                                      'context:
                                                      'gerbil/runtime/mop
                                                      'contract:
                                                      '(symbol? val)
                                                      'value:
                                                      _%val192788%_))
                                                   '#!void)))))
                                     (__direct-method-ref
                                      _%klass192781%_
                                      _%obj192771%_
                                      _%id192791%_))))
                              (if _%$e192795%_
                                  _%$e192795%_
                                  (let* ((_%klass192798%_ _%klass192690%_)
                                         (_%obj192801%_ _%obj192691%_)
                                         (_%id192804%_ _%id192693%_)
                                         (_%klass192811%_
                                          (let ((_%val192808%_
                                                 _%klass192798%_))
                                            (if (##structure-instance-of?
                                                 _%val192808%_
                                                 'class)
                                                _%val192808%_
                                                (begin
                                                  (let ()
                                                    (declare (not safe))
                                                    (raise-contract-violation-error
                                                     '"contract violation"
                                                     'context:
                                                     'gerbil/runtime/mop
                                                     'contract:
                                                     '(class-type? val)
                                                     'value:
                                                     _%val192808%_))
                                                  '#!void))))
                                         (_%id192822%_
                                          (let ((_%val192819%_ _%id192804%_))
                                            (if (symbol? _%val192819%_)
                                                _%val192819%_
                                                (begin
                                                  (let ()
                                                    (declare (not safe))
                                                    (raise-contract-violation-error
                                                     '"contract violation"
                                                     'context:
                                                     'gerbil/runtime/mop
                                                     'contract:
                                                     '(symbol? val)
                                                     'value:
                                                     _%val192819%_))
                                                  '#!void)))))
                                    (__mixin-method-ref
                                     _%klass192811%_
                                     _%obj192801%_
                                     _%id192822%_))))))
                       (if (let* ((_%klass192828%_ _%klass192690%_)
                                  (_%klass192835%_
                                   (let ((_%val192832%_ _%klass192828%_))
                                     (if (##structure-instance-of?
                                          _%val192832%_
                                          'class)
                                         _%val192832%_
                                         (begin
                                           (let ()
                                             (declare (not safe))
                                             (raise-contract-violation-error
                                              '"contract violation"
                                              'context:
                                              'gerbil/runtime/mop
                                              'contract:
                                              '(class-type? val)
                                              'value:
                                              _%val192832%_))
                                           '#!void)))))
                             (__class-type-sealed? _%klass192835%_))
                           '#!void
                           (##unchecked-structure-set!
                            _%klass192690%_
                            _%method192826%_
                            '14
                            '#f
                            '#f))
                       _%method192826%_)))
                (let ()
                  (declare (not interrupts-enabled))
                  (begin
                    (##vector-set! __class-type-properties-lock '1 '#f)
                    (##vector-cas! __class-type-properties-lock '0 '0 '1)))
                _%$r192842%_))))))
  (define __mixin-find-method
    (lambda (_%mixins192613%_ _%obj192614%_ _%id192615%_)
      (let* ((_%id192624%_ _%id192615%_)
             (_%f192681%_
              (lambda (_%$%g192647192649%_)
                (let* ((_%klass192652%_ _%$%g192647192649%_)
                       (_%obj192655%_ _%obj192614%_)
                       (_%id192658%_ _%id192624%_)
                       (_%klass192665%_
                        (let ((_%val192662%_ _%klass192652%_))
                          (if (##structure-instance-of? _%val192662%_ 'class)
                              _%val192662%_
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"contract violation"
                                   'context:
                                   'gerbil/runtime/mop
                                   'contract:
                                   '(class-type? val)
                                   'value:
                                   _%val192662%_))
                                '#!void))))
                       (_%id192677%_
                        (let ((_%val192674%_ _%id192658%_)) _%val192674%_)))
                  (__direct-method-ref
                   _%klass192665%_
                   _%obj192655%_
                   _%id192677%_))))
             (_%lst192684%_ _%mixins192613%_))
        (##fast-call __ormap__case0 _%f192681%_ _%lst192684%_))))
  (define mixin-find-method
    (lambda (_%mixins192587%_ _%obj192588%_ _%id192589%_)
      (let ((_%id192601%_
             (let ((_%val192598%_ _%id192589%_))
               (if (symbol? _%val192598%_)
                   _%val192598%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@1100.37-1100.39"
                        'contract:
                        '(symbol? val)
                        'value:
                        _%val192598%_))
                     '#!void)))))
        (__mixin-find-method _%mixins192587%_ _%obj192588%_ _%id192601%_))))
  (define __direct-method-ref
    (lambda (_%klass192484%_ _%obj192485%_ _%id192486%_)
      (let* ((_%klass192495%_ _%klass192484%_) (_%id192500%_ _%id192486%_))
        (letrec ((_%metaclass-resolve-method192510%_
                  (lambda ()
                    (let* ((_%obj192565%_ _%klass192495%_)
                           (_%id192568%_ 'direct-method-ref)
                           (_%args192571%_ (list _%obj192485%_ _%id192500%_))
                           (_%id192578%_
                            (let ((_%val192575%_ _%id192568%_))
                              _%val192575%_)))
                      (##apply __call-method
                               _%obj192565%_
                               _%id192578%_
                               _%args192571%_))))
                 (_%metaclass-resolve-method!192511%_
                  (lambda ()
                    (let ((_%method192562%_
                           (let ()
                             (declare (not safe))
                             (_%metaclass-resolve-method192510%_))))
                      (let ((__tmp199828
                             (##unchecked-structure-ref
                              _%klass192495%_
                              '11
                              '#f
                              '#f))
                            (__tmp199827
                             (if _%method192562%_ 'resolved 'unknown)))
                        (##fast-call
                         symbolic-table-set!
                         __tmp199828
                         _%id192500%_
                         __tmp199827))
                      _%method192562%_))))
          (let ((_%$e192513%_
                 (##unchecked-structure-ref _%klass192495%_ '11 '#f '#f)))
            (if _%$e192513%_
                (let* ((_%ht192516%_ _%$e192513%_)
                       (_%method192518%_
                        (let ()
                          (##fast-call
                           symbolic-table-ref
                           _%ht192516%_
                           _%id192500%_
                           '#f))))
                  (if (procedure? _%method192518%_)
                      _%method192518%_
                      (if (let* ((_%klass192521%_ _%klass192495%_)
                                 (_%klass192528%_
                                  (let ((_%val192525%_ _%klass192521%_))
                                    _%val192525%_)))
                            (__class-type-metaclass? _%klass192528%_))
                          (let ((_%$e192540%_ _%method192518%_))
                            (if (eq? 'resolved _%$e192540%_)
                                (let ()
                                  (declare (not safe))
                                  (_%metaclass-resolve-method192510%_))
                                (if (eq? 'unknown _%$e192540%_)
                                    '#f
                                    (let ()
                                      (declare (not safe))
                                      (_%metaclass-resolve-method!192511%_)))))
                          '#f)))
                (if (let* ((_%klass192544%_ _%klass192495%_)
                           (_%klass192551%_
                            (let ((_%val192548%_ _%klass192544%_))
                              _%val192548%_)))
                      (__class-type-metaclass? _%klass192551%_))
                    (let ((_%tab192558%_
                           (let ()
                             (##fast-call make-symbolic-table__% '#f '0))))
                      (##unchecked-structure-set!
                       _%klass192495%_
                       _%tab192558%_
                       '11
                       '#f
                       '#f)
                      (let ()
                        (declare (not safe))
                        (_%metaclass-resolve-method!192511%_)))
                    '#f)))))))
  (define direct-method-ref
    (lambda (_%klass192452%_ _%obj192453%_ _%id192454%_)
      (let* ((_%klass192466%_
              (let ((_%val192463%_ _%klass192452%_))
                (if (##structure-instance-of? _%val192463%_ 'class)
                    _%val192463%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@1103.26-1103.31"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val192463%_))
                      '#!void))))
             (_%id192474%_
              (let ((_%val192471%_ _%id192454%_))
                (if (symbol? _%val192471%_)
                    _%val192471%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@1103.47-1103.49"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val192471%_))
                      '#!void)))))
        (__direct-method-ref _%klass192466%_ _%obj192453%_ _%id192474%_))))
  (define __mixin-method-ref
    (lambda (_%klass192404%_ _%obj192405%_ _%id192406%_)
      (let* ((_%klass192415%_ _%klass192404%_)
             (_%id192420%_ _%id192406%_)
             (_%mixins192430%_
              (##unchecked-structure-ref _%klass192415%_ '6 '#f '#f))
             (_%obj192433%_ _%obj192405%_)
             (_%id192436%_ _%id192420%_)
             (_%id192443%_ (let ((_%val192440%_ _%id192436%_)) _%val192440%_)))
        (__mixin-find-method _%mixins192430%_ _%obj192433%_ _%id192443%_))))
  (define mixin-method-ref
    (lambda (_%klass192372%_ _%obj192373%_ _%id192374%_)
      (let* ((_%klass192386%_
              (let ((_%val192383%_ _%klass192372%_))
                (if (##structure-instance-of? _%val192383%_ 'class)
                    _%val192383%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@1134.25-1134.30"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val192383%_))
                      '#!void))))
             (_%id192394%_
              (let ((_%val192391%_ _%id192374%_))
                (if (symbol? _%val192391%_)
                    _%val192391%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@1134.46-1134.48"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val192391%_))
                      '#!void)))))
        (__mixin-method-ref _%klass192386%_ _%obj192373%_ _%id192394%_))))
  (define __bind-method!__%
    (lambda (_%klass192242%_ _%id192243%_ _%proc192244%_ _%rebind?192245%_)
      (let* ((_%id192254%_ _%id192243%_) (_%proc192259%_ _%proc192244%_))
        (letrec ((_%flush-caches!192269%_
                  (lambda (_%type192315%_)
                    (if (##unchecked-structure-ref _%type192315%_ '12 '#f '#f)
                        (begin
                          (##unchecked-structure-set!
                           _%type192315%_
                           '#f
                           '12
                           '#f
                           '#f)
                          (if (let* ((_%klass192317%_ _%type192315%_)
                                     (_%klass192324%_
                                      (let ((_%val192321%_ _%klass192317%_))
                                        (if (##structure-instance-of?
                                             _%val192321%_
                                             'class)
                                            _%val192321%_
                                            (begin
                                              (let ()
                                                (declare (not safe))
                                                (raise-contract-violation-error
                                                 '"contract violation"
                                                 'context:
                                                 'gerbil/runtime/mop
                                                 'contract:
                                                 '(class-type? val)
                                                 'value:
                                                 _%val192321%_))
                                              '#!void)))))
                                (__class-type-sealed? _%klass192324%_))
                              (##unchecked-structure-set!
                               _%type192315%_
                               (##fxand (##fxnot class-type-flag-sealed)
                                        (##type-flags _%type192315%_))
                               '3
                               class::t
                               bind-method!)
                              '#!void))
                        '#!void)
                    (if (eq? _%id192254%_
                             (##unchecked-structure-ref
                              _%type192315%_
                              '10
                              '#f
                              '#f))
                        (begin
                          (let ()
                            (declare (not interrupts-enabled))
                            (let _%again192333%_ ((_%spin192336%_ '0))
                              (if (##fx= (##vector-cas!
                                          __class-type-properties-lock
                                          '0
                                          '1
                                          '0)
                                         '0)
                                  (##vector-set!
                                   __class-type-properties-lock
                                   '1
                                   (current-thread))
                                  (if (##fx< _%spin192336%_ '10)
                                      (let ()
                                        (##thread-yield!)
                                        (let ((__tmp199829
                                               (##fx+ _%spin192336%_ '1)))
                                          (declare (not safe))
                                          (_%again192333%_ __tmp199829)))
                                      (let ((_%owner192342%_
                                             (##vector-ref
                                              __class-type-properties-lock
                                              '1)))
                                        (if (eq? _%owner192342%_
                                                 (macro-current-thread))
                                            (##thread-deadlock-action!)
                                            (if (macro-thread-end-condvar
                                                 _%owner192342%_)
                                                (let ()
                                                  (##thread-yield!)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%again192333%_ '0)))
                                                (##thread-deadlock-action!))))))))
                          (let ((_%$r192348%_
                                 (##unchecked-structure-set!
                                  _%type192315%_
                                  (if (eq? _%type192315%_ _%klass192242%_)
                                      _%proc192259%_
                                      '#f)
                                  '14
                                  '#f
                                  '#f)))
                            (let ()
                              (declare (not interrupts-enabled))
                              (begin
                                (##vector-set!
                                 __class-type-properties-lock
                                 '1
                                 '#f)
                                (##vector-cas!
                                 __class-type-properties-lock
                                 '0
                                 '0
                                 '1)))
                            _%$r192348%_))
                        '#!void)
                    (if (and _%rebind?192245%_
                             (##unchecked-structure-ref
                              _%type192315%_
                              '13
                              '#f
                              '#f))
                        (##unchecked-structure-set!
                         _%type192315%_
                         '#f
                         '13
                         '#f
                         '#f)
                        '#!void)
                    (let ((_%$%props192352192354%_
                           (##unchecked-structure-ref
                            _%type192315%_
                            '9
                            '#f
                            '#f)))
                      (if _%$%props192352192354%_
                          (let ((_%props192356%_ _%$%props192352192354%_))
                            (for-each
                             _%flush-caches!192269%_
                             (let ()
                               (##fast-call
                                agetq__case1
                                'subclasses:
                                _%props192356%_
                                '()))))
                          '#f))))
                 (_%bind!192270%_
                  (lambda (_%ht192313%_)
                    (if (if _%rebind?192245%_
                            '#f
                            (let ()
                              (##fast-call
                               symbolic-table-ref
                               _%ht192313%_
                               _%id192254%_
                               '#f)))
                        (error '"method already bound"
                               'class:
                               _%klass192242%_
                               'method:
                               _%id192254%_)
                        (begin
                          (let ()
                            (##fast-call
                             symbolic-table-set!
                             _%ht192313%_
                             _%id192254%_
                             _%proc192259%_))
                          (let ()
                            (declare (not safe))
                            (_%flush-caches!192269%_ _%klass192242%_))
                          '#!void)))))
          (if (##structure-instance-of? _%klass192242%_ 'class)
              (let ((_%ht192273%_
                     (##unchecked-structure-ref _%klass192242%_ '11 '#f '#f)))
                (if _%ht192273%_
                    (let ()
                      (declare (not safe))
                      (_%bind!192270%_ _%ht192273%_))
                    (let ((_%ht192275%_
                           (let ()
                             (##fast-call make-symbolic-table__% '#f '0))))
                      (##unchecked-structure-set!
                       _%klass192242%_
                       _%ht192275%_
                       '11
                       '#f
                       '#f)
                      (let ()
                        (declare (not safe))
                        (_%bind!192270%_ _%ht192275%_)))))
              (if (##type? _%klass192242%_)
                  (let* ((_%klass192278%_ (__shadow-class__0 _%klass192242%_))
                         (_%id192281%_ _%id192254%_)
                         (_%proc192284%_ _%proc192259%_)
                         (_%rebind?192287%_ _%rebind?192245%_)
                         (_%id192294%_
                          (let ((_%val192291%_ _%id192281%_)) _%val192291%_))
                         (_%proc192308%_
                          (let ((_%val192305%_ _%proc192284%_))
                            _%val192305%_)))
                    (__bind-method!__%
                     _%klass192278%_
                     _%id192294%_
                     _%proc192308%_
                     _%rebind?192287%_))
                  (error '"bad class; expected class or builtin type"
                         _%klass192242%_)))))))
  (define __bind-method!__0
    (lambda (_%klass192361%_ _%id192362%_ _%proc192363%_)
      (let ((_%rebind?192365%_ '#f))
        (__bind-method!__%
         _%klass192361%_
         _%id192362%_
         _%proc192363%_
         _%rebind?192365%_))))
  (define __bind-method!
    (lambda (_g199830_
             _g199831_
             _g199832_
             #!optional
             (_g199833_ '#!missing-argument))
      (cond ((##eq? _g199833_ '#!missing-argument)
             (__bind-method!__0 _g199830_ _g199831_ _g199832_))
            (else
             (__bind-method!__% _g199830_ _g199831_ _g199832_ _g199833_)))))
  (define bind-method!__%
    (lambda (_%klass192194%_ _%id192195%_ _%proc192196%_ _%rebind?192197%_)
      (let* ((_%id192209%_
              (let ((_%val192206%_ _%id192195%_))
                (if (symbol? _%val192206%_)
                    _%val192206%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@1137.27-1137.29"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val192206%_))
                      '#!void))))
             (_%proc192217%_
              (let ((_%val192214%_ _%proc192196%_))
                (if (procedure? _%val192214%_)
                    _%val192214%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@1137.42-1137.46"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val192214%_))
                      '#!void)))))
        (__bind-method!__%
         _%klass192194%_
         _%id192209%_
         _%proc192217%_
         _%rebind?192197%_))))
  (define bind-method!__0
    (lambda (_%klass192230%_ _%id192231%_ _%proc192232%_)
      (let ((_%rebind?192234%_ '#f))
        (bind-method!__%
         _%klass192230%_
         _%id192231%_
         _%proc192232%_
         _%rebind?192234%_))))
  (define bind-method!
    (lambda (_g199834_
             _g199835_
             _g199836_
             #!optional
             (_g199837_ '#!missing-argument))
      (cond ((##eq? _g199837_ '#!missing-argument)
             (bind-method!__0 _g199834_ _g199835_ _g199836_))
            (else (bind-method!__% _g199834_ _g199835_ _g199836_ _g199837_)))))
  (define make-method-specializer-table__%
    (lambda (_%size-hint192175%_ _%seed192176%_)
      (let ()
        (##fast-call
         make-raw-table__1
         _%size-hint192175%_
         procedure-hash
         eq?
         _%seed192176%_))))
  (define make-method-specializer-table__0
    (lambda ()
      (let* ((_%size-hint192182%_ '#f) (_%seed192184%_ '0))
        (make-method-specializer-table__%
         _%size-hint192182%_
         _%seed192184%_))))
  (define make-method-specializer-table__1
    (lambda (_%size-hint192186%_)
      (let ((_%seed192188%_ '0))
        (make-method-specializer-table__%
         _%size-hint192186%_
         _%seed192188%_))))
  (define make-method-specializer-table
    (lambda (#!optional
             (_g199838_ '#!missing-argument)
             (_g199839_ '#!missing-argument))
      (cond ((##eq? _g199838_ '#!missing-argument)
             (make-method-specializer-table__0))
            ((##eq? _g199839_ '#!missing-argument)
             (make-method-specializer-table__1 _g199838_))
            (else (make-method-specializer-table__% _g199838_ _g199839_)))))
  (define make-method-specializer-table/lock__%
    (lambda (_%size-hint192155%_ _%seed192157%_)
      (let ()
        (##fast-call
         make-raw-table/lock__%
         _%size-hint192155%_
         procedure-hash
         eq?
         _%seed192157%_))))
  (define make-method-specializer-table/lock__0
    (lambda ()
      (let* ((_%size-hint192163%_ '#f) (_%seed192165%_ '0))
        (make-method-specializer-table/lock__%
         _%size-hint192163%_
         _%seed192165%_))))
  (define make-method-specializer-table/lock__1
    (lambda (_%size-hint192167%_)
      (let ((_%seed192169%_ '0))
        (make-method-specializer-table/lock__%
         _%size-hint192167%_
         _%seed192169%_))))
  (define make-method-specializer-table/lock
    (lambda (#!optional
             (_g199840_ '#!missing-argument)
             (_g199841_ '#!missing-argument))
      (cond ((##eq? _g199840_ '#!missing-argument)
             (make-method-specializer-table/lock__0))
            ((##eq? _g199841_ '#!missing-argument)
             (make-method-specializer-table/lock__1 _g199840_))
            (else
             (make-method-specializer-table/lock__% _g199840_ _g199841_)))))
  (define method-specializer-table-ref
    (lambda (_%tab192108%_ _%key192109%_ _%default192110%_)
      (let ((_%table192112%_
             (let () (##fast-call &raw-table-table _%tab192108%_)))
            (_%seed192113%_
             (let () (##fast-call &raw-table-seed _%tab192108%_))))
        (let* ((_%h192115%_
                (fxxor (let () (##fast-call procedure-hash _%key192109%_))
                       _%seed192113%_))
               (_%size192118%_ (vector-length _%table192112%_))
               (_%entries192121%_ (##fxquotient _%size192118%_ '2))
               (_%start192124%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h192115%_ _%entries192121%_)
                 '1)))
          (let _%loop192128%_ ((_%probe192131%_ _%start192124%_)
                               (_%i192133%_ '1)
                               (_%deleted192135%_ '#f))
            (let ((_%k192138%_ (vector-ref _%table192112%_ _%probe192131%_)))
              (if (eq? _%k192138%_ (macro-unused-obj))
                  _%default192110%_
                  (if (eq? _%k192138%_ (macro-deleted-obj))
                      (let ((__tmp199844
                             (let ((_%next-probe192143%_
                                    (fx+ _%start192124%_
                                         _%i192133%_
                                         (let ((_g198210_ _%i192133%_)
                                               (_g198211_ _%i192133%_))
                                           (let ((_g198212_
                                                  (##fx*? _g198210_
                                                          _g198211_)))
                                             (if _g198212_
                                                 _g198212_
                                                 (fx* _g198210_
                                                      _g198211_)))))))
                               (fxmodulo _%next-probe192143%_ _%size192118%_)))
                            (__tmp199843
                             (let ((_g198213_ _%i192133%_) (_g198214_ '1))
                               (let ((_g198215_ (##fx+? _g198213_ _g198214_)))
                                 (if _g198215_
                                     _g198215_
                                     (fx+ _g198213_ _g198214_)))))
                            (__tmp199842
                             (let ((_%$e192146%_ _%deleted192135%_))
                               (if _%$e192146%_
                                   _%$e192146%_
                                   _%probe192131%_))))
                        (declare (not safe))
                        (_%loop192128%_ __tmp199844 __tmp199843 __tmp199842))
                      (if (eq? _%key192109%_ _%k192138%_)
                          (vector-ref
                           _%table192112%_
                           (let ((_g198216_ _%probe192131%_) (_g198217_ '1))
                             (let ((_g198218_ (##fx+? _g198216_ _g198217_)))
                               (if _g198218_
                                   _g198218_
                                   (fx+ _g198216_ _g198217_)))))
                          (let ((__tmp199846
                                 (let ((_%next-probe192151%_
                                        (fx+ _%start192124%_
                                             _%i192133%_
                                             (let ((_g198219_ _%i192133%_)
                                                   (_g198220_ _%i192133%_))
                                               (let ((_g198221_
                                                      (##fx*? _g198219_
                                                              _g198220_)))
                                                 (if _g198221_
                                                     _g198221_
                                                     (fx* _g198219_
                                                          _g198220_)))))))
                                   (fxmodulo
                                    _%next-probe192151%_
                                    _%size192118%_)))
                                (__tmp199845
                                 (let ((_g198222_ _%i192133%_) (_g198223_ '1))
                                   (let ((_g198224_
                                          (##fx+? _g198222_ _g198223_)))
                                     (if _g198224_
                                         _g198224_
                                         (fx+ _g198222_ _g198223_))))))
                            (declare (not safe))
                            (_%loop192128%_
                             __tmp199846
                             __tmp199845
                             _%deleted192135%_)))))))))))
  (define method-specializer-table-ref/lock
    (lambda (_%tab192079%_ _%key192080%_ _%default192081%_)
      (let ((_%lock192083%_
             (let () (##fast-call &raw-table-lock _%tab192079%_))))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again192088%_ ((_%spin192091%_ '0))
            (if (##fx= (##vector-cas! _%lock192083%_ '0 '1 '0) '0)
                (##vector-set! _%lock192083%_ '1 (current-thread))
                (if (##fx< _%spin192091%_ '10)
                    (let ()
                      (##thread-yield!)
                      (let ((__tmp199847 (##fx+ _%spin192091%_ '1)))
                        (declare (not safe))
                        (_%again192088%_ __tmp199847)))
                    (let ((_%owner192097%_ (##vector-ref _%lock192083%_ '1)))
                      (if (eq? _%owner192097%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner192097%_)
                              (let ()
                                (##thread-yield!)
                                (let ()
                                  (declare (not safe))
                                  (_%again192088%_ '0)))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r192103%_
               (method-specializer-table-ref
                _%tab192079%_
                _%key192080%_
                _%default192081%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock192083%_ '1 '#f)
              (##vector-cas! _%lock192083%_ '0 '0 '1)))
          _%$r192103%_))))
  (define __method-specializer-table-set!
    (lambda (_%tab192031%_ _%key192032%_ _%value192033%_)
      (let ((_%table192035%_
             (let () (##fast-call &raw-table-table _%tab192031%_)))
            (_%seed192036%_
             (let () (##fast-call &raw-table-seed _%tab192031%_))))
        (let* ((_%h192038%_
                (fxxor (let () (##fast-call procedure-hash _%key192032%_))
                       _%seed192036%_))
               (_%size192041%_ (vector-length _%table192035%_))
               (_%entries192044%_ (##fxquotient _%size192041%_ '2))
               (_%start192047%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h192038%_ _%entries192044%_)
                 '1)))
          (let _%loop192051%_ ((_%probe192054%_ _%start192047%_)
                               (_%i192056%_ '1)
                               (_%deleted192058%_ '#f))
            (let ((_%k192061%_ (vector-ref _%table192035%_ _%probe192054%_)))
              (if (eq? _%k192061%_ (macro-unused-obj))
                  (if _%deleted192058%_
                      (begin
                        (vector-set!
                         _%table192035%_
                         _%deleted192058%_
                         _%key192032%_)
                        (vector-set!
                         _%table192035%_
                         (fx+ _%deleted192058%_ '1)
                         _%value192033%_)
                        (let ((__tmp199848
                               (let ((_g198227_
                                      (let ()
                                        (##fast-call
                                         &raw-table-count
                                         _%tab192031%_)))
                                     (_g198228_ '1))
                                 (let ((_g198229_
                                        (##fx+? _g198227_ _g198228_)))
                                   (if _g198229_
                                       _g198229_
                                       (fx+ _g198227_ _g198228_))))))
                          (##fast-call
                           &raw-table-count-set!
                           _%tab192031%_
                           __tmp199848)))
                      (begin
                        (vector-set!
                         _%table192035%_
                         _%probe192054%_
                         _%key192032%_)
                        (vector-set!
                         _%table192035%_
                         (let ((_g198230_ _%probe192054%_) (_g198231_ '1))
                           (let ((_g198232_ (##fx+? _g198230_ _g198231_)))
                             (if _g198232_
                                 _g198232_
                                 (fx+ _g198230_ _g198231_))))
                         _%value192033%_)
                        (let ()
                          (let ((__tmp199849
                                 (let ((_g198234_
                                        (let ()
                                          (##fast-call
                                           &raw-table-free
                                           _%tab192031%_)))
                                       (_g198235_ '1))
                                   (let ((_g198236_
                                          (##fx-? _g198234_ _g198235_)))
                                     (if _g198236_
                                         _g198236_
                                         (fx- _g198234_ _g198235_))))))
                            (##fast-call
                             &raw-table-free-set!
                             _%tab192031%_
                             __tmp199849))
                          (let ((__tmp199850
                                 (let ((_g198238_
                                        (let ()
                                          (##fast-call
                                           &raw-table-count
                                           _%tab192031%_)))
                                       (_g198239_ '1))
                                   (let ((_g198240_
                                          (##fx+? _g198238_ _g198239_)))
                                     (if _g198240_
                                         _g198240_
                                         (fx+ _g198238_ _g198239_))))))
                            (##fast-call
                             &raw-table-count-set!
                             _%tab192031%_
                             __tmp199850)))))
                  (if (eq? _%k192061%_ (macro-deleted-obj))
                      (let ((__tmp199853
                             (let ((_%next-probe192068%_
                                    (fx+ _%start192047%_
                                         _%i192056%_
                                         (let ((_g198241_ _%i192056%_)
                                               (_g198242_ _%i192056%_))
                                           (let ((_g198243_
                                                  (##fx*? _g198241_
                                                          _g198242_)))
                                             (if _g198243_
                                                 _g198243_
                                                 (fx* _g198241_
                                                      _g198242_)))))))
                               (fxmodulo _%next-probe192068%_ _%size192041%_)))
                            (__tmp199852
                             (let ((_g198244_ _%i192056%_) (_g198245_ '1))
                               (let ((_g198246_ (##fx+? _g198244_ _g198245_)))
                                 (if _g198246_
                                     _g198246_
                                     (fx+ _g198244_ _g198245_)))))
                            (__tmp199851
                             (let ((_%$e192071%_ _%deleted192058%_))
                               (if _%$e192071%_
                                   _%$e192071%_
                                   _%probe192054%_))))
                        (declare (not safe))
                        (_%loop192051%_ __tmp199853 __tmp199852 __tmp199851))
                      (if (eq? _%key192032%_ _%k192061%_)
                          (let ()
                            (vector-set!
                             _%table192035%_
                             _%probe192054%_
                             _%key192032%_)
                            (vector-set!
                             _%table192035%_
                             (let ((_g198247_ _%probe192054%_) (_g198248_ '1))
                               (let ((_g198249_ (##fx+? _g198247_ _g198248_)))
                                 (if _g198249_
                                     _g198249_
                                     (fx+ _g198247_ _g198248_))))
                             _%value192033%_))
                          (let ((__tmp199855
                                 (let ((_%next-probe192076%_
                                        (fx+ _%start192047%_
                                             _%i192056%_
                                             (let ((_g198250_ _%i192056%_)
                                                   (_g198251_ _%i192056%_))
                                               (let ((_g198252_
                                                      (##fx*? _g198250_
                                                              _g198251_)))
                                                 (if _g198252_
                                                     _g198252_
                                                     (fx* _g198250_
                                                          _g198251_)))))))
                                   (fxmodulo
                                    _%next-probe192076%_
                                    _%size192041%_)))
                                (__tmp199854
                                 (let ((_g198253_ _%i192056%_) (_g198254_ '1))
                                   (let ((_g198255_
                                          (##fx+? _g198253_ _g198254_)))
                                     (if _g198255_
                                         _g198255_
                                         (fx+ _g198253_ _g198254_))))))
                            (declare (not safe))
                            (_%loop192051%_
                             __tmp199855
                             __tmp199854
                             _%deleted192058%_)))))))))))
  (define method-specializer-table-set!
    (lambda (_%tab192027%_ _%key192028%_ _%value192029%_)
      (if (##fx< (let () (##fast-call &raw-table-free _%tab192027%_))
                 (##fxquotient
                  (vector-length
                   (let () (##fast-call &raw-table-table _%tab192027%_)))
                  '4))
          (let () (##fast-call __raw-table-rehash! _%tab192027%_))
          '#!void)
      (__method-specializer-table-set!
       _%tab192027%_
       _%key192028%_
       _%value192029%_)))
  (define method-specializer-table-set!/lock
    (lambda (_%tab191997%_ _%key191998%_ _%value191999%_)
      (let ((_%lock192002%_
             (let () (##fast-call &raw-table-lock _%tab191997%_))))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again192007%_ ((_%spin192010%_ '0))
            (if (##fx= (##vector-cas! _%lock192002%_ '0 '1 '0) '0)
                (##vector-set! _%lock192002%_ '1 (current-thread))
                (if (##fx< _%spin192010%_ '10)
                    (let ()
                      (##thread-yield!)
                      (let ((__tmp199856 (##fx+ _%spin192010%_ '1)))
                        (declare (not safe))
                        (_%again192007%_ __tmp199856)))
                    (let ((_%owner192016%_ (##vector-ref _%lock192002%_ '1)))
                      (if (eq? _%owner192016%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner192016%_)
                              (let ()
                                (##thread-yield!)
                                (let ()
                                  (declare (not safe))
                                  (_%again192007%_ '0)))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r192022%_
               (method-specializer-table-set!
                _%tab191997%_
                _%key191998%_
                _%value191999%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock192002%_ '1 '#f)
              (##vector-cas! _%lock192002%_ '0 '0 '1)))
          _%$r192022%_))))
  (define __method-specializer-table-update!
    (lambda (_%tab191938%_
             _%key191939%_
             _%method-specializer-table-update!191940%_
             _%default191941%_)
      (let ((_%table191943%_
             (let () (##fast-call &raw-table-table _%tab191938%_)))
            (_%seed191944%_
             (let () (##fast-call &raw-table-seed _%tab191938%_))))
        (let* ((_%h191946%_
                (fxxor (let () (##fast-call procedure-hash _%key191939%_))
                       _%seed191944%_))
               (_%size191949%_ (vector-length _%table191943%_))
               (_%entries191952%_ (##fxquotient _%size191949%_ '2))
               (_%start191955%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h191946%_ _%entries191952%_)
                 '1)))
          (let _%loop191959%_ ((_%probe191962%_ _%start191955%_)
                               (_%i191964%_ '1)
                               (_%deleted191966%_ '#f))
            (let ((_%k191969%_ (vector-ref _%table191943%_ _%probe191962%_)))
              (if (eq? _%k191969%_ (macro-unused-obj))
                  (let ((_%value191976%_
                         (_%method-specializer-table-update!191940%_
                          _%default191941%_))
                        (_%slot191978%_
                         (let ((_%$e191973%_ _%deleted191966%_))
                           (if _%$e191973%_ _%$e191973%_ _%probe191962%_))))
                    (vector-set! _%table191943%_ _%slot191978%_ _%key191939%_)
                    (vector-set!
                     _%table191943%_
                     (fx+ _%slot191978%_ '1)
                     _%value191976%_)
                    (if _%deleted191966%_
                        (let ((__tmp199857
                               (let ((_g198259_
                                      (let ()
                                        (##fast-call
                                         &raw-table-count
                                         _%tab191938%_)))
                                     (_g198260_ '1))
                                 (let ((_g198261_
                                        (##fx+? _g198259_ _g198260_)))
                                   (if _g198261_
                                       _g198261_
                                       (fx+ _g198259_ _g198260_))))))
                          (##fast-call
                           &raw-table-count-set!
                           _%tab191938%_
                           __tmp199857))
                        (let ()
                          (let ((__tmp199858
                                 (let ((_g198263_
                                        (let ()
                                          (##fast-call
                                           &raw-table-free
                                           _%tab191938%_)))
                                       (_g198264_ '1))
                                   (let ((_g198265_
                                          (##fx-? _g198263_ _g198264_)))
                                     (if _g198265_
                                         _g198265_
                                         (fx- _g198263_ _g198264_))))))
                            (##fast-call
                             &raw-table-free-set!
                             _%tab191938%_
                             __tmp199858))
                          (let ((__tmp199859
                                 (let ((_g198267_
                                        (let ()
                                          (##fast-call
                                           &raw-table-count
                                           _%tab191938%_)))
                                       (_g198268_ '1))
                                   (let ((_g198269_
                                          (##fx+? _g198267_ _g198268_)))
                                     (if _g198269_
                                         _g198269_
                                         (fx+ _g198267_ _g198268_))))))
                            (##fast-call
                             &raw-table-count-set!
                             _%tab191938%_
                             __tmp199859)))))
                  (if (eq? _%k191969%_ (macro-deleted-obj))
                      (let ((__tmp199862
                             (let ((_%next-probe191984%_
                                    (fx+ _%start191955%_
                                         _%i191964%_
                                         (let ((_g198270_ _%i191964%_)
                                               (_g198271_ _%i191964%_))
                                           (let ((_g198272_
                                                  (##fx*? _g198270_
                                                          _g198271_)))
                                             (if _g198272_
                                                 _g198272_
                                                 (fx* _g198270_
                                                      _g198271_)))))))
                               (fxmodulo _%next-probe191984%_ _%size191949%_)))
                            (__tmp199861
                             (let ((_g198273_ _%i191964%_) (_g198274_ '1))
                               (let ((_g198275_ (##fx+? _g198273_ _g198274_)))
                                 (if _g198275_
                                     _g198275_
                                     (fx+ _g198273_ _g198274_)))))
                            (__tmp199860
                             (let ((_%$e191987%_ _%deleted191966%_))
                               (if _%$e191987%_
                                   _%$e191987%_
                                   _%probe191962%_))))
                        (declare (not safe))
                        (_%loop191959%_ __tmp199862 __tmp199861 __tmp199860))
                      (if (eq? _%key191939%_ _%k191969%_)
                          (let ((_%value191991%_
                                 (_%method-specializer-table-update!191940%_
                                  (vector-ref
                                   _%table191943%_
                                   (let ((_g198276_ _%probe191962%_)
                                         (_g198277_ '1))
                                     (let ((_g198278_
                                            (##fx+? _g198276_ _g198277_)))
                                       (if _g198278_
                                           _g198278_
                                           (fx+ _g198276_ _g198277_))))))))
                            (vector-set!
                             _%table191943%_
                             _%probe191962%_
                             _%key191939%_)
                            (vector-set!
                             _%table191943%_
                             (let ((_g198279_ _%probe191962%_) (_g198280_ '1))
                               (let ((_g198281_ (##fx+? _g198279_ _g198280_)))
                                 (if _g198281_
                                     _g198281_
                                     (fx+ _g198279_ _g198280_))))
                             _%value191991%_))
                          (let ((__tmp199864
                                 (let ((_%next-probe191994%_
                                        (fx+ _%start191955%_
                                             _%i191964%_
                                             (let ((_g198282_ _%i191964%_)
                                                   (_g198283_ _%i191964%_))
                                               (let ((_g198284_
                                                      (##fx*? _g198282_
                                                              _g198283_)))
                                                 (if _g198284_
                                                     _g198284_
                                                     (fx* _g198282_
                                                          _g198283_)))))))
                                   (fxmodulo
                                    _%next-probe191994%_
                                    _%size191949%_)))
                                (__tmp199863
                                 (let ((_g198285_ _%i191964%_) (_g198286_ '1))
                                   (let ((_g198287_
                                          (##fx+? _g198285_ _g198286_)))
                                     (if _g198287_
                                         _g198287_
                                         (fx+ _g198285_ _g198286_))))))
                            (declare (not safe))
                            (_%loop191959%_
                             __tmp199864
                             __tmp199863
                             _%deleted191966%_)))))))))))
  (define method-specializer-table-update!
    (lambda (_%tab191933%_
             _%key191934%_
             _%method-specializer-table-update!191935%_
             _%default191936%_)
      (if (##fx< (let () (##fast-call &raw-table-free _%tab191933%_))
                 (##fxquotient
                  (vector-length
                   (let () (##fast-call &raw-table-table _%tab191933%_)))
                  '4))
          (let () (##fast-call __raw-table-rehash! _%tab191933%_))
          '#!void)
      (__method-specializer-table-update!
       _%tab191933%_
       _%key191934%_
       _%method-specializer-table-update!191935%_
       _%default191936%_)))
  (define method-specializer-table-update!/lock
    (lambda (_%tab191902%_
             _%key191903%_
             _%method-specializer-table-update!191904%_
             _%default191905%_)
      (let ((_%lock191908%_
             (let () (##fast-call &raw-table-lock _%tab191902%_))))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again191913%_ ((_%spin191916%_ '0))
            (if (##fx= (##vector-cas! _%lock191908%_ '0 '1 '0) '0)
                (##vector-set! _%lock191908%_ '1 (current-thread))
                (if (##fx< _%spin191916%_ '10)
                    (let ()
                      (##thread-yield!)
                      (let ((__tmp199865 (##fx+ _%spin191916%_ '1)))
                        (declare (not safe))
                        (_%again191913%_ __tmp199865)))
                    (let ((_%owner191922%_ (##vector-ref _%lock191908%_ '1)))
                      (if (eq? _%owner191922%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner191922%_)
                              (let ()
                                (##thread-yield!)
                                (let ()
                                  (declare (not safe))
                                  (_%again191913%_ '0)))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r191928%_
               (_%method-specializer-table-update!191904%_
                _%tab191902%_
                _%key191903%_
                _%method-specializer-table-update!191904%_
                _%default191905%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock191908%_ '1 '#f)
              (##vector-cas! _%lock191908%_ '0 '0 '1)))
          _%$r191928%_))))
  (define method-specializer-table-delete!
    (lambda (_%tab191859%_ _%key191860%_)
      (let ((_%table191862%_
             (let () (##fast-call &raw-table-table _%tab191859%_)))
            (_%seed191864%_
             (let () (##fast-call &raw-table-seed _%tab191859%_))))
        (let* ((_%h191867%_
                (fxxor (let () (##fast-call procedure-hash _%key191860%_))
                       _%seed191864%_))
               (_%size191870%_ (vector-length _%table191862%_))
               (_%entries191873%_ (##fxquotient _%size191870%_ '2))
               (_%start191876%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h191867%_ _%entries191873%_)
                 '1)))
          (let _%loop191880%_ ((_%probe191883%_ _%start191876%_)
                               (_%i191885%_ '1))
            (let ((_%k191888%_ (vector-ref _%table191862%_ _%probe191883%_)))
              (if (eq? _%k191888%_ (macro-unused-obj))
                  '#!void
                  (if (eq? _%k191888%_ (macro-deleted-obj))
                      (let ((__tmp199867
                             (let ((_%next-probe191893%_
                                    (fx+ _%start191876%_
                                         _%i191885%_
                                         (let ((_g198290_ _%i191885%_)
                                               (_g198291_ _%i191885%_))
                                           (let ((_g198292_
                                                  (##fx*? _g198290_
                                                          _g198291_)))
                                             (if _g198292_
                                                 _g198292_
                                                 (fx* _g198290_
                                                      _g198291_)))))))
                               (fxmodulo _%next-probe191893%_ _%size191870%_)))
                            (__tmp199866
                             (let ((_g198293_ _%i191885%_) (_g198294_ '1))
                               (let ((_g198295_ (##fx+? _g198293_ _g198294_)))
                                 (if _g198295_
                                     _g198295_
                                     (fx+ _g198293_ _g198294_))))))
                        (declare (not safe))
                        (_%loop191880%_ __tmp199867 __tmp199866))
                      (if (eq? _%key191860%_ _%k191888%_)
                          (let ()
                            (vector-set!
                             _%table191862%_
                             _%probe191883%_
                             (macro-deleted-obj))
                            (vector-set!
                             _%table191862%_
                             (let ((_g198296_ _%probe191883%_) (_g198297_ '1))
                               (let ((_g198298_ (##fx+? _g198296_ _g198297_)))
                                 (if _g198298_
                                     _g198298_
                                     (fx+ _g198296_ _g198297_))))
                             (macro-absent-obj))
                            (let ((__tmp199868
                                   (let ((_g198300_
                                          (let ()
                                            (##fast-call
                                             &raw-table-count
                                             _%tab191859%_)))
                                         (_g198301_ '1))
                                     (let ((_g198302_
                                            (##fx-? _g198300_ _g198301_)))
                                       (if _g198302_
                                           _g198302_
                                           (fx- _g198300_ _g198301_))))))
                              (##fast-call
                               &raw-table-count-set!
                               _%tab191859%_
                               __tmp199868)))
                          (let ((__tmp199870
                                 (let ((_%next-probe191899%_
                                        (fx+ _%start191876%_
                                             _%i191885%_
                                             (let ((_g198303_ _%i191885%_)
                                                   (_g198304_ _%i191885%_))
                                               (let ((_g198305_
                                                      (##fx*? _g198303_
                                                              _g198304_)))
                                                 (if _g198305_
                                                     _g198305_
                                                     (fx* _g198303_
                                                          _g198304_)))))))
                                   (fxmodulo
                                    _%next-probe191899%_
                                    _%size191870%_)))
                                (__tmp199869
                                 (let ((_g198306_ _%i191885%_) (_g198307_ '1))
                                   (let ((_g198308_
                                          (##fx+? _g198306_ _g198307_)))
                                     (if _g198308_
                                         _g198308_
                                         (fx+ _g198306_ _g198307_))))))
                            (declare (not safe))
                            (_%loop191880%_ __tmp199870 __tmp199869)))))))))))
  (define method-specializer-table-delete!/lock
    (lambda (_%tab191829%_ _%key191831%_)
      (let ((_%lock191834%_
             (let () (##fast-call &raw-table-lock _%tab191829%_))))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again191839%_ ((_%spin191842%_ '0))
            (if (##fx= (##vector-cas! _%lock191834%_ '0 '1 '0) '0)
                (##vector-set! _%lock191834%_ '1 (current-thread))
                (if (##fx< _%spin191842%_ '10)
                    (let ()
                      (##thread-yield!)
                      (let ((__tmp199871 (##fx+ _%spin191842%_ '1)))
                        (declare (not safe))
                        (_%again191839%_ __tmp199871)))
                    (let ((_%owner191848%_ (##vector-ref _%lock191834%_ '1)))
                      (if (eq? _%owner191848%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner191848%_)
                              (let ()
                                (##thread-yield!)
                                (let ()
                                  (declare (not safe))
                                  (_%again191839%_ '0)))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r191854%_
               (method-specializer-table-delete! _%tab191829%_ _%key191831%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock191834%_ '1 '#f)
              (##vector-cas! _%lock191834%_ '0 '0 '1)))
          _%$r191854%_))))
  (define __method-specializers (make-method-specializer-table/lock__% '#f '0))
  (define bind-specializer!
    (lambda (_%method-proc191826%_ _%specializer191827%_)
      (method-specializer-table-set!/lock
       __method-specializers
       _%method-proc191826%_
       _%specializer191827%_)))
  (define __lookup-method-specializer
    (lambda (_%proc191824%_)
      (method-specializer-table-ref/lock
       __method-specializers
       _%proc191824%_
       '#f)))
  (define __specialize-class
    (lambda (_%klass191797%_)
      (let* ((_%klass191806%_ _%klass191797%_)
             (_%$e191818%_
              (##unchecked-structure-ref _%klass191806%_ '12 '#f '#f)))
        (if _%$e191818%_
            _%$e191818%_
            (let ((_%method-table191822%_
                   (___specialize-class _%klass191806%_)))
              (##unchecked-structure-set!
               _%klass191806%_
               _%method-table191822%_
               '12
               '#f
               '#f)
              _%method-table191822%_)))))
  (define specialize-class
    (lambda (_%klass191773%_)
      (let ((_%klass191785%_
             (let ((_%val191782%_ _%klass191773%_))
               (if (##structure-instance-of? _%val191782%_ 'class)
                   _%val191782%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@1206.25-1206.30"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val191782%_))
                     '#!void)))))
        (__specialize-class _%klass191785%_))))
  (define __specialize-method
    (lambda (_%klass191757%_
             _%method-table191758%_
             _%method191759%_
             _%proc191760%_)
      (let ((_%$e191762%_
             (let ()
               (##fast-call
                symbolic-table-ref
                _%method-table191758%_
                _%method191759%_
                '#f))))
        (if _%$e191762%_
            _%$e191762%_
            (let ((_%$e191765%_ (__lookup-method-specializer _%proc191760%_)))
              (if _%$e191765%_
                  (let* ((_%specialize191768%_ _%$e191765%_)
                         (_%specialized-proc191770%_
                          (_%specialize191768%_
                           _%klass191757%_
                           _%method-table191758%_)))
                    (##fast-call
                     symbolic-table-set!
                     _%method-table191758%_
                     _%method191759%_
                     _%specialized-proc191770%_))
                  (let ()
                    (##fast-call
                     symbolic-table-set!
                     _%method-table191758%_
                     _%method191759%_
                     _%proc191760%_))))))))
  (define ___specialize-class
    (lambda (_%klass191637%_)
      (if (##structure-instance-of? _%klass191637%_ 'class)
          (if (let* ((_%klass191640%_ _%klass191637%_)
                     (_%klass191647%_
                      (let ((_%val191644%_ _%klass191640%_)) _%val191644%_)))
                (__class-type-metaclass? _%klass191647%_))
              (let* ((_%obj191655%_ _%klass191637%_)
                     (_%id191658%_ 'specialize-class)
                     (_%args191661%_ '())
                     (_%id191668%_
                      (let ((_%val191665%_ _%id191658%_)) _%val191665%_)))
                (##apply __call-method
                         _%obj191655%_
                         _%id191668%_
                         _%args191661%_))
              (if (let* ((_%pred191680%_ class-type-metaclass?)
                         (_%lst191683%_
                          (##unchecked-structure-ref
                           _%klass191637%_
                           '6
                           '#f
                           '#f)))
                    (##fast-call __find _%pred191680%_ _%lst191683%_))
                  (error '"cannot specialize class that extends metaclass without a metaclass"
                         _%klass191637%_)
                  (let ((_%method-table191691%_
                         (let () (##fast-call make-symbolic-table__% '#f '0))))
                    (let _%loop191693%_ ((_%rest191695%_
                                          (let* ((_%klass191742%_
                                                  _%klass191637%_)
                                                 (_%klass191749%_
                                                  (let ((_%val191746%_
                                                         _%klass191742%_))
                                                    _%val191746%_)))
                                            (__class-precedence-list
                                             _%klass191749%_))))
                      (let* ((_%$%rest191696191704%_ _%rest191695%_)
                             (_%$%else191698191712%_
                              (lambda () _%method-table191691%_))
                             (_%$%K191700191730%_
                              (lambda (_%rest191715%_ _%xklass191716%_)
                                (let ((_%$%xmethod-table191717191719%_
                                       (##unchecked-structure-ref
                                        _%xklass191716%_
                                        '11
                                        '#f
                                        '#f)))
                                  (if _%$%xmethod-table191717191719%_
                                      (let* ((_%xmethod-table191721%_
                                              _%$%xmethod-table191717191719%_)
                                             (__tmp199872
                                              (lambda (_%$%g191722191725%_
                                                       _%$%g191723191727%_)
                                                (__specialize-method
                                                 _%klass191637%_
                                                 _%method-table191691%_
                                                 _%$%g191722191725%_
                                                 _%$%g191723191727%_))))
                                        (##fast-call
                                         raw-table-for-each
                                         _%xmethod-table191721%_
                                         __tmp199872))
                                      '#f))
                                (let ()
                                  (declare (not safe))
                                  (_%loop191693%_ _%rest191715%_)))))
                        (if (pair? _%$%rest191696191704%_)
                            (let ((_%$%hd191701191733%_
                                   (##car _%$%rest191696191704%_))
                                  (_%$%tl191702191735%_
                                   (##cdr _%$%rest191696191704%_)))
                              (let* ((_%xklass191738%_ _%$%hd191701191733%_)
                                     (_%rest191740%_ _%$%tl191702191735%_))
                                (declare (not safe))
                                (_%$%K191700191730%_
                                 _%rest191740%_
                                 _%xklass191738%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else191698191712%_))))))))
          (if (##type? _%klass191637%_)
              (__specialize-class (__shadow-class__0 _%klass191637%_))
              (error '"bad class; cannot specialize" _%klass191637%_)))))
  (define __seal-class!
    (lambda (_%klass191512%_)
      (let ((_%klass191521%_ _%klass191512%_))
        (if (let* ((_%klass191533%_ _%klass191521%_)
                   (_%klass191540%_
                    (let ((_%val191537%_ _%klass191533%_)) _%val191537%_)))
              (__class-type-sealed? _%klass191540%_))
            '#!void
            (begin
              (if (let* ((_%klass191547%_ _%klass191521%_)
                         (_%klass191554%_
                          (let ((_%val191551%_ _%klass191547%_))
                            _%val191551%_)))
                    (__class-type-metaclass? _%klass191554%_))
                  (let ()
                    (let* ((_%obj191561%_ _%klass191521%_)
                           (_%id191564%_ 'seal-class!)
                           (_%args191567%_ '())
                           (_%id191574%_
                            (let ((_%val191571%_ _%id191564%_))
                              _%val191571%_)))
                      (##apply __call-method
                               _%obj191561%_
                               _%id191574%_
                               _%args191567%_))
                    (let* ((_%klass191583%_ _%klass191521%_)
                           (_%klass191590%_
                            (let ((_%val191587%_ _%klass191583%_))
                              _%val191587%_)))
                      (__specialize-class _%klass191590%_)))
                  (if (let* ((_%pred191599%_ class-type-metaclass?)
                             (_%lst191602%_
                              (##unchecked-structure-ref
                               _%klass191521%_
                               '6
                               '#f
                               '#f)))
                        (##fast-call __find _%pred191599%_ _%lst191602%_))
                      (error '"cannot seal class that extends metaclass without a metaclass"
                             _%klass191521%_)
                      (let* ((_%klass191610%_ _%klass191521%_)
                             (_%klass191617%_
                              (let ((_%val191614%_ _%klass191610%_))
                                _%val191614%_)))
                        (__specialize-class _%klass191617%_))))
              (let* ((_%klass191624%_ _%klass191521%_)
                     (_%klass191631%_
                      (let ((_%val191628%_ _%klass191624%_)) _%val191628%_)))
                (__class-type-seal! _%klass191631%_)))))))
  (define seal-class!
    (lambda (_%klass191488%_)
      (let ((_%klass191500%_
             (let ((_%val191497%_ _%klass191488%_))
               (if (##structure-instance-of? _%val191497%_ 'class)
                   _%val191497%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@1252.20-1252.25"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val191497%_))
                     '#!void)))))
        (__seal-class! _%klass191500%_))))
  (define __next-method
    (lambda (_%subklass191346%_ _%obj191347%_ _%id191348%_)
      (let* ((_%subklass191357%_ _%subklass191346%_)
             (_%id191362%_ _%id191348%_))
        (letrec ((_%find-next-method191372%_
                  (lambda (_%klass191374%_)
                    (let _%lp191376%_ ((_%rest191378%_
                                        (let* ((_%klass191475%_
                                                _%klass191374%_)
                                               (_%klass191482%_
                                                (let ((_%val191479%_
                                                       _%klass191475%_))
                                                  (if (##structure-instance-of?
                                                       _%val191479%_
                                                       'class)
                                                      _%val191479%_
                                                      (begin
                                                        (let ()
                                                          (declare (not safe))
                                                          (raise-contract-violation-error
                                                           '"contract violation"
                                                           'context:
                                                           'gerbil/runtime/mop
                                                           'contract:
                                                           '(class-type? val)
                                                           'value:
                                                           _%val191479%_))
                                                        '#!void)))))
                                          (__class-precedence-list
                                           _%klass191482%_))))
                      (let* ((_%$%rest191379191387%_ _%rest191378%_)
                             (_%$%else191381191395%_ (lambda () '#f))
                             (_%$%K191383191463%_
                              (lambda (_%rest191398%_ _%klass191399%_)
                                (if (eq? (##type-id _%subklass191357%_)
                                         (##type-id _%klass191399%_))
                                    (let* ((_%f191454%_
                                            (lambda (_%$%g191420191422%_)
                                              (let* ((_%klass191425%_
                                                      _%$%g191420191422%_)
                                                     (_%obj191428%_
                                                      _%obj191347%_)
                                                     (_%id191431%_
                                                      _%id191362%_)
                                                     (_%klass191438%_
                                                      (let ((_%val191435%_
                                                             _%klass191425%_))
                                                        (if (##structure-instance-of?
                                                             _%val191435%_
                                                             'class)
                                                            _%val191435%_
                                                            (begin
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/mop
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val191435%_))
                      '#!void))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%id191450%_
                                                      (let ((_%val191447%_
                                                             _%id191431%_))
                                                        _%val191447%_)))
                                                (__direct-method-ref
                                                 _%klass191438%_
                                                 _%obj191428%_
                                                 _%id191450%_))))
                                           (_%lst191457%_ _%rest191398%_))
                                      (##fast-call
                                       __ormap__case0
                                       _%f191454%_
                                       _%lst191457%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%lp191376%_ _%rest191398%_))))))
                        (if (pair? _%$%rest191379191387%_)
                            (let ((_%$%hd191384191466%_
                                   (##car _%$%rest191379191387%_))
                                  (_%$%tl191385191468%_
                                   (##cdr _%$%rest191379191387%_)))
                              (let* ((_%klass191471%_ _%$%hd191384191466%_)
                                     (_%rest191473%_ _%$%tl191385191468%_))
                                (declare (not safe))
                                (_%$%K191383191463%_
                                 _%rest191473%_
                                 _%klass191471%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else191381191395%_))))))))
          (let ((__tmp199873 (class-of _%obj191347%_)))
            (declare (not safe))
            (_%find-next-method191372%_ __tmp199873))))))
  (define next-method
    (lambda (_%subklass191314%_ _%obj191315%_ _%id191316%_)
      (let* ((_%subklass191328%_
              (let ((_%val191325%_ _%subklass191314%_))
                (if (##structure-instance-of? _%val191325%_ 'class)
                    _%val191325%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@1275.20-1275.28"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val191325%_))
                      '#!void))))
             (_%id191336%_
              (let ((_%val191333%_ _%id191316%_))
                (if (symbol? _%val191333%_)
                    _%val191333%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@1275.44-1275.46"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val191333%_))
                      '#!void)))))
        (__next-method _%subklass191328%_ _%obj191315%_ _%id191336%_))))
  (define __call-next-method
    (lambda (_%subklass191253%_ _%obj191254%_ _%id191255%_ . _%args191256%_)
      (let* ((_%subklass191265%_ _%subklass191253%_)
             (_%id191270%_ _%id191255%_)
             (_%$e191308%_
              (let* ((_%subklass191280%_ _%subklass191265%_)
                     (_%obj191283%_ _%obj191254%_)
                     (_%id191286%_ _%id191270%_)
                     (_%subklass191293%_
                      (let ((_%val191290%_ _%subklass191280%_)) _%val191290%_))
                     (_%id191304%_
                      (let ((_%val191301%_ _%id191286%_)) _%val191301%_)))
                (__next-method
                 _%subklass191293%_
                 _%obj191283%_
                 _%id191304%_))))
        (if _%$e191308%_
            (let ((_%methodf191311%_ _%$e191308%_))
              (##apply _%methodf191311%_ _%obj191254%_ _%args191256%_))
            (error '"cannot find next method"
                   'object:
                   _%obj191254%_
                   'method:
                   _%id191270%_)))))
  (define call-next-method
    (lambda (_%subklass191220%_ _%obj191221%_ _%id191222%_ . _%args191223%_)
      (let* ((_%subklass191235%_
              (let ((_%val191232%_ _%subklass191220%_))
                (if (##structure-instance-of? _%val191232%_ 'class)
                    _%val191232%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@1286.25-1286.33"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val191232%_))
                      '#!void))))
             (_%id191243%_
              (let ((_%val191240%_ _%id191222%_))
                (if (symbol? _%val191240%_)
                    _%val191240%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@1286.49-1286.51"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val191240%_))
                      '#!void)))))
        (##apply __call-next-method
                 _%subklass191235%_
                 _%obj191221%_
                 _%id191243%_
                 _%args191223%_))))
  (define __shadow-classes
    (let () (##fast-call make-symbolic-table__% '#f '0)))
  (define __shadow-classes-lock (vector '0 '#f))
  (define __shadow-class__%
    (lambda (_%type191016%_ _%properties191017%_)
      (letrec ((_%shadow-type-id191019%_
                (lambda (_%type191208%_)
                  (let ((__tmp199874 (##type-name _%type191208%_)))
                    (declare (not safe))
                    (make-symbol__1 __tmp199874 '"::t"))))
               (_%shadow-type-name191020%_
                (lambda (_%type191206%_) (##type-name _%type191206%_)))
               (_%make-shadow-class191021%_
                (lambda (_%type191105%_ _%precedence-list191106%_)
                  (let* ((_%super191108%_
                          (if (pair? _%precedence-list191106%_)
                              (cons (##car _%precedence-list191106%_) '())
                              '()))
                         (_%klass191202%_
                          (let* ((_%id191110%_
                                  (let ()
                                    (declare (not safe))
                                    (_%shadow-type-id191019%_ _%type191105%_)))
                                 (_%name191113%_
                                  (let ()
                                    (declare (not safe))
                                    (##type-name _%type191105%_)))
                                 (_%direct-supers191116%_ _%super191108%_)
                                 (_%direct-slots191119%_ '())
                                 (_%properties191142%_
                                  (cons (cons 'struct: '#t)
                                        (cons (cons 'system: '#t)
                                              (cons (cons 'system-type:
                                                          _%type191105%_)
                                                    (append (if (let ((_%type191122%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%type191105%_))
                          (if (##type? _%type191122%_)
                              (let ((_%type191127%_ _%type191122%_))
                                (__type-extensible? _%type191127%_))
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"contract violation"
                                   'context:
                                   'gerbil/runtime/mop
                                   'contract:
                                   '##type?
                                   'value:
                                   _%type191122%_))
                                '#!void)))
                        '()
                        (cons (cons 'final: '#t) '()))
                    _%properties191017%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (_%constructor191145%_ '#f)
                                 (_%id191152%_
                                  (let ((_%val191149%_ _%id191110%_))
                                    _%val191149%_))
                                 (_%name191161%_
                                  (let ((_%val191158%_ _%name191113%_))
                                    (if (symbol? _%val191158%_)
                                        _%val191158%_
                                        (begin
                                          (let ()
                                            (declare (not safe))
                                            (raise-contract-violation-error
                                             '"contract violation"
                                             'context:
                                             'gerbil/runtime/mop
                                             'contract:
                                             '(symbol? val)
                                             'value:
                                             _%val191158%_))
                                          '#!void))))
                                 (_%direct-supers191169%_
                                  (let ((_%val191164%_
                                         _%direct-supers191116%_))
                                    (if (let ()
                                          (##fast-call
                                           list-of?__1
                                           class-type?
                                           _%val191164%_))
                                        _%val191164%_
                                        (begin
                                          (let ()
                                            (declare (not safe))
                                            (raise-contract-violation-error
                                             '"contract violation"
                                             'context:
                                             'gerbil/runtime/mop
                                             'contract:
                                             '((lambda (val)
                                                 (and (true val)
                                                      (list-of?
                                                       class-type?
                                                       val)))
                                               val)
                                             'value:
                                             _%val191164%_))
                                          '#!void))))
                                 (_%direct-slots191177%_
                                  _%direct-slots191119%_)
                                 (_%properties191187%_
                                  (let ((_%val191180%_ _%properties191142%_))
                                    (if (let ((__tmp199875
                                               (lambda (_%val191185%_)
                                                 (and (pair? _%val191185%_)
                                                      '#t))))
                                          (##fast-call
                                           list-of?__1
                                           __tmp199875
                                           _%val191180%_))
                                        _%val191180%_
                                        (begin
                                          (let ()
                                            (declare (not safe))
                                            (raise-contract-violation-error
                                             '"contract violation"
                                             'context:
                                             'gerbil/runtime/mop
                                             'contract:
                                             '((lambda (val)
                                                 (and (true val)
                                                      (list-of?
                                                       (lambda (val)
                                                         (and (pair? val)
                                                              (pair-fields?
                                                               true
                                                               true
                                                               val)))
                                                       val)))
                                               val)
                                             'value:
                                             _%val191180%_))
                                          '#!void)))))
                            (if (let ((_%$e191193%_ '#t))
                                  (and _%$e191193%_ _%$e191193%_))
                                (let ((_%constructor191197%_
                                       _%constructor191145%_))
                                  (__make-class-type
                                   _%id191152%_
                                   _%name191161%_
                                   _%direct-supers191169%_
                                   _%direct-slots191177%_
                                   _%properties191187%_
                                   _%constructor191197%_))
                                (begin
                                  (let ()
                                    (declare (not safe))
                                    (raise-contract-violation-error
                                     '"contract violation"
                                     'context:
                                     'gerbil/runtime/mop
                                     'contract:
                                     '(? (or not symbol?))
                                     'value:
                                     _%constructor191145%_))
                                  '#!void)))))
                    (let ((__tmp199876 (##type-id _%type191105%_)))
                      (##fast-call
                       symbolic-table-set!
                       __shadow-classes
                       __tmp199876
                       _%klass191202%_))
                    _%klass191202%_))))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again191025%_ ((_%spin191028%_ '0))
            (if (##fx= (##vector-cas! __shadow-classes-lock '0 '1 '0) '0)
                (##vector-set! __shadow-classes-lock '1 (current-thread))
                (if (##fx< _%spin191028%_ '10)
                    (let ()
                      (##thread-yield!)
                      (let ((__tmp199877 (##fx+ _%spin191028%_ '1)))
                        (declare (not safe))
                        (_%again191025%_ __tmp199877)))
                    (let ((_%owner191034%_
                           (##vector-ref __shadow-classes-lock '1)))
                      (if (eq? _%owner191034%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner191034%_)
                              (let ()
                                (##thread-yield!)
                                (let ()
                                  (declare (not safe))
                                  (_%again191025%_ '0)))
                              (##thread-deadlock-action!))))))))
        (let ((_%$e191040%_
               (let ((__tmp199878 (##type-id _%type191016%_)))
                 (##fast-call
                  symbolic-table-ref
                  __shadow-classes
                  __tmp199878
                  '#f))))
          (if _%$e191040%_
              (let ((_%klass191043%_ _%$e191040%_))
                (let ()
                  (declare (not interrupts-enabled))
                  (begin
                    (##vector-set! __shadow-classes-lock '1 '#f)
                    (##vector-cas! __shadow-classes-lock '0 '0 '1)))
                _%klass191043%_)
              (let _%loop191048%_ ((_%super191050%_
                                    (##type-super _%type191016%_))
                                   (_%hierarchy191051%_ '()))
                (if _%super191050%_
                    (let ((__tmp199880 (##type-super _%super191050%_))
                          (__tmp199879
                           (cons _%super191050%_ _%hierarchy191051%_)))
                      (declare (not safe))
                      (_%loop191048%_ __tmp199880 __tmp199879))
                    (let _%loop191054%_ ((_%rest191056%_ _%hierarchy191051%_)
                                         (_%precedence-list191057%_ '()))
                      (let* ((_%$%rest191058191066%_ _%rest191056%_)
                             (_%$%else191060191078%_
                              (lambda ()
                                (let ((_%klass191074%_
                                       (let ()
                                         (declare (not safe))
                                         (_%make-shadow-class191021%_
                                          _%type191016%_
                                          _%precedence-list191057%_))))
                                  (let ()
                                    (declare (not interrupts-enabled))
                                    (begin
                                      (##vector-set!
                                       __shadow-classes-lock
                                       '1
                                       '#f)
                                      (##vector-cas!
                                       __shadow-classes-lock
                                       '0
                                       '0
                                       '1)))
                                  _%klass191074%_)))
                             (_%$%K191062191092%_
                              (lambda (_%rest191081%_ _%type191082%_)
                                (let ((_%$e191084%_
                                       (let ((__tmp199881
                                              (##type-id _%type191082%_)))
                                         (##fast-call
                                          symbolic-table-ref
                                          __shadow-classes
                                          __tmp199881
                                          '#f))))
                                  (if _%$e191084%_
                                      (let* ((_%klass191087%_ _%$e191084%_)
                                             (__tmp199882
                                              (cons _%klass191087%_
                                                    _%precedence-list191057%_)))
                                        (declare (not safe))
                                        (_%loop191054%_
                                         _%rest191081%_
                                         __tmp199882))
                                      (let* ((_%klass191090%_
                                              (let ()
                                                (declare (not safe))
                                                (_%make-shadow-class191021%_
                                                 _%type191082%_
                                                 _%precedence-list191057%_)))
                                             (__tmp199883
                                              (cons _%klass191090%_
                                                    _%precedence-list191057%_)))
                                        (declare (not safe))
                                        (_%loop191054%_
                                         _%rest191081%_
                                         __tmp199883)))))))
                        (if (pair? _%$%rest191058191066%_)
                            (let ((_%$%hd191063191095%_
                                   (##car _%$%rest191058191066%_))
                                  (_%$%tl191064191097%_
                                   (##cdr _%$%rest191058191066%_)))
                              (let* ((_%type191100%_ _%$%hd191063191095%_)
                                     (_%rest191102%_ _%$%tl191064191097%_))
                                (declare (not safe))
                                (_%$%K191062191092%_
                                 _%rest191102%_
                                 _%type191100%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else191060191078%_))))))))))))
  (define __shadow-class__0
    (lambda (_%type191213%_)
      (let ((_%properties191215%_ '()))
        (__shadow-class__% _%type191213%_ _%properties191215%_))))
  (define __shadow-class
    (lambda (_g199884_ #!optional (_g199885_ '#!missing-argument))
      (cond ((##eq? _g199885_ '#!missing-argument)
             (__shadow-class__0 _g199884_))
            (else (__shadow-class__% _g199884_ _g199885_)))))
  (define __type
    (let* ((_%tb190998%_ (##c-code '"___RESULT = ___FIX(___TB);"))
           (_%$e191000%_ _%tb190998%_))
      (if (eq? '2 _%$e191000%_)
          '#(fixnum subtyped special pair)
          (if (eq? '3 _%$e191000%_)
              (let ((_%flonum-self-tagging-tags191003%_
                     (##c-code
                      '"___RESULT = ___FIX(___FLONUM_SELF_TAGGING_TAGS);"))
                    (_%fixnum-tag-bits191004%_
                     (##c-code
                      '"#ifdef ___USE_2_TAG_BITS_FOR_FIXNUMS\n___RESULT = ___FIX(2) ;\n#else\n___RESULT = ___FIX(3) ;\n#endif")))
                (let ((_%$e191006%_ _%flonum-self-tagging-tags191003%_))
                  (if (or (eq? '0 _%$e191006%_) (eq? '1 _%$e191006%_))
                      (let ((_%aggregate191012%_
                             (if (##c-code
                                  '"___RESULT = ___BOOLEAN(___tSTRUCTURE != ___tSUBTYPED);")
                                 'structure
                                 'vector))
                            (_%immediate191013%_
                             (if (##fx= _%flonum-self-tagging-tags191003%_ '1)
                                 'stflonum
                                 'undefined)))
                        (if (##fx= _%fixnum-tag-bits191004%_ '2)
                            (vector 'fixnum
                                    'subtyped
                                    'special
                                    _%aggregate191012%_
                                    'fixnum
                                    'pair
                                    _%immediate191013%_
                                    'haflonum)
                            (vector 'fixnum
                                    'subtyped
                                    'undefined
                                    _%aggregate191012%_
                                    'special
                                    'pair
                                    _%immediate191013%_
                                    'haflonum)))
                      (if (eq? '2 _%$e191006%_)
                          '#(fixnum
                             subtyped
                             stflonum
                             haflonum
                             special
                             pair
                             stflonum
                             undefined)
                          (if (eq? '3 _%$e191006%_)
                              '#(fixnum
                                 subtyped
                                 haflonum
                                 immedate-flonum
                                 special
                                 pair
                                 stflonum
                                 stflonum)
                              (if (eq? '4 _%$e191006%_)
                                  '#(fixnum
                                     subtyped
                                     stflonum
                                     stflonum
                                     special
                                     pair
                                     stflonum
                                     stflonum)
                                  (error '"unexpected flonum self tagging tags"
                                         _%flonum-self-tagging-tags191003%_)))))))
              (error '"unexpected tag width" _%tb190998%_)))))
  (define __primitive-class (##make-vector (vector-length __type) '#f))
  (define __boxvalues-class (##make-vector '2 '#f))
  (define __subtype-class (##make-vector '32 '#f))
  (define __char-class '#f)
  (define __special-class (##make-vector '16 '#f))
  (define __class-of
    (let* ((_%len190882%_ (vector-length __type))
           (_%cv190884%_ (##make-vector _%len190882%_ '#f)))
      (letrec ((_%structure-class190887%_
                (lambda (_%obj190993%_)
                  (declare (not interrupts-enabled) (not safe))
                  (let ((_%klass190996%_ (##structure-type _%obj190993%_)))
                    (if (##structure-instance-of? _%klass190996%_ 'class)
                        _%klass190996%_
                        (__shadow-class__0 _%klass190996%_))))))
        (let _%loop190889%_ ((_%i190891%_ '0))
          (if (##fx< _%i190891%_ _%len190882%_)
              (let* ((_%t190893%_ (##vector-ref __type _%i190891%_))
                     (_%f190990%_
                      (if (eq? _%t190893%_ 'undefined)
                          (lambda (_%obj190896%_)
                            (error '"object type is undefined" _%obj190896%_))
                          (if (memq _%t190893%_
                                    '(fixnum flonum
                                             stflonum
                                             haflonum
                                             pair
                                             vector))
                              (lambda (_%obj190899%_)
                                (declare (not interrupts-enabled) (not safe))
                                (let ((_%$e190902%_
                                       (##vector-ref
                                        __primitive-class
                                        _%i190891%_)))
                                  (if _%$e190902%_
                                      _%$e190902%_
                                      (let ((_%klass190906%_
                                             (__system-class _%t190893%_)))
                                        (##vector-set!
                                         __primitive-class
                                         _%i190891%_
                                         _%klass190906%_)
                                        _%klass190906%_))))
                              (if (eq? _%t190893%_ 'structure)
                                  _%structure-class190887%_
                                  (if (eq? _%t190893%_ 'subtyped)
                                      (lambda (_%obj190911%_)
                                        (declare
                                          (not interrupts-enabled)
                                          (not safe))
                                        (let ((_%st190914%_
                                               (##subtype _%obj190911%_)))
                                          (if (##fx= _%st190914%_
                                                     (macro-subtype-structure))
                                              (_%structure-class190887%_
                                               _%obj190911%_)
                                              (if (##fx= _%st190914%_
                                                         (macro-subtype-boxvalues))
                                                  (if (fx= (##values-length
                                                            _%obj190911%_)
                                                           '1)
                                                      (let ((_%$e190918%_
                                                             (##vector-ref
                                                              __boxvalues-class
                                                              '0)))
                                                        (if _%$e190918%_
                                                            _%$e190918%_
                                                            (let ((_%klass190922%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (__system-class 'box)))
                      (##vector-set! __boxvalues-class '0 _%klass190922%_)
                      _%klass190922%_)))
              (let ((_%$e190925%_ (##vector-ref __boxvalues-class '1)))
                (if _%$e190925%_
                    _%$e190925%_
                    (let ((_%klass190929%_ (__system-class 'values)))
                      (##vector-set! __boxvalues-class '1 _%klass190929%_)
                      _%klass190929%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$e190932%_
                                                         (##vector-ref
                                                          __subtype-class
                                                          _%st190914%_)))
                                                    (if _%$e190932%_
                                                        _%$e190932%_
                                                        (let ((_%klass190949%_
                                                               (let ((_%$e190936%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##vector-ref __subtype-id _%st190914%_)))
                         (if _%$e190936%_
                             (let* ((_%subtype-t190939%_ _%$e190936%_)
                                    (_%$e190941%_
                                     (##vector-ref
                                      __subtype-class
                                      _%st190914%_)))
                               (if _%$e190941%_
                                   _%$e190941%_
                                   (let ((_%klass190945%_
                                          (__system-class
                                           _%subtype-t190939%_)))
                                     (##vector-set!
                                      __subtype-class
                                      _%st190914%_
                                      _%klass190945%_)
                                     _%klass190945%_)))
                             (error '"unknown class"
                                    'object:
                                    _%obj190911%_
                                    'subtype:
                                    _%st190914%_)))))
                  (##vector-set! __subtype-class _%st190914%_ _%klass190949%_)
                  _%klass190949%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (if (eq? _%t190893%_ 'special)
                                          (lambda (_%obj190953%_)
                                            (declare
                                              (not interrupts-enabled)
                                              (not safe))
                                            (let ((_%x190956%_
                                                   (##type-cast
                                                    _%obj190953%_
                                                    '0)))
                                              (if (fx> _%x190956%_ '0)
                                                  (let ((_%$e190959%_
                                                         __char-class))
                                                    (if _%$e190959%_
                                                        _%$e190959%_
                                                        (let ((_%klass190963%_
                                                               (__system-class
                                                                'char)))
                                                          (set! __char-class
                                                                _%klass190963%_)
                                                          _%klass190963%_)))
                                                  (let* ((_%t190966%_
                                                          (fx- _%x190956%_))
                                                         (_%$e190969%_
                                                          (##vector-ref
                                                           __special-class
                                                           _%t190966%_)))
                                                    (if _%$e190969%_
                                                        _%$e190969%_
                                                        (let ((_%klass190987%_
                                                               (if (eq? _%obj190953%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '())
                           (__system-class 'null)
                           (if (eq? _%obj190953%_ '#f)
                               (__system-class 'false)
                               (if (eq? _%obj190953%_ '#t)
                                   (__system-class 'true)
                                   (if (eq? _%obj190953%_ '#!void)
                                       (__system-class 'void)
                                       (if (eq? _%obj190953%_ '#!eof)
                                           (__system-class 'eof)
                                           (if (eq? _%obj190953%_ '#!unbound)
                                               (__system-class 'unbound)
                                               (if (eq? _%obj190953%_
                                                        '#!unbound2)
                                                   (__system-class 'unbound2)
                                                   (if (eq? _%obj190953%_
                                                            '#!optional)
                                                       (__system-class
                                                        'optional)
                                                       (if (eq? _%obj190953%_
                                                                '#!rest)
                                                           (__system-class
                                                            'rest)
                                                           (if (eq? _%obj190953%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#!key)
                       (__system-class 'key)
                       (if (eq? _%obj190953%_ (macro-unused-obj))
                           (__system-class 'unused)
                           (if (eq? _%obj190953%_ (macro-deleted-obj))
                               (__system-class 'deleted)
                               (if (eq? _%obj190953%_ (macro-absent-obj))
                                   (__system-class 'absent)
                                   (__system-class 'unknown))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                  (##vector-set! __special-class _%t190966%_ _%klass190987%_)
                  _%klass190987%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (error '"unexpected object type"
                                                 _%t190893%_))))))))
                (##vector-set! _%cv190884%_ _%i190891%_ _%f190990%_)
                (let ((__tmp199886 (##fx+ _%i190891%_ '1)))
                  (declare (not safe))
                  (_%loop190889%_ __tmp199886)))
              _%cv190884%_)))))
  (define type-of
    (lambda (_%obj190878%_)
      (let ()
        (declare (not safe) (not interrupts-enabled))
        (##vector-ref __type (##type _%obj190878%_)))))
  (define class-of
    (lambda (_%obj190869%_)
      (let ()
        (declare (not safe) (not interrupts-enabled))
        (let* ((_%t190873%_ (##type _%obj190869%_))
               (_%f190875%_ (##vector-ref __class-of _%t190873%_)))
          (_%f190875%_ _%obj190869%_)))))
  (define __subtype-id (##make-vector '32 '#f))
  (vector-set! __subtype-id (macro-subtype-vector) 'vector)
  (vector-set! __subtype-id (macro-subtype-pair) 'pair)
  (vector-set! __subtype-id (macro-subtype-ratnum) 'ratnum)
  (vector-set! __subtype-id (macro-subtype-cpxnum) 'cpxnum)
  (vector-set! __subtype-id (macro-subtype-symbol) 'symbol)
  (vector-set! __subtype-id (macro-subtype-keyword) 'keyword)
  (vector-set! __subtype-id (macro-subtype-frame) 'frame)
  (vector-set! __subtype-id (macro-subtype-continuation) 'continuation)
  (vector-set! __subtype-id (macro-subtype-promise) 'promise)
  (vector-set! __subtype-id (macro-subtype-weak) 'weak)
  (vector-set! __subtype-id (macro-subtype-procedure) 'procedure)
  (vector-set! __subtype-id (macro-subtype-return) 'return)
  (vector-set! __subtype-id (macro-subtype-foreign) 'foreign)
  (vector-set! __subtype-id (macro-subtype-string) 'string)
  (vector-set! __subtype-id (macro-subtype-s8vector) 's8vector)
  (vector-set! __subtype-id (macro-subtype-u8vector) 'u8vector)
  (vector-set! __subtype-id (macro-subtype-s16vector) 's16vector)
  (vector-set! __subtype-id (macro-subtype-u16vector) 'u16vector)
  (vector-set! __subtype-id (macro-subtype-s32vector) 's32vector)
  (vector-set! __subtype-id (macro-subtype-u32vector) 'u32vector)
  (vector-set! __subtype-id (macro-subtype-f32vector) 'f32vector)
  (vector-set! __subtype-id (macro-subtype-s64vector) 's64vector)
  (vector-set! __subtype-id (macro-subtype-u64vector) 'u64vector)
  (vector-set! __subtype-id (macro-subtype-f64vector) 'f64vector)
  (vector-set! __subtype-id (macro-subtype-flonum) 'haflonum)
  (vector-set! __subtype-id (macro-subtype-bignum) 'bignum)
  (define __system-classes
    (let () (##fast-call make-symbolic-table__% '#f '0)))
  (define __system-class
    (lambda (_%id190863%_)
      (let ((_%$e190865%_
             (let ()
               (##fast-call
                symbolic-table-ref
                __system-classes
                _%id190863%_
                '#f))))
        (if _%$e190865%_
            _%$e190865%_
            (error '"unknown system class" _%id190863%_)))))
  (define __make-system-class
    (lambda (_%id190779%_ _%super190780%_ _%properties190781%_)
      (let ((_%klass190860%_
             (let* ((_%id190783%_ _%id190779%_)
                    (_%name190786%_ _%id190779%_)
                    (_%direct-supers190789%_ _%super190780%_)
                    (_%direct-slots190792%_ '())
                    (_%properties190795%_
                     (cons '(system: . #t) _%properties190781%_))
                    (_%constructor190798%_ '#f)
                    (_%id190805%_
                     (let ((_%val190802%_ _%id190783%_))
                       (if (symbol? _%val190802%_)
                           _%val190802%_
                           (begin
                             (let ()
                               (declare (not safe))
                               (raise-contract-violation-error
                                '"contract violation"
                                'context:
                                'gerbil/runtime/mop
                                'contract:
                                '(symbol? val)
                                'value:
                                _%val190802%_))
                             '#!void))))
                    (_%name190819%_
                     (let ((_%val190816%_ _%name190786%_))
                       (if (symbol? _%val190816%_)
                           _%val190816%_
                           (begin
                             (let ()
                               (declare (not safe))
                               (raise-contract-violation-error
                                '"contract violation"
                                'context:
                                'gerbil/runtime/mop
                                'contract:
                                '(symbol? val)
                                'value:
                                _%val190816%_))
                             '#!void))))
                    (_%direct-supers190827%_
                     (let ((_%val190822%_ _%direct-supers190789%_))
                       (if (let ()
                             (##fast-call
                              list-of?__1
                              class-type?
                              _%val190822%_))
                           _%val190822%_
                           (begin
                             (let ()
                               (declare (not safe))
                               (raise-contract-violation-error
                                '"contract violation"
                                'context:
                                'gerbil/runtime/mop
                                'contract:
                                '((lambda (val)
                                    (and (true val)
                                         (list-of? class-type? val)))
                                  val)
                                'value:
                                _%val190822%_))
                             '#!void))))
                    (_%direct-slots190835%_ _%direct-slots190792%_)
                    (_%properties190845%_
                     (let ((_%val190838%_ _%properties190795%_))
                       (if (let ((__tmp199887
                                  (lambda (_%val190843%_)
                                    (and (pair? _%val190843%_) '#t))))
                             (##fast-call
                              list-of?__1
                              __tmp199887
                              _%val190838%_))
                           _%val190838%_
                           (begin
                             (let ()
                               (declare (not safe))
                               (raise-contract-violation-error
                                '"contract violation"
                                'context:
                                'gerbil/runtime/mop
                                'contract:
                                '((lambda (val)
                                    (and (true val)
                                         (list-of?
                                          (lambda (val)
                                            (and (pair? val)
                                                 (pair-fields? true true val)))
                                          val)))
                                  val)
                                'value:
                                _%val190838%_))
                             '#!void)))))
               (if (let ((_%$e190851%_ '#t)) (and _%$e190851%_ _%$e190851%_))
                   (let ((_%constructor190855%_ _%constructor190798%_))
                     (__make-class-type
                      _%id190805%_
                      _%name190819%_
                      _%direct-supers190827%_
                      _%direct-slots190835%_
                      _%properties190845%_
                      _%constructor190855%_))
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        'gerbil/runtime/mop
                        'contract:
                        '(? (or not symbol?))
                        'value:
                        _%constructor190798%_))
                     '#!void)))))
        (let ()
          (##fast-call
           symbolic-table-set!
           __system-classes
           _%id190779%_
           _%klass190860%_))
        _%klass190860%_))))
