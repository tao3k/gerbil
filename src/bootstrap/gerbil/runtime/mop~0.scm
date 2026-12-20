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
    (let ((_%flags197935%_
           (##fxior type-flag-extensible type-flag-id class-type-flag-system))
          (_%properties197936%_ '((direct-slots:) (system: . #t)))
          (_%slot-table197937%_
           (let () (##fast-call make-symbolic-table__% '#f '0))))
      (##structure
       '#f
       't
       't
       _%flags197935%_
       '#f
       '#()
       '()
       '#(#f)
       _%slot-table197937%_
       _%properties197936%_
       '#f
       '#f
       '#f
       '#f
       '#f)))
  (define class::t
    (let* ((_%slots197894%_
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
           (_%slot-vector197896%_ (list->vector (cons '#f _%slots197894%_)))
           (_%slot-table197920%_
            (let ((_%slot-table197898%_
                   (let () (##fast-call make-symbolic-table__% '#f '0))))
              (for-each
               (lambda (_%slot197900%_ _%field197901%_)
                 (let ()
                   (##fast-call
                    symbolic-table-set!
                    _%slot-table197898%_
                    _%slot197900%_
                    _%field197901%_))
                 (let ((__tmp199528
                        (let* ((_%sym197903%_ _%slot197900%_)
                               (_%sym197910%_
                                (let ((_%val197907%_ _%sym197903%_))
                                  (if (symbol? _%val197907%_)
                                      _%val197907%_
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
                                           _%val197907%_))
                                        '#!void)))))
                          (##fast-call __symbol->keyword _%sym197910%_))))
                   (##fast-call
                    symbolic-table-set!
                    _%slot-table197898%_
                    __tmp199528
                    _%field197901%_)))
               _%slots197894%_
               (##iota (length _%slots197894%_) '1))
              _%slot-table197898%_))
           (_%flags197922%_
            (##fxior type-flag-extensible
                     type-flag-concrete
                     type-flag-id
                     class-type-flag-struct))
           (_%fields197928%_
            (list->vector
             (let ((_g199517_ append)
                   (_g199518_
                    (map (lambda (_%$%g197923197925%_)
                           (list _%$%g197923197925%_ '5 '#f))
                         (drop _%slots197894%_ '5))))
               (if (list? _g199518_)
                   (##apply _g199517_ _g199518_)
                   (apply _g199517_ _g199518_)))))
           (_%properties197930%_
            (cons (cons 'direct-slots: _%slots197894%_) '((struct: . #t))))
           (_%t197932%_
            (##structure
             '#f
             'class
             'class
             _%flags197922%_
             ##type-type
             _%fields197928%_
             (cons t::t '())
             _%slot-vector197896%_
             _%slot-table197920%_
             _%properties197930%_
             '#f
             '#f
             '#f
             '#f
             '#f)))
      (##structure-type-set! _%t197932%_ _%t197932%_)
      _%t197932%_))
  (##structure-type-set! t::t class::t)
  (define object::t
    (let ((_%flags197890%_
           (##fxior type-flag-extensible type-flag-id class-type-flag-system))
          (_%properties197891%_ '((direct-slots:) (system: . #t)))
          (_%slot-table197892%_
           (let () (##fast-call make-symbolic-table__% '#f '0))))
      (##structure
       class::t
       'object
       'object
       _%flags197890%_
       '#f
       '#()
       (cons t::t '())
       '#(#f)
       _%slot-table197892%_
       _%properties197891%_
       '#f
       '#f
       '#f
       '#f
       '#f)))
  (define __class-type
    (lambda (_%klass197869%_)
      (let ((_%klass197878%_ _%klass197869%_))
        (##structure-type _%klass197878%_))))
  (define class-type
    (lambda (_%klass197845%_)
      (let ((_%klass197857%_
             (let ((_%val197854%_ _%klass197845%_))
               (if (##structure-instance-of? _%val197854%_ 'class)
                   _%val197854%_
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
                        _%val197854%_))
                     '#!void)))))
        (__class-type _%klass197857%_))))
  (define class-type?
    (lambda (_%obj197843%_) (##structure-instance-of? _%obj197843%_ 'class)))
  (define __class-type=?
    (lambda (_%x197818%_ _%y197819%_)
      (let* ((_%x197828%_ _%x197818%_) (_%y197833%_ _%y197819%_))
        (eq? (##unchecked-structure-ref _%x197828%_ '1 '#f '#f)
             (##unchecked-structure-ref _%y197833%_ '1 '#f '#f)))))
  (define class-type=?
    (lambda (_%x197787%_ _%y197788%_)
      (let* ((_%x197800%_
              (let ((_%val197797%_ _%x197787%_))
                (if (##structure-instance-of? _%val197797%_ 'class)
                    _%val197797%_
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
                         _%val197797%_))
                      '#!void))))
             (_%y197808%_
              (let ((_%val197805%_ _%y197788%_))
                (if (##structure-instance-of? _%val197805%_ 'class)
                    _%val197805%_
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
                         _%val197805%_))
                      '#!void)))))
        (__class-type=? _%x197800%_ _%y197808%_))))
  (define @contract-type-opaque?-type-1
    (lambda (_%type197785%_) (##type? _%type197785%_)))
  (define __type-opaque?
    (lambda (_%type197734%_)
      (let ((_%type197743%_ _%type197734%_))
        (##fx= (##fxand (##type-flags _%type197743%_) type-flag-opaque)
               type-flag-opaque))))
  (define type-opaque?
    (lambda (_%type197682%_)
      (if (##type? _%type197682%_)
          (let ((_%type197692%_ _%type197682%_))
            (__type-opaque? _%type197692%_))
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
               _%type197682%_))
            '#!void))))
  (define __class-type-opaque?
    (lambda (_%klass197661%_)
      (let ((_%klass197670%_ _%klass197661%_))
        (##fx= (##fxand (##type-flags _%klass197670%_) type-flag-opaque)
               type-flag-opaque))))
  (define class-type-opaque?
    (lambda (_%klass197637%_)
      (let ((_%klass197649%_
             (let ((_%val197646%_ _%klass197637%_))
               (if (##structure-instance-of? _%val197646%_ 'class)
                   _%val197646%_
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
                        _%val197646%_))
                     '#!void)))))
        (__class-type-opaque? _%klass197649%_))))
  (define @contract-type-extensible?-type-1
    (lambda (_%type197635%_) (##type? _%type197635%_)))
  (define __type-extensible?
    (lambda (_%type197584%_)
      (let ((_%type197593%_ _%type197584%_))
        (##fx= (##fxand (##type-flags _%type197593%_) type-flag-extensible)
               type-flag-extensible))))
  (define type-extensible?
    (lambda (_%type197532%_)
      (if (##type? _%type197532%_)
          (let ((_%type197542%_ _%type197532%_))
            (__type-extensible? _%type197542%_))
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
               _%type197532%_))
            '#!void))))
  (define __class-type-final?
    (lambda (_%type197511%_)
      (let ((_%type197520%_ _%type197511%_))
        (##fx= (##fxand (##type-flags _%type197520%_) type-flag-extensible)
               '0))))
  (define class-type-final?
    (lambda (_%type197487%_)
      (let ((_%type197499%_
             (let ((_%val197496%_ _%type197487%_))
               (if (##structure-instance-of? _%val197496%_ 'class)
                   _%val197496%_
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
                        _%val197496%_))
                     '#!void)))))
        (__class-type-final? _%type197499%_))))
  (define __class-type-abstract?
    (lambda (_%klass197466%_)
      (let ((_%klass197475%_ _%klass197466%_))
        (##fx= (##fxand (##type-flags _%klass197475%_) type-flag-concrete)
               '0))))
  (define class-type-abstract?
    (lambda (_%klass197442%_)
      (let ((_%klass197454%_
             (let ((_%val197451%_ _%klass197442%_))
               (if (##structure-instance-of? _%val197451%_ 'class)
                   _%val197451%_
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
                        _%val197451%_))
                     '#!void)))))
        (__class-type-abstract? _%klass197454%_))))
  (define __class-type-struct?
    (lambda (_%klass197421%_)
      (let ((_%klass197430%_ _%klass197421%_))
        (##fx= (##fxand (##type-flags _%klass197430%_) class-type-flag-struct)
               class-type-flag-struct))))
  (define class-type-struct?
    (lambda (_%klass197397%_)
      (let ((_%klass197409%_
             (let ((_%val197406%_ _%klass197397%_))
               (if (##structure-instance-of? _%val197406%_ 'class)
                   _%val197406%_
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
                        _%val197406%_))
                     '#!void)))))
        (__class-type-struct? _%klass197409%_))))
  (define __class-type-sealed?
    (lambda (_%klass197376%_)
      (let ((_%klass197385%_ _%klass197376%_))
        (##fx= (##fxand (##type-flags _%klass197385%_) class-type-flag-sealed)
               class-type-flag-sealed))))
  (define class-type-sealed?
    (lambda (_%klass197352%_)
      (let ((_%klass197364%_
             (let ((_%val197361%_ _%klass197352%_))
               (if (##structure-instance-of? _%val197361%_ 'class)
                   _%val197361%_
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
                        _%val197361%_))
                     '#!void)))))
        (__class-type-sealed? _%klass197364%_))))
  (define __class-type-metaclass?
    (lambda (_%klass197331%_)
      (let ((_%klass197340%_ _%klass197331%_))
        (##fx= (##fxand (##type-flags _%klass197340%_)
                        class-type-flag-metaclass)
               class-type-flag-metaclass))))
  (define class-type-metaclass?
    (lambda (_%klass197307%_)
      (let ((_%klass197319%_
             (let ((_%val197316%_ _%klass197307%_))
               (if (##structure-instance-of? _%val197316%_ 'class)
                   _%val197316%_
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
                        _%val197316%_))
                     '#!void)))))
        (__class-type-metaclass? _%klass197319%_))))
  (define __class-type-system?
    (lambda (_%klass197286%_)
      (let ((_%klass197295%_ _%klass197286%_))
        (##fx= (##fxand (##type-flags _%klass197295%_) class-type-flag-system)
               class-type-flag-system))))
  (define class-type-system?
    (lambda (_%klass197262%_)
      (let ((_%klass197274%_
             (let ((_%val197271%_ _%klass197262%_))
               (if (##structure-instance-of? _%val197271%_ 'class)
                   _%val197271%_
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
                        _%val197271%_))
                     '#!void)))))
        (__class-type-system? _%klass197274%_))))
  (define __class-type-acyclic?
    (lambda (_%klass197241%_)
      (let ((_%klass197250%_ _%klass197241%_))
        (##fx= (##fxand (##type-flags _%klass197250%_) class-type-flag-acyclic)
               class-type-flag-acyclic))))
  (define class-type-acyclic?
    (lambda (_%klass197217%_)
      (let ((_%klass197229%_
             (let ((_%val197226%_ _%klass197217%_))
               (if (##structure-instance-of? _%val197226%_ 'class)
                   _%val197226%_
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
                        _%val197226%_))
                     '#!void)))))
        (__class-type-acyclic? _%klass197229%_))))
  (define make-class-type-descriptor
    (lambda (_%type-id196972%_
             _%type-name196973%_
             _%type-super196974%_
             _%precedence-list196975%_
             _%slot-vector196976%_
             _%properties196977%_
             _%constructor196978%_
             _%slot-table196979%_
             _%methods196980%_)
      (letrec ((_%make-props!196983%_
                (lambda (_%key197142%_ _%transparent?197143%_)
                  (letrec* ((_%ht197145%_
                             (let ()
                               (##fast-call make-symbolic-table__% '#f '0)))
                            (_%put-slots!197148%_
                             (lambda (_%ht197210%_ _%slots197211%_)
                               (for-each
                                (lambda (_%$%g197212197214%_)
                                  (let ()
                                    (##fast-call
                                     symbolic-table-set!
                                     _%ht197210%_
                                     _%$%g197212197214%_
                                     '#t)))
                                _%slots197211%_)))
                            (_%put-all-new-slots!197149%_
                             (lambda (_%ht197180%_)
                               (let ((_%first197182%_
                                      (if (##structure-instance-of?
                                           _%type-super196974%_
                                           'class)
                                          (##vector-length
                                           (##unchecked-structure-ref
                                            _%type-super196974%_
                                            '7
                                            '#f
                                            '#f))
                                          '1)))
                                 (let _%lp197184%_ ((_%i197186%_
                                                     _%first197182%_))
                                   (let ((_%i197198%_ _%i197186%_))
                                     (if (##fx< _%i197198%_
                                                (##vector-length
                                                 _%slot-vector196976%_))
                                         (begin
                                           (let ((__tmp199529
                                                  (##vector-ref
                                                   _%slot-vector196976%_
                                                   _%i197198%_)))
                                             (##fast-call
                                              symbolic-table-set!
                                              _%ht197180%_
                                              __tmp199529
                                              '#t))
                                           (let ((__tmp199530
                                                  (##fx+ _%i197198%_ '1)))
                                             (declare (not safe))
                                             (_%lp197184%_ __tmp199530)))
                                         '#!void))))))
                            (_%put-alist!197150%_
                             (lambda (_%ht197171%_
                                      _%key197172%_
                                      _%alist197173%_)
                               (let ((_%$e197175%_
                                      (let ()
                                        (##fast-call
                                         agetq__case1
                                         _%key197172%_
                                         _%alist197173%_
                                         _%transparent?197143%_))))
                                 (if _%$e197175%_
                                     (let ((_%v197178%_ _%$e197175%_))
                                       (if (eq? _%v197178%_ '#t)
                                           (let ()
                                             (declare (not safe))
                                             (_%put-all-new-slots!197149%_
                                              _%ht197171%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%put-slots!197148%_
                                              _%ht197171%_
                                              _%v197178%_))))
                                     '#!void)))))
                    (let ()
                      (declare (not safe))
                      (_%put-alist!197150%_
                       _%ht197145%_
                       _%key197142%_
                       _%properties196977%_))
                    (for-each
                     (lambda (_%mixin197152%_)
                       (let ((_%alist197154%_
                              (##structure-ref
                               _%mixin197152%_
                               '9
                               class::t
                               '#f)))
                         (if (eq? '#t
                                  (let ()
                                    (##fast-call
                                     agetq__case1
                                     _%key197142%_
                                     _%alist197154%_
                                     _%transparent?197143%_)))
                             (let ((__tmp199531
                                    (let* ((_%klass197156%_ _%mixin197152%_)
                                           (_%klass197163%_
                                            (let ((_%val197160%_
                                                   _%klass197156%_))
                                              (if (##structure-instance-of?
                                                   _%val197160%_
                                                   'class)
                                                  _%val197160%_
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
                                                       _%val197160%_))
                                                    '#!void)))))
                                      (__class-type-slot-list
                                       _%klass197163%_))))
                               (declare (not safe))
                               (_%put-slots!197148%_ _%ht197145%_ __tmp199531))
                             (let ()
                               (declare (not safe))
                               (_%put-alist!197150%_
                                _%ht197145%_
                                _%key197142%_
                                _%alist197154%_)))))
                     _%precedence-list196975%_)
                    _%ht197145%_)))
               (_%all-slots-property?196984%_
                (lambda (_%key197137%_ _%transparent?197138%_)
                  (let ((_%entry197140%_
                         (assq _%key197137%_ _%properties196977%_)))
                    (if _%entry197140%_
                        (eq? (##cdr _%entry197140%_) '#t)
                        _%transparent?197138%_)))))
        (let* ((_%transparent?197001%_
                (let ((__tmp199532
                       (if _%type-super196974%_
                           (not (let ((_%type196986%_ _%type-super196974%_))
                                  (if (##type? _%type196986%_)
                                      (let ((_%type196991%_ _%type196986%_))
                                        (__type-opaque? _%type196991%_))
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
                                           _%type196986%_))
                                        '#!void))))
                           '#t)))
                  (##fast-call
                   agetq__case1
                   'transparent:
                   _%properties196977%_
                   __tmp199532)))
               (_%all-slots-printable?197003%_
                (let ()
                  (declare (not safe))
                  (_%all-slots-property?196984%_
                   'print:
                   _%transparent?197001%_)))
               (_%printable197005%_
                (if _%all-slots-printable?197003%_
                    '#f
                    (let ()
                      (declare (not safe))
                      (_%make-props!196983%_ 'print: _%transparent?197001%_))))
               (_%all-slots-equalable?197007%_
                (let ()
                  (declare (not safe))
                  (_%all-slots-property?196984%_
                   'equal:
                   _%transparent?197001%_)))
               (_%equalable197009%_
                (if _%all-slots-equalable?197007%_
                    '#f
                    (let ()
                      (declare (not safe))
                      (_%make-props!196983%_ 'equal: _%transparent?197001%_))))
               (_%first-new-field197011%_
                (if (##structure-instance-of? _%type-super196974%_ 'class)
                    (##vector-length
                     (##unchecked-structure-ref
                      _%type-super196974%_
                      '7
                      '#f
                      '#f))
                    '1))
               (_%field-info-length197013%_
                (##fx* '3
                       (##fx- (##vector-length _%slot-vector196976%_)
                              _%first-new-field197011%_)))
               (_%field-info197015%_
                (##make-vector _%field-info-length197013%_ '#f))
               (_%_197064%_
                (let _%loop197017%_ ((_%i197019%_ _%first-new-field197011%_)
                                     (_%j197020%_ '0))
                  (let* ((_%i197038%_ _%i197019%_) (_%j197043%_ _%j197020%_))
                    (if (##fx< _%j197043%_ _%field-info-length197013%_)
                        (let* ((_%slot197053%_
                                (##vector-ref
                                 _%slot-vector196976%_
                                 _%i197038%_))
                               (_%flags197061%_
                                (##fxior (if (or _%all-slots-printable?197003%_
                                                 (let ()
                                                   (##fast-call
                                                    symbolic-table-ref
                                                    _%printable197005%_
                                                    _%slot197053%_
                                                    '#f)))
                                             '0
                                             '1)
                                         (if (or _%all-slots-equalable?197007%_
                                                 (let ()
                                                   (##fast-call
                                                    symbolic-table-ref
                                                    _%equalable197009%_
                                                    _%slot197053%_
                                                    '#f)))
                                             '0
                                             '4))))
                          (vector-set!
                           _%field-info197015%_
                           _%j197043%_
                           _%slot197053%_)
                          (vector-set!
                           _%field-info197015%_
                           (##fx+ _%j197043%_ '1)
                           _%flags197061%_)
                          (let ((__tmp199534 (##fx+ _%i197038%_ '1))
                                (__tmp199533 (##fx+ _%j197043%_ '3)))
                            (declare (not safe))
                            (_%loop197017%_ __tmp199534 __tmp199533)))
                        '#!void))))
               (_%struct?197066%_
                (let () (##fast-call agetq__0 'struct: _%properties196977%_)))
               (_%final?197068%_
                (let () (##fast-call agetq__0 'final: _%properties196977%_)))
               (_%metaclass197075%_
                (let ((_%$%metaclass197069197071%_
                       (let ()
                         (##fast-call
                          agetq__0
                          'metaclass:
                          _%properties196977%_))))
                  (if _%$%metaclass197069197071%_
                      (let ((_%metaclass197073%_ _%$%metaclass197069197071%_))
                        (if (##structure-instance-of?
                             _%metaclass197073%_
                             'class)
                            '#!void
                            (error '"metaclass is not a class type"
                                   'class:
                                   _%type-id196972%_
                                   'metaclass:
                                   _%metaclass197073%_))
                        _%metaclass197073%_)
                      '#f)))
               (_%system?197077%_
                (let () (##fast-call agetq__0 'system: _%properties196977%_)))
               (_%opaque?197112%_
                (let ((_%$e197083%_
                       (let ((_%eq-entry197079%_
                              (assq 'equal: _%properties196977%_)))
                         (if _%eq-entry197079%_
                             (not (##cdr _%eq-entry197079%_))
                             (let ((_%tr-entry197081%_
                                    (assq 'transparent: _%properties196977%_)))
                               (if _%tr-entry197081%_
                                   (not (##cdr _%tr-entry197081%_))
                                   '#f))))))
                  (if _%$e197083%_
                      _%$e197083%_
                      (let* ((_%f197103%_ type-opaque?)
                             (_%lst197106%_
                              (let ()
                                (##fast-call
                                 agetq__case1
                                 'direct-supers:
                                 _%properties196977%_
                                 '()))))
                        (##fast-call
                         __ormap__case0
                         _%f197103%_
                         _%lst197106%_)))))
               (_%acyclic?197114%_
                (let () (##fast-call agetq__0 'acyclic: _%properties196977%_)))
               (_%type-flags197119%_
                (##fxior type-flag-id
                         (if (or _%system?197077%_
                                 (let ()
                                   (##fast-call
                                    agetq__0
                                    'abstract:
                                    _%properties196977%_)))
                             '0
                             type-flag-concrete)
                         (if _%final?197068%_ '0 type-flag-extensible)
                         (if _%opaque?197112%_ type-flag-opaque '0)
                         (if _%struct?197066%_ class-type-flag-struct '0)
                         (if _%metaclass197075%_ class-type-flag-metaclass '0)
                         (if _%system?197077%_ class-type-flag-system '0)
                         (if _%acyclic?197114%_ class-type-flag-acyclic '0)))
               (_%precedence-list197127%_
                (let ((_%$e197121%_ (memq t::t _%precedence-list196975%_)))
                  (if _%$e197121%_
                      (let ((_%tail197124%_ _%$e197121%_))
                        (if (null? (cdr _%tail197124%_))
                            _%precedence-list196975%_
                            (error '"BUG: t::t is not last in the precedence list"
                                   'precedence-list:
                                   _%precedence-list196975%_)))
                      (append _%precedence-list196975%_ (cons t::t '())))))
               (_%klass197132%_
                (if _%metaclass197075%_
                    (let ((_%val197129%_
                           (make-instance
                            _%metaclass197075%_
                            _%type-id196972%_
                            _%type-name196973%_
                            _%type-flags197119%_
                            _%type-super196974%_
                            _%field-info197015%_
                            _%precedence-list197127%_
                            _%slot-vector196976%_
                            _%slot-table196979%_
                            _%properties196977%_
                            _%constructor196978%_
                            _%methods196980%_
                            '#f
                            '#f
                            '#f)))
                      (if (##structure-instance-of? _%val197129%_ 'class)
                          _%val197129%_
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
                               _%val197129%_))
                            '#!void)))
                    (##structure
                     class::t
                     _%type-id196972%_
                     _%type-name196973%_
                     _%type-flags197119%_
                     _%type-super196974%_
                     _%field-info197015%_
                     _%precedence-list197127%_
                     _%slot-vector196976%_
                     _%slot-table196979%_
                     _%properties196977%_
                     _%constructor196978%_
                     _%methods196980%_
                     '#f
                     '#f
                     '#f))))
          (for-each
           (lambda (_%super197135%_)
             (__register-subclass! _%super197135%_ _%klass197132%_))
           (let ()
             (##fast-call
              agetq__case1
              'direct-supers:
              _%properties196977%_
              '())))
          _%klass197132%_))))
  (define __register-subclass!
    (lambda (_%parent196939%_ _%klass196940%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again196944%_ ((_%spin196947%_ '0))
          (if (##fx= (##vector-cas! __class-type-properties-lock '0 '1 '0) '0)
              (##vector-set! __class-type-properties-lock '1 (current-thread))
              (if (##fx< _%spin196947%_ '10)
                  (let ()
                    (##thread-yield!)
                    (let ((__tmp199535 (##fx+ _%spin196947%_ '1)))
                      (declare (not safe))
                      (_%again196944%_ __tmp199535)))
                  (let ((_%owner196953%_
                         (##vector-ref __class-type-properties-lock '1)))
                    (if (eq? _%owner196953%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner196953%_)
                            (let ()
                              (##thread-yield!)
                              (let ()
                                (declare (not safe))
                                (_%again196944%_ '0)))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r196967%_
             (let* ((_%props196959%_
                     (##unchecked-structure-ref _%parent196939%_ '9 '#f '#f))
                    (_%$e196961%_ (assq 'subclasses: _%props196959%_)))
               (if _%$e196961%_
                   (let ((_%entry196964%_ _%$e196961%_))
                     (##set-cdr!
                      _%entry196964%_
                      (cons _%klass196940%_ (##cdr _%entry196964%_))))
                   (##unchecked-structure-set!
                    _%parent196939%_
                    (cons (cons 'subclasses: (cons _%klass196940%_ '()))
                          _%props196959%_)
                    '9
                    '#f
                    '#f)))))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! __class-type-properties-lock '1 '#f)
            (##vector-cas! __class-type-properties-lock '0 '0 '1)))
        _%$r196967%_)))
  (define class-type-id
    (lambda (_%klass196937%_)
      (##structure-ref _%klass196937%_ '1 class::t 'id)))
  (define &class-type-id
    (lambda (_%klass196935%_)
      (##unchecked-structure-ref _%klass196935%_ '1 class::t 'id)))
  (define class-type-id-set!
    (lambda (_%klass196932%_ _%val196933%_)
      (##structure-set! _%klass196932%_ _%val196933%_ '1 class::t 'id)))
  (define &class-type-id-set!
    (lambda (_%klass196927%_ _%val196929%_)
      (##unchecked-structure-set!
       _%klass196927%_
       _%val196929%_
       '1
       class::t
       'id)))
  (define class-type-name
    (lambda (_%klass196925%_)
      (##structure-ref _%klass196925%_ '2 class::t 'name)))
  (define &class-type-name
    (lambda (_%klass196923%_)
      (##unchecked-structure-ref _%klass196923%_ '2 class::t 'name)))
  (define class-type-name-set!
    (lambda (_%klass196920%_ _%val196921%_)
      (##structure-set! _%klass196920%_ _%val196921%_ '2 class::t 'name)))
  (define &class-type-name-set!
    (lambda (_%klass196915%_ _%val196917%_)
      (##unchecked-structure-set!
       _%klass196915%_
       _%val196917%_
       '2
       class::t
       'name)))
  (define class-type-flags
    (lambda (_%klass196913%_)
      (##structure-ref _%klass196913%_ '3 class::t 'flags)))
  (define &class-type-flags
    (lambda (_%klass196911%_)
      (##unchecked-structure-ref _%klass196911%_ '3 class::t 'flags)))
  (define class-type-flags-set!
    (lambda (_%klass196908%_ _%val196909%_)
      (##structure-set! _%klass196908%_ _%val196909%_ '3 class::t 'flags)))
  (define &class-type-flags-set!
    (lambda (_%klass196903%_ _%val196905%_)
      (##unchecked-structure-set!
       _%klass196903%_
       _%val196905%_
       '3
       class::t
       'flags)))
  (define class-type-super
    (lambda (_%klass196901%_)
      (##structure-ref _%klass196901%_ '4 class::t 'super)))
  (define &class-type-super
    (lambda (_%klass196899%_)
      (##unchecked-structure-ref _%klass196899%_ '4 class::t 'super)))
  (define class-type-super-set!
    (lambda (_%klass196896%_ _%val196897%_)
      (##structure-set! _%klass196896%_ _%val196897%_ '4 class::t 'super)))
  (define &class-type-super-set!
    (lambda (_%klass196891%_ _%val196893%_)
      (##unchecked-structure-set!
       _%klass196891%_
       _%val196893%_
       '4
       class::t
       'super)))
  (define class-type-fields
    (lambda (_%klass196889%_)
      (##structure-ref _%klass196889%_ '5 class::t 'fields)))
  (define &class-type-fields
    (lambda (_%klass196887%_)
      (##unchecked-structure-ref _%klass196887%_ '5 class::t 'fields)))
  (define class-type-fields-set!
    (lambda (_%klass196884%_ _%val196885%_)
      (##structure-set! _%klass196884%_ _%val196885%_ '5 class::t 'fields)))
  (define &class-type-fields-set!
    (lambda (_%klass196879%_ _%val196881%_)
      (##unchecked-structure-set!
       _%klass196879%_
       _%val196881%_
       '5
       class::t
       'fields)))
  (define class-type-precedence-list
    (lambda (_%klass196877%_)
      (##structure-ref _%klass196877%_ '6 class::t 'precedence-list)))
  (define &class-type-precedence-list
    (lambda (_%klass196875%_)
      (##unchecked-structure-ref
       _%klass196875%_
       '6
       class::t
       'precedence-list)))
  (define class-type-precedence-list-set!
    (lambda (_%klass196872%_ _%val196873%_)
      (##structure-set!
       _%klass196872%_
       _%val196873%_
       '6
       class::t
       'precedence-list)))
  (define &class-type-precedence-list-set!
    (lambda (_%klass196867%_ _%val196869%_)
      (##unchecked-structure-set!
       _%klass196867%_
       _%val196869%_
       '6
       class::t
       'precedence-list)))
  (define class-type-slot-vector
    (lambda (_%klass196865%_)
      (##structure-ref _%klass196865%_ '7 class::t 'slot-vector)))
  (define &class-type-slot-vector
    (lambda (_%klass196863%_)
      (##unchecked-structure-ref _%klass196863%_ '7 class::t 'slot-vector)))
  (define class-type-slot-vector-set!
    (lambda (_%klass196860%_ _%val196861%_)
      (##structure-set!
       _%klass196860%_
       _%val196861%_
       '7
       class::t
       'slot-vector)))
  (define &class-type-slot-vector-set!
    (lambda (_%klass196855%_ _%val196857%_)
      (##unchecked-structure-set!
       _%klass196855%_
       _%val196857%_
       '7
       class::t
       'slot-vector)))
  (define class-type-slot-table
    (lambda (_%klass196853%_)
      (##structure-ref _%klass196853%_ '8 class::t 'slot-table)))
  (define &class-type-slot-table
    (lambda (_%klass196851%_)
      (##unchecked-structure-ref _%klass196851%_ '8 class::t 'slot-table)))
  (define class-type-slot-table-set!
    (lambda (_%klass196848%_ _%val196849%_)
      (##structure-set!
       _%klass196848%_
       _%val196849%_
       '8
       class::t
       'slot-table)))
  (define &class-type-slot-table-set!
    (lambda (_%klass196843%_ _%val196845%_)
      (##unchecked-structure-set!
       _%klass196843%_
       _%val196845%_
       '8
       class::t
       'slot-table)))
  (define class-type-properties
    (lambda (_%klass196841%_)
      (##structure-ref _%klass196841%_ '9 class::t 'properties)))
  (define &class-type-properties
    (lambda (_%klass196839%_)
      (##unchecked-structure-ref _%klass196839%_ '9 class::t 'properties)))
  (define class-type-properties-set!
    (lambda (_%klass196836%_ _%val196837%_)
      (##structure-set!
       _%klass196836%_
       _%val196837%_
       '9
       class::t
       'properties)))
  (define &class-type-properties-set!
    (lambda (_%klass196831%_ _%val196833%_)
      (##unchecked-structure-set!
       _%klass196831%_
       _%val196833%_
       '9
       class::t
       'properties)))
  (define class-type-constructor
    (lambda (_%klass196829%_)
      (##structure-ref _%klass196829%_ '10 class::t 'constructor)))
  (define &class-type-constructor
    (lambda (_%klass196827%_)
      (##unchecked-structure-ref _%klass196827%_ '10 class::t 'constructor)))
  (define class-type-constructor-set!
    (lambda (_%klass196824%_ _%val196825%_)
      (##structure-set!
       _%klass196824%_
       _%val196825%_
       '10
       class::t
       'constructor)))
  (define &class-type-constructor-set!
    (lambda (_%klass196819%_ _%val196821%_)
      (##unchecked-structure-set!
       _%klass196819%_
       _%val196821%_
       '10
       class::t
       'constructor)))
  (define class-type-methods
    (lambda (_%klass196817%_)
      (##structure-ref _%klass196817%_ '11 class::t 'methods)))
  (define &class-type-methods
    (lambda (_%klass196815%_)
      (##unchecked-structure-ref _%klass196815%_ '11 class::t 'methods)))
  (define class-type-methods-set!
    (lambda (_%klass196812%_ _%val196813%_)
      (##structure-set! _%klass196812%_ _%val196813%_ '11 class::t 'methods)))
  (define &class-type-methods-set!
    (lambda (_%klass196807%_ _%val196809%_)
      (##unchecked-structure-set!
       _%klass196807%_
       _%val196809%_
       '11
       class::t
       'methods)))
  (define class-type-specializer
    (lambda (_%klass196805%_)
      (##structure-ref _%klass196805%_ '12 class::t 'specializer)))
  (define &class-type-specializer
    (lambda (_%klass196803%_)
      (##unchecked-structure-ref _%klass196803%_ '12 class::t 'specializer)))
  (define class-type-specializer-set!
    (lambda (_%klass196800%_ _%val196801%_)
      (##structure-set!
       _%klass196800%_
       _%val196801%_
       '12
       class::t
       'specializer)))
  (define &class-type-specializer-set!
    (lambda (_%klass196795%_ _%val196797%_)
      (##unchecked-structure-set!
       _%klass196795%_
       _%val196797%_
       '12
       class::t
       'specializer)))
  (define class-type-interface
    (lambda (_%klass196793%_)
      (##structure-ref _%klass196793%_ '13 class::t 'interface)))
  (define &class-type-interface
    (lambda (_%klass196791%_)
      (##unchecked-structure-ref _%klass196791%_ '13 class::t 'interface)))
  (define class-type-interface-set!
    (lambda (_%klass196788%_ _%val196789%_)
      (##structure-set!
       _%klass196788%_
       _%val196789%_
       '13
       class::t
       'interface)))
  (define &class-type-interface-set!
    (lambda (_%klass196783%_ _%val196785%_)
      (##unchecked-structure-set!
       _%klass196783%_
       _%val196785%_
       '13
       class::t
       'interface)))
  (define class-type-initializer
    (lambda (_%klass196781%_)
      (##structure-ref _%klass196781%_ '14 class::t 'initializer)))
  (define &class-type-initializer
    (lambda (_%klass196779%_)
      (##unchecked-structure-ref _%klass196779%_ '14 class::t 'initializer)))
  (define class-type-initializer-set!
    (lambda (_%klass196776%_ _%val196777%_)
      (##structure-set!
       _%klass196776%_
       _%val196777%_
       '14
       class::t
       'initializer)))
  (define &class-type-initializer-set!
    (lambda (_%klass196771%_ _%val196773%_)
      (##unchecked-structure-set!
       _%klass196771%_
       _%val196773%_
       '14
       class::t
       'initializer)))
  (define type-field-list
    (lambda (_%type196651%_)
      (letrec ((_%__fields->list196658%_
                (lambda (_%fields196721%_)
                  (let* ((_%fields196730%_ _%fields196721%_)
                         (_%fields-len196742%_
                          (##vector-length _%fields196730%_)))
                    (let _%loop196744%_ ((_%i196746%_ '0) (_%r196747%_ '()))
                      (let ((_%i196759%_ _%i196746%_))
                        (if (##fx< _%i196759%_ _%fields-len196742%_)
                            (let ((__tmp199537 (##fx+ _%i196759%_ '3))
                                  (__tmp199536
                                   (cons (vector-ref
                                          _%fields196730%_
                                          _%i196759%_)
                                         _%r196747%_)))
                              (declare (not safe))
                              (_%loop196744%_ __tmp199537 __tmp199536))
                            (reverse! _%r196747%_)))))))
               (_%fields->list196659%_
                (lambda (_%fields196700%_)
                  (let ((_%fields196709%_ _%fields196700%_))
                    (declare (not safe))
                    (_%__fields->list196658%_ _%fields196709%_)))))
        (let _%loop196661%_ ((_%type196663%_ _%type196651%_))
          (if (##type? _%type196663%_)
              (if (eq? _%type196663%_ ##type-type)
                  '()
                  (let ((_%$e196667%_ (##type-super _%type196663%_)))
                    (if _%$e196667%_
                        (let ((_%super196670%_ _%$e196667%_))
                          (append (let ()
                                    (declare (not safe))
                                    (_%loop196661%_ _%super196670%_))
                                  (let* ((_%fields196672%_
                                          (##type-fields _%type196663%_))
                                         (_%fields196676%_ _%fields196672%_))
                                    (declare (not safe))
                                    (_%__fields->list196658%_
                                     _%fields196676%_))))
                        (let* ((_%fields196688%_
                                (##type-fields _%type196663%_))
                               (_%fields196692%_ _%fields196688%_))
                          (declare (not safe))
                          (_%__fields->list196658%_ _%fields196692%_)))))
              '())))))
  (define __class-type-field-list
    (lambda (_%klass196606%_)
      (let ((_%klass196615%_ _%klass196606%_))
        (letrec ((_%get-fields!196627%_
                  (lambda (_%klass196642%_ _%type196643%_)
                    (let ((_%fields196645%_ (type-field-list _%type196643%_)))
                      (##structure-set!
                       _%klass196642%_
                       (cons (cons 'fields: _%fields196645%_)
                             (##structure-ref _%klass196642%_ '9 class::t '#f))
                       '9
                       class::t
                       '#f)
                      _%fields196645%_))))
          (let* ((_%props196629%_
                  (##unchecked-structure-ref _%klass196615%_ '9 '#f '#f))
                 (_%$e196631%_
                  (let () (##fast-call agetq__0 'fields: _%props196629%_))))
            (if _%$e196631%_
                _%$e196631%_
                (let ((_%$e196634%_
                       (let ()
                         (##fast-call
                          agetq__0
                          'system-type:
                          _%props196629%_))))
                  (if _%$e196634%_
                      (let ()
                        (declare (not safe))
                        (_%get-fields!196627%_ _%klass196615%_ _%$e196634%_))
                      (let ()
                        (declare (not safe))
                        (_%get-fields!196627%_
                         _%klass196615%_
                         _%klass196615%_))))))))))
  (define class-type-field-list
    (lambda (_%klass196582%_)
      (let ((_%klass196594%_
             (let ((_%val196591%_ _%klass196582%_))
               (if (##structure-instance-of? _%val196591%_ 'class)
                   _%val196591%_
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
                        _%val196591%_))
                     '#!void)))))
        (__class-type-field-list _%klass196594%_))))
  (define __class-type-slot-list
    (lambda (_%klass196561%_)
      (let ((_%klass196570%_ _%klass196561%_))
        (vector->list
         (##unchecked-structure-ref _%klass196570%_ '7 '#f '#f)
         '1))))
  (define class-type-slot-list
    (lambda (_%klass196537%_)
      (let ((_%klass196549%_
             (let ((_%val196546%_ _%klass196537%_))
               (if (##structure-instance-of? _%val196546%_ 'class)
                   _%val196546%_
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
                        _%val196546%_))
                     '#!void)))))
        (__class-type-slot-list _%klass196549%_))))
  (define __class-type-field-count
    (lambda (_%klass196516%_)
      (let ((_%klass196525%_ _%klass196516%_))
        (##fx- (##vector-length
                (##unchecked-structure-ref _%klass196525%_ '7 '#f '#f))
               '1))))
  (define class-type-field-count
    (lambda (_%klass196492%_)
      (let ((_%klass196504%_
             (let ((_%val196501%_ _%klass196492%_))
               (if (##structure-instance-of? _%val196501%_ 'class)
                   _%val196501%_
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
                        _%val196501%_))
                     '#!void)))))
        (__class-type-field-count _%klass196504%_))))
  (define __class-type-seal!
    (lambda (_%klass196449%_)
      (let ((_%klass196458%_ _%klass196449%_))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again196472%_ ((_%spin196475%_ '0))
            (if (##fx= (##vector-cas! __class-type-properties-lock '0 '1 '0)
                       '0)
                (##vector-set!
                 __class-type-properties-lock
                 '1
                 (current-thread))
                (if (##fx< _%spin196475%_ '10)
                    (let ()
                      (##thread-yield!)
                      (let ((__tmp199538 (##fx+ _%spin196475%_ '1)))
                        (declare (not safe))
                        (_%again196472%_ __tmp199538)))
                    (let ((_%owner196481%_
                           (##vector-ref __class-type-properties-lock '1)))
                      (if (eq? _%owner196481%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner196481%_)
                              (let ()
                                (##thread-yield!)
                                (let ()
                                  (declare (not safe))
                                  (_%again196472%_ '0)))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r196487%_
               (begin
                 (##unchecked-structure-set!
                  _%klass196458%_
                  (##fxior class-type-flag-sealed
                           (##type-flags _%klass196458%_))
                  '3
                  class::t
                  class-type-seal!)
                 (##unchecked-structure-set!
                  _%klass196458%_
                  '#f
                  '14
                  '#f
                  '#f))))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! __class-type-properties-lock '1 '#f)
              (##vector-cas! __class-type-properties-lock '0 '0 '1)))
          _%$r196487%_)
        '#!void)))
  (define class-type-seal!
    (lambda (_%klass196425%_)
      (let ((_%klass196437%_
             (let ((_%val196434%_ _%klass196425%_))
               (if (##structure-instance-of? _%val196434%_ 'class)
                   _%val196434%_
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
                        _%val196434%_))
                     '#!void)))))
        (__class-type-seal! _%klass196437%_))))
  (define __class-type-properties-lock (vector '0 '#f))
  (define __class-type-properties-put!
    (lambda (_%klass196375%_ _%key196376%_ _%val196377%_)
      (let* ((_%klass196386%_ _%klass196375%_) (_%key196391%_ _%key196376%_))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again196403%_ ((_%spin196406%_ '0))
            (if (##fx= (##vector-cas! __class-type-properties-lock '0 '1 '0)
                       '0)
                (##vector-set!
                 __class-type-properties-lock
                 '1
                 (current-thread))
                (if (##fx< _%spin196406%_ '10)
                    (let ()
                      (##thread-yield!)
                      (let ((__tmp199539 (##fx+ _%spin196406%_ '1)))
                        (declare (not safe))
                        (_%again196403%_ __tmp199539)))
                    (let ((_%owner196412%_
                           (##vector-ref __class-type-properties-lock '1)))
                      (if (eq? _%owner196412%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner196412%_)
                              (let ()
                                (##thread-yield!)
                                (let ()
                                  (declare (not safe))
                                  (_%again196403%_ '0)))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r196420%_
               (let ((_%props196418%_
                      (##unchecked-structure-ref _%klass196386%_ '9 '#f '#f)))
                 (if (assq _%key196391%_ _%props196418%_)
                     '#!void
                     (##unchecked-structure-set!
                      _%klass196386%_
                      (cons (cons _%key196391%_ _%val196377%_) _%props196418%_)
                      '9
                      '#f
                      '#f)))))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! __class-type-properties-lock '1 '#f)
              (##vector-cas! __class-type-properties-lock '0 '0 '1)))
          _%$r196420%_))))
  (define class-type-properties-put!
    (lambda (_%klass196343%_ _%key196344%_ _%val196345%_)
      (let* ((_%klass196357%_
              (let ((_%val196354%_ _%klass196343%_))
                (if (##structure-instance-of? _%val196354%_ 'class)
                    _%val196354%_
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
                         _%val196354%_))
                      '#!void))))
             (_%key196365%_
              (let ((_%val196362%_ _%key196344%_))
                (if (keyword? _%val196362%_)
                    _%val196362%_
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
                         _%val196362%_))
                      '#!void)))))
        (__class-type-properties-put!
         _%klass196357%_
         _%key196365%_
         _%val196345%_))))
  (define __class-type-printable-slots
    (lambda (_%klass196207%_)
      (let ((_%klass196216%_ _%klass196207%_))
        (letrec ((_%get-field-vector196228%_
                  (lambda (_%type196327%_)
                    (let _%loop196329%_ ((_%type196331%_ _%type196327%_))
                      (let* ((_%fields196333%_ (##type-fields _%type196331%_))
                             (_%$e196335%_ (##type-super _%type196331%_)))
                        (if _%$e196335%_
                            (let* ((_%super196338%_ _%$e196335%_)
                                   (_%super-fields196340%_
                                    (let ()
                                      (declare (not safe))
                                      (_%loop196329%_ _%super196338%_))))
                              (vector-append
                               _%super-fields196340%_
                               _%fields196333%_))
                            _%fields196333%_)))))
                 (_%get-printable-slot-alist196229%_
                  (lambda (_%type196281%_)
                    (let* ((_%fields196283%_
                            (let ()
                              (declare (not safe))
                              (_%get-field-vector196228%_ _%type196281%_)))
                           (_%count196285%_ (vector-length _%fields196283%_)))
                      (let _%loop196288%_ ((_%i196290%_ '0)
                                           (_%offset196291%_ '1)
                                           (_%r196292%_ '()))
                        (let* ((_%i196306%_ _%i196290%_)
                               (_%offset196311%_ _%offset196291%_))
                          (if (##fx< _%i196306%_ _%count196285%_)
                              (let ((_%slot-name196321%_
                                     (vector-ref _%fields196283%_ _%i196306%_))
                                    (_%slot-flags196322%_
                                     (vector-ref
                                      _%fields196283%_
                                      (##fx+ _%i196306%_ '1)))
                                    (_%next-i196323%_ (##fx+ _%i196306%_ '3)))
                                (if (##fx= (fxand _%slot-flags196322%_ '1) '0)
                                    (let ((__tmp199541
                                           (##fx+ _%offset196311%_ '1))
                                          (__tmp199540
                                           (cons (cons _%slot-name196321%_
                                                       _%offset196311%_)
                                                 _%r196292%_)))
                                      (declare (not safe))
                                      (_%loop196288%_
                                       _%next-i196323%_
                                       __tmp199541
                                       __tmp199540))
                                    (let ((__tmp199542
                                           (##fx+ _%offset196311%_ '1)))
                                      (declare (not safe))
                                      (_%loop196288%_
                                       _%next-i196323%_
                                       __tmp199542
                                       _%r196292%_))))
                              (reverse! _%r196292%_)))))))
                 (_%get-printable-slots!196230%_
                  (lambda (_%klass196245%_ _%type196246%_)
                    (let ((_%printable196248%_
                           (let ()
                             (declare (not safe))
                             (_%get-printable-slot-alist196229%_
                              _%type196246%_))))
                      (let* ((_%klass196250%_ _%klass196245%_)
                             (_%key196253%_ 'printable-slots:)
                             (_%val196256%_ _%printable196248%_)
                             (_%klass196263%_
                              (let ((_%val196260%_ _%klass196250%_))
                                (if (##structure-instance-of?
                                     _%val196260%_
                                     'class)
                                    _%val196260%_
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
                                         _%val196260%_))
                                      '#!void))))
                             (_%key196277%_
                              (let ((_%val196274%_ _%key196253%_))
                                _%val196274%_)))
                        (__class-type-properties-put!
                         _%klass196263%_
                         _%key196277%_
                         _%val196256%_))
                      _%printable196248%_))))
          (let* ((_%props196232%_
                  (##unchecked-structure-ref _%klass196216%_ '9 '#f '#f))
                 (_%$e196234%_
                  (let ()
                    (##fast-call agetq__0 'printable-slots: _%props196232%_))))
            (if _%$e196234%_
                _%$e196234%_
                (let ((_%$e196237%_
                       (let ()
                         (##fast-call
                          agetq__0
                          'system-type:
                          _%props196232%_))))
                  (if _%$e196237%_
                      (let ()
                        (declare (not safe))
                        (_%get-printable-slots!196230%_
                         _%klass196216%_
                         _%$e196237%_))
                      (let ()
                        (declare (not safe))
                        (_%get-printable-slots!196230%_
                         _%klass196216%_
                         _%klass196216%_))))))))))
  (define class-type-printable-slots
    (lambda (_%klass196183%_)
      (let ((_%klass196195%_
             (let ((_%val196192%_ _%klass196183%_))
               (if (##structure-instance-of? _%val196192%_ 'class)
                   _%val196192%_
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
                        _%val196192%_))
                     '#!void)))))
        (__class-type-printable-slots _%klass196195%_))))
  (define __substruct?
    (lambda (_%maybe-sub-struct196148%_ _%maybe-super-struct196149%_)
      (let* ((_%maybe-sub-struct196158%_ _%maybe-sub-struct196148%_)
             (_%maybe-super-struct196163%_ _%maybe-super-struct196149%_)
             (_%maybe-super-struct-id196173%_
              (##type-id _%maybe-super-struct196163%_)))
        (let _%lp196175%_ ((_%super-struct196177%_ _%maybe-sub-struct196158%_))
          (if _%super-struct196177%_
              (if (eq? _%maybe-super-struct-id196173%_
                       (##type-id _%super-struct196177%_))
                  '#t
                  (let ((__tmp199543 (##type-super _%super-struct196177%_)))
                    (declare (not safe))
                    (_%lp196175%_ __tmp199543)))
              '#f)))))
  (define substruct?
    (lambda (_%maybe-sub-struct196117%_ _%maybe-super-struct196118%_)
      (let* ((_%maybe-sub-struct196130%_
              (let ((_%val196127%_ _%maybe-sub-struct196117%_))
                (if (##structure-instance-of? _%val196127%_ 'class)
                    _%val196127%_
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
                         _%val196127%_))
                      '#!void))))
             (_%maybe-super-struct196138%_
              (let ((_%val196135%_ _%maybe-super-struct196118%_))
                (if (##structure-instance-of? _%val196135%_ 'class)
                    _%val196135%_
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
                         _%val196135%_))
                      '#!void)))))
        (__substruct?
         _%maybe-sub-struct196130%_
         _%maybe-super-struct196138%_))))
  (define base-struct/1
    (lambda (_%klass196097%_)
      (if (##structure-instance-of? _%klass196097%_ 'class)
          (if (let* ((_%klass196100%_ _%klass196097%_)
                     (_%klass196107%_
                      (let ((_%val196104%_ _%klass196100%_)) _%val196104%_)))
                (__class-type-struct? _%klass196107%_))
              _%klass196097%_
              (##type-super _%klass196097%_))
          (if _%klass196097%_
              (error '"not a class or false" _%klass196097%_)
              '#f))))
  (define base-struct/2
    (lambda (_%klass1196032%_ _%klass2196033%_)
      (let ((_%s1196035%_ (base-struct/1 _%klass1196032%_))
            (_%s2196036%_ (base-struct/1 _%klass2196033%_)))
        (if (or (not _%s1196035%_)
                (and _%s2196036%_
                     (let* ((_%maybe-sub-struct196041%_ _%s1196035%_)
                            (_%maybe-super-struct196044%_ _%s2196036%_)
                            (_%maybe-sub-struct196051%_
                             (let ((_%val196048%_ _%maybe-sub-struct196041%_))
                               (if (##structure-instance-of?
                                    _%val196048%_
                                    'class)
                                   _%val196048%_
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
                                        _%val196048%_))
                                     '#!void))))
                            (_%maybe-super-struct196063%_
                             (let ((_%val196060%_
                                    _%maybe-super-struct196044%_))
                               (if (##structure-instance-of?
                                    _%val196060%_
                                    'class)
                                   _%val196060%_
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
                                        _%val196060%_))
                                     '#!void)))))
                       (__substruct?
                        _%maybe-sub-struct196051%_
                        _%maybe-super-struct196063%_))))
            _%s2196036%_
            (if (or (not _%s2196036%_)
                    (and _%s1196035%_
                         (let* ((_%maybe-sub-struct196071%_ _%s2196036%_)
                                (_%maybe-super-struct196074%_ _%s1196035%_)
                                (_%maybe-sub-struct196081%_
                                 (let ((_%val196078%_
                                        _%maybe-sub-struct196071%_))
                                   (if (##structure-instance-of?
                                        _%val196078%_
                                        'class)
                                       _%val196078%_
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
                                            _%val196078%_))
                                         '#!void))))
                                (_%maybe-super-struct196091%_
                                 (let ((_%val196088%_
                                        _%maybe-super-struct196074%_))
                                   (if (##structure-instance-of?
                                        _%val196088%_
                                        'class)
                                       _%val196088%_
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
                                            _%val196088%_))
                                         '#!void)))))
                           (__substruct?
                            _%maybe-sub-struct196081%_
                            _%maybe-super-struct196091%_))))
                _%s1196035%_
                (error '"bad mixin: incompatible struct bases"
                       _%klass1196032%_
                       _%klass2196033%_
                       _%s1196035%_
                       _%s2196036%_))))))
  (define base-struct/list
    (lambda (_%all-supers195887%_)
      (let* ((_%$%all-supers195888195913%_ _%all-supers195887%_)
             (_%$%E195893195917%_
              (lambda ()
                (error '"No clause matching"
                       _%$%all-supers195888195913%_
                       '([])
                       '([x])
                       '([x y])
                       '([x y ...]))
                '#!void)))
        (let ((_%$%K195911196029%_ (lambda () '#f))
              (_%$%K195908196015%_
               (lambda (_%x196013%_) (base-struct/1 _%x196013%_)))
              (_%$%K195903195992%_
               (lambda (_%y195989%_ _%x195990%_)
                 (base-struct/2 _%x195990%_ _%y195989%_)))
              (_%$%K195894195954%_
               (lambda (_%y195921%_ _%x195922%_)
                 (let* ((_%f195942%_ base-struct/2)
                        (_%iv195945%_ _%x195922%_)
                        (_%lst195948%_ _%y195921%_))
                   (##fast-call
                    __foldr__case0
                    _%f195942%_
                    _%iv195945%_
                    _%lst195948%_)))))
          (let* ((_%__match199371199372%_
                  (lambda (_%$%hd195895195957%_ _%$%tl195896195959%_)
                    (let ((_%x195962%_ _%$%hd195895195957%_))
                      (letrec ((_%$%splice-rest195898195964%_
                                (lambda (_%$%rest195902195971%_ _%y195973%_)
                                  (if (null? _%$%rest195902195971%_)
                                      (let ()
                                        (declare (not safe))
                                        (_%$%K195894195954%_
                                         _%y195973%_
                                         _%x195962%_))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%E195893195917%_)))))
                               (_%$%splice-try195900195966%_
                                (lambda (_%$%hd195901195975%_
                                         _%$%rest195902195977%_
                                         _%$%y195897195978%_)
                                  (let ((_%y195980%_ _%$%hd195901195975%_))
                                    (let ((__tmp199545
                                           (##cdr _%$%rest195902195977%_))
                                          (__tmp199544
                                           (cons _%y195980%_
                                                 _%$%y195897195978%_)))
                                      (declare (not safe))
                                      (_%$%splice-loop195899195968%_
                                       __tmp199545
                                       __tmp199544)))))
                               (_%$%splice-loop195899195968%_
                                (lambda (_%$%rest195902195982%_
                                         _%$%y195897195983%_)
                                  (if (pair? _%$%rest195902195982%_)
                                      (let ((__tmp199546
                                             (##car _%$%rest195902195982%_)))
                                        (declare (not safe))
                                        (_%$%splice-try195900195966%_
                                         __tmp199546
                                         _%$%rest195902195982%_
                                         _%$%y195897195983%_))
                                      (let ((__tmp199547
                                             (reverse _%$%y195897195983%_)))
                                        (declare (not safe))
                                        (_%$%splice-rest195898195964%_
                                         _%$%rest195902195982%_
                                         __tmp199547))))))
                        (let ()
                          (declare (not safe))
                          (_%$%splice-loop195899195968%_
                           _%$%tl195896195959%_
                           '()))))))
                 (_%$%try-match195890196025%_
                  (lambda ()
                    (if (pair? _%$%all-supers195888195913%_)
                        (let ((_%$%tl195910196020%_
                               (##cdr _%$%all-supers195888195913%_))
                              (_%$%hd195909196018%_
                               (##car _%$%all-supers195888195913%_)))
                          (if (null? _%$%tl195910196020%_)
                              (let ((_%x196023%_ _%$%hd195909196018%_))
                                (base-struct/1 _%x196023%_))
                              (if (pair? _%$%tl195910196020%_)
                                  (let ((_%$%tl195907196004%_
                                         (##cdr _%$%tl195910196020%_))
                                        (_%$%hd195906196002%_
                                         (##car _%$%tl195910196020%_)))
                                    (if (null? _%$%tl195907196004%_)
                                        (let ((_%x196000%_
                                               _%$%hd195909196018%_)
                                              (_%y196007%_
                                               _%$%hd195906196002%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K195903195992%_
                                             _%y196007%_
                                             _%x196000%_)))
                                        (_%__match199371199372%_
                                         _%$%hd195909196018%_
                                         _%$%tl195910196020%_)))
                                  (_%__match199371199372%_
                                   _%$%hd195909196018%_
                                   _%$%tl195910196020%_))))
                        (let () (declare (not safe)) (_%$%E195893195917%_))))))
            (if (null? _%$%all-supers195888195913%_)
                (let () (declare (not safe)) (_%$%K195911196029%_))
                (let ()
                  (declare (not safe))
                  (_%$%try-match195890196025%_))))))))
  (define base-struct
    (lambda _%all-supers195885%_ (base-struct/list _%all-supers195885%_)))
  (define find-super-constructor
    (lambda (_%super195836%_)
      (let _%lp195838%_ ((_%rest195840%_ _%super195836%_)
                         (_%constructor195841%_ '#f))
        (let* ((_%$%rest195842195850%_ _%rest195840%_)
               (_%$%else195844195858%_ (lambda () _%constructor195841%_))
               (_%$%K195846195873%_
                (lambda (_%rest195861%_ _%hd195862%_)
                  (let ((_%$e195864%_
                         (##unchecked-structure-ref _%hd195862%_ '10 '#f '#f)))
                    (if _%$e195864%_
                        (let ((_%xconstructor195867%_ _%$e195864%_))
                          (if (or (not _%constructor195841%_)
                                  (eq? _%constructor195841%_
                                       _%xconstructor195867%_))
                              (let ()
                                (declare (not safe))
                                (_%lp195838%_
                                 _%rest195861%_
                                 _%xconstructor195867%_))
                              (error '"conflicting implicit constructors"
                                     _%constructor195841%_
                                     _%xconstructor195867%_)))
                        (let ()
                          (declare (not safe))
                          (_%lp195838%_
                           _%rest195861%_
                           _%constructor195841%_)))))))
          (if (pair? _%$%rest195842195850%_)
              (let ((_%$%hd195847195876%_ (##car _%$%rest195842195850%_))
                    (_%$%tl195848195878%_ (##cdr _%$%rest195842195850%_)))
                (let* ((_%hd195881%_ _%$%hd195847195876%_)
                       (_%rest195883%_ _%$%tl195848195878%_))
                  (declare (not safe))
                  (_%$%K195846195873%_ _%rest195883%_ _%hd195881%_)))
              (let () (declare (not safe)) (_%$%else195844195858%_)))))))
  (define compute-class-slots
    (lambda (_%class-precedence-list195828%_ _%direct-slots195829%_)
      (let ((__tmp199549
             (lambda (_%mixin195831%_)
               (let ((__tmp199550
                      (##unchecked-structure-ref _%mixin195831%_ '9 '#f '#f)))
                 (##fast-call agetq__case1 'direct-slots: __tmp199550 '()))))
            (__tmp199548
             (lambda (_%slot-list195833%_ _%slot-table195834%_)
               (values (list->vector _%slot-list195833%_)
                       _%slot-table195834%_))))
        (##fast-call
         c4-compute-class-slots
         _%class-precedence-list195828%_
         _%direct-slots195829%_
         __tmp199549
         __tmp199548))))
  (define @contract-make-class-type-constructor-1
    (lambda (_%id195798%_
             _%name195799%_
             _%direct-supers195800%_
             _%direct-slots195801%_
             _%properties195802%_
             _%constructor195803%_)
      (let* ((_%id195805%_ _%id195798%_)
             (_%name195809%_ _%name195799%_)
             (_%direct-supers195812%_ _%direct-supers195800%_)
             (_%direct-slots195815%_ _%direct-slots195801%_)
             (_%properties195818%_ _%properties195802%_)
             (_%$e195825%_ (not _%constructor195803%_)))
        (if _%$e195825%_ _%$e195825%_ (symbol? _%constructor195803%_)))))
  (define __make-class-type
    (lambda (_%id195565%_
             _%name195566%_
             _%direct-supers195567%_
             _%direct-slots195568%_
             _%properties195569%_
             _%constructor195570%_)
      (let* ((_%id195579%_ _%id195565%_)
             (_%name195584%_ _%name195566%_)
             (_%direct-supers195587%_ _%direct-supers195567%_)
             (_%direct-slots195590%_ _%direct-slots195568%_)
             (_%properties195593%_ _%properties195569%_)
             (_%constructor195596%_ _%constructor195570%_))
        (let ((_%$e195653%_
               (let* ((_%pred195644%_ (lambda (_%$obj195641%_) (not '#t)))
                      (_%lst195647%_ _%direct-supers195587%_))
                 (##fast-call __find _%pred195644%_ _%lst195647%_))))
          (if _%$e195653%_
              (error '"Illegal super class; not a class descriptor"
                     _%$e195653%_)
              (let ((_%$e195673%_
                     (let* ((_%pred195664%_ __class-type-final?)
                            (_%lst195667%_ _%direct-supers195587%_))
                       (##fast-call __find _%pred195664%_ _%lst195667%_))))
                (if _%$e195673%_
                    (error '"Cannot extend final class" _%$e195673%_)
                    '#!void))))
        (let ((_g199551_ (compute-precedence-list _%direct-supers195587%_)))
          (begin
            #!void
            (let ((_%precedence-list195680%_ (##values-ref _g199551_ 0))
                  (_%struct-super195681%_ (##values-ref _g199551_ 1)))
              (let ((_g199552_
                     (compute-class-slots
                      _%precedence-list195680%_
                      _%direct-slots195590%_)))
                (begin
                  (let ((_g199553_
                         (if (##values? _g199552_)
                             (##values-length _g199552_)
                             1)))
                    (if (not (##fx= _g199553_ 2))
                        (error "Context expects 2 values" _g199553_)))
                  (let ((_%slot-vector195683%_ (##values-ref _g199552_ 0))
                        (_%slot-table195684%_ (##values-ref _g199552_ 1)))
                    (let* ((_%properties195686%_
                            (cons (cons 'direct-slots: _%direct-slots195590%_)
                                  (cons (cons 'direct-supers:
                                              _%direct-supers195587%_)
                                        _%properties195593%_)))
                           (_%constructor*195691%_
                            (let ((_%$e195688%_ _%constructor195596%_))
                              (if _%$e195688%_
                                  _%$e195688%_
                                  (find-super-constructor
                                   _%direct-supers195587%_))))
                           (_%precedence-list195795%_
                            (if (or (let ()
                                      (##fast-call
                                       agetq__0
                                       'system:
                                       _%properties195686%_))
                                    (memq object::t _%precedence-list195680%_))
                                _%precedence-list195680%_
                                (let _%loop195696%_ ((_%tail195698%_
                                                      _%precedence-list195680%_)
                                                     (_%head195699%_ '()))
                                  (let* ((_%$%tail195700195708%_
                                          _%tail195698%_)
                                         (_%$%else195702195750%_
                                          (lambda ()
                                            (let* ((_%f195738%_ cons)
                                                   (_%iv195741%_
                                                    (cons object::t
                                                          (cons t::t '())))
                                                   (_%lst195744%_
                                                    _%head195699%_))
                                              (##fast-call
                                               __foldl__case0
                                               _%f195738%_
                                               _%iv195741%_
                                               _%lst195744%_))))
                                         (_%$%K195704195783%_
                                          (lambda (_%rest195753%_ _%hd195754%_)
                                            (if (eq? _%hd195754%_ t::t)
                                                (let* ((_%f195771%_ cons)
                                                       (_%iv195774%_
                                                        (cons object::t
                                                              _%tail195698%_))
                                                       (_%lst195777%_
                                                        _%head195699%_))
                                                  (##fast-call
                                                   __foldl__case0
                                                   _%f195771%_
                                                   _%iv195774%_
                                                   _%lst195777%_))
                                                (let ((__tmp199554
                                                       (cons _%hd195754%_
                                                             _%head195699%_)))
                                                  (declare (not safe))
                                                  (_%loop195696%_
                                                   _%rest195753%_
                                                   __tmp199554))))))
                                    (if (pair? _%$%tail195700195708%_)
                                        (let ((_%$%hd195705195786%_
                                               (##car _%$%tail195700195708%_))
                                              (_%$%tl195706195788%_
                                               (##cdr _%$%tail195700195708%_)))
                                          (let* ((_%hd195791%_
                                                  _%$%hd195705195786%_)
                                                 (_%rest195793%_
                                                  _%$%tl195706195788%_))
                                            (declare (not safe))
                                            (_%$%K195704195783%_
                                             _%rest195793%_
                                             _%hd195791%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else195702195750%_))))))))
                      (make-class-type-descriptor
                       _%id195579%_
                       _%name195584%_
                       _%struct-super195681%_
                       _%precedence-list195795%_
                       _%slot-vector195683%_
                       _%properties195686%_
                       _%constructor*195691%_
                       _%slot-table195684%_
                       '#f)))))))))))
  (define make-class-type
    (lambda (_%id195464%_
             _%name195465%_
             _%direct-supers195466%_
             _%direct-slots195467%_
             _%properties195468%_
             _%constructor195469%_)
      (let* ((_%id195481%_
              (let ((_%val195478%_ _%id195464%_))
                (if (symbol? _%val195478%_)
                    _%val195478%_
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
                         _%val195478%_))
                      '#!void))))
             (_%name195489%_
              (let ((_%val195486%_ _%name195465%_))
                (if (symbol? _%val195486%_)
                    _%val195486%_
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
                         _%val195486%_))
                      '#!void))))
             (_%direct-supers195497%_
              (let ((_%val195492%_ _%direct-supers195466%_))
                (if (let ()
                      (##fast-call list-of?__1 class-type? _%val195492%_))
                    _%val195492%_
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
                         _%val195492%_))
                      '#!void))))
             (_%direct-slots195505%_
              (let ((_%val195500%_ _%direct-slots195467%_))
                (if (let () (##fast-call list-of?__1 symbol? _%val195500%_))
                    _%val195500%_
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
                         _%val195500%_))
                      '#!void))))
             (_%properties195515%_
              (let ((_%val195508%_ _%properties195468%_))
                (if (let ((__tmp199555
                           (lambda (_%val195513%_)
                             (and (pair? _%val195513%_) '#t))))
                      (##fast-call list-of?__1 __tmp199555 _%val195508%_))
                    _%val195508%_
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
                         _%val195508%_))
                      '#!void)))))
        (if (or (not _%constructor195469%_) (symbol? _%constructor195469%_))
            (let ((_%constructor195525%_ _%constructor195469%_))
              (__make-class-type
               _%id195481%_
               _%name195489%_
               _%direct-supers195497%_
               _%direct-slots195505%_
               _%properties195515%_
               _%constructor195525%_))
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
                 _%constructor195469%_))
              '#!void)))))
  (define __class-precedence-list
    (lambda (_%klass195443%_)
      (let ((_%klass195452%_ _%klass195443%_))
        (cons _%klass195452%_
              (##unchecked-structure-ref _%klass195452%_ '6 '#f '#f)))))
  (define class-precedence-list
    (lambda (_%klass195419%_)
      (let ((_%klass195431%_
             (let ((_%val195428%_ _%klass195419%_))
               (if (##structure-instance-of? _%val195428%_ 'class)
                   _%val195428%_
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
                        _%val195428%_))
                     '#!void)))))
        (__class-precedence-list _%klass195431%_))))
  (define compute-precedence-list
    (lambda (_%direct-supers195417%_)
      (let ()
        (##fast-call
         c4-linearize__%
         '#f
         class-precedence-list
         class-type-struct?
         eq?
         ##type-name
         '()
         _%direct-supers195417%_))))
  (define __make-class-predicate
    (lambda (_%klass195332%_)
      (let* ((_%klass195341%_ _%klass195332%_)
             (_%tid195353%_ (##type-id _%klass195341%_)))
        (if (let* ((_%type195355%_ _%klass195341%_)
                   (_%type195362%_
                    (let ((_%val195359%_ _%type195355%_)) _%val195359%_)))
              (__class-type-final? _%type195362%_))
            (lambda (_%$%g195370195372%_)
              (##structure-direct-instance-of?
               _%$%g195370195372%_
               _%tid195353%_))
            (if (let* ((_%klass195375%_ _%klass195341%_)
                       (_%klass195382%_
                        (let ((_%val195379%_ _%klass195375%_)) _%val195379%_)))
                  (__class-type-struct? _%klass195382%_))
                (lambda (_%$%g195388195390%_)
                  (##structure-instance-of? _%$%g195388195390%_ _%tid195353%_))
                (lambda (_%$%g195393195395%_)
                  (let* ((_%klass195398%_ _%klass195341%_)
                         (_%obj195401%_ _%$%g195393195395%_)
                         (_%klass195408%_
                          (let ((_%val195405%_ _%klass195398%_))
                            _%val195405%_)))
                    (__class-instance? _%klass195408%_ _%obj195401%_))))))))
  (define make-class-predicate
    (lambda (_%klass195308%_)
      (let ((_%klass195320%_
             (let ((_%val195317%_ _%klass195308%_))
               (if (##structure-instance-of? _%val195317%_ 'class)
                   _%val195317%_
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
                        _%val195317%_))
                     '#!void)))))
        (__make-class-predicate _%klass195320%_))))
  (define __make-class-slot-accessor
    (lambda (_%klass195244%_ _%slot195245%_)
      (let* ((_%klass195254%_ _%klass195244%_)
             (_%slot195259%_ _%slot195245%_)
             (_%field195269%_
              (let ((__tmp199556
                     (##unchecked-structure-ref _%klass195254%_ '8 '#f '#f)))
                (##fast-call
                 symbolic-table-ref
                 __tmp199556
                 _%slot195259%_
                 '#f))))
        (if _%field195269%_
            (if (let* ((_%type195273%_ _%klass195254%_)
                       (_%type195280%_
                        (let ((_%val195277%_ _%type195273%_)) _%val195277%_)))
                  (__class-type-final? _%type195280%_))
                (make-final-slot-accessor
                 _%klass195254%_
                 _%slot195259%_
                 _%field195269%_)
                (if (let* ((_%klass195289%_ _%klass195254%_)
                           (_%klass195296%_
                            (let ((_%val195293%_ _%klass195289%_))
                              _%val195293%_)))
                      (__class-type-struct? _%klass195296%_))
                    (make-struct-slot-accessor
                     _%klass195254%_
                     _%slot195259%_
                     _%field195269%_)
                    (if (let ((_%strukt195303%_
                               (base-struct/1 _%klass195254%_)))
                          (and (##structure-instance-of?
                                _%strukt195303%_
                                'class)
                               (##fx< _%field195269%_
                                      (##vector-length
                                       (##unchecked-structure-ref
                                        _%strukt195303%_
                                        '7
                                        '#f
                                        '#f)))))
                        (make-struct-subclass-slot-accessor
                         _%klass195254%_
                         _%slot195259%_
                         _%field195269%_)
                        (make-class-cached-slot-accessor
                         _%klass195254%_
                         _%slot195259%_
                         _%field195269%_))))
            (let ()
              (error '"unknown slot"
                     'class:
                     _%klass195254%_
                     'slot:
                     _%slot195259%_)
              '#!void)))))
  (define make-class-slot-accessor
    (lambda (_%klass195213%_ _%slot195214%_)
      (let* ((_%klass195226%_
              (let ((_%val195223%_ _%klass195213%_))
                (if (##structure-instance-of? _%val195223%_ 'class)
                    _%val195223%_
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
                         _%val195223%_))
                      '#!void))))
             (_%slot195234%_
              (let ((_%val195231%_ _%slot195214%_))
                (if (symbol? _%val195231%_)
                    _%val195231%_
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
                         _%val195231%_))
                      '#!void)))))
        (__make-class-slot-accessor _%klass195226%_ _%slot195234%_))))
  (define __make-class-slot-mutator
    (lambda (_%klass195149%_ _%slot195150%_)
      (let* ((_%klass195159%_ _%klass195149%_)
             (_%slot195164%_ _%slot195150%_)
             (_%field195174%_
              (let ((__tmp199557
                     (##unchecked-structure-ref _%klass195159%_ '8 '#f '#f)))
                (##fast-call
                 symbolic-table-ref
                 __tmp199557
                 _%slot195164%_
                 '#f))))
        (if _%field195174%_
            (if (let* ((_%type195178%_ _%klass195159%_)
                       (_%type195185%_
                        (let ((_%val195182%_ _%type195178%_)) _%val195182%_)))
                  (__class-type-final? _%type195185%_))
                (make-final-slot-mutator
                 _%klass195159%_
                 _%slot195164%_
                 _%field195174%_)
                (if (let* ((_%klass195194%_ _%klass195159%_)
                           (_%klass195201%_
                            (let ((_%val195198%_ _%klass195194%_))
                              _%val195198%_)))
                      (__class-type-struct? _%klass195201%_))
                    (make-struct-slot-mutator
                     _%klass195159%_
                     _%slot195164%_
                     _%field195174%_)
                    (if (let ((_%strukt195208%_
                               (base-struct/1 _%klass195159%_)))
                          (and (##structure-instance-of?
                                _%strukt195208%_
                                'class)
                               (##fx< _%field195174%_
                                      (##vector-length
                                       (##unchecked-structure-ref
                                        _%strukt195208%_
                                        '7
                                        '#f
                                        '#f)))))
                        (make-struct-subclass-slot-mutator
                         _%klass195159%_
                         _%slot195164%_
                         _%field195174%_)
                        (make-class-cached-slot-mutator
                         _%klass195159%_
                         _%slot195164%_
                         _%field195174%_))))
            (let ()
              (error '"unknown slot"
                     'class:
                     _%klass195159%_
                     'slot:
                     _%slot195164%_)
              '#!void)))))
  (define make-class-slot-mutator
    (lambda (_%klass195118%_ _%slot195119%_)
      (let* ((_%klass195131%_
              (let ((_%val195128%_ _%klass195118%_))
                (if (##structure-instance-of? _%val195128%_ 'class)
                    _%val195128%_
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
                         _%val195128%_))
                      '#!void))))
             (_%slot195139%_
              (let ((_%val195136%_ _%slot195119%_))
                (if (symbol? _%val195136%_)
                    _%val195136%_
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
                         _%val195136%_))
                      '#!void)))))
        (__make-class-slot-mutator _%klass195131%_ _%slot195139%_))))
  (define __make-class-slot-unchecked-accessor
    (lambda (_%klass195054%_ _%slot195055%_)
      (let* ((_%klass195064%_ _%klass195054%_)
             (_%slot195069%_ _%slot195055%_)
             (_%field195079%_
              (let ((__tmp199558
                     (##unchecked-structure-ref _%klass195064%_ '8 '#f '#f)))
                (##fast-call
                 symbolic-table-ref
                 __tmp199558
                 _%slot195069%_
                 '#f))))
        (if _%field195079%_
            (if (let* ((_%type195083%_ _%klass195064%_)
                       (_%type195090%_
                        (let ((_%val195087%_ _%type195083%_)) _%val195087%_)))
                  (__class-type-final? _%type195090%_))
                (make-struct-slot-unchecked-accessor
                 _%klass195064%_
                 _%slot195069%_
                 _%field195079%_)
                (if (let* ((_%klass195099%_ _%klass195064%_)
                           (_%klass195106%_
                            (let ((_%val195103%_ _%klass195099%_))
                              _%val195103%_)))
                      (__class-type-struct? _%klass195106%_))
                    (make-struct-slot-unchecked-accessor
                     _%klass195064%_
                     _%slot195069%_
                     _%field195079%_)
                    (if (let ((_%strukt195113%_
                               (base-struct/1 _%klass195064%_)))
                          (and (##structure-instance-of?
                                _%strukt195113%_
                                'class)
                               (##fx< _%field195079%_
                                      (##vector-length
                                       (##unchecked-structure-ref
                                        _%strukt195113%_
                                        '7
                                        '#f
                                        '#f)))))
                        (make-struct-slot-unchecked-accessor
                         _%klass195064%_
                         _%slot195069%_
                         _%field195079%_)
                        (make-class-cached-slot-unchecked-accessor
                         _%klass195064%_
                         _%slot195069%_
                         _%field195079%_))))
            (let ()
              (error '"unknown slot"
                     'class:
                     _%klass195064%_
                     'slot:
                     _%slot195069%_)
              '#!void)))))
  (define make-class-slot-unchecked-accessor
    (lambda (_%klass195023%_ _%slot195024%_)
      (let* ((_%klass195036%_
              (let ((_%val195033%_ _%klass195023%_))
                (if (##structure-instance-of? _%val195033%_ 'class)
                    _%val195033%_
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
                         _%val195033%_))
                      '#!void))))
             (_%slot195044%_
              (let ((_%val195041%_ _%slot195024%_))
                (if (symbol? _%val195041%_)
                    _%val195041%_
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
                         _%val195041%_))
                      '#!void)))))
        (__make-class-slot-unchecked-accessor
         _%klass195036%_
         _%slot195044%_))))
  (define __make-class-slot-unchecked-mutator
    (lambda (_%klass194959%_ _%slot194960%_)
      (let* ((_%klass194969%_ _%klass194959%_)
             (_%slot194974%_ _%slot194960%_)
             (_%field194984%_
              (let ((__tmp199559
                     (##unchecked-structure-ref _%klass194969%_ '8 '#f '#f)))
                (##fast-call
                 symbolic-table-ref
                 __tmp199559
                 _%slot194974%_
                 '#f))))
        (if _%field194984%_
            (if (let* ((_%type194988%_ _%klass194969%_)
                       (_%type194995%_
                        (let ((_%val194992%_ _%type194988%_)) _%val194992%_)))
                  (__class-type-final? _%type194995%_))
                (make-struct-slot-unchecked-mutator
                 _%klass194969%_
                 _%slot194974%_
                 _%field194984%_)
                (if (let* ((_%klass195004%_ _%klass194969%_)
                           (_%klass195011%_
                            (let ((_%val195008%_ _%klass195004%_))
                              _%val195008%_)))
                      (__class-type-struct? _%klass195011%_))
                    (make-struct-slot-unchecked-mutator
                     _%klass194969%_
                     _%slot194974%_
                     _%field194984%_)
                    (if (let ((_%strukt195018%_
                               (base-struct/1 _%klass194969%_)))
                          (and (##structure-instance-of?
                                _%strukt195018%_
                                'class)
                               (##fx< _%field194984%_
                                      (##vector-length
                                       (##unchecked-structure-ref
                                        _%strukt195018%_
                                        '7
                                        '#f
                                        '#f)))))
                        (make-struct-slot-unchecked-mutator
                         _%klass194969%_
                         _%slot194974%_
                         _%field194984%_)
                        (make-class-cached-slot-unchecked-mutator
                         _%klass194969%_
                         _%slot194974%_
                         _%field194984%_))))
            (let ()
              (error '"unknown slot"
                     'class:
                     _%klass194969%_
                     'slot:
                     _%slot194974%_)
              '#!void)))))
  (define make-class-slot-unchecked-mutator
    (lambda (_%klass194928%_ _%slot194929%_)
      (let* ((_%klass194941%_
              (let ((_%val194938%_ _%klass194928%_))
                (if (##structure-instance-of? _%val194938%_ 'class)
                    _%val194938%_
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
                         _%val194938%_))
                      '#!void))))
             (_%slot194949%_
              (let ((_%val194946%_ _%slot194929%_))
                (if (symbol? _%val194946%_)
                    _%val194946%_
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
                         _%val194946%_))
                      '#!void)))))
        (__make-class-slot-unchecked-mutator _%klass194941%_ _%slot194949%_))))
  (define not-an-instance__%
    (lambda (_%object194912%_ _%class194913%_ _%slot194914%_)
      (apply error
             '"not an instance"
             'object:
             _%object194912%_
             'class:
             _%class194913%_
             (if _%slot194914%_ (cons 'slot: (cons _%slot194914%_ '())) '()))))
  (define not-an-instance__0
    (lambda (_%object194919%_ _%class194920%_)
      (let ((_%slot194922%_ '#f))
        (not-an-instance__% _%object194919%_ _%class194920%_ _%slot194922%_))))
  (define not-an-instance
    (lambda (_g199560_ _g199561_ #!optional (_g199562_ '#!missing-argument))
      (cond ((##eq? _g199562_ '#!missing-argument)
             (not-an-instance__0 _g199560_ _g199561_))
            (else (not-an-instance__% _g199560_ _g199561_ _g199562_)))))
  (define make-final-slot-accessor
    (lambda (_%klass194905%_ _%slot194906%_ _%field194907%_)
      (lambda (_%obj194909%_)
        (##direct-structure-ref
         _%obj194909%_
         _%field194907%_
         _%klass194905%_
         _%slot194906%_))))
  (define make-final-slot-mutator
    (lambda (_%klass194898%_ _%slot194899%_ _%field194900%_)
      (lambda (_%obj194902%_ _%val194903%_)
        (##direct-structure-set!
         _%obj194902%_
         _%val194903%_
         _%field194900%_
         _%klass194898%_
         _%slot194899%_))))
  (define make-struct-slot-accessor
    (lambda (_%klass194892%_ _%slot194893%_ _%field194894%_)
      (lambda (_%obj194896%_)
        (##structure-ref
         _%obj194896%_
         _%field194894%_
         _%klass194892%_
         _%slot194893%_))))
  (define make-struct-slot-mutator
    (lambda (_%klass194885%_ _%slot194886%_ _%field194887%_)
      (lambda (_%obj194889%_ _%val194890%_)
        (##structure-set!
         _%obj194889%_
         _%val194890%_
         _%field194887%_
         _%klass194885%_
         _%slot194886%_))))
  (define make-struct-slot-unchecked-accessor
    (lambda (_%klass194879%_ _%slot194880%_ _%field194881%_)
      (lambda (_%obj194883%_)
        (##unchecked-structure-ref
         _%obj194883%_
         _%field194881%_
         _%klass194879%_
         _%slot194880%_))))
  (define make-struct-slot-unchecked-mutator
    (lambda (_%klass194872%_ _%slot194873%_ _%field194874%_)
      (lambda (_%obj194876%_ _%val194877%_)
        (##unchecked-structure-set!
         _%obj194876%_
         _%val194877%_
         _%field194874%_
         _%klass194872%_
         _%slot194873%_))))
  (define make-struct-subclass-slot-accessor
    (lambda (_%klass194847%_ _%slot194848%_ _%field194849%_)
      (lambda (_%obj194851%_)
        (if (let* ((_%klass194853%_ _%klass194847%_)
                   (_%obj194856%_ _%obj194851%_)
                   (_%klass194863%_
                    (let ((_%val194860%_ _%klass194853%_))
                      (if (##structure-instance-of? _%val194860%_ 'class)
                          _%val194860%_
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
                               _%val194860%_))
                            '#!void)))))
              (__class-instance? _%klass194863%_ _%obj194856%_))
            (unchecked-field-ref _%obj194851%_ _%field194849%_)
            (not-an-instance__%
             _%obj194851%_
             _%klass194847%_
             _%slot194848%_)))))
  (define make-struct-subclass-slot-mutator
    (lambda (_%klass194821%_ _%slot194822%_ _%field194823%_)
      (lambda (_%obj194825%_ _%val194826%_)
        (if (let* ((_%klass194828%_ _%klass194821%_)
                   (_%obj194831%_ _%obj194825%_)
                   (_%klass194838%_
                    (let ((_%val194835%_ _%klass194828%_))
                      (if (##structure-instance-of? _%val194835%_ 'class)
                          _%val194835%_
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
                               _%val194835%_))
                            '#!void)))))
              (__class-instance? _%klass194838%_ _%obj194831%_))
            (unchecked-field-set! _%obj194825%_ _%field194823%_ _%val194826%_)
            (not-an-instance__%
             _%obj194825%_
             _%klass194821%_
             _%slot194822%_)))))
  (define make-class-cached-slot-accessor
    (lambda (_%klass194776%_ _%slot194777%_ _%field194778%_)
      (lambda (_%obj194780%_)
        (if (let* ((_%klass194782%_ _%klass194776%_)
                   (_%obj194785%_ _%obj194780%_)
                   (_%klass194792%_
                    (let ((_%val194789%_ _%klass194782%_))
                      (if (##structure-instance-of? _%val194789%_ 'class)
                          _%val194789%_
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
                               _%val194789%_))
                            '#!void)))))
              (__direct-instance? _%klass194792%_ _%obj194785%_))
            (unchecked-field-ref _%obj194780%_ _%field194778%_)
            (if (let* ((_%klass194802%_ _%klass194776%_)
                       (_%obj194805%_ _%obj194780%_)
                       (_%klass194812%_
                        (let ((_%val194809%_ _%klass194802%_))
                          (if (##structure-instance-of? _%val194809%_ 'class)
                              _%val194809%_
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
                                   _%val194809%_))
                                '#!void)))))
                  (__class-instance? _%klass194812%_ _%obj194805%_))
                (unchecked-slot-ref _%obj194780%_ _%slot194777%_)
                (not-an-instance__%
                 _%obj194780%_
                 _%klass194776%_
                 _%slot194777%_))))))
  (define make-class-cached-slot-mutator
    (lambda (_%klass194730%_ _%slot194731%_ _%field194732%_)
      (lambda (_%obj194734%_ _%val194735%_)
        (if (let* ((_%klass194737%_ _%klass194730%_)
                   (_%obj194740%_ _%obj194734%_)
                   (_%klass194747%_
                    (let ((_%val194744%_ _%klass194737%_))
                      (if (##structure-instance-of? _%val194744%_ 'class)
                          _%val194744%_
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
                               _%val194744%_))
                            '#!void)))))
              (__direct-instance? _%klass194747%_ _%obj194740%_))
            (unchecked-field-set! _%obj194734%_ _%field194732%_ _%val194735%_)
            (if (let* ((_%klass194757%_ _%klass194730%_)
                       (_%obj194760%_ _%obj194734%_)
                       (_%klass194767%_
                        (let ((_%val194764%_ _%klass194757%_))
                          (if (##structure-instance-of? _%val194764%_ 'class)
                              _%val194764%_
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
                                   _%val194764%_))
                                '#!void)))))
                  (__class-instance? _%klass194767%_ _%obj194760%_))
                (unchecked-slot-set!
                 _%obj194734%_
                 _%slot194731%_
                 _%val194735%_)
                (not-an-instance__%
                 _%obj194734%_
                 _%klass194730%_
                 _%slot194731%_))))))
  (define make-class-cached-slot-unchecked-accessor
    (lambda (_%klass194705%_ _%slot194706%_ _%field194707%_)
      (lambda (_%obj194709%_)
        (if (let* ((_%klass194711%_ _%klass194705%_)
                   (_%obj194714%_ _%obj194709%_)
                   (_%klass194721%_
                    (let ((_%val194718%_ _%klass194711%_))
                      (if (##structure-instance-of? _%val194718%_ 'class)
                          _%val194718%_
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
                               _%val194718%_))
                            '#!void)))))
              (__direct-instance? _%klass194721%_ _%obj194714%_))
            (unchecked-field-ref _%obj194709%_ _%field194707%_)
            (unchecked-slot-ref _%obj194709%_ _%slot194706%_)))))
  (define make-class-cached-slot-unchecked-mutator
    (lambda (_%klass194679%_ _%slot194680%_ _%field194681%_)
      (lambda (_%obj194683%_ _%val194684%_)
        (if (let* ((_%klass194686%_ _%klass194679%_)
                   (_%obj194689%_ _%obj194683%_)
                   (_%klass194696%_
                    (let ((_%val194693%_ _%klass194686%_))
                      (if (##structure-instance-of? _%val194693%_ 'class)
                          _%val194693%_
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
                               _%val194693%_))
                            '#!void)))))
              (__direct-instance? _%klass194696%_ _%obj194689%_))
            (unchecked-field-set! _%obj194683%_ _%field194681%_ _%val194684%_)
            (unchecked-slot-set!
             _%obj194683%_
             _%slot194680%_
             _%val194684%_)))))
  (define __class-slot-offset
    (lambda (_%klass194654%_ _%slot194655%_)
      (let* ((_%klass194664%_ _%klass194654%_)
             (_%slot194669%_ _%slot194655%_)
             (__tmp199563
              (##unchecked-structure-ref _%klass194664%_ '8 '#f '#f)))
        (##fast-call symbolic-table-ref __tmp199563 _%slot194669%_ '#f))))
  (define class-slot-offset
    (lambda (_%klass194623%_ _%slot194624%_)
      (let* ((_%klass194636%_
              (let ((_%val194633%_ _%klass194623%_))
                (if (##structure-instance-of? _%val194633%_ 'class)
                    _%val194633%_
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
                         _%val194633%_))
                      '#!void))))
             (_%slot194644%_
              (let ((_%val194641%_ _%slot194624%_))
                (if (let () (##fast-call symbolic? _%val194641%_))
                    _%val194641%_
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
                         _%val194641%_))
                      '#!void)))))
        (__class-slot-offset _%klass194636%_ _%slot194644%_))))
  (define __class-slot-ref
    (lambda (_%klass194541%_ _%obj194542%_ _%slot194543%_)
      (let* ((_%klass194552%_ _%klass194541%_)
             (_%slot194557%_ _%slot194543%_)
             (_%off194621%_
              (let ((_%actual194567%_
                     (if (##structure? _%obj194542%_)
                         (##structure-type _%obj194542%_)
                         '#f)))
                (if (and (##structure-instance-of? _%actual194567%_ 'class)
                         (let* ((_%maybe-sub-class194570%_ _%actual194567%_)
                                (_%maybe-super-class194573%_ _%klass194552%_)
                                (_%maybe-sub-class194580%_
                                 (let ((_%val194577%_
                                        _%maybe-sub-class194570%_))
                                   _%val194577%_))
                                (_%maybe-super-class194591%_
                                 (let ((_%val194588%_
                                        _%maybe-super-class194573%_))
                                   _%val194588%_)))
                           (__subclass?
                            _%maybe-sub-class194580%_
                            _%maybe-super-class194591%_)))
                    (let ((_%$e194618%_
                           (let* ((_%klass194595%_ _%actual194567%_)
                                  (_%slot194598%_ _%slot194557%_)
                                  (_%klass194605%_
                                   (let ((_%val194602%_ _%klass194595%_))
                                     _%val194602%_))
                                  (_%slot194614%_
                                   (let ((_%val194611%_ _%slot194598%_))
                                     (if (let ()
                                           (##fast-call
                                            symbolic?
                                            _%val194611%_))
                                         _%val194611%_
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
                                              _%val194611%_))
                                           '#!void)))))
                             (__class-slot-offset
                              _%klass194605%_
                              _%slot194614%_))))
                      (if _%$e194618%_
                          _%$e194618%_
                          (__slot-error _%obj194542%_ _%slot194557%_)))
                    (not-an-instance__0 _%obj194542%_ _%klass194552%_)))))
        (##unchecked-structure-ref
         _%obj194542%_
         _%off194621%_
         _%klass194552%_
         _%slot194557%_))))
  (define class-slot-ref
    (lambda (_%klass194509%_ _%obj194510%_ _%slot194511%_)
      (let* ((_%klass194523%_
              (let ((_%val194520%_ _%klass194509%_))
                (if (##structure-instance-of? _%val194520%_ 'class)
                    _%val194520%_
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
                         _%val194520%_))
                      '#!void))))
             (_%slot194531%_
              (let ((_%val194528%_ _%slot194511%_))
                (if (let () (##fast-call symbolic? _%val194528%_))
                    _%val194528%_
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
                         _%val194528%_))
                      '#!void)))))
        (__class-slot-ref _%klass194523%_ _%obj194510%_ _%slot194531%_))))
  (define __class-slot-set!
    (lambda (_%klass194426%_ _%obj194427%_ _%slot194428%_ _%val194429%_)
      (let* ((_%klass194438%_ _%klass194426%_)
             (_%slot194443%_ _%slot194428%_)
             (_%off194507%_
              (let ((_%actual194453%_
                     (if (##structure? _%obj194427%_)
                         (##structure-type _%obj194427%_)
                         '#f)))
                (if (and (##structure-instance-of? _%actual194453%_ 'class)
                         (let* ((_%maybe-sub-class194456%_ _%actual194453%_)
                                (_%maybe-super-class194459%_ _%klass194438%_)
                                (_%maybe-sub-class194466%_
                                 (let ((_%val194463%_
                                        _%maybe-sub-class194456%_))
                                   _%val194463%_))
                                (_%maybe-super-class194477%_
                                 (let ((_%val194474%_
                                        _%maybe-super-class194459%_))
                                   _%val194474%_)))
                           (__subclass?
                            _%maybe-sub-class194466%_
                            _%maybe-super-class194477%_)))
                    (let ((_%$e194504%_
                           (let* ((_%klass194481%_ _%actual194453%_)
                                  (_%slot194484%_ _%slot194443%_)
                                  (_%klass194491%_
                                   (let ((_%val194488%_ _%klass194481%_))
                                     _%val194488%_))
                                  (_%slot194500%_
                                   (let ((_%val194497%_ _%slot194484%_))
                                     (if (let ()
                                           (##fast-call
                                            symbolic?
                                            _%val194497%_))
                                         _%val194497%_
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
                                              _%val194497%_))
                                           '#!void)))))
                             (__class-slot-offset
                              _%klass194491%_
                              _%slot194500%_))))
                      (if _%$e194504%_
                          _%$e194504%_
                          (__slot-error _%obj194427%_ _%slot194443%_)))
                    (not-an-instance__0 _%obj194427%_ _%klass194438%_)))))
        (##unchecked-structure-set!
         _%obj194427%_
         _%val194429%_
         _%off194507%_
         _%klass194438%_
         _%slot194443%_))))
  (define class-slot-set!
    (lambda (_%klass194393%_ _%obj194394%_ _%slot194395%_ _%val194396%_)
      (let* ((_%klass194408%_
              (let ((_%val194405%_ _%klass194393%_))
                (if (##structure-instance-of? _%val194405%_ 'class)
                    _%val194405%_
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
                         _%val194405%_))
                      '#!void))))
             (_%slot194416%_
              (let ((_%val194413%_ _%slot194395%_))
                (if (let () (##fast-call symbolic? _%val194413%_))
                    _%val194413%_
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
                         _%val194413%_))
                      '#!void)))))
        (__class-slot-set!
         _%klass194408%_
         _%obj194394%_
         _%slot194416%_
         _%val194396%_))))
  (define unchecked-field-ref
    (lambda (_%obj194390%_ _%off194391%_)
      (##unchecked-structure-ref _%obj194390%_ _%off194391%_ '#f '#f)))
  (define unchecked-field-set!
    (lambda (_%obj194386%_ _%off194387%_ _%val194388%_)
      (##unchecked-structure-set!
       _%obj194386%_
       _%val194388%_
       _%off194387%_
       '#f
       '#f)))
  (define unchecked-slot-ref
    (lambda (_%obj194383%_ _%slot194384%_)
      (unchecked-field-ref
       _%obj194383%_
       (__class-slot-offset (##structure-type _%obj194383%_) _%slot194384%_))))
  (define unchecked-slot-set!
    (lambda (_%obj194379%_ _%slot194380%_ _%val194381%_)
      (unchecked-field-set!
       _%obj194379%_
       (__class-slot-offset (##structure-type _%obj194379%_) _%slot194380%_)
       _%val194381%_)))
  (define __slot-error
    (lambda (_%obj194376%_ _%slot194377%_)
      (error '"Cannot find slot"
             'object:
             _%obj194376%_
             'slot:
             _%slot194377%_)))
  (define __slot-ref__%
    (lambda (_%obj194304%_ _%slot194305%_ _%E194306%_)
      (let* ((_%slot194315%_ _%slot194305%_)
             (_%E194320%_ _%E194306%_)
             (_%klass194330%_ (class-of _%obj194304%_))
             (_%$e194358%_
              (let* ((_%klass194335%_ _%klass194330%_)
                     (_%slot194338%_ _%slot194315%_)
                     (_%klass194345%_
                      (let ((_%val194342%_ _%klass194335%_)) _%val194342%_))
                     (_%slot194354%_
                      (let ((_%val194351%_ _%slot194338%_))
                        (if (let () (##fast-call symbolic? _%val194351%_))
                            _%val194351%_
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
                                 _%val194351%_))
                              '#!void)))))
                (__class-slot-offset _%klass194345%_ _%slot194354%_))))
        (if _%$e194358%_
            (let ((_%off194361%_ _%$e194358%_))
              (unchecked-field-ref _%obj194304%_ _%off194361%_))
            (let ()
              (declare (not safe))
              (_%E194320%_ _%obj194304%_ _%slot194315%_))))))
  (define __slot-ref__0
    (lambda (_%obj194367%_ _%slot194368%_)
      (let ((_%E194370%_ __slot-error))
        (__slot-ref__% _%obj194367%_ _%slot194368%_ _%E194370%_))))
  (define __slot-ref
    (lambda (_g199564_ _g199565_ #!optional (_g199566_ '#!missing-argument))
      (cond ((##eq? _g199566_ '#!missing-argument)
             (__slot-ref__0 _g199564_ _g199565_))
            (else (__slot-ref__% _g199564_ _g199565_ _g199566_)))))
  (define slot-ref__%
    (lambda (_%obj194259%_ _%slot194260%_ _%E194261%_)
      (let* ((_%slot194273%_
              (let ((_%val194270%_ _%slot194260%_))
                (if (symbol? _%val194270%_)
                    _%val194270%_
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
                         _%val194270%_))
                      '#!void))))
             (_%E194281%_
              (let ((_%val194278%_ _%E194261%_))
                (if (procedure? _%val194278%_)
                    _%val194278%_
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
                         _%val194278%_))
                      '#!void)))))
        (__slot-ref__% _%obj194259%_ _%slot194273%_ _%E194281%_))))
  (define slot-ref__0
    (lambda (_%obj194294%_ _%slot194295%_)
      (let ((_%E194297%_ __slot-error))
        (slot-ref__% _%obj194294%_ _%slot194295%_ _%E194297%_))))
  (define slot-ref
    (lambda (_g199567_ _g199568_ #!optional (_g199569_ '#!missing-argument))
      (cond ((##eq? _g199569_ '#!missing-argument)
             (slot-ref__0 _g199567_ _g199568_))
            (else (slot-ref__% _g199567_ _g199568_ _g199569_)))))
  (define __slot-set!__%
    (lambda (_%obj194183%_ _%slot194184%_ _%val194185%_ _%E194186%_)
      (let* ((_%slot194195%_ _%slot194184%_)
             (_%E194200%_ _%E194186%_)
             (_%klass194210%_ (class-of _%obj194183%_))
             (_%$e194238%_
              (let* ((_%klass194215%_ _%klass194210%_)
                     (_%slot194218%_ _%slot194195%_)
                     (_%klass194225%_
                      (let ((_%val194222%_ _%klass194215%_)) _%val194222%_))
                     (_%slot194234%_
                      (let ((_%val194231%_ _%slot194218%_))
                        (if (let () (##fast-call symbolic? _%val194231%_))
                            _%val194231%_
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
                                 _%val194231%_))
                              '#!void)))))
                (__class-slot-offset _%klass194225%_ _%slot194234%_))))
        (if _%$e194238%_
            (let ((_%off194241%_ _%$e194238%_))
              (unchecked-field-set! _%obj194183%_ _%off194241%_ _%val194185%_))
            (let ()
              (declare (not safe))
              (_%E194200%_ _%obj194183%_ _%slot194195%_))))))
  (define __slot-set!__0
    (lambda (_%obj194247%_ _%slot194248%_ _%val194249%_)
      (let ((_%E194251%_ __slot-error))
        (__slot-set!__%
         _%obj194247%_
         _%slot194248%_
         _%val194249%_
         _%E194251%_))))
  (define __slot-set!
    (lambda (_g199570_
             _g199571_
             _g199572_
             #!optional
             (_g199573_ '#!missing-argument))
      (cond ((##eq? _g199573_ '#!missing-argument)
             (__slot-set!__0 _g199570_ _g199571_ _g199572_))
            (else (__slot-set!__% _g199570_ _g199571_ _g199572_ _g199573_)))))
  (define slot-set!__%
    (lambda (_%obj194135%_ _%slot194136%_ _%val194137%_ _%E194138%_)
      (let* ((_%slot194150%_
              (let ((_%val194147%_ _%slot194136%_))
                (if (symbol? _%val194147%_)
                    _%val194147%_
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
                         _%val194147%_))
                      '#!void))))
             (_%E194158%_
              (let ((_%val194155%_ _%E194138%_))
                (if (procedure? _%val194155%_)
                    _%val194155%_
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
                         _%val194155%_))
                      '#!void)))))
        (__slot-set!__%
         _%obj194135%_
         _%slot194150%_
         _%val194137%_
         _%E194158%_))))
  (define slot-set!__0
    (lambda (_%obj194171%_ _%slot194172%_ _%val194173%_)
      (let ((_%E194175%_ __slot-error))
        (slot-set!__%
         _%obj194171%_
         _%slot194172%_
         _%val194173%_
         _%E194175%_))))
  (define slot-set!
    (lambda (_g199574_
             _g199575_
             _g199576_
             #!optional
             (_g199577_ '#!missing-argument))
      (cond ((##eq? _g199577_ '#!missing-argument)
             (slot-set!__0 _g199574_ _g199575_ _g199576_))
            (else (slot-set!__% _g199574_ _g199575_ _g199576_ _g199577_)))))
  (define __subclass?
    (lambda (_%maybe-sub-class194079%_ _%maybe-super-class194080%_)
      (let* ((_%maybe-sub-class194089%_ _%maybe-sub-class194079%_)
             (_%maybe-super-class194094%_ _%maybe-super-class194080%_)
             (_%maybe-super-class-id194104%_
              (##type-id _%maybe-super-class194094%_))
             (_%$e194106%_
              (eq? _%maybe-super-class-id194104%_
                   (##type-id _%maybe-sub-class194089%_))))
        (if _%$e194106%_
            _%$e194106%_
            (let* ((_%f194125%_
                    (lambda (_%super-class194123%_)
                      (eq? (##type-id _%super-class194123%_)
                           _%maybe-super-class-id194104%_)))
                   (_%lst194128%_
                    (##unchecked-structure-ref
                     _%maybe-sub-class194089%_
                     '6
                     '#f
                     '#f)))
              (##fast-call __ormap__case0 _%f194125%_ _%lst194128%_))))))
  (define subclass?
    (lambda (_%maybe-sub-class194048%_ _%maybe-super-class194049%_)
      (let* ((_%maybe-sub-class194061%_
              (let ((_%val194058%_ _%maybe-sub-class194048%_))
                (if (##structure-instance-of? _%val194058%_ 'class)
                    _%val194058%_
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
                         _%val194058%_))
                      '#!void))))
             (_%maybe-super-class194069%_
              (let ((_%val194066%_ _%maybe-super-class194049%_))
                (if (##structure-instance-of? _%val194066%_ 'class)
                    _%val194066%_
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
                         _%val194066%_))
                      '#!void)))))
        (__subclass? _%maybe-sub-class194061%_ _%maybe-super-class194069%_))))
  (define object?
    (lambda (_%o194045%_)
      (if (##structure? _%o194045%_)
          (##structure-instance-of? (##structure-type _%o194045%_) 'class)
          '#f)))
  (define __direct-instance?
    (lambda (_%klass194023%_ _%obj194024%_)
      (let ((_%klass194033%_ _%klass194023%_))
        (##structure-direct-instance-of?
         _%obj194024%_
         (##type-id _%klass194033%_)))))
  (define direct-instance?
    (lambda (_%klass193998%_ _%obj193999%_)
      (let ((_%klass194011%_
             (let ((_%val194008%_ _%klass193998%_))
               (if (##structure-instance-of? _%val194008%_ 'class)
                   _%val194008%_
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
                        _%val194008%_))
                     '#!void)))))
        (__direct-instance? _%klass194011%_ _%obj193999%_))))
  (define __struct-instance?
    (lambda (_%klass193976%_ _%obj193977%_)
      (let ((_%klass193986%_ _%klass193976%_))
        (##structure-instance-of? _%obj193977%_ (##type-id _%klass193986%_)))))
  (define struct-instance?
    (lambda (_%klass193951%_ _%obj193952%_)
      (let ((_%klass193964%_
             (let ((_%val193961%_ _%klass193951%_))
               (if (##structure-instance-of? _%val193961%_ 'class)
                   _%val193961%_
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
                        _%val193961%_))
                     '#!void)))))
        (__struct-instance? _%klass193964%_ _%obj193952%_))))
  (define __class-instance?
    (lambda (_%klass193902%_ _%obj193903%_)
      (let* ((_%klass193912%_ _%klass193902%_)
             (_%type193924%_ (class-of _%obj193903%_))
             (_%maybe-sub-class193928%_ _%type193924%_)
             (_%maybe-super-class193931%_ _%klass193912%_)
             (_%maybe-sub-class193938%_
              (let ((_%val193935%_ _%maybe-sub-class193928%_)) _%val193935%_))
             (_%maybe-super-class193947%_
              (let ((_%val193944%_ _%maybe-super-class193931%_))
                _%val193944%_)))
        (__subclass? _%maybe-sub-class193938%_ _%maybe-super-class193947%_))))
  (define class-instance?
    (lambda (_%klass193877%_ _%obj193878%_)
      (let ((_%klass193890%_
             (let ((_%val193887%_ _%klass193877%_))
               (if (##structure-instance-of? _%val193887%_ 'class)
                   _%val193887%_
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
                        _%val193887%_))
                     '#!void)))))
        (__class-instance? _%klass193890%_ _%obj193878%_))))
  (define __make-object
    (lambda (_%klass193873%_ _%k193874%_)
      (__object-fill! (##make-structure _%klass193873%_ _%k193874%_) '#f)))
  (define __object-class
    (lambda (_%obj193852%_)
      (let ((_%obj193861%_ _%obj193852%_)) (##structure-type _%obj193861%_))))
  (define object-class
    (lambda (_%obj193828%_)
      (let ((_%obj193840%_
             (let ((_%val193837%_ _%obj193828%_))
               (if (object? _%val193837%_)
                   _%val193837%_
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
                        _%val193837%_))
                     '#!void)))))
        (__object-class _%obj193840%_))))
  (define __object-fill!
    (lambda (_%obj193781%_ _%fill193782%_)
      (let ((_%obj193791%_ _%obj193781%_))
        (let _%loop193803%_ ((_%i193805%_
                              (##fx- (##structure-length _%obj193791%_) '1)))
          (let ((_%i193816%_ _%i193805%_))
            (if (##fx> _%i193816%_ '0)
                (begin
                  (##unchecked-structure-set!
                   _%obj193791%_
                   _%fill193782%_
                   _%i193816%_
                   '#f
                   '#f)
                  (let ((__tmp199578 (##fx- _%i193816%_ '1)))
                    (declare (not safe))
                    (_%loop193803%_ __tmp199578)))
                _%obj193791%_))))))
  (define object-fill!
    (lambda (_%obj193756%_ _%fill193757%_)
      (let ((_%obj193769%_
             (let ((_%val193766%_ _%obj193756%_))
               (if (object? _%val193766%_)
                   _%val193766%_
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
                        _%val193766%_))
                     '#!void)))))
        (__object-fill! _%obj193769%_ _%fill193757%_))))
  (define __new-instance
    (lambda (_%klass193714%_)
      (let ((_%klass193723%_ _%klass193714%_))
        (let ((_%type193735%_ _%klass193723%_))
          (if (let* ((_%klass193740%_ _%type193735%_)
                     (_%val193753%_
                      (let ((_%klass193747%_
                             (let ((_%val193744%_ _%klass193740%_))
                               _%val193744%_)))
                        (##fx= (##fxand (##type-flags _%klass193747%_)
                                        type-flag-concrete)
                               '0))))
                _%val193753%_)
              (error '"cannot instantiate abstract class"
                     'class:
                     _%type193735%_)
              '#!void))
        (let ((__obj199519
               (##make-structure
                _%klass193723%_
                (##vector-length
                 (##unchecked-structure-ref _%klass193723%_ '7 '#f '#f)))))
          (__object-fill! __obj199519 '#f)
          __obj199519))))
  (define new-instance
    (lambda (_%klass193690%_)
      (let ((_%klass193702%_
             (let ((_%val193699%_ _%klass193690%_))
               (if (##structure-instance-of? _%val193699%_ 'class)
                   _%val193699%_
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
                        _%val193699%_))
                     '#!void)))))
        (__new-instance _%klass193702%_))))
  (define __make-instance
    (lambda (_%klass193571%_ . _%args193572%_)
      (let* ((_%klass193581%_ _%klass193571%_)
             (_%$e193593%_
              (##unchecked-structure-ref _%klass193581%_ '10 '#f '#f)))
        (if _%$e193593%_
            (let* ((_%kons-id193596%_ _%$e193593%_)
                   (_%obj193598%_ (__new-instance _%klass193581%_)))
              (___constructor-init!
               _%klass193581%_
               _%kons-id193596%_
               _%obj193598%_
               _%args193572%_)
              _%obj193598%_)
            (if (let* ((_%klass193604%_ _%klass193581%_)
                       (_%klass193611%_
                        (let ((_%val193608%_ _%klass193604%_)) _%val193608%_)))
                  (__class-type-metaclass? _%klass193611%_))
                (let ((_%obj193618%_ (__new-instance _%klass193581%_)))
                  (__metaclass-instance-init!
                   _%klass193581%_
                   _%obj193618%_
                   _%args193572%_)
                  _%obj193618%_)
                (if (let* ((_%klass193622%_ _%klass193581%_)
                           (_%klass193629%_
                            (let ((_%val193626%_ _%klass193622%_))
                              _%val193626%_)))
                      (__class-type-struct? _%klass193629%_))
                    (if (##fx= (let* ((_%klass193640%_ _%klass193581%_)
                                      (_%klass193647%_
                                       (let ((_%val193644%_ _%klass193640%_))
                                         _%val193644%_)))
                                 (__class-type-field-count _%klass193647%_))
                               (length _%args193572%_))
                        (let ()
                          (let ((_%type193654%_ _%klass193581%_))
                            (if (let* ((_%klass193659%_ _%type193654%_)
                                       (_%val193672%_
                                        (let ((_%klass193666%_
                                               (let ((_%val193663%_
                                                      _%klass193659%_))
                                                 _%val193663%_)))
                                          (##fx= (##fxand (##type-flags
                                                           _%klass193666%_)
                                                          type-flag-concrete)
                                                 '0))))
                                  _%val193672%_)
                                (error '"cannot instantiate abstract class"
                                       'class:
                                       _%type193654%_)
                                '#!void))
                          (apply ##structure _%klass193581%_ _%args193572%_))
                        (let ()
                          (error '"arguments don't match object size"
                                 'class:
                                 _%klass193581%_
                                 'slots:
                                 (let* ((_%klass193676%_ _%klass193581%_)
                                        (_%klass193683%_
                                         (let ((_%val193680%_ _%klass193676%_))
                                           _%val193680%_)))
                                   (__class-type-slot-list _%klass193683%_))
                                 'args:
                                 _%args193572%_)
                          '#!void))
                    (let ((_%obj193636%_ (__new-instance _%klass193581%_)))
                      (___class-instance-init!
                       _%klass193581%_
                       _%obj193636%_
                       _%args193572%_)
                      _%obj193636%_)))))))
  (define make-instance
    (lambda (_%klass193546%_ . _%args193547%_)
      (let ((_%klass193559%_
             (let ((_%val193556%_ _%klass193546%_))
               (if (##structure-instance-of? _%val193556%_ 'class)
                   _%val193556%_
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
                        _%val193556%_))
                     '#!void)))))
        (##apply __make-instance _%klass193559%_ _%args193547%_))))
  (define make-class-instance make-instance)
  (define __struct-instance-init!
    (lambda (_%obj193524%_ . _%args193525%_)
      (let ((_%obj193534%_ _%obj193524%_))
        (if (##fx< (length _%args193525%_) (##structure-length _%obj193534%_))
            (___struct-instance-init! _%obj193534%_ _%args193525%_)
            (error '"too many arguments for struct"
                   'object:
                   _%obj193534%_
                   'args:
                   _%args193525%_))
        '#!void)))
  (define struct-instance-init!
    (lambda (_%obj193499%_ . _%args193500%_)
      (let ((_%obj193512%_
             (let ((_%val193509%_ _%obj193499%_))
               (if (object? _%val193509%_)
                   _%val193509%_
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
                        _%val193509%_))
                     '#!void)))))
        (##apply __struct-instance-init! _%obj193512%_ _%args193500%_))))
  (define ___struct-instance-init!
    (lambda (_%obj193437%_ _%args193438%_)
      (let _%lp193440%_ ((_%k193442%_ '1) (_%rest193443%_ _%args193438%_))
        (let* ((_%k193454%_ _%k193442%_)
               (_%$%rest193465193473%_ _%rest193443%_)
               (_%$%else193467193481%_ (lambda () _%obj193437%_))
               (_%$%K193469193487%_
                (lambda (_%rest193484%_ _%hd193485%_)
                  (unchecked-field-set! _%obj193437%_ _%k193454%_ _%hd193485%_)
                  (let ((__tmp199579 (##fx+ _%k193454%_ '1)))
                    (declare (not safe))
                    (_%lp193440%_ __tmp199579 _%rest193484%_)))))
          (if (pair? _%$%rest193465193473%_)
              (let ((_%$%hd193470193490%_ (##car _%$%rest193465193473%_))
                    (_%$%tl193471193492%_ (##cdr _%$%rest193465193473%_)))
                (let* ((_%hd193495%_ _%$%hd193470193490%_)
                       (_%rest193497%_ _%$%tl193471193492%_))
                  (declare (not safe))
                  (_%$%K193469193487%_ _%rest193497%_ _%hd193495%_)))
              (let () (declare (not safe)) (_%$%else193467193481%_)))))))
  (define __class-instance-init!
    (lambda (_%obj193415%_ . _%args193416%_)
      (let ((_%obj193425%_ _%obj193415%_))
        (___class-instance-init!
         (##structure-type _%obj193425%_)
         _%obj193425%_
         _%args193416%_)
        '#!void)))
  (define class-instance-init!
    (lambda (_%obj193390%_ . _%args193391%_)
      (let ((_%obj193403%_
             (let ((_%val193400%_ _%obj193390%_))
               (if (object? _%val193400%_)
                   _%val193400%_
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
                        _%val193400%_))
                     '#!void)))))
        (##apply __class-instance-init! _%obj193403%_ _%args193391%_))))
  (define ___class-instance-init!
    (lambda (_%klass193332%_ _%obj193333%_ _%args193334%_)
      (let _%lp193336%_ ((_%rest193338%_ _%args193334%_))
        (let* ((_%$%rest193339193349%_ _%rest193338%_)
               (_%$%else193341193357%_
                (lambda ()
                  (if (null? _%rest193338%_)
                      _%obj193333%_
                      (error '"unexpected class initializer arguments"
                             'class:
                             _%klass193332%_
                             'rest:
                             _%rest193338%_))))
               (_%$%K193343193371%_
                (lambda (_%rest193360%_ _%val193361%_ _%key193362%_)
                  (if (keyword? _%key193362%_)
                      (let ((_%$e193365%_
                             (__class-slot-offset
                              _%klass193332%_
                              _%key193362%_)))
                        (if _%$e193365%_
                            (let ((_%off193368%_ _%$e193365%_))
                              (unchecked-field-set!
                               _%obj193333%_
                               _%off193368%_
                               _%val193361%_)
                              (let ()
                                (declare (not safe))
                                (_%lp193336%_ _%rest193360%_)))
                            (error '"unknown slot"
                                   'class:
                                   _%klass193332%_
                                   'slot:
                                   _%key193362%_)))
                      (error '"non keyword slot initializer"
                             'slot:
                             _%key193362%_)))))
          (if (pair? _%$%rest193339193349%_)
              (let ((_%$%hd193344193374%_ (##car _%$%rest193339193349%_))
                    (_%$%tl193345193376%_ (##cdr _%$%rest193339193349%_)))
                (let ((_%key193379%_ _%$%hd193344193374%_))
                  (if (pair? _%$%tl193345193376%_)
                      (let ((_%$%hd193346193381%_ (##car _%$%tl193345193376%_))
                            (_%$%tl193347193383%_
                             (##cdr _%$%tl193345193376%_)))
                        (let* ((_%val193386%_ _%$%hd193346193381%_)
                               (_%rest193388%_ _%$%tl193347193383%_))
                          (declare (not safe))
                          (_%$%K193343193371%_
                           _%rest193388%_
                           _%val193386%_
                           _%key193379%_)))
                      (let () (declare (not safe)) (_%$%else193341193357%_)))))
              (let () (declare (not safe)) (_%$%else193341193357%_)))))))
  (define __metaclass-instance-init!
    (lambda (_%klass193328%_ _%obj193329%_ _%args193330%_)
      (let ((_g199520_ call-method)
            (_g199521_ _%klass193328%_)
            (_g199522_ 'instance-init!)
            (_g199523_ _%obj193329%_)
            (_g199524_ _%args193330%_))
        (if (list? _g199524_)
            (##apply _g199520_ _g199521_ _g199522_ _g199523_ _g199524_)
            (apply _g199520_ _g199521_ _g199522_ _g199523_ _g199524_)))))
  (define __constructor-init!
    (lambda (_%klass193298%_ _%kons-id193299%_ _%obj193300%_ . _%args193301%_)
      (let* ((_%klass193310%_ _%klass193298%_)
             (_%kons-id193315%_ _%kons-id193299%_)
             (_%obj193318%_ _%obj193300%_))
        (___constructor-init!
         _%klass193310%_
         _%kons-id193315%_
         _%obj193318%_
         _%args193301%_)
        '#!void)))
  (define constructor-init!
    (lambda (_%klass193259%_ _%kons-id193260%_ _%obj193261%_ . _%args193262%_)
      (let* ((_%klass193274%_
              (let ((_%val193271%_ _%klass193259%_))
                (if (##structure-instance-of? _%val193271%_ 'class)
                    _%val193271%_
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
                         _%val193271%_))
                      '#!void))))
             (_%kons-id193282%_
              (let ((_%val193279%_ _%kons-id193260%_))
                (if (symbol? _%val193279%_)
                    _%val193279%_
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
                         _%val193279%_))
                      '#!void))))
             (_%obj193288%_
              (let ((_%val193285%_ _%obj193261%_))
                (if (object? _%val193285%_)
                    _%val193285%_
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
                         _%val193285%_))
                      '#!void)))))
        (##apply __constructor-init!
                 _%klass193274%_
                 _%kons-id193282%_
                 _%obj193288%_
                 _%args193262%_))))
  (define ___constructor-init!
    (lambda (_%klass193248%_ _%kons-id193249%_ _%obj193250%_ _%args193251%_)
      (let ((_%$e193253%_
             (if (eq? _%kons-id193249%_
                      (##unchecked-structure-ref _%klass193248%_ '10 '#f '#f))
                 (__class-initializer _%klass193248%_ _%obj193250%_)
                 (__find-method
                  _%klass193248%_
                  _%obj193250%_
                  _%kons-id193249%_))))
        (if _%$e193253%_
            (let ((_%kons193256%_ _%$e193253%_))
              (let ((_g199525_ _%kons193256%_)
                    (_g199526_ _%obj193250%_)
                    (_g199527_ _%args193251%_))
                (if (list? _g199527_)
                    (##apply _g199525_ _g199526_ _g199527_)
                    (apply _g199525_ _g199526_ _g199527_)))
              _%obj193250%_)
            (error '"missing constructor"
                   'class:
                   _%klass193248%_
                   'method:
                   _%kons-id193249%_)))))
  (define __struct-copy
    (lambda (_%struct193227%_)
      (let ((_%struct193236%_ _%struct193227%_))
        (##structure-copy _%struct193236%_))))
  (define struct-copy
    (lambda (_%struct193203%_)
      (let ((_%struct193215%_
             (let ((_%val193212%_ _%struct193203%_))
               (if (object? _%val193212%_)
                   _%val193212%_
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
                        _%val193212%_))
                     '#!void)))))
        (__struct-copy _%struct193215%_))))
  (define __struct->list
    (lambda (_%obj193174%_)
      (let* ((_%obj193183%_ _%obj193174%_)
             (_%len193195%_ (##structure-length _%obj193183%_)))
        (let _%recur193199%_ ((_%i193201%_ '0))
          (if (##fx< _%i193201%_ _%len193195%_)
              (cons (##unchecked-structure-ref
                     _%obj193183%_
                     _%i193201%_
                     '#f
                     '#f)
                    (let ((__tmp199580 (##fx+ _%i193201%_ '1)))
                      (declare (not safe))
                      (_%recur193199%_ __tmp199580)))
              '())))))
  (define struct->list
    (lambda (_%obj193150%_)
      (let ((_%obj193162%_
             (let ((_%val193159%_ _%obj193150%_))
               (if (object? _%val193159%_)
                   _%val193159%_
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
                        _%val193159%_))
                     '#!void)))))
        (__struct->list _%obj193162%_))))
  (define __class->list
    (lambda (_%obj193080%_)
      (let* ((_%obj193089%_ _%obj193080%_)
             (_%klass193101%_ (##structure-type _%obj193089%_))
             (_%slot-vector193103%_
              (##unchecked-structure-ref _%klass193101%_ '7 '#f '#f)))
        (let _%loop193105%_ ((_%index193107%_
                              (##fx- (##vector-length _%slot-vector193103%_)
                                     '1))
                             (_%plist193108%_ '()))
          (let ((_%index193121%_ _%index193107%_))
            (if (##fx< _%index193121%_ '1)
                (cons _%klass193101%_ _%plist193108%_)
                (let ((_%slot193133%_
                       (##vector-ref _%slot-vector193103%_ _%index193121%_)))
                  (let ((__tmp199582 (##fx- _%index193121%_ '1))
                        (__tmp199581
                         (cons (let* ((_%sym193135%_ _%slot193133%_)
                                      (_%sym193142%_
                                       (let ((_%val193139%_ _%sym193135%_))
                                         (if (symbol? _%val193139%_)
                                             _%val193139%_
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
                                                  _%val193139%_))
                                               '#!void)))))
                                 (##fast-call __symbol->keyword _%sym193142%_))
                               (cons (unchecked-field-ref
                                      _%obj193089%_
                                      _%index193121%_)
                                     _%plist193108%_))))
                    (declare (not safe))
                    (_%loop193105%_ __tmp199582 __tmp199581)))))))))
  (define class->list
    (lambda (_%obj193056%_)
      (let ((_%obj193068%_
             (let ((_%val193065%_ _%obj193056%_))
               (if (object? _%val193065%_)
                   _%val193065%_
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
                        _%val193065%_))
                     '#!void)))))
        (__class->list _%obj193068%_))))
  (define __call-method
    (lambda (_%obj193009%_ _%id193010%_ . _%args193011%_)
      (let* ((_%id193020%_ _%id193010%_)
             (_%$e193050%_
              (let* ((_%obj193032%_ _%obj193009%_)
                     (_%id193035%_ _%id193020%_)
                     (_%id193042%_
                      (let ((_%val193039%_ _%id193035%_)) _%val193039%_)))
                (__method-ref _%obj193032%_ _%id193042%_))))
        (if _%$e193050%_
            (let ((_%method193053%_ _%$e193050%_))
              (##apply _%method193053%_ _%obj193009%_ _%args193011%_))
            (error '"cannot find method"
                   'object:
                   _%obj193009%_
                   'method:
                   _%id193020%_)))))
  (define call-method
    (lambda (_%obj192983%_ _%id192984%_ . _%args192985%_)
      (let ((_%id192997%_
             (let ((_%val192994%_ _%id192984%_))
               (if (symbol? _%val192994%_)
                   _%val192994%_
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
                        _%val192994%_))
                     '#!void)))))
        (##apply __call-method _%obj192983%_ _%id192997%_ _%args192985%_))))
  (define __method-ref
    (lambda (_%obj192933%_ _%id192934%_)
      (let* ((_%id192943%_ _%id192934%_)
             (_%klass192955%_ (class-of _%obj192933%_))
             (_%obj192958%_ _%obj192933%_)
             (_%id192961%_ _%id192943%_)
             (_%klass192968%_
              (let ((_%val192965%_ _%klass192955%_)) _%val192965%_))
             (_%id192979%_ (let ((_%val192976%_ _%id192961%_)) _%val192976%_)))
        (__find-method _%klass192968%_ _%obj192958%_ _%id192979%_))))
  (define method-ref
    (lambda (_%obj192908%_ _%id192909%_)
      (let ((_%id192921%_
             (let ((_%val192918%_ _%id192909%_))
               (if (symbol? _%val192918%_)
                   _%val192918%_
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
                        _%val192918%_))
                     '#!void)))))
        (__method-ref _%obj192908%_ _%id192921%_))))
  (define checked-method-ref
    (lambda (_%obj192884%_ _%id192885%_)
      (let ((_%$e192905%_
             (let* ((_%obj192887%_ _%obj192884%_)
                    (_%id192890%_ _%id192885%_)
                    (_%id192897%_
                     (let ((_%val192894%_ _%id192890%_))
                       (if (symbol? _%val192894%_)
                           _%val192894%_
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
                                _%val192894%_))
                             '#!void)))))
               (__method-ref _%obj192887%_ _%id192897%_))))
        (if _%$e192905%_
            _%$e192905%_
            (begin
              (error '"missing method"
                     'object:
                     _%obj192884%_
                     'method:
                     _%id192885%_)
              '#!void)))))
  (define __bound-method-ref
    (lambda (_%obj192836%_ _%id192837%_)
      (let* ((_%id192846%_ _%id192837%_)
             (_%$e192876%_
              (let* ((_%obj192858%_ _%obj192836%_)
                     (_%id192861%_ _%id192846%_)
                     (_%id192868%_
                      (let ((_%val192865%_ _%id192861%_)) _%val192865%_)))
                (__method-ref _%obj192858%_ _%id192868%_))))
        (if _%$e192876%_
            (let ((_%method192879%_ _%$e192876%_))
              (lambda _%args192881%_
                (##apply _%method192879%_ _%obj192836%_ _%args192881%_)))
            '#f))))
  (define bound-method-ref
    (lambda (_%obj192811%_ _%id192812%_)
      (let ((_%id192824%_
             (let ((_%val192821%_ _%id192812%_))
               (if (symbol? _%val192821%_)
                   _%val192821%_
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
                        _%val192821%_))
                     '#!void)))))
        (__bound-method-ref _%obj192811%_ _%id192824%_))))
  (define __checked-bound-method-ref
    (lambda (_%obj192785%_ _%id192786%_)
      (let* ((_%id192795%_ _%id192786%_)
             (_%method192807%_
              (checked-method-ref _%obj192785%_ _%id192795%_)))
        (lambda _%args192809%_
          (##apply _%method192807%_ _%obj192785%_ _%args192809%_)))))
  (define checked-bound-method-ref
    (lambda (_%obj192760%_ _%id192761%_)
      (let ((_%id192773%_
             (let ((_%val192770%_ _%id192761%_))
               (if (symbol? _%val192770%_)
                   _%val192770%_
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
                        _%val192770%_))
                     '#!void)))))
        (__checked-bound-method-ref _%obj192760%_ _%id192773%_))))
  (define __find-method
    (lambda (_%klass192643%_ _%obj192644%_ _%id192645%_)
      (let* ((_%klass192654%_ _%klass192643%_) (_%id192659%_ _%id192645%_))
        (if (let* ((_%klass192669%_ _%klass192654%_)
                   (_%klass192676%_
                    (let ((_%val192673%_ _%klass192669%_)) _%val192673%_)))
              (__class-type-sealed? _%klass192676%_))
            (let ((_%tab192698%_
                   (let* ((_%klass192684%_ _%klass192654%_)
                          (_%klass192691%_
                           (let ((_%val192688%_ _%klass192684%_))
                             _%val192688%_)))
                     (__specialize-class _%klass192691%_))))
              (##fast-call symbolic-table-ref _%tab192698%_ _%id192659%_ '#f))
            (let ((_%$e192727%_
                   (let* ((_%klass192700%_ _%klass192654%_)
                          (_%obj192703%_ _%obj192644%_)
                          (_%id192706%_ _%id192659%_)
                          (_%klass192713%_
                           (let ((_%val192710%_ _%klass192700%_))
                             _%val192710%_))
                          (_%id192723%_
                           (let ((_%val192720%_ _%id192706%_)) _%val192720%_)))
                     (__direct-method-ref
                      _%klass192713%_
                      _%obj192703%_
                      _%id192723%_))))
              (if _%$e192727%_
                  _%$e192727%_
                  (let* ((_%klass192731%_ _%klass192654%_)
                         (_%obj192734%_ _%obj192644%_)
                         (_%id192737%_ _%id192659%_)
                         (_%klass192744%_
                          (let ((_%val192741%_ _%klass192731%_))
                            _%val192741%_))
                         (_%id192756%_
                          (let ((_%val192753%_ _%id192737%_)) _%val192753%_)))
                    (__mixin-method-ref
                     _%klass192744%_
                     _%obj192734%_
                     _%id192756%_))))))))
  (define find-method
    (lambda (_%klass192611%_ _%obj192612%_ _%id192613%_)
      (let* ((_%klass192625%_
              (let ((_%val192622%_ _%klass192611%_))
                (if (##structure-instance-of? _%val192622%_ 'class)
                    _%val192622%_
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
                         _%val192622%_))
                      '#!void))))
             (_%id192633%_
              (let ((_%val192630%_ _%id192613%_))
                (if (symbol? _%val192630%_)
                    _%val192630%_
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
                         _%val192630%_))
                      '#!void)))))
        (__find-method _%klass192625%_ _%obj192612%_ _%id192633%_))))
  (define __class-initializer
    (lambda (_%klass192604%_ _%obj192605%_)
      (let ((_%$e192608%_
             (##unchecked-structure-ref _%klass192604%_ '14 '#f '#f)))
        (if _%$e192608%_
            _%$e192608%_
            (__resolve-class-initializer _%klass192604%_ _%obj192605%_)))))
  (define __resolve-class-initializer
    (lambda (_%klass192447%_ _%obj192448%_)
      (let ((_%id192450%_
             (##unchecked-structure-ref _%klass192447%_ '10 '#f '#f)))
        (if (or (let* ((_%klass192452%_ _%klass192447%_)
                       (_%klass192459%_
                        (let ((_%val192456%_ _%klass192452%_))
                          (if (##structure-instance-of? _%val192456%_ 'class)
                              _%val192456%_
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
                                   _%val192456%_))
                                '#!void)))))
                  (__class-type-sealed? _%klass192459%_))
                (let* ((_%klass192470%_ _%klass192447%_)
                       (_%klass192477%_
                        (let ((_%val192474%_ _%klass192470%_))
                          (if (##structure-instance-of? _%val192474%_ 'class)
                              _%val192474%_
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
                                   _%val192474%_))
                                '#!void)))))
                  (__class-type-metaclass? _%klass192477%_))
                (let* ((_%f192499%_ class-type-metaclass?)
                       (_%lst192502%_
                        (##unchecked-structure-ref
                         _%klass192447%_
                         '6
                         '#f
                         '#f)))
                  (##fast-call __ormap__case0 _%f192499%_ _%lst192502%_)))
            (__find-method _%klass192447%_ _%obj192448%_ _%id192450%_)
            (begin
              (let ()
                (declare (not interrupts-enabled))
                (let _%again192510%_ ((_%spin192513%_ '0))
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
                      (if (##fx< _%spin192513%_ '10)
                          (let ()
                            (##thread-yield!)
                            (let ((__tmp199583 (##fx+ _%spin192513%_ '1)))
                              (declare (not safe))
                              (_%again192510%_ __tmp199583)))
                          (let ((_%owner192519%_
                                 (##vector-ref
                                  __class-type-properties-lock
                                  '1)))
                            (if (eq? _%owner192519%_ (macro-current-thread))
                                (##thread-deadlock-action!)
                                (if (macro-thread-end-condvar _%owner192519%_)
                                    (let ()
                                      (##thread-yield!)
                                      (let ()
                                        (declare (not safe))
                                        (_%again192510%_ '0)))
                                    (##thread-deadlock-action!))))))))
              (let ((_%$r192599%_
                     (let ((_%method192583%_
                            (let ((_%$e192552%_
                                   (let* ((_%klass192525%_ _%klass192447%_)
                                          (_%obj192528%_ _%obj192448%_)
                                          (_%id192531%_ _%id192450%_)
                                          (_%klass192538%_
                                           (let ((_%val192535%_
                                                  _%klass192525%_))
                                             (if (##structure-instance-of?
                                                  _%val192535%_
                                                  'class)
                                                 _%val192535%_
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
                                                      _%val192535%_))
                                                   '#!void))))
                                          (_%id192548%_
                                           (let ((_%val192545%_ _%id192531%_))
                                             (if (symbol? _%val192545%_)
                                                 _%val192545%_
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
                                                      _%val192545%_))
                                                   '#!void)))))
                                     (__direct-method-ref
                                      _%klass192538%_
                                      _%obj192528%_
                                      _%id192548%_))))
                              (if _%$e192552%_
                                  _%$e192552%_
                                  (let* ((_%klass192555%_ _%klass192447%_)
                                         (_%obj192558%_ _%obj192448%_)
                                         (_%id192561%_ _%id192450%_)
                                         (_%klass192568%_
                                          (let ((_%val192565%_
                                                 _%klass192555%_))
                                            (if (##structure-instance-of?
                                                 _%val192565%_
                                                 'class)
                                                _%val192565%_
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
                                                     _%val192565%_))
                                                  '#!void))))
                                         (_%id192579%_
                                          (let ((_%val192576%_ _%id192561%_))
                                            (if (symbol? _%val192576%_)
                                                _%val192576%_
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
                                                     _%val192576%_))
                                                  '#!void)))))
                                    (__mixin-method-ref
                                     _%klass192568%_
                                     _%obj192558%_
                                     _%id192579%_))))))
                       (if (let* ((_%klass192585%_ _%klass192447%_)
                                  (_%klass192592%_
                                   (let ((_%val192589%_ _%klass192585%_))
                                     (if (##structure-instance-of?
                                          _%val192589%_
                                          'class)
                                         _%val192589%_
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
                                              _%val192589%_))
                                           '#!void)))))
                             (__class-type-sealed? _%klass192592%_))
                           '#!void
                           (##unchecked-structure-set!
                            _%klass192447%_
                            _%method192583%_
                            '14
                            '#f
                            '#f))
                       _%method192583%_)))
                (let ()
                  (declare (not interrupts-enabled))
                  (begin
                    (##vector-set! __class-type-properties-lock '1 '#f)
                    (##vector-cas! __class-type-properties-lock '0 '0 '1)))
                _%$r192599%_))))))
  (define __mixin-find-method
    (lambda (_%mixins192370%_ _%obj192371%_ _%id192372%_)
      (let* ((_%id192381%_ _%id192372%_)
             (_%f192438%_
              (lambda (_%$%g192404192406%_)
                (let* ((_%klass192409%_ _%$%g192404192406%_)
                       (_%obj192412%_ _%obj192371%_)
                       (_%id192415%_ _%id192381%_)
                       (_%klass192422%_
                        (let ((_%val192419%_ _%klass192409%_))
                          (if (##structure-instance-of? _%val192419%_ 'class)
                              _%val192419%_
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
                                   _%val192419%_))
                                '#!void))))
                       (_%id192434%_
                        (let ((_%val192431%_ _%id192415%_)) _%val192431%_)))
                  (__direct-method-ref
                   _%klass192422%_
                   _%obj192412%_
                   _%id192434%_))))
             (_%lst192441%_ _%mixins192370%_))
        (##fast-call __ormap__case0 _%f192438%_ _%lst192441%_))))
  (define mixin-find-method
    (lambda (_%mixins192344%_ _%obj192345%_ _%id192346%_)
      (let ((_%id192358%_
             (let ((_%val192355%_ _%id192346%_))
               (if (symbol? _%val192355%_)
                   _%val192355%_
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
                        _%val192355%_))
                     '#!void)))))
        (__mixin-find-method _%mixins192344%_ _%obj192345%_ _%id192358%_))))
  (define __direct-method-ref
    (lambda (_%klass192241%_ _%obj192242%_ _%id192243%_)
      (let* ((_%klass192252%_ _%klass192241%_) (_%id192257%_ _%id192243%_))
        (letrec ((_%metaclass-resolve-method192267%_
                  (lambda ()
                    (let* ((_%obj192322%_ _%klass192252%_)
                           (_%id192325%_ 'direct-method-ref)
                           (_%args192328%_ (list _%obj192242%_ _%id192257%_))
                           (_%id192335%_
                            (let ((_%val192332%_ _%id192325%_))
                              _%val192332%_)))
                      (##apply __call-method
                               _%obj192322%_
                               _%id192335%_
                               _%args192328%_))))
                 (_%metaclass-resolve-method!192268%_
                  (lambda ()
                    (let ((_%method192319%_
                           (let ()
                             (declare (not safe))
                             (_%metaclass-resolve-method192267%_))))
                      (let ((__tmp199585
                             (##unchecked-structure-ref
                              _%klass192252%_
                              '11
                              '#f
                              '#f))
                            (__tmp199584
                             (if _%method192319%_ 'resolved 'unknown)))
                        (##fast-call
                         symbolic-table-set!
                         __tmp199585
                         _%id192257%_
                         __tmp199584))
                      _%method192319%_))))
          (let ((_%$e192270%_
                 (##unchecked-structure-ref _%klass192252%_ '11 '#f '#f)))
            (if _%$e192270%_
                (let* ((_%ht192273%_ _%$e192270%_)
                       (_%method192275%_
                        (let ()
                          (##fast-call
                           symbolic-table-ref
                           _%ht192273%_
                           _%id192257%_
                           '#f))))
                  (if (procedure? _%method192275%_)
                      _%method192275%_
                      (if (let* ((_%klass192278%_ _%klass192252%_)
                                 (_%klass192285%_
                                  (let ((_%val192282%_ _%klass192278%_))
                                    _%val192282%_)))
                            (__class-type-metaclass? _%klass192285%_))
                          (let ((_%$e192297%_ _%method192275%_))
                            (if (eq? 'resolved _%$e192297%_)
                                (let ()
                                  (declare (not safe))
                                  (_%metaclass-resolve-method192267%_))
                                (if (eq? 'unknown _%$e192297%_)
                                    '#f
                                    (let ()
                                      (declare (not safe))
                                      (_%metaclass-resolve-method!192268%_)))))
                          '#f)))
                (if (let* ((_%klass192301%_ _%klass192252%_)
                           (_%klass192308%_
                            (let ((_%val192305%_ _%klass192301%_))
                              _%val192305%_)))
                      (__class-type-metaclass? _%klass192308%_))
                    (let ((_%tab192315%_
                           (let ()
                             (##fast-call make-symbolic-table__% '#f '0))))
                      (##unchecked-structure-set!
                       _%klass192252%_
                       _%tab192315%_
                       '11
                       '#f
                       '#f)
                      (let ()
                        (declare (not safe))
                        (_%metaclass-resolve-method!192268%_)))
                    '#f)))))))
  (define direct-method-ref
    (lambda (_%klass192209%_ _%obj192210%_ _%id192211%_)
      (let* ((_%klass192223%_
              (let ((_%val192220%_ _%klass192209%_))
                (if (##structure-instance-of? _%val192220%_ 'class)
                    _%val192220%_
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
                         _%val192220%_))
                      '#!void))))
             (_%id192231%_
              (let ((_%val192228%_ _%id192211%_))
                (if (symbol? _%val192228%_)
                    _%val192228%_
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
                         _%val192228%_))
                      '#!void)))))
        (__direct-method-ref _%klass192223%_ _%obj192210%_ _%id192231%_))))
  (define __mixin-method-ref
    (lambda (_%klass192161%_ _%obj192162%_ _%id192163%_)
      (let* ((_%klass192172%_ _%klass192161%_)
             (_%id192177%_ _%id192163%_)
             (_%mixins192187%_
              (##unchecked-structure-ref _%klass192172%_ '6 '#f '#f))
             (_%obj192190%_ _%obj192162%_)
             (_%id192193%_ _%id192177%_)
             (_%id192200%_ (let ((_%val192197%_ _%id192193%_)) _%val192197%_)))
        (__mixin-find-method _%mixins192187%_ _%obj192190%_ _%id192200%_))))
  (define mixin-method-ref
    (lambda (_%klass192129%_ _%obj192130%_ _%id192131%_)
      (let* ((_%klass192143%_
              (let ((_%val192140%_ _%klass192129%_))
                (if (##structure-instance-of? _%val192140%_ 'class)
                    _%val192140%_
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
                         _%val192140%_))
                      '#!void))))
             (_%id192151%_
              (let ((_%val192148%_ _%id192131%_))
                (if (symbol? _%val192148%_)
                    _%val192148%_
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
                         _%val192148%_))
                      '#!void)))))
        (__mixin-method-ref _%klass192143%_ _%obj192130%_ _%id192151%_))))
  (define __bind-method!__%
    (lambda (_%klass191999%_ _%id192000%_ _%proc192001%_ _%rebind?192002%_)
      (let* ((_%id192011%_ _%id192000%_) (_%proc192016%_ _%proc192001%_))
        (letrec ((_%flush-caches!192026%_
                  (lambda (_%type192072%_)
                    (if (##unchecked-structure-ref _%type192072%_ '12 '#f '#f)
                        (begin
                          (##unchecked-structure-set!
                           _%type192072%_
                           '#f
                           '12
                           '#f
                           '#f)
                          (if (let* ((_%klass192074%_ _%type192072%_)
                                     (_%klass192081%_
                                      (let ((_%val192078%_ _%klass192074%_))
                                        (if (##structure-instance-of?
                                             _%val192078%_
                                             'class)
                                            _%val192078%_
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
                                                 _%val192078%_))
                                              '#!void)))))
                                (__class-type-sealed? _%klass192081%_))
                              (##unchecked-structure-set!
                               _%type192072%_
                               (##fxand (##fxnot class-type-flag-sealed)
                                        (##type-flags _%type192072%_))
                               '3
                               class::t
                               bind-method!)
                              '#!void))
                        '#!void)
                    (if (eq? _%id192011%_
                             (##unchecked-structure-ref
                              _%type192072%_
                              '10
                              '#f
                              '#f))
                        (begin
                          (let ()
                            (declare (not interrupts-enabled))
                            (let _%again192090%_ ((_%spin192093%_ '0))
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
                                  (if (##fx< _%spin192093%_ '10)
                                      (let ()
                                        (##thread-yield!)
                                        (let ((__tmp199586
                                               (##fx+ _%spin192093%_ '1)))
                                          (declare (not safe))
                                          (_%again192090%_ __tmp199586)))
                                      (let ((_%owner192099%_
                                             (##vector-ref
                                              __class-type-properties-lock
                                              '1)))
                                        (if (eq? _%owner192099%_
                                                 (macro-current-thread))
                                            (##thread-deadlock-action!)
                                            (if (macro-thread-end-condvar
                                                 _%owner192099%_)
                                                (let ()
                                                  (##thread-yield!)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%again192090%_ '0)))
                                                (##thread-deadlock-action!))))))))
                          (let ((_%$r192105%_
                                 (##unchecked-structure-set!
                                  _%type192072%_
                                  (if (eq? _%type192072%_ _%klass191999%_)
                                      _%proc192016%_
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
                            _%$r192105%_))
                        '#!void)
                    (if (and _%rebind?192002%_
                             (##unchecked-structure-ref
                              _%type192072%_
                              '13
                              '#f
                              '#f))
                        (##unchecked-structure-set!
                         _%type192072%_
                         '#f
                         '13
                         '#f
                         '#f)
                        '#!void)
                    (let ((_%$%props192109192111%_
                           (##unchecked-structure-ref
                            _%type192072%_
                            '9
                            '#f
                            '#f)))
                      (if _%$%props192109192111%_
                          (let ((_%props192113%_ _%$%props192109192111%_))
                            (for-each
                             _%flush-caches!192026%_
                             (let ()
                               (##fast-call
                                agetq__case1
                                'subclasses:
                                _%props192113%_
                                '()))))
                          '#f))))
                 (_%bind!192027%_
                  (lambda (_%ht192070%_)
                    (if (if _%rebind?192002%_
                            '#f
                            (let ()
                              (##fast-call
                               symbolic-table-ref
                               _%ht192070%_
                               _%id192011%_
                               '#f)))
                        (error '"method already bound"
                               'class:
                               _%klass191999%_
                               'method:
                               _%id192011%_)
                        (begin
                          (let ()
                            (##fast-call
                             symbolic-table-set!
                             _%ht192070%_
                             _%id192011%_
                             _%proc192016%_))
                          (let ()
                            (declare (not safe))
                            (_%flush-caches!192026%_ _%klass191999%_))
                          '#!void)))))
          (if (##structure-instance-of? _%klass191999%_ 'class)
              (let ((_%ht192030%_
                     (##unchecked-structure-ref _%klass191999%_ '11 '#f '#f)))
                (if _%ht192030%_
                    (let ()
                      (declare (not safe))
                      (_%bind!192027%_ _%ht192030%_))
                    (let ((_%ht192032%_
                           (let ()
                             (##fast-call make-symbolic-table__% '#f '0))))
                      (##unchecked-structure-set!
                       _%klass191999%_
                       _%ht192032%_
                       '11
                       '#f
                       '#f)
                      (let ()
                        (declare (not safe))
                        (_%bind!192027%_ _%ht192032%_)))))
              (if (##type? _%klass191999%_)
                  (let* ((_%klass192035%_ (__shadow-class__0 _%klass191999%_))
                         (_%id192038%_ _%id192011%_)
                         (_%proc192041%_ _%proc192016%_)
                         (_%rebind?192044%_ _%rebind?192002%_)
                         (_%id192051%_
                          (let ((_%val192048%_ _%id192038%_)) _%val192048%_))
                         (_%proc192065%_
                          (let ((_%val192062%_ _%proc192041%_))
                            _%val192062%_)))
                    (__bind-method!__%
                     _%klass192035%_
                     _%id192051%_
                     _%proc192065%_
                     _%rebind?192044%_))
                  (error '"bad class; expected class or builtin type"
                         _%klass191999%_)))))))
  (define __bind-method!__0
    (lambda (_%klass192118%_ _%id192119%_ _%proc192120%_)
      (let ((_%rebind?192122%_ '#f))
        (__bind-method!__%
         _%klass192118%_
         _%id192119%_
         _%proc192120%_
         _%rebind?192122%_))))
  (define __bind-method!
    (lambda (_g199587_
             _g199588_
             _g199589_
             #!optional
             (_g199590_ '#!missing-argument))
      (cond ((##eq? _g199590_ '#!missing-argument)
             (__bind-method!__0 _g199587_ _g199588_ _g199589_))
            (else
             (__bind-method!__% _g199587_ _g199588_ _g199589_ _g199590_)))))
  (define bind-method!__%
    (lambda (_%klass191951%_ _%id191952%_ _%proc191953%_ _%rebind?191954%_)
      (let* ((_%id191966%_
              (let ((_%val191963%_ _%id191952%_))
                (if (symbol? _%val191963%_)
                    _%val191963%_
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
                         _%val191963%_))
                      '#!void))))
             (_%proc191974%_
              (let ((_%val191971%_ _%proc191953%_))
                (if (procedure? _%val191971%_)
                    _%val191971%_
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
                         _%val191971%_))
                      '#!void)))))
        (__bind-method!__%
         _%klass191951%_
         _%id191966%_
         _%proc191974%_
         _%rebind?191954%_))))
  (define bind-method!__0
    (lambda (_%klass191987%_ _%id191988%_ _%proc191989%_)
      (let ((_%rebind?191991%_ '#f))
        (bind-method!__%
         _%klass191987%_
         _%id191988%_
         _%proc191989%_
         _%rebind?191991%_))))
  (define bind-method!
    (lambda (_g199591_
             _g199592_
             _g199593_
             #!optional
             (_g199594_ '#!missing-argument))
      (cond ((##eq? _g199594_ '#!missing-argument)
             (bind-method!__0 _g199591_ _g199592_ _g199593_))
            (else (bind-method!__% _g199591_ _g199592_ _g199593_ _g199594_)))))
  (define make-method-specializer-table__%
    (lambda (_%size-hint191932%_ _%seed191933%_)
      (let ()
        (##fast-call
         make-raw-table__1
         _%size-hint191932%_
         procedure-hash
         eq?
         _%seed191933%_))))
  (define make-method-specializer-table__0
    (lambda ()
      (let* ((_%size-hint191939%_ '#f) (_%seed191941%_ '0))
        (make-method-specializer-table__%
         _%size-hint191939%_
         _%seed191941%_))))
  (define make-method-specializer-table__1
    (lambda (_%size-hint191943%_)
      (let ((_%seed191945%_ '0))
        (make-method-specializer-table__%
         _%size-hint191943%_
         _%seed191945%_))))
  (define make-method-specializer-table
    (lambda (#!optional
             (_g199595_ '#!missing-argument)
             (_g199596_ '#!missing-argument))
      (cond ((##eq? _g199595_ '#!missing-argument)
             (make-method-specializer-table__0))
            ((##eq? _g199596_ '#!missing-argument)
             (make-method-specializer-table__1 _g199595_))
            (else (make-method-specializer-table__% _g199595_ _g199596_)))))
  (define make-method-specializer-table/lock__%
    (lambda (_%size-hint191912%_ _%seed191914%_)
      (let ()
        (##fast-call
         make-raw-table/lock__%
         _%size-hint191912%_
         procedure-hash
         eq?
         _%seed191914%_))))
  (define make-method-specializer-table/lock__0
    (lambda ()
      (let* ((_%size-hint191920%_ '#f) (_%seed191922%_ '0))
        (make-method-specializer-table/lock__%
         _%size-hint191920%_
         _%seed191922%_))))
  (define make-method-specializer-table/lock__1
    (lambda (_%size-hint191924%_)
      (let ((_%seed191926%_ '0))
        (make-method-specializer-table/lock__%
         _%size-hint191924%_
         _%seed191926%_))))
  (define make-method-specializer-table/lock
    (lambda (#!optional
             (_g199597_ '#!missing-argument)
             (_g199598_ '#!missing-argument))
      (cond ((##eq? _g199597_ '#!missing-argument)
             (make-method-specializer-table/lock__0))
            ((##eq? _g199598_ '#!missing-argument)
             (make-method-specializer-table/lock__1 _g199597_))
            (else
             (make-method-specializer-table/lock__% _g199597_ _g199598_)))))
  (define method-specializer-table-ref
    (lambda (_%tab191865%_ _%key191866%_ _%default191867%_)
      (let ((_%table191869%_
             (let () (##fast-call &raw-table-table _%tab191865%_)))
            (_%seed191870%_
             (let () (##fast-call &raw-table-seed _%tab191865%_))))
        (let* ((_%h191872%_
                (fxxor (let () (##fast-call procedure-hash _%key191866%_))
                       _%seed191870%_))
               (_%size191875%_ (vector-length _%table191869%_))
               (_%entries191878%_ (##fxquotient _%size191875%_ '2))
               (_%start191881%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h191872%_ _%entries191878%_)
                 '1)))
          (let _%loop191885%_ ((_%probe191888%_ _%start191881%_)
                               (_%i191890%_ '1)
                               (_%deleted191892%_ '#f))
            (let ((_%k191895%_ (vector-ref _%table191869%_ _%probe191888%_)))
              (if (eq? _%k191895%_ (macro-unused-obj))
                  _%default191867%_
                  (if (eq? _%k191895%_ (macro-deleted-obj))
                      (let ((__tmp199601
                             (let ((_%next-probe191900%_
                                    (fx+ _%start191881%_
                                         _%i191890%_
                                         (let ((_g197967_ _%i191890%_)
                                               (_g197968_ _%i191890%_))
                                           (let ((_g197969_
                                                  (##fx*? _g197967_
                                                          _g197968_)))
                                             (if _g197969_
                                                 _g197969_
                                                 (fx* _g197967_
                                                      _g197968_)))))))
                               (fxmodulo _%next-probe191900%_ _%size191875%_)))
                            (__tmp199600
                             (let ((_g197970_ _%i191890%_) (_g197971_ '1))
                               (let ((_g197972_ (##fx+? _g197970_ _g197971_)))
                                 (if _g197972_
                                     _g197972_
                                     (fx+ _g197970_ _g197971_)))))
                            (__tmp199599
                             (let ((_%$e191903%_ _%deleted191892%_))
                               (if _%$e191903%_
                                   _%$e191903%_
                                   _%probe191888%_))))
                        (declare (not safe))
                        (_%loop191885%_ __tmp199601 __tmp199600 __tmp199599))
                      (if (eq? _%key191866%_ _%k191895%_)
                          (vector-ref
                           _%table191869%_
                           (let ((_g197973_ _%probe191888%_) (_g197974_ '1))
                             (let ((_g197975_ (##fx+? _g197973_ _g197974_)))
                               (if _g197975_
                                   _g197975_
                                   (fx+ _g197973_ _g197974_)))))
                          (let ((__tmp199603
                                 (let ((_%next-probe191908%_
                                        (fx+ _%start191881%_
                                             _%i191890%_
                                             (let ((_g197976_ _%i191890%_)
                                                   (_g197977_ _%i191890%_))
                                               (let ((_g197978_
                                                      (##fx*? _g197976_
                                                              _g197977_)))
                                                 (if _g197978_
                                                     _g197978_
                                                     (fx* _g197976_
                                                          _g197977_)))))))
                                   (fxmodulo
                                    _%next-probe191908%_
                                    _%size191875%_)))
                                (__tmp199602
                                 (let ((_g197979_ _%i191890%_) (_g197980_ '1))
                                   (let ((_g197981_
                                          (##fx+? _g197979_ _g197980_)))
                                     (if _g197981_
                                         _g197981_
                                         (fx+ _g197979_ _g197980_))))))
                            (declare (not safe))
                            (_%loop191885%_
                             __tmp199603
                             __tmp199602
                             _%deleted191892%_)))))))))))
  (define method-specializer-table-ref/lock
    (lambda (_%tab191836%_ _%key191837%_ _%default191838%_)
      (let ((_%lock191840%_
             (let () (##fast-call &raw-table-lock _%tab191836%_))))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again191845%_ ((_%spin191848%_ '0))
            (if (##fx= (##vector-cas! _%lock191840%_ '0 '1 '0) '0)
                (##vector-set! _%lock191840%_ '1 (current-thread))
                (if (##fx< _%spin191848%_ '10)
                    (let ()
                      (##thread-yield!)
                      (let ((__tmp199604 (##fx+ _%spin191848%_ '1)))
                        (declare (not safe))
                        (_%again191845%_ __tmp199604)))
                    (let ((_%owner191854%_ (##vector-ref _%lock191840%_ '1)))
                      (if (eq? _%owner191854%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner191854%_)
                              (let ()
                                (##thread-yield!)
                                (let ()
                                  (declare (not safe))
                                  (_%again191845%_ '0)))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r191860%_
               (method-specializer-table-ref
                _%tab191836%_
                _%key191837%_
                _%default191838%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock191840%_ '1 '#f)
              (##vector-cas! _%lock191840%_ '0 '0 '1)))
          _%$r191860%_))))
  (define __method-specializer-table-set!
    (lambda (_%tab191788%_ _%key191789%_ _%value191790%_)
      (let ((_%table191792%_
             (let () (##fast-call &raw-table-table _%tab191788%_)))
            (_%seed191793%_
             (let () (##fast-call &raw-table-seed _%tab191788%_))))
        (let* ((_%h191795%_
                (fxxor (let () (##fast-call procedure-hash _%key191789%_))
                       _%seed191793%_))
               (_%size191798%_ (vector-length _%table191792%_))
               (_%entries191801%_ (##fxquotient _%size191798%_ '2))
               (_%start191804%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h191795%_ _%entries191801%_)
                 '1)))
          (let _%loop191808%_ ((_%probe191811%_ _%start191804%_)
                               (_%i191813%_ '1)
                               (_%deleted191815%_ '#f))
            (let ((_%k191818%_ (vector-ref _%table191792%_ _%probe191811%_)))
              (if (eq? _%k191818%_ (macro-unused-obj))
                  (if _%deleted191815%_
                      (begin
                        (vector-set!
                         _%table191792%_
                         _%deleted191815%_
                         _%key191789%_)
                        (vector-set!
                         _%table191792%_
                         (fx+ _%deleted191815%_ '1)
                         _%value191790%_)
                        (let ((__tmp199605
                               (let ((_g197984_
                                      (let ()
                                        (##fast-call
                                         &raw-table-count
                                         _%tab191788%_)))
                                     (_g197985_ '1))
                                 (let ((_g197986_
                                        (##fx+? _g197984_ _g197985_)))
                                   (if _g197986_
                                       _g197986_
                                       (fx+ _g197984_ _g197985_))))))
                          (##fast-call
                           &raw-table-count-set!
                           _%tab191788%_
                           __tmp199605)))
                      (begin
                        (vector-set!
                         _%table191792%_
                         _%probe191811%_
                         _%key191789%_)
                        (vector-set!
                         _%table191792%_
                         (let ((_g197987_ _%probe191811%_) (_g197988_ '1))
                           (let ((_g197989_ (##fx+? _g197987_ _g197988_)))
                             (if _g197989_
                                 _g197989_
                                 (fx+ _g197987_ _g197988_))))
                         _%value191790%_)
                        (let ()
                          (let ((__tmp199606
                                 (let ((_g197991_
                                        (let ()
                                          (##fast-call
                                           &raw-table-free
                                           _%tab191788%_)))
                                       (_g197992_ '1))
                                   (let ((_g197993_
                                          (##fx-? _g197991_ _g197992_)))
                                     (if _g197993_
                                         _g197993_
                                         (fx- _g197991_ _g197992_))))))
                            (##fast-call
                             &raw-table-free-set!
                             _%tab191788%_
                             __tmp199606))
                          (let ((__tmp199607
                                 (let ((_g197995_
                                        (let ()
                                          (##fast-call
                                           &raw-table-count
                                           _%tab191788%_)))
                                       (_g197996_ '1))
                                   (let ((_g197997_
                                          (##fx+? _g197995_ _g197996_)))
                                     (if _g197997_
                                         _g197997_
                                         (fx+ _g197995_ _g197996_))))))
                            (##fast-call
                             &raw-table-count-set!
                             _%tab191788%_
                             __tmp199607)))))
                  (if (eq? _%k191818%_ (macro-deleted-obj))
                      (let ((__tmp199610
                             (let ((_%next-probe191825%_
                                    (fx+ _%start191804%_
                                         _%i191813%_
                                         (let ((_g197998_ _%i191813%_)
                                               (_g197999_ _%i191813%_))
                                           (let ((_g198000_
                                                  (##fx*? _g197998_
                                                          _g197999_)))
                                             (if _g198000_
                                                 _g198000_
                                                 (fx* _g197998_
                                                      _g197999_)))))))
                               (fxmodulo _%next-probe191825%_ _%size191798%_)))
                            (__tmp199609
                             (let ((_g198001_ _%i191813%_) (_g198002_ '1))
                               (let ((_g198003_ (##fx+? _g198001_ _g198002_)))
                                 (if _g198003_
                                     _g198003_
                                     (fx+ _g198001_ _g198002_)))))
                            (__tmp199608
                             (let ((_%$e191828%_ _%deleted191815%_))
                               (if _%$e191828%_
                                   _%$e191828%_
                                   _%probe191811%_))))
                        (declare (not safe))
                        (_%loop191808%_ __tmp199610 __tmp199609 __tmp199608))
                      (if (eq? _%key191789%_ _%k191818%_)
                          (let ()
                            (vector-set!
                             _%table191792%_
                             _%probe191811%_
                             _%key191789%_)
                            (vector-set!
                             _%table191792%_
                             (let ((_g198004_ _%probe191811%_) (_g198005_ '1))
                               (let ((_g198006_ (##fx+? _g198004_ _g198005_)))
                                 (if _g198006_
                                     _g198006_
                                     (fx+ _g198004_ _g198005_))))
                             _%value191790%_))
                          (let ((__tmp199612
                                 (let ((_%next-probe191833%_
                                        (fx+ _%start191804%_
                                             _%i191813%_
                                             (let ((_g198007_ _%i191813%_)
                                                   (_g198008_ _%i191813%_))
                                               (let ((_g198009_
                                                      (##fx*? _g198007_
                                                              _g198008_)))
                                                 (if _g198009_
                                                     _g198009_
                                                     (fx* _g198007_
                                                          _g198008_)))))))
                                   (fxmodulo
                                    _%next-probe191833%_
                                    _%size191798%_)))
                                (__tmp199611
                                 (let ((_g198010_ _%i191813%_) (_g198011_ '1))
                                   (let ((_g198012_
                                          (##fx+? _g198010_ _g198011_)))
                                     (if _g198012_
                                         _g198012_
                                         (fx+ _g198010_ _g198011_))))))
                            (declare (not safe))
                            (_%loop191808%_
                             __tmp199612
                             __tmp199611
                             _%deleted191815%_)))))))))))
  (define method-specializer-table-set!
    (lambda (_%tab191784%_ _%key191785%_ _%value191786%_)
      (if (##fx< (let () (##fast-call &raw-table-free _%tab191784%_))
                 (##fxquotient
                  (vector-length
                   (let () (##fast-call &raw-table-table _%tab191784%_)))
                  '4))
          (let () (##fast-call __raw-table-rehash! _%tab191784%_))
          '#!void)
      (__method-specializer-table-set!
       _%tab191784%_
       _%key191785%_
       _%value191786%_)))
  (define method-specializer-table-set!/lock
    (lambda (_%tab191754%_ _%key191755%_ _%value191756%_)
      (let ((_%lock191759%_
             (let () (##fast-call &raw-table-lock _%tab191754%_))))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again191764%_ ((_%spin191767%_ '0))
            (if (##fx= (##vector-cas! _%lock191759%_ '0 '1 '0) '0)
                (##vector-set! _%lock191759%_ '1 (current-thread))
                (if (##fx< _%spin191767%_ '10)
                    (let ()
                      (##thread-yield!)
                      (let ((__tmp199613 (##fx+ _%spin191767%_ '1)))
                        (declare (not safe))
                        (_%again191764%_ __tmp199613)))
                    (let ((_%owner191773%_ (##vector-ref _%lock191759%_ '1)))
                      (if (eq? _%owner191773%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner191773%_)
                              (let ()
                                (##thread-yield!)
                                (let ()
                                  (declare (not safe))
                                  (_%again191764%_ '0)))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r191779%_
               (method-specializer-table-set!
                _%tab191754%_
                _%key191755%_
                _%value191756%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock191759%_ '1 '#f)
              (##vector-cas! _%lock191759%_ '0 '0 '1)))
          _%$r191779%_))))
  (define __method-specializer-table-update!
    (lambda (_%tab191695%_
             _%key191696%_
             _%method-specializer-table-update!191697%_
             _%default191698%_)
      (let ((_%table191700%_
             (let () (##fast-call &raw-table-table _%tab191695%_)))
            (_%seed191701%_
             (let () (##fast-call &raw-table-seed _%tab191695%_))))
        (let* ((_%h191703%_
                (fxxor (let () (##fast-call procedure-hash _%key191696%_))
                       _%seed191701%_))
               (_%size191706%_ (vector-length _%table191700%_))
               (_%entries191709%_ (##fxquotient _%size191706%_ '2))
               (_%start191712%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h191703%_ _%entries191709%_)
                 '1)))
          (let _%loop191716%_ ((_%probe191719%_ _%start191712%_)
                               (_%i191721%_ '1)
                               (_%deleted191723%_ '#f))
            (let ((_%k191726%_ (vector-ref _%table191700%_ _%probe191719%_)))
              (if (eq? _%k191726%_ (macro-unused-obj))
                  (let ((_%value191733%_
                         (_%method-specializer-table-update!191697%_
                          _%default191698%_))
                        (_%slot191735%_
                         (let ((_%$e191730%_ _%deleted191723%_))
                           (if _%$e191730%_ _%$e191730%_ _%probe191719%_))))
                    (vector-set! _%table191700%_ _%slot191735%_ _%key191696%_)
                    (vector-set!
                     _%table191700%_
                     (fx+ _%slot191735%_ '1)
                     _%value191733%_)
                    (if _%deleted191723%_
                        (let ((__tmp199614
                               (let ((_g198016_
                                      (let ()
                                        (##fast-call
                                         &raw-table-count
                                         _%tab191695%_)))
                                     (_g198017_ '1))
                                 (let ((_g198018_
                                        (##fx+? _g198016_ _g198017_)))
                                   (if _g198018_
                                       _g198018_
                                       (fx+ _g198016_ _g198017_))))))
                          (##fast-call
                           &raw-table-count-set!
                           _%tab191695%_
                           __tmp199614))
                        (let ()
                          (let ((__tmp199615
                                 (let ((_g198020_
                                        (let ()
                                          (##fast-call
                                           &raw-table-free
                                           _%tab191695%_)))
                                       (_g198021_ '1))
                                   (let ((_g198022_
                                          (##fx-? _g198020_ _g198021_)))
                                     (if _g198022_
                                         _g198022_
                                         (fx- _g198020_ _g198021_))))))
                            (##fast-call
                             &raw-table-free-set!
                             _%tab191695%_
                             __tmp199615))
                          (let ((__tmp199616
                                 (let ((_g198024_
                                        (let ()
                                          (##fast-call
                                           &raw-table-count
                                           _%tab191695%_)))
                                       (_g198025_ '1))
                                   (let ((_g198026_
                                          (##fx+? _g198024_ _g198025_)))
                                     (if _g198026_
                                         _g198026_
                                         (fx+ _g198024_ _g198025_))))))
                            (##fast-call
                             &raw-table-count-set!
                             _%tab191695%_
                             __tmp199616)))))
                  (if (eq? _%k191726%_ (macro-deleted-obj))
                      (let ((__tmp199619
                             (let ((_%next-probe191741%_
                                    (fx+ _%start191712%_
                                         _%i191721%_
                                         (let ((_g198027_ _%i191721%_)
                                               (_g198028_ _%i191721%_))
                                           (let ((_g198029_
                                                  (##fx*? _g198027_
                                                          _g198028_)))
                                             (if _g198029_
                                                 _g198029_
                                                 (fx* _g198027_
                                                      _g198028_)))))))
                               (fxmodulo _%next-probe191741%_ _%size191706%_)))
                            (__tmp199618
                             (let ((_g198030_ _%i191721%_) (_g198031_ '1))
                               (let ((_g198032_ (##fx+? _g198030_ _g198031_)))
                                 (if _g198032_
                                     _g198032_
                                     (fx+ _g198030_ _g198031_)))))
                            (__tmp199617
                             (let ((_%$e191744%_ _%deleted191723%_))
                               (if _%$e191744%_
                                   _%$e191744%_
                                   _%probe191719%_))))
                        (declare (not safe))
                        (_%loop191716%_ __tmp199619 __tmp199618 __tmp199617))
                      (if (eq? _%key191696%_ _%k191726%_)
                          (let ((_%value191748%_
                                 (_%method-specializer-table-update!191697%_
                                  (vector-ref
                                   _%table191700%_
                                   (let ((_g198033_ _%probe191719%_)
                                         (_g198034_ '1))
                                     (let ((_g198035_
                                            (##fx+? _g198033_ _g198034_)))
                                       (if _g198035_
                                           _g198035_
                                           (fx+ _g198033_ _g198034_))))))))
                            (vector-set!
                             _%table191700%_
                             _%probe191719%_
                             _%key191696%_)
                            (vector-set!
                             _%table191700%_
                             (let ((_g198036_ _%probe191719%_) (_g198037_ '1))
                               (let ((_g198038_ (##fx+? _g198036_ _g198037_)))
                                 (if _g198038_
                                     _g198038_
                                     (fx+ _g198036_ _g198037_))))
                             _%value191748%_))
                          (let ((__tmp199621
                                 (let ((_%next-probe191751%_
                                        (fx+ _%start191712%_
                                             _%i191721%_
                                             (let ((_g198039_ _%i191721%_)
                                                   (_g198040_ _%i191721%_))
                                               (let ((_g198041_
                                                      (##fx*? _g198039_
                                                              _g198040_)))
                                                 (if _g198041_
                                                     _g198041_
                                                     (fx* _g198039_
                                                          _g198040_)))))))
                                   (fxmodulo
                                    _%next-probe191751%_
                                    _%size191706%_)))
                                (__tmp199620
                                 (let ((_g198042_ _%i191721%_) (_g198043_ '1))
                                   (let ((_g198044_
                                          (##fx+? _g198042_ _g198043_)))
                                     (if _g198044_
                                         _g198044_
                                         (fx+ _g198042_ _g198043_))))))
                            (declare (not safe))
                            (_%loop191716%_
                             __tmp199621
                             __tmp199620
                             _%deleted191723%_)))))))))))
  (define method-specializer-table-update!
    (lambda (_%tab191690%_
             _%key191691%_
             _%method-specializer-table-update!191692%_
             _%default191693%_)
      (if (##fx< (let () (##fast-call &raw-table-free _%tab191690%_))
                 (##fxquotient
                  (vector-length
                   (let () (##fast-call &raw-table-table _%tab191690%_)))
                  '4))
          (let () (##fast-call __raw-table-rehash! _%tab191690%_))
          '#!void)
      (__method-specializer-table-update!
       _%tab191690%_
       _%key191691%_
       _%method-specializer-table-update!191692%_
       _%default191693%_)))
  (define method-specializer-table-update!/lock
    (lambda (_%tab191659%_
             _%key191660%_
             _%method-specializer-table-update!191661%_
             _%default191662%_)
      (let ((_%lock191665%_
             (let () (##fast-call &raw-table-lock _%tab191659%_))))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again191670%_ ((_%spin191673%_ '0))
            (if (##fx= (##vector-cas! _%lock191665%_ '0 '1 '0) '0)
                (##vector-set! _%lock191665%_ '1 (current-thread))
                (if (##fx< _%spin191673%_ '10)
                    (let ()
                      (##thread-yield!)
                      (let ((__tmp199622 (##fx+ _%spin191673%_ '1)))
                        (declare (not safe))
                        (_%again191670%_ __tmp199622)))
                    (let ((_%owner191679%_ (##vector-ref _%lock191665%_ '1)))
                      (if (eq? _%owner191679%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner191679%_)
                              (let ()
                                (##thread-yield!)
                                (let ()
                                  (declare (not safe))
                                  (_%again191670%_ '0)))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r191685%_
               (_%method-specializer-table-update!191661%_
                _%tab191659%_
                _%key191660%_
                _%method-specializer-table-update!191661%_
                _%default191662%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock191665%_ '1 '#f)
              (##vector-cas! _%lock191665%_ '0 '0 '1)))
          _%$r191685%_))))
  (define method-specializer-table-delete!
    (lambda (_%tab191616%_ _%key191617%_)
      (let ((_%table191619%_
             (let () (##fast-call &raw-table-table _%tab191616%_)))
            (_%seed191621%_
             (let () (##fast-call &raw-table-seed _%tab191616%_))))
        (let* ((_%h191624%_
                (fxxor (let () (##fast-call procedure-hash _%key191617%_))
                       _%seed191621%_))
               (_%size191627%_ (vector-length _%table191619%_))
               (_%entries191630%_ (##fxquotient _%size191627%_ '2))
               (_%start191633%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h191624%_ _%entries191630%_)
                 '1)))
          (let _%loop191637%_ ((_%probe191640%_ _%start191633%_)
                               (_%i191642%_ '1))
            (let ((_%k191645%_ (vector-ref _%table191619%_ _%probe191640%_)))
              (if (eq? _%k191645%_ (macro-unused-obj))
                  '#!void
                  (if (eq? _%k191645%_ (macro-deleted-obj))
                      (let ((__tmp199624
                             (let ((_%next-probe191650%_
                                    (fx+ _%start191633%_
                                         _%i191642%_
                                         (let ((_g198047_ _%i191642%_)
                                               (_g198048_ _%i191642%_))
                                           (let ((_g198049_
                                                  (##fx*? _g198047_
                                                          _g198048_)))
                                             (if _g198049_
                                                 _g198049_
                                                 (fx* _g198047_
                                                      _g198048_)))))))
                               (fxmodulo _%next-probe191650%_ _%size191627%_)))
                            (__tmp199623
                             (let ((_g198050_ _%i191642%_) (_g198051_ '1))
                               (let ((_g198052_ (##fx+? _g198050_ _g198051_)))
                                 (if _g198052_
                                     _g198052_
                                     (fx+ _g198050_ _g198051_))))))
                        (declare (not safe))
                        (_%loop191637%_ __tmp199624 __tmp199623))
                      (if (eq? _%key191617%_ _%k191645%_)
                          (let ()
                            (vector-set!
                             _%table191619%_
                             _%probe191640%_
                             (macro-deleted-obj))
                            (vector-set!
                             _%table191619%_
                             (let ((_g198053_ _%probe191640%_) (_g198054_ '1))
                               (let ((_g198055_ (##fx+? _g198053_ _g198054_)))
                                 (if _g198055_
                                     _g198055_
                                     (fx+ _g198053_ _g198054_))))
                             (macro-absent-obj))
                            (let ((__tmp199625
                                   (let ((_g198057_
                                          (let ()
                                            (##fast-call
                                             &raw-table-count
                                             _%tab191616%_)))
                                         (_g198058_ '1))
                                     (let ((_g198059_
                                            (##fx-? _g198057_ _g198058_)))
                                       (if _g198059_
                                           _g198059_
                                           (fx- _g198057_ _g198058_))))))
                              (##fast-call
                               &raw-table-count-set!
                               _%tab191616%_
                               __tmp199625)))
                          (let ((__tmp199627
                                 (let ((_%next-probe191656%_
                                        (fx+ _%start191633%_
                                             _%i191642%_
                                             (let ((_g198060_ _%i191642%_)
                                                   (_g198061_ _%i191642%_))
                                               (let ((_g198062_
                                                      (##fx*? _g198060_
                                                              _g198061_)))
                                                 (if _g198062_
                                                     _g198062_
                                                     (fx* _g198060_
                                                          _g198061_)))))))
                                   (fxmodulo
                                    _%next-probe191656%_
                                    _%size191627%_)))
                                (__tmp199626
                                 (let ((_g198063_ _%i191642%_) (_g198064_ '1))
                                   (let ((_g198065_
                                          (##fx+? _g198063_ _g198064_)))
                                     (if _g198065_
                                         _g198065_
                                         (fx+ _g198063_ _g198064_))))))
                            (declare (not safe))
                            (_%loop191637%_ __tmp199627 __tmp199626)))))))))))
  (define method-specializer-table-delete!/lock
    (lambda (_%tab191586%_ _%key191588%_)
      (let ((_%lock191591%_
             (let () (##fast-call &raw-table-lock _%tab191586%_))))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again191596%_ ((_%spin191599%_ '0))
            (if (##fx= (##vector-cas! _%lock191591%_ '0 '1 '0) '0)
                (##vector-set! _%lock191591%_ '1 (current-thread))
                (if (##fx< _%spin191599%_ '10)
                    (let ()
                      (##thread-yield!)
                      (let ((__tmp199628 (##fx+ _%spin191599%_ '1)))
                        (declare (not safe))
                        (_%again191596%_ __tmp199628)))
                    (let ((_%owner191605%_ (##vector-ref _%lock191591%_ '1)))
                      (if (eq? _%owner191605%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner191605%_)
                              (let ()
                                (##thread-yield!)
                                (let ()
                                  (declare (not safe))
                                  (_%again191596%_ '0)))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r191611%_
               (method-specializer-table-delete! _%tab191586%_ _%key191588%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock191591%_ '1 '#f)
              (##vector-cas! _%lock191591%_ '0 '0 '1)))
          _%$r191611%_))))
  (define __method-specializers (make-method-specializer-table/lock__% '#f '0))
  (define bind-specializer!
    (lambda (_%method-proc191583%_ _%specializer191584%_)
      (method-specializer-table-set!/lock
       __method-specializers
       _%method-proc191583%_
       _%specializer191584%_)))
  (define __lookup-method-specializer
    (lambda (_%proc191581%_)
      (method-specializer-table-ref/lock
       __method-specializers
       _%proc191581%_
       '#f)))
  (define __specialize-class
    (lambda (_%klass191554%_)
      (let* ((_%klass191563%_ _%klass191554%_)
             (_%$e191575%_
              (##unchecked-structure-ref _%klass191563%_ '12 '#f '#f)))
        (if _%$e191575%_
            _%$e191575%_
            (let ((_%method-table191579%_
                   (___specialize-class _%klass191563%_)))
              (##unchecked-structure-set!
               _%klass191563%_
               _%method-table191579%_
               '12
               '#f
               '#f)
              _%method-table191579%_)))))
  (define specialize-class
    (lambda (_%klass191530%_)
      (let ((_%klass191542%_
             (let ((_%val191539%_ _%klass191530%_))
               (if (##structure-instance-of? _%val191539%_ 'class)
                   _%val191539%_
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
                        _%val191539%_))
                     '#!void)))))
        (__specialize-class _%klass191542%_))))
  (define __specialize-method
    (lambda (_%klass191514%_
             _%method-table191515%_
             _%method191516%_
             _%proc191517%_)
      (let ((_%$e191519%_
             (let ()
               (##fast-call
                symbolic-table-ref
                _%method-table191515%_
                _%method191516%_
                '#f))))
        (if _%$e191519%_
            _%$e191519%_
            (let ((_%$e191522%_ (__lookup-method-specializer _%proc191517%_)))
              (if _%$e191522%_
                  (let* ((_%specialize191525%_ _%$e191522%_)
                         (_%specialized-proc191527%_
                          (_%specialize191525%_
                           _%klass191514%_
                           _%method-table191515%_)))
                    (##fast-call
                     symbolic-table-set!
                     _%method-table191515%_
                     _%method191516%_
                     _%specialized-proc191527%_))
                  (let ()
                    (##fast-call
                     symbolic-table-set!
                     _%method-table191515%_
                     _%method191516%_
                     _%proc191517%_))))))))
  (define ___specialize-class
    (lambda (_%klass191394%_)
      (if (##structure-instance-of? _%klass191394%_ 'class)
          (if (let* ((_%klass191397%_ _%klass191394%_)
                     (_%klass191404%_
                      (let ((_%val191401%_ _%klass191397%_)) _%val191401%_)))
                (__class-type-metaclass? _%klass191404%_))
              (let* ((_%obj191412%_ _%klass191394%_)
                     (_%id191415%_ 'specialize-class)
                     (_%args191418%_ '())
                     (_%id191425%_
                      (let ((_%val191422%_ _%id191415%_)) _%val191422%_)))
                (##apply __call-method
                         _%obj191412%_
                         _%id191425%_
                         _%args191418%_))
              (if (let* ((_%pred191437%_ class-type-metaclass?)
                         (_%lst191440%_
                          (##unchecked-structure-ref
                           _%klass191394%_
                           '6
                           '#f
                           '#f)))
                    (##fast-call __find _%pred191437%_ _%lst191440%_))
                  (error '"cannot specialize class that extends metaclass without a metaclass"
                         _%klass191394%_)
                  (let ((_%method-table191448%_
                         (let () (##fast-call make-symbolic-table__% '#f '0))))
                    (let _%loop191450%_ ((_%rest191452%_
                                          (let* ((_%klass191499%_
                                                  _%klass191394%_)
                                                 (_%klass191506%_
                                                  (let ((_%val191503%_
                                                         _%klass191499%_))
                                                    _%val191503%_)))
                                            (__class-precedence-list
                                             _%klass191506%_))))
                      (let* ((_%$%rest191453191461%_ _%rest191452%_)
                             (_%$%else191455191469%_
                              (lambda () _%method-table191448%_))
                             (_%$%K191457191487%_
                              (lambda (_%rest191472%_ _%xklass191473%_)
                                (let ((_%$%xmethod-table191474191476%_
                                       (##unchecked-structure-ref
                                        _%xklass191473%_
                                        '11
                                        '#f
                                        '#f)))
                                  (if _%$%xmethod-table191474191476%_
                                      (let* ((_%xmethod-table191478%_
                                              _%$%xmethod-table191474191476%_)
                                             (__tmp199629
                                              (lambda (_%$%g191479191482%_
                                                       _%$%g191480191484%_)
                                                (__specialize-method
                                                 _%klass191394%_
                                                 _%method-table191448%_
                                                 _%$%g191479191482%_
                                                 _%$%g191480191484%_))))
                                        (##fast-call
                                         raw-table-for-each
                                         _%xmethod-table191478%_
                                         __tmp199629))
                                      '#f))
                                (let ()
                                  (declare (not safe))
                                  (_%loop191450%_ _%rest191472%_)))))
                        (if (pair? _%$%rest191453191461%_)
                            (let ((_%$%hd191458191490%_
                                   (##car _%$%rest191453191461%_))
                                  (_%$%tl191459191492%_
                                   (##cdr _%$%rest191453191461%_)))
                              (let* ((_%xklass191495%_ _%$%hd191458191490%_)
                                     (_%rest191497%_ _%$%tl191459191492%_))
                                (declare (not safe))
                                (_%$%K191457191487%_
                                 _%rest191497%_
                                 _%xklass191495%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else191455191469%_))))))))
          (if (##type? _%klass191394%_)
              (__specialize-class (__shadow-class__0 _%klass191394%_))
              (error '"bad class; cannot specialize" _%klass191394%_)))))
  (define __seal-class!
    (lambda (_%klass191269%_)
      (let ((_%klass191278%_ _%klass191269%_))
        (if (let* ((_%klass191290%_ _%klass191278%_)
                   (_%klass191297%_
                    (let ((_%val191294%_ _%klass191290%_)) _%val191294%_)))
              (__class-type-sealed? _%klass191297%_))
            '#!void
            (begin
              (if (let* ((_%klass191304%_ _%klass191278%_)
                         (_%klass191311%_
                          (let ((_%val191308%_ _%klass191304%_))
                            _%val191308%_)))
                    (__class-type-metaclass? _%klass191311%_))
                  (let ()
                    (let* ((_%obj191318%_ _%klass191278%_)
                           (_%id191321%_ 'seal-class!)
                           (_%args191324%_ '())
                           (_%id191331%_
                            (let ((_%val191328%_ _%id191321%_))
                              _%val191328%_)))
                      (##apply __call-method
                               _%obj191318%_
                               _%id191331%_
                               _%args191324%_))
                    (let* ((_%klass191340%_ _%klass191278%_)
                           (_%klass191347%_
                            (let ((_%val191344%_ _%klass191340%_))
                              _%val191344%_)))
                      (__specialize-class _%klass191347%_)))
                  (if (let* ((_%pred191356%_ class-type-metaclass?)
                             (_%lst191359%_
                              (##unchecked-structure-ref
                               _%klass191278%_
                               '6
                               '#f
                               '#f)))
                        (##fast-call __find _%pred191356%_ _%lst191359%_))
                      (error '"cannot seal class that extends metaclass without a metaclass"
                             _%klass191278%_)
                      (let* ((_%klass191367%_ _%klass191278%_)
                             (_%klass191374%_
                              (let ((_%val191371%_ _%klass191367%_))
                                _%val191371%_)))
                        (__specialize-class _%klass191374%_))))
              (let* ((_%klass191381%_ _%klass191278%_)
                     (_%klass191388%_
                      (let ((_%val191385%_ _%klass191381%_)) _%val191385%_)))
                (__class-type-seal! _%klass191388%_)))))))
  (define seal-class!
    (lambda (_%klass191245%_)
      (let ((_%klass191257%_
             (let ((_%val191254%_ _%klass191245%_))
               (if (##structure-instance-of? _%val191254%_ 'class)
                   _%val191254%_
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
                        _%val191254%_))
                     '#!void)))))
        (__seal-class! _%klass191257%_))))
  (define __next-method
    (lambda (_%subklass191103%_ _%obj191104%_ _%id191105%_)
      (let* ((_%subklass191114%_ _%subklass191103%_)
             (_%id191119%_ _%id191105%_))
        (letrec ((_%find-next-method191129%_
                  (lambda (_%klass191131%_)
                    (let _%lp191133%_ ((_%rest191135%_
                                        (let* ((_%klass191232%_
                                                _%klass191131%_)
                                               (_%klass191239%_
                                                (let ((_%val191236%_
                                                       _%klass191232%_))
                                                  (if (##structure-instance-of?
                                                       _%val191236%_
                                                       'class)
                                                      _%val191236%_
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
                                                           _%val191236%_))
                                                        '#!void)))))
                                          (__class-precedence-list
                                           _%klass191239%_))))
                      (let* ((_%$%rest191136191144%_ _%rest191135%_)
                             (_%$%else191138191152%_ (lambda () '#f))
                             (_%$%K191140191220%_
                              (lambda (_%rest191155%_ _%klass191156%_)
                                (if (eq? (##type-id _%subklass191114%_)
                                         (##type-id _%klass191156%_))
                                    (let* ((_%f191211%_
                                            (lambda (_%$%g191177191179%_)
                                              (let* ((_%klass191182%_
                                                      _%$%g191177191179%_)
                                                     (_%obj191185%_
                                                      _%obj191104%_)
                                                     (_%id191188%_
                                                      _%id191119%_)
                                                     (_%klass191195%_
                                                      (let ((_%val191192%_
                                                             _%klass191182%_))
                                                        (if (##structure-instance-of?
                                                             _%val191192%_
                                                             'class)
                                                            _%val191192%_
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
                         _%val191192%_))
                      '#!void))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%id191207%_
                                                      (let ((_%val191204%_
                                                             _%id191188%_))
                                                        _%val191204%_)))
                                                (__direct-method-ref
                                                 _%klass191195%_
                                                 _%obj191185%_
                                                 _%id191207%_))))
                                           (_%lst191214%_ _%rest191155%_))
                                      (##fast-call
                                       __ormap__case0
                                       _%f191211%_
                                       _%lst191214%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%lp191133%_ _%rest191155%_))))))
                        (if (pair? _%$%rest191136191144%_)
                            (let ((_%$%hd191141191223%_
                                   (##car _%$%rest191136191144%_))
                                  (_%$%tl191142191225%_
                                   (##cdr _%$%rest191136191144%_)))
                              (let* ((_%klass191228%_ _%$%hd191141191223%_)
                                     (_%rest191230%_ _%$%tl191142191225%_))
                                (declare (not safe))
                                (_%$%K191140191220%_
                                 _%rest191230%_
                                 _%klass191228%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else191138191152%_))))))))
          (let ((__tmp199630 (class-of _%obj191104%_)))
            (declare (not safe))
            (_%find-next-method191129%_ __tmp199630))))))
  (define next-method
    (lambda (_%subklass191071%_ _%obj191072%_ _%id191073%_)
      (let* ((_%subklass191085%_
              (let ((_%val191082%_ _%subklass191071%_))
                (if (##structure-instance-of? _%val191082%_ 'class)
                    _%val191082%_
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
                         _%val191082%_))
                      '#!void))))
             (_%id191093%_
              (let ((_%val191090%_ _%id191073%_))
                (if (symbol? _%val191090%_)
                    _%val191090%_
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
                         _%val191090%_))
                      '#!void)))))
        (__next-method _%subklass191085%_ _%obj191072%_ _%id191093%_))))
  (define __call-next-method
    (lambda (_%subklass191010%_ _%obj191011%_ _%id191012%_ . _%args191013%_)
      (let* ((_%subklass191022%_ _%subklass191010%_)
             (_%id191027%_ _%id191012%_)
             (_%$e191065%_
              (let* ((_%subklass191037%_ _%subklass191022%_)
                     (_%obj191040%_ _%obj191011%_)
                     (_%id191043%_ _%id191027%_)
                     (_%subklass191050%_
                      (let ((_%val191047%_ _%subklass191037%_)) _%val191047%_))
                     (_%id191061%_
                      (let ((_%val191058%_ _%id191043%_)) _%val191058%_)))
                (__next-method
                 _%subklass191050%_
                 _%obj191040%_
                 _%id191061%_))))
        (if _%$e191065%_
            (let ((_%methodf191068%_ _%$e191065%_))
              (##apply _%methodf191068%_ _%obj191011%_ _%args191013%_))
            (error '"cannot find next method"
                   'object:
                   _%obj191011%_
                   'method:
                   _%id191027%_)))))
  (define call-next-method
    (lambda (_%subklass190977%_ _%obj190978%_ _%id190979%_ . _%args190980%_)
      (let* ((_%subklass190992%_
              (let ((_%val190989%_ _%subklass190977%_))
                (if (##structure-instance-of? _%val190989%_ 'class)
                    _%val190989%_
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
                         _%val190989%_))
                      '#!void))))
             (_%id191000%_
              (let ((_%val190997%_ _%id190979%_))
                (if (symbol? _%val190997%_)
                    _%val190997%_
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
                         _%val190997%_))
                      '#!void)))))
        (##apply __call-next-method
                 _%subklass190992%_
                 _%obj190978%_
                 _%id191000%_
                 _%args190980%_))))
  (define __shadow-classes
    (let () (##fast-call make-symbolic-table__% '#f '0)))
  (define __shadow-classes-lock (vector '0 '#f))
  (define __shadow-class__%
    (lambda (_%type190773%_ _%properties190774%_)
      (letrec ((_%shadow-type-id190776%_
                (lambda (_%type190965%_)
                  (let ((__tmp199631 (##type-name _%type190965%_)))
                    (declare (not safe))
                    (make-symbol__1 __tmp199631 '"::t"))))
               (_%shadow-type-name190777%_
                (lambda (_%type190963%_) (##type-name _%type190963%_)))
               (_%make-shadow-class190778%_
                (lambda (_%type190862%_ _%precedence-list190863%_)
                  (let* ((_%super190865%_
                          (if (pair? _%precedence-list190863%_)
                              (cons (##car _%precedence-list190863%_) '())
                              '()))
                         (_%klass190959%_
                          (let* ((_%id190867%_
                                  (let ()
                                    (declare (not safe))
                                    (_%shadow-type-id190776%_ _%type190862%_)))
                                 (_%name190870%_
                                  (let ()
                                    (declare (not safe))
                                    (##type-name _%type190862%_)))
                                 (_%direct-supers190873%_ _%super190865%_)
                                 (_%direct-slots190876%_ '())
                                 (_%properties190899%_
                                  (cons (cons 'struct: '#t)
                                        (cons (cons 'system: '#t)
                                              (cons (cons 'system-type:
                                                          _%type190862%_)
                                                    (append (if (let ((_%type190879%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%type190862%_))
                          (if (##type? _%type190879%_)
                              (let ((_%type190884%_ _%type190879%_))
                                (__type-extensible? _%type190884%_))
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
                                   _%type190879%_))
                                '#!void)))
                        '()
                        (cons (cons 'final: '#t) '()))
                    _%properties190774%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (_%constructor190902%_ '#f)
                                 (_%id190909%_
                                  (let ((_%val190906%_ _%id190867%_))
                                    _%val190906%_))
                                 (_%name190918%_
                                  (let ((_%val190915%_ _%name190870%_))
                                    (if (symbol? _%val190915%_)
                                        _%val190915%_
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
                                             _%val190915%_))
                                          '#!void))))
                                 (_%direct-supers190926%_
                                  (let ((_%val190921%_
                                         _%direct-supers190873%_))
                                    (if (let ()
                                          (##fast-call
                                           list-of?__1
                                           class-type?
                                           _%val190921%_))
                                        _%val190921%_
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
                                             _%val190921%_))
                                          '#!void))))
                                 (_%direct-slots190934%_
                                  _%direct-slots190876%_)
                                 (_%properties190944%_
                                  (let ((_%val190937%_ _%properties190899%_))
                                    (if (let ((__tmp199632
                                               (lambda (_%val190942%_)
                                                 (and (pair? _%val190942%_)
                                                      '#t))))
                                          (##fast-call
                                           list-of?__1
                                           __tmp199632
                                           _%val190937%_))
                                        _%val190937%_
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
                                             _%val190937%_))
                                          '#!void)))))
                            (if (let ((_%$e190950%_ '#t))
                                  (and _%$e190950%_ _%$e190950%_))
                                (let ((_%constructor190954%_
                                       _%constructor190902%_))
                                  (__make-class-type
                                   _%id190909%_
                                   _%name190918%_
                                   _%direct-supers190926%_
                                   _%direct-slots190934%_
                                   _%properties190944%_
                                   _%constructor190954%_))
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
                                     _%constructor190902%_))
                                  '#!void)))))
                    (let ((__tmp199633 (##type-id _%type190862%_)))
                      (##fast-call
                       symbolic-table-set!
                       __shadow-classes
                       __tmp199633
                       _%klass190959%_))
                    _%klass190959%_))))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again190782%_ ((_%spin190785%_ '0))
            (if (##fx= (##vector-cas! __shadow-classes-lock '0 '1 '0) '0)
                (##vector-set! __shadow-classes-lock '1 (current-thread))
                (if (##fx< _%spin190785%_ '10)
                    (let ()
                      (##thread-yield!)
                      (let ((__tmp199634 (##fx+ _%spin190785%_ '1)))
                        (declare (not safe))
                        (_%again190782%_ __tmp199634)))
                    (let ((_%owner190791%_
                           (##vector-ref __shadow-classes-lock '1)))
                      (if (eq? _%owner190791%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner190791%_)
                              (let ()
                                (##thread-yield!)
                                (let ()
                                  (declare (not safe))
                                  (_%again190782%_ '0)))
                              (##thread-deadlock-action!))))))))
        (let ((_%$e190797%_
               (let ((__tmp199635 (##type-id _%type190773%_)))
                 (##fast-call
                  symbolic-table-ref
                  __shadow-classes
                  __tmp199635
                  '#f))))
          (if _%$e190797%_
              (let ((_%klass190800%_ _%$e190797%_))
                (let ()
                  (declare (not interrupts-enabled))
                  (begin
                    (##vector-set! __shadow-classes-lock '1 '#f)
                    (##vector-cas! __shadow-classes-lock '0 '0 '1)))
                _%klass190800%_)
              (let _%loop190805%_ ((_%super190807%_
                                    (##type-super _%type190773%_))
                                   (_%hierarchy190808%_ '()))
                (if _%super190807%_
                    (let ((__tmp199637 (##type-super _%super190807%_))
                          (__tmp199636
                           (cons _%super190807%_ _%hierarchy190808%_)))
                      (declare (not safe))
                      (_%loop190805%_ __tmp199637 __tmp199636))
                    (let _%loop190811%_ ((_%rest190813%_ _%hierarchy190808%_)
                                         (_%precedence-list190814%_ '()))
                      (let* ((_%$%rest190815190823%_ _%rest190813%_)
                             (_%$%else190817190835%_
                              (lambda ()
                                (let ((_%klass190831%_
                                       (let ()
                                         (declare (not safe))
                                         (_%make-shadow-class190778%_
                                          _%type190773%_
                                          _%precedence-list190814%_))))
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
                                  _%klass190831%_)))
                             (_%$%K190819190849%_
                              (lambda (_%rest190838%_ _%type190839%_)
                                (let ((_%$e190841%_
                                       (let ((__tmp199638
                                              (##type-id _%type190839%_)))
                                         (##fast-call
                                          symbolic-table-ref
                                          __shadow-classes
                                          __tmp199638
                                          '#f))))
                                  (if _%$e190841%_
                                      (let* ((_%klass190844%_ _%$e190841%_)
                                             (__tmp199639
                                              (cons _%klass190844%_
                                                    _%precedence-list190814%_)))
                                        (declare (not safe))
                                        (_%loop190811%_
                                         _%rest190838%_
                                         __tmp199639))
                                      (let* ((_%klass190847%_
                                              (let ()
                                                (declare (not safe))
                                                (_%make-shadow-class190778%_
                                                 _%type190839%_
                                                 _%precedence-list190814%_)))
                                             (__tmp199640
                                              (cons _%klass190847%_
                                                    _%precedence-list190814%_)))
                                        (declare (not safe))
                                        (_%loop190811%_
                                         _%rest190838%_
                                         __tmp199640)))))))
                        (if (pair? _%$%rest190815190823%_)
                            (let ((_%$%hd190820190852%_
                                   (##car _%$%rest190815190823%_))
                                  (_%$%tl190821190854%_
                                   (##cdr _%$%rest190815190823%_)))
                              (let* ((_%type190857%_ _%$%hd190820190852%_)
                                     (_%rest190859%_ _%$%tl190821190854%_))
                                (declare (not safe))
                                (_%$%K190819190849%_
                                 _%rest190859%_
                                 _%type190857%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else190817190835%_))))))))))))
  (define __shadow-class__0
    (lambda (_%type190970%_)
      (let ((_%properties190972%_ '()))
        (__shadow-class__% _%type190970%_ _%properties190972%_))))
  (define __shadow-class
    (lambda (_g199641_ #!optional (_g199642_ '#!missing-argument))
      (cond ((##eq? _g199642_ '#!missing-argument)
             (__shadow-class__0 _g199641_))
            (else (__shadow-class__% _g199641_ _g199642_)))))
  (define __type
    (let* ((_%tb190755%_ (##c-code '"___RESULT = ___FIX(___TB);"))
           (_%$e190757%_ _%tb190755%_))
      (if (eq? '2 _%$e190757%_)
          '#(fixnum subtyped special pair)
          (if (eq? '3 _%$e190757%_)
              (let ((_%flonum-self-tagging-tags190760%_
                     (##c-code
                      '"___RESULT = ___FIX(___FLONUM_SELF_TAGGING_TAGS);"))
                    (_%fixnum-tag-bits190761%_
                     (##c-code
                      '"#ifdef ___USE_2_TAG_BITS_FOR_FIXNUMS\n___RESULT = ___FIX(2) ;\n#else\n___RESULT = ___FIX(3) ;\n#endif")))
                (let ((_%$e190763%_ _%flonum-self-tagging-tags190760%_))
                  (if (or (eq? '0 _%$e190763%_) (eq? '1 _%$e190763%_))
                      (let ((_%aggregate190769%_
                             (if (##c-code
                                  '"___RESULT = ___BOOLEAN(___tSTRUCTURE != ___tSUBTYPED);")
                                 'structure
                                 'vector))
                            (_%immediate190770%_
                             (if (##fx= _%flonum-self-tagging-tags190760%_ '1)
                                 'stflonum
                                 'undefined)))
                        (if (##fx= _%fixnum-tag-bits190761%_ '2)
                            (vector 'fixnum
                                    'subtyped
                                    'special
                                    _%aggregate190769%_
                                    'fixnum
                                    'pair
                                    _%immediate190770%_
                                    'haflonum)
                            (vector 'fixnum
                                    'subtyped
                                    'undefined
                                    _%aggregate190769%_
                                    'special
                                    'pair
                                    _%immediate190770%_
                                    'haflonum)))
                      (if (eq? '2 _%$e190763%_)
                          '#(fixnum
                             subtyped
                             stflonum
                             haflonum
                             special
                             pair
                             stflonum
                             undefined)
                          (if (eq? '3 _%$e190763%_)
                              '#(fixnum
                                 subtyped
                                 haflonum
                                 immedate-flonum
                                 special
                                 pair
                                 stflonum
                                 stflonum)
                              (if (eq? '4 _%$e190763%_)
                                  '#(fixnum
                                     subtyped
                                     stflonum
                                     stflonum
                                     special
                                     pair
                                     stflonum
                                     stflonum)
                                  (error '"unexpected flonum self tagging tags"
                                         _%flonum-self-tagging-tags190760%_)))))))
              (error '"unexpected tag width" _%tb190755%_)))))
  (define __primitive-class (##make-vector (vector-length __type) '#f))
  (define __boxvalues-class (##make-vector '2 '#f))
  (define __subtype-class (##make-vector '32 '#f))
  (define __char-class '#f)
  (define __special-class (##make-vector '16 '#f))
  (define __class-of
    (let* ((_%len190639%_ (vector-length __type))
           (_%cv190641%_ (##make-vector _%len190639%_ '#f)))
      (letrec ((_%structure-class190644%_
                (lambda (_%obj190750%_)
                  (declare (not interrupts-enabled) (not safe))
                  (let ((_%klass190753%_ (##structure-type _%obj190750%_)))
                    (if (##structure-instance-of? _%klass190753%_ 'class)
                        _%klass190753%_
                        (__shadow-class__0 _%klass190753%_))))))
        (let _%loop190646%_ ((_%i190648%_ '0))
          (if (##fx< _%i190648%_ _%len190639%_)
              (let* ((_%t190650%_ (##vector-ref __type _%i190648%_))
                     (_%f190747%_
                      (if (eq? _%t190650%_ 'undefined)
                          (lambda (_%obj190653%_)
                            (error '"object type is undefined" _%obj190653%_))
                          (if (memq _%t190650%_
                                    '(fixnum flonum
                                             stflonum
                                             haflonum
                                             pair
                                             vector))
                              (lambda (_%obj190656%_)
                                (declare (not interrupts-enabled) (not safe))
                                (let ((_%$e190659%_
                                       (##vector-ref
                                        __primitive-class
                                        _%i190648%_)))
                                  (if _%$e190659%_
                                      _%$e190659%_
                                      (let ((_%klass190663%_
                                             (__system-class _%t190650%_)))
                                        (##vector-set!
                                         __primitive-class
                                         _%i190648%_
                                         _%klass190663%_)
                                        _%klass190663%_))))
                              (if (eq? _%t190650%_ 'structure)
                                  _%structure-class190644%_
                                  (if (eq? _%t190650%_ 'subtyped)
                                      (lambda (_%obj190668%_)
                                        (declare
                                          (not interrupts-enabled)
                                          (not safe))
                                        (let ((_%st190671%_
                                               (##subtype _%obj190668%_)))
                                          (if (##fx= _%st190671%_
                                                     (macro-subtype-structure))
                                              (_%structure-class190644%_
                                               _%obj190668%_)
                                              (if (##fx= _%st190671%_
                                                         (macro-subtype-boxvalues))
                                                  (if (fx= (##values-length
                                                            _%obj190668%_)
                                                           '1)
                                                      (let ((_%$e190675%_
                                                             (##vector-ref
                                                              __boxvalues-class
                                                              '0)))
                                                        (if _%$e190675%_
                                                            _%$e190675%_
                                                            (let ((_%klass190679%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (__system-class 'box)))
                      (##vector-set! __boxvalues-class '0 _%klass190679%_)
                      _%klass190679%_)))
              (let ((_%$e190682%_ (##vector-ref __boxvalues-class '1)))
                (if _%$e190682%_
                    _%$e190682%_
                    (let ((_%klass190686%_ (__system-class 'values)))
                      (##vector-set! __boxvalues-class '1 _%klass190686%_)
                      _%klass190686%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$e190689%_
                                                         (##vector-ref
                                                          __subtype-class
                                                          _%st190671%_)))
                                                    (if _%$e190689%_
                                                        _%$e190689%_
                                                        (let ((_%klass190706%_
                                                               (let ((_%$e190693%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##vector-ref __subtype-id _%st190671%_)))
                         (if _%$e190693%_
                             (let* ((_%subtype-t190696%_ _%$e190693%_)
                                    (_%$e190698%_
                                     (##vector-ref
                                      __subtype-class
                                      _%st190671%_)))
                               (if _%$e190698%_
                                   _%$e190698%_
                                   (let ((_%klass190702%_
                                          (__system-class
                                           _%subtype-t190696%_)))
                                     (##vector-set!
                                      __subtype-class
                                      _%st190671%_
                                      _%klass190702%_)
                                     _%klass190702%_)))
                             (error '"unknown class"
                                    'object:
                                    _%obj190668%_
                                    'subtype:
                                    _%st190671%_)))))
                  (##vector-set! __subtype-class _%st190671%_ _%klass190706%_)
                  _%klass190706%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (if (eq? _%t190650%_ 'special)
                                          (lambda (_%obj190710%_)
                                            (declare
                                              (not interrupts-enabled)
                                              (not safe))
                                            (let ((_%x190713%_
                                                   (##type-cast
                                                    _%obj190710%_
                                                    '0)))
                                              (if (fx> _%x190713%_ '0)
                                                  (let ((_%$e190716%_
                                                         __char-class))
                                                    (if _%$e190716%_
                                                        _%$e190716%_
                                                        (let ((_%klass190720%_
                                                               (__system-class
                                                                'char)))
                                                          (set! __char-class
                                                                _%klass190720%_)
                                                          _%klass190720%_)))
                                                  (let* ((_%t190723%_
                                                          (fx- _%x190713%_))
                                                         (_%$e190726%_
                                                          (##vector-ref
                                                           __special-class
                                                           _%t190723%_)))
                                                    (if _%$e190726%_
                                                        _%$e190726%_
                                                        (let ((_%klass190744%_
                                                               (if (eq? _%obj190710%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '())
                           (__system-class 'null)
                           (if (eq? _%obj190710%_ '#f)
                               (__system-class 'false)
                               (if (eq? _%obj190710%_ '#t)
                                   (__system-class 'true)
                                   (if (eq? _%obj190710%_ '#!void)
                                       (__system-class 'void)
                                       (if (eq? _%obj190710%_ '#!eof)
                                           (__system-class 'eof)
                                           (if (eq? _%obj190710%_ '#!unbound)
                                               (__system-class 'unbound)
                                               (if (eq? _%obj190710%_
                                                        '#!unbound2)
                                                   (__system-class 'unbound2)
                                                   (if (eq? _%obj190710%_
                                                            '#!optional)
                                                       (__system-class
                                                        'optional)
                                                       (if (eq? _%obj190710%_
                                                                '#!rest)
                                                           (__system-class
                                                            'rest)
                                                           (if (eq? _%obj190710%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#!key)
                       (__system-class 'key)
                       (if (eq? _%obj190710%_ (macro-unused-obj))
                           (__system-class 'unused)
                           (if (eq? _%obj190710%_ (macro-deleted-obj))
                               (__system-class 'deleted)
                               (if (eq? _%obj190710%_ (macro-absent-obj))
                                   (__system-class 'absent)
                                   (__system-class 'unknown))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                  (##vector-set! __special-class _%t190723%_ _%klass190744%_)
                  _%klass190744%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (error '"unexpected object type"
                                                 _%t190650%_))))))))
                (##vector-set! _%cv190641%_ _%i190648%_ _%f190747%_)
                (let ((__tmp199643 (##fx+ _%i190648%_ '1)))
                  (declare (not safe))
                  (_%loop190646%_ __tmp199643)))
              _%cv190641%_)))))
  (define type-of
    (lambda (_%obj190635%_)
      (let ()
        (declare (not safe) (not interrupts-enabled))
        (##vector-ref __type (##type _%obj190635%_)))))
  (define class-of
    (lambda (_%obj190626%_)
      (let ()
        (declare (not safe) (not interrupts-enabled))
        (let* ((_%t190630%_ (##type _%obj190626%_))
               (_%f190632%_ (##vector-ref __class-of _%t190630%_)))
          (_%f190632%_ _%obj190626%_)))))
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
    (lambda (_%id190620%_)
      (let ((_%$e190622%_
             (let ()
               (##fast-call
                symbolic-table-ref
                __system-classes
                _%id190620%_
                '#f))))
        (if _%$e190622%_
            _%$e190622%_
            (error '"unknown system class" _%id190620%_)))))
  (define __make-system-class
    (lambda (_%id190536%_ _%super190537%_ _%properties190538%_)
      (let ((_%klass190617%_
             (let* ((_%id190540%_ _%id190536%_)
                    (_%name190543%_ _%id190536%_)
                    (_%direct-supers190546%_ _%super190537%_)
                    (_%direct-slots190549%_ '())
                    (_%properties190552%_
                     (cons '(system: . #t) _%properties190538%_))
                    (_%constructor190555%_ '#f)
                    (_%id190562%_
                     (let ((_%val190559%_ _%id190540%_))
                       (if (symbol? _%val190559%_)
                           _%val190559%_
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
                                _%val190559%_))
                             '#!void))))
                    (_%name190576%_
                     (let ((_%val190573%_ _%name190543%_))
                       (if (symbol? _%val190573%_)
                           _%val190573%_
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
                                _%val190573%_))
                             '#!void))))
                    (_%direct-supers190584%_
                     (let ((_%val190579%_ _%direct-supers190546%_))
                       (if (let ()
                             (##fast-call
                              list-of?__1
                              class-type?
                              _%val190579%_))
                           _%val190579%_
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
                                _%val190579%_))
                             '#!void))))
                    (_%direct-slots190592%_ _%direct-slots190549%_)
                    (_%properties190602%_
                     (let ((_%val190595%_ _%properties190552%_))
                       (if (let ((__tmp199644
                                  (lambda (_%val190600%_)
                                    (and (pair? _%val190600%_) '#t))))
                             (##fast-call
                              list-of?__1
                              __tmp199644
                              _%val190595%_))
                           _%val190595%_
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
                                _%val190595%_))
                             '#!void)))))
               (if (let ((_%$e190608%_ '#t)) (and _%$e190608%_ _%$e190608%_))
                   (let ((_%constructor190612%_ _%constructor190555%_))
                     (__make-class-type
                      _%id190562%_
                      _%name190576%_
                      _%direct-supers190584%_
                      _%direct-slots190592%_
                      _%properties190602%_
                      _%constructor190612%_))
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
                        _%constructor190555%_))
                     '#!void)))))
        (let ()
          (##fast-call
           symbolic-table-set!
           __system-classes
           _%id190536%_
           _%klass190617%_))
        _%klass190617%_))))
