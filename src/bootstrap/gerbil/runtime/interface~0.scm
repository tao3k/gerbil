(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define CastError::t
    (let ((__tmp205683 (list Error::t)))
      (##fast-call
       make-class-type
       'CastError::t
       'CastError
       __tmp205683
       '()
       '()
       ':init!)))
  (define CastError?
    (let () (##fast-call __make-class-predicate CastError::t)))
  (define make-CastError
    (lambda _%$args205663%_
      (##apply make-instance CastError::t _%$args205663%_)))
  (define CastError-continuation
    (let ()
      (##fast-call __make-class-slot-accessor CastError::t 'continuation)))
  (define CastError-message
    (let () (##fast-call __make-class-slot-accessor CastError::t 'message)))
  (define CastError-irritants
    (let () (##fast-call __make-class-slot-accessor CastError::t 'irritants)))
  (define CastError-where
    (let () (##fast-call __make-class-slot-accessor CastError::t 'where)))
  (define CastError-continuation-set!
    (let ()
      (##fast-call __make-class-slot-mutator CastError::t 'continuation)))
  (define CastError-message-set!
    (let () (##fast-call __make-class-slot-mutator CastError::t 'message)))
  (define CastError-irritants-set!
    (let () (##fast-call __make-class-slot-mutator CastError::t 'irritants)))
  (define CastError-where-set!
    (let () (##fast-call __make-class-slot-mutator CastError::t 'where)))
  (define &CastError-continuation
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       CastError::t
       'continuation)))
  (define &CastError-message
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       CastError::t
       'message)))
  (define &CastError-irritants
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       CastError::t
       'irritants)))
  (define &CastError-where
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor CastError::t 'where)))
  (define &CastError-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       CastError::t
       'continuation)))
  (define &CastError-message-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator CastError::t 'message)))
  (define &CastError-irritants-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       CastError::t
       'irritants)))
  (define &CastError-where-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator CastError::t 'where)))
  (define CastError:::init! Error:::init!)
  (let ()
    (##fast-call bind-method!__% CastError::t ':init! CastError:::init! '#f))
  (define raise-cast-error
    (lambda (_%where205537%_ _%message205538%_ . _%irritants205539%_)
      (let ((__tmp205684
             (let ((__obj205676 (##structure CastError::t '#f '#f '#f '#f)))
               (let ()
                 (declare (not safe))
                 (CastError:::init!
                  __obj205676
                  _%message205538%_
                  'where:
                  _%where205537%_
                  'irritants:
                  _%irritants205539%_))
               __obj205676)))
        (##fast-call raise __tmp205684))))
  (define interface-cast-error? CastError?)
  (define interface-instance::t
    (let ((__tmp205686 (list))
          (__tmp205685 (cons (cons 'struct: '#t) '((print: object)))))
      (##fast-call
       make-class-type
       'interface-instance::t
       'interface-instance
       __tmp205686
       '(object)
       __tmp205685
       '#f)))
  (define interface-instance?
    (let () (##fast-call __make-class-predicate interface-instance::t)))
  (define make-interface-instance
    (lambda _%$args205534%_
      (##apply make-instance interface-instance::t _%$args205534%_)))
  (define interface-instance-object
    (let ()
      (##fast-call __make-class-slot-accessor interface-instance::t 'object)))
  (define interface-instance-object-set!
    (let ()
      (##fast-call __make-class-slot-mutator interface-instance::t 'object)))
  (define &interface-instance-object
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       interface-instance::t
       'object)))
  (define &interface-instance-object-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       interface-instance::t
       'object)))
  (define interface-descriptor::t
    (let ((__tmp205688 (list))
          (__tmp205687
           (cons (cons 'struct: '#t)
                 (cons (cons 'final: '#t) '((print: type index))))))
      (##fast-call
       make-class-type
       'interface-descriptor::t
       'interface-descriptor
       __tmp205688
       '(type methods index)
       __tmp205687
       ':init!)))
  (define interface-descriptor?
    (let () (##fast-call __make-class-predicate interface-descriptor::t)))
  (define make-interface-descriptor
    (lambda _%$args205531%_
      (##apply make-instance interface-descriptor::t _%$args205531%_)))
  (define interface-descriptor-type
    (let ()
      (##fast-call __make-class-slot-accessor interface-descriptor::t 'type)))
  (define interface-descriptor-methods
    (let ()
      (##fast-call
       __make-class-slot-accessor
       interface-descriptor::t
       'methods)))
  (define interface-descriptor-index
    (let ()
      (##fast-call __make-class-slot-accessor interface-descriptor::t 'index)))
  (define interface-descriptor-type-set!
    (let ()
      (##fast-call __make-class-slot-mutator interface-descriptor::t 'type)))
  (define interface-descriptor-methods-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       interface-descriptor::t
       'methods)))
  (define interface-descriptor-unchecked-index-set!
    (let ()
      (##fast-call __make-class-slot-mutator interface-descriptor::t 'index)))
  (define &interface-descriptor-type
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       interface-descriptor::t
       'type)))
  (define &interface-descriptor-methods
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       interface-descriptor::t
       'methods)))
  (define &interface-descriptor-index
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       interface-descriptor::t
       'index)))
  (define &interface-descriptor-type-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       interface-descriptor::t
       'type)))
  (define &interface-descriptor-methods-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       interface-descriptor::t
       'methods)))
  (define &interface-descriptor-unchecked-index-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       interface-descriptor::t
       'index)))
  (define __interface-descriptor-index-set!
    (lambda (_%$obj205506%_ _%index205507%_)
      (let* ((_%$obj205516%_ _%$obj205506%_) (_%index205521%_ _%index205507%_))
        (##unchecked-structure-set!
         _%$obj205516%_
         _%index205521%_
         '3
         '#f
         '#f))))
  (define interface-descriptor-index-set!
    (lambda (_%$obj205473%_ _%index205475%_)
      (let* ((_%$obj205488%_
              (let ((_%val205485%_ _%$obj205473%_))
                (if (##structure-direct-instance-of?
                     _%val205485%_
                     'interface-descriptor::t)
                    _%val205485%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/interface
                         'contract:
                         '(interface-descriptor? val)
                         'value:
                         _%val205485%_))
                      '#!void))))
             (_%index205496%_
              (let ((_%val205493%_ _%index205475%_))
                (if (fixnum? _%val205493%_)
                    _%val205493%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/interface
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val205493%_))
                      '#!void)))))
        (__interface-descriptor-index-set! _%$obj205488%_ _%index205496%_))))
  (define __next-interface-index (let ((_%val205470%_ '0)) _%val205470%_))
  (define __next-interface-index-lock (vector '0 '#f))
  (define __get-next-interface-index
    (lambda ()
      (let ()
        (declare (not interrupts-enabled))
        (let _%again205443%_ ((_%spin205446%_ '0))
          (if (##fx= (##vector-cas! __next-interface-index-lock '0 '1 '0) '0)
              (##vector-set! __next-interface-index-lock '1 (current-thread))
              (if (##fx< _%spin205446%_ '10)
                  (let ()
                    (##thread-yield!)
                    (let ((__tmp205689 (##fx+ _%spin205446%_ '1)))
                      (declare (not safe))
                      (_%again205443%_ __tmp205689)))
                  (let ((_%owner205452%_
                         (##vector-ref __next-interface-index-lock '1)))
                    (if (eq? _%owner205452%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner205452%_)
                            (let ()
                              (##thread-yield!)
                              (let ()
                                (declare (not safe))
                                (_%again205443%_ '0)))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r205465%_
             (let ((_%index205458%_ __next-interface-index))
               (set! __next-interface-index
                     (let ((_%val205462%_
                            (let ((_g205668_ _%index205458%_) (_g205669_ '1))
                              (let ((_g205670_ (##fx+? _g205668_ _g205669_)))
                                (if _g205670_
                                    _g205670_
                                    (fx+ _g205668_ _g205669_))))))
                       _%val205462%_))
               _%index205458%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! __next-interface-index-lock '1 '#f)
            (##vector-cas! __next-interface-index-lock '0 '0 '1)))
        _%$r205465%_)))
  (define interface-descriptor:::init!
    (lambda (_%self205390%_ _%type205391%_ _%methods205392%_)
      (let ((_%self205402%_ _%self205390%_))
        (##unchecked-structure-set! _%self205402%_ _%type205391%_ '1 '#f '#f)
        (##unchecked-structure-set!
         _%self205402%_
         _%methods205392%_
         '2
         '#f
         '#f)
        (let* ((_%$obj205415%_ _%self205402%_)
               (_%index205418%_ (__get-next-interface-index))
               (_%$obj205425%_
                (let ((_%val205422%_ _%$obj205415%_)) _%val205422%_))
               (_%index205436%_
                (let ((_%val205433%_ _%index205418%_)) _%val205433%_)))
          (##unchecked-structure-set!
           _%$obj205425%_
           _%index205436%_
           '3
           '#f
           '#f)))))
  (let ()
    (##fast-call
     bind-method!__%
     interface-descriptor::t
     ':init!
     interface-descriptor:::init!
     '#f))
  (define prototype-table::t
    (let ((__tmp205691 (list))
          (__tmp205690
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'prototype-table::t
       'prototype-table
       __tmp205691
       '(lock table)
       __tmp205690
       ':init!)))
  (define prototype-table?
    (let () (##fast-call __make-class-predicate prototype-table::t)))
  (define make-prototype-table
    (lambda _%$args205265%_
      (##apply make-instance prototype-table::t _%$args205265%_)))
  (define prototype-table-lock
    (let () (##fast-call __make-class-slot-accessor prototype-table::t 'lock)))
  (define prototype-table-table
    (let ()
      (##fast-call __make-class-slot-accessor prototype-table::t 'table)))
  (define prototype-table-lock-set!
    (let () (##fast-call __make-class-slot-mutator prototype-table::t 'lock)))
  (define prototype-table-table-set!
    (let () (##fast-call __make-class-slot-mutator prototype-table::t 'table)))
  (define &prototype-table-lock
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       prototype-table::t
       'lock)))
  (define &prototype-table-table
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       prototype-table::t
       'table)))
  (define &prototype-table-lock-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       prototype-table::t
       'lock)))
  (define &prototype-table-table-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       prototype-table::t
       'table)))
  (define prototype-table:::init!
    (lambda (_%self205242%_)
      (let ((_%self205252%_ _%self205242%_))
        (##unchecked-structure-set! _%self205252%_ (vector '0 '#f) '1 '#f '#f)
        (##unchecked-structure-set!
         _%self205252%_
         (##make-vector __next-interface-index '#f)
         '2
         '#f
         '#f))))
  (let ()
    (##fast-call
     bind-method!__%
     prototype-table::t
     ':init!
     prototype-table:::init!
     '#f))
  (define ____prototype-table-get
    (lambda (_%prototable205088%_ _%descriptor205089%_)
      (let* ((_%prototable205098%_ _%prototable205088%_)
             (_%descriptor205103%_ _%descriptor205089%_))
        (declare (not safe) (not interrupts-enabled))
        (let ((_%tab205114%_
               (##unchecked-structure-ref _%prototable205098%_ '2 '#f '#f))
              (_%index205115%_
               (##unchecked-structure-ref _%descriptor205103%_ '3 '#f '#f)))
          (if (##fx< _%index205115%_ (vector-length _%tab205114%_))
              (if (##fx<= '0 _%index205115%_)
                  (##vector-ref _%tab205114%_ _%index205115%_)
                  (vector-ref _%tab205114%_ _%index205115%_))
              '#f)))))
  (define __prototype-table-get
    (lambda (_%prototable205063%_ _%descriptor205064%_)
      (let* ((_%prototable205073%_ _%prototable205063%_)
             (_%descriptor205078%_ _%descriptor205064%_))
        (____prototype-table-get _%prototable205073%_ _%descriptor205078%_))))
  (define ____prototype-table-set!
    (lambda (_%prototable205000%_ _%descriptor205001%_ _%prototype205002%_)
      (let* ((_%prototable205011%_ _%prototable205000%_)
             (_%descriptor205016%_ _%descriptor205001%_))
        (declare (not safe))
        (let ((_%lock205027%_
               (##unchecked-structure-ref _%prototable205011%_ '1 '#f '#f))
              (_%index205028%_
               (##unchecked-structure-ref _%descriptor205016%_ '3 '#f '#f)))
          (let ()
            (declare (not interrupts-enabled))
            (let _%again205035%_ ((_%spin205038%_ '0))
              (if (##fx= (##vector-cas! _%lock205027%_ '0 '1 '0) '0)
                  (##vector-set! _%lock205027%_ '1 (current-thread))
                  (if (##fx< _%spin205038%_ '10)
                      (let ()
                        (##thread-yield!)
                        (_%again205035%_ (##fx+ _%spin205038%_ '1)))
                      (let ((_%owner205044%_ (##vector-ref _%lock205027%_ '1)))
                        (if (eq? _%owner205044%_ (macro-current-thread))
                            (##thread-deadlock-action!)
                            (if (macro-thread-end-condvar _%owner205044%_)
                                (let () (##thread-yield!) (_%again205035%_ '0))
                                (##thread-deadlock-action!))))))))
          (let ((_%$r205058%_
                 (let ((_%tab205050%_
                        (##unchecked-structure-ref
                         _%prototable205011%_
                         '2
                         '#f
                         '#f)))
                   (if (##fx< _%index205028%_ (vector-length _%tab205050%_))
                       (vector-set!
                        _%tab205050%_
                        _%index205028%_
                        _%prototype205002%_)
                       (let ((_%new-size205052%_ __next-interface-index))
                         (if (##fx< _%index205028%_ _%new-size205052%_)
                             (let ((_%new-tab205056%_
                                    (##make-vector _%new-size205052%_ '#f)))
                               (subvector-move!
                                _%tab205050%_
                                '0
                                (vector-length _%tab205050%_)
                                _%new-tab205056%_
                                '0)
                               (if (##fx<= '0 _%index205028%_)
                                   (begin
                                     (##vector-set!
                                      _%new-tab205056%_
                                      _%index205028%_
                                      _%prototype205002%_)
                                     '#!void)
                                   (vector-set!
                                    _%new-tab205056%_
                                    _%index205028%_
                                    _%prototype205002%_))
                               (##unchecked-structure-set!
                                _%prototable205011%_
                                _%new-tab205056%_
                                '2
                                '#f
                                '#f))
                             (error '"interface index out of range"
                                    'interface:
                                    _%descriptor205016%_
                                    'index:
                                    _%index205028%_
                                    'max-index:
                                    _%new-size205052%_)))))))
            (let ()
              (declare (not interrupts-enabled))
              (begin
                (##vector-set! _%lock205027%_ '1 '#f)
                (##vector-cas! _%lock205027%_ '0 '0 '1)))
            _%$r205058%_)))))
  (define __prototype-table-set!
    (lambda (_%prototable204974%_ _%descriptor204975%_ _%prototype204976%_)
      (let* ((_%prototable204985%_ _%prototable204974%_)
             (_%descriptor204990%_ _%descriptor204975%_))
        (____prototype-table-set!
         _%prototable204985%_
         _%descriptor204990%_
         _%prototype204976%_))))
  (define interface-subclass?
    (lambda (_%klass204967%_)
      (let ((_%$%super204968204970%_ (##type-super _%klass204967%_)))
        (if _%$%super204968204970%_
            (let ((_%super204972%_ _%$%super204968204970%_))
              (##fast-call __substruct? _%super204972%_ interface-instance::t))
            '#f))))
  (define class-type-interface-table
    (lambda (_%klass204955%_)
      (let ((_%$e204957%_
             (##unchecked-structure-ref _%klass204955%_ '13 '#f '#f)))
        (if _%$e204957%_
            _%$e204957%_
            (let ((_%tab204961%_
                   (let ((__obj205680
                          (##structure prototype-table::t '#f '#f)))
                     (prototype-table:::init! __obj205680)
                     __obj205680)))
              (##unchecked-structure-set!
               _%klass204955%_
               _%tab204961%_
               '13
               '#f
               '#f)
              _%tab204961%_)))))
  (define create-prototype
    (lambda (_%descriptor204655%_ _%klass204656%_ _%obj-klass204657%_)
      (let ((_%method-table204673%_
             (let* ((_%klass204659%_ _%obj-klass204657%_)
                    (_%klass204666%_
                     (let ((_%val204663%_ _%klass204659%_))
                       (if (##structure-instance-of? _%val204663%_ 'class)
                           _%val204663%_
                           (begin
                             (let ()
                               (declare (not safe))
                               (raise-contract-violation-error
                                '"contract violation"
                                'context:
                                'gerbil/runtime/interface
                                'contract:
                                '(class-type? val)
                                'value:
                                _%val204663%_))
                             '#!void)))))
               (##fast-call __specialize-class _%klass204666%_))))
        (let _%loop204676%_ ((_%count204679%_ '0)
                             (_%rest204681%_
                              (##unchecked-structure-ref
                               _%descriptor204655%_
                               '2
                               '#f
                               '#f))
                             (_%methods204683%_ '()))
          (let* ((_%count204695%_ _%count204679%_)
                 (_%$%rest204706204714%_ _%rest204681%_)
                 (_%$%else204708204821%_
                  (lambda ()
                    (let ((_%prototype204722%_
                           (let ((__obj205681
                                  (##make-structure
                                   _%klass204656%_
                                   (##fx+ _%count204695%_ '2))))
                             (let ()
                               (##fast-call __object-fill! __obj205681 '#f))
                             __obj205681)))
                      (let _%loop204730%_ ((_%off204732%_
                                            (##fx+ _%count204695%_ '1))
                                           (_%rest204734%_ _%methods204683%_))
                        (let* ((_%off204744%_ _%off204732%_)
                               (_%$%rest204755204763%_ _%rest204734%_)
                               (_%$%else204757204802%_
                                (lambda ()
                                  (let ((_%tab204771%_
                                         (class-type-interface-table
                                          _%obj-klass204657%_)))
                                    (let* ((_%prototable204774%_ _%tab204771%_)
                                           (_%descriptor204777%_
                                            _%descriptor204655%_)
                                           (_%prototype204780%_
                                            _%prototype204722%_)
                                           (_%prototable204784%_
                                            _%prototable204774%_)
                                           (_%descriptor204796%_
                                            _%descriptor204777%_))
                                      (____prototype-table-set!
                                       _%prototable204784%_
                                       _%descriptor204796%_
                                       _%prototype204780%_))
                                    _%prototype204722%_)))
                               (_%$%K204759204809%_
                                (lambda (_%rest204805%_ _%method204806%_)
                                  (##unchecked-structure-set!
                                   _%prototype204722%_
                                   _%method204806%_
                                   _%off204744%_
                                   _%klass204656%_
                                   '#f)
                                  (let ((__tmp205692 (##fx- _%off204744%_ '1)))
                                    (declare (not safe))
                                    (_%loop204730%_
                                     __tmp205692
                                     _%rest204805%_)))))
                          (if (pair? _%$%rest204755204763%_)
                              (let ((_%$%hd204760204812%_
                                     (##car _%$%rest204755204763%_))
                                    (_%$%tl204761204814%_
                                     (##cdr _%$%rest204755204763%_)))
                                (let* ((_%method204817%_ _%$%hd204760204812%_)
                                       (_%rest204819%_ _%$%tl204761204814%_))
                                  (declare (not safe))
                                  (_%$%K204759204809%_
                                   _%rest204819%_
                                   _%method204817%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else204757204802%_))))))))
                 (_%$%K204710204943%_
                  (lambda (_%rest204824%_ _%method-spec204825%_)
                    (if (pair? _%method-spec204825%_)
                        (let _%loop-inner204829%_ ((_%methods-rest204832%_
                                                    _%method-spec204825%_))
                          (let* ((_%$%methods-rest204834204842%_
                                  _%methods-rest204832%_)
                                 (_%$%else204836204884%_
                                  (lambda ()
                                    (let ((_%tab204850%_
                                           (class-type-interface-table
                                            _%obj-klass204657%_)))
                                      (let* ((_%prototable204852%_
                                              _%tab204850%_)
                                             (_%descriptor204855%_
                                              _%descriptor204655%_)
                                             (_%prototype204858%_ '#!void)
                                             (_%prototable204862%_
                                              _%prototable204852%_)
                                             (_%descriptor204878%_
                                              _%descriptor204855%_))
                                        (____prototype-table-set!
                                         _%prototable204862%_
                                         _%descriptor204878%_
                                         _%prototype204858%_))
                                      (let ()
                                        (raise-cast-error
                                         'create-prototype
                                         '"cannot create interface prototype; missing method"
                                         'interface:
                                         _%descriptor204655%_
                                         'class:
                                         _%obj-klass204657%_
                                         'method:
                                         _%method-spec204825%_)
                                        '#!void))))
                                 (_%$%K204838204897%_
                                  (lambda (_%methods-rest204887%_
                                           _%method-name204888%_)
                                    (let ((_%$e204891%_
                                           (let ()
                                             (##fast-call
                                              symbolic-table-ref
                                              _%method-table204673%_
                                              _%method-name204888%_
                                              '#f))))
                                      (if _%$e204891%_
                                          (let ((_%method204894%_
                                                 _%$e204891%_))
                                            (let ((__tmp205694
                                                   (##fx+ _%count204695%_ '1))
                                                  (__tmp205693
                                                   (cons _%method204894%_
                                                         _%methods204683%_)))
                                              (declare (not safe))
                                              (_%loop204676%_
                                               __tmp205694
                                               _%rest204824%_
                                               __tmp205693)))
                                          (let ()
                                            (declare (not safe))
                                            (_%loop-inner204829%_
                                             _%methods-rest204887%_)))))))
                            (if (pair? _%$%methods-rest204834204842%_)
                                (let ((_%$%hd204839204900%_
                                       (##car _%$%methods-rest204834204842%_))
                                      (_%$%tl204840204902%_
                                       (##cdr _%$%methods-rest204834204842%_)))
                                  (let* ((_%method-name204905%_
                                          _%$%hd204839204900%_)
                                         (_%methods-rest204907%_
                                          _%$%tl204840204902%_))
                                    (declare (not safe))
                                    (_%$%K204838204897%_
                                     _%methods-rest204907%_
                                     _%method-name204905%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else204836204884%_)))))
                        (let ((_%$e204909%_
                               (let ()
                                 (##fast-call
                                  symbolic-table-ref
                                  _%method-table204673%_
                                  _%method-spec204825%_
                                  '#f))))
                          (if _%$e204909%_
                              (let ((_%method204912%_ _%$e204909%_))
                                (let ((__tmp205696 (##fx+ _%count204695%_ '1))
                                      (__tmp205695
                                       (cons _%method204912%_
                                             _%methods204683%_)))
                                  (declare (not safe))
                                  (_%loop204676%_
                                   __tmp205696
                                   _%rest204824%_
                                   __tmp205695)))
                              (let ((_%tab204915%_
                                     (class-type-interface-table
                                      _%obj-klass204657%_)))
                                (let* ((_%prototable204917%_ _%tab204915%_)
                                       (_%descriptor204920%_
                                        _%descriptor204655%_)
                                       (_%prototype204923%_ '#!void)
                                       (_%prototable204927%_
                                        _%prototable204917%_)
                                       (_%descriptor204937%_
                                        _%descriptor204920%_))
                                  (____prototype-table-set!
                                   _%prototable204927%_
                                   _%descriptor204937%_
                                   _%prototype204923%_))
                                (let ()
                                  (raise-cast-error
                                   'create-prototype
                                   '"cannot create interface prototype; missing method"
                                   'interface:
                                   _%descriptor204655%_
                                   'class:
                                   _%obj-klass204657%_
                                   'method:
                                   _%method-spec204825%_)
                                  '#!void))))))))
            (if (pair? _%$%rest204706204714%_)
                (let ((_%$%hd204711204946%_ (##car _%$%rest204706204714%_))
                      (_%$%tl204712204948%_ (##cdr _%$%rest204706204714%_)))
                  (let* ((_%method-spec204951%_ _%$%hd204711204946%_)
                         (_%rest204953%_ _%$%tl204712204948%_))
                    (declare (not safe))
                    (_%$%K204710204943%_
                     _%rest204953%_
                     _%method-spec204951%_)))
                (let () (declare (not safe)) (_%$%else204708204821%_))))))))
  (define try-create-prototype
    (lambda (_%descriptor204355%_ _%klass204356%_ _%obj-klass204357%_)
      (let ((_%method-table204373%_
             (let* ((_%klass204359%_ _%obj-klass204357%_)
                    (_%klass204366%_
                     (let ((_%val204363%_ _%klass204359%_))
                       (if (##structure-instance-of? _%val204363%_ 'class)
                           _%val204363%_
                           (begin
                             (let ()
                               (declare (not safe))
                               (raise-contract-violation-error
                                '"contract violation"
                                'context:
                                'gerbil/runtime/interface
                                'contract:
                                '(class-type? val)
                                'value:
                                _%val204363%_))
                             '#!void)))))
               (##fast-call __specialize-class _%klass204366%_))))
        (let _%loop204376%_ ((_%count204379%_ '0)
                             (_%rest204381%_
                              (##unchecked-structure-ref
                               _%descriptor204355%_
                               '2
                               '#f
                               '#f))
                             (_%methods204383%_ '()))
          (let* ((_%count204395%_ _%count204379%_)
                 (_%$%rest204406204414%_ _%rest204381%_)
                 (_%$%else204408204521%_
                  (lambda ()
                    (let ((_%prototype204422%_
                           (let ((__obj205682
                                  (##make-structure
                                   _%klass204356%_
                                   (##fx+ _%count204395%_ '2))))
                             (let ()
                               (##fast-call __object-fill! __obj205682 '#f))
                             __obj205682)))
                      (let _%loop204430%_ ((_%off204432%_
                                            (##fx+ _%count204395%_ '1))
                                           (_%rest204434%_ _%methods204383%_))
                        (let* ((_%off204444%_ _%off204432%_)
                               (_%$%rest204455204463%_ _%rest204434%_)
                               (_%$%else204457204502%_
                                (lambda ()
                                  (let ((_%tab204471%_
                                         (class-type-interface-table
                                          _%obj-klass204357%_)))
                                    (let* ((_%prototable204474%_ _%tab204471%_)
                                           (_%descriptor204477%_
                                            _%descriptor204355%_)
                                           (_%prototype204480%_
                                            _%prototype204422%_)
                                           (_%prototable204484%_
                                            _%prototable204474%_)
                                           (_%descriptor204496%_
                                            _%descriptor204477%_))
                                      (____prototype-table-set!
                                       _%prototable204484%_
                                       _%descriptor204496%_
                                       _%prototype204480%_))
                                    _%prototype204422%_)))
                               (_%$%K204459204509%_
                                (lambda (_%rest204505%_ _%method204506%_)
                                  (##unchecked-structure-set!
                                   _%prototype204422%_
                                   _%method204506%_
                                   _%off204444%_
                                   _%klass204356%_
                                   '#f)
                                  (let ((__tmp205697 (##fx- _%off204444%_ '1)))
                                    (declare (not safe))
                                    (_%loop204430%_
                                     __tmp205697
                                     _%rest204505%_)))))
                          (if (pair? _%$%rest204455204463%_)
                              (let ((_%$%hd204460204512%_
                                     (##car _%$%rest204455204463%_))
                                    (_%$%tl204461204514%_
                                     (##cdr _%$%rest204455204463%_)))
                                (let* ((_%method204517%_ _%$%hd204460204512%_)
                                       (_%rest204519%_ _%$%tl204461204514%_))
                                  (declare (not safe))
                                  (_%$%K204459204509%_
                                   _%rest204519%_
                                   _%method204517%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else204457204502%_))))))))
                 (_%$%K204410204643%_
                  (lambda (_%rest204524%_ _%method-spec204525%_)
                    (if (pair? _%method-spec204525%_)
                        (let _%loop-inner204529%_ ((_%methods-rest204532%_
                                                    _%method-spec204525%_))
                          (let* ((_%$%methods-rest204534204542%_
                                  _%methods-rest204532%_)
                                 (_%$%else204536204584%_
                                  (lambda ()
                                    (let ((_%tab204550%_
                                           (class-type-interface-table
                                            _%obj-klass204357%_)))
                                      (let* ((_%prototable204552%_
                                              _%tab204550%_)
                                             (_%descriptor204555%_
                                              _%descriptor204355%_)
                                             (_%prototype204558%_ '#!void)
                                             (_%prototable204562%_
                                              _%prototable204552%_)
                                             (_%descriptor204578%_
                                              _%descriptor204555%_))
                                        (____prototype-table-set!
                                         _%prototable204562%_
                                         _%descriptor204578%_
                                         _%prototype204558%_))
                                      '#f)))
                                 (_%$%K204538204597%_
                                  (lambda (_%methods-rest204587%_
                                           _%method-name204588%_)
                                    (let ((_%$e204591%_
                                           (let ()
                                             (##fast-call
                                              symbolic-table-ref
                                              _%method-table204373%_
                                              _%method-name204588%_
                                              '#f))))
                                      (if _%$e204591%_
                                          (let ((_%method204594%_
                                                 _%$e204591%_))
                                            (let ((__tmp205699
                                                   (##fx+ _%count204395%_ '1))
                                                  (__tmp205698
                                                   (cons _%method204594%_
                                                         _%methods204383%_)))
                                              (declare (not safe))
                                              (_%loop204376%_
                                               __tmp205699
                                               _%rest204524%_
                                               __tmp205698)))
                                          (let ()
                                            (declare (not safe))
                                            (_%loop-inner204529%_
                                             _%methods-rest204587%_)))))))
                            (if (pair? _%$%methods-rest204534204542%_)
                                (let ((_%$%hd204539204600%_
                                       (##car _%$%methods-rest204534204542%_))
                                      (_%$%tl204540204602%_
                                       (##cdr _%$%methods-rest204534204542%_)))
                                  (let* ((_%method-name204605%_
                                          _%$%hd204539204600%_)
                                         (_%methods-rest204607%_
                                          _%$%tl204540204602%_))
                                    (declare (not safe))
                                    (_%$%K204538204597%_
                                     _%methods-rest204607%_
                                     _%method-name204605%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else204536204584%_)))))
                        (let ((_%$e204609%_
                               (let ()
                                 (##fast-call
                                  symbolic-table-ref
                                  _%method-table204373%_
                                  _%method-spec204525%_
                                  '#f))))
                          (if _%$e204609%_
                              (let ((_%method204612%_ _%$e204609%_))
                                (let ((__tmp205701 (##fx+ _%count204395%_ '1))
                                      (__tmp205700
                                       (cons _%method204612%_
                                             _%methods204383%_)))
                                  (declare (not safe))
                                  (_%loop204376%_
                                   __tmp205701
                                   _%rest204524%_
                                   __tmp205700)))
                              (let ((_%tab204615%_
                                     (class-type-interface-table
                                      _%obj-klass204357%_)))
                                (let* ((_%prototable204617%_ _%tab204615%_)
                                       (_%descriptor204620%_
                                        _%descriptor204355%_)
                                       (_%prototype204623%_ '#!void)
                                       (_%prototable204627%_
                                        _%prototable204617%_)
                                       (_%descriptor204637%_
                                        _%descriptor204620%_))
                                  (____prototype-table-set!
                                   _%prototable204627%_
                                   _%descriptor204637%_
                                   _%prototype204623%_))
                                '#f)))))))
            (if (pair? _%$%rest204406204414%_)
                (let ((_%$%hd204411204646%_ (##car _%$%rest204406204414%_))
                      (_%$%tl204412204648%_ (##cdr _%$%rest204406204414%_)))
                  (let* ((_%method-spec204651%_ _%$%hd204411204646%_)
                         (_%rest204653%_ _%$%tl204412204648%_))
                    (declare (not safe))
                    (_%$%K204410204643%_
                     _%rest204653%_
                     _%method-spec204651%_)))
                (let () (declare (not safe)) (_%$%else204408204521%_))))))))
  (define cast
    (lambda (_%descriptor204351%_ _%obj204352%_)
      (declare (not interrupts-enabled))
      (if (##structure-direct-instance-of?
           _%obj204352%_
           (##type-id
            (##unchecked-structure-ref _%descriptor204351%_ '1 '#f '#f)))
          _%obj204352%_
          (cast-adapt _%descriptor204351%_ _%obj204352%_))))
  (define __cast-to
    (lambda (_%exemplar204322%_ _%obj204323%_)
      (let* ((_%exemplar204332%_ _%exemplar204322%_)
             (_%klass204344%_
              (let () (##fast-call class-of _%exemplar204332%_)))
             (_%descriptor204348%_
              (let ((__tmp205702
                     (##unchecked-structure-ref _%klass204344%_ '9 '#f '#f)))
                (##fast-call agetq__0 'interface-descriptor: __tmp205702))))
        (if (and (##structure-direct-instance-of?
                  _%descriptor204348%_
                  'interface-descriptor::t)
                 (eq? (##unchecked-structure-ref
                       _%descriptor204348%_
                       '1
                       '#f
                       '#f)
                      _%klass204344%_))
            (let ()
              (declare (not safe))
              (cast _%descriptor204348%_ _%obj204323%_))
            (raise-cast-error
             'cast-to
             '"expected a concrete interface instance"
             'exemplar:
             _%exemplar204332%_)))))
  (define cast-to
    (lambda (_%exemplar204297%_ _%obj204298%_)
      (let ((_%exemplar204310%_
             (let ((_%val204307%_ _%exemplar204297%_))
               (if (##structure-instance-of?
                    _%val204307%_
                    'interface-instance::t)
                   _%val204307%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/interface.ss\"@223.16-223.24"
                        'contract:
                        '(interface-instance? val)
                        'value:
                        _%val204307%_))
                     '#!void)))))
        (__cast-to _%exemplar204310%_ _%obj204298%_))))
  (define cast-adapt
    (lambda (_%descriptor204131%_ _%obj204132%_)
      (declare (not interrupts-enabled))
      (let ((_%klass204135%_
             (##unchecked-structure-ref _%descriptor204131%_ '1 '#f '#f))
            (_%obj-klass204136%_
             (let () (##fast-call class-of _%obj204132%_))))
        (if (let* ((_%klass204141%_ _%klass204135%_)
                   (_%val204154%_
                    (let ((_%klass204148%_
                           (let ((_%val204145%_ _%klass204141%_))
                             (if (##structure-instance-of?
                                  _%val204145%_
                                  'class)
                                 _%val204145%_
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (raise-contract-violation-error
                                      '"contract violation"
                                      'context:
                                      'gerbil/runtime/interface
                                      'contract:
                                      '(class-type? val)
                                      'value:
                                      _%val204145%_))
                                   '#!void)))))
                      (##fx= (##fxand (##type-flags _%klass204148%_)
                                      type-flag-concrete)
                             '0))))
              _%val204154%_)
            (if (let* ((_%klass204157%_ _%klass204135%_)
                       (_%obj204160%_ _%obj204132%_)
                       (_%klass204167%_
                        (let ((_%val204164%_ _%klass204157%_))
                          (if (##structure-instance-of? _%val204164%_ 'class)
                              _%val204164%_
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"contract violation"
                                   'context:
                                   'gerbil/runtime/interface
                                   'contract:
                                   '(class-type? val)
                                   'value:
                                   _%val204164%_))
                                '#!void)))))
                  (##fast-call
                   __struct-instance?
                   _%klass204167%_
                   _%obj204160%_))
                _%obj204132%_
                (raise-cast-error
                 'cast
                 '"expected an instance of the abstract interface"
                 _%klass204135%_
                 _%obj204132%_))
            (if (##structure-instance-of? _%obj204132%_ 'interface-instance::t)
                (let _%loop-interface204175%_ ((_%iface-klass204178%_
                                                _%obj-klass204136%_))
                  (if _%iface-klass204178%_
                      (let* ((_%tab204181%_
                              (class-type-interface-table
                               _%iface-klass204178%_))
                             (_%$e204205%_
                              (let* ((_%prototable204184%_ _%tab204181%_)
                                     (_%descriptor204187%_
                                      _%descriptor204131%_)
                                     (_%prototable204191%_
                                      _%prototable204184%_)
                                     (_%descriptor204201%_
                                      _%descriptor204187%_))
                                (____prototype-table-get
                                 _%prototable204191%_
                                 _%descriptor204201%_))))
                        (if _%$e204205%_
                            (let ((_%prototype204208%_ _%$e204205%_))
                              (if (eq? _%prototype204208%_ '#!void)
                                  (let ((__tmp205703
                                         (##type-super _%iface-klass204178%_)))
                                    (declare (not safe))
                                    (_%loop-interface204175%_ __tmp205703))
                                  (let ((_%instance204218%_
                                         (##structure-copy
                                          (let ((_%$e204215%_
                                                 _%prototype204208%_))
                                            (if _%$e204215%_
                                                _%$e204215%_
                                                (create-prototype
                                                 _%descriptor204131%_
                                                 (##unchecked-structure-ref
                                                  _%descriptor204131%_
                                                  '1
                                                  '#f
                                                  '#f)
                                                 (let ()
                                                   (##fast-call
                                                    class-of
                                                    _%obj204132%_))))))))
                                    (##unchecked-structure-set!
                                     _%instance204218%_
                                     _%obj204132%_
                                     '1
                                     '#f
                                     'cast)
                                    _%instance204218%_)))
                            (let ((_%$e204220%_
                                   (try-create-prototype
                                    _%descriptor204131%_
                                    _%klass204135%_
                                    _%iface-klass204178%_)))
                              (if _%$e204220%_
                                  (let* ((_%prototype204223%_ _%$e204220%_)
                                         (_%instance204232%_
                                          (##structure-copy
                                           (let ((_%$e204229%_
                                                  _%prototype204223%_))
                                             (if _%$e204229%_
                                                 _%$e204229%_
                                                 (create-prototype
                                                  _%descriptor204131%_
                                                  (##unchecked-structure-ref
                                                   _%descriptor204131%_
                                                   '1
                                                   '#f
                                                   '#f)
                                                  (let ()
                                                    (##fast-call
                                                     class-of
                                                     _%obj204132%_))))))))
                                    (##unchecked-structure-set!
                                     _%instance204232%_
                                     _%obj204132%_
                                     '1
                                     '#f
                                     'cast)
                                    _%instance204232%_)
                                  (let ((__tmp205704
                                         (##type-super _%iface-klass204178%_)))
                                    (declare (not safe))
                                    (_%loop-interface204175%_ __tmp205704))))))
                      (let ((_%inner204235%_
                             (##unchecked-structure-ref
                              _%obj204132%_
                              '1
                              '#f
                              '#f)))
                        (if (##structure-direct-instance-of?
                             _%inner204235%_
                             (##type-id
                              (##unchecked-structure-ref
                               _%descriptor204131%_
                               '1
                               '#f
                               '#f)))
                            _%inner204235%_
                            (cast-adapt
                             _%descriptor204131%_
                             _%inner204235%_)))))
                (let* ((_%tab204238%_
                        (class-type-interface-table _%obj-klass204136%_))
                       (_%$e204259%_
                        (let* ((_%prototable204240%_ _%tab204238%_)
                               (_%descriptor204243%_ _%descriptor204131%_)
                               (_%prototable204247%_ _%prototable204240%_)
                               (_%descriptor204255%_ _%descriptor204243%_))
                          (____prototype-table-get
                           _%prototable204247%_
                           _%descriptor204255%_))))
                  (if _%$e204259%_
                      (let* ((_%prototype204262%_ _%$e204259%_)
                             (_%prototype204265%_
                              (if (eq? _%prototype204262%_ '#!void)
                                  '#f
                                  _%prototype204262%_))
                             (_%instance204271%_
                              (##structure-copy
                               (let ((_%$e204268%_ _%prototype204265%_))
                                 (if _%$e204268%_
                                     _%$e204268%_
                                     (create-prototype
                                      _%descriptor204131%_
                                      (##unchecked-structure-ref
                                       _%descriptor204131%_
                                       '1
                                       '#f
                                       '#f)
                                      (let ()
                                        (##fast-call
                                         class-of
                                         _%obj204132%_))))))))
                        (##unchecked-structure-set!
                         _%instance204271%_
                         _%obj204132%_
                         '1
                         '#f
                         'cast)
                        _%instance204271%_)
                      (let ((_%$e204273%_
                             (create-prototype
                              _%descriptor204131%_
                              _%klass204135%_
                              _%obj-klass204136%_)))
                        (if _%$e204273%_
                            (let* ((_%prototype204276%_ _%$e204273%_)
                                   (_%instance204285%_
                                    (##structure-copy
                                     (let ((_%$e204282%_ _%prototype204276%_))
                                       (if _%$e204282%_
                                           _%$e204282%_
                                           (create-prototype
                                            _%descriptor204131%_
                                            (##unchecked-structure-ref
                                             _%descriptor204131%_
                                             '1
                                             '#f
                                             '#f)
                                            (let ()
                                              (##fast-call
                                               class-of
                                               _%obj204132%_))))))))
                              (##unchecked-structure-set!
                               _%instance204285%_
                               _%obj204132%_
                               '1
                               '#f
                               'cast)
                              _%instance204285%_)
                            (let ((_%instance204295%_
                                   (##structure-copy
                                    (let ((_%$e204292%_ '#f))
                                      (if _%$e204292%_
                                          _%$e204292%_
                                          (create-prototype
                                           _%descriptor204131%_
                                           (##unchecked-structure-ref
                                            _%descriptor204131%_
                                            '1
                                            '#f
                                            '#f)
                                           (let ()
                                             (##fast-call
                                              class-of
                                              _%obj204132%_))))))))
                              (##unchecked-structure-set!
                               _%instance204295%_
                               _%obj204132%_
                               '1
                               '#f
                               'cast)
                              _%instance204295%_))))))))))
  (define try-cast
    (lambda (_%descriptor203973%_ _%obj203974%_)
      (declare (not interrupts-enabled))
      (let ((_%klass203977%_
             (##unchecked-structure-ref _%descriptor203973%_ '1 '#f '#f)))
        (if (##structure-direct-instance-of?
             _%obj203974%_
             (##type-id _%klass203977%_))
            _%obj203974%_
            (if (let* ((_%klass203980%_ _%klass203977%_)
                       (_%val203996%_
                        (let ((_%klass203987%_
                               (let ((_%val203984%_ _%klass203980%_))
                                 (if (##structure-instance-of?
                                      _%val203984%_
                                      'class)
                                     _%val203984%_
                                     (begin
                                       (let ()
                                         (declare (not safe))
                                         (raise-contract-violation-error
                                          '"contract violation"
                                          'context:
                                          'gerbil/runtime/interface
                                          'contract:
                                          '(class-type? val)
                                          'value:
                                          _%val203984%_))
                                       '#!void)))))
                          (##fx= (##fxand (##type-flags _%klass203987%_)
                                          type-flag-concrete)
                                 '0))))
                  _%val203996%_)
                (if (let* ((_%klass204000%_ _%klass203977%_)
                           (_%obj204003%_ _%obj203974%_)
                           (_%klass204010%_
                            (let ((_%val204007%_ _%klass204000%_))
                              (if (##structure-instance-of?
                                   _%val204007%_
                                   'class)
                                  _%val204007%_
                                  (begin
                                    (let ()
                                      (declare (not safe))
                                      (raise-contract-violation-error
                                       '"contract violation"
                                       'context:
                                       'gerbil/runtime/interface
                                       'contract:
                                       '(class-type? val)
                                       'value:
                                       _%val204007%_))
                                    '#!void)))))
                      (##fast-call
                       __struct-instance?
                       _%klass204010%_
                       _%obj204003%_))
                    _%obj203974%_
                    '#f)
                (let ((_%obj-klass204019%_
                       (let () (##fast-call class-of _%obj203974%_))))
                  (if (##structure-instance-of?
                       _%obj203974%_
                       'interface-instance::t)
                      (let _%loop-interface204024%_ ((_%iface-klass204027%_
                                                      _%obj-klass204019%_))
                        (if _%iface-klass204027%_
                            (let* ((_%tab204030%_
                                    (class-type-interface-table
                                     _%iface-klass204027%_))
                                   (_%$e204054%_
                                    (let* ((_%prototable204033%_ _%tab204030%_)
                                           (_%descriptor204036%_
                                            _%descriptor203973%_)
                                           (_%prototable204040%_
                                            _%prototable204033%_)
                                           (_%descriptor204050%_
                                            _%descriptor204036%_))
                                      (____prototype-table-get
                                       _%prototable204040%_
                                       _%descriptor204050%_))))
                              (if _%$e204054%_
                                  (let ((_%prototype204057%_ _%$e204054%_))
                                    (if (eq? _%prototype204057%_ '#!void)
                                        (let ((__tmp205705
                                               (##type-super
                                                _%iface-klass204027%_)))
                                          (declare (not safe))
                                          (_%loop-interface204024%_
                                           __tmp205705))
                                        (if _%prototype204057%_
                                            (let ((_%instance204064%_
                                                   (##structure-copy
                                                    _%prototype204057%_)))
                                              (##unchecked-structure-set!
                                               _%instance204064%_
                                               _%obj203974%_
                                               '1
                                               '#f
                                               'cast)
                                              _%instance204064%_)
                                            '#f)))
                                  (let ((_%$e204066%_
                                         (try-create-prototype
                                          _%descriptor203973%_
                                          _%klass203977%_
                                          _%iface-klass204027%_)))
                                    (if _%$e204066%_
                                        (let ((_%prototype204069%_
                                               _%$e204066%_))
                                          (if _%prototype204069%_
                                              (let ((_%instance204075%_
                                                     (##structure-copy
                                                      _%prototype204069%_)))
                                                (##unchecked-structure-set!
                                                 _%instance204075%_
                                                 _%obj203974%_
                                                 '1
                                                 '#f
                                                 'cast)
                                                _%instance204075%_)
                                              '#f))
                                        (let ((__tmp205706
                                               (##type-super
                                                _%iface-klass204027%_)))
                                          (declare (not safe))
                                          (_%loop-interface204024%_
                                           __tmp205706))))))
                            (let ((_%inner204078%_
                                   (##unchecked-structure-ref
                                    _%obj203974%_
                                    '1
                                    '#f
                                    '#f)))
                              (try-cast
                               _%descriptor203973%_
                               _%inner204078%_))))
                      (let* ((_%tab204081%_
                              (class-type-interface-table _%obj-klass204019%_))
                             (_%$e204102%_
                              (let* ((_%prototable204083%_ _%tab204081%_)
                                     (_%descriptor204086%_
                                      _%descriptor203973%_)
                                     (_%prototable204090%_
                                      _%prototable204083%_)
                                     (_%descriptor204098%_
                                      _%descriptor204086%_))
                                (____prototype-table-get
                                 _%prototable204090%_
                                 _%descriptor204098%_))))
                        (if _%$e204102%_
                            (let* ((_%prototype204105%_ _%$e204102%_)
                                   (_%prototype204108%_
                                    (if (eq? _%prototype204105%_ '#!void)
                                        '#f
                                        _%prototype204105%_)))
                              (if _%prototype204108%_
                                  (let ((_%instance204111%_
                                         (##structure-copy
                                          _%prototype204108%_)))
                                    (##unchecked-structure-set!
                                     _%instance204111%_
                                     _%obj203974%_
                                     '1
                                     '#f
                                     'cast)
                                    _%instance204111%_)
                                  '#f))
                            (let ((_%$e204113%_
                                   (try-create-prototype
                                    _%descriptor203973%_
                                    _%klass203977%_
                                    _%obj-klass204019%_)))
                              (if _%$e204113%_
                                  (let ((_%prototype204116%_ _%$e204113%_))
                                    (if _%prototype204116%_
                                        (let ((_%instance204122%_
                                               (##structure-copy
                                                _%prototype204116%_)))
                                          (##unchecked-structure-set!
                                           _%instance204122%_
                                           _%obj203974%_
                                           '1
                                           '#f
                                           'cast)
                                          _%instance204122%_)
                                        '#f))
                                  '#f)))))))))))
  (define satisfies?
    (lambda (_%descriptor203846%_ _%obj203848%_)
      (let* ((_%klass203851%_
              (##unchecked-structure-ref _%descriptor203846%_ '1 '#f '#f))
             (_%klass-id203854%_ (##type-id _%klass203851%_)))
        (let _%loop203858%_ ((_%obj203861%_ _%obj203848%_))
          (declare (not interrupts-enabled))
          (let ((_%obj-klass203864%_
                 (let () (##fast-call class-of _%obj203861%_))))
            (if (##eq? _%klass-id203854%_ (##type-id _%obj-klass203864%_))
                '#t
                (if (##structure-instance-of?
                     _%obj203861%_
                     'interface-instance::t)
                    (let _%loop-interface203878%_ ((_%iface-klass203881%_
                                                    _%obj-klass203864%_))
                      (if _%iface-klass203881%_
                          (let* ((_%tab203884%_
                                  (class-type-interface-table
                                   _%iface-klass203881%_))
                                 (_%$e203908%_
                                  (let* ((_%prototable203887%_ _%tab203884%_)
                                         (_%descriptor203890%_
                                          _%descriptor203846%_)
                                         (_%prototable203894%_
                                          _%prototable203887%_)
                                         (_%descriptor203904%_
                                          _%descriptor203890%_))
                                    (____prototype-table-get
                                     _%prototable203894%_
                                     _%descriptor203904%_))))
                            (if _%$e203908%_
                                (let ((_%prototype203911%_ _%$e203908%_))
                                  (if (eq? _%prototype203911%_ '#!void)
                                      (let ((__tmp205707
                                             (##type-super
                                              _%iface-klass203881%_)))
                                        (declare (not safe))
                                        (_%loop-interface203878%_ __tmp205707))
                                      (if _%prototype203911%_ '#t '#f)))
                                (let ((_%$e203918%_
                                       (try-create-prototype
                                        _%descriptor203846%_
                                        _%klass203851%_
                                        _%iface-klass203881%_)))
                                  (if _%$e203918%_
                                      (let ((_%prototype203921%_ _%$e203918%_))
                                        (if _%prototype203921%_ '#t '#f))
                                      (let ((__tmp205708
                                             (##type-super
                                              _%iface-klass203881%_)))
                                        (declare (not safe))
                                        (_%loop-interface203878%_
                                         __tmp205708))))))
                          (let ((__tmp205709
                                 (##unchecked-structure-ref
                                  _%obj203861%_
                                  '1
                                  '#f
                                  '#f)))
                            (declare (not safe))
                            (_%loop203858%_ __tmp205709))))
                    (let* ((_%tab203929%_
                            (class-type-interface-table _%obj-klass203864%_))
                           (_%$e203950%_
                            (let* ((_%prototable203931%_ _%tab203929%_)
                                   (_%descriptor203934%_ _%descriptor203846%_)
                                   (_%prototable203938%_ _%prototable203931%_)
                                   (_%descriptor203946%_ _%descriptor203934%_))
                              (____prototype-table-get
                               _%prototable203938%_
                               _%descriptor203946%_))))
                      (if _%$e203950%_
                          (let* ((_%prototype203953%_ _%$e203950%_)
                                 (_%prototype203956%_
                                  (if (eq? _%prototype203953%_ '#!void)
                                      '#f
                                      _%prototype203953%_)))
                            (if _%prototype203956%_ '#t '#f))
                          (let ((_%$e203959%_
                                 (try-create-prototype
                                  _%descriptor203846%_
                                  _%klass203851%_
                                  _%obj-klass203864%_)))
                            (if _%$e203959%_
                                (let ((_%prototype203962%_ _%$e203959%_))
                                  (if _%prototype203962%_ '#t '#f))
                                '#f)))))))))))
  (define __with-prototype
    (lambda (_%descriptor203681%_
             _%obj203682%_
             _%with-prototype+receiver203683%_
             _%with-receiver203684%_)
      (let* ((_%descriptor203693%_ _%descriptor203681%_)
             (_%with-prototype+receiver203698%_
              _%with-prototype+receiver203683%_)
             (_%with-receiver203701%_ _%with-receiver203684%_)
             (_%klass203711%_
              (##unchecked-structure-ref _%descriptor203693%_ '1 '#f '#f))
             (_%klass-id203714%_ (##type-id _%klass203711%_)))
        (let _%loop203718%_ ((_%obj203721%_ _%obj203682%_))
          (declare (not interrupts-enabled))
          (let ((_%obj-klass203724%_
                 (let () (##fast-call class-of _%obj203721%_))))
            (if (##eq? _%klass-id203714%_ (##type-id _%obj-klass203724%_))
                (let ()
                  (declare (not safe))
                  (_%with-receiver203701%_ _%obj203721%_))
                (if (##structure-instance-of?
                     _%obj203721%_
                     'interface-instance::t)
                    (let _%loop-interface203736%_ ((_%iface-klass203739%_
                                                    _%obj-klass203724%_))
                      (if _%iface-klass203739%_
                          (let* ((_%tab203742%_
                                  (class-type-interface-table
                                   _%iface-klass203739%_))
                                 (_%$e203766%_
                                  (let* ((_%prototable203745%_ _%tab203742%_)
                                         (_%descriptor203748%_
                                          _%descriptor203693%_)
                                         (_%prototable203752%_
                                          _%prototable203745%_)
                                         (_%descriptor203762%_
                                          _%descriptor203748%_))
                                    (____prototype-table-get
                                     _%prototable203752%_
                                     _%descriptor203762%_))))
                            (if _%$e203766%_
                                (let ((_%prototype203769%_ _%$e203766%_))
                                  (if (eq? _%prototype203769%_ '#!void)
                                      (let ((__tmp205710
                                             (##type-super
                                              _%iface-klass203739%_)))
                                        (declare (not safe))
                                        (_%loop-interface203736%_ __tmp205710))
                                      (let ((__tmp205711
                                             (let ((_%$e203776%_
                                                    _%prototype203769%_))
                                               (if _%$e203776%_
                                                   _%$e203776%_
                                                   (create-prototype
                                                    _%descriptor203693%_
                                                    (##unchecked-structure-ref
                                                     _%descriptor203693%_
                                                     '1
                                                     '#f
                                                     '#f)
                                                    (let ()
                                                      (##fast-call
                                                       class-of
                                                       _%obj203721%_)))))))
                                        (declare (not safe))
                                        (_%with-prototype+receiver203698%_
                                         _%descriptor203693%_
                                         __tmp205711
                                         _%obj203721%_))))
                                (let ((_%$e203779%_
                                       (try-create-prototype
                                        _%descriptor203693%_
                                        _%klass203711%_
                                        _%iface-klass203739%_)))
                                  (if _%$e203779%_
                                      (let* ((_%prototype203782%_ _%$e203779%_)
                                             (__tmp205712
                                              (let ((_%$e203788%_
                                                     _%prototype203782%_))
                                                (if _%$e203788%_
                                                    _%$e203788%_
                                                    (create-prototype
                                                     _%descriptor203693%_
                                                     (##unchecked-structure-ref
                                                      _%descriptor203693%_
                                                      '1
                                                      '#f
                                                      '#f)
                                                     (let ()
                                                       (##fast-call
                                                        class-of
                                                        _%obj203721%_)))))))
                                        (declare (not safe))
                                        (_%with-prototype+receiver203698%_
                                         _%descriptor203693%_
                                         __tmp205712
                                         _%obj203721%_))
                                      (let ((__tmp205713
                                             (##type-super
                                              _%iface-klass203739%_)))
                                        (declare (not safe))
                                        (_%loop-interface203736%_
                                         __tmp205713))))))
                          (let ((__tmp205714
                                 (##unchecked-structure-ref
                                  _%obj203721%_
                                  '1
                                  '#f
                                  '#f)))
                            (declare (not safe))
                            (_%loop203718%_ __tmp205714))))
                    (let* ((_%tab203793%_
                            (class-type-interface-table _%obj-klass203724%_))
                           (_%$e203814%_
                            (let* ((_%prototable203795%_ _%tab203793%_)
                                   (_%descriptor203798%_ _%descriptor203693%_)
                                   (_%prototable203802%_ _%prototable203795%_)
                                   (_%descriptor203810%_ _%descriptor203798%_))
                              (____prototype-table-get
                               _%prototable203802%_
                               _%descriptor203810%_))))
                      (if _%$e203814%_
                          (let* ((_%prototype203817%_ _%$e203814%_)
                                 (_%prototype203820%_
                                  (if (eq? _%prototype203817%_ '#!void)
                                      '#f
                                      _%prototype203817%_))
                                 (__tmp205715
                                  (let ((_%$e203823%_ _%prototype203820%_))
                                    (if _%$e203823%_
                                        _%$e203823%_
                                        (create-prototype
                                         _%descriptor203693%_
                                         (##unchecked-structure-ref
                                          _%descriptor203693%_
                                          '1
                                          '#f
                                          '#f)
                                         (let ()
                                           (##fast-call
                                            class-of
                                            _%obj203721%_)))))))
                            (declare (not safe))
                            (_%with-prototype+receiver203698%_
                             _%descriptor203693%_
                             __tmp205715
                             _%obj203721%_))
                          (let ((_%$e203826%_
                                 (create-prototype
                                  _%descriptor203693%_
                                  _%klass203711%_
                                  _%obj-klass203724%_)))
                            (if _%$e203826%_
                                (let* ((_%prototype203829%_ _%$e203826%_)
                                       (__tmp205716
                                        (let ((_%$e203835%_
                                               _%prototype203829%_))
                                          (if _%$e203835%_
                                              _%$e203835%_
                                              (create-prototype
                                               _%descriptor203693%_
                                               (##unchecked-structure-ref
                                                _%descriptor203693%_
                                                '1
                                                '#f
                                                '#f)
                                               (let ()
                                                 (##fast-call
                                                  class-of
                                                  _%obj203721%_)))))))
                                  (declare (not safe))
                                  (_%with-prototype+receiver203698%_
                                   _%descriptor203693%_
                                   __tmp205716
                                   _%obj203721%_))
                                (let ((__tmp205717
                                       (let ((_%$e203843%_ '#f))
                                         (if _%$e203843%_
                                             _%$e203843%_
                                             (create-prototype
                                              _%descriptor203693%_
                                              (##unchecked-structure-ref
                                               _%descriptor203693%_
                                               '1
                                               '#f
                                               '#f)
                                              (let ()
                                                (##fast-call
                                                 class-of
                                                 _%obj203721%_)))))))
                                  (declare (not safe))
                                  (_%with-prototype+receiver203698%_
                                   _%descriptor203693%_
                                   __tmp205717
                                   _%obj203721%_)))))))))))))
  (define with-prototype
    (lambda (_%descriptor203642%_
             _%obj203643%_
             _%with-prototype+receiver203644%_
             _%with-receiver203645%_)
      (let* ((_%descriptor203657%_
              (let ((_%val203654%_ _%descriptor203642%_))
                (if (##structure-direct-instance-of?
                     _%val203654%_
                     'interface-descriptor::t)
                    _%val203654%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/interface.ss\"@270.23-270.33"
                         'contract:
                         '(interface-descriptor? val)
                         'value:
                         _%val203654%_))
                      '#!void))))
             (_%with-prototype+receiver203665%_
              (let ((_%val203662%_ _%with-prototype+receiver203644%_))
                (if (procedure? _%val203662%_)
                    _%val203662%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/interface.ss\"@271.9-271.32"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val203662%_))
                      '#!void))))
             (_%with-receiver203671%_
              (let ((_%val203668%_ _%with-receiver203645%_))
                (if (procedure? _%val203668%_)
                    _%val203668%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/interface.ss\"@272.9-272.22"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val203668%_))
                      '#!void)))))
        (__with-prototype
         _%descriptor203657%_
         _%obj203643%_
         _%with-prototype+receiver203665%_
         _%with-receiver203671%_))))
  (define resolve-interface-prototype
    (lambda (_%descriptor203500%_ _%obj203502%_)
      (let* ((_%klass203505%_
              (##unchecked-structure-ref _%descriptor203500%_ '1 '#f '#f))
             (_%klass-id203508%_ (##type-id _%klass203505%_)))
        (let _%loop203512%_ ((_%obj203515%_ _%obj203502%_))
          (declare (not interrupts-enabled))
          (let ((_%obj-klass203518%_
                 (let () (##fast-call class-of _%obj203515%_))))
            (if (##eq? _%klass-id203508%_ (##type-id _%obj-klass203518%_))
                (values _%obj203515%_
                        (##unchecked-structure-ref _%obj203515%_ '1 '#f '#f))
                (if (##structure-instance-of?
                     _%obj203515%_
                     'interface-instance::t)
                    (let _%loop-interface203532%_ ((_%iface-klass203535%_
                                                    _%obj-klass203518%_))
                      (if _%iface-klass203535%_
                          (let* ((_%tab203538%_
                                  (class-type-interface-table
                                   _%iface-klass203535%_))
                                 (_%$e203562%_
                                  (let* ((_%prototable203541%_ _%tab203538%_)
                                         (_%descriptor203544%_
                                          _%descriptor203500%_)
                                         (_%prototable203548%_
                                          _%prototable203541%_)
                                         (_%descriptor203558%_
                                          _%descriptor203544%_))
                                    (____prototype-table-get
                                     _%prototable203548%_
                                     _%descriptor203558%_))))
                            (if _%$e203562%_
                                (let ((_%prototype203565%_ _%$e203562%_))
                                  (if (eq? _%prototype203565%_ '#!void)
                                      (let ((__tmp205718
                                             (##type-super
                                              _%iface-klass203535%_)))
                                        (declare (not safe))
                                        (_%loop-interface203532%_ __tmp205718))
                                      (values (let ((_%$e203572%_
                                                     _%prototype203565%_))
                                                (if _%$e203572%_
                                                    _%$e203572%_
                                                    (create-prototype
                                                     _%descriptor203500%_
                                                     (##unchecked-structure-ref
                                                      _%descriptor203500%_
                                                      '1
                                                      '#f
                                                      '#f)
                                                     (let ()
                                                       (##fast-call
                                                        class-of
                                                        _%obj203515%_)))))
                                              _%obj203515%_)))
                                (let ((_%$e203575%_
                                       (try-create-prototype
                                        _%descriptor203500%_
                                        _%klass203505%_
                                        _%iface-klass203535%_)))
                                  (if _%$e203575%_
                                      (let ((_%prototype203578%_ _%$e203575%_))
                                        (values (let ((_%$e203584%_
                                                       _%prototype203578%_))
                                                  (if _%$e203584%_
                                                      _%$e203584%_
                                                      (create-prototype
                                                       _%descriptor203500%_
                                                       (##unchecked-structure-ref
                                                        _%descriptor203500%_
                                                        '1
                                                        '#f
                                                        '#f)
                                                       (let ()
                                                         (##fast-call
                                                          class-of
                                                          _%obj203515%_)))))
                                                _%obj203515%_))
                                      (let ((__tmp205719
                                             (##type-super
                                              _%iface-klass203535%_)))
                                        (declare (not safe))
                                        (_%loop-interface203532%_
                                         __tmp205719))))))
                          (let ((__tmp205720
                                 (##unchecked-structure-ref
                                  _%obj203515%_
                                  '1
                                  '#f
                                  '#f)))
                            (declare (not safe))
                            (_%loop203512%_ __tmp205720))))
                    (let* ((_%tab203589%_
                            (class-type-interface-table _%obj-klass203518%_))
                           (_%$e203610%_
                            (let* ((_%prototable203591%_ _%tab203589%_)
                                   (_%descriptor203594%_ _%descriptor203500%_)
                                   (_%prototable203598%_ _%prototable203591%_)
                                   (_%descriptor203606%_ _%descriptor203594%_))
                              (____prototype-table-get
                               _%prototable203598%_
                               _%descriptor203606%_))))
                      (if _%$e203610%_
                          (let* ((_%prototype203613%_ _%$e203610%_)
                                 (_%prototype203616%_
                                  (if (eq? _%prototype203613%_ '#!void)
                                      '#f
                                      _%prototype203613%_)))
                            (values (let ((_%$e203619%_ _%prototype203616%_))
                                      (if _%$e203619%_
                                          _%$e203619%_
                                          (create-prototype
                                           _%descriptor203500%_
                                           (##unchecked-structure-ref
                                            _%descriptor203500%_
                                            '1
                                            '#f
                                            '#f)
                                           (let ()
                                             (##fast-call
                                              class-of
                                              _%obj203515%_)))))
                                    _%obj203515%_))
                          (let ((_%$e203622%_
                                 (create-prototype
                                  _%descriptor203500%_
                                  _%klass203505%_
                                  _%obj-klass203518%_)))
                            (if _%$e203622%_
                                (let ((_%prototype203625%_ _%$e203622%_))
                                  (values (let ((_%$e203631%_
                                                 _%prototype203625%_))
                                            (if _%$e203631%_
                                                _%$e203631%_
                                                (create-prototype
                                                 _%descriptor203500%_
                                                 (##unchecked-structure-ref
                                                  _%descriptor203500%_
                                                  '1
                                                  '#f
                                                  '#f)
                                                 (let ()
                                                   (##fast-call
                                                    class-of
                                                    _%obj203515%_)))))
                                          _%obj203515%_))
                                (values (let ((_%$e203639%_ '#f))
                                          (if _%$e203639%_
                                              _%$e203639%_
                                              (create-prototype
                                               _%descriptor203500%_
                                               (##unchecked-structure-ref
                                                _%descriptor203500%_
                                                '1
                                                '#f
                                                '#f)
                                               (let ()
                                                 (##fast-call
                                                  class-of
                                                  _%obj203515%_)))))
                                        _%obj203515%_)))))))))))))
