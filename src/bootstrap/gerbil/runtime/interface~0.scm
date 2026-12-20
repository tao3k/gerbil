(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define CastError::t
    (let ((__tmp205432 (list Error::t)))
      (##fast-call
       make-class-type
       'CastError::t
       'CastError
       __tmp205432
       '()
       '()
       ':init!)))
  (define CastError?
    (let () (##fast-call __make-class-predicate CastError::t)))
  (define make-CastError
    (lambda _%$args205412%_
      (##apply make-instance CastError::t _%$args205412%_)))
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
    (lambda (_%where205286%_ _%message205287%_ . _%irritants205288%_)
      (let ((__tmp205433
             (let ((__obj205425 (##structure CastError::t '#f '#f '#f '#f)))
               (let ()
                 (declare (not safe))
                 (CastError:::init!
                  __obj205425
                  _%message205287%_
                  'where:
                  _%where205286%_
                  'irritants:
                  _%irritants205288%_))
               __obj205425)))
        (##fast-call raise __tmp205433))))
  (define interface-cast-error? CastError?)
  (define interface-instance::t
    (let ((__tmp205435 (list))
          (__tmp205434 (cons (cons 'struct: '#t) '((print: object)))))
      (##fast-call
       make-class-type
       'interface-instance::t
       'interface-instance
       __tmp205435
       '(object)
       __tmp205434
       '#f)))
  (define interface-instance?
    (let () (##fast-call __make-class-predicate interface-instance::t)))
  (define make-interface-instance
    (lambda _%$args205283%_
      (##apply make-instance interface-instance::t _%$args205283%_)))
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
    (let ((__tmp205437 (list))
          (__tmp205436
           (cons (cons 'struct: '#t)
                 (cons (cons 'final: '#t) '((print: type index))))))
      (##fast-call
       make-class-type
       'interface-descriptor::t
       'interface-descriptor
       __tmp205437
       '(type methods index)
       __tmp205436
       ':init!)))
  (define interface-descriptor?
    (let () (##fast-call __make-class-predicate interface-descriptor::t)))
  (define make-interface-descriptor
    (lambda _%$args205280%_
      (##apply make-instance interface-descriptor::t _%$args205280%_)))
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
    (lambda (_%$obj205255%_ _%index205256%_)
      (let* ((_%$obj205265%_ _%$obj205255%_) (_%index205270%_ _%index205256%_))
        (##unchecked-structure-set!
         _%$obj205265%_
         _%index205270%_
         '3
         '#f
         '#f))))
  (define interface-descriptor-index-set!
    (lambda (_%$obj205222%_ _%index205224%_)
      (let* ((_%$obj205237%_
              (let ((_%val205234%_ _%$obj205222%_))
                (if (##structure-direct-instance-of?
                     _%val205234%_
                     'interface-descriptor::t)
                    _%val205234%_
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
                         _%val205234%_))
                      '#!void))))
             (_%index205245%_
              (let ((_%val205242%_ _%index205224%_))
                (if (fixnum? _%val205242%_)
                    _%val205242%_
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
                         _%val205242%_))
                      '#!void)))))
        (__interface-descriptor-index-set! _%$obj205237%_ _%index205245%_))))
  (define __next-interface-index (let ((_%val205219%_ '0)) _%val205219%_))
  (define __next-interface-index-lock (vector '0 '#f))
  (define __get-next-interface-index
    (lambda ()
      (let ()
        (declare (not interrupts-enabled))
        (let _%again205192%_ ((_%spin205195%_ '0))
          (if (##fx= (##vector-cas! __next-interface-index-lock '0 '1 '0) '0)
              (##vector-set! __next-interface-index-lock '1 (current-thread))
              (if (##fx< _%spin205195%_ '10)
                  (let ()
                    (##thread-yield!)
                    (let ((__tmp205438 (##fx+ _%spin205195%_ '1)))
                      (declare (not safe))
                      (_%again205192%_ __tmp205438)))
                  (let ((_%owner205201%_
                         (##vector-ref __next-interface-index-lock '1)))
                    (if (eq? _%owner205201%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner205201%_)
                            (let ()
                              (##thread-yield!)
                              (let ()
                                (declare (not safe))
                                (_%again205192%_ '0)))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r205214%_
             (let ((_%index205207%_ __next-interface-index))
               (set! __next-interface-index
                     (let ((_%val205211%_
                            (let ((_g205417_ _%index205207%_) (_g205418_ '1))
                              (let ((_g205419_ (##fx+? _g205417_ _g205418_)))
                                (if _g205419_
                                    _g205419_
                                    (fx+ _g205417_ _g205418_))))))
                       _%val205211%_))
               _%index205207%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! __next-interface-index-lock '1 '#f)
            (##vector-cas! __next-interface-index-lock '0 '0 '1)))
        _%$r205214%_)))
  (define interface-descriptor:::init!
    (lambda (_%self205139%_ _%type205140%_ _%methods205141%_)
      (let ((_%self205151%_ _%self205139%_))
        (##unchecked-structure-set! _%self205151%_ _%type205140%_ '1 '#f '#f)
        (##unchecked-structure-set!
         _%self205151%_
         _%methods205141%_
         '2
         '#f
         '#f)
        (let* ((_%$obj205164%_ _%self205151%_)
               (_%index205167%_ (__get-next-interface-index))
               (_%$obj205174%_
                (let ((_%val205171%_ _%$obj205164%_)) _%val205171%_))
               (_%index205185%_
                (let ((_%val205182%_ _%index205167%_)) _%val205182%_)))
          (##unchecked-structure-set!
           _%$obj205174%_
           _%index205185%_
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
    (let ((__tmp205440 (list))
          (__tmp205439
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'prototype-table::t
       'prototype-table
       __tmp205440
       '(lock table)
       __tmp205439
       ':init!)))
  (define prototype-table?
    (let () (##fast-call __make-class-predicate prototype-table::t)))
  (define make-prototype-table
    (lambda _%$args205014%_
      (##apply make-instance prototype-table::t _%$args205014%_)))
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
    (lambda (_%self204991%_)
      (let ((_%self205001%_ _%self204991%_))
        (##unchecked-structure-set! _%self205001%_ (vector '0 '#f) '1 '#f '#f)
        (##unchecked-structure-set!
         _%self205001%_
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
    (lambda (_%prototable204837%_ _%descriptor204838%_)
      (let* ((_%prototable204847%_ _%prototable204837%_)
             (_%descriptor204852%_ _%descriptor204838%_))
        (declare (not safe) (not interrupts-enabled))
        (let ((_%tab204863%_
               (##unchecked-structure-ref _%prototable204847%_ '2 '#f '#f))
              (_%index204864%_
               (##unchecked-structure-ref _%descriptor204852%_ '3 '#f '#f)))
          (if (##fx< _%index204864%_ (vector-length _%tab204863%_))
              (if (##fx<= '0 _%index204864%_)
                  (##vector-ref _%tab204863%_ _%index204864%_)
                  (vector-ref _%tab204863%_ _%index204864%_))
              '#f)))))
  (define __prototype-table-get
    (lambda (_%prototable204812%_ _%descriptor204813%_)
      (let* ((_%prototable204822%_ _%prototable204812%_)
             (_%descriptor204827%_ _%descriptor204813%_))
        (____prototype-table-get _%prototable204822%_ _%descriptor204827%_))))
  (define ____prototype-table-set!
    (lambda (_%prototable204749%_ _%descriptor204750%_ _%prototype204751%_)
      (let* ((_%prototable204760%_ _%prototable204749%_)
             (_%descriptor204765%_ _%descriptor204750%_))
        (declare (not safe))
        (let ((_%lock204776%_
               (##unchecked-structure-ref _%prototable204760%_ '1 '#f '#f))
              (_%index204777%_
               (##unchecked-structure-ref _%descriptor204765%_ '3 '#f '#f)))
          (let ()
            (declare (not interrupts-enabled))
            (let _%again204784%_ ((_%spin204787%_ '0))
              (if (##fx= (##vector-cas! _%lock204776%_ '0 '1 '0) '0)
                  (##vector-set! _%lock204776%_ '1 (current-thread))
                  (if (##fx< _%spin204787%_ '10)
                      (let ()
                        (##thread-yield!)
                        (_%again204784%_ (##fx+ _%spin204787%_ '1)))
                      (let ((_%owner204793%_ (##vector-ref _%lock204776%_ '1)))
                        (if (eq? _%owner204793%_ (macro-current-thread))
                            (##thread-deadlock-action!)
                            (if (macro-thread-end-condvar _%owner204793%_)
                                (let () (##thread-yield!) (_%again204784%_ '0))
                                (##thread-deadlock-action!))))))))
          (let ((_%$r204807%_
                 (let ((_%tab204799%_
                        (##unchecked-structure-ref
                         _%prototable204760%_
                         '2
                         '#f
                         '#f)))
                   (if (##fx< _%index204777%_ (vector-length _%tab204799%_))
                       (vector-set!
                        _%tab204799%_
                        _%index204777%_
                        _%prototype204751%_)
                       (let ((_%new-size204801%_ __next-interface-index))
                         (if (##fx< _%index204777%_ _%new-size204801%_)
                             (let ((_%new-tab204805%_
                                    (##make-vector _%new-size204801%_ '#f)))
                               (subvector-move!
                                _%tab204799%_
                                '0
                                (vector-length _%tab204799%_)
                                _%new-tab204805%_
                                '0)
                               (if (##fx<= '0 _%index204777%_)
                                   (begin
                                     (##vector-set!
                                      _%new-tab204805%_
                                      _%index204777%_
                                      _%prototype204751%_)
                                     '#!void)
                                   (vector-set!
                                    _%new-tab204805%_
                                    _%index204777%_
                                    _%prototype204751%_))
                               (##unchecked-structure-set!
                                _%prototable204760%_
                                _%new-tab204805%_
                                '2
                                '#f
                                '#f))
                             (error '"interface index out of range"
                                    'interface:
                                    _%descriptor204765%_
                                    'index:
                                    _%index204777%_
                                    'max-index:
                                    _%new-size204801%_)))))))
            (let ()
              (declare (not interrupts-enabled))
              (begin
                (##vector-set! _%lock204776%_ '1 '#f)
                (##vector-cas! _%lock204776%_ '0 '0 '1)))
            _%$r204807%_)))))
  (define __prototype-table-set!
    (lambda (_%prototable204723%_ _%descriptor204724%_ _%prototype204725%_)
      (let* ((_%prototable204734%_ _%prototable204723%_)
             (_%descriptor204739%_ _%descriptor204724%_))
        (____prototype-table-set!
         _%prototable204734%_
         _%descriptor204739%_
         _%prototype204725%_))))
  (define interface-subclass?
    (lambda (_%klass204716%_)
      (let ((_%$%super204717204719%_ (##type-super _%klass204716%_)))
        (if _%$%super204717204719%_
            (let ((_%super204721%_ _%$%super204717204719%_))
              (##fast-call __substruct? _%super204721%_ interface-instance::t))
            '#f))))
  (define class-type-interface-table
    (lambda (_%klass204704%_)
      (let ((_%$e204706%_
             (##unchecked-structure-ref _%klass204704%_ '13 '#f '#f)))
        (if _%$e204706%_
            _%$e204706%_
            (let ((_%tab204710%_
                   (let ((__obj205429
                          (##structure prototype-table::t '#f '#f)))
                     (prototype-table:::init! __obj205429)
                     __obj205429)))
              (##unchecked-structure-set!
               _%klass204704%_
               _%tab204710%_
               '13
               '#f
               '#f)
              _%tab204710%_)))))
  (define create-prototype
    (lambda (_%descriptor204404%_ _%klass204405%_ _%obj-klass204406%_)
      (let ((_%method-table204422%_
             (let* ((_%klass204408%_ _%obj-klass204406%_)
                    (_%klass204415%_
                     (let ((_%val204412%_ _%klass204408%_))
                       (if (##structure-instance-of? _%val204412%_ 'class)
                           _%val204412%_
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
                                _%val204412%_))
                             '#!void)))))
               (##fast-call __specialize-class _%klass204415%_))))
        (let _%loop204425%_ ((_%count204428%_ '0)
                             (_%rest204430%_
                              (##unchecked-structure-ref
                               _%descriptor204404%_
                               '2
                               '#f
                               '#f))
                             (_%methods204432%_ '()))
          (let* ((_%count204444%_ _%count204428%_)
                 (_%$%rest204455204463%_ _%rest204430%_)
                 (_%$%else204457204570%_
                  (lambda ()
                    (let ((_%prototype204471%_
                           (let ((__obj205430
                                  (##make-structure
                                   _%klass204405%_
                                   (##fx+ _%count204444%_ '2))))
                             (let ()
                               (##fast-call __object-fill! __obj205430 '#f))
                             __obj205430)))
                      (let _%loop204479%_ ((_%off204481%_
                                            (##fx+ _%count204444%_ '1))
                                           (_%rest204483%_ _%methods204432%_))
                        (let* ((_%off204493%_ _%off204481%_)
                               (_%$%rest204504204512%_ _%rest204483%_)
                               (_%$%else204506204551%_
                                (lambda ()
                                  (let ((_%tab204520%_
                                         (class-type-interface-table
                                          _%obj-klass204406%_)))
                                    (let* ((_%prototable204523%_ _%tab204520%_)
                                           (_%descriptor204526%_
                                            _%descriptor204404%_)
                                           (_%prototype204529%_
                                            _%prototype204471%_)
                                           (_%prototable204533%_
                                            _%prototable204523%_)
                                           (_%descriptor204545%_
                                            _%descriptor204526%_))
                                      (____prototype-table-set!
                                       _%prototable204533%_
                                       _%descriptor204545%_
                                       _%prototype204529%_))
                                    _%prototype204471%_)))
                               (_%$%K204508204558%_
                                (lambda (_%rest204554%_ _%method204555%_)
                                  (##unchecked-structure-set!
                                   _%prototype204471%_
                                   _%method204555%_
                                   _%off204493%_
                                   _%klass204405%_
                                   '#f)
                                  (let ((__tmp205441 (##fx- _%off204493%_ '1)))
                                    (declare (not safe))
                                    (_%loop204479%_
                                     __tmp205441
                                     _%rest204554%_)))))
                          (if (pair? _%$%rest204504204512%_)
                              (let ((_%$%hd204509204561%_
                                     (##car _%$%rest204504204512%_))
                                    (_%$%tl204510204563%_
                                     (##cdr _%$%rest204504204512%_)))
                                (let* ((_%method204566%_ _%$%hd204509204561%_)
                                       (_%rest204568%_ _%$%tl204510204563%_))
                                  (declare (not safe))
                                  (_%$%K204508204558%_
                                   _%rest204568%_
                                   _%method204566%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else204506204551%_))))))))
                 (_%$%K204459204692%_
                  (lambda (_%rest204573%_ _%method-spec204574%_)
                    (if (pair? _%method-spec204574%_)
                        (let _%loop-inner204578%_ ((_%methods-rest204581%_
                                                    _%method-spec204574%_))
                          (let* ((_%$%methods-rest204583204591%_
                                  _%methods-rest204581%_)
                                 (_%$%else204585204633%_
                                  (lambda ()
                                    (let ((_%tab204599%_
                                           (class-type-interface-table
                                            _%obj-klass204406%_)))
                                      (let* ((_%prototable204601%_
                                              _%tab204599%_)
                                             (_%descriptor204604%_
                                              _%descriptor204404%_)
                                             (_%prototype204607%_ '#!void)
                                             (_%prototable204611%_
                                              _%prototable204601%_)
                                             (_%descriptor204627%_
                                              _%descriptor204604%_))
                                        (____prototype-table-set!
                                         _%prototable204611%_
                                         _%descriptor204627%_
                                         _%prototype204607%_))
                                      (let ()
                                        (raise-cast-error
                                         'create-prototype
                                         '"cannot create interface prototype; missing method"
                                         'interface:
                                         _%descriptor204404%_
                                         'class:
                                         _%obj-klass204406%_
                                         'method:
                                         _%method-spec204574%_)
                                        '#!void))))
                                 (_%$%K204587204646%_
                                  (lambda (_%methods-rest204636%_
                                           _%method-name204637%_)
                                    (let ((_%$e204640%_
                                           (let ()
                                             (##fast-call
                                              symbolic-table-ref
                                              _%method-table204422%_
                                              _%method-name204637%_
                                              '#f))))
                                      (if _%$e204640%_
                                          (let ((_%method204643%_
                                                 _%$e204640%_))
                                            (let ((__tmp205443
                                                   (##fx+ _%count204444%_ '1))
                                                  (__tmp205442
                                                   (cons _%method204643%_
                                                         _%methods204432%_)))
                                              (declare (not safe))
                                              (_%loop204425%_
                                               __tmp205443
                                               _%rest204573%_
                                               __tmp205442)))
                                          (let ()
                                            (declare (not safe))
                                            (_%loop-inner204578%_
                                             _%methods-rest204636%_)))))))
                            (if (pair? _%$%methods-rest204583204591%_)
                                (let ((_%$%hd204588204649%_
                                       (##car _%$%methods-rest204583204591%_))
                                      (_%$%tl204589204651%_
                                       (##cdr _%$%methods-rest204583204591%_)))
                                  (let* ((_%method-name204654%_
                                          _%$%hd204588204649%_)
                                         (_%methods-rest204656%_
                                          _%$%tl204589204651%_))
                                    (declare (not safe))
                                    (_%$%K204587204646%_
                                     _%methods-rest204656%_
                                     _%method-name204654%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else204585204633%_)))))
                        (let ((_%$e204658%_
                               (let ()
                                 (##fast-call
                                  symbolic-table-ref
                                  _%method-table204422%_
                                  _%method-spec204574%_
                                  '#f))))
                          (if _%$e204658%_
                              (let ((_%method204661%_ _%$e204658%_))
                                (let ((__tmp205445 (##fx+ _%count204444%_ '1))
                                      (__tmp205444
                                       (cons _%method204661%_
                                             _%methods204432%_)))
                                  (declare (not safe))
                                  (_%loop204425%_
                                   __tmp205445
                                   _%rest204573%_
                                   __tmp205444)))
                              (let ((_%tab204664%_
                                     (class-type-interface-table
                                      _%obj-klass204406%_)))
                                (let* ((_%prototable204666%_ _%tab204664%_)
                                       (_%descriptor204669%_
                                        _%descriptor204404%_)
                                       (_%prototype204672%_ '#!void)
                                       (_%prototable204676%_
                                        _%prototable204666%_)
                                       (_%descriptor204686%_
                                        _%descriptor204669%_))
                                  (____prototype-table-set!
                                   _%prototable204676%_
                                   _%descriptor204686%_
                                   _%prototype204672%_))
                                (let ()
                                  (raise-cast-error
                                   'create-prototype
                                   '"cannot create interface prototype; missing method"
                                   'interface:
                                   _%descriptor204404%_
                                   'class:
                                   _%obj-klass204406%_
                                   'method:
                                   _%method-spec204574%_)
                                  '#!void))))))))
            (if (pair? _%$%rest204455204463%_)
                (let ((_%$%hd204460204695%_ (##car _%$%rest204455204463%_))
                      (_%$%tl204461204697%_ (##cdr _%$%rest204455204463%_)))
                  (let* ((_%method-spec204700%_ _%$%hd204460204695%_)
                         (_%rest204702%_ _%$%tl204461204697%_))
                    (declare (not safe))
                    (_%$%K204459204692%_
                     _%rest204702%_
                     _%method-spec204700%_)))
                (let () (declare (not safe)) (_%$%else204457204570%_))))))))
  (define try-create-prototype
    (lambda (_%descriptor204104%_ _%klass204105%_ _%obj-klass204106%_)
      (let ((_%method-table204122%_
             (let* ((_%klass204108%_ _%obj-klass204106%_)
                    (_%klass204115%_
                     (let ((_%val204112%_ _%klass204108%_))
                       (if (##structure-instance-of? _%val204112%_ 'class)
                           _%val204112%_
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
                                _%val204112%_))
                             '#!void)))))
               (##fast-call __specialize-class _%klass204115%_))))
        (let _%loop204125%_ ((_%count204128%_ '0)
                             (_%rest204130%_
                              (##unchecked-structure-ref
                               _%descriptor204104%_
                               '2
                               '#f
                               '#f))
                             (_%methods204132%_ '()))
          (let* ((_%count204144%_ _%count204128%_)
                 (_%$%rest204155204163%_ _%rest204130%_)
                 (_%$%else204157204270%_
                  (lambda ()
                    (let ((_%prototype204171%_
                           (let ((__obj205431
                                  (##make-structure
                                   _%klass204105%_
                                   (##fx+ _%count204144%_ '2))))
                             (let ()
                               (##fast-call __object-fill! __obj205431 '#f))
                             __obj205431)))
                      (let _%loop204179%_ ((_%off204181%_
                                            (##fx+ _%count204144%_ '1))
                                           (_%rest204183%_ _%methods204132%_))
                        (let* ((_%off204193%_ _%off204181%_)
                               (_%$%rest204204204212%_ _%rest204183%_)
                               (_%$%else204206204251%_
                                (lambda ()
                                  (let ((_%tab204220%_
                                         (class-type-interface-table
                                          _%obj-klass204106%_)))
                                    (let* ((_%prototable204223%_ _%tab204220%_)
                                           (_%descriptor204226%_
                                            _%descriptor204104%_)
                                           (_%prototype204229%_
                                            _%prototype204171%_)
                                           (_%prototable204233%_
                                            _%prototable204223%_)
                                           (_%descriptor204245%_
                                            _%descriptor204226%_))
                                      (____prototype-table-set!
                                       _%prototable204233%_
                                       _%descriptor204245%_
                                       _%prototype204229%_))
                                    _%prototype204171%_)))
                               (_%$%K204208204258%_
                                (lambda (_%rest204254%_ _%method204255%_)
                                  (##unchecked-structure-set!
                                   _%prototype204171%_
                                   _%method204255%_
                                   _%off204193%_
                                   _%klass204105%_
                                   '#f)
                                  (let ((__tmp205446 (##fx- _%off204193%_ '1)))
                                    (declare (not safe))
                                    (_%loop204179%_
                                     __tmp205446
                                     _%rest204254%_)))))
                          (if (pair? _%$%rest204204204212%_)
                              (let ((_%$%hd204209204261%_
                                     (##car _%$%rest204204204212%_))
                                    (_%$%tl204210204263%_
                                     (##cdr _%$%rest204204204212%_)))
                                (let* ((_%method204266%_ _%$%hd204209204261%_)
                                       (_%rest204268%_ _%$%tl204210204263%_))
                                  (declare (not safe))
                                  (_%$%K204208204258%_
                                   _%rest204268%_
                                   _%method204266%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else204206204251%_))))))))
                 (_%$%K204159204392%_
                  (lambda (_%rest204273%_ _%method-spec204274%_)
                    (if (pair? _%method-spec204274%_)
                        (let _%loop-inner204278%_ ((_%methods-rest204281%_
                                                    _%method-spec204274%_))
                          (let* ((_%$%methods-rest204283204291%_
                                  _%methods-rest204281%_)
                                 (_%$%else204285204333%_
                                  (lambda ()
                                    (let ((_%tab204299%_
                                           (class-type-interface-table
                                            _%obj-klass204106%_)))
                                      (let* ((_%prototable204301%_
                                              _%tab204299%_)
                                             (_%descriptor204304%_
                                              _%descriptor204104%_)
                                             (_%prototype204307%_ '#!void)
                                             (_%prototable204311%_
                                              _%prototable204301%_)
                                             (_%descriptor204327%_
                                              _%descriptor204304%_))
                                        (____prototype-table-set!
                                         _%prototable204311%_
                                         _%descriptor204327%_
                                         _%prototype204307%_))
                                      '#f)))
                                 (_%$%K204287204346%_
                                  (lambda (_%methods-rest204336%_
                                           _%method-name204337%_)
                                    (let ((_%$e204340%_
                                           (let ()
                                             (##fast-call
                                              symbolic-table-ref
                                              _%method-table204122%_
                                              _%method-name204337%_
                                              '#f))))
                                      (if _%$e204340%_
                                          (let ((_%method204343%_
                                                 _%$e204340%_))
                                            (let ((__tmp205448
                                                   (##fx+ _%count204144%_ '1))
                                                  (__tmp205447
                                                   (cons _%method204343%_
                                                         _%methods204132%_)))
                                              (declare (not safe))
                                              (_%loop204125%_
                                               __tmp205448
                                               _%rest204273%_
                                               __tmp205447)))
                                          (let ()
                                            (declare (not safe))
                                            (_%loop-inner204278%_
                                             _%methods-rest204336%_)))))))
                            (if (pair? _%$%methods-rest204283204291%_)
                                (let ((_%$%hd204288204349%_
                                       (##car _%$%methods-rest204283204291%_))
                                      (_%$%tl204289204351%_
                                       (##cdr _%$%methods-rest204283204291%_)))
                                  (let* ((_%method-name204354%_
                                          _%$%hd204288204349%_)
                                         (_%methods-rest204356%_
                                          _%$%tl204289204351%_))
                                    (declare (not safe))
                                    (_%$%K204287204346%_
                                     _%methods-rest204356%_
                                     _%method-name204354%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else204285204333%_)))))
                        (let ((_%$e204358%_
                               (let ()
                                 (##fast-call
                                  symbolic-table-ref
                                  _%method-table204122%_
                                  _%method-spec204274%_
                                  '#f))))
                          (if _%$e204358%_
                              (let ((_%method204361%_ _%$e204358%_))
                                (let ((__tmp205450 (##fx+ _%count204144%_ '1))
                                      (__tmp205449
                                       (cons _%method204361%_
                                             _%methods204132%_)))
                                  (declare (not safe))
                                  (_%loop204125%_
                                   __tmp205450
                                   _%rest204273%_
                                   __tmp205449)))
                              (let ((_%tab204364%_
                                     (class-type-interface-table
                                      _%obj-klass204106%_)))
                                (let* ((_%prototable204366%_ _%tab204364%_)
                                       (_%descriptor204369%_
                                        _%descriptor204104%_)
                                       (_%prototype204372%_ '#!void)
                                       (_%prototable204376%_
                                        _%prototable204366%_)
                                       (_%descriptor204386%_
                                        _%descriptor204369%_))
                                  (____prototype-table-set!
                                   _%prototable204376%_
                                   _%descriptor204386%_
                                   _%prototype204372%_))
                                '#f)))))))
            (if (pair? _%$%rest204155204163%_)
                (let ((_%$%hd204160204395%_ (##car _%$%rest204155204163%_))
                      (_%$%tl204161204397%_ (##cdr _%$%rest204155204163%_)))
                  (let* ((_%method-spec204400%_ _%$%hd204160204395%_)
                         (_%rest204402%_ _%$%tl204161204397%_))
                    (declare (not safe))
                    (_%$%K204159204392%_
                     _%rest204402%_
                     _%method-spec204400%_)))
                (let () (declare (not safe)) (_%$%else204157204270%_))))))))
  (define cast
    (lambda (_%descriptor204100%_ _%obj204101%_)
      (declare (not interrupts-enabled))
      (if (##structure-direct-instance-of?
           _%obj204101%_
           (##type-id
            (##unchecked-structure-ref _%descriptor204100%_ '1 '#f '#f)))
          _%obj204101%_
          (cast-adapt _%descriptor204100%_ _%obj204101%_))))
  (define __cast-to
    (lambda (_%exemplar204071%_ _%obj204072%_)
      (let* ((_%exemplar204081%_ _%exemplar204071%_)
             (_%klass204093%_
              (let () (##fast-call class-of _%exemplar204081%_)))
             (_%descriptor204097%_
              (let ((__tmp205451
                     (##unchecked-structure-ref _%klass204093%_ '9 '#f '#f)))
                (##fast-call agetq__0 'interface-descriptor: __tmp205451))))
        (if (and (##structure-direct-instance-of?
                  _%descriptor204097%_
                  'interface-descriptor::t)
                 (eq? (##unchecked-structure-ref
                       _%descriptor204097%_
                       '1
                       '#f
                       '#f)
                      _%klass204093%_))
            (let ()
              (declare (not safe))
              (cast _%descriptor204097%_ _%obj204072%_))
            (raise-cast-error
             'cast-to
             '"expected a concrete interface instance"
             'exemplar:
             _%exemplar204081%_)))))
  (define cast-to
    (lambda (_%exemplar204046%_ _%obj204047%_)
      (let ((_%exemplar204059%_
             (let ((_%val204056%_ _%exemplar204046%_))
               (if (##structure-instance-of?
                    _%val204056%_
                    'interface-instance::t)
                   _%val204056%_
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
                        _%val204056%_))
                     '#!void)))))
        (__cast-to _%exemplar204059%_ _%obj204047%_))))
  (define cast-adapt
    (lambda (_%descriptor203880%_ _%obj203881%_)
      (declare (not interrupts-enabled))
      (let ((_%klass203884%_
             (##unchecked-structure-ref _%descriptor203880%_ '1 '#f '#f))
            (_%obj-klass203885%_
             (let () (##fast-call class-of _%obj203881%_))))
        (if (let* ((_%klass203890%_ _%klass203884%_)
                   (_%val203903%_
                    (let ((_%klass203897%_
                           (let ((_%val203894%_ _%klass203890%_))
                             (if (##structure-instance-of?
                                  _%val203894%_
                                  'class)
                                 _%val203894%_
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
                                      _%val203894%_))
                                   '#!void)))))
                      (##fx= (##fxand (##type-flags _%klass203897%_)
                                      type-flag-concrete)
                             '0))))
              _%val203903%_)
            (if (let* ((_%klass203906%_ _%klass203884%_)
                       (_%obj203909%_ _%obj203881%_)
                       (_%klass203916%_
                        (let ((_%val203913%_ _%klass203906%_))
                          (if (##structure-instance-of? _%val203913%_ 'class)
                              _%val203913%_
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
                                   _%val203913%_))
                                '#!void)))))
                  (##fast-call
                   __struct-instance?
                   _%klass203916%_
                   _%obj203909%_))
                _%obj203881%_
                (raise-cast-error
                 'cast
                 '"expected an instance of the abstract interface"
                 _%klass203884%_
                 _%obj203881%_))
            (if (##structure-instance-of? _%obj203881%_ 'interface-instance::t)
                (let _%loop-interface203924%_ ((_%iface-klass203927%_
                                                _%obj-klass203885%_))
                  (if _%iface-klass203927%_
                      (let* ((_%tab203930%_
                              (class-type-interface-table
                               _%iface-klass203927%_))
                             (_%$e203954%_
                              (let* ((_%prototable203933%_ _%tab203930%_)
                                     (_%descriptor203936%_
                                      _%descriptor203880%_)
                                     (_%prototable203940%_
                                      _%prototable203933%_)
                                     (_%descriptor203950%_
                                      _%descriptor203936%_))
                                (____prototype-table-get
                                 _%prototable203940%_
                                 _%descriptor203950%_))))
                        (if _%$e203954%_
                            (let ((_%prototype203957%_ _%$e203954%_))
                              (if (eq? _%prototype203957%_ '#!void)
                                  (let ((__tmp205452
                                         (##type-super _%iface-klass203927%_)))
                                    (declare (not safe))
                                    (_%loop-interface203924%_ __tmp205452))
                                  (let ((_%instance203967%_
                                         (##structure-copy
                                          (let ((_%$e203964%_
                                                 _%prototype203957%_))
                                            (if _%$e203964%_
                                                _%$e203964%_
                                                (create-prototype
                                                 _%descriptor203880%_
                                                 (##unchecked-structure-ref
                                                  _%descriptor203880%_
                                                  '1
                                                  '#f
                                                  '#f)
                                                 (let ()
                                                   (##fast-call
                                                    class-of
                                                    _%obj203881%_))))))))
                                    (##unchecked-structure-set!
                                     _%instance203967%_
                                     _%obj203881%_
                                     '1
                                     '#f
                                     'cast)
                                    _%instance203967%_)))
                            (let ((_%$e203969%_
                                   (try-create-prototype
                                    _%descriptor203880%_
                                    _%klass203884%_
                                    _%iface-klass203927%_)))
                              (if _%$e203969%_
                                  (let* ((_%prototype203972%_ _%$e203969%_)
                                         (_%instance203981%_
                                          (##structure-copy
                                           (let ((_%$e203978%_
                                                  _%prototype203972%_))
                                             (if _%$e203978%_
                                                 _%$e203978%_
                                                 (create-prototype
                                                  _%descriptor203880%_
                                                  (##unchecked-structure-ref
                                                   _%descriptor203880%_
                                                   '1
                                                   '#f
                                                   '#f)
                                                  (let ()
                                                    (##fast-call
                                                     class-of
                                                     _%obj203881%_))))))))
                                    (##unchecked-structure-set!
                                     _%instance203981%_
                                     _%obj203881%_
                                     '1
                                     '#f
                                     'cast)
                                    _%instance203981%_)
                                  (let ((__tmp205453
                                         (##type-super _%iface-klass203927%_)))
                                    (declare (not safe))
                                    (_%loop-interface203924%_ __tmp205453))))))
                      (let ((_%inner203984%_
                             (##unchecked-structure-ref
                              _%obj203881%_
                              '1
                              '#f
                              '#f)))
                        (if (##structure-direct-instance-of?
                             _%inner203984%_
                             (##type-id
                              (##unchecked-structure-ref
                               _%descriptor203880%_
                               '1
                               '#f
                               '#f)))
                            _%inner203984%_
                            (cast-adapt
                             _%descriptor203880%_
                             _%inner203984%_)))))
                (let* ((_%tab203987%_
                        (class-type-interface-table _%obj-klass203885%_))
                       (_%$e204008%_
                        (let* ((_%prototable203989%_ _%tab203987%_)
                               (_%descriptor203992%_ _%descriptor203880%_)
                               (_%prototable203996%_ _%prototable203989%_)
                               (_%descriptor204004%_ _%descriptor203992%_))
                          (____prototype-table-get
                           _%prototable203996%_
                           _%descriptor204004%_))))
                  (if _%$e204008%_
                      (let* ((_%prototype204011%_ _%$e204008%_)
                             (_%prototype204014%_
                              (if (eq? _%prototype204011%_ '#!void)
                                  '#f
                                  _%prototype204011%_))
                             (_%instance204020%_
                              (##structure-copy
                               (let ((_%$e204017%_ _%prototype204014%_))
                                 (if _%$e204017%_
                                     _%$e204017%_
                                     (create-prototype
                                      _%descriptor203880%_
                                      (##unchecked-structure-ref
                                       _%descriptor203880%_
                                       '1
                                       '#f
                                       '#f)
                                      (let ()
                                        (##fast-call
                                         class-of
                                         _%obj203881%_))))))))
                        (##unchecked-structure-set!
                         _%instance204020%_
                         _%obj203881%_
                         '1
                         '#f
                         'cast)
                        _%instance204020%_)
                      (let ((_%$e204022%_
                             (create-prototype
                              _%descriptor203880%_
                              _%klass203884%_
                              _%obj-klass203885%_)))
                        (if _%$e204022%_
                            (let* ((_%prototype204025%_ _%$e204022%_)
                                   (_%instance204034%_
                                    (##structure-copy
                                     (let ((_%$e204031%_ _%prototype204025%_))
                                       (if _%$e204031%_
                                           _%$e204031%_
                                           (create-prototype
                                            _%descriptor203880%_
                                            (##unchecked-structure-ref
                                             _%descriptor203880%_
                                             '1
                                             '#f
                                             '#f)
                                            (let ()
                                              (##fast-call
                                               class-of
                                               _%obj203881%_))))))))
                              (##unchecked-structure-set!
                               _%instance204034%_
                               _%obj203881%_
                               '1
                               '#f
                               'cast)
                              _%instance204034%_)
                            (let ((_%instance204044%_
                                   (##structure-copy
                                    (let ((_%$e204041%_ '#f))
                                      (if _%$e204041%_
                                          _%$e204041%_
                                          (create-prototype
                                           _%descriptor203880%_
                                           (##unchecked-structure-ref
                                            _%descriptor203880%_
                                            '1
                                            '#f
                                            '#f)
                                           (let ()
                                             (##fast-call
                                              class-of
                                              _%obj203881%_))))))))
                              (##unchecked-structure-set!
                               _%instance204044%_
                               _%obj203881%_
                               '1
                               '#f
                               'cast)
                              _%instance204044%_))))))))))
  (define try-cast
    (lambda (_%descriptor203722%_ _%obj203723%_)
      (declare (not interrupts-enabled))
      (let ((_%klass203726%_
             (##unchecked-structure-ref _%descriptor203722%_ '1 '#f '#f)))
        (if (##structure-direct-instance-of?
             _%obj203723%_
             (##type-id _%klass203726%_))
            _%obj203723%_
            (if (let* ((_%klass203729%_ _%klass203726%_)
                       (_%val203745%_
                        (let ((_%klass203736%_
                               (let ((_%val203733%_ _%klass203729%_))
                                 (if (##structure-instance-of?
                                      _%val203733%_
                                      'class)
                                     _%val203733%_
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
                                          _%val203733%_))
                                       '#!void)))))
                          (##fx= (##fxand (##type-flags _%klass203736%_)
                                          type-flag-concrete)
                                 '0))))
                  _%val203745%_)
                (if (let* ((_%klass203749%_ _%klass203726%_)
                           (_%obj203752%_ _%obj203723%_)
                           (_%klass203759%_
                            (let ((_%val203756%_ _%klass203749%_))
                              (if (##structure-instance-of?
                                   _%val203756%_
                                   'class)
                                  _%val203756%_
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
                                       _%val203756%_))
                                    '#!void)))))
                      (##fast-call
                       __struct-instance?
                       _%klass203759%_
                       _%obj203752%_))
                    _%obj203723%_
                    '#f)
                (let ((_%obj-klass203768%_
                       (let () (##fast-call class-of _%obj203723%_))))
                  (if (##structure-instance-of?
                       _%obj203723%_
                       'interface-instance::t)
                      (let _%loop-interface203773%_ ((_%iface-klass203776%_
                                                      _%obj-klass203768%_))
                        (if _%iface-klass203776%_
                            (let* ((_%tab203779%_
                                    (class-type-interface-table
                                     _%iface-klass203776%_))
                                   (_%$e203803%_
                                    (let* ((_%prototable203782%_ _%tab203779%_)
                                           (_%descriptor203785%_
                                            _%descriptor203722%_)
                                           (_%prototable203789%_
                                            _%prototable203782%_)
                                           (_%descriptor203799%_
                                            _%descriptor203785%_))
                                      (____prototype-table-get
                                       _%prototable203789%_
                                       _%descriptor203799%_))))
                              (if _%$e203803%_
                                  (let ((_%prototype203806%_ _%$e203803%_))
                                    (if (eq? _%prototype203806%_ '#!void)
                                        (let ((__tmp205454
                                               (##type-super
                                                _%iface-klass203776%_)))
                                          (declare (not safe))
                                          (_%loop-interface203773%_
                                           __tmp205454))
                                        (if _%prototype203806%_
                                            (let ((_%instance203813%_
                                                   (##structure-copy
                                                    _%prototype203806%_)))
                                              (##unchecked-structure-set!
                                               _%instance203813%_
                                               _%obj203723%_
                                               '1
                                               '#f
                                               'cast)
                                              _%instance203813%_)
                                            '#f)))
                                  (let ((_%$e203815%_
                                         (try-create-prototype
                                          _%descriptor203722%_
                                          _%klass203726%_
                                          _%iface-klass203776%_)))
                                    (if _%$e203815%_
                                        (let ((_%prototype203818%_
                                               _%$e203815%_))
                                          (if _%prototype203818%_
                                              (let ((_%instance203824%_
                                                     (##structure-copy
                                                      _%prototype203818%_)))
                                                (##unchecked-structure-set!
                                                 _%instance203824%_
                                                 _%obj203723%_
                                                 '1
                                                 '#f
                                                 'cast)
                                                _%instance203824%_)
                                              '#f))
                                        (let ((__tmp205455
                                               (##type-super
                                                _%iface-klass203776%_)))
                                          (declare (not safe))
                                          (_%loop-interface203773%_
                                           __tmp205455))))))
                            (let ((_%inner203827%_
                                   (##unchecked-structure-ref
                                    _%obj203723%_
                                    '1
                                    '#f
                                    '#f)))
                              (try-cast
                               _%descriptor203722%_
                               _%inner203827%_))))
                      (let* ((_%tab203830%_
                              (class-type-interface-table _%obj-klass203768%_))
                             (_%$e203851%_
                              (let* ((_%prototable203832%_ _%tab203830%_)
                                     (_%descriptor203835%_
                                      _%descriptor203722%_)
                                     (_%prototable203839%_
                                      _%prototable203832%_)
                                     (_%descriptor203847%_
                                      _%descriptor203835%_))
                                (____prototype-table-get
                                 _%prototable203839%_
                                 _%descriptor203847%_))))
                        (if _%$e203851%_
                            (let* ((_%prototype203854%_ _%$e203851%_)
                                   (_%prototype203857%_
                                    (if (eq? _%prototype203854%_ '#!void)
                                        '#f
                                        _%prototype203854%_)))
                              (if _%prototype203857%_
                                  (let ((_%instance203860%_
                                         (##structure-copy
                                          _%prototype203857%_)))
                                    (##unchecked-structure-set!
                                     _%instance203860%_
                                     _%obj203723%_
                                     '1
                                     '#f
                                     'cast)
                                    _%instance203860%_)
                                  '#f))
                            (let ((_%$e203862%_
                                   (try-create-prototype
                                    _%descriptor203722%_
                                    _%klass203726%_
                                    _%obj-klass203768%_)))
                              (if _%$e203862%_
                                  (let ((_%prototype203865%_ _%$e203862%_))
                                    (if _%prototype203865%_
                                        (let ((_%instance203871%_
                                               (##structure-copy
                                                _%prototype203865%_)))
                                          (##unchecked-structure-set!
                                           _%instance203871%_
                                           _%obj203723%_
                                           '1
                                           '#f
                                           'cast)
                                          _%instance203871%_)
                                        '#f))
                                  '#f)))))))))))
  (define satisfies?
    (lambda (_%descriptor203595%_ _%obj203597%_)
      (let* ((_%klass203600%_
              (##unchecked-structure-ref _%descriptor203595%_ '1 '#f '#f))
             (_%klass-id203603%_ (##type-id _%klass203600%_)))
        (let _%loop203607%_ ((_%obj203610%_ _%obj203597%_))
          (declare (not interrupts-enabled))
          (let ((_%obj-klass203613%_
                 (let () (##fast-call class-of _%obj203610%_))))
            (if (##eq? _%klass-id203603%_ (##type-id _%obj-klass203613%_))
                '#t
                (if (##structure-instance-of?
                     _%obj203610%_
                     'interface-instance::t)
                    (let _%loop-interface203627%_ ((_%iface-klass203630%_
                                                    _%obj-klass203613%_))
                      (if _%iface-klass203630%_
                          (let* ((_%tab203633%_
                                  (class-type-interface-table
                                   _%iface-klass203630%_))
                                 (_%$e203657%_
                                  (let* ((_%prototable203636%_ _%tab203633%_)
                                         (_%descriptor203639%_
                                          _%descriptor203595%_)
                                         (_%prototable203643%_
                                          _%prototable203636%_)
                                         (_%descriptor203653%_
                                          _%descriptor203639%_))
                                    (____prototype-table-get
                                     _%prototable203643%_
                                     _%descriptor203653%_))))
                            (if _%$e203657%_
                                (let ((_%prototype203660%_ _%$e203657%_))
                                  (if (eq? _%prototype203660%_ '#!void)
                                      (let ((__tmp205456
                                             (##type-super
                                              _%iface-klass203630%_)))
                                        (declare (not safe))
                                        (_%loop-interface203627%_ __tmp205456))
                                      (if _%prototype203660%_ '#t '#f)))
                                (let ((_%$e203667%_
                                       (try-create-prototype
                                        _%descriptor203595%_
                                        _%klass203600%_
                                        _%iface-klass203630%_)))
                                  (if _%$e203667%_
                                      (let ((_%prototype203670%_ _%$e203667%_))
                                        (if _%prototype203670%_ '#t '#f))
                                      (let ((__tmp205457
                                             (##type-super
                                              _%iface-klass203630%_)))
                                        (declare (not safe))
                                        (_%loop-interface203627%_
                                         __tmp205457))))))
                          (let ((__tmp205458
                                 (##unchecked-structure-ref
                                  _%obj203610%_
                                  '1
                                  '#f
                                  '#f)))
                            (declare (not safe))
                            (_%loop203607%_ __tmp205458))))
                    (let* ((_%tab203678%_
                            (class-type-interface-table _%obj-klass203613%_))
                           (_%$e203699%_
                            (let* ((_%prototable203680%_ _%tab203678%_)
                                   (_%descriptor203683%_ _%descriptor203595%_)
                                   (_%prototable203687%_ _%prototable203680%_)
                                   (_%descriptor203695%_ _%descriptor203683%_))
                              (____prototype-table-get
                               _%prototable203687%_
                               _%descriptor203695%_))))
                      (if _%$e203699%_
                          (let* ((_%prototype203702%_ _%$e203699%_)
                                 (_%prototype203705%_
                                  (if (eq? _%prototype203702%_ '#!void)
                                      '#f
                                      _%prototype203702%_)))
                            (if _%prototype203705%_ '#t '#f))
                          (let ((_%$e203708%_
                                 (try-create-prototype
                                  _%descriptor203595%_
                                  _%klass203600%_
                                  _%obj-klass203613%_)))
                            (if _%$e203708%_
                                (let ((_%prototype203711%_ _%$e203708%_))
                                  (if _%prototype203711%_ '#t '#f))
                                '#f)))))))))))
  (define __with-prototype
    (lambda (_%descriptor203430%_
             _%obj203431%_
             _%with-prototype+receiver203432%_
             _%with-receiver203433%_)
      (let* ((_%descriptor203442%_ _%descriptor203430%_)
             (_%with-prototype+receiver203447%_
              _%with-prototype+receiver203432%_)
             (_%with-receiver203450%_ _%with-receiver203433%_)
             (_%klass203460%_
              (##unchecked-structure-ref _%descriptor203442%_ '1 '#f '#f))
             (_%klass-id203463%_ (##type-id _%klass203460%_)))
        (let _%loop203467%_ ((_%obj203470%_ _%obj203431%_))
          (declare (not interrupts-enabled))
          (let ((_%obj-klass203473%_
                 (let () (##fast-call class-of _%obj203470%_))))
            (if (##eq? _%klass-id203463%_ (##type-id _%obj-klass203473%_))
                (let ()
                  (declare (not safe))
                  (_%with-receiver203450%_ _%obj203470%_))
                (if (##structure-instance-of?
                     _%obj203470%_
                     'interface-instance::t)
                    (let _%loop-interface203485%_ ((_%iface-klass203488%_
                                                    _%obj-klass203473%_))
                      (if _%iface-klass203488%_
                          (let* ((_%tab203491%_
                                  (class-type-interface-table
                                   _%iface-klass203488%_))
                                 (_%$e203515%_
                                  (let* ((_%prototable203494%_ _%tab203491%_)
                                         (_%descriptor203497%_
                                          _%descriptor203442%_)
                                         (_%prototable203501%_
                                          _%prototable203494%_)
                                         (_%descriptor203511%_
                                          _%descriptor203497%_))
                                    (____prototype-table-get
                                     _%prototable203501%_
                                     _%descriptor203511%_))))
                            (if _%$e203515%_
                                (let ((_%prototype203518%_ _%$e203515%_))
                                  (if (eq? _%prototype203518%_ '#!void)
                                      (let ((__tmp205459
                                             (##type-super
                                              _%iface-klass203488%_)))
                                        (declare (not safe))
                                        (_%loop-interface203485%_ __tmp205459))
                                      (let ((__tmp205460
                                             (let ((_%$e203525%_
                                                    _%prototype203518%_))
                                               (if _%$e203525%_
                                                   _%$e203525%_
                                                   (create-prototype
                                                    _%descriptor203442%_
                                                    (##unchecked-structure-ref
                                                     _%descriptor203442%_
                                                     '1
                                                     '#f
                                                     '#f)
                                                    (let ()
                                                      (##fast-call
                                                       class-of
                                                       _%obj203470%_)))))))
                                        (declare (not safe))
                                        (_%with-prototype+receiver203447%_
                                         _%descriptor203442%_
                                         __tmp205460
                                         _%obj203470%_))))
                                (let ((_%$e203528%_
                                       (try-create-prototype
                                        _%descriptor203442%_
                                        _%klass203460%_
                                        _%iface-klass203488%_)))
                                  (if _%$e203528%_
                                      (let* ((_%prototype203531%_ _%$e203528%_)
                                             (__tmp205461
                                              (let ((_%$e203537%_
                                                     _%prototype203531%_))
                                                (if _%$e203537%_
                                                    _%$e203537%_
                                                    (create-prototype
                                                     _%descriptor203442%_
                                                     (##unchecked-structure-ref
                                                      _%descriptor203442%_
                                                      '1
                                                      '#f
                                                      '#f)
                                                     (let ()
                                                       (##fast-call
                                                        class-of
                                                        _%obj203470%_)))))))
                                        (declare (not safe))
                                        (_%with-prototype+receiver203447%_
                                         _%descriptor203442%_
                                         __tmp205461
                                         _%obj203470%_))
                                      (let ((__tmp205462
                                             (##type-super
                                              _%iface-klass203488%_)))
                                        (declare (not safe))
                                        (_%loop-interface203485%_
                                         __tmp205462))))))
                          (let ((__tmp205463
                                 (##unchecked-structure-ref
                                  _%obj203470%_
                                  '1
                                  '#f
                                  '#f)))
                            (declare (not safe))
                            (_%loop203467%_ __tmp205463))))
                    (let* ((_%tab203542%_
                            (class-type-interface-table _%obj-klass203473%_))
                           (_%$e203563%_
                            (let* ((_%prototable203544%_ _%tab203542%_)
                                   (_%descriptor203547%_ _%descriptor203442%_)
                                   (_%prototable203551%_ _%prototable203544%_)
                                   (_%descriptor203559%_ _%descriptor203547%_))
                              (____prototype-table-get
                               _%prototable203551%_
                               _%descriptor203559%_))))
                      (if _%$e203563%_
                          (let* ((_%prototype203566%_ _%$e203563%_)
                                 (_%prototype203569%_
                                  (if (eq? _%prototype203566%_ '#!void)
                                      '#f
                                      _%prototype203566%_))
                                 (__tmp205464
                                  (let ((_%$e203572%_ _%prototype203569%_))
                                    (if _%$e203572%_
                                        _%$e203572%_
                                        (create-prototype
                                         _%descriptor203442%_
                                         (##unchecked-structure-ref
                                          _%descriptor203442%_
                                          '1
                                          '#f
                                          '#f)
                                         (let ()
                                           (##fast-call
                                            class-of
                                            _%obj203470%_)))))))
                            (declare (not safe))
                            (_%with-prototype+receiver203447%_
                             _%descriptor203442%_
                             __tmp205464
                             _%obj203470%_))
                          (let ((_%$e203575%_
                                 (create-prototype
                                  _%descriptor203442%_
                                  _%klass203460%_
                                  _%obj-klass203473%_)))
                            (if _%$e203575%_
                                (let* ((_%prototype203578%_ _%$e203575%_)
                                       (__tmp205465
                                        (let ((_%$e203584%_
                                               _%prototype203578%_))
                                          (if _%$e203584%_
                                              _%$e203584%_
                                              (create-prototype
                                               _%descriptor203442%_
                                               (##unchecked-structure-ref
                                                _%descriptor203442%_
                                                '1
                                                '#f
                                                '#f)
                                               (let ()
                                                 (##fast-call
                                                  class-of
                                                  _%obj203470%_)))))))
                                  (declare (not safe))
                                  (_%with-prototype+receiver203447%_
                                   _%descriptor203442%_
                                   __tmp205465
                                   _%obj203470%_))
                                (let ((__tmp205466
                                       (let ((_%$e203592%_ '#f))
                                         (if _%$e203592%_
                                             _%$e203592%_
                                             (create-prototype
                                              _%descriptor203442%_
                                              (##unchecked-structure-ref
                                               _%descriptor203442%_
                                               '1
                                               '#f
                                               '#f)
                                              (let ()
                                                (##fast-call
                                                 class-of
                                                 _%obj203470%_)))))))
                                  (declare (not safe))
                                  (_%with-prototype+receiver203447%_
                                   _%descriptor203442%_
                                   __tmp205466
                                   _%obj203470%_)))))))))))))
  (define with-prototype
    (lambda (_%descriptor203391%_
             _%obj203392%_
             _%with-prototype+receiver203393%_
             _%with-receiver203394%_)
      (let* ((_%descriptor203406%_
              (let ((_%val203403%_ _%descriptor203391%_))
                (if (##structure-direct-instance-of?
                     _%val203403%_
                     'interface-descriptor::t)
                    _%val203403%_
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
                         _%val203403%_))
                      '#!void))))
             (_%with-prototype+receiver203414%_
              (let ((_%val203411%_ _%with-prototype+receiver203393%_))
                (if (procedure? _%val203411%_)
                    _%val203411%_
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
                         _%val203411%_))
                      '#!void))))
             (_%with-receiver203420%_
              (let ((_%val203417%_ _%with-receiver203394%_))
                (if (procedure? _%val203417%_)
                    _%val203417%_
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
                         _%val203417%_))
                      '#!void)))))
        (__with-prototype
         _%descriptor203406%_
         _%obj203392%_
         _%with-prototype+receiver203414%_
         _%with-receiver203420%_))))
  (define resolve-interface-prototype
    (lambda (_%descriptor203249%_ _%obj203251%_)
      (let* ((_%klass203254%_
              (##unchecked-structure-ref _%descriptor203249%_ '1 '#f '#f))
             (_%klass-id203257%_ (##type-id _%klass203254%_)))
        (let _%loop203261%_ ((_%obj203264%_ _%obj203251%_))
          (declare (not interrupts-enabled))
          (let ((_%obj-klass203267%_
                 (let () (##fast-call class-of _%obj203264%_))))
            (if (##eq? _%klass-id203257%_ (##type-id _%obj-klass203267%_))
                (values _%obj203264%_
                        (##unchecked-structure-ref _%obj203264%_ '1 '#f '#f))
                (if (##structure-instance-of?
                     _%obj203264%_
                     'interface-instance::t)
                    (let _%loop-interface203281%_ ((_%iface-klass203284%_
                                                    _%obj-klass203267%_))
                      (if _%iface-klass203284%_
                          (let* ((_%tab203287%_
                                  (class-type-interface-table
                                   _%iface-klass203284%_))
                                 (_%$e203311%_
                                  (let* ((_%prototable203290%_ _%tab203287%_)
                                         (_%descriptor203293%_
                                          _%descriptor203249%_)
                                         (_%prototable203297%_
                                          _%prototable203290%_)
                                         (_%descriptor203307%_
                                          _%descriptor203293%_))
                                    (____prototype-table-get
                                     _%prototable203297%_
                                     _%descriptor203307%_))))
                            (if _%$e203311%_
                                (let ((_%prototype203314%_ _%$e203311%_))
                                  (if (eq? _%prototype203314%_ '#!void)
                                      (let ((__tmp205467
                                             (##type-super
                                              _%iface-klass203284%_)))
                                        (declare (not safe))
                                        (_%loop-interface203281%_ __tmp205467))
                                      (values (let ((_%$e203321%_
                                                     _%prototype203314%_))
                                                (if _%$e203321%_
                                                    _%$e203321%_
                                                    (create-prototype
                                                     _%descriptor203249%_
                                                     (##unchecked-structure-ref
                                                      _%descriptor203249%_
                                                      '1
                                                      '#f
                                                      '#f)
                                                     (let ()
                                                       (##fast-call
                                                        class-of
                                                        _%obj203264%_)))))
                                              _%obj203264%_)))
                                (let ((_%$e203324%_
                                       (try-create-prototype
                                        _%descriptor203249%_
                                        _%klass203254%_
                                        _%iface-klass203284%_)))
                                  (if _%$e203324%_
                                      (let ((_%prototype203327%_ _%$e203324%_))
                                        (values (let ((_%$e203333%_
                                                       _%prototype203327%_))
                                                  (if _%$e203333%_
                                                      _%$e203333%_
                                                      (create-prototype
                                                       _%descriptor203249%_
                                                       (##unchecked-structure-ref
                                                        _%descriptor203249%_
                                                        '1
                                                        '#f
                                                        '#f)
                                                       (let ()
                                                         (##fast-call
                                                          class-of
                                                          _%obj203264%_)))))
                                                _%obj203264%_))
                                      (let ((__tmp205468
                                             (##type-super
                                              _%iface-klass203284%_)))
                                        (declare (not safe))
                                        (_%loop-interface203281%_
                                         __tmp205468))))))
                          (let ((__tmp205469
                                 (##unchecked-structure-ref
                                  _%obj203264%_
                                  '1
                                  '#f
                                  '#f)))
                            (declare (not safe))
                            (_%loop203261%_ __tmp205469))))
                    (let* ((_%tab203338%_
                            (class-type-interface-table _%obj-klass203267%_))
                           (_%$e203359%_
                            (let* ((_%prototable203340%_ _%tab203338%_)
                                   (_%descriptor203343%_ _%descriptor203249%_)
                                   (_%prototable203347%_ _%prototable203340%_)
                                   (_%descriptor203355%_ _%descriptor203343%_))
                              (____prototype-table-get
                               _%prototable203347%_
                               _%descriptor203355%_))))
                      (if _%$e203359%_
                          (let* ((_%prototype203362%_ _%$e203359%_)
                                 (_%prototype203365%_
                                  (if (eq? _%prototype203362%_ '#!void)
                                      '#f
                                      _%prototype203362%_)))
                            (values (let ((_%$e203368%_ _%prototype203365%_))
                                      (if _%$e203368%_
                                          _%$e203368%_
                                          (create-prototype
                                           _%descriptor203249%_
                                           (##unchecked-structure-ref
                                            _%descriptor203249%_
                                            '1
                                            '#f
                                            '#f)
                                           (let ()
                                             (##fast-call
                                              class-of
                                              _%obj203264%_)))))
                                    _%obj203264%_))
                          (let ((_%$e203371%_
                                 (create-prototype
                                  _%descriptor203249%_
                                  _%klass203254%_
                                  _%obj-klass203267%_)))
                            (if _%$e203371%_
                                (let ((_%prototype203374%_ _%$e203371%_))
                                  (values (let ((_%$e203380%_
                                                 _%prototype203374%_))
                                            (if _%$e203380%_
                                                _%$e203380%_
                                                (create-prototype
                                                 _%descriptor203249%_
                                                 (##unchecked-structure-ref
                                                  _%descriptor203249%_
                                                  '1
                                                  '#f
                                                  '#f)
                                                 (let ()
                                                   (##fast-call
                                                    class-of
                                                    _%obj203264%_)))))
                                          _%obj203264%_))
                                (values (let ((_%$e203388%_ '#f))
                                          (if _%$e203388%_
                                              _%$e203388%_
                                              (create-prototype
                                               _%descriptor203249%_
                                               (##unchecked-structure-ref
                                                _%descriptor203249%_
                                                '1
                                                '#f
                                                '#f)
                                               (let ()
                                                 (##fast-call
                                                  class-of
                                                  _%obj203264%_)))))
                                        _%obj203264%_)))))))))))))
