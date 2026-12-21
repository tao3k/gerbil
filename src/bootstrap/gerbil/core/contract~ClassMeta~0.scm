(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gerbil/core/contract~ClassMeta#!class-precedence-list
    (lambda (_%klass84782%_)
      (let ((_%$e84784%_
             (let ((__obj157797 _%klass84782%_))
               (if (##structure-direct-instance-of?
                    __obj157797
                    'gerbil/core#class-type-info::t)
                   (##unchecked-structure-ref __obj157797 '8 '#f '#f)
                   (class-slot-ref
                    gerbil/core/mop~MOP-2#class-type-info::t
                    __obj157797
                    'precedence-list)))))
        (if _%$e84784%_
            _%$e84784%_
            (let ((_g157931_
                   (c4-linearize
                    '()
                    (let ((__obj157798 _%klass84782%_))
                      (if (##structure-direct-instance-of?
                           __obj157798
                           'gerbil/core#class-type-info::t)
                          (##unchecked-structure-ref __obj157798 '6 '#f '#f)
                          (class-slot-ref
                           gerbil/core/mop~MOP-2#class-type-info::t
                           __obj157798
                           'super)))
                    'get-precedence-list:
                    (lambda (_%klass-id84788%_)
                      (cons _%klass-id84788%_
                            (gerbil/core/contract~ClassMeta#!class-precedence-list
                             (gx#syntax-local-value _%klass-id84788%_))))
                    'struct:
                    (lambda (_%klass-id84790%_)
                      (let ((__obj157799
                             (gx#syntax-local-value _%klass-id84790%_)))
                        (if (##structure-direct-instance-of?
                             __obj157799
                             'gerbil/core#class-type-info::t)
                            (##unchecked-structure-ref __obj157799 '10 '#f '#f)
                            (class-slot-ref
                             gerbil/core/mop~MOP-2#class-type-info::t
                             __obj157799
                             'struct?))))
                    'eq:
                    gx#free-identifier=?
                    'get-name:
                    gx#stx-e)))
              (begin
                (let ((_g157932_
                       (if (##values? _g157931_)
                           (##values-length _g157931_)
                           1)))
                  (if (not (##fx= _g157932_ 2))
                      (error "Context expects 2 values" _g157932_)))
                (let ((_%precedence-list84792%_ (##values-ref _g157931_ 0))
                      (_%base-struct84793%_ (##values-ref _g157931_ 1)))
                  (let ((_%precedence-list84837%_
                         (if (memq (let ((__obj157800 _%klass84782%_))
                                     (if (##structure-direct-instance-of?
                                          __obj157800
                                          'gerbil/core#class-type-info::t)
                                         (##unchecked-structure-ref
                                          __obj157800
                                          '2
                                          '#f
                                          '#f)
                                         (class-slot-ref
                                          gerbil/core/mop~MOP-2#class-type-info::t
                                          __obj157800
                                          'id)))
                                   '(t object class))
                             _%precedence-list84792%_
                             (if (member ':object
                                         _%precedence-list84792%_
                                         gx#free-identifier=?)
                                 _%precedence-list84792%_
                                 (if (let ((__obj157801 _%klass84782%_))
                                       (if (##structure-direct-instance-of?
                                            __obj157801
                                            'gerbil/core#class-type-info::t)
                                           (##unchecked-structure-ref
                                            __obj157801
                                            '12
                                            '#f
                                            '#f)
                                           (class-slot-ref
                                            gerbil/core/mop~MOP-2#class-type-info::t
                                            __obj157801
                                            'system?)))
                                     (if (member ':t
                                                 _%precedence-list84792%_
                                                 gx#free-identifier=?)
                                         _%precedence-list84792%_
                                         (append _%precedence-list84792%_
                                                 (cons (gx#core-quote-syntax
                                                        ':t)
                                                       '())))
                                     (let _%loop84799%_ ((_%tail84801%_
                                                          _%precedence-list84792%_)
                                                         (_%head84802%_ '()))
                                       (let* ((_%$%tail8480384811%_
                                               _%tail84801%_)
                                              (_%$%else8480584819%_
                                               (lambda ()
                                                 (foldl cons
                                                        (cons (gx#core-quote-syntax
                                                               ':object)
                                                              (cons (gx#core-quote-syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             ':t)
                            '()))
                _%head84802%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%$%K8480784825%_
                                               (lambda (_%rest84822%_
                                                        _%hd84823%_)
                                                 (if (gx#free-identifier=?
                                                      _%hd84823%_
                                                      ':t)
                                                     (foldl cons
                                                            (cons (gx#core-quote-syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           ':object)
                          _%tail84801%_)
                    _%head84802%_)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ((__tmp157933
                                                            (cons _%hd84823%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%head84802%_)))
               (declare (not safe))
               (_%loop84799%_ _%rest84822%_ __tmp157933))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (if (pair? _%$%tail8480384811%_)
                                             (let ((_%$%hd8480884828%_
                                                    (##car _%$%tail8480384811%_))
                                                   (_%$%tl8480984830%_
                                                    (##cdr _%$%tail8480384811%_)))
                                               (let* ((_%hd84833%_
                                                       _%$%hd8480884828%_)
                                                      (_%rest84835%_
                                                       _%$%tl8480984830%_))
                                                 (declare (not safe))
                                                 (_%$%K8480784825%_
                                                  _%rest84835%_
                                                  _%hd84833%_)))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else8480584819%_))))))))))
                    (let ((__obj157802 _%klass84782%_))
                      (if (##structure-direct-instance-of?
                           __obj157802
                           'gerbil/core#class-type-info::t)
                          (##unchecked-structure-set!
                           __obj157802
                           _%precedence-list84837%_
                           '8
                           '#f
                           '#f)
                          (class-slot-set!
                           gerbil/core/mop~MOP-2#class-type-info::t
                           __obj157802
                           'precedence-list
                           _%precedence-list84837%_)))
                    _%precedence-list84837%_))))))))
  (define gerbil/core/contract~ClassMeta#class-type-info::precedence-list
    gerbil/core/contract~ClassMeta#!class-precedence-list)
  (bind-method!
   gerbil/core/mop~MOP-2#class-type-info::t
   'precedence-list
   gerbil/core/contract~ClassMeta#class-type-info::precedence-list
   '#f)
  (define gerbil/core/contract~ClassMeta#meta-object-method-ref
    (lambda (_%meta84652%_ _%method84653%_)
      (let ((_%$%tab8465484656%_
             (let ((__obj157805 _%meta84652%_))
               (if (##structure-direct-instance-of?
                    __obj157805
                    'gerbil/core#meta-object::t)
                   (##unchecked-structure-ref __obj157805 '1 '#f '#f)
                   (class-slot-ref
                    gerbil/core/mop~MOP-2#meta-object::t
                    __obj157805
                    'methods)))))
        (if _%$%tab8465484656%_
            (let ((_%tab84658%_ _%$%tab8465484656%_))
              (hash-get _%tab84658%_ _%method84653%_))
            '#f))))
  (define gerbil/core/contract~ClassMeta#get-meta-object-method
    (lambda (_%meta84646%_ _%method84647%_)
      (let ((_%$e84649%_
             (gerbil/core/contract~ClassMeta#meta-object-method-ref
              _%meta84646%_
              _%method84647%_)))
        (if _%$e84649%_
            _%$e84649%_
            (gerbil/core/contract~ClassMeta#get-meta-object-method-mixin
             _%meta84646%_
             _%method84647%_)))))
  (define gerbil/core/contract~ClassMeta#get-meta-object-method-mixin
    (lambda (_%meta84595%_ _%method84596%_)
      (let ((_%$e84598%_ (method-ref _%meta84595%_ 'precedence-list)))
        (if _%$e84598%_
            (let _%loop84603%_ ((_%rest84605%_ (_%$e84598%_ _%meta84595%_)))
              (let* ((_%$%rest8460684614%_ _%rest84605%_)
                     (_%$%else8460884622%_ (lambda () '#f))
                     (_%$%K8461084633%_
                      (lambda (_%rest84625%_ _%klass84626%_)
                        (let* ((_%meta84628%_
                                (gx#syntax-local-value _%klass84626%_))
                               (_%$e84630%_
                                (if (let ()
                                      (declare (not safe))
                                      (class-instance?
                                       gerbil/core/mop~MOP-2#meta-object::t
                                       _%meta84628%_))
                                    (gerbil/core/contract~ClassMeta#meta-object-method-ref
                                     _%meta84628%_
                                     _%method84596%_)
                                    '#f)))
                          (if _%$e84630%_
                              _%$e84630%_
                              (let ()
                                (declare (not safe))
                                (_%loop84603%_ _%rest84625%_)))))))
                (if (pair? _%$%rest8460684614%_)
                    (let ((_%$%hd8461184636%_ (##car _%$%rest8460684614%_))
                          (_%$%tl8461284638%_ (##cdr _%$%rest8460684614%_)))
                      (let* ((_%klass84641%_ _%$%hd8461184636%_)
                             (_%rest84643%_ _%$%tl8461284638%_))
                        (declare (not safe))
                        (_%$%K8461084633%_ _%rest84643%_ _%klass84641%_)))
                    (let () (declare (not safe)) (_%$%else8460884622%_)))))
            '#f))))
  (define gerbil/core/contract~ClassMeta#call-meta-object
    (lambda (_%meta84585%_ _%method84586%_ . _%args84587%_)
      (let ((_%$e84589%_
             (gerbil/core/contract~ClassMeta#get-meta-object-method
              _%meta84585%_
              _%method84586%_)))
        (if _%$e84589%_
            (apply _%$e84589%_ _%meta84585%_ _%args84587%_)
            (error '"missing meta object method"
                   'meta-object:
                   _%meta84585%_
                   'method:
                   'method))))))
