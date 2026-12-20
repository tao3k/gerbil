(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/mop~MOP-4[1]#_g31022_|
    (##structure
     gx#syntax-quote::t
     '@method
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gerbil/core/mop~MOP-4[1]#typedef-body?|
      (lambda (_%stx28060%_)
        (letrec ((_%body-opt?28063%_
                  (lambda (_%key28066%_)
                    (memq (gx#stx-e _%key28066%_)
                          '(id:
                            struct:
                            name:
                            constructor:
                            transparent:
                            final:
                            print:
                            equal:
                            metaclass:
                            acyclic:)))))
          (gx#stx-plist? _%stx28060%_ _%body-opt?28063%_))))
    (define |gerbil/core/mop~MOP-4[1]#generate-defclass|
      (lambda (_%stx25836%_
               _%id25838%_
               _%super-ref25839%_
               _%slots25840%_
               _%body25841%_)
        (letrec ((_%wrap25843%_
                  (lambda (_%e-stx28057%_)
                    (gx#stx-wrap-source
                     _%e-stx28057%_
                     (gx#stx-source _%stx25836%_))))
                 (_%make-id25845%_
                  (lambda _%args28054%_
                    (apply gx#stx-identifier _%id25838%_ _%args28054%_)))
                 (_%get-mixin-slots25846%_
                  (lambda (_%super28024%_ _%slots28026%_)
                    (letrec* ((_%tab28028%_ (make-hash-table-eq))
                              (_%dedup28030%_
                               (lambda (_%mixins28041%_)
                                 (let _%lp28044%_ ((_%rest28047%_
                                                    _%mixins28041%_)
                                                   (_%r28049%_ '()))
                                   (if (pair? _%rest28047%_)
                                       (let ((_%slot28051%_
                                              (##car _%rest28047%_)))
                                         (if (hash-get
                                              _%tab28028%_
                                              _%slot28051%_)
                                             (let ((__tmp30949
                                                    (##cdr _%rest28047%_)))
                                               (declare (not safe))
                                               (_%lp28044%_
                                                __tmp30949
                                                _%r28049%_))
                                             (begin
                                               (hash-put!
                                                _%tab28028%_
                                                _%slot28051%_
                                                '#t)
                                               (let ((__tmp30951
                                                      (##cdr _%rest28047%_))
                                                     (__tmp30950
                                                      (cons _%slot28051%_
                                                            _%r28049%_)))
                                                 (declare (not safe))
                                                 (_%lp28044%_
                                                  __tmp30951
                                                  __tmp30950)))))
                                       (reverse _%r28049%_))))))
                      (gx#stx-for-each
                       (lambda (_%slot28032%_)
                         (hash-put! _%tab28028%_ (gx#stx-e _%slot28032%_) '#t))
                       _%slots28026%_)
                      (if _%super28024%_
                          (if (gx#identifier? _%super28024%_)
                              (let ((__tmp30952
                                     (let ()
                                       (declare (not safe))
                                       (_%get-mixin-slots-r25847%_
                                        _%super28024%_))))
                                (declare (not safe))
                                (_%dedup28030%_ __tmp30952))
                              (let ((__tmp30953
                                     (concatenate
                                      (map _%get-mixin-slots-r25847%_
                                           _%super28024%_))))
                                (declare (not safe))
                                (_%dedup28030%_ __tmp30953)))
                          '()))))
                 (_%get-mixin-slots-r25847%_
                  (lambda (_%type-id28018%_)
                    (let ((_%info28021%_
                           (gx#syntax-local-value _%type-id28018%_)))
                      (append (let ((__obj30678 _%info28021%_))
                                (if (##structure-direct-instance-of?
                                     __obj30678
                                     'gerbil/core#class-type-info::t)
                                    (##unchecked-structure-ref
                                     __obj30678
                                     '7
                                     '#f
                                     '#f)
                                    (class-slot-ref
                                     gerbil/core/mop~MOP-2#class-type-info::t
                                     __obj30678
                                     'slots)))
                              (concatenate
                               (map _%get-mixin-slots-r25847%_
                                    (let ((__obj30679 _%info28021%_))
                                      (if (##structure-direct-instance-of?
                                           __obj30679
                                           'gerbil/core#class-type-info::t)
                                          (##unchecked-structure-ref
                                           __obj30679
                                           '6
                                           '#f
                                           '#f)
                                          (class-slot-ref
                                           gerbil/core/mop~MOP-2#class-type-info::t
                                           __obj30679
                                           'super))))))))))
          (gx#check-duplicate-identifiers _%slots25840%_ _%stx25836%_)
          (let* ((_%name25849%_ (symbol->string (gx#stx-e _%id25838%_)))
                 (_%super25852%_
                  (map gx#syntax-local-value _%super-ref25839%_))
                 (_%struct?25855%_ (gx#stx-getq 'struct: _%body25841%_))
                 (_%$%g2585825866%_
                  (lambda (_%$%g2585925862%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g2585925862%_)))
                 (_%$%g2585728014%_
                  (lambda (_%$%g2585925870%_)
                    (let* ((_%$%g2588925897%_
                            (lambda (_%$%g2589025893%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2589025893%_)))
                           (_%$%g2588828010%_
                            (lambda (_%$%g2589025901%_)
                              (let* ((_%$%g2591725925%_
                                      (lambda (_%$%g2591825921%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g2591825921%_)))
                                     (_%$%g2591628006%_
                                      (lambda (_%$%g2591825929%_)
                                        (let* ((_%$%g2594525953%_
                                                (lambda (_%$%g2594625949%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; invalid match target"
                                                   _%$%g2594625949%_)))
                                               (_%$%g2594428002%_
                                                (lambda (_%$%g2594625957%_)
                                                  (let* ((_%$%g2597325981%_
                                                          (lambda (_%$%g2597425977%_)
                                                            (gx#raise-syntax-error
                                                             '#f
                                                             '"Bad syntax; invalid match target"
                                                             _%$%g2597425977%_)))
                                                         (_%$%g2597227998%_
                                                          (lambda (_%$%g2597425985%_)
                                                            (let* ((_%$%g2600126018%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g2600226014%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2600226014%_)))
                           (_%$%g2600027994%_
                            (lambda (_%$%g2600226022%_)
                              (if (gx#stx-pair/null? _%$%g2600226022%_)
                                  (let ((_g30954_
                                         (gx#syntax-split-splice
                                          _%$%g2600226022%_
                                          '0)))
                                    (begin
                                      (let ((_g30955_
                                             (if (##values? _g30954_)
                                                 (##values-length _g30954_)
                                                 1)))
                                        (if (not (##fx= _g30955_ 2))
                                            (error "Context expects 2 values"
                                                   _g30955_)))
                                      (let ((_%$%target2600426025%_
                                             (##values-ref _g30954_ 0))
                                            (_%$%tl2600626028%_
                                             (##values-ref _g30954_ 1)))
                                        (if (gx#stx-null? _%$%tl2600626028%_)
                                            (letrec ((_%$%loop2600726031%_
                                                      (lambda (_%$%hd2600526035%_
                                                               _%$%slot2601126038%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2600526035%_)
                                                            (let ((_%$%e2600826040%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2600526035%_)))
                      (let ((_%$%lp-hd2600926044%_ (##car _%$%e2600826040%_))
                            (_%$%lp-tl2601026047%_ (##cdr _%$%e2600826040%_)))
                        (let ((__tmp30956
                               (cons _%$%lp-hd2600926044%_
                                     _%$%slot2601126038%_)))
                          (declare (not safe))
                          (_%$%loop2600726031%_
                           _%$%lp-tl2601026047%_
                           __tmp30956))))
                    (let* ((_%$%slot2601226050%_
                            (reverse _%$%slot2601126038%_))
                           (_%$%g2607026087%_
                            (lambda (_%$%g2607126083%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2607126083%_)))
                           (_%$%g2606927985%_
                            (lambda (_%$%g2607126091%_)
                              (if (gx#stx-pair/null? _%$%g2607126091%_)
                                  (let ((_g30957_
                                         (gx#syntax-split-splice
                                          _%$%g2607126091%_
                                          '0)))
                                    (begin
                                      (let ((_g30958_
                                             (if (##values? _g30957_)
                                                 (##values-length _g30957_)
                                                 1)))
                                        (if (not (##fx= _g30958_ 2))
                                            (error "Context expects 2 values"
                                                   _g30958_)))
                                      (let ((_%$%target2607326094%_
                                             (##values-ref _g30957_ 0))
                                            (_%$%tl2607526097%_
                                             (##values-ref _g30957_ 1)))
                                        (if (gx#stx-null? _%$%tl2607526097%_)
                                            (letrec ((_%$%loop2607626100%_
                                                      (lambda (_%$%hd2607426104%_
                                                               _%$%getf2608026107%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2607426104%_)
                                                            (let ((_%$%e2607726109%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2607426104%_)))
                      (let ((_%$%lp-hd2607826113%_ (##car _%$%e2607726109%_))
                            (_%$%lp-tl2607926116%_ (##cdr _%$%e2607726109%_)))
                        (let ((__tmp30959
                               (cons _%$%lp-hd2607826113%_
                                     _%$%getf2608026107%_)))
                          (declare (not safe))
                          (_%$%loop2607626100%_
                           _%$%lp-tl2607926116%_
                           __tmp30959))))
                    (let* ((_%$%getf2608126119%_
                            (reverse _%$%getf2608026107%_))
                           (_%$%g2613926156%_
                            (lambda (_%$%g2614026152%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2614026152%_)))
                           (_%$%g2613827976%_
                            (lambda (_%$%g2614026160%_)
                              (if (gx#stx-pair/null? _%$%g2614026160%_)
                                  (let ((_g30960_
                                         (gx#syntax-split-splice
                                          _%$%g2614026160%_
                                          '0)))
                                    (begin
                                      (let ((_g30961_
                                             (if (##values? _g30960_)
                                                 (##values-length _g30960_)
                                                 1)))
                                        (if (not (##fx= _g30961_ 2))
                                            (error "Context expects 2 values"
                                                   _g30961_)))
                                      (let ((_%$%target2614226163%_
                                             (##values-ref _g30960_ 0))
                                            (_%$%tl2614426166%_
                                             (##values-ref _g30960_ 1)))
                                        (if (gx#stx-null? _%$%tl2614426166%_)
                                            (letrec ((_%$%loop2614526169%_
                                                      (lambda (_%$%hd2614326173%_
                                                               _%$%setf2614926176%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2614326173%_)
                                                            (let ((_%$%e2614626178%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2614326173%_)))
                      (let ((_%$%lp-hd2614726182%_ (##car _%$%e2614626178%_))
                            (_%$%lp-tl2614826185%_ (##cdr _%$%e2614626178%_)))
                        (let ((__tmp30962
                               (cons _%$%lp-hd2614726182%_
                                     _%$%setf2614926176%_)))
                          (declare (not safe))
                          (_%$%loop2614526169%_
                           _%$%lp-tl2614826185%_
                           __tmp30962))))
                    (let* ((_%$%setf2615026188%_
                            (reverse _%$%setf2614926176%_))
                           (_%mixin-slots26208%_
                            (let ()
                              (declare (not safe))
                              (_%get-mixin-slots25846%_
                               _%super-ref25839%_
                               _%slots25840%_)))
                           (_%$%g2621126228%_
                            (lambda (_%$%g2621226224%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2621226224%_)))
                           (_%$%g2621027972%_
                            (lambda (_%$%g2621226232%_)
                              (if (gx#stx-pair/null? _%$%g2621226232%_)
                                  (let ((_g30963_
                                         (gx#syntax-split-splice
                                          _%$%g2621226232%_
                                          '0)))
                                    (begin
                                      (let ((_g30964_
                                             (if (##values? _g30963_)
                                                 (##values-length _g30963_)
                                                 1)))
                                        (if (not (##fx= _g30964_ 2))
                                            (error "Context expects 2 values"
                                                   _g30964_)))
                                      (let ((_%$%target2621426235%_
                                             (##values-ref _g30963_ 0))
                                            (_%$%tl2621626238%_
                                             (##values-ref _g30963_ 1)))
                                        (if (gx#stx-null? _%$%tl2621626238%_)
                                            (letrec ((_%$%loop2621726241%_
                                                      (lambda (_%$%hd2621526245%_
                                                               _%$%mixin-slot2622126248%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2621526245%_)
                                                            (let ((_%$%e2621826250%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2621526245%_)))
                      (let ((_%$%lp-hd2621926254%_ (##car _%$%e2621826250%_))
                            (_%$%lp-tl2622026257%_ (##cdr _%$%e2621826250%_)))
                        (let ((__tmp30965
                               (cons _%$%lp-hd2621926254%_
                                     _%$%mixin-slot2622126248%_)))
                          (declare (not safe))
                          (_%$%loop2621726241%_
                           _%$%lp-tl2622026257%_
                           __tmp30965))))
                    (let* ((_%$%mixin-slot2622226260%_
                            (reverse _%$%mixin-slot2622126248%_))
                           (_%$%g2628126298%_
                            (lambda (_%$%g2628226294%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2628226294%_)))
                           (_%$%g2628027963%_
                            (lambda (_%$%g2628226302%_)
                              (if (gx#stx-pair/null? _%$%g2628226302%_)
                                  (let ((_g30966_
                                         (gx#syntax-split-splice
                                          _%$%g2628226302%_
                                          '0)))
                                    (begin
                                      (let ((_g30967_
                                             (if (##values? _g30966_)
                                                 (##values-length _g30966_)
                                                 1)))
                                        (if (not (##fx= _g30967_ 2))
                                            (error "Context expects 2 values"
                                                   _g30967_)))
                                      (let ((_%$%target2628426305%_
                                             (##values-ref _g30966_ 0))
                                            (_%$%tl2628626308%_
                                             (##values-ref _g30966_ 1)))
                                        (if (gx#stx-null? _%$%tl2628626308%_)
                                            (letrec ((_%$%loop2628726311%_
                                                      (lambda (_%$%hd2628526315%_
                                                               _%$%mixin-getf2629126318%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2628526315%_)
                                                            (let ((_%$%e2628826320%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2628526315%_)))
                      (let ((_%$%lp-hd2628926324%_ (##car _%$%e2628826320%_))
                            (_%$%lp-tl2629026327%_ (##cdr _%$%e2628826320%_)))
                        (let ((__tmp30968
                               (cons _%$%lp-hd2628926324%_
                                     _%$%mixin-getf2629126318%_)))
                          (declare (not safe))
                          (_%$%loop2628726311%_
                           _%$%lp-tl2629026327%_
                           __tmp30968))))
                    (let* ((_%$%mixin-getf2629226330%_
                            (reverse _%$%mixin-getf2629126318%_))
                           (_%$%g2635026367%_
                            (lambda (_%$%g2635126363%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2635126363%_)))
                           (_%$%g2634927954%_
                            (lambda (_%$%g2635126371%_)
                              (if (gx#stx-pair/null? _%$%g2635126371%_)
                                  (let ((_g30969_
                                         (gx#syntax-split-splice
                                          _%$%g2635126371%_
                                          '0)))
                                    (begin
                                      (let ((_g30970_
                                             (if (##values? _g30969_)
                                                 (##values-length _g30969_)
                                                 1)))
                                        (if (not (##fx= _g30970_ 2))
                                            (error "Context expects 2 values"
                                                   _g30970_)))
                                      (let ((_%$%target2635326374%_
                                             (##values-ref _g30969_ 0))
                                            (_%$%tl2635526377%_
                                             (##values-ref _g30969_ 1)))
                                        (if (gx#stx-null? _%$%tl2635526377%_)
                                            (letrec ((_%$%loop2635626380%_
                                                      (lambda (_%$%hd2635426384%_
                                                               _%$%mixin-setf2636026387%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2635426384%_)
                                                            (let ((_%$%e2635726389%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2635426384%_)))
                      (let ((_%$%lp-hd2635826393%_ (##car _%$%e2635726389%_))
                            (_%$%lp-tl2635926396%_ (##cdr _%$%e2635726389%_)))
                        (let ((__tmp30971
                               (cons _%$%lp-hd2635826393%_
                                     _%$%mixin-setf2636026387%_)))
                          (declare (not safe))
                          (_%$%loop2635626380%_
                           _%$%lp-tl2635926396%_
                           __tmp30971))))
                    (let* ((_%$%mixin-setf2636126399%_
                            (reverse _%$%mixin-setf2636026387%_))
                           (_%$%g2641926436%_
                            (lambda (_%$%g2642026432%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2642026432%_)))
                           (_%$%g2641827937%_
                            (lambda (_%$%g2642026440%_)
                              (if (gx#stx-pair/null? _%$%g2642026440%_)
                                  (let ((_g30972_
                                         (gx#syntax-split-splice
                                          _%$%g2642026440%_
                                          '0)))
                                    (begin
                                      (let ((_g30973_
                                             (if (##values? _g30972_)
                                                 (##values-length _g30972_)
                                                 1)))
                                        (if (not (##fx= _g30973_ 2))
                                            (error "Context expects 2 values"
                                                   _g30973_)))
                                      (let ((_%$%target2642226443%_
                                             (##values-ref _g30972_ 0))
                                            (_%$%tl2642426446%_
                                             (##values-ref _g30972_ 1)))
                                        (if (gx#stx-null? _%$%tl2642426446%_)
                                            (letrec ((_%$%loop2642526449%_
                                                      (lambda (_%$%hd2642326453%_
                                                               _%$%ugetf2642926456%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2642326453%_)
                                                            (let ((_%$%e2642626458%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2642326453%_)))
                      (let ((_%$%lp-hd2642726462%_ (##car _%$%e2642626458%_))
                            (_%$%lp-tl2642826465%_ (##cdr _%$%e2642626458%_)))
                        (let ((__tmp30974
                               (cons _%$%lp-hd2642726462%_
                                     _%$%ugetf2642926456%_)))
                          (declare (not safe))
                          (_%$%loop2642526449%_
                           _%$%lp-tl2642826465%_
                           __tmp30974))))
                    (let* ((_%$%ugetf2643026468%_
                            (reverse _%$%ugetf2642926456%_))
                           (_%$%g2648826505%_
                            (lambda (_%$%g2648926501%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2648926501%_)))
                           (_%$%g2648727920%_
                            (lambda (_%$%g2648926509%_)
                              (if (gx#stx-pair/null? _%$%g2648926509%_)
                                  (let ((_g30975_
                                         (gx#syntax-split-splice
                                          _%$%g2648926509%_
                                          '0)))
                                    (begin
                                      (let ((_g30976_
                                             (if (##values? _g30975_)
                                                 (##values-length _g30975_)
                                                 1)))
                                        (if (not (##fx= _g30976_ 2))
                                            (error "Context expects 2 values"
                                                   _g30976_)))
                                      (let ((_%$%target2649126512%_
                                             (##values-ref _g30975_ 0))
                                            (_%$%tl2649326515%_
                                             (##values-ref _g30975_ 1)))
                                        (if (gx#stx-null? _%$%tl2649326515%_)
                                            (letrec ((_%$%loop2649426518%_
                                                      (lambda (_%$%hd2649226522%_
                                                               _%$%usetf2649826525%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2649226522%_)
                                                            (let ((_%$%e2649526527%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2649226522%_)))
                      (let ((_%$%lp-hd2649626531%_ (##car _%$%e2649526527%_))
                            (_%$%lp-tl2649726534%_ (##cdr _%$%e2649526527%_)))
                        (let ((__tmp30977
                               (cons _%$%lp-hd2649626531%_
                                     _%$%usetf2649826525%_)))
                          (declare (not safe))
                          (_%$%loop2649426518%_
                           _%$%lp-tl2649726534%_
                           __tmp30977))))
                    (let* ((_%$%usetf2649926537%_
                            (reverse _%$%usetf2649826525%_))
                           (_%$%g2655726574%_
                            (lambda (_%$%g2655826570%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2655826570%_)))
                           (_%$%g2655627903%_
                            (lambda (_%$%g2655826578%_)
                              (if (gx#stx-pair/null? _%$%g2655826578%_)
                                  (let ((_g30978_
                                         (gx#syntax-split-splice
                                          _%$%g2655826578%_
                                          '0)))
                                    (begin
                                      (let ((_g30979_
                                             (if (##values? _g30978_)
                                                 (##values-length _g30978_)
                                                 1)))
                                        (if (not (##fx= _g30979_ 2))
                                            (error "Context expects 2 values"
                                                   _g30979_)))
                                      (let ((_%$%target2656026581%_
                                             (##values-ref _g30978_ 0))
                                            (_%$%tl2656226584%_
                                             (##values-ref _g30978_ 1)))
                                        (if (gx#stx-null? _%$%tl2656226584%_)
                                            (letrec ((_%$%loop2656326587%_
                                                      (lambda (_%$%hd2656126591%_
                                                               _%$%mixin-ugetf2656726594%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2656126591%_)
                                                            (let ((_%$%e2656426596%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2656126591%_)))
                      (let ((_%$%lp-hd2656526600%_ (##car _%$%e2656426596%_))
                            (_%$%lp-tl2656626603%_ (##cdr _%$%e2656426596%_)))
                        (let ((__tmp30980
                               (cons _%$%lp-hd2656526600%_
                                     _%$%mixin-ugetf2656726594%_)))
                          (declare (not safe))
                          (_%$%loop2656326587%_
                           _%$%lp-tl2656626603%_
                           __tmp30980))))
                    (let* ((_%$%mixin-ugetf2656826606%_
                            (reverse _%$%mixin-ugetf2656726594%_))
                           (_%$%g2662626643%_
                            (lambda (_%$%g2662726639%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2662726639%_)))
                           (_%$%g2662527886%_
                            (lambda (_%$%g2662726647%_)
                              (if (gx#stx-pair/null? _%$%g2662726647%_)
                                  (let ((_g30981_
                                         (gx#syntax-split-splice
                                          _%$%g2662726647%_
                                          '0)))
                                    (begin
                                      (let ((_g30982_
                                             (if (##values? _g30981_)
                                                 (##values-length _g30981_)
                                                 1)))
                                        (if (not (##fx= _g30982_ 2))
                                            (error "Context expects 2 values"
                                                   _g30982_)))
                                      (let ((_%$%target2662926650%_
                                             (##values-ref _g30981_ 0))
                                            (_%$%tl2663126653%_
                                             (##values-ref _g30981_ 1)))
                                        (if (gx#stx-null? _%$%tl2663126653%_)
                                            (letrec ((_%$%loop2663226656%_
                                                      (lambda (_%$%hd2663026660%_
                                                               _%$%mixin-usetf2663626663%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2663026660%_)
                                                            (let ((_%$%e2663326665%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2663026660%_)))
                      (let ((_%$%lp-hd2663426669%_ (##car _%$%e2663326665%_))
                            (_%$%lp-tl2663526672%_ (##cdr _%$%e2663326665%_)))
                        (let ((__tmp30983
                               (cons _%$%lp-hd2663426669%_
                                     _%$%mixin-usetf2663626663%_)))
                          (declare (not safe))
                          (_%$%loop2663226656%_
                           _%$%lp-tl2663526672%_
                           __tmp30983))))
                    (let* ((_%$%mixin-usetf2663726675%_
                            (reverse _%$%mixin-usetf2663626663%_))
                           (_%type-slots26713%_
                            (if (gx#stx-null? _%slots25840%_)
                                '()
                                (cons 'slots:
                                      (cons (begin
                                              (gx#syntax-check-splice-targets
                                               _%$%setf2615026188%_
                                               _%$%getf2608126119%_
                                               _%$%slot2601226050%_)
                                              (foldr (lambda (_%$%g2669826703%_
                                                              _%$%g2669926706%_
                                                              _%$%g2670026708%_
                                                              _%$%g2670126710%_)
                                                       (cons (cons _%$%g2670026708%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%$%g2669926706%_
                                 (cons _%$%g2669826703%_ '())))
                     _%$%g2670126710%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '()
                                                     _%$%setf2615026188%_
                                                     _%$%getf2608126119%_
                                                     _%$%slot2601226050%_))
                                            '()))))
                           (_%type-mixin-slots26734%_
                            (if (gx#stx-null? _%mixin-slots26208%_)
                                '()
                                (cons 'mixin:
                                      (cons (begin
                                              (gx#syntax-check-splice-targets
                                               _%$%mixin-setf2636126399%_
                                               _%$%mixin-getf2629226330%_
                                               _%$%mixin-slot2622226260%_)
                                              (foldr (lambda (_%$%g2671926724%_
                                                              _%$%g2672026727%_
                                                              _%$%g2672126729%_
                                                              _%$%g2672226731%_)
                                                       (cons (cons _%$%g2672126729%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%$%g2672026727%_
                                 (cons _%$%g2671926724%_ '())))
                     _%$%g2672226731%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '()
                                                     _%$%mixin-setf2636126399%_
                                                     _%$%mixin-getf2629226330%_
                                                     _%$%mixin-slot2622226260%_))
                                            '()))))
                           (_%type-name26741%_
                            (cons 'name:
                                  (cons (let ((_%$e26737%_
                                               (gx#stx-getq
                                                'name:
                                                _%body25841%_)))
                                          (if _%$e26737%_
                                              _%$e26737%_
                                              _%id25838%_))
                                        '())))
                           (_%type-id26748%_
                            (cons 'id:
                                  (cons (let ((_%$e26744%_
                                               (gx#stx-getq
                                                'id:
                                                _%body25841%_)))
                                          (if _%$e26744%_
                                              _%$e26744%_
                                              (let ()
                                                (declare (not safe))
                                                (|gerbil/core/mop~MOP-1[1]#make-class-type-id|
                                                 _%$%g2585925870%_))))
                                        '())))
                           (_%type-constructor26762%_
                            (let ((_%$e26758%_
                                   (let ((_%$%e2675026752%_
                                          (gx#stx-getq
                                           'constructor:
                                           _%body25841%_)))
                                     (if _%$%e2675026752%_
                                         (let ((_%e26755%_ _%$%e2675026752%_))
                                           (cons 'constructor:
                                                 (cons _%e26755%_ '())))
                                         '#f))))
                              (if _%$e26758%_ _%$e26758%_ '())))
                           (_%properties26815%_
                            (let* ((_%properties26774%_
                                    (let ((_%$e26765%_
                                           (gx#stx-plist-assq
                                            'transparent:
                                            _%body25841%_)))
                                      (if _%$e26765%_
                                          (cons _%$e26765%_ '())
                                          '())))
                                   (_%properties26786%_
                                    (let ((_%$e26777%_
                                           (gx#stx-plist-assq
                                            'print:
                                            _%body25841%_)))
                                      (if _%$e26777%_
                                          (cons _%$e26777%_
                                                _%properties26774%_)
                                          _%properties26774%_)))
                                   (_%properties26798%_
                                    (let ((_%$e26789%_
                                           (gx#stx-plist-assq
                                            'equal:
                                            _%body25841%_)))
                                      (if _%$e26789%_
                                          (cons _%$e26789%_
                                                _%properties26786%_)
                                          _%properties26786%_)))
                                   (_%properties26810%_
                                    (let ((_%$e26801%_
                                           (gx#stx-plist-assq
                                            'acyclic:
                                            _%body25841%_)))
                                      (if _%$e26801%_
                                          (cons _%$e26801%_
                                                _%properties26798%_)
                                          _%properties26798%_))))
                              _%properties26810%_))
                           (_%type-properties26856%_
                            (if (null? _%properties26815%_)
                                '()
                                (let* ((_%$%g2681826826%_
                                        (lambda (_%$%g2681926822%_)
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g2681926822%_)))
                                       (_%$%g2681726852%_
                                        (lambda (_%$%g2681926830%_)
                                          (cons 'properties:
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'quote)
                                                            (cons _%$%g2681926830%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (declare (not safe))
                                  (_%$%g2681726852%_ _%properties26815%_))))
                           (_%metaclass26868%_
                            (let ((_%$e26859%_
                                   (gx#stx-getq 'metaclass: _%body25841%_)))
                              (if _%$e26859%_
                                  (if (gx#identifier? _%$e26859%_)
                                      _%$e26859%_
                                      '#f)
                                  '#f)))
                           (_%type-metaclass26871%_
                            (if _%metaclass26868%_
                                (cons 'metaclass:
                                      (cons _%metaclass26868%_ '()))
                                '()))
                           (_%final?26874%_
                            (gx#stx-e (gx#stx-getq 'final: _%body25841%_)))
                           (_%type-struct26877%_
                            (cons 'struct: (cons _%struct?25855%_ '())))
                           (_%type-final26880%_
                            (cons 'final: (cons _%final?26874%_ '())))
                           (_%$%g2688326900%_
                            (lambda (_%$%g2688426896%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2688426896%_)))
                           (_%$%g2688227882%_
                            (lambda (_%$%g2688426904%_)
                              (if (gx#stx-pair/null? _%$%g2688426904%_)
                                  (let ((_g30984_
                                         (gx#syntax-split-splice
                                          _%$%g2688426904%_
                                          '0)))
                                    (begin
                                      (let ((_g30985_
                                             (if (##values? _g30984_)
                                                 (##values-length _g30984_)
                                                 1)))
                                        (if (not (##fx= _g30985_ 2))
                                            (error "Context expects 2 values"
                                                   _g30985_)))
                                      (let ((_%$%target2688626907%_
                                             (##values-ref _g30984_ 0))
                                            (_%$%tl2688826910%_
                                             (##values-ref _g30984_ 1)))
                                        (if (gx#stx-null? _%$%tl2688826910%_)
                                            (letrec ((_%$%loop2688926913%_
                                                      (lambda (_%$%hd2688726917%_
                                                               _%$%type-body2689326920%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2688726917%_)
                                                            (let ((_%$%e2689026922%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2688726917%_)))
                      (let ((_%$%lp-hd2689126926%_ (##car _%$%e2689026922%_))
                            (_%$%lp-tl2689226929%_ (##cdr _%$%e2689026922%_)))
                        (let ((__tmp30986
                               (cons _%$%lp-hd2689126926%_
                                     _%$%type-body2689326920%_)))
                          (declare (not safe))
                          (_%$%loop2688926913%_
                           _%$%lp-tl2689226929%_
                           __tmp30986))))
                    (let* ((_%$%type-body2689426932%_
                            (reverse _%$%type-body2689326920%_))
                           (_%$%g2695626964%_
                            (lambda (_%$%g2695726960%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2695726960%_)))
                           (_%$%g2695527870%_
                            (lambda (_%$%g2695726968%_)
                              (let* ((_%$%g2698426992%_
                                      (lambda (_%$%g2698526988%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g2698526988%_)))
                                     (_%$%g2698327799%_
                                      (lambda (_%$%g2698526996%_)
                                        (let* ((_%$%g2701227020%_
                                                (lambda (_%$%g2701327016%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; invalid match target"
                                                   _%$%g2701327016%_)))
                                               (_%$%g2701127764%_
                                                (lambda (_%$%g2701327024%_)
                                                  (let* ((_%$%g2704027048%_
                                                          (lambda (_%$%g2704127044%_)
                                                            (gx#raise-syntax-error
                                                             '#f
                                                             '"Bad syntax; invalid match target"
                                                             _%$%g2704127044%_)))
                                                         (_%$%g2703927680%_
                                                          (lambda (_%$%g2704127052%_)
                                                            (let* ((_%$%g2706827076%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g2706927072%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2706927072%_)))
                           (_%$%g2706727668%_
                            (lambda (_%$%g2706927080%_)
                              (let* ((_%$%g2709627104%_
                                      (lambda (_%$%g2709727100%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g2709727100%_)))
                                     (_%$%g2709527664%_
                                      (lambda (_%$%g2709727108%_)
                                        (let* ((_%$%g2712427132%_
                                                (lambda (_%$%g2712527128%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; invalid match target"
                                                   _%$%g2712527128%_)))
                                               (_%$%g2712327660%_
                                                (lambda (_%$%g2712527136%_)
                                                  (let* ((_%$%g2715227160%_
                                                          (lambda (_%$%g2715327156%_)
                                                            (gx#raise-syntax-error
                                                             '#f
                                                             '"Bad syntax; invalid match target"
                                                             _%$%g2715327156%_)))
                                                         (_%$%g2715127625%_
                                                          (lambda (_%$%g2715327164%_)
                                                            (let* ((_%$%g2718027188%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g2718127184%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2718127184%_)))
                           (_%$%g2717927554%_
                            (lambda (_%$%g2718127192%_)
                              (let* ((_%$%g2720827216%_
                                      (lambda (_%$%g2720927212%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g2720927212%_)))
                                     (_%$%g2720727550%_
                                      (lambda (_%$%g2720927220%_)
                                        (let* ((_%$%g2723627244%_
                                                (lambda (_%$%g2723727240%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; invalid match target"
                                                   _%$%g2723727240%_)))
                                               (_%$%g2723527546%_
                                                (lambda (_%$%g2723727248%_)
                                                  (let* ((_%$%g2726427272%_
                                                          (lambda (_%$%g2726527268%_)
                                                            (gx#raise-syntax-error
                                                             '#f
                                                             '"Bad syntax; invalid match target"
                                                             _%$%g2726527268%_)))
                                                         (_%$%g2726327542%_
                                                          (lambda (_%$%g2726527276%_)
                                                            (let* ((_%$%g2729227300%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g2729327296%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2729327296%_)))
                           (_%$%g2729127516%_
                            (lambda (_%$%g2729327304%_)
                              (let* ((_%$%g2732027328%_
                                      (lambda (_%$%g2732127324%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g2732127324%_)))
                                     (_%$%g2731927490%_
                                      (lambda (_%$%g2732127332%_)
                                        (let* ((_%$%g2734827356%_
                                                (lambda (_%$%g2734927352%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; invalid match target"
                                                   _%$%g2734927352%_)))
                                               (_%$%g2734727464%_
                                                (lambda (_%$%g2734927360%_)
                                                  (let* ((_%$%g2737627384%_
                                                          (lambda (_%$%g2737727380%_)
                                                            (gx#raise-syntax-error
                                                             '#f
                                                             '"Bad syntax; invalid match target"
                                                             _%$%g2737727380%_)))
                                                         (_%$%g2737527438%_
                                                          (lambda (_%$%g2737727388%_)
                                                            (let* ((_%$%g2740427412%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g2740527408%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2740527408%_)))
                           (_%$%g2740327434%_
                            (lambda (_%$%g2740527416%_)
                              (let ((__tmp30987
                                     (cons (gx#datum->syntax '#f 'begin)
                                           (cons _%$%g2695726968%_
                                                 (cons _%$%g2740527416%_
                                                       '())))))
                                (declare (not safe))
                                (_%wrap25843%_ __tmp30987))))
                           (__tmp30988
                            (let ((__tmp30989
                                   (cons (gx#datum->syntax '#f 'defsyntax)
                                         (cons _%$%g2585925870%_
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'make-class-type-info)
                                                           (cons 'id:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%g2698526996%_
                               (cons 'name:
                                     (cons _%$%g2701327024%_
                                           (cons 'type-identifier:
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'quote-syntax)
                                                             (cons _%$%g2585925870%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               (cons 'slots:
                     (cons _%$%g2706927080%_
                           (cons 'super:
                                 (cons _%$%g2704127052%_
                                       (cons 'struct?:
                                             (cons _%$%g2709727108%_
                                                   (cons 'final?:
                                                         (cons _%$%g2712527136%_
                                                               (cons 'metaclass:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons _%$%g2715327164%_
                                   (cons 'constructor-method:
                                         (cons _%$%g2718127192%_
                                               (cons 'type-descriptor:
                                                     (cons _%$%g2720927220%_
                                                           (cons 'constructor:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%g2723727248%_
                               (cons 'predicate:
                                     (cons _%$%g2726527276%_
                                           (cons 'accessors:
                                                 (cons _%$%g2729327304%_
                                                       (cons 'mutators:
                                                             (cons _%$%g2732127332%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons 'unchecked-accessors:
                                 (cons _%$%g2734927360%_
                                       (cons 'unchecked-mutators:
                                             (cons _%$%g2737727388%_
                                                   '())))))))))))))))))))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '())))))
                              (declare (not safe))
                              (_%wrap25843%_ __tmp30989))))
                      (declare (not safe))
                      (_%$%g2740327434%_ __tmp30988))))
                 (__tmp30990
                  (cons (gx#datum->syntax '#f '@list)
                        (begin
                          (gx#syntax-check-splice-targets
                           _%$%usetf2649926537%_
                           _%$%slot2601226050%_)
                          (foldr (lambda (_%$%g2744127448%_
                                          _%$%g2744227451%_
                                          _%$%g2744327453%_)
                                   (cons (cons (gx#datum->syntax '#f '@list)
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'quote)
                                                           (cons _%$%g2744227451%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons '::
                                                           (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '#f
                                'quote-syntax)
                               (cons _%$%g2744127448%_ '()))
                         '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         _%$%g2744327453%_))
                                 (begin
                                   (gx#syntax-check-splice-targets
                                    _%$%mixin-usetf2663726675%_
                                    _%$%mixin-slot2622226260%_)
                                   (foldr (lambda (_%$%g2744427456%_
                                                   _%$%g2744527459%_
                                                   _%$%g2744627461%_)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         '@list)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'quote)
                            (cons _%$%g2744527459%_ '()))
                      (cons '::
                            (cons (cons (gx#datum->syntax '#f 'quote-syntax)
                                        (cons _%$%g2744427456%_ '()))
                                  '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%$%g2744627461%_))
                                          '()
                                          _%$%mixin-usetf2663726675%_
                                          _%$%mixin-slot2622226260%_))
                                 _%$%usetf2649926537%_
                                 _%$%slot2601226050%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%$%g2737527438%_
                                                     __tmp30990))))
                                               (__tmp30991
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       '@list)
                                                      (begin
                                                        (gx#syntax-check-splice-targets
                                                         _%$%ugetf2643026468%_
                                                         _%$%slot2601226050%_)
                                                        (foldr (lambda (_%$%g2746727474%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%$%g2746827477%_
                                _%$%g2746927479%_)
                         (cons (cons (gx#datum->syntax '#f '@list)
                                     (cons (cons (gx#datum->syntax '#f 'quote)
                                                 (cons _%$%g2746827477%_ '()))
                                           (cons '::
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'quote-syntax)
                                                             (cons _%$%g2746727474%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               _%$%g2746927479%_))
                       (begin
                         (gx#syntax-check-splice-targets
                          _%$%mixin-ugetf2656826606%_
                          _%$%mixin-slot2622226260%_)
                         (foldr (lambda (_%$%g2747027482%_
                                         _%$%g2747127485%_
                                         _%$%g2747227487%_)
                                  (cons (cons (gx#datum->syntax '#f '@list)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'quote)
                                                          (cons _%$%g2747127485%_
                                                                '()))
                                                    (cons '::
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'quote-syntax)
                              (cons _%$%g2747027482%_ '()))
                        '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        _%$%g2747227487%_))
                                '()
                                _%$%mixin-ugetf2656826606%_
                                _%$%mixin-slot2622226260%_))
                       _%$%ugetf2643026468%_
                       _%$%slot2601226050%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (declare (not safe))
                                          (_%$%g2734727464%_ __tmp30991))))
                                     (__tmp30992
                                      (cons (gx#datum->syntax '#f '@list)
                                            (begin
                                              (gx#syntax-check-splice-targets
                                               _%$%setf2615026188%_
                                               _%$%slot2601226050%_)
                                              (foldr (lambda (_%$%g2749327500%_
                                                              _%$%g2749427503%_
                                                              _%$%g2749527505%_)
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            '@list)
                           (cons (cons (gx#datum->syntax '#f 'quote)
                                       (cons _%$%g2749427503%_ '()))
                                 (cons '::
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'quote-syntax)
                                                   (cons _%$%g2749327500%_
                                                         '()))
                                             '()))))
                     _%$%g2749527505%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (begin
                                                       (gx#syntax-check-splice-targets
                                                        _%$%mixin-setf2636126399%_
                                                        _%$%mixin-slot2622226260%_)
                                                       (foldr (lambda (_%$%g2749627508%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g2749727511%_
                               _%$%g2749827513%_)
                        (cons (cons (gx#datum->syntax '#f '@list)
                                    (cons (cons (gx#datum->syntax '#f 'quote)
                                                (cons _%$%g2749727511%_ '()))
                                          (cons '::
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'quote-syntax)
                                                            (cons _%$%g2749627508%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              _%$%g2749827513%_))
                      '()
                      _%$%mixin-setf2636126399%_
                      _%$%mixin-slot2622226260%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%$%setf2615026188%_
                                                     _%$%slot2601226050%_)))))
                                (declare (not safe))
                                (_%$%g2731927490%_ __tmp30992))))
                           (__tmp30993
                            (cons (gx#datum->syntax '#f '@list)
                                  (begin
                                    (gx#syntax-check-splice-targets
                                     _%$%getf2608126119%_
                                     _%$%slot2601226050%_)
                                    (foldr (lambda (_%$%g2751927526%_
                                                    _%$%g2752027529%_
                                                    _%$%g2752127531%_)
                                             (cons (cons (gx#datum->syntax
                                                          '#f
                                                          '@list)
                                                         (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '#f
                              'quote)
                             (cons _%$%g2752027529%_ '()))
                       (cons '::
                             (cons (cons (gx#datum->syntax '#f 'quote-syntax)
                                         (cons _%$%g2751927526%_ '()))
                                   '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   _%$%g2752127531%_))
                                           (begin
                                             (gx#syntax-check-splice-targets
                                              _%$%mixin-getf2629226330%_
                                              _%$%mixin-slot2622226260%_)
                                             (foldr (lambda (_%$%g2752227534%_
                                                             _%$%g2752327537%_
                                                             _%$%g2752427539%_)
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           '@list)
                          (cons (cons (gx#datum->syntax '#f 'quote)
                                      (cons _%$%g2752327537%_ '()))
                                (cons '::
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   'quote-syntax)
                                                  (cons _%$%g2752227534%_ '()))
                                            '()))))
                    _%$%g2752427539%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()
                                                    _%$%mixin-getf2629226330%_
                                                    _%$%mixin-slot2622226260%_))
                                           _%$%getf2608126119%_
                                           _%$%slot2601226050%_)))))
                      (declare (not safe))
                      (_%$%g2729127516%_ __tmp30993))))
                 (__tmp30994
                  (cons (gx#datum->syntax '#f 'quote-syntax)
                        (cons _%$%g2594625957%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%$%g2726327542%_
                                                     __tmp30994))))
                                               (__tmp30995
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'quote-syntax)
                                                      (cons _%$%g2591825929%_
                                                            '()))))
                                          (declare (not safe))
                                          (_%$%g2723527546%_ __tmp30995))))
                                     (__tmp30996
                                      (cons (gx#datum->syntax
                                             '#f
                                             'quote-syntax)
                                            (cons _%$%g2589025901%_ '()))))
                                (declare (not safe))
                                (_%$%g2720727550%_ __tmp30996))))
                           (__tmp30997
                            (if (null? _%type-constructor26762%_)
                                '#f
                                (let* ((_%$%g2755827573%_
                                        (lambda (_%$%g2755927569%_)
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g2755927569%_)))
                                       (_%$%g2755727621%_
                                        (lambda (_%$%g2755927577%_)
                                          (if (gx#stx-pair? _%$%g2755927577%_)
                                              (let ((_%$%e2756127580%_
                                                     (gx#syntax-e
                                                      _%$%g2755927577%_)))
                                                (let ((_%$%hd2756227584%_
                                                       (##car _%$%e2756127580%_))
                                                      (_%$%tl2756327587%_
                                                       (##cdr _%$%e2756127580%_)))
                                                  (if (gx#stx-datum?
                                                       _%$%hd2756227584%_)
                                                      (let ((_%$%e2756427590%_
                                                             (gx#stx-e
                                                              _%$%hd2756227584%_)))
                                                        (if (equal? _%$%e2756427590%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            'constructor:)
                    (if (gx#stx-pair? _%$%tl2756327587%_)
                        (let ((_%$%e2756527594%_
                               (gx#syntax-e _%$%tl2756327587%_)))
                          (let ((_%$%hd2756627598%_ (##car _%$%e2756527594%_))
                                (_%$%tl2756727601%_ (##cdr _%$%e2756527594%_)))
                            (if (gx#stx-null? _%$%tl2756727601%_)
                                (cons (gx#datum->syntax '#f 'quote)
                                      (cons _%$%hd2756627598%_ '()))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g2755827573%_ _%$%g2755927577%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g2755827573%_ _%$%g2755927577%_)))
                    (let ()
                      (declare (not safe))
                      (_%$%g2755827573%_ _%$%g2755927577%_))))
              (let ()
                (declare (not safe))
                (_%$%g2755827573%_ _%$%g2755927577%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g2755827573%_
                                                 _%$%g2755927577%_))))))
                                  (declare (not safe))
                                  (_%$%g2755727621%_
                                   _%type-constructor26762%_)))))
                      (declare (not safe))
                      (_%$%g2717927554%_ __tmp30997))))
                 (__tmp30998
                  (if _%metaclass26868%_
                      (let* ((_%$%g2762927637%_
                              (lambda (_%$%g2763027633%_)
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%$%g2763027633%_)))
                             (_%$%g2762827656%_
                              (lambda (_%$%g2763027641%_)
                                (cons (gx#datum->syntax '#f 'quote-syntax)
                                      (cons _%$%g2763027641%_ '())))))
                        (declare (not safe))
                        (_%$%g2762827656%_ _%metaclass26868%_))
                      '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%$%g2715127625%_
                                                     __tmp30998)))))
                                          (declare (not safe))
                                          (_%$%g2712327660%_
                                           _%final?26874%_)))))
                                (declare (not safe))
                                (_%$%g2709527664%_ _%struct?25855%_))))
                           (__tmp30999
                            (cons (gx#datum->syntax '#f 'quote)
                                  (cons (foldr (lambda (_%$%g2767127674%_
                                                        _%$%g2767227677%_)
                                                 (cons _%$%g2767127674%_
                                                       _%$%g2767227677%_))
                                               '()
                                               _%$%slot2601226050%_)
                                        '()))))
                      (declare (not safe))
                      (_%$%g2706727668%_ __tmp30999))))
                 (__tmp31000
                  (let* ((_%$%g2768427701%_
                          (lambda (_%$%g2768527697%_)
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%$%g2768527697%_)))
                         (_%$%g2768327760%_
                          (lambda (_%$%g2768527705%_)
                            (if (gx#stx-pair/null? _%$%g2768527705%_)
                                (let ((_g31001_
                                       (gx#syntax-split-splice
                                        _%$%g2768527705%_
                                        '0)))
                                  (begin
                                    (let ((_g31002_
                                           (if (##values? _g31001_)
                                               (##values-length _g31001_)
                                               1)))
                                      (if (not (##fx= _g31002_ 2))
                                          (error "Context expects 2 values"
                                                 _g31002_)))
                                    (let ((_%$%target2768727708%_
                                           (##values-ref _g31001_ 0))
                                          (_%$%tl2768927711%_
                                           (##values-ref _g31001_ 1)))
                                      (if (gx#stx-null? _%$%tl2768927711%_)
                                          (letrec ((_%$%loop2769027714%_
                                                    (lambda (_%$%hd2768827718%_
                                                             _%$%super-id2769427721%_)
                                                      (if (gx#stx-pair?
                                                           _%$%hd2768827718%_)
                                                          (let ((_%$%e2769127723%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%hd2768827718%_)))
                    (let ((_%$%lp-hd2769227727%_ (##car _%$%e2769127723%_))
                          (_%$%lp-tl2769327730%_ (##cdr _%$%e2769127723%_)))
                      (let ((__tmp31003
                             (cons _%$%lp-hd2769227727%_
                                   _%$%super-id2769427721%_)))
                        (declare (not safe))
                        (_%$%loop2769027714%_
                         _%$%lp-tl2769327730%_
                         __tmp31003))))
                  (let ((_%$%super-id2769527733%_
                         (reverse _%$%super-id2769427721%_)))
                    (cons (gx#datum->syntax '#f '@list)
                          (foldr (lambda (_%$%g2775127754%_ _%$%g2775227757%_)
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                'quote-syntax)
                                               (cons _%$%g2775127754%_ '()))
                                         _%$%g2775227757%_))
                                 '()
                                 _%$%super-id2769527733%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%loop2769027714%_
                                               _%$%target2768727708%_
                                               '())))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g2768427701%_
                                             _%$%g2768527705%_))))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g2768427701%_ _%$%g2768527705%_))))))
                    (declare (not safe))
                    (_%$%g2768327760%_ _%super-ref25839%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%$%g2703927680%_
                                                     __tmp31000))))
                                               (__tmp31004
                                                (let* ((_%$%g2776827776%_
                                                        (lambda (_%$%g2776927772%_)
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid match target"
                                                           _%$%g2776927772%_)))
                                                       (_%$%g2776727795%_
                                                        (lambda (_%$%g2776927780%_)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'quote)
                        (cons _%$%g2776927780%_ '()))))
               (__tmp31005 (cadr _%type-name26741%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%$%g2776727795%_
                                                   __tmp31005))))
                                          (declare (not safe))
                                          (_%$%g2701127764%_ __tmp31004))))
                                     (__tmp31006
                                      (let* ((_%$%g2780327818%_
                                              (lambda (_%$%g2780427814%_)
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%$%g2780427814%_)))
                                             (_%$%g2780227866%_
                                              (lambda (_%$%g2780427822%_)
                                                (if (gx#stx-pair?
                                                     _%$%g2780427822%_)
                                                    (let ((_%$%e2780627825%_
                                                           (gx#syntax-e
                                                            _%$%g2780427822%_)))
                                                      (let ((_%$%hd2780727829%_
                                                             (##car _%$%e2780627825%_))
                                                            (_%$%tl2780827832%_
                                                             (##cdr _%$%e2780627825%_)))
                                                        (if (gx#stx-datum?
                                                             _%$%hd2780727829%_)
                                                            (let ((_%$%e2780927835%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#stx-e _%$%hd2780727829%_)))
                      (if (equal? _%$%e2780927835%_ 'id:)
                          (if (gx#stx-pair? _%$%tl2780827832%_)
                              (let ((_%$%e2781027839%_
                                     (gx#syntax-e _%$%tl2780827832%_)))
                                (let ((_%$%hd2781127843%_
                                       (##car _%$%e2781027839%_))
                                      (_%$%tl2781227846%_
                                       (##cdr _%$%e2781027839%_)))
                                  (if (gx#stx-null? _%$%tl2781227846%_)
                                      (cons (gx#datum->syntax '#f 'quote)
                                            (cons _%$%hd2781127843%_ '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g2780327818%_
                                         _%$%g2780427822%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g2780327818%_ _%$%g2780427822%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%g2780327818%_ _%$%g2780427822%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%g2780327818%_ _%$%g2780427822%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g2780327818%_
                                                       _%$%g2780427822%_))))))
                                        (declare (not safe))
                                        (_%$%g2780227866%_ _%type-id26748%_))))
                                (declare (not safe))
                                (_%$%g2698327799%_ __tmp31006))))
                           (__tmp31007
                            (let ((__tmp31008
                                   (cons (gx#datum->syntax '#f 'defclass-type)
                                         (cons _%$%g2589025901%_
                                               (cons _%$%g2597425985%_
                                                     (cons _%$%g2591825929%_
                                                           (cons _%$%g2594625957%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (foldr (lambda (_%$%g2787327876%_ _%$%g2787427879%_)
                                  (cons _%$%g2787327876%_ _%$%g2787427879%_))
                                '()
                                _%$%type-body2689426932%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              (declare (not safe))
                              (_%wrap25843%_ __tmp31008))))
                      (declare (not safe))
                      (_%$%g2695527870%_ __tmp31007))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2688926913%_
                                                 _%$%target2688626907%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2688326900%_
                                               _%$%g2688426904%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2688326900%_ _%$%g2688426904%_)))))
                           (__tmp31009
                            (append _%type-id26748%_
                                    (append _%type-name26741%_
                                            (append _%type-constructor26762%_
                                                    (append _%type-struct26877%_
                                                            (append _%type-final26880%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (append _%type-metaclass26871%_
                                    (append _%type-properties26856%_
                                            (append _%type-slots26713%_
                                                    _%type-mixin-slots26734%_))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                      (declare (not safe))
                      (_%$%g2688227882%_ __tmp31009))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2663226656%_
                                                 _%$%target2662926650%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2662626643%_
                                               _%$%g2662726647%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2662626643%_ _%$%g2662726647%_)))))
                           (__tmp31010
                            (gx#stx-map
                             (lambda (_%$%g2788927891%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25845%_ '"&" _%$%g2788927891%_)))
                             (foldr (lambda (_%$%g2789427897%_
                                             _%$%g2789527900%_)
                                      (cons _%$%g2789427897%_
                                            _%$%g2789527900%_))
                                    '()
                                    _%$%mixin-setf2636126399%_))))
                      (declare (not safe))
                      (_%$%g2662527886%_ __tmp31010))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2656326587%_
                                                 _%$%target2656026581%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2655726574%_
                                               _%$%g2655826578%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2655726574%_ _%$%g2655826578%_)))))
                           (__tmp31011
                            (gx#stx-map
                             (lambda (_%$%g2790627908%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25845%_ '"&" _%$%g2790627908%_)))
                             (foldr (lambda (_%$%g2791127914%_
                                             _%$%g2791227917%_)
                                      (cons _%$%g2791127914%_
                                            _%$%g2791227917%_))
                                    '()
                                    _%$%mixin-getf2629226330%_))))
                      (declare (not safe))
                      (_%$%g2655627903%_ __tmp31011))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2649426518%_
                                                 _%$%target2649126512%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2648826505%_
                                               _%$%g2648926509%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2648826505%_ _%$%g2648926509%_)))))
                           (__tmp31012
                            (gx#stx-map
                             (lambda (_%$%g2792327925%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25845%_ '"&" _%$%g2792327925%_)))
                             (foldr (lambda (_%$%g2792827931%_
                                             _%$%g2792927934%_)
                                      (cons _%$%g2792827931%_
                                            _%$%g2792927934%_))
                                    '()
                                    _%$%setf2615026188%_))))
                      (declare (not safe))
                      (_%$%g2648727920%_ __tmp31012))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2642526449%_
                                                 _%$%target2642226443%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2641926436%_
                                               _%$%g2642026440%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2641926436%_ _%$%g2642026440%_)))))
                           (__tmp31013
                            (gx#stx-map
                             (lambda (_%$%g2794027942%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25845%_ '"&" _%$%g2794027942%_)))
                             (foldr (lambda (_%$%g2794527948%_
                                             _%$%g2794627951%_)
                                      (cons _%$%g2794527948%_
                                            _%$%g2794627951%_))
                                    '()
                                    _%$%getf2608126119%_))))
                      (declare (not safe))
                      (_%$%g2641827937%_ __tmp31013))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2635626380%_
                                                 _%$%target2635326374%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2635026367%_
                                               _%$%g2635126371%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2635026367%_ _%$%g2635126371%_)))))
                           (__tmp31014
                            (gx#stx-map
                             (lambda (_%$%g2795727959%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25845%_
                                  _%name25849%_
                                  '"-"
                                  _%$%g2795727959%_
                                  '"-set!")))
                             _%mixin-slots26208%_)))
                      (declare (not safe))
                      (_%$%g2634927954%_ __tmp31014))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2628726311%_
                                                 _%$%target2628426305%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2628126298%_
                                               _%$%g2628226302%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2628126298%_ _%$%g2628226302%_)))))
                           (__tmp31015
                            (gx#stx-map
                             (lambda (_%$%g2796627968%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25845%_
                                  _%name25849%_
                                  '"-"
                                  _%$%g2796627968%_)))
                             _%mixin-slots26208%_)))
                      (declare (not safe))
                      (_%$%g2628027963%_ __tmp31015))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2621726241%_
                                                 _%$%target2621426235%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2621126228%_
                                               _%$%g2621226232%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2621126228%_ _%$%g2621226232%_))))))
                      (declare (not safe))
                      (_%$%g2621027972%_ _%mixin-slots26208%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2614526169%_
                                                 _%$%target2614226163%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2613926156%_
                                               _%$%g2614026160%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2613926156%_ _%$%g2614026160%_)))))
                           (__tmp31016
                            (gx#stx-map
                             (lambda (_%$%g2797927981%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25845%_
                                  _%name25849%_
                                  '"-"
                                  _%$%g2797927981%_
                                  '"-set!")))
                             _%slots25840%_)))
                      (declare (not safe))
                      (_%$%g2613827976%_ __tmp31016))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2607626100%_
                                                 _%$%target2607326094%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2607026087%_
                                               _%$%g2607126091%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2607026087%_ _%$%g2607126091%_)))))
                           (__tmp31017
                            (gx#stx-map
                             (lambda (_%$%g2798827990%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25845%_
                                  _%name25849%_
                                  '"-"
                                  _%$%g2798827990%_)))
                             _%slots25840%_)))
                      (declare (not safe))
                      (_%$%g2606927985%_ __tmp31017))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2600726031%_
                                                 _%$%target2600426025%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2600126018%_
                                               _%$%g2600226022%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2600126018%_ _%$%g2600226022%_))))))
                      (declare (not safe))
                      (_%$%g2600027994%_ _%slots25840%_))))
                 (__tmp31018
                  (map gerbil/core/mop~MOP-2#!class-type-descriptor
                       _%super25852%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%$%g2597227998%_
                                                     __tmp31018))))
                                               (__tmp31019
                                                (let ()
                                                  (declare (not safe))
                                                  (_%make-id25845%_
                                                   _%name25849%_
                                                   '"?"))))
                                          (declare (not safe))
                                          (_%$%g2594428002%_ __tmp31019))))
                                     (__tmp31020
                                      (let ()
                                        (declare (not safe))
                                        (_%make-id25845%_
                                         '"make-"
                                         _%name25849%_))))
                                (declare (not safe))
                                (_%$%g2591628006%_ __tmp31020))))
                           (__tmp31021
                            (let ()
                              (declare (not safe))
                              (_%make-id25845%_ _%name25849%_ '"::t"))))
                      (declare (not safe))
                      (_%$%g2588828010%_ __tmp31021)))))
            (declare (not safe))
            (_%$%g2585728014%_ _%id25838%_)))))
    (define |gerbil/core/mop~MOP-4[:0:]#defstruct|
      (lambda (_%$stx28081%_)
        (let* ((_%$%g2808528104%_
                (lambda (_%$%g2808628100%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g2808628100%_)))
               (_%$%g2808428161%_
                (lambda (_%$%g2808628108%_)
                  (if (gx#stx-pair? _%$%g2808628108%_)
                      (let ((_%$%e2809028111%_
                             (gx#syntax-e _%$%g2808628108%_)))
                        (let ((_%$%hd2809128115%_ (##car _%$%e2809028111%_))
                              (_%$%tl2809228118%_ (##cdr _%$%e2809028111%_)))
                          (if (gx#stx-pair? _%$%tl2809228118%_)
                              (let ((_%$%e2809328121%_
                                     (gx#syntax-e _%$%tl2809228118%_)))
                                (let ((_%$%hd2809428125%_
                                       (##car _%$%e2809328121%_))
                                      (_%$%tl2809528128%_
                                       (##cdr _%$%e2809328121%_)))
                                  (if (gx#stx-pair? _%$%tl2809528128%_)
                                      (let ((_%$%e2809628131%_
                                             (gx#syntax-e _%$%tl2809528128%_)))
                                        (let ((_%$%hd2809728135%_
                                               (##car _%$%e2809628131%_))
                                              (_%$%tl2809828138%_
                                               (##cdr _%$%e2809628131%_)))
                                          (cons (gx#datum->syntax
                                                 '#f
                                                 'defclass)
                                                (cons _%$%hd2809428125%_
                                                      (cons _%$%hd2809728135%_
                                                            (cons 'struct:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons '#t _%$%tl2809828138%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g2808528104%_
                                         _%$%g2808628108%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g2808528104%_ _%$%g2808628108%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g2808528104%_ _%$%g2808628108%_))))))
          (declare (not safe))
          (_%$%g2808428161%_ _%$stx28081%_))))
    (define |gerbil/core/mop~MOP-4[:0:]#defclass|
      (lambda (_%stx28165%_)
        (letrec ((_%generate28168%_
                  (lambda (_%hd28252%_ _%slots28254%_ _%body28255%_)
                    (let* ((_%__stx3039130393%_ _%hd28252%_)
                           (_%$%g2825828270%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx3039130393%_))))
                      (let ((_%__kont3039430395%_
                             (lambda (_%$%g2826028298%_ _%$%g2826128300%_)
                               (|gerbil/core/mop~MOP-4[1]#generate-defclass|
                                _%stx28165%_
                                _%$%g2826128300%_
                                (gx#syntax->list _%$%g2826028298%_)
                                _%slots28254%_
                                _%body28255%_)))
                            (_%__kont3039630397%_
                             (lambda ()
                               (if (gx#identifier? _%hd28252%_)
                                   (|gerbil/core/mop~MOP-4[1]#generate-defclass|
                                    _%stx28165%_
                                    _%hd28252%_
                                    '()
                                    _%slots28254%_
                                    _%body28255%_)
                                   (gx#raise-syntax-error
                                    '#f
                                    '"bad syntax; head should be class name or list of class names"
                                    _%stx28165%_
                                    _%hd28252%_)))))
                        (let ((_%__match3040430405%_
                               (lambda (_%$%e2826228288%_
                                        _%$%hd2826328292%_
                                        _%$%tl2826428295%_)
                                 (let ((_%$%g2826028298%_ _%$%tl2826428295%_)
                                       (_%$%g2826128300%_ _%$%hd2826328292%_))
                                   (if (and (gx#stx-list? _%$%g2826028298%_)
                                            (gx#stx-andmap
                                             gerbil/core/mop~MOP-2#syntax-local-class-type-info?
                                             _%$%g2826028298%_))
                                       (_%__kont3039430395%_
                                        _%$%g2826028298%_
                                        _%$%g2826128300%_)
                                       (_%__kont3039630397%_))))))
                          (if (gx#stx-pair? _%__stx3039130393%_)
                              (let ((_%$%e2826228288%_
                                     (gx#syntax-e _%__stx3039130393%_)))
                                (let ((_%$%tl2826428295%_
                                       (##cdr _%$%e2826228288%_))
                                      (_%$%hd2826328292%_
                                       (##car _%$%e2826228288%_)))
                                  (_%__match3040430405%_
                                   _%$%e2826228288%_
                                   _%$%hd2826328292%_
                                   _%$%tl2826428295%_)))
                              (_%__kont3039630397%_))))))))
          (let* ((_%$%g2817128190%_
                  (lambda (_%$%g2817228186%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g2817228186%_)))
                 (_%$%g2817028248%_
                  (lambda (_%$%g2817228194%_)
                    (if (gx#stx-pair? _%$%g2817228194%_)
                        (let ((_%$%e2817628197%_
                               (gx#syntax-e _%$%g2817228194%_)))
                          (let ((_%$%hd2817728201%_ (##car _%$%e2817628197%_))
                                (_%$%tl2817828204%_ (##cdr _%$%e2817628197%_)))
                            (if (gx#stx-pair? _%$%tl2817828204%_)
                                (let ((_%$%e2817928207%_
                                       (gx#syntax-e _%$%tl2817828204%_)))
                                  (let ((_%$%hd2818028211%_
                                         (##car _%$%e2817928207%_))
                                        (_%$%tl2818128214%_
                                         (##cdr _%$%e2817928207%_)))
                                    (if (gx#stx-pair? _%$%tl2818128214%_)
                                        (let ((_%$%e2818228217%_
                                               (gx#syntax-e
                                                _%$%tl2818128214%_)))
                                          (let ((_%$%hd2818328221%_
                                                 (##car _%$%e2818228217%_))
                                                (_%$%tl2818428224%_
                                                 (##cdr _%$%e2818228217%_)))
                                            (if (and (gx#identifier-list?
                                                      _%$%hd2818328221%_)
                                                     (|gerbil/core/mop~MOP-4[1]#typedef-body?|
                                                      _%$%tl2818428224%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%generate28168%_
                                                   _%$%hd2818028211%_
                                                   _%$%hd2818328221%_
                                                   _%$%tl2818428224%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g2817128190%_
                                                   _%$%g2817228194%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g2817128190%_
                                           _%$%g2817228194%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g2817128190%_ _%$%g2817228194%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g2817128190%_ _%$%g2817228194%_))))))
            (declare (not safe))
            (_%$%g2817028248%_ _%stx28165%_)))))
    (define |gerbil/core/mop~MOP-4[:0:]#defmethod|
      (lambda (_%stx28317%_)
        (letrec ((_%wrap28320%_
                  (lambda (_%e-stx28666%_)
                    (gx#stx-wrap-source
                     _%e-stx28666%_
                     (gx#stx-source _%stx28317%_))))
                 (_%method-opt?28322%_
                  (lambda (_%x28663%_)
                    (memq (gx#stx-e _%x28663%_) '(rebind:)))))
          (let* ((_%$%g2832428353%_
                  (lambda (_%$%g2832528349%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g2832528349%_)))
                 (_%$%g2832328659%_
                  (lambda (_%$%g2832528357%_)
                    (if (gx#stx-pair? _%$%g2832528357%_)
                        (let ((_%$%e2833028360%_
                               (gx#syntax-e _%$%g2832528357%_)))
                          (let ((_%$%hd2833128364%_ (##car _%$%e2833028360%_))
                                (_%$%tl2833228367%_ (##cdr _%$%e2833028360%_)))
                            (if (gx#stx-pair? _%$%tl2833228367%_)
                                (let ((_%$%e2833328370%_
                                       (gx#syntax-e _%$%tl2833228367%_)))
                                  (let ((_%$%hd2833428374%_
                                         (##car _%$%e2833328370%_))
                                        (_%$%tl2833528377%_
                                         (##cdr _%$%e2833328370%_)))
                                    (if (gx#stx-pair? _%$%hd2833428374%_)
                                        (let ((_%$%e2833628380%_
                                               (gx#syntax-e
                                                _%$%hd2833428374%_)))
                                          (let ((_%$%hd2833728384%_
                                                 (##car _%$%e2833628380%_))
                                                (_%$%tl2833828387%_
                                                 (##cdr _%$%e2833628380%_)))
                                            (if (gx#identifier?
                                                 _%$%hd2833728384%_)
                                                (if (gx#free-identifier=?
                                                     |gerbil/core/mop~MOP-4[1]#_g31022_|
                                                     _%$%hd2833728384%_)
                                                    (if (gx#stx-pair?
                                                         _%$%tl2833828387%_)
                                                        (let ((_%$%e2833928390%_
                                                               (gx#syntax-e
                                                                _%$%tl2833828387%_)))
                                                          (let ((_%$%hd2834028394%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e2833928390%_))
                        (_%$%tl2834128397%_ (##cdr _%$%e2833928390%_)))
                    (if (gx#stx-pair? _%$%tl2834128397%_)
                        (let ((_%$%e2834228400%_
                               (gx#syntax-e _%$%tl2834128397%_)))
                          (let ((_%$%hd2834328404%_ (##car _%$%e2834228400%_))
                                (_%$%tl2834428407%_ (##cdr _%$%e2834228400%_)))
                            (if (gx#stx-null? _%$%tl2834428407%_)
                                (if (gx#stx-pair? _%$%tl2833528377%_)
                                    (let ((_%$%e2834528410%_
                                           (gx#syntax-e _%$%tl2833528377%_)))
                                      (let ((_%$%hd2834628414%_
                                             (##car _%$%e2834528410%_))
                                            (_%$%tl2834728417%_
                                             (##cdr _%$%e2834528410%_)))
                                        (if (and (gx#identifier?
                                                  _%$%hd2834028394%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?__0
                                                    _%$%hd2834328404%_))
                                                 (gx#stx-plist?
                                                  _%$%tl2834728417%_
                                                  _%method-opt?28322%_))
                                            (let* ((_%klass28451%_
                                                    (gx#syntax-local-value
                                                     _%$%hd2834328404%_))
                                                   (_%rebind?28454%_
                                                    (gx#stx-e
                                                     (gx#stx-getq
                                                      'rebind:
                                                      _%$%tl2834728417%_)))
                                                   (_%$%g2845728465%_
                                                    (lambda (_%$%g2845828461%_)
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g2845828461%_)))
                                                   (_%$%g2845628649%_
                                                    (lambda (_%$%g2845828469%_)
                                                      (let* ((_%$%g2848728495%_
                                                              (lambda (_%$%g2848828491%_)
                                                                (gx#raise-syntax-error
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g2848828491%_)))
                     (_%$%g2848628645%_
                      (lambda (_%$%g2848828499%_)
                        (let* ((_%$%g2851528523%_
                                (lambda (_%$%g2851628519%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g2851628519%_)))
                               (_%$%g2851428641%_
                                (lambda (_%$%g2851628527%_)
                                  (let* ((_%$%g2854328551%_
                                          (lambda (_%$%g2854428547%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g2854428547%_)))
                                         (_%$%g2854228637%_
                                          (lambda (_%$%g2854428555%_)
                                            (let* ((_%$%g2857128579%_
                                                    (lambda (_%$%g2857228575%_)
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g2857228575%_)))
                                                   (_%$%g2857028633%_
                                                    (lambda (_%$%g2857228583%_)
                                                      (let* ((_%$%g2859928607%_
                                                              (lambda (_%$%g2860028603%_)
                                                                (gx#raise-syntax-error
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g2860028603%_)))
                     (_%$%g2859828629%_
                      (lambda (_%$%g2860028611%_)
                        (let ((__tmp31023
                               (cons (gx#datum->syntax '#f 'begin)
                                     (cons _%$%g2854428555%_
                                           (cons _%$%g2860028611%_ '())))))
                          (declare (not safe))
                          (_%wrap28320%_ __tmp31023))))
                     (__tmp31024
                      (let ((__tmp31025
                             (cons (gx#datum->syntax '#f 'bind-method!)
                                   (cons _%$%g2845828469%_
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'quote)
                                                     (cons _%$%hd2834028394%_
                                                           '()))
                                               (cons _%$%g2848828499%_
                                                     (cons _%$%g2857228583%_
                                                           '())))))))
                        (declare (not safe))
                        (_%wrap28320%_ __tmp31025))))
                (declare (not safe))
                (_%$%g2859828629%_ __tmp31024)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (declare (not safe))
                                              (_%$%g2857028633%_
                                               _%rebind?28454%_))))
                                         (__tmp31026
                                          (let ((__tmp31027
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'def)
                                                       (cons _%$%g2848828499%_
                                                             (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  'let-syntax)
                                 (cons (cons (cons _%$%g2851628527%_
                                                   (cons (cons (gx#datum->syntax
                                                                '#f
                                                                'syntax-rules)
                                                               (cons '()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons (cons (cons (gx#datum->syntax '#f '_)
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      'obj)
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            'arg)
                                                           (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          '...)
                         '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'call-next-method)
                                                     (cons _%$%g2845828469%_
                                                           (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'obj)
                         (cons (cons (gx#datum->syntax '#f 'quote)
                                     (cons _%$%hd2834028394%_ '()))
                               (cons (gx#datum->syntax '#f 'arg)
                                     (cons (gx#datum->syntax '#f '...)
                                           '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '()))
                                   '())))
                 '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             '())
                                       (cons _%$%hd2834628414%_ '())))
                           '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%wrap28320%_ __tmp31027))))
                                    (declare (not safe))
                                    (_%$%g2854228637%_ __tmp31026))))
                               (__tmp31028
                                (gx#stx-identifier
                                 _%$%hd2834328404%_
                                 '@next-method)))
                          (declare (not safe))
                          (_%$%g2851428641%_ __tmp31028))))
                     (__tmp31029
                      (gx#stx-identifier
                       _%$%hd2834328404%_
                       _%$%hd2834328404%_
                       '"::"
                       _%$%hd2834028394%_)))
                (declare (not safe))
                (_%$%g2848628645%_ __tmp31029))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp31030
                                                    (let ((__obj30680
                                                           _%klass28451%_))
                                                      (if (##structure-direct-instance-of?
                                                           __obj30680
                                                           'gerbil/core#runtime-type-info::t)
                                                          (##unchecked-structure-ref
                                                           __obj30680
                                                           '3
                                                           '#f
                                                           '#f)
                                                          (class-slot-ref
                                                           gerbil/core/mop~MOP-2#runtime-type-info::t
                                                           __obj30680
                                                           'type-descriptor)))))
                                              (declare (not safe))
                                              (_%$%g2845628649%_ __tmp31030))
                                            (if (gx#identifier?
                                                 _%$%hd2834028394%_)
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?__0
                                                       _%$%hd2834328404%_))
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"bad syntax; illegal method options"
                                                     _%stx28317%_)
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"bad syntax; invalid class type"
                                                     _%stx28317%_
                                                     _%$%hd2834328404%_))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"bad syntax; expected method identifier"
                                                 _%stx28317%_
                                                 _%$%hd2834028394%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g2832428353%_ _%$%g2832528357%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g2832428353%_ _%$%g2832528357%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g2832428353%_ _%$%g2832528357%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g2832428353%_ _%$%g2832528357%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g2832428353%_
                                                       _%$%g2832528357%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g2832428353%_
                                                   _%$%g2832528357%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g2832428353%_
                                           _%$%g2832528357%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g2832428353%_ _%$%g2832528357%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g2832428353%_ _%$%g2832528357%_))))))
            (declare (not safe))
            (_%$%g2832328659%_ _%stx28317%_)))))
    (define |gerbil/core/mop~MOP-4[:0:]#@method|
      (lambda (_%stx28669%_)
        (letrec ((_%dotted-identifier?28672%_
                  (lambda (_%id29297%_)
                    (if (gx#identifier? _%id29297%_)
                        (let ((_%id-str29300%_
                               (symbol->string (gx#stx-e _%id29297%_))))
                          (if (string-index _%id-str29300%_ '#\.)
                              (let ((_%split29303%_
                                     (string-split _%id-str29300%_ '#\.)))
                                (##fx= (length _%split29303%_) '2))
                              '#f))
                        '#f)))
                 (_%split-dotted28674%_
                  (lambda (_%id29286%_)
                    (let* ((_%id-str29289%_
                            (symbol->string (gx#stx-e _%id29286%_)))
                           (_%split29292%_
                            (string-split _%id-str29289%_ '#\.)))
                      (cons (gx#stx-identifier
                             _%id29286%_
                             (car _%split29292%_))
                            (cons (gx#stx-identifier
                                   _%id29286%_
                                   (cadr _%split29292%_))
                                  '()))))))
          (let* ((_%__stx3040730409%_ _%stx28669%_)
                 (_%$%g2867928766%_
                  (lambda ()
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx3040730409%_))))
            (let ((_%__kont3041030411%_
                   (lambda (_%$%g2868129179%_
                            _%$%g2868229181%_
                            _%$%g2868329182%_)
                     (let* ((_%$%g2921029225%_
                             (lambda (_%$%g2921129221%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g2921129221%_)))
                            (_%$%g2920929278%_
                             (lambda (_%$%g2921129229%_)
                               (if (gx#stx-pair? _%$%g2921129229%_)
                                   (let ((_%$%e2921429232%_
                                          (gx#syntax-e _%$%g2921129229%_)))
                                     (let ((_%$%hd2921529236%_
                                            (##car _%$%e2921429232%_))
                                           (_%$%tl2921629239%_
                                            (##cdr _%$%e2921429232%_)))
                                       (if (gx#stx-pair? _%$%tl2921629239%_)
                                           (let ((_%$%e2921729242%_
                                                  (gx#syntax-e
                                                   _%$%tl2921629239%_)))
                                             (let ((_%$%hd2921829246%_
                                                    (##car _%$%e2921729242%_))
                                                   (_%$%tl2921929249%_
                                                    (##cdr _%$%e2921729242%_)))
                                               (if (gx#stx-null?
                                                    _%$%tl2921929249%_)
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'apply)
                                                         (cons (gx#datum->syntax
                                                                '#f
                                                                'call-method)
                                                               (cons _%$%hd2921529236%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons (cons (gx#datum->syntax '#f 'quote)
                                         (cons _%$%hd2921829246%_ '()))
                                   (cons (cons (gx#datum->syntax '#f '@list)
                                               (foldr (lambda (_%$%g2926929272%_
                                                               _%$%g2927029275%_)
                                                        (cons _%$%g2926929272%_
                                                              _%$%g2927029275%_))
                                                      '()
                                                      _%$%g2868229181%_))
                                         '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g2921029225%_
                                                      _%$%g2921129229%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g2921029225%_
                                              _%$%g2921129229%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g2921029225%_ _%$%g2921129229%_)))))
                            (__tmp31031
                             (let ()
                               (declare (not safe))
                               (_%split-dotted28674%_ _%$%g2868329182%_))))
                       (declare (not safe))
                       (_%$%g2920929278%_ __tmp31031))))
                  (_%__kont3041430415%_
                   (lambda (_%$%g2870229023%_ _%$%g2870329025%_)
                     (let* ((_%$%g2904229057%_
                             (lambda (_%$%g2904329053%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g2904329053%_)))
                            (_%$%g2904129110%_
                             (lambda (_%$%g2904329061%_)
                               (if (gx#stx-pair? _%$%g2904329061%_)
                                   (let ((_%$%e2904629064%_
                                          (gx#syntax-e _%$%g2904329061%_)))
                                     (let ((_%$%hd2904729068%_
                                            (##car _%$%e2904629064%_))
                                           (_%$%tl2904829071%_
                                            (##cdr _%$%e2904629064%_)))
                                       (if (gx#stx-pair? _%$%tl2904829071%_)
                                           (let ((_%$%e2904929074%_
                                                  (gx#syntax-e
                                                   _%$%tl2904829071%_)))
                                             (let ((_%$%hd2905029078%_
                                                    (##car _%$%e2904929074%_))
                                                   (_%$%tl2905129081%_
                                                    (##cdr _%$%e2904929074%_)))
                                               (if (gx#stx-null?
                                                    _%$%tl2905129081%_)
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'call-method)
                                                         (cons _%$%hd2904729068%_
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    'quote)
                                   (cons _%$%hd2905029078%_ '()))
                             (foldr (lambda (_%$%g2910129104%_
                                             _%$%g2910229107%_)
                                      (cons _%$%g2910129104%_
                                            _%$%g2910229107%_))
                                    '()
                                    _%$%g2870229023%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g2904229057%_
                                                      _%$%g2904329061%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g2904229057%_
                                              _%$%g2904329061%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g2904229057%_ _%$%g2904329061%_)))))
                            (__tmp31032
                             (let ()
                               (declare (not safe))
                               (_%split-dotted28674%_ _%$%g2870329025%_))))
                       (declare (not safe))
                       (_%$%g2904129110%_ __tmp31032))))
                  (_%__kont3041830419%_
                   (lambda (_%$%g2871928929%_
                            _%$%g2872028931%_
                            _%$%g2872128932%_)
                     (cons (gx#datum->syntax '#f 'apply)
                           (cons (gx#datum->syntax '#f 'call-method)
                                 (cons _%$%g2872028931%_
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'quote)
                                                   (cons _%$%g2872128932%_
                                                         '()))
                                             (cons (cons (gx#datum->syntax
                                                          '#f
                                                          '@list)
                                                         (foldr (lambda (_%$%g2895928962%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%g2896028965%_)
                          (cons _%$%g2895928962%_ _%$%g2896028965%_))
                        '()
                        _%$%g2871928929%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '())))))))
                  (_%__kont3042230423%_
                   (lambda (_%$%g2874028831%_
                            _%$%g2874128833%_
                            _%$%g2874228834%_)
                     (cons (gx#datum->syntax '#f 'call-method)
                           (cons _%$%g2874128833%_
                                 (cons (cons (gx#datum->syntax '#f 'quote)
                                             (cons _%$%g2874228834%_ '()))
                                       (foldr (lambda (_%$%g2885528858%_
                                                       _%$%g2885628861%_)
                                                (cons _%$%g2885528858%_
                                                      _%$%g2885628861%_))
                                              '()
                                              _%$%g2874028831%_)))))))
              (let* ((_%__match3052630527%_
                      (lambda (_%$%e2874328773%_
                               _%$%hd2874428777%_
                               _%$%tl2874528780%_
                               _%$%e2874628783%_
                               _%$%hd2874728787%_
                               _%$%tl2874828790%_
                               _%$%e2874928793%_
                               _%$%hd2875028797%_
                               _%$%tl2875128800%_
                               _%__splice3042430425%_
                               _%$%target2875228803%_
                               _%$%tl2875428806%_)
                        (letrec ((_%$%loop2875528809%_
                                  (lambda (_%$%hd2875328813%_
                                           _%$%arg2875928816%_)
                                    (if (gx#stx-pair? _%$%hd2875328813%_)
                                        (let ((_%$%e2875628818%_
                                               (gx#syntax-e
                                                _%$%hd2875328813%_)))
                                          (let ((_%$%lp-tl2875828825%_
                                                 (##cdr _%$%e2875628818%_))
                                                (_%$%lp-hd2875728822%_
                                                 (##car _%$%e2875628818%_)))
                                            (let ((__tmp31033
                                                   (cons _%$%lp-hd2875728822%_
                                                         _%$%arg2875928816%_)))
                                              (declare (not safe))
                                              (_%$%loop2875528809%_
                                               _%$%lp-tl2875828825%_
                                               __tmp31033))))
                                        (let ((_%$%arg2876028828%_
                                               (reverse _%$%arg2875928816%_)))
                                          (let ((_%$%g2874028831%_
                                                 _%$%arg2876028828%_)
                                                (_%$%g2874128833%_
                                                 _%$%hd2875028797%_)
                                                (_%$%g2874228834%_
                                                 _%$%hd2874728787%_))
                                            (if (gx#identifier?
                                                 _%$%g2874228834%_)
                                                (_%__kont3042230423%_
                                                 _%$%g2874028831%_
                                                 _%$%g2874128833%_
                                                 _%$%g2874228834%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g2867928766%_)))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop2875528809%_
                             _%$%target2875228803%_
                             '())))))
                     (_%__match3050030501%_
                      (lambda (_%$%e2872228871%_
                               _%$%hd2872328875%_
                               _%$%tl2872428878%_
                               _%$%e2872528881%_
                               _%$%hd2872628885%_
                               _%$%tl2872728888%_
                               _%$%e2872828891%_
                               _%$%hd2872928895%_
                               _%$%tl2873028898%_
                               _%__splice3042030421%_
                               _%$%target2873128901%_
                               _%$%tl2873328904%_)
                        (letrec ((_%$%loop2873428907%_
                                  (lambda (_%$%hd2873228911%_
                                           _%$%arg2873828914%_)
                                    (if (gx#stx-pair? _%$%hd2873228911%_)
                                        (let ((_%$%e2873528916%_
                                               (gx#syntax-e
                                                _%$%hd2873228911%_)))
                                          (let ((_%$%lp-tl2873728923%_
                                                 (##cdr _%$%e2873528916%_))
                                                (_%$%lp-hd2873628920%_
                                                 (##car _%$%e2873528916%_)))
                                            (let ((__tmp31034
                                                   (cons _%$%lp-hd2873628920%_
                                                         _%$%arg2873828914%_)))
                                              (declare (not safe))
                                              (_%$%loop2873428907%_
                                               _%$%lp-tl2873728923%_
                                               __tmp31034))))
                                        (let ((_%$%arg2873928926%_
                                               (reverse _%$%arg2873828914%_)))
                                          (let ((_%$%g2871928929%_
                                                 _%$%arg2873928926%_)
                                                (_%$%g2872028931%_
                                                 _%$%hd2872928895%_)
                                                (_%$%g2872128932%_
                                                 _%$%hd2872628885%_))
                                            (if (and (gx#identifier?
                                                      _%$%g2872128932%_)
                                                     (gx#stx-ormap
                                                      gx#ellipsis?
                                                      (foldr (lambda (_%$%g2895128954%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g2895228957%_)
                       (cons _%$%g2895128954%_ _%$%g2895228957%_))
                     '()
                     _%$%g2871928929%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont3041830419%_
                                                 _%$%g2871928929%_
                                                 _%$%g2872028931%_
                                                 _%$%g2872128932%_)
                                                (_%__match3052630527%_
                                                 _%$%e2872228871%_
                                                 _%$%hd2872328875%_
                                                 _%$%tl2872428878%_
                                                 _%$%e2872528881%_
                                                 _%$%hd2872628885%_
                                                 _%$%tl2872728888%_
                                                 _%$%e2872828891%_
                                                 _%$%hd2872928895%_
                                                 _%$%tl2873028898%_
                                                 _%__splice3042030421%_
                                                 _%$%target2873128901%_
                                                 _%$%tl2873328904%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop2873428907%_
                             _%$%target2873128901%_
                             '())))))
                     (_%__match3048630487%_
                      (lambda (_%$%e2872228871%_
                               _%$%hd2872328875%_
                               _%$%tl2872428878%_
                               _%$%e2872528881%_
                               _%$%hd2872628885%_
                               _%$%tl2872728888%_)
                        (if (gx#stx-pair? _%$%tl2872728888%_)
                            (let ((_%$%e2872828891%_
                                   (gx#syntax-e _%$%tl2872728888%_)))
                              (let ((_%$%tl2873028898%_
                                     (##cdr _%$%e2872828891%_))
                                    (_%$%hd2872928895%_
                                     (##car _%$%e2872828891%_)))
                                (if (gx#stx-pair/null? _%$%tl2873028898%_)
                                    (let ((_%__splice3042030421%_
                                           (gx#syntax-split-splice->vector
                                            _%$%tl2873028898%_
                                            '0)))
                                      (let ((_%$%tl2873328904%_
                                             (##vector-ref
                                              _%__splice3042030421%_
                                              '1))
                                            (_%$%target2873128901%_
                                             (##vector-ref
                                              _%__splice3042030421%_
                                              '0)))
                                        (if (gx#stx-null? _%$%tl2873328904%_)
                                            (_%__match3050030501%_
                                             _%$%e2872228871%_
                                             _%$%hd2872328875%_
                                             _%$%tl2872428878%_
                                             _%$%e2872528881%_
                                             _%$%hd2872628885%_
                                             _%$%tl2872728888%_
                                             _%$%e2872828891%_
                                             _%$%hd2872928895%_
                                             _%$%tl2873028898%_
                                             _%__splice3042030421%_
                                             _%$%target2873128901%_
                                             _%$%tl2873328904%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2867928766%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g2867928766%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g2867928766%_)))))
                     (_%__match3047430475%_
                      (lambda (_%$%e2870428975%_
                               _%$%hd2870528979%_
                               _%$%tl2870628982%_
                               _%$%e2870728985%_
                               _%$%hd2870828989%_
                               _%$%tl2870928992%_
                               _%__splice3041630417%_
                               _%$%target2871028995%_
                               _%$%tl2871228998%_)
                        (letrec ((_%$%loop2871329001%_
                                  (lambda (_%$%hd2871129005%_
                                           _%$%arg2871729008%_)
                                    (if (gx#stx-pair? _%$%hd2871129005%_)
                                        (let ((_%$%e2871429010%_
                                               (gx#syntax-e
                                                _%$%hd2871129005%_)))
                                          (let ((_%$%lp-tl2871629017%_
                                                 (##cdr _%$%e2871429010%_))
                                                (_%$%lp-hd2871529014%_
                                                 (##car _%$%e2871429010%_)))
                                            (let ((__tmp31035
                                                   (cons _%$%lp-hd2871529014%_
                                                         _%$%arg2871729008%_)))
                                              (declare (not safe))
                                              (_%$%loop2871329001%_
                                               _%$%lp-tl2871629017%_
                                               __tmp31035))))
                                        (let ((_%$%arg2871829020%_
                                               (reverse _%$%arg2871729008%_)))
                                          (let ((_%$%g2870229023%_
                                                 _%$%arg2871829020%_)
                                                (_%$%g2870329025%_
                                                 _%$%hd2870828989%_))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (_%dotted-identifier?28672%_
                                                   _%$%g2870329025%_))
                                                (_%__kont3041430415%_
                                                 _%$%g2870229023%_
                                                 _%$%g2870329025%_)
                                                (_%__match3048630487%_
                                                 _%$%e2870428975%_
                                                 _%$%hd2870528979%_
                                                 _%$%tl2870628982%_
                                                 _%$%e2870728985%_
                                                 _%$%hd2870828989%_
                                                 _%$%tl2870928992%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop2871329001%_
                             _%$%target2871028995%_
                             '())))))
                     (_%__match3047230473%_
                      (lambda (_%$%e2870428975%_
                               _%$%hd2870528979%_
                               _%$%tl2870628982%_
                               _%$%e2870728985%_
                               _%$%hd2870828989%_
                               _%$%tl2870928992%_
                               _%__splice3041630417%_
                               _%$%target2871028995%_
                               _%$%tl2871228998%_)
                        (if (gx#stx-null? _%$%tl2871228998%_)
                            (_%__match3047430475%_
                             _%$%e2870428975%_
                             _%$%hd2870528979%_
                             _%$%tl2870628982%_
                             _%$%e2870728985%_
                             _%$%hd2870828989%_
                             _%$%tl2870928992%_
                             _%__splice3041630417%_
                             _%$%target2871028995%_
                             _%$%tl2871228998%_)
                            (_%__match3048630487%_
                             _%$%e2870428975%_
                             _%$%hd2870528979%_
                             _%$%tl2870628982%_
                             _%$%e2870728985%_
                             _%$%hd2870828989%_
                             _%$%tl2870928992%_))))
                     (_%__match3045430455%_
                      (lambda (_%$%e2868429121%_
                               _%$%hd2868529125%_
                               _%$%tl2868629128%_
                               _%$%e2868729131%_
                               _%$%hd2868829135%_
                               _%$%tl2868929138%_
                               _%__splice3041230413%_
                               _%$%target2869029141%_
                               _%$%tl2869229144%_
                               _%$%e2869929147%_
                               _%$%hd2870029151%_
                               _%$%tl2870129154%_)
                        (letrec ((_%$%loop2869329157%_
                                  (lambda (_%$%hd2869129161%_
                                           _%$%arg2869729164%_)
                                    (if (gx#stx-pair? _%$%hd2869129161%_)
                                        (let ((_%$%e2869429166%_
                                               (gx#syntax-e
                                                _%$%hd2869129161%_)))
                                          (let ((_%$%lp-tl2869629173%_
                                                 (##cdr _%$%e2869429166%_))
                                                (_%$%lp-hd2869529170%_
                                                 (##car _%$%e2869429166%_)))
                                            (let ((__tmp31036
                                                   (cons _%$%lp-hd2869529170%_
                                                         _%$%arg2869729164%_)))
                                              (declare (not safe))
                                              (_%$%loop2869329157%_
                                               _%$%lp-tl2869629173%_
                                               __tmp31036))))
                                        (let ((_%$%arg2869829176%_
                                               (reverse _%$%arg2869729164%_)))
                                          (let ((_%$%g2868129179%_
                                                 _%$%hd2870029151%_)
                                                (_%$%g2868229181%_
                                                 _%$%arg2869829176%_)
                                                (_%$%g2868329182%_
                                                 _%$%hd2868829135%_))
                                            (if (and (let ()
                                                       (declare (not safe))
                                                       (_%dotted-identifier?28672%_
                                                        _%$%g2868329182%_))
                                                     (gx#stx-ormap
                                                      gx#ellipsis?
                                                      (foldr (lambda (_%$%g2920129204%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g2920229207%_)
                       (cons _%$%g2920129204%_ _%$%g2920229207%_))
                     '()
                     _%$%g2868229181%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont3041030411%_
                                                 _%$%g2868129179%_
                                                 _%$%g2868229181%_
                                                 _%$%g2868329182%_)
                                                (let ((_%__splice3041630417%_
                                                       (gx#syntax-split-splice->vector
                                                        _%$%tl2868929138%_
                                                        '0)))
                                                  (let ((_%$%tl2871228998%_
                                                         (##vector-ref
                                                          _%__splice3041630417%_
                                                          '1))
                                                        (_%$%target2871028995%_
                                                         (##vector-ref
                                                          _%__splice3041630417%_
                                                          '0)))
                                                    (_%__match3047230473%_
                                                     _%$%e2868429121%_
                                                     _%$%hd2868529125%_
                                                     _%$%tl2868629128%_
                                                     _%$%e2868729131%_
                                                     _%$%hd2868829135%_
                                                     _%$%tl2868929138%_
                                                     _%__splice3041630417%_
                                                     _%$%target2871028995%_
                                                     _%$%tl2871228998%_))))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop2869329157%_
                             _%$%target2869029141%_
                             '()))))))
                (if (gx#stx-pair? _%__stx3040730409%_)
                    (let ((_%$%e2868429121%_
                           (gx#syntax-e _%__stx3040730409%_)))
                      (let ((_%$%tl2868629128%_ (##cdr _%$%e2868429121%_))
                            (_%$%hd2868529125%_ (##car _%$%e2868429121%_)))
                        (if (gx#stx-pair? _%$%tl2868629128%_)
                            (let ((_%$%e2868729131%_
                                   (gx#syntax-e _%$%tl2868629128%_)))
                              (let ((_%$%tl2868929138%_
                                     (##cdr _%$%e2868729131%_))
                                    (_%$%hd2868829135%_
                                     (##car _%$%e2868729131%_)))
                                (if (gx#stx-pair/null? _%$%tl2868929138%_)
                                    (if (fx>= (gx#stx-length
                                               _%$%tl2868929138%_)
                                              '1)
                                        (let ((_%__splice3041230413%_
                                               (gx#syntax-split-splice->vector
                                                _%$%tl2868929138%_
                                                '1)))
                                          (let ((_%$%tl2869229144%_
                                                 (##vector-ref
                                                  _%__splice3041230413%_
                                                  '1))
                                                (_%$%target2869029141%_
                                                 (##vector-ref
                                                  _%__splice3041230413%_
                                                  '0)))
                                            (if (gx#stx-pair?
                                                 _%$%tl2869229144%_)
                                                (let ((_%$%e2869929147%_
                                                       (gx#syntax-e
                                                        _%$%tl2869229144%_)))
                                                  (let ((_%$%tl2870129154%_
                                                         (##cdr _%$%e2869929147%_))
                                                        (_%$%hd2870029151%_
                                                         (##car _%$%e2869929147%_)))
                                                    (if (gx#stx-null?
                                                         _%$%tl2870129154%_)
                                                        (_%__match3045430455%_
                                                         _%$%e2868429121%_
                                                         _%$%hd2868529125%_
                                                         _%$%tl2868629128%_
                                                         _%$%e2868729131%_
                                                         _%$%hd2868829135%_
                                                         _%$%tl2868929138%_
                                                         _%__splice3041230413%_
                                                         _%$%target2869029141%_
                                                         _%$%tl2869229144%_
                                                         _%$%e2869929147%_
                                                         _%$%hd2870029151%_
                                                         _%$%tl2870129154%_)
                                                        (let ((_%__splice3041630417%_
                                                               (gx#syntax-split-splice->vector
                                                                _%$%tl2868929138%_
                                                                '0)))
                                                          (let ((_%$%tl2871228998%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##vector-ref _%__splice3041630417%_ '1))
                        (_%$%target2871028995%_
                         (##vector-ref _%__splice3041630417%_ '0)))
                    (_%__match3047230473%_
                     _%$%e2868429121%_
                     _%$%hd2868529125%_
                     _%$%tl2868629128%_
                     _%$%e2868729131%_
                     _%$%hd2868829135%_
                     _%$%tl2868929138%_
                     _%__splice3041630417%_
                     _%$%target2871028995%_
                     _%$%tl2871228998%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%__splice3041630417%_
                                                       (gx#syntax-split-splice->vector
                                                        _%$%tl2868929138%_
                                                        '0)))
                                                  (let ((_%$%tl2871228998%_
                                                         (##vector-ref
                                                          _%__splice3041630417%_
                                                          '1))
                                                        (_%$%target2871028995%_
                                                         (##vector-ref
                                                          _%__splice3041630417%_
                                                          '0)))
                                                    (_%__match3047230473%_
                                                     _%$%e2868429121%_
                                                     _%$%hd2868529125%_
                                                     _%$%tl2868629128%_
                                                     _%$%e2868729131%_
                                                     _%$%hd2868829135%_
                                                     _%$%tl2868929138%_
                                                     _%__splice3041630417%_
                                                     _%$%target2871028995%_
                                                     _%$%tl2871228998%_))))))
                                        (let ((_%__splice3041630417%_
                                               (gx#syntax-split-splice->vector
                                                _%$%tl2868929138%_
                                                '0)))
                                          (let ((_%$%tl2871228998%_
                                                 (##vector-ref
                                                  _%__splice3041630417%_
                                                  '1))
                                                (_%$%target2871028995%_
                                                 (##vector-ref
                                                  _%__splice3041630417%_
                                                  '0)))
                                            (_%__match3047230473%_
                                             _%$%e2868429121%_
                                             _%$%hd2868529125%_
                                             _%$%tl2868629128%_
                                             _%$%e2868729131%_
                                             _%$%hd2868829135%_
                                             _%$%tl2868929138%_
                                             _%__splice3041630417%_
                                             _%$%target2871028995%_
                                             _%$%tl2871228998%_))))
                                    (_%__match3048630487%_
                                     _%$%e2868429121%_
                                     _%$%hd2868529125%_
                                     _%$%tl2868629128%_
                                     _%$%e2868729131%_
                                     _%$%hd2868829135%_
                                     _%$%tl2868929138%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%g2867928766%_)))))
                    (let () (declare (not safe)) (_%$%g2867928766%_)))))))))
    (define |gerbil/core/mop~MOP-4[:0:]#@|
      (lambda (_%$stx29310%_)
        (let* ((_%__stx3052930531%_ _%$stx29310%_)
               (_%$%g2931529355%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx3052930531%_))))
          (let ((_%__kont3053230533%_
                 (lambda (_%$%g2931729491%_ _%$%g2931829493%_)
                   (cons (gx#datum->syntax '#f 'slot-ref)
                         (cons _%$%g2931829493%_
                               (cons (cons (gx#datum->syntax '#f 'quote)
                                           (cons _%$%g2931729491%_ '()))
                                     '())))))
                (_%__kont3053430535%_
                 (lambda (_%$%g2932829420%_
                          _%$%g2932929422%_
                          _%$%g2933029423%_
                          _%$%g2933129424%_)
                   (cons _%$%g2933129424%_
                         (cons (cons _%$%g2933129424%_
                                     (cons _%$%g2933029423%_
                                           (cons _%$%g2932929422%_ '())))
                               (foldr (lambda (_%$%g2944529448%_
                                               _%$%g2944629451%_)
                                        (cons _%$%g2944529448%_
                                              _%$%g2944629451%_))
                                      '()
                                      _%$%g2932829420%_))))))
            (let* ((_%__match3058430585%_
                    (lambda (_%$%e2933229362%_
                             _%$%hd2933329366%_
                             _%$%tl2933429369%_
                             _%$%e2933529372%_
                             _%$%hd2933629376%_
                             _%$%tl2933729379%_
                             _%$%e2933829382%_
                             _%$%hd2933929386%_
                             _%$%tl2934029389%_
                             _%__splice3053630537%_
                             _%$%target2934129392%_
                             _%$%tl2934329395%_)
                      (letrec ((_%$%loop2934429398%_
                                (lambda (_%$%hd2934229402%_
                                         _%$%rest2934829405%_)
                                  (if (gx#stx-pair? _%$%hd2934229402%_)
                                      (let ((_%$%e2934529407%_
                                             (gx#syntax-e _%$%hd2934229402%_)))
                                        (let ((_%$%lp-tl2934729414%_
                                               (##cdr _%$%e2934529407%_))
                                              (_%$%lp-hd2934629411%_
                                               (##car _%$%e2934529407%_)))
                                          (let ((__tmp31037
                                                 (cons _%$%lp-hd2934629411%_
                                                       _%$%rest2934829405%_)))
                                            (declare (not safe))
                                            (_%$%loop2934429398%_
                                             _%$%lp-tl2934729414%_
                                             __tmp31037))))
                                      (let ((_%$%rest2934929417%_
                                             (reverse _%$%rest2934829405%_)))
                                        (_%__kont3053430535%_
                                         _%$%rest2934929417%_
                                         _%$%hd2933929386%_
                                         _%$%hd2933629376%_
                                         _%$%hd2933329366%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop2934429398%_ _%$%target2934129392%_ '())))))
                   (_%__match3057630577%_
                    (lambda (_%$%e2933229362%_
                             _%$%hd2933329366%_
                             _%$%tl2933429369%_
                             _%$%e2933529372%_
                             _%$%hd2933629376%_
                             _%$%tl2933729379%_
                             _%$%e2933829382%_
                             _%$%hd2933929386%_
                             _%$%tl2934029389%_)
                      (if (gx#stx-pair/null? _%$%tl2934029389%_)
                          (let ((_%__splice3053630537%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl2934029389%_
                                  '0)))
                            (let ((_%$%tl2934329395%_
                                   (##vector-ref _%__splice3053630537%_ '1))
                                  (_%$%target2934129392%_
                                   (##vector-ref _%__splice3053630537%_ '0)))
                              (if (gx#stx-null? _%$%tl2934329395%_)
                                  (_%__match3058430585%_
                                   _%$%e2933229362%_
                                   _%$%hd2933329366%_
                                   _%$%tl2933429369%_
                                   _%$%e2933529372%_
                                   _%$%hd2933629376%_
                                   _%$%tl2933729379%_
                                   _%$%e2933829382%_
                                   _%$%hd2933929386%_
                                   _%$%tl2934029389%_
                                   _%__splice3053630537%_
                                   _%$%target2934129392%_
                                   _%$%tl2934329395%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2931529355%_)))))
                          (let () (declare (not safe)) (_%$%g2931529355%_)))))
                   (_%__match3055830559%_
                    (lambda (_%$%e2931929461%_
                             _%$%hd2932029465%_
                             _%$%tl2932129468%_
                             _%$%e2932229471%_
                             _%$%hd2932329475%_
                             _%$%tl2932429478%_
                             _%$%e2932529481%_
                             _%$%hd2932629485%_
                             _%$%tl2932729488%_)
                      (let ((_%$%g2931729491%_ _%$%hd2932629485%_)
                            (_%$%g2931829493%_ _%$%hd2932329475%_))
                        (if (gx#identifier? _%$%g2931729491%_)
                            (_%__kont3053230533%_
                             _%$%g2931729491%_
                             _%$%g2931829493%_)
                            (_%__match3057630577%_
                             _%$%e2931929461%_
                             _%$%hd2932029465%_
                             _%$%tl2932129468%_
                             _%$%e2932229471%_
                             _%$%hd2932329475%_
                             _%$%tl2932429478%_
                             _%$%e2932529481%_
                             _%$%hd2932629485%_
                             _%$%tl2932729488%_))))))
              (if (gx#stx-pair? _%__stx3052930531%_)
                  (let ((_%$%e2931929461%_ (gx#syntax-e _%__stx3052930531%_)))
                    (let ((_%$%tl2932129468%_ (##cdr _%$%e2931929461%_))
                          (_%$%hd2932029465%_ (##car _%$%e2931929461%_)))
                      (if (gx#stx-pair? _%$%tl2932129468%_)
                          (let ((_%$%e2932229471%_
                                 (gx#syntax-e _%$%tl2932129468%_)))
                            (let ((_%$%tl2932429478%_
                                   (##cdr _%$%e2932229471%_))
                                  (_%$%hd2932329475%_
                                   (##car _%$%e2932229471%_)))
                              (if (gx#stx-pair? _%$%tl2932429478%_)
                                  (let ((_%$%e2932529481%_
                                         (gx#syntax-e _%$%tl2932429478%_)))
                                    (let ((_%$%tl2932729488%_
                                           (##cdr _%$%e2932529481%_))
                                          (_%$%hd2932629485%_
                                           (##car _%$%e2932529481%_)))
                                      (if (gx#stx-null? _%$%tl2932729488%_)
                                          (_%__match3055830559%_
                                           _%$%e2931929461%_
                                           _%$%hd2932029465%_
                                           _%$%tl2932129468%_
                                           _%$%e2932229471%_
                                           _%$%hd2932329475%_
                                           _%$%tl2932429478%_
                                           _%$%e2932529481%_
                                           _%$%hd2932629485%_
                                           _%$%tl2932729488%_)
                                          (_%__match3057630577%_
                                           _%$%e2931929461%_
                                           _%$%hd2932029465%_
                                           _%$%tl2932129468%_
                                           _%$%e2932229471%_
                                           _%$%hd2932329475%_
                                           _%$%tl2932429478%_
                                           _%$%e2932529481%_
                                           _%$%hd2932629485%_
                                           _%$%tl2932729488%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2931529355%_)))))
                          (let () (declare (not safe)) (_%$%g2931529355%_)))))
                  (let () (declare (not safe)) (_%$%g2931529355%_))))))))
    (define |gerbil/core/mop~MOP-4[:0:]#@-set!|
      (lambda (_%$stx29513%_)
        (let* ((_%__stx3058730589%_ _%$stx29513%_)
               (_%$%g2951829570%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx3058730589%_))))
          (let ((_%__kont3059030591%_
                 (lambda (_%$%g2952029744%_
                          _%$%g2952129746%_
                          _%$%g2952229747%_)
                   (cons (gx#datum->syntax '#f 'slot-set!)
                         (cons _%$%g2952229747%_
                               (cons (cons (gx#datum->syntax '#f 'quote)
                                           (cons _%$%g2952129746%_ '()))
                                     (cons _%$%g2952029744%_ '()))))))
                (_%__kont3059230593%_
                 (lambda (_%$%g2953529655%_
                          _%$%g2953629657%_
                          _%$%g2953729658%_
                          _%$%g2953829659%_
                          _%$%g2953929660%_
                          _%$%g2954029661%_)
                   (cons _%$%g2954029661%_
                         (cons (cons (gx#datum->syntax '#f '@)
                                     (cons _%$%g2953929660%_
                                           (cons _%$%g2953829659%_
                                                 (foldr (lambda (_%$%g2968829691%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g2968929694%_)
                  (cons _%$%g2968829691%_ _%$%g2968929694%_))
                '()
                _%$%g2953729658%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               (cons _%$%g2953629657%_
                                     (cons _%$%g2953529655%_ '())))))))
            (let* ((_%__match3066230663%_
                    (lambda (_%$%e2954129577%_
                             _%$%hd2954229581%_
                             _%$%tl2954329584%_
                             _%$%e2954429587%_
                             _%$%hd2954529591%_
                             _%$%tl2954629594%_
                             _%$%e2954729597%_
                             _%$%hd2954829601%_
                             _%$%tl2954929604%_
                             _%__splice3059430595%_
                             _%$%target2955029607%_
                             _%$%tl2955229610%_
                             _%$%e2955929613%_
                             _%$%hd2956029617%_
                             _%$%tl2956129620%_
                             _%$%e2956229623%_
                             _%$%hd2956329627%_
                             _%$%tl2956429630%_)
                      (letrec ((_%$%loop2955329633%_
                                (lambda (_%$%hd2955129637%_
                                         _%$%path2955729640%_)
                                  (if (gx#stx-pair? _%$%hd2955129637%_)
                                      (let ((_%$%e2955429642%_
                                             (gx#syntax-e _%$%hd2955129637%_)))
                                        (let ((_%$%lp-tl2955629649%_
                                               (##cdr _%$%e2955429642%_))
                                              (_%$%lp-hd2955529646%_
                                               (##car _%$%e2955429642%_)))
                                          (let ((__tmp31038
                                                 (cons _%$%lp-hd2955529646%_
                                                       _%$%path2955729640%_)))
                                            (declare (not safe))
                                            (_%$%loop2955329633%_
                                             _%$%lp-tl2955629649%_
                                             __tmp31038))))
                                      (let ((_%$%path2955829652%_
                                             (reverse _%$%path2955729640%_)))
                                        (_%__kont3059230593%_
                                         _%$%hd2956329627%_
                                         _%$%hd2956029617%_
                                         _%$%path2955829652%_
                                         _%$%hd2954829601%_
                                         _%$%hd2954529591%_
                                         _%$%hd2954229581%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop2955329633%_ _%$%target2955029607%_ '())))))
                   (_%__match3064030641%_
                    (lambda (_%$%e2954129577%_
                             _%$%hd2954229581%_
                             _%$%tl2954329584%_
                             _%$%e2954429587%_
                             _%$%hd2954529591%_
                             _%$%tl2954629594%_
                             _%$%e2954729597%_
                             _%$%hd2954829601%_
                             _%$%tl2954929604%_)
                      (if (gx#stx-pair/null? _%$%tl2954929604%_)
                          (if (fx>= (gx#stx-length _%$%tl2954929604%_) '2)
                              (let ((_%__splice3059430595%_
                                     (gx#syntax-split-splice->vector
                                      _%$%tl2954929604%_
                                      '2)))
                                (let ((_%$%tl2955229610%_
                                       (##vector-ref
                                        _%__splice3059430595%_
                                        '1))
                                      (_%$%target2955029607%_
                                       (##vector-ref
                                        _%__splice3059430595%_
                                        '0)))
                                  (if (gx#stx-pair? _%$%tl2955229610%_)
                                      (let ((_%$%e2955929613%_
                                             (gx#syntax-e _%$%tl2955229610%_)))
                                        (let ((_%$%tl2956129620%_
                                               (##cdr _%$%e2955929613%_))
                                              (_%$%hd2956029617%_
                                               (##car _%$%e2955929613%_)))
                                          (if (gx#stx-pair? _%$%tl2956129620%_)
                                              (let ((_%$%e2956229623%_
                                                     (gx#syntax-e
                                                      _%$%tl2956129620%_)))
                                                (let ((_%$%tl2956429630%_
                                                       (##cdr _%$%e2956229623%_))
                                                      (_%$%hd2956329627%_
                                                       (##car _%$%e2956229623%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl2956429630%_)
                                                      (_%__match3066230663%_
                                                       _%$%e2954129577%_
                                                       _%$%hd2954229581%_
                                                       _%$%tl2954329584%_
                                                       _%$%e2954429587%_
                                                       _%$%hd2954529591%_
                                                       _%$%tl2954629594%_
                                                       _%$%e2954729597%_
                                                       _%$%hd2954829601%_
                                                       _%$%tl2954929604%_
                                                       _%__splice3059430595%_
                                                       _%$%target2955029607%_
                                                       _%$%tl2955229610%_
                                                       _%$%e2955929613%_
                                                       _%$%hd2956029617%_
                                                       _%$%tl2956129620%_
                                                       _%$%e2956229623%_
                                                       _%$%hd2956329627%_
                                                       _%$%tl2956429630%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%g2951829570%_)))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g2951829570%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g2951829570%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g2951829570%_)))
                          (let () (declare (not safe)) (_%$%g2951829570%_)))))
                   (_%__match3062230623%_
                    (lambda (_%$%e2952329704%_
                             _%$%hd2952429708%_
                             _%$%tl2952529711%_
                             _%$%e2952629714%_
                             _%$%hd2952729718%_
                             _%$%tl2952829721%_
                             _%$%e2952929724%_
                             _%$%hd2953029728%_
                             _%$%tl2953129731%_
                             _%$%e2953229734%_
                             _%$%hd2953329738%_
                             _%$%tl2953429741%_)
                      (let ((_%$%g2952029744%_ _%$%hd2953329738%_)
                            (_%$%g2952129746%_ _%$%hd2953029728%_)
                            (_%$%g2952229747%_ _%$%hd2952729718%_))
                        (if (gx#identifier? _%$%g2952129746%_)
                            (_%__kont3059030591%_
                             _%$%g2952029744%_
                             _%$%g2952129746%_
                             _%$%g2952229747%_)
                            (_%__match3064030641%_
                             _%$%e2952329704%_
                             _%$%hd2952429708%_
                             _%$%tl2952529711%_
                             _%$%e2952629714%_
                             _%$%hd2952729718%_
                             _%$%tl2952829721%_
                             _%$%e2952929724%_
                             _%$%hd2953029728%_
                             _%$%tl2953129731%_))))))
              (if (gx#stx-pair? _%__stx3058730589%_)
                  (let ((_%$%e2952329704%_ (gx#syntax-e _%__stx3058730589%_)))
                    (let ((_%$%tl2952529711%_ (##cdr _%$%e2952329704%_))
                          (_%$%hd2952429708%_ (##car _%$%e2952329704%_)))
                      (if (gx#stx-pair? _%$%tl2952529711%_)
                          (let ((_%$%e2952629714%_
                                 (gx#syntax-e _%$%tl2952529711%_)))
                            (let ((_%$%tl2952829721%_
                                   (##cdr _%$%e2952629714%_))
                                  (_%$%hd2952729718%_
                                   (##car _%$%e2952629714%_)))
                              (if (gx#stx-pair? _%$%tl2952829721%_)
                                  (let ((_%$%e2952929724%_
                                         (gx#syntax-e _%$%tl2952829721%_)))
                                    (let ((_%$%tl2953129731%_
                                           (##cdr _%$%e2952929724%_))
                                          (_%$%hd2953029728%_
                                           (##car _%$%e2952929724%_)))
                                      (if (gx#stx-pair? _%$%tl2953129731%_)
                                          (let ((_%$%e2953229734%_
                                                 (gx#syntax-e
                                                  _%$%tl2953129731%_)))
                                            (let ((_%$%tl2953429741%_
                                                   (##cdr _%$%e2953229734%_))
                                                  (_%$%hd2953329738%_
                                                   (##car _%$%e2953229734%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl2953429741%_)
                                                  (_%__match3062230623%_
                                                   _%$%e2952329704%_
                                                   _%$%hd2952429708%_
                                                   _%$%tl2952529711%_
                                                   _%$%e2952629714%_
                                                   _%$%hd2952729718%_
                                                   _%$%tl2952829721%_
                                                   _%$%e2952929724%_
                                                   _%$%hd2953029728%_
                                                   _%$%tl2953129731%_
                                                   _%$%e2953229734%_
                                                   _%$%hd2953329738%_
                                                   _%$%tl2953429741%_)
                                                  (_%__match3064030641%_
                                                   _%$%e2952329704%_
                                                   _%$%hd2952429708%_
                                                   _%$%tl2952529711%_
                                                   _%$%e2952629714%_
                                                   _%$%hd2952729718%_
                                                   _%$%tl2952829721%_
                                                   _%$%e2952929724%_
                                                   _%$%hd2953029728%_
                                                   _%$%tl2953129731%_))))
                                          (_%__match3064030641%_
                                           _%$%e2952329704%_
                                           _%$%hd2952429708%_
                                           _%$%tl2952529711%_
                                           _%$%e2952629714%_
                                           _%$%hd2952729718%_
                                           _%$%tl2952829721%_
                                           _%$%e2952929724%_
                                           _%$%hd2953029728%_
                                           _%$%tl2953129731%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2951829570%_)))))
                          (let () (declare (not safe)) (_%$%g2951829570%_)))))
                  (let () (declare (not safe)) (_%$%g2951829570%_))))))))))
