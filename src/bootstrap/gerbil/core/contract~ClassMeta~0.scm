(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gerbil/core/contract~ClassMeta#!class-precedence-list
    (lambda (_%klass84553%_)
      (let ((_%$e84555%_
             (let ((__obj157568 _%klass84553%_))
               (if (##structure-direct-instance-of?
                    __obj157568
                    'gerbil/core#class-type-info::t)
                   (##unchecked-structure-ref __obj157568 '8 '#f '#f)
                   (class-slot-ref
                    gerbil/core/mop~MOP-2#class-type-info::t
                    __obj157568
                    'precedence-list)))))
        (if _%$e84555%_
            _%$e84555%_
            (let ((_g157702_
                   (c4-linearize
                    '()
                    (let ((__obj157569 _%klass84553%_))
                      (if (##structure-direct-instance-of?
                           __obj157569
                           'gerbil/core#class-type-info::t)
                          (##unchecked-structure-ref __obj157569 '6 '#f '#f)
                          (class-slot-ref
                           gerbil/core/mop~MOP-2#class-type-info::t
                           __obj157569
                           'super)))
                    'get-precedence-list:
                    (lambda (_%klass-id84559%_)
                      (cons _%klass-id84559%_
                            (gerbil/core/contract~ClassMeta#!class-precedence-list
                             (gx#syntax-local-value _%klass-id84559%_))))
                    'struct:
                    (lambda (_%klass-id84561%_)
                      (let ((__obj157570
                             (gx#syntax-local-value _%klass-id84561%_)))
                        (if (##structure-direct-instance-of?
                             __obj157570
                             'gerbil/core#class-type-info::t)
                            (##unchecked-structure-ref __obj157570 '10 '#f '#f)
                            (class-slot-ref
                             gerbil/core/mop~MOP-2#class-type-info::t
                             __obj157570
                             'struct?))))
                    'eq:
                    gx#free-identifier=?
                    'get-name:
                    gx#stx-e)))
              (begin
                (let ((_g157703_
                       (if (##values? _g157702_)
                           (##values-length _g157702_)
                           1)))
                  (if (not (##fx= _g157703_ 2))
                      (error "Context expects 2 values" _g157703_)))
                (let ((_%precedence-list84563%_ (##values-ref _g157702_ 0))
                      (_%base-struct84564%_ (##values-ref _g157702_ 1)))
                  (let ((_%precedence-list84608%_
                         (if (memq (let ((__obj157571 _%klass84553%_))
                                     (if (##structure-direct-instance-of?
                                          __obj157571
                                          'gerbil/core#class-type-info::t)
                                         (##unchecked-structure-ref
                                          __obj157571
                                          '2
                                          '#f
                                          '#f)
                                         (class-slot-ref
                                          gerbil/core/mop~MOP-2#class-type-info::t
                                          __obj157571
                                          'id)))
                                   '(t object class))
                             _%precedence-list84563%_
                             (if (member ':object
                                         _%precedence-list84563%_
                                         gx#free-identifier=?)
                                 _%precedence-list84563%_
                                 (if (let ((__obj157572 _%klass84553%_))
                                       (if (##structure-direct-instance-of?
                                            __obj157572
                                            'gerbil/core#class-type-info::t)
                                           (##unchecked-structure-ref
                                            __obj157572
                                            '12
                                            '#f
                                            '#f)
                                           (class-slot-ref
                                            gerbil/core/mop~MOP-2#class-type-info::t
                                            __obj157572
                                            'system?)))
                                     (if (member ':t
                                                 _%precedence-list84563%_
                                                 gx#free-identifier=?)
                                         _%precedence-list84563%_
                                         (append _%precedence-list84563%_
                                                 (cons (gx#core-quote-syntax
                                                        ':t)
                                                       '())))
                                     (let _%loop84570%_ ((_%tail84572%_
                                                          _%precedence-list84563%_)
                                                         (_%head84573%_ '()))
                                       (let* ((_%$%tail8457484582%_
                                               _%tail84572%_)
                                              (_%$%else8457684590%_
                                               (lambda ()
                                                 (foldl cons
                                                        (cons (gx#core-quote-syntax
                                                               ':object)
                                                              (cons (gx#core-quote-syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             ':t)
                            '()))
                _%head84573%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%$%K8457884596%_
                                               (lambda (_%rest84593%_
                                                        _%hd84594%_)
                                                 (if (gx#free-identifier=?
                                                      _%hd84594%_
                                                      ':t)
                                                     (foldl cons
                                                            (cons (gx#core-quote-syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           ':object)
                          _%tail84572%_)
                    _%head84573%_)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ((__tmp157704
                                                            (cons _%hd84594%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%head84573%_)))
               (declare (not safe))
               (_%loop84570%_ _%rest84593%_ __tmp157704))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (if (pair? _%$%tail8457484582%_)
                                             (let ((_%$%hd8457984599%_
                                                    (##car _%$%tail8457484582%_))
                                                   (_%$%tl8458084601%_
                                                    (##cdr _%$%tail8457484582%_)))
                                               (let* ((_%hd84604%_
                                                       _%$%hd8457984599%_)
                                                      (_%rest84606%_
                                                       _%$%tl8458084601%_))
                                                 (declare (not safe))
                                                 (_%$%K8457884596%_
                                                  _%rest84606%_
                                                  _%hd84604%_)))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else8457684590%_))))))))))
                    (let ((__obj157573 _%klass84553%_))
                      (if (##structure-direct-instance-of?
                           __obj157573
                           'gerbil/core#class-type-info::t)
                          (##unchecked-structure-set!
                           __obj157573
                           _%precedence-list84608%_
                           '8
                           '#f
                           '#f)
                          (class-slot-set!
                           gerbil/core/mop~MOP-2#class-type-info::t
                           __obj157573
                           'precedence-list
                           _%precedence-list84608%_)))
                    _%precedence-list84608%_))))))))
  (define gerbil/core/contract~ClassMeta#class-type-info::precedence-list
    gerbil/core/contract~ClassMeta#!class-precedence-list)
  (bind-method!
   gerbil/core/mop~MOP-2#class-type-info::t
   'precedence-list
   gerbil/core/contract~ClassMeta#class-type-info::precedence-list
   '#f)
  (define gerbil/core/contract~ClassMeta#meta-object-method-ref
    (lambda (_%meta84423%_ _%method84424%_)
      (let ((_%$%tab8442584427%_
             (let ((__obj157576 _%meta84423%_))
               (if (##structure-direct-instance-of?
                    __obj157576
                    'gerbil/core#meta-object::t)
                   (##unchecked-structure-ref __obj157576 '1 '#f '#f)
                   (class-slot-ref
                    gerbil/core/mop~MOP-2#meta-object::t
                    __obj157576
                    'methods)))))
        (if _%$%tab8442584427%_
            (let ((_%tab84429%_ _%$%tab8442584427%_))
              (hash-get _%tab84429%_ _%method84424%_))
            '#f))))
  (define gerbil/core/contract~ClassMeta#get-meta-object-method
    (lambda (_%meta84417%_ _%method84418%_)
      (let ((_%$e84420%_
             (gerbil/core/contract~ClassMeta#meta-object-method-ref
              _%meta84417%_
              _%method84418%_)))
        (if _%$e84420%_
            _%$e84420%_
            (gerbil/core/contract~ClassMeta#get-meta-object-method-mixin
             _%meta84417%_
             _%method84418%_)))))
  (define gerbil/core/contract~ClassMeta#get-meta-object-method-mixin
    (lambda (_%meta84366%_ _%method84367%_)
      (let ((_%$e84369%_ (method-ref _%meta84366%_ 'precedence-list)))
        (if _%$e84369%_
            (let _%loop84374%_ ((_%rest84376%_ (_%$e84369%_ _%meta84366%_)))
              (let* ((_%$%rest8437784385%_ _%rest84376%_)
                     (_%$%else8437984393%_ (lambda () '#f))
                     (_%$%K8438184404%_
                      (lambda (_%rest84396%_ _%klass84397%_)
                        (let* ((_%meta84399%_
                                (gx#syntax-local-value _%klass84397%_))
                               (_%$e84401%_
                                (if (let ()
                                      (declare (not safe))
                                      (class-instance?
                                       gerbil/core/mop~MOP-2#meta-object::t
                                       _%meta84399%_))
                                    (gerbil/core/contract~ClassMeta#meta-object-method-ref
                                     _%meta84399%_
                                     _%method84367%_)
                                    '#f)))
                          (if _%$e84401%_
                              _%$e84401%_
                              (let ()
                                (declare (not safe))
                                (_%loop84374%_ _%rest84396%_)))))))
                (if (pair? _%$%rest8437784385%_)
                    (let ((_%$%hd8438284407%_ (##car _%$%rest8437784385%_))
                          (_%$%tl8438384409%_ (##cdr _%$%rest8437784385%_)))
                      (let* ((_%klass84412%_ _%$%hd8438284407%_)
                             (_%rest84414%_ _%$%tl8438384409%_))
                        (declare (not safe))
                        (_%$%K8438184404%_ _%rest84414%_ _%klass84412%_)))
                    (let () (declare (not safe)) (_%$%else8437984393%_)))))
            '#f))))
  (define gerbil/core/contract~ClassMeta#call-meta-object
    (lambda (_%meta84356%_ _%method84357%_ . _%args84358%_)
      (let ((_%$e84360%_
             (gerbil/core/contract~ClassMeta#get-meta-object-method
              _%meta84356%_
              _%method84357%_)))
        (if _%$e84360%_
            (apply _%$e84360%_ _%meta84356%_ _%args84358%_)
            (error '"missing meta object method"
                   'meta-object:
                   _%meta84356%_
                   'method:
                   'method))))))
