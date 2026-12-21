(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/mop~MOP-4[1]#_g31020_|
    (##structure
     gx#syntax-quote::t
     '@method
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gerbil/core/mop~MOP-4[1]#typedef-body?|
      (lambda (_%stx28058%_)
        (letrec ((_%body-opt?28061%_
                  (lambda (_%key28064%_)
                    (memq (gx#stx-e _%key28064%_)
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
          (gx#stx-plist? _%stx28058%_ _%body-opt?28061%_))))
    (define |gerbil/core/mop~MOP-4[1]#generate-defclass|
      (lambda (_%stx25834%_
               _%id25836%_
               _%super-ref25837%_
               _%slots25838%_
               _%body25839%_)
        (letrec ((_%wrap25841%_
                  (lambda (_%e-stx28055%_)
                    (gx#stx-wrap-source
                     _%e-stx28055%_
                     (gx#stx-source _%stx25834%_))))
                 (_%make-id25843%_
                  (lambda _%args28052%_
                    (apply gx#stx-identifier _%id25836%_ _%args28052%_)))
                 (_%get-mixin-slots25844%_
                  (lambda (_%super28022%_ _%slots28024%_)
                    (letrec* ((_%tab28026%_ (make-hash-table-eq))
                              (_%dedup28028%_
                               (lambda (_%mixins28039%_)
                                 (let _%lp28042%_ ((_%rest28045%_
                                                    _%mixins28039%_)
                                                   (_%r28047%_ '()))
                                   (if (pair? _%rest28045%_)
                                       (let ((_%slot28049%_
                                              (##car _%rest28045%_)))
                                         (if (hash-get
                                              _%tab28026%_
                                              _%slot28049%_)
                                             (let ((__tmp30947
                                                    (##cdr _%rest28045%_)))
                                               (declare (not safe))
                                               (_%lp28042%_
                                                __tmp30947
                                                _%r28047%_))
                                             (begin
                                               (hash-put!
                                                _%tab28026%_
                                                _%slot28049%_
                                                '#t)
                                               (let ((__tmp30949
                                                      (##cdr _%rest28045%_))
                                                     (__tmp30948
                                                      (cons _%slot28049%_
                                                            _%r28047%_)))
                                                 (declare (not safe))
                                                 (_%lp28042%_
                                                  __tmp30949
                                                  __tmp30948)))))
                                       (reverse _%r28047%_))))))
                      (gx#stx-for-each
                       (lambda (_%slot28030%_)
                         (hash-put! _%tab28026%_ (gx#stx-e _%slot28030%_) '#t))
                       _%slots28024%_)
                      (if _%super28022%_
                          (if (gx#identifier? _%super28022%_)
                              (let ((__tmp30950
                                     (let ()
                                       (declare (not safe))
                                       (_%get-mixin-slots-r25845%_
                                        _%super28022%_))))
                                (declare (not safe))
                                (_%dedup28028%_ __tmp30950))
                              (let ((__tmp30951
                                     (concatenate
                                      (map _%get-mixin-slots-r25845%_
                                           _%super28022%_))))
                                (declare (not safe))
                                (_%dedup28028%_ __tmp30951)))
                          '()))))
                 (_%get-mixin-slots-r25845%_
                  (lambda (_%type-id28016%_)
                    (let ((_%info28019%_
                           (gx#syntax-local-value _%type-id28016%_)))
                      (append (let ((__obj30676 _%info28019%_))
                                (if (##structure-direct-instance-of?
                                     __obj30676
                                     'gerbil/core#class-type-info::t)
                                    (##unchecked-structure-ref
                                     __obj30676
                                     '7
                                     '#f
                                     '#f)
                                    (class-slot-ref
                                     gerbil/core/mop~MOP-2#class-type-info::t
                                     __obj30676
                                     'slots)))
                              (concatenate
                               (map _%get-mixin-slots-r25845%_
                                    (let ((__obj30677 _%info28019%_))
                                      (if (##structure-direct-instance-of?
                                           __obj30677
                                           'gerbil/core#class-type-info::t)
                                          (##unchecked-structure-ref
                                           __obj30677
                                           '6
                                           '#f
                                           '#f)
                                          (class-slot-ref
                                           gerbil/core/mop~MOP-2#class-type-info::t
                                           __obj30677
                                           'super))))))))))
          (gx#check-duplicate-identifiers _%slots25838%_ _%stx25834%_)
          (let* ((_%name25847%_ (symbol->string (gx#stx-e _%id25836%_)))
                 (_%super25850%_
                  (map gx#syntax-local-value _%super-ref25837%_))
                 (_%struct?25853%_ (gx#stx-getq 'struct: _%body25839%_))
                 (_%$%g2585625864%_
                  (lambda (_%$%g2585725860%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g2585725860%_)))
                 (_%$%g2585528012%_
                  (lambda (_%$%g2585725868%_)
                    (let* ((_%$%g2588725895%_
                            (lambda (_%$%g2588825891%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2588825891%_)))
                           (_%$%g2588628008%_
                            (lambda (_%$%g2588825899%_)
                              (let* ((_%$%g2591525923%_
                                      (lambda (_%$%g2591625919%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g2591625919%_)))
                                     (_%$%g2591428004%_
                                      (lambda (_%$%g2591625927%_)
                                        (let* ((_%$%g2594325951%_
                                                (lambda (_%$%g2594425947%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; invalid match target"
                                                   _%$%g2594425947%_)))
                                               (_%$%g2594228000%_
                                                (lambda (_%$%g2594425955%_)
                                                  (let* ((_%$%g2597125979%_
                                                          (lambda (_%$%g2597225975%_)
                                                            (gx#raise-syntax-error
                                                             '#f
                                                             '"Bad syntax; invalid match target"
                                                             _%$%g2597225975%_)))
                                                         (_%$%g2597027996%_
                                                          (lambda (_%$%g2597225983%_)
                                                            (let* ((_%$%g2599926016%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g2600026012%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2600026012%_)))
                           (_%$%g2599827992%_
                            (lambda (_%$%g2600026020%_)
                              (if (gx#stx-pair/null? _%$%g2600026020%_)
                                  (let ((_g30952_
                                         (gx#syntax-split-splice
                                          _%$%g2600026020%_
                                          '0)))
                                    (begin
                                      (let ((_g30953_
                                             (if (##values? _g30952_)
                                                 (##values-length _g30952_)
                                                 1)))
                                        (if (not (##fx= _g30953_ 2))
                                            (error "Context expects 2 values"
                                                   _g30953_)))
                                      (let ((_%$%target2600226023%_
                                             (##values-ref _g30952_ 0))
                                            (_%$%tl2600426026%_
                                             (##values-ref _g30952_ 1)))
                                        (if (gx#stx-null? _%$%tl2600426026%_)
                                            (letrec ((_%$%loop2600526029%_
                                                      (lambda (_%$%hd2600326033%_
                                                               _%$%slot2600926036%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2600326033%_)
                                                            (let ((_%$%e2600626038%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2600326033%_)))
                      (let ((_%$%lp-hd2600726042%_ (##car _%$%e2600626038%_))
                            (_%$%lp-tl2600826045%_ (##cdr _%$%e2600626038%_)))
                        (let ((__tmp30954
                               (cons _%$%lp-hd2600726042%_
                                     _%$%slot2600926036%_)))
                          (declare (not safe))
                          (_%$%loop2600526029%_
                           _%$%lp-tl2600826045%_
                           __tmp30954))))
                    (let* ((_%$%slot2601026048%_
                            (reverse _%$%slot2600926036%_))
                           (_%$%g2606826085%_
                            (lambda (_%$%g2606926081%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2606926081%_)))
                           (_%$%g2606727983%_
                            (lambda (_%$%g2606926089%_)
                              (if (gx#stx-pair/null? _%$%g2606926089%_)
                                  (let ((_g30955_
                                         (gx#syntax-split-splice
                                          _%$%g2606926089%_
                                          '0)))
                                    (begin
                                      (let ((_g30956_
                                             (if (##values? _g30955_)
                                                 (##values-length _g30955_)
                                                 1)))
                                        (if (not (##fx= _g30956_ 2))
                                            (error "Context expects 2 values"
                                                   _g30956_)))
                                      (let ((_%$%target2607126092%_
                                             (##values-ref _g30955_ 0))
                                            (_%$%tl2607326095%_
                                             (##values-ref _g30955_ 1)))
                                        (if (gx#stx-null? _%$%tl2607326095%_)
                                            (letrec ((_%$%loop2607426098%_
                                                      (lambda (_%$%hd2607226102%_
                                                               _%$%getf2607826105%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2607226102%_)
                                                            (let ((_%$%e2607526107%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2607226102%_)))
                      (let ((_%$%lp-hd2607626111%_ (##car _%$%e2607526107%_))
                            (_%$%lp-tl2607726114%_ (##cdr _%$%e2607526107%_)))
                        (let ((__tmp30957
                               (cons _%$%lp-hd2607626111%_
                                     _%$%getf2607826105%_)))
                          (declare (not safe))
                          (_%$%loop2607426098%_
                           _%$%lp-tl2607726114%_
                           __tmp30957))))
                    (let* ((_%$%getf2607926117%_
                            (reverse _%$%getf2607826105%_))
                           (_%$%g2613726154%_
                            (lambda (_%$%g2613826150%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2613826150%_)))
                           (_%$%g2613627974%_
                            (lambda (_%$%g2613826158%_)
                              (if (gx#stx-pair/null? _%$%g2613826158%_)
                                  (let ((_g30958_
                                         (gx#syntax-split-splice
                                          _%$%g2613826158%_
                                          '0)))
                                    (begin
                                      (let ((_g30959_
                                             (if (##values? _g30958_)
                                                 (##values-length _g30958_)
                                                 1)))
                                        (if (not (##fx= _g30959_ 2))
                                            (error "Context expects 2 values"
                                                   _g30959_)))
                                      (let ((_%$%target2614026161%_
                                             (##values-ref _g30958_ 0))
                                            (_%$%tl2614226164%_
                                             (##values-ref _g30958_ 1)))
                                        (if (gx#stx-null? _%$%tl2614226164%_)
                                            (letrec ((_%$%loop2614326167%_
                                                      (lambda (_%$%hd2614126171%_
                                                               _%$%setf2614726174%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2614126171%_)
                                                            (let ((_%$%e2614426176%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2614126171%_)))
                      (let ((_%$%lp-hd2614526180%_ (##car _%$%e2614426176%_))
                            (_%$%lp-tl2614626183%_ (##cdr _%$%e2614426176%_)))
                        (let ((__tmp30960
                               (cons _%$%lp-hd2614526180%_
                                     _%$%setf2614726174%_)))
                          (declare (not safe))
                          (_%$%loop2614326167%_
                           _%$%lp-tl2614626183%_
                           __tmp30960))))
                    (let* ((_%$%setf2614826186%_
                            (reverse _%$%setf2614726174%_))
                           (_%mixin-slots26206%_
                            (let ()
                              (declare (not safe))
                              (_%get-mixin-slots25844%_
                               _%super-ref25837%_
                               _%slots25838%_)))
                           (_%$%g2620926226%_
                            (lambda (_%$%g2621026222%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2621026222%_)))
                           (_%$%g2620827970%_
                            (lambda (_%$%g2621026230%_)
                              (if (gx#stx-pair/null? _%$%g2621026230%_)
                                  (let ((_g30961_
                                         (gx#syntax-split-splice
                                          _%$%g2621026230%_
                                          '0)))
                                    (begin
                                      (let ((_g30962_
                                             (if (##values? _g30961_)
                                                 (##values-length _g30961_)
                                                 1)))
                                        (if (not (##fx= _g30962_ 2))
                                            (error "Context expects 2 values"
                                                   _g30962_)))
                                      (let ((_%$%target2621226233%_
                                             (##values-ref _g30961_ 0))
                                            (_%$%tl2621426236%_
                                             (##values-ref _g30961_ 1)))
                                        (if (gx#stx-null? _%$%tl2621426236%_)
                                            (letrec ((_%$%loop2621526239%_
                                                      (lambda (_%$%hd2621326243%_
                                                               _%$%mixin-slot2621926246%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2621326243%_)
                                                            (let ((_%$%e2621626248%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2621326243%_)))
                      (let ((_%$%lp-hd2621726252%_ (##car _%$%e2621626248%_))
                            (_%$%lp-tl2621826255%_ (##cdr _%$%e2621626248%_)))
                        (let ((__tmp30963
                               (cons _%$%lp-hd2621726252%_
                                     _%$%mixin-slot2621926246%_)))
                          (declare (not safe))
                          (_%$%loop2621526239%_
                           _%$%lp-tl2621826255%_
                           __tmp30963))))
                    (let* ((_%$%mixin-slot2622026258%_
                            (reverse _%$%mixin-slot2621926246%_))
                           (_%$%g2627926296%_
                            (lambda (_%$%g2628026292%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2628026292%_)))
                           (_%$%g2627827961%_
                            (lambda (_%$%g2628026300%_)
                              (if (gx#stx-pair/null? _%$%g2628026300%_)
                                  (let ((_g30964_
                                         (gx#syntax-split-splice
                                          _%$%g2628026300%_
                                          '0)))
                                    (begin
                                      (let ((_g30965_
                                             (if (##values? _g30964_)
                                                 (##values-length _g30964_)
                                                 1)))
                                        (if (not (##fx= _g30965_ 2))
                                            (error "Context expects 2 values"
                                                   _g30965_)))
                                      (let ((_%$%target2628226303%_
                                             (##values-ref _g30964_ 0))
                                            (_%$%tl2628426306%_
                                             (##values-ref _g30964_ 1)))
                                        (if (gx#stx-null? _%$%tl2628426306%_)
                                            (letrec ((_%$%loop2628526309%_
                                                      (lambda (_%$%hd2628326313%_
                                                               _%$%mixin-getf2628926316%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2628326313%_)
                                                            (let ((_%$%e2628626318%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2628326313%_)))
                      (let ((_%$%lp-hd2628726322%_ (##car _%$%e2628626318%_))
                            (_%$%lp-tl2628826325%_ (##cdr _%$%e2628626318%_)))
                        (let ((__tmp30966
                               (cons _%$%lp-hd2628726322%_
                                     _%$%mixin-getf2628926316%_)))
                          (declare (not safe))
                          (_%$%loop2628526309%_
                           _%$%lp-tl2628826325%_
                           __tmp30966))))
                    (let* ((_%$%mixin-getf2629026328%_
                            (reverse _%$%mixin-getf2628926316%_))
                           (_%$%g2634826365%_
                            (lambda (_%$%g2634926361%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2634926361%_)))
                           (_%$%g2634727952%_
                            (lambda (_%$%g2634926369%_)
                              (if (gx#stx-pair/null? _%$%g2634926369%_)
                                  (let ((_g30967_
                                         (gx#syntax-split-splice
                                          _%$%g2634926369%_
                                          '0)))
                                    (begin
                                      (let ((_g30968_
                                             (if (##values? _g30967_)
                                                 (##values-length _g30967_)
                                                 1)))
                                        (if (not (##fx= _g30968_ 2))
                                            (error "Context expects 2 values"
                                                   _g30968_)))
                                      (let ((_%$%target2635126372%_
                                             (##values-ref _g30967_ 0))
                                            (_%$%tl2635326375%_
                                             (##values-ref _g30967_ 1)))
                                        (if (gx#stx-null? _%$%tl2635326375%_)
                                            (letrec ((_%$%loop2635426378%_
                                                      (lambda (_%$%hd2635226382%_
                                                               _%$%mixin-setf2635826385%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2635226382%_)
                                                            (let ((_%$%e2635526387%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2635226382%_)))
                      (let ((_%$%lp-hd2635626391%_ (##car _%$%e2635526387%_))
                            (_%$%lp-tl2635726394%_ (##cdr _%$%e2635526387%_)))
                        (let ((__tmp30969
                               (cons _%$%lp-hd2635626391%_
                                     _%$%mixin-setf2635826385%_)))
                          (declare (not safe))
                          (_%$%loop2635426378%_
                           _%$%lp-tl2635726394%_
                           __tmp30969))))
                    (let* ((_%$%mixin-setf2635926397%_
                            (reverse _%$%mixin-setf2635826385%_))
                           (_%$%g2641726434%_
                            (lambda (_%$%g2641826430%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2641826430%_)))
                           (_%$%g2641627935%_
                            (lambda (_%$%g2641826438%_)
                              (if (gx#stx-pair/null? _%$%g2641826438%_)
                                  (let ((_g30970_
                                         (gx#syntax-split-splice
                                          _%$%g2641826438%_
                                          '0)))
                                    (begin
                                      (let ((_g30971_
                                             (if (##values? _g30970_)
                                                 (##values-length _g30970_)
                                                 1)))
                                        (if (not (##fx= _g30971_ 2))
                                            (error "Context expects 2 values"
                                                   _g30971_)))
                                      (let ((_%$%target2642026441%_
                                             (##values-ref _g30970_ 0))
                                            (_%$%tl2642226444%_
                                             (##values-ref _g30970_ 1)))
                                        (if (gx#stx-null? _%$%tl2642226444%_)
                                            (letrec ((_%$%loop2642326447%_
                                                      (lambda (_%$%hd2642126451%_
                                                               _%$%ugetf2642726454%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2642126451%_)
                                                            (let ((_%$%e2642426456%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2642126451%_)))
                      (let ((_%$%lp-hd2642526460%_ (##car _%$%e2642426456%_))
                            (_%$%lp-tl2642626463%_ (##cdr _%$%e2642426456%_)))
                        (let ((__tmp30972
                               (cons _%$%lp-hd2642526460%_
                                     _%$%ugetf2642726454%_)))
                          (declare (not safe))
                          (_%$%loop2642326447%_
                           _%$%lp-tl2642626463%_
                           __tmp30972))))
                    (let* ((_%$%ugetf2642826466%_
                            (reverse _%$%ugetf2642726454%_))
                           (_%$%g2648626503%_
                            (lambda (_%$%g2648726499%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2648726499%_)))
                           (_%$%g2648527918%_
                            (lambda (_%$%g2648726507%_)
                              (if (gx#stx-pair/null? _%$%g2648726507%_)
                                  (let ((_g30973_
                                         (gx#syntax-split-splice
                                          _%$%g2648726507%_
                                          '0)))
                                    (begin
                                      (let ((_g30974_
                                             (if (##values? _g30973_)
                                                 (##values-length _g30973_)
                                                 1)))
                                        (if (not (##fx= _g30974_ 2))
                                            (error "Context expects 2 values"
                                                   _g30974_)))
                                      (let ((_%$%target2648926510%_
                                             (##values-ref _g30973_ 0))
                                            (_%$%tl2649126513%_
                                             (##values-ref _g30973_ 1)))
                                        (if (gx#stx-null? _%$%tl2649126513%_)
                                            (letrec ((_%$%loop2649226516%_
                                                      (lambda (_%$%hd2649026520%_
                                                               _%$%usetf2649626523%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2649026520%_)
                                                            (let ((_%$%e2649326525%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2649026520%_)))
                      (let ((_%$%lp-hd2649426529%_ (##car _%$%e2649326525%_))
                            (_%$%lp-tl2649526532%_ (##cdr _%$%e2649326525%_)))
                        (let ((__tmp30975
                               (cons _%$%lp-hd2649426529%_
                                     _%$%usetf2649626523%_)))
                          (declare (not safe))
                          (_%$%loop2649226516%_
                           _%$%lp-tl2649526532%_
                           __tmp30975))))
                    (let* ((_%$%usetf2649726535%_
                            (reverse _%$%usetf2649626523%_))
                           (_%$%g2655526572%_
                            (lambda (_%$%g2655626568%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2655626568%_)))
                           (_%$%g2655427901%_
                            (lambda (_%$%g2655626576%_)
                              (if (gx#stx-pair/null? _%$%g2655626576%_)
                                  (let ((_g30976_
                                         (gx#syntax-split-splice
                                          _%$%g2655626576%_
                                          '0)))
                                    (begin
                                      (let ((_g30977_
                                             (if (##values? _g30976_)
                                                 (##values-length _g30976_)
                                                 1)))
                                        (if (not (##fx= _g30977_ 2))
                                            (error "Context expects 2 values"
                                                   _g30977_)))
                                      (let ((_%$%target2655826579%_
                                             (##values-ref _g30976_ 0))
                                            (_%$%tl2656026582%_
                                             (##values-ref _g30976_ 1)))
                                        (if (gx#stx-null? _%$%tl2656026582%_)
                                            (letrec ((_%$%loop2656126585%_
                                                      (lambda (_%$%hd2655926589%_
                                                               _%$%mixin-ugetf2656526592%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2655926589%_)
                                                            (let ((_%$%e2656226594%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2655926589%_)))
                      (let ((_%$%lp-hd2656326598%_ (##car _%$%e2656226594%_))
                            (_%$%lp-tl2656426601%_ (##cdr _%$%e2656226594%_)))
                        (let ((__tmp30978
                               (cons _%$%lp-hd2656326598%_
                                     _%$%mixin-ugetf2656526592%_)))
                          (declare (not safe))
                          (_%$%loop2656126585%_
                           _%$%lp-tl2656426601%_
                           __tmp30978))))
                    (let* ((_%$%mixin-ugetf2656626604%_
                            (reverse _%$%mixin-ugetf2656526592%_))
                           (_%$%g2662426641%_
                            (lambda (_%$%g2662526637%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2662526637%_)))
                           (_%$%g2662327884%_
                            (lambda (_%$%g2662526645%_)
                              (if (gx#stx-pair/null? _%$%g2662526645%_)
                                  (let ((_g30979_
                                         (gx#syntax-split-splice
                                          _%$%g2662526645%_
                                          '0)))
                                    (begin
                                      (let ((_g30980_
                                             (if (##values? _g30979_)
                                                 (##values-length _g30979_)
                                                 1)))
                                        (if (not (##fx= _g30980_ 2))
                                            (error "Context expects 2 values"
                                                   _g30980_)))
                                      (let ((_%$%target2662726648%_
                                             (##values-ref _g30979_ 0))
                                            (_%$%tl2662926651%_
                                             (##values-ref _g30979_ 1)))
                                        (if (gx#stx-null? _%$%tl2662926651%_)
                                            (letrec ((_%$%loop2663026654%_
                                                      (lambda (_%$%hd2662826658%_
                                                               _%$%mixin-usetf2663426661%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2662826658%_)
                                                            (let ((_%$%e2663126663%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2662826658%_)))
                      (let ((_%$%lp-hd2663226667%_ (##car _%$%e2663126663%_))
                            (_%$%lp-tl2663326670%_ (##cdr _%$%e2663126663%_)))
                        (let ((__tmp30981
                               (cons _%$%lp-hd2663226667%_
                                     _%$%mixin-usetf2663426661%_)))
                          (declare (not safe))
                          (_%$%loop2663026654%_
                           _%$%lp-tl2663326670%_
                           __tmp30981))))
                    (let* ((_%$%mixin-usetf2663526673%_
                            (reverse _%$%mixin-usetf2663426661%_))
                           (_%type-slots26711%_
                            (if (gx#stx-null? _%slots25838%_)
                                '()
                                (cons 'slots:
                                      (cons (begin
                                              (gx#syntax-check-splice-targets
                                               _%$%setf2614826186%_
                                               _%$%getf2607926117%_
                                               _%$%slot2601026048%_)
                                              (foldr (lambda (_%$%g2669626701%_
                                                              _%$%g2669726704%_
                                                              _%$%g2669826706%_
                                                              _%$%g2669926708%_)
                                                       (cons (cons _%$%g2669826706%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%$%g2669726704%_
                                 (cons _%$%g2669626701%_ '())))
                     _%$%g2669926708%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '()
                                                     _%$%setf2614826186%_
                                                     _%$%getf2607926117%_
                                                     _%$%slot2601026048%_))
                                            '()))))
                           (_%type-mixin-slots26732%_
                            (if (gx#stx-null? _%mixin-slots26206%_)
                                '()
                                (cons 'mixin:
                                      (cons (begin
                                              (gx#syntax-check-splice-targets
                                               _%$%mixin-setf2635926397%_
                                               _%$%mixin-getf2629026328%_
                                               _%$%mixin-slot2622026258%_)
                                              (foldr (lambda (_%$%g2671726722%_
                                                              _%$%g2671826725%_
                                                              _%$%g2671926727%_
                                                              _%$%g2672026729%_)
                                                       (cons (cons _%$%g2671926727%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%$%g2671826725%_
                                 (cons _%$%g2671726722%_ '())))
                     _%$%g2672026729%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '()
                                                     _%$%mixin-setf2635926397%_
                                                     _%$%mixin-getf2629026328%_
                                                     _%$%mixin-slot2622026258%_))
                                            '()))))
                           (_%type-name26739%_
                            (cons 'name:
                                  (cons (let ((_%$e26735%_
                                               (gx#stx-getq
                                                'name:
                                                _%body25839%_)))
                                          (if _%$e26735%_
                                              _%$e26735%_
                                              _%id25836%_))
                                        '())))
                           (_%type-id26746%_
                            (cons 'id:
                                  (cons (let ((_%$e26742%_
                                               (gx#stx-getq
                                                'id:
                                                _%body25839%_)))
                                          (if _%$e26742%_
                                              _%$e26742%_
                                              (let ()
                                                (declare (not safe))
                                                (|gerbil/core/mop~MOP-1[1]#make-class-type-id|
                                                 _%$%g2585725868%_))))
                                        '())))
                           (_%type-constructor26760%_
                            (let ((_%$e26756%_
                                   (let ((_%$%e2674826750%_
                                          (gx#stx-getq
                                           'constructor:
                                           _%body25839%_)))
                                     (if _%$%e2674826750%_
                                         (let ((_%e26753%_ _%$%e2674826750%_))
                                           (cons 'constructor:
                                                 (cons _%e26753%_ '())))
                                         '#f))))
                              (if _%$e26756%_ _%$e26756%_ '())))
                           (_%properties26813%_
                            (let* ((_%properties26772%_
                                    (let ((_%$e26763%_
                                           (gx#stx-plist-assq
                                            'transparent:
                                            _%body25839%_)))
                                      (if _%$e26763%_
                                          (cons _%$e26763%_ '())
                                          '())))
                                   (_%properties26784%_
                                    (let ((_%$e26775%_
                                           (gx#stx-plist-assq
                                            'print:
                                            _%body25839%_)))
                                      (if _%$e26775%_
                                          (cons _%$e26775%_
                                                _%properties26772%_)
                                          _%properties26772%_)))
                                   (_%properties26796%_
                                    (let ((_%$e26787%_
                                           (gx#stx-plist-assq
                                            'equal:
                                            _%body25839%_)))
                                      (if _%$e26787%_
                                          (cons _%$e26787%_
                                                _%properties26784%_)
                                          _%properties26784%_)))
                                   (_%properties26808%_
                                    (let ((_%$e26799%_
                                           (gx#stx-plist-assq
                                            'acyclic:
                                            _%body25839%_)))
                                      (if _%$e26799%_
                                          (cons _%$e26799%_
                                                _%properties26796%_)
                                          _%properties26796%_))))
                              _%properties26808%_))
                           (_%type-properties26854%_
                            (if (null? _%properties26813%_)
                                '()
                                (let* ((_%$%g2681626824%_
                                        (lambda (_%$%g2681726820%_)
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g2681726820%_)))
                                       (_%$%g2681526850%_
                                        (lambda (_%$%g2681726828%_)
                                          (cons 'properties:
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'quote)
                                                            (cons _%$%g2681726828%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (declare (not safe))
                                  (_%$%g2681526850%_ _%properties26813%_))))
                           (_%metaclass26866%_
                            (let ((_%$e26857%_
                                   (gx#stx-getq 'metaclass: _%body25839%_)))
                              (if _%$e26857%_
                                  (if (gx#identifier? _%$e26857%_)
                                      _%$e26857%_
                                      '#f)
                                  '#f)))
                           (_%type-metaclass26869%_
                            (if _%metaclass26866%_
                                (cons 'metaclass:
                                      (cons _%metaclass26866%_ '()))
                                '()))
                           (_%final?26872%_
                            (gx#stx-e (gx#stx-getq 'final: _%body25839%_)))
                           (_%type-struct26875%_
                            (cons 'struct: (cons _%struct?25853%_ '())))
                           (_%type-final26878%_
                            (cons 'final: (cons _%final?26872%_ '())))
                           (_%$%g2688126898%_
                            (lambda (_%$%g2688226894%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2688226894%_)))
                           (_%$%g2688027880%_
                            (lambda (_%$%g2688226902%_)
                              (if (gx#stx-pair/null? _%$%g2688226902%_)
                                  (let ((_g30982_
                                         (gx#syntax-split-splice
                                          _%$%g2688226902%_
                                          '0)))
                                    (begin
                                      (let ((_g30983_
                                             (if (##values? _g30982_)
                                                 (##values-length _g30982_)
                                                 1)))
                                        (if (not (##fx= _g30983_ 2))
                                            (error "Context expects 2 values"
                                                   _g30983_)))
                                      (let ((_%$%target2688426905%_
                                             (##values-ref _g30982_ 0))
                                            (_%$%tl2688626908%_
                                             (##values-ref _g30982_ 1)))
                                        (if (gx#stx-null? _%$%tl2688626908%_)
                                            (letrec ((_%$%loop2688726911%_
                                                      (lambda (_%$%hd2688526915%_
                                                               _%$%type-body2689126918%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2688526915%_)
                                                            (let ((_%$%e2688826920%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2688526915%_)))
                      (let ((_%$%lp-hd2688926924%_ (##car _%$%e2688826920%_))
                            (_%$%lp-tl2689026927%_ (##cdr _%$%e2688826920%_)))
                        (let ((__tmp30984
                               (cons _%$%lp-hd2688926924%_
                                     _%$%type-body2689126918%_)))
                          (declare (not safe))
                          (_%$%loop2688726911%_
                           _%$%lp-tl2689026927%_
                           __tmp30984))))
                    (let* ((_%$%type-body2689226930%_
                            (reverse _%$%type-body2689126918%_))
                           (_%$%g2695426962%_
                            (lambda (_%$%g2695526958%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2695526958%_)))
                           (_%$%g2695327868%_
                            (lambda (_%$%g2695526966%_)
                              (let* ((_%$%g2698226990%_
                                      (lambda (_%$%g2698326986%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g2698326986%_)))
                                     (_%$%g2698127797%_
                                      (lambda (_%$%g2698326994%_)
                                        (let* ((_%$%g2701027018%_
                                                (lambda (_%$%g2701127014%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; invalid match target"
                                                   _%$%g2701127014%_)))
                                               (_%$%g2700927762%_
                                                (lambda (_%$%g2701127022%_)
                                                  (let* ((_%$%g2703827046%_
                                                          (lambda (_%$%g2703927042%_)
                                                            (gx#raise-syntax-error
                                                             '#f
                                                             '"Bad syntax; invalid match target"
                                                             _%$%g2703927042%_)))
                                                         (_%$%g2703727678%_
                                                          (lambda (_%$%g2703927050%_)
                                                            (let* ((_%$%g2706627074%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g2706727070%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2706727070%_)))
                           (_%$%g2706527666%_
                            (lambda (_%$%g2706727078%_)
                              (let* ((_%$%g2709427102%_
                                      (lambda (_%$%g2709527098%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g2709527098%_)))
                                     (_%$%g2709327662%_
                                      (lambda (_%$%g2709527106%_)
                                        (let* ((_%$%g2712227130%_
                                                (lambda (_%$%g2712327126%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; invalid match target"
                                                   _%$%g2712327126%_)))
                                               (_%$%g2712127658%_
                                                (lambda (_%$%g2712327134%_)
                                                  (let* ((_%$%g2715027158%_
                                                          (lambda (_%$%g2715127154%_)
                                                            (gx#raise-syntax-error
                                                             '#f
                                                             '"Bad syntax; invalid match target"
                                                             _%$%g2715127154%_)))
                                                         (_%$%g2714927623%_
                                                          (lambda (_%$%g2715127162%_)
                                                            (let* ((_%$%g2717827186%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g2717927182%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2717927182%_)))
                           (_%$%g2717727552%_
                            (lambda (_%$%g2717927190%_)
                              (let* ((_%$%g2720627214%_
                                      (lambda (_%$%g2720727210%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g2720727210%_)))
                                     (_%$%g2720527548%_
                                      (lambda (_%$%g2720727218%_)
                                        (let* ((_%$%g2723427242%_
                                                (lambda (_%$%g2723527238%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; invalid match target"
                                                   _%$%g2723527238%_)))
                                               (_%$%g2723327544%_
                                                (lambda (_%$%g2723527246%_)
                                                  (let* ((_%$%g2726227270%_
                                                          (lambda (_%$%g2726327266%_)
                                                            (gx#raise-syntax-error
                                                             '#f
                                                             '"Bad syntax; invalid match target"
                                                             _%$%g2726327266%_)))
                                                         (_%$%g2726127540%_
                                                          (lambda (_%$%g2726327274%_)
                                                            (let* ((_%$%g2729027298%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g2729127294%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2729127294%_)))
                           (_%$%g2728927514%_
                            (lambda (_%$%g2729127302%_)
                              (let* ((_%$%g2731827326%_
                                      (lambda (_%$%g2731927322%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g2731927322%_)))
                                     (_%$%g2731727488%_
                                      (lambda (_%$%g2731927330%_)
                                        (let* ((_%$%g2734627354%_
                                                (lambda (_%$%g2734727350%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; invalid match target"
                                                   _%$%g2734727350%_)))
                                               (_%$%g2734527462%_
                                                (lambda (_%$%g2734727358%_)
                                                  (let* ((_%$%g2737427382%_
                                                          (lambda (_%$%g2737527378%_)
                                                            (gx#raise-syntax-error
                                                             '#f
                                                             '"Bad syntax; invalid match target"
                                                             _%$%g2737527378%_)))
                                                         (_%$%g2737327436%_
                                                          (lambda (_%$%g2737527386%_)
                                                            (let* ((_%$%g2740227410%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g2740327406%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2740327406%_)))
                           (_%$%g2740127432%_
                            (lambda (_%$%g2740327414%_)
                              (let ((__tmp30985
                                     (cons (gx#datum->syntax '#f 'begin)
                                           (cons _%$%g2695526966%_
                                                 (cons _%$%g2740327414%_
                                                       '())))))
                                (declare (not safe))
                                (_%wrap25841%_ __tmp30985))))
                           (__tmp30986
                            (let ((__tmp30987
                                   (cons (gx#datum->syntax '#f 'defsyntax)
                                         (cons _%$%g2585725868%_
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'make-class-type-info)
                                                           (cons 'id:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%g2698326994%_
                               (cons 'name:
                                     (cons _%$%g2701127022%_
                                           (cons 'type-identifier:
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'quote-syntax)
                                                             (cons _%$%g2585725868%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               (cons 'slots:
                     (cons _%$%g2706727078%_
                           (cons 'super:
                                 (cons _%$%g2703927050%_
                                       (cons 'struct?:
                                             (cons _%$%g2709527106%_
                                                   (cons 'final?:
                                                         (cons _%$%g2712327134%_
                                                               (cons 'metaclass:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons _%$%g2715127162%_
                                   (cons 'constructor-method:
                                         (cons _%$%g2717927190%_
                                               (cons 'type-descriptor:
                                                     (cons _%$%g2720727218%_
                                                           (cons 'constructor:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%g2723527246%_
                               (cons 'predicate:
                                     (cons _%$%g2726327274%_
                                           (cons 'accessors:
                                                 (cons _%$%g2729127302%_
                                                       (cons 'mutators:
                                                             (cons _%$%g2731927330%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons 'unchecked-accessors:
                                 (cons _%$%g2734727358%_
                                       (cons 'unchecked-mutators:
                                             (cons _%$%g2737527386%_
                                                   '())))))))))))))))))))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '())))))
                              (declare (not safe))
                              (_%wrap25841%_ __tmp30987))))
                      (declare (not safe))
                      (_%$%g2740127432%_ __tmp30986))))
                 (__tmp30988
                  (cons (gx#datum->syntax '#f '@list)
                        (begin
                          (gx#syntax-check-splice-targets
                           _%$%usetf2649726535%_
                           _%$%slot2601026048%_)
                          (foldr (lambda (_%$%g2743927446%_
                                          _%$%g2744027449%_
                                          _%$%g2744127451%_)
                                   (cons (cons (gx#datum->syntax '#f '@list)
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'quote)
                                                           (cons _%$%g2744027449%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons '::
                                                           (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '#f
                                'quote-syntax)
                               (cons _%$%g2743927446%_ '()))
                         '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         _%$%g2744127451%_))
                                 (begin
                                   (gx#syntax-check-splice-targets
                                    _%$%mixin-usetf2663526673%_
                                    _%$%mixin-slot2622026258%_)
                                   (foldr (lambda (_%$%g2744227454%_
                                                   _%$%g2744327457%_
                                                   _%$%g2744427459%_)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         '@list)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'quote)
                            (cons _%$%g2744327457%_ '()))
                      (cons '::
                            (cons (cons (gx#datum->syntax '#f 'quote-syntax)
                                        (cons _%$%g2744227454%_ '()))
                                  '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%$%g2744427459%_))
                                          '()
                                          _%$%mixin-usetf2663526673%_
                                          _%$%mixin-slot2622026258%_))
                                 _%$%usetf2649726535%_
                                 _%$%slot2601026048%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%$%g2737327436%_
                                                     __tmp30988))))
                                               (__tmp30989
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       '@list)
                                                      (begin
                                                        (gx#syntax-check-splice-targets
                                                         _%$%ugetf2642826466%_
                                                         _%$%slot2601026048%_)
                                                        (foldr (lambda (_%$%g2746527472%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%$%g2746627475%_
                                _%$%g2746727477%_)
                         (cons (cons (gx#datum->syntax '#f '@list)
                                     (cons (cons (gx#datum->syntax '#f 'quote)
                                                 (cons _%$%g2746627475%_ '()))
                                           (cons '::
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'quote-syntax)
                                                             (cons _%$%g2746527472%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               _%$%g2746727477%_))
                       (begin
                         (gx#syntax-check-splice-targets
                          _%$%mixin-ugetf2656626604%_
                          _%$%mixin-slot2622026258%_)
                         (foldr (lambda (_%$%g2746827480%_
                                         _%$%g2746927483%_
                                         _%$%g2747027485%_)
                                  (cons (cons (gx#datum->syntax '#f '@list)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'quote)
                                                          (cons _%$%g2746927483%_
                                                                '()))
                                                    (cons '::
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'quote-syntax)
                              (cons _%$%g2746827480%_ '()))
                        '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        _%$%g2747027485%_))
                                '()
                                _%$%mixin-ugetf2656626604%_
                                _%$%mixin-slot2622026258%_))
                       _%$%ugetf2642826466%_
                       _%$%slot2601026048%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (declare (not safe))
                                          (_%$%g2734527462%_ __tmp30989))))
                                     (__tmp30990
                                      (cons (gx#datum->syntax '#f '@list)
                                            (begin
                                              (gx#syntax-check-splice-targets
                                               _%$%setf2614826186%_
                                               _%$%slot2601026048%_)
                                              (foldr (lambda (_%$%g2749127498%_
                                                              _%$%g2749227501%_
                                                              _%$%g2749327503%_)
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            '@list)
                           (cons (cons (gx#datum->syntax '#f 'quote)
                                       (cons _%$%g2749227501%_ '()))
                                 (cons '::
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'quote-syntax)
                                                   (cons _%$%g2749127498%_
                                                         '()))
                                             '()))))
                     _%$%g2749327503%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (begin
                                                       (gx#syntax-check-splice-targets
                                                        _%$%mixin-setf2635926397%_
                                                        _%$%mixin-slot2622026258%_)
                                                       (foldr (lambda (_%$%g2749427506%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g2749527509%_
                               _%$%g2749627511%_)
                        (cons (cons (gx#datum->syntax '#f '@list)
                                    (cons (cons (gx#datum->syntax '#f 'quote)
                                                (cons _%$%g2749527509%_ '()))
                                          (cons '::
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'quote-syntax)
                                                            (cons _%$%g2749427506%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              _%$%g2749627511%_))
                      '()
                      _%$%mixin-setf2635926397%_
                      _%$%mixin-slot2622026258%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%$%setf2614826186%_
                                                     _%$%slot2601026048%_)))))
                                (declare (not safe))
                                (_%$%g2731727488%_ __tmp30990))))
                           (__tmp30991
                            (cons (gx#datum->syntax '#f '@list)
                                  (begin
                                    (gx#syntax-check-splice-targets
                                     _%$%getf2607926117%_
                                     _%$%slot2601026048%_)
                                    (foldr (lambda (_%$%g2751727524%_
                                                    _%$%g2751827527%_
                                                    _%$%g2751927529%_)
                                             (cons (cons (gx#datum->syntax
                                                          '#f
                                                          '@list)
                                                         (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '#f
                              'quote)
                             (cons _%$%g2751827527%_ '()))
                       (cons '::
                             (cons (cons (gx#datum->syntax '#f 'quote-syntax)
                                         (cons _%$%g2751727524%_ '()))
                                   '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   _%$%g2751927529%_))
                                           (begin
                                             (gx#syntax-check-splice-targets
                                              _%$%mixin-getf2629026328%_
                                              _%$%mixin-slot2622026258%_)
                                             (foldr (lambda (_%$%g2752027532%_
                                                             _%$%g2752127535%_
                                                             _%$%g2752227537%_)
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           '@list)
                          (cons (cons (gx#datum->syntax '#f 'quote)
                                      (cons _%$%g2752127535%_ '()))
                                (cons '::
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   'quote-syntax)
                                                  (cons _%$%g2752027532%_ '()))
                                            '()))))
                    _%$%g2752227537%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()
                                                    _%$%mixin-getf2629026328%_
                                                    _%$%mixin-slot2622026258%_))
                                           _%$%getf2607926117%_
                                           _%$%slot2601026048%_)))))
                      (declare (not safe))
                      (_%$%g2728927514%_ __tmp30991))))
                 (__tmp30992
                  (cons (gx#datum->syntax '#f 'quote-syntax)
                        (cons _%$%g2594425955%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%$%g2726127540%_
                                                     __tmp30992))))
                                               (__tmp30993
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'quote-syntax)
                                                      (cons _%$%g2591625927%_
                                                            '()))))
                                          (declare (not safe))
                                          (_%$%g2723327544%_ __tmp30993))))
                                     (__tmp30994
                                      (cons (gx#datum->syntax
                                             '#f
                                             'quote-syntax)
                                            (cons _%$%g2588825899%_ '()))))
                                (declare (not safe))
                                (_%$%g2720527548%_ __tmp30994))))
                           (__tmp30995
                            (if (null? _%type-constructor26760%_)
                                '#f
                                (let* ((_%$%g2755627571%_
                                        (lambda (_%$%g2755727567%_)
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g2755727567%_)))
                                       (_%$%g2755527619%_
                                        (lambda (_%$%g2755727575%_)
                                          (if (gx#stx-pair? _%$%g2755727575%_)
                                              (let ((_%$%e2755927578%_
                                                     (gx#syntax-e
                                                      _%$%g2755727575%_)))
                                                (let ((_%$%hd2756027582%_
                                                       (##car _%$%e2755927578%_))
                                                      (_%$%tl2756127585%_
                                                       (##cdr _%$%e2755927578%_)))
                                                  (if (gx#stx-datum?
                                                       _%$%hd2756027582%_)
                                                      (let ((_%$%e2756227588%_
                                                             (gx#stx-e
                                                              _%$%hd2756027582%_)))
                                                        (if (equal? _%$%e2756227588%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            'constructor:)
                    (if (gx#stx-pair? _%$%tl2756127585%_)
                        (let ((_%$%e2756327592%_
                               (gx#syntax-e _%$%tl2756127585%_)))
                          (let ((_%$%hd2756427596%_ (##car _%$%e2756327592%_))
                                (_%$%tl2756527599%_ (##cdr _%$%e2756327592%_)))
                            (if (gx#stx-null? _%$%tl2756527599%_)
                                (cons (gx#datum->syntax '#f 'quote)
                                      (cons _%$%hd2756427596%_ '()))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g2755627571%_ _%$%g2755727575%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g2755627571%_ _%$%g2755727575%_)))
                    (let ()
                      (declare (not safe))
                      (_%$%g2755627571%_ _%$%g2755727575%_))))
              (let ()
                (declare (not safe))
                (_%$%g2755627571%_ _%$%g2755727575%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g2755627571%_
                                                 _%$%g2755727575%_))))))
                                  (declare (not safe))
                                  (_%$%g2755527619%_
                                   _%type-constructor26760%_)))))
                      (declare (not safe))
                      (_%$%g2717727552%_ __tmp30995))))
                 (__tmp30996
                  (if _%metaclass26866%_
                      (let* ((_%$%g2762727635%_
                              (lambda (_%$%g2762827631%_)
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%$%g2762827631%_)))
                             (_%$%g2762627654%_
                              (lambda (_%$%g2762827639%_)
                                (cons (gx#datum->syntax '#f 'quote-syntax)
                                      (cons _%$%g2762827639%_ '())))))
                        (declare (not safe))
                        (_%$%g2762627654%_ _%metaclass26866%_))
                      '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%$%g2714927623%_
                                                     __tmp30996)))))
                                          (declare (not safe))
                                          (_%$%g2712127658%_
                                           _%final?26872%_)))))
                                (declare (not safe))
                                (_%$%g2709327662%_ _%struct?25853%_))))
                           (__tmp30997
                            (cons (gx#datum->syntax '#f 'quote)
                                  (cons (foldr (lambda (_%$%g2766927672%_
                                                        _%$%g2767027675%_)
                                                 (cons _%$%g2766927672%_
                                                       _%$%g2767027675%_))
                                               '()
                                               _%$%slot2601026048%_)
                                        '()))))
                      (declare (not safe))
                      (_%$%g2706527666%_ __tmp30997))))
                 (__tmp30998
                  (let* ((_%$%g2768227699%_
                          (lambda (_%$%g2768327695%_)
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%$%g2768327695%_)))
                         (_%$%g2768127758%_
                          (lambda (_%$%g2768327703%_)
                            (if (gx#stx-pair/null? _%$%g2768327703%_)
                                (let ((_g30999_
                                       (gx#syntax-split-splice
                                        _%$%g2768327703%_
                                        '0)))
                                  (begin
                                    (let ((_g31000_
                                           (if (##values? _g30999_)
                                               (##values-length _g30999_)
                                               1)))
                                      (if (not (##fx= _g31000_ 2))
                                          (error "Context expects 2 values"
                                                 _g31000_)))
                                    (let ((_%$%target2768527706%_
                                           (##values-ref _g30999_ 0))
                                          (_%$%tl2768727709%_
                                           (##values-ref _g30999_ 1)))
                                      (if (gx#stx-null? _%$%tl2768727709%_)
                                          (letrec ((_%$%loop2768827712%_
                                                    (lambda (_%$%hd2768627716%_
                                                             _%$%super-id2769227719%_)
                                                      (if (gx#stx-pair?
                                                           _%$%hd2768627716%_)
                                                          (let ((_%$%e2768927721%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%hd2768627716%_)))
                    (let ((_%$%lp-hd2769027725%_ (##car _%$%e2768927721%_))
                          (_%$%lp-tl2769127728%_ (##cdr _%$%e2768927721%_)))
                      (let ((__tmp31001
                             (cons _%$%lp-hd2769027725%_
                                   _%$%super-id2769227719%_)))
                        (declare (not safe))
                        (_%$%loop2768827712%_
                         _%$%lp-tl2769127728%_
                         __tmp31001))))
                  (let ((_%$%super-id2769327731%_
                         (reverse _%$%super-id2769227719%_)))
                    (cons (gx#datum->syntax '#f '@list)
                          (foldr (lambda (_%$%g2774927752%_ _%$%g2775027755%_)
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                'quote-syntax)
                                               (cons _%$%g2774927752%_ '()))
                                         _%$%g2775027755%_))
                                 '()
                                 _%$%super-id2769327731%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%loop2768827712%_
                                               _%$%target2768527706%_
                                               '())))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g2768227699%_
                                             _%$%g2768327703%_))))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g2768227699%_ _%$%g2768327703%_))))))
                    (declare (not safe))
                    (_%$%g2768127758%_ _%super-ref25837%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%$%g2703727678%_
                                                     __tmp30998))))
                                               (__tmp31002
                                                (let* ((_%$%g2776627774%_
                                                        (lambda (_%$%g2776727770%_)
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid match target"
                                                           _%$%g2776727770%_)))
                                                       (_%$%g2776527793%_
                                                        (lambda (_%$%g2776727778%_)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'quote)
                        (cons _%$%g2776727778%_ '()))))
               (__tmp31003 (cadr _%type-name26739%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%$%g2776527793%_
                                                   __tmp31003))))
                                          (declare (not safe))
                                          (_%$%g2700927762%_ __tmp31002))))
                                     (__tmp31004
                                      (let* ((_%$%g2780127816%_
                                              (lambda (_%$%g2780227812%_)
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%$%g2780227812%_)))
                                             (_%$%g2780027864%_
                                              (lambda (_%$%g2780227820%_)
                                                (if (gx#stx-pair?
                                                     _%$%g2780227820%_)
                                                    (let ((_%$%e2780427823%_
                                                           (gx#syntax-e
                                                            _%$%g2780227820%_)))
                                                      (let ((_%$%hd2780527827%_
                                                             (##car _%$%e2780427823%_))
                                                            (_%$%tl2780627830%_
                                                             (##cdr _%$%e2780427823%_)))
                                                        (if (gx#stx-datum?
                                                             _%$%hd2780527827%_)
                                                            (let ((_%$%e2780727833%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#stx-e _%$%hd2780527827%_)))
                      (if (equal? _%$%e2780727833%_ 'id:)
                          (if (gx#stx-pair? _%$%tl2780627830%_)
                              (let ((_%$%e2780827837%_
                                     (gx#syntax-e _%$%tl2780627830%_)))
                                (let ((_%$%hd2780927841%_
                                       (##car _%$%e2780827837%_))
                                      (_%$%tl2781027844%_
                                       (##cdr _%$%e2780827837%_)))
                                  (if (gx#stx-null? _%$%tl2781027844%_)
                                      (cons (gx#datum->syntax '#f 'quote)
                                            (cons _%$%hd2780927841%_ '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g2780127816%_
                                         _%$%g2780227820%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g2780127816%_ _%$%g2780227820%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%g2780127816%_ _%$%g2780227820%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%g2780127816%_ _%$%g2780227820%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g2780127816%_
                                                       _%$%g2780227820%_))))))
                                        (declare (not safe))
                                        (_%$%g2780027864%_ _%type-id26746%_))))
                                (declare (not safe))
                                (_%$%g2698127797%_ __tmp31004))))
                           (__tmp31005
                            (let ((__tmp31006
                                   (cons (gx#datum->syntax '#f 'defclass-type)
                                         (cons _%$%g2588825899%_
                                               (cons _%$%g2597225983%_
                                                     (cons _%$%g2591625927%_
                                                           (cons _%$%g2594425955%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (foldr (lambda (_%$%g2787127874%_ _%$%g2787227877%_)
                                  (cons _%$%g2787127874%_ _%$%g2787227877%_))
                                '()
                                _%$%type-body2689226930%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              (declare (not safe))
                              (_%wrap25841%_ __tmp31006))))
                      (declare (not safe))
                      (_%$%g2695327868%_ __tmp31005))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2688726911%_
                                                 _%$%target2688426905%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2688126898%_
                                               _%$%g2688226902%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2688126898%_ _%$%g2688226902%_)))))
                           (__tmp31007
                            (append _%type-id26746%_
                                    (append _%type-name26739%_
                                            (append _%type-constructor26760%_
                                                    (append _%type-struct26875%_
                                                            (append _%type-final26878%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (append _%type-metaclass26869%_
                                    (append _%type-properties26854%_
                                            (append _%type-slots26711%_
                                                    _%type-mixin-slots26732%_))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                      (declare (not safe))
                      (_%$%g2688027880%_ __tmp31007))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2663026654%_
                                                 _%$%target2662726648%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2662426641%_
                                               _%$%g2662526645%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2662426641%_ _%$%g2662526645%_)))))
                           (__tmp31008
                            (gx#stx-map
                             (lambda (_%$%g2788727889%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25843%_ '"&" _%$%g2788727889%_)))
                             (foldr (lambda (_%$%g2789227895%_
                                             _%$%g2789327898%_)
                                      (cons _%$%g2789227895%_
                                            _%$%g2789327898%_))
                                    '()
                                    _%$%mixin-setf2635926397%_))))
                      (declare (not safe))
                      (_%$%g2662327884%_ __tmp31008))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2656126585%_
                                                 _%$%target2655826579%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2655526572%_
                                               _%$%g2655626576%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2655526572%_ _%$%g2655626576%_)))))
                           (__tmp31009
                            (gx#stx-map
                             (lambda (_%$%g2790427906%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25843%_ '"&" _%$%g2790427906%_)))
                             (foldr (lambda (_%$%g2790927912%_
                                             _%$%g2791027915%_)
                                      (cons _%$%g2790927912%_
                                            _%$%g2791027915%_))
                                    '()
                                    _%$%mixin-getf2629026328%_))))
                      (declare (not safe))
                      (_%$%g2655427901%_ __tmp31009))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2649226516%_
                                                 _%$%target2648926510%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2648626503%_
                                               _%$%g2648726507%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2648626503%_ _%$%g2648726507%_)))))
                           (__tmp31010
                            (gx#stx-map
                             (lambda (_%$%g2792127923%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25843%_ '"&" _%$%g2792127923%_)))
                             (foldr (lambda (_%$%g2792627929%_
                                             _%$%g2792727932%_)
                                      (cons _%$%g2792627929%_
                                            _%$%g2792727932%_))
                                    '()
                                    _%$%setf2614826186%_))))
                      (declare (not safe))
                      (_%$%g2648527918%_ __tmp31010))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2642326447%_
                                                 _%$%target2642026441%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2641726434%_
                                               _%$%g2641826438%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2641726434%_ _%$%g2641826438%_)))))
                           (__tmp31011
                            (gx#stx-map
                             (lambda (_%$%g2793827940%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25843%_ '"&" _%$%g2793827940%_)))
                             (foldr (lambda (_%$%g2794327946%_
                                             _%$%g2794427949%_)
                                      (cons _%$%g2794327946%_
                                            _%$%g2794427949%_))
                                    '()
                                    _%$%getf2607926117%_))))
                      (declare (not safe))
                      (_%$%g2641627935%_ __tmp31011))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2635426378%_
                                                 _%$%target2635126372%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2634826365%_
                                               _%$%g2634926369%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2634826365%_ _%$%g2634926369%_)))))
                           (__tmp31012
                            (gx#stx-map
                             (lambda (_%$%g2795527957%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25843%_
                                  _%name25847%_
                                  '"-"
                                  _%$%g2795527957%_
                                  '"-set!")))
                             _%mixin-slots26206%_)))
                      (declare (not safe))
                      (_%$%g2634727952%_ __tmp31012))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2628526309%_
                                                 _%$%target2628226303%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2627926296%_
                                               _%$%g2628026300%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2627926296%_ _%$%g2628026300%_)))))
                           (__tmp31013
                            (gx#stx-map
                             (lambda (_%$%g2796427966%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25843%_
                                  _%name25847%_
                                  '"-"
                                  _%$%g2796427966%_)))
                             _%mixin-slots26206%_)))
                      (declare (not safe))
                      (_%$%g2627827961%_ __tmp31013))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2621526239%_
                                                 _%$%target2621226233%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2620926226%_
                                               _%$%g2621026230%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2620926226%_ _%$%g2621026230%_))))))
                      (declare (not safe))
                      (_%$%g2620827970%_ _%mixin-slots26206%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2614326167%_
                                                 _%$%target2614026161%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2613726154%_
                                               _%$%g2613826158%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2613726154%_ _%$%g2613826158%_)))))
                           (__tmp31014
                            (gx#stx-map
                             (lambda (_%$%g2797727979%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25843%_
                                  _%name25847%_
                                  '"-"
                                  _%$%g2797727979%_
                                  '"-set!")))
                             _%slots25838%_)))
                      (declare (not safe))
                      (_%$%g2613627974%_ __tmp31014))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2607426098%_
                                                 _%$%target2607126092%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2606826085%_
                                               _%$%g2606926089%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2606826085%_ _%$%g2606926089%_)))))
                           (__tmp31015
                            (gx#stx-map
                             (lambda (_%$%g2798627988%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25843%_
                                  _%name25847%_
                                  '"-"
                                  _%$%g2798627988%_)))
                             _%slots25838%_)))
                      (declare (not safe))
                      (_%$%g2606727983%_ __tmp31015))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2600526029%_
                                                 _%$%target2600226023%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2599926016%_
                                               _%$%g2600026020%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2599926016%_ _%$%g2600026020%_))))))
                      (declare (not safe))
                      (_%$%g2599827992%_ _%slots25838%_))))
                 (__tmp31016
                  (map gerbil/core/mop~MOP-2#!class-type-descriptor
                       _%super25850%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%$%g2597027996%_
                                                     __tmp31016))))
                                               (__tmp31017
                                                (let ()
                                                  (declare (not safe))
                                                  (_%make-id25843%_
                                                   _%name25847%_
                                                   '"?"))))
                                          (declare (not safe))
                                          (_%$%g2594228000%_ __tmp31017))))
                                     (__tmp31018
                                      (let ()
                                        (declare (not safe))
                                        (_%make-id25843%_
                                         '"make-"
                                         _%name25847%_))))
                                (declare (not safe))
                                (_%$%g2591428004%_ __tmp31018))))
                           (__tmp31019
                            (let ()
                              (declare (not safe))
                              (_%make-id25843%_ _%name25847%_ '"::t"))))
                      (declare (not safe))
                      (_%$%g2588628008%_ __tmp31019)))))
            (declare (not safe))
            (_%$%g2585528012%_ _%id25836%_)))))
    (define |gerbil/core/mop~MOP-4[:0:]#defstruct|
      (lambda (_%$stx28079%_)
        (let* ((_%$%g2808328102%_
                (lambda (_%$%g2808428098%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g2808428098%_)))
               (_%$%g2808228159%_
                (lambda (_%$%g2808428106%_)
                  (if (gx#stx-pair? _%$%g2808428106%_)
                      (let ((_%$%e2808828109%_
                             (gx#syntax-e _%$%g2808428106%_)))
                        (let ((_%$%hd2808928113%_ (##car _%$%e2808828109%_))
                              (_%$%tl2809028116%_ (##cdr _%$%e2808828109%_)))
                          (if (gx#stx-pair? _%$%tl2809028116%_)
                              (let ((_%$%e2809128119%_
                                     (gx#syntax-e _%$%tl2809028116%_)))
                                (let ((_%$%hd2809228123%_
                                       (##car _%$%e2809128119%_))
                                      (_%$%tl2809328126%_
                                       (##cdr _%$%e2809128119%_)))
                                  (if (gx#stx-pair? _%$%tl2809328126%_)
                                      (let ((_%$%e2809428129%_
                                             (gx#syntax-e _%$%tl2809328126%_)))
                                        (let ((_%$%hd2809528133%_
                                               (##car _%$%e2809428129%_))
                                              (_%$%tl2809628136%_
                                               (##cdr _%$%e2809428129%_)))
                                          (cons (gx#datum->syntax
                                                 '#f
                                                 'defclass)
                                                (cons _%$%hd2809228123%_
                                                      (cons _%$%hd2809528133%_
                                                            (cons 'struct:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons '#t _%$%tl2809628136%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g2808328102%_
                                         _%$%g2808428106%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g2808328102%_ _%$%g2808428106%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g2808328102%_ _%$%g2808428106%_))))))
          (declare (not safe))
          (_%$%g2808228159%_ _%$stx28079%_))))
    (define |gerbil/core/mop~MOP-4[:0:]#defclass|
      (lambda (_%stx28163%_)
        (letrec ((_%generate28166%_
                  (lambda (_%hd28250%_ _%slots28252%_ _%body28253%_)
                    (let* ((_%__stx3038930391%_ _%hd28250%_)
                           (_%$%g2825628268%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx3038930391%_))))
                      (let ((_%__kont3039230393%_
                             (lambda (_%$%g2825828296%_ _%$%g2825928298%_)
                               (|gerbil/core/mop~MOP-4[1]#generate-defclass|
                                _%stx28163%_
                                _%$%g2825928298%_
                                (gx#syntax->list _%$%g2825828296%_)
                                _%slots28252%_
                                _%body28253%_)))
                            (_%__kont3039430395%_
                             (lambda ()
                               (if (gx#identifier? _%hd28250%_)
                                   (|gerbil/core/mop~MOP-4[1]#generate-defclass|
                                    _%stx28163%_
                                    _%hd28250%_
                                    '()
                                    _%slots28252%_
                                    _%body28253%_)
                                   (gx#raise-syntax-error
                                    '#f
                                    '"bad syntax; head should be class name or list of class names"
                                    _%stx28163%_
                                    _%hd28250%_)))))
                        (let ((_%__match3040230403%_
                               (lambda (_%$%e2826028286%_
                                        _%$%hd2826128290%_
                                        _%$%tl2826228293%_)
                                 (let ((_%$%g2825828296%_ _%$%tl2826228293%_)
                                       (_%$%g2825928298%_ _%$%hd2826128290%_))
                                   (if (and (gx#stx-list? _%$%g2825828296%_)
                                            (gx#stx-andmap
                                             gerbil/core/mop~MOP-2#syntax-local-class-type-info?
                                             _%$%g2825828296%_))
                                       (_%__kont3039230393%_
                                        _%$%g2825828296%_
                                        _%$%g2825928298%_)
                                       (_%__kont3039430395%_))))))
                          (if (gx#stx-pair? _%__stx3038930391%_)
                              (let ((_%$%e2826028286%_
                                     (gx#syntax-e _%__stx3038930391%_)))
                                (let ((_%$%tl2826228293%_
                                       (##cdr _%$%e2826028286%_))
                                      (_%$%hd2826128290%_
                                       (##car _%$%e2826028286%_)))
                                  (_%__match3040230403%_
                                   _%$%e2826028286%_
                                   _%$%hd2826128290%_
                                   _%$%tl2826228293%_)))
                              (_%__kont3039430395%_))))))))
          (let* ((_%$%g2816928188%_
                  (lambda (_%$%g2817028184%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g2817028184%_)))
                 (_%$%g2816828246%_
                  (lambda (_%$%g2817028192%_)
                    (if (gx#stx-pair? _%$%g2817028192%_)
                        (let ((_%$%e2817428195%_
                               (gx#syntax-e _%$%g2817028192%_)))
                          (let ((_%$%hd2817528199%_ (##car _%$%e2817428195%_))
                                (_%$%tl2817628202%_ (##cdr _%$%e2817428195%_)))
                            (if (gx#stx-pair? _%$%tl2817628202%_)
                                (let ((_%$%e2817728205%_
                                       (gx#syntax-e _%$%tl2817628202%_)))
                                  (let ((_%$%hd2817828209%_
                                         (##car _%$%e2817728205%_))
                                        (_%$%tl2817928212%_
                                         (##cdr _%$%e2817728205%_)))
                                    (if (gx#stx-pair? _%$%tl2817928212%_)
                                        (let ((_%$%e2818028215%_
                                               (gx#syntax-e
                                                _%$%tl2817928212%_)))
                                          (let ((_%$%hd2818128219%_
                                                 (##car _%$%e2818028215%_))
                                                (_%$%tl2818228222%_
                                                 (##cdr _%$%e2818028215%_)))
                                            (if (and (gx#identifier-list?
                                                      _%$%hd2818128219%_)
                                                     (|gerbil/core/mop~MOP-4[1]#typedef-body?|
                                                      _%$%tl2818228222%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%generate28166%_
                                                   _%$%hd2817828209%_
                                                   _%$%hd2818128219%_
                                                   _%$%tl2818228222%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g2816928188%_
                                                   _%$%g2817028192%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g2816928188%_
                                           _%$%g2817028192%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g2816928188%_ _%$%g2817028192%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g2816928188%_ _%$%g2817028192%_))))))
            (declare (not safe))
            (_%$%g2816828246%_ _%stx28163%_)))))
    (define |gerbil/core/mop~MOP-4[:0:]#defmethod|
      (lambda (_%stx28315%_)
        (letrec ((_%wrap28318%_
                  (lambda (_%e-stx28664%_)
                    (gx#stx-wrap-source
                     _%e-stx28664%_
                     (gx#stx-source _%stx28315%_))))
                 (_%method-opt?28320%_
                  (lambda (_%x28661%_)
                    (memq (gx#stx-e _%x28661%_) '(rebind:)))))
          (let* ((_%$%g2832228351%_
                  (lambda (_%$%g2832328347%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g2832328347%_)))
                 (_%$%g2832128657%_
                  (lambda (_%$%g2832328355%_)
                    (if (gx#stx-pair? _%$%g2832328355%_)
                        (let ((_%$%e2832828358%_
                               (gx#syntax-e _%$%g2832328355%_)))
                          (let ((_%$%hd2832928362%_ (##car _%$%e2832828358%_))
                                (_%$%tl2833028365%_ (##cdr _%$%e2832828358%_)))
                            (if (gx#stx-pair? _%$%tl2833028365%_)
                                (let ((_%$%e2833128368%_
                                       (gx#syntax-e _%$%tl2833028365%_)))
                                  (let ((_%$%hd2833228372%_
                                         (##car _%$%e2833128368%_))
                                        (_%$%tl2833328375%_
                                         (##cdr _%$%e2833128368%_)))
                                    (if (gx#stx-pair? _%$%hd2833228372%_)
                                        (let ((_%$%e2833428378%_
                                               (gx#syntax-e
                                                _%$%hd2833228372%_)))
                                          (let ((_%$%hd2833528382%_
                                                 (##car _%$%e2833428378%_))
                                                (_%$%tl2833628385%_
                                                 (##cdr _%$%e2833428378%_)))
                                            (if (gx#identifier?
                                                 _%$%hd2833528382%_)
                                                (if (gx#free-identifier=?
                                                     |gerbil/core/mop~MOP-4[1]#_g31020_|
                                                     _%$%hd2833528382%_)
                                                    (if (gx#stx-pair?
                                                         _%$%tl2833628385%_)
                                                        (let ((_%$%e2833728388%_
                                                               (gx#syntax-e
                                                                _%$%tl2833628385%_)))
                                                          (let ((_%$%hd2833828392%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e2833728388%_))
                        (_%$%tl2833928395%_ (##cdr _%$%e2833728388%_)))
                    (if (gx#stx-pair? _%$%tl2833928395%_)
                        (let ((_%$%e2834028398%_
                               (gx#syntax-e _%$%tl2833928395%_)))
                          (let ((_%$%hd2834128402%_ (##car _%$%e2834028398%_))
                                (_%$%tl2834228405%_ (##cdr _%$%e2834028398%_)))
                            (if (gx#stx-null? _%$%tl2834228405%_)
                                (if (gx#stx-pair? _%$%tl2833328375%_)
                                    (let ((_%$%e2834328408%_
                                           (gx#syntax-e _%$%tl2833328375%_)))
                                      (let ((_%$%hd2834428412%_
                                             (##car _%$%e2834328408%_))
                                            (_%$%tl2834528415%_
                                             (##cdr _%$%e2834328408%_)))
                                        (if (and (gx#identifier?
                                                  _%$%hd2833828392%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?__0
                                                    _%$%hd2834128402%_))
                                                 (gx#stx-plist?
                                                  _%$%tl2834528415%_
                                                  _%method-opt?28320%_))
                                            (let* ((_%klass28449%_
                                                    (gx#syntax-local-value
                                                     _%$%hd2834128402%_))
                                                   (_%rebind?28452%_
                                                    (gx#stx-e
                                                     (gx#stx-getq
                                                      'rebind:
                                                      _%$%tl2834528415%_)))
                                                   (_%$%g2845528463%_
                                                    (lambda (_%$%g2845628459%_)
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g2845628459%_)))
                                                   (_%$%g2845428647%_
                                                    (lambda (_%$%g2845628467%_)
                                                      (let* ((_%$%g2848528493%_
                                                              (lambda (_%$%g2848628489%_)
                                                                (gx#raise-syntax-error
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g2848628489%_)))
                     (_%$%g2848428643%_
                      (lambda (_%$%g2848628497%_)
                        (let* ((_%$%g2851328521%_
                                (lambda (_%$%g2851428517%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g2851428517%_)))
                               (_%$%g2851228639%_
                                (lambda (_%$%g2851428525%_)
                                  (let* ((_%$%g2854128549%_
                                          (lambda (_%$%g2854228545%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g2854228545%_)))
                                         (_%$%g2854028635%_
                                          (lambda (_%$%g2854228553%_)
                                            (let* ((_%$%g2856928577%_
                                                    (lambda (_%$%g2857028573%_)
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g2857028573%_)))
                                                   (_%$%g2856828631%_
                                                    (lambda (_%$%g2857028581%_)
                                                      (let* ((_%$%g2859728605%_
                                                              (lambda (_%$%g2859828601%_)
                                                                (gx#raise-syntax-error
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g2859828601%_)))
                     (_%$%g2859628627%_
                      (lambda (_%$%g2859828609%_)
                        (let ((__tmp31021
                               (cons (gx#datum->syntax '#f 'begin)
                                     (cons _%$%g2854228553%_
                                           (cons _%$%g2859828609%_ '())))))
                          (declare (not safe))
                          (_%wrap28318%_ __tmp31021))))
                     (__tmp31022
                      (let ((__tmp31023
                             (cons (gx#datum->syntax '#f 'bind-method!)
                                   (cons _%$%g2845628467%_
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'quote)
                                                     (cons _%$%hd2833828392%_
                                                           '()))
                                               (cons _%$%g2848628497%_
                                                     (cons _%$%g2857028581%_
                                                           '())))))))
                        (declare (not safe))
                        (_%wrap28318%_ __tmp31023))))
                (declare (not safe))
                (_%$%g2859628627%_ __tmp31022)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (declare (not safe))
                                              (_%$%g2856828631%_
                                               _%rebind?28452%_))))
                                         (__tmp31024
                                          (let ((__tmp31025
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'def)
                                                       (cons _%$%g2848628497%_
                                                             (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  'let-syntax)
                                 (cons (cons (cons _%$%g2851428525%_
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
                                                     (cons _%$%g2845628467%_
                                                           (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'obj)
                         (cons (cons (gx#datum->syntax '#f 'quote)
                                     (cons _%$%hd2833828392%_ '()))
                               (cons (gx#datum->syntax '#f 'arg)
                                     (cons (gx#datum->syntax '#f '...)
                                           '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '()))
                                   '())))
                 '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             '())
                                       (cons _%$%hd2834428412%_ '())))
                           '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%wrap28318%_ __tmp31025))))
                                    (declare (not safe))
                                    (_%$%g2854028635%_ __tmp31024))))
                               (__tmp31026
                                (gx#stx-identifier
                                 _%$%hd2834128402%_
                                 '@next-method)))
                          (declare (not safe))
                          (_%$%g2851228639%_ __tmp31026))))
                     (__tmp31027
                      (gx#stx-identifier
                       _%$%hd2834128402%_
                       _%$%hd2834128402%_
                       '"::"
                       _%$%hd2833828392%_)))
                (declare (not safe))
                (_%$%g2848428643%_ __tmp31027))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp31028
                                                    (let ((__obj30678
                                                           _%klass28449%_))
                                                      (if (##structure-direct-instance-of?
                                                           __obj30678
                                                           'gerbil/core#runtime-type-info::t)
                                                          (##unchecked-structure-ref
                                                           __obj30678
                                                           '3
                                                           '#f
                                                           '#f)
                                                          (class-slot-ref
                                                           gerbil/core/mop~MOP-2#runtime-type-info::t
                                                           __obj30678
                                                           'type-descriptor)))))
                                              (declare (not safe))
                                              (_%$%g2845428647%_ __tmp31028))
                                            (if (gx#identifier?
                                                 _%$%hd2833828392%_)
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?__0
                                                       _%$%hd2834128402%_))
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"bad syntax; illegal method options"
                                                     _%stx28315%_)
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"bad syntax; invalid class type"
                                                     _%stx28315%_
                                                     _%$%hd2834128402%_))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"bad syntax; expected method identifier"
                                                 _%stx28315%_
                                                 _%$%hd2833828392%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g2832228351%_ _%$%g2832328355%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g2832228351%_ _%$%g2832328355%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g2832228351%_ _%$%g2832328355%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g2832228351%_ _%$%g2832328355%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g2832228351%_
                                                       _%$%g2832328355%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g2832228351%_
                                                   _%$%g2832328355%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g2832228351%_
                                           _%$%g2832328355%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g2832228351%_ _%$%g2832328355%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g2832228351%_ _%$%g2832328355%_))))))
            (declare (not safe))
            (_%$%g2832128657%_ _%stx28315%_)))))
    (define |gerbil/core/mop~MOP-4[:0:]#@method|
      (lambda (_%stx28667%_)
        (letrec ((_%dotted-identifier?28670%_
                  (lambda (_%id29295%_)
                    (if (gx#identifier? _%id29295%_)
                        (let ((_%id-str29298%_
                               (symbol->string (gx#stx-e _%id29295%_))))
                          (if (string-index _%id-str29298%_ '#\.)
                              (let ((_%split29301%_
                                     (string-split _%id-str29298%_ '#\.)))
                                (##fx= (length _%split29301%_) '2))
                              '#f))
                        '#f)))
                 (_%split-dotted28672%_
                  (lambda (_%id29284%_)
                    (let* ((_%id-str29287%_
                            (symbol->string (gx#stx-e _%id29284%_)))
                           (_%split29290%_
                            (string-split _%id-str29287%_ '#\.)))
                      (cons (gx#stx-identifier
                             _%id29284%_
                             (car _%split29290%_))
                            (cons (gx#stx-identifier
                                   _%id29284%_
                                   (cadr _%split29290%_))
                                  '()))))))
          (let* ((_%__stx3040530407%_ _%stx28667%_)
                 (_%$%g2867728764%_
                  (lambda ()
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx3040530407%_))))
            (let ((_%__kont3040830409%_
                   (lambda (_%$%g2867929177%_
                            _%$%g2868029179%_
                            _%$%g2868129180%_)
                     (let* ((_%$%g2920829223%_
                             (lambda (_%$%g2920929219%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g2920929219%_)))
                            (_%$%g2920729276%_
                             (lambda (_%$%g2920929227%_)
                               (if (gx#stx-pair? _%$%g2920929227%_)
                                   (let ((_%$%e2921229230%_
                                          (gx#syntax-e _%$%g2920929227%_)))
                                     (let ((_%$%hd2921329234%_
                                            (##car _%$%e2921229230%_))
                                           (_%$%tl2921429237%_
                                            (##cdr _%$%e2921229230%_)))
                                       (if (gx#stx-pair? _%$%tl2921429237%_)
                                           (let ((_%$%e2921529240%_
                                                  (gx#syntax-e
                                                   _%$%tl2921429237%_)))
                                             (let ((_%$%hd2921629244%_
                                                    (##car _%$%e2921529240%_))
                                                   (_%$%tl2921729247%_
                                                    (##cdr _%$%e2921529240%_)))
                                               (if (gx#stx-null?
                                                    _%$%tl2921729247%_)
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'apply)
                                                         (cons (gx#datum->syntax
                                                                '#f
                                                                'call-method)
                                                               (cons _%$%hd2921329234%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons (cons (gx#datum->syntax '#f 'quote)
                                         (cons _%$%hd2921629244%_ '()))
                                   (cons (cons (gx#datum->syntax '#f '@list)
                                               (foldr (lambda (_%$%g2926729270%_
                                                               _%$%g2926829273%_)
                                                        (cons _%$%g2926729270%_
                                                              _%$%g2926829273%_))
                                                      '()
                                                      _%$%g2868029179%_))
                                         '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g2920829223%_
                                                      _%$%g2920929227%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g2920829223%_
                                              _%$%g2920929227%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g2920829223%_ _%$%g2920929227%_)))))
                            (__tmp31029
                             (let ()
                               (declare (not safe))
                               (_%split-dotted28672%_ _%$%g2868129180%_))))
                       (declare (not safe))
                       (_%$%g2920729276%_ __tmp31029))))
                  (_%__kont3041230413%_
                   (lambda (_%$%g2870029021%_ _%$%g2870129023%_)
                     (let* ((_%$%g2904029055%_
                             (lambda (_%$%g2904129051%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g2904129051%_)))
                            (_%$%g2903929108%_
                             (lambda (_%$%g2904129059%_)
                               (if (gx#stx-pair? _%$%g2904129059%_)
                                   (let ((_%$%e2904429062%_
                                          (gx#syntax-e _%$%g2904129059%_)))
                                     (let ((_%$%hd2904529066%_
                                            (##car _%$%e2904429062%_))
                                           (_%$%tl2904629069%_
                                            (##cdr _%$%e2904429062%_)))
                                       (if (gx#stx-pair? _%$%tl2904629069%_)
                                           (let ((_%$%e2904729072%_
                                                  (gx#syntax-e
                                                   _%$%tl2904629069%_)))
                                             (let ((_%$%hd2904829076%_
                                                    (##car _%$%e2904729072%_))
                                                   (_%$%tl2904929079%_
                                                    (##cdr _%$%e2904729072%_)))
                                               (if (gx#stx-null?
                                                    _%$%tl2904929079%_)
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'call-method)
                                                         (cons _%$%hd2904529066%_
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    'quote)
                                   (cons _%$%hd2904829076%_ '()))
                             (foldr (lambda (_%$%g2909929102%_
                                             _%$%g2910029105%_)
                                      (cons _%$%g2909929102%_
                                            _%$%g2910029105%_))
                                    '()
                                    _%$%g2870029021%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g2904029055%_
                                                      _%$%g2904129059%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g2904029055%_
                                              _%$%g2904129059%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g2904029055%_ _%$%g2904129059%_)))))
                            (__tmp31030
                             (let ()
                               (declare (not safe))
                               (_%split-dotted28672%_ _%$%g2870129023%_))))
                       (declare (not safe))
                       (_%$%g2903929108%_ __tmp31030))))
                  (_%__kont3041630417%_
                   (lambda (_%$%g2871728927%_
                            _%$%g2871828929%_
                            _%$%g2871928930%_)
                     (cons (gx#datum->syntax '#f 'apply)
                           (cons (gx#datum->syntax '#f 'call-method)
                                 (cons _%$%g2871828929%_
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'quote)
                                                   (cons _%$%g2871928930%_
                                                         '()))
                                             (cons (cons (gx#datum->syntax
                                                          '#f
                                                          '@list)
                                                         (foldr (lambda (_%$%g2895728960%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%g2895828963%_)
                          (cons _%$%g2895728960%_ _%$%g2895828963%_))
                        '()
                        _%$%g2871728927%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '())))))))
                  (_%__kont3042030421%_
                   (lambda (_%$%g2873828829%_
                            _%$%g2873928831%_
                            _%$%g2874028832%_)
                     (cons (gx#datum->syntax '#f 'call-method)
                           (cons _%$%g2873928831%_
                                 (cons (cons (gx#datum->syntax '#f 'quote)
                                             (cons _%$%g2874028832%_ '()))
                                       (foldr (lambda (_%$%g2885328856%_
                                                       _%$%g2885428859%_)
                                                (cons _%$%g2885328856%_
                                                      _%$%g2885428859%_))
                                              '()
                                              _%$%g2873828829%_)))))))
              (let* ((_%__match3052430525%_
                      (lambda (_%$%e2874128771%_
                               _%$%hd2874228775%_
                               _%$%tl2874328778%_
                               _%$%e2874428781%_
                               _%$%hd2874528785%_
                               _%$%tl2874628788%_
                               _%$%e2874728791%_
                               _%$%hd2874828795%_
                               _%$%tl2874928798%_
                               _%__splice3042230423%_
                               _%$%target2875028801%_
                               _%$%tl2875228804%_)
                        (letrec ((_%$%loop2875328807%_
                                  (lambda (_%$%hd2875128811%_
                                           _%$%arg2875728814%_)
                                    (if (gx#stx-pair? _%$%hd2875128811%_)
                                        (let ((_%$%e2875428816%_
                                               (gx#syntax-e
                                                _%$%hd2875128811%_)))
                                          (let ((_%$%lp-tl2875628823%_
                                                 (##cdr _%$%e2875428816%_))
                                                (_%$%lp-hd2875528820%_
                                                 (##car _%$%e2875428816%_)))
                                            (let ((__tmp31031
                                                   (cons _%$%lp-hd2875528820%_
                                                         _%$%arg2875728814%_)))
                                              (declare (not safe))
                                              (_%$%loop2875328807%_
                                               _%$%lp-tl2875628823%_
                                               __tmp31031))))
                                        (let ((_%$%arg2875828826%_
                                               (reverse _%$%arg2875728814%_)))
                                          (let ((_%$%g2873828829%_
                                                 _%$%arg2875828826%_)
                                                (_%$%g2873928831%_
                                                 _%$%hd2874828795%_)
                                                (_%$%g2874028832%_
                                                 _%$%hd2874528785%_))
                                            (if (gx#identifier?
                                                 _%$%g2874028832%_)
                                                (_%__kont3042030421%_
                                                 _%$%g2873828829%_
                                                 _%$%g2873928831%_
                                                 _%$%g2874028832%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g2867728764%_)))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop2875328807%_
                             _%$%target2875028801%_
                             '())))))
                     (_%__match3049830499%_
                      (lambda (_%$%e2872028869%_
                               _%$%hd2872128873%_
                               _%$%tl2872228876%_
                               _%$%e2872328879%_
                               _%$%hd2872428883%_
                               _%$%tl2872528886%_
                               _%$%e2872628889%_
                               _%$%hd2872728893%_
                               _%$%tl2872828896%_
                               _%__splice3041830419%_
                               _%$%target2872928899%_
                               _%$%tl2873128902%_)
                        (letrec ((_%$%loop2873228905%_
                                  (lambda (_%$%hd2873028909%_
                                           _%$%arg2873628912%_)
                                    (if (gx#stx-pair? _%$%hd2873028909%_)
                                        (let ((_%$%e2873328914%_
                                               (gx#syntax-e
                                                _%$%hd2873028909%_)))
                                          (let ((_%$%lp-tl2873528921%_
                                                 (##cdr _%$%e2873328914%_))
                                                (_%$%lp-hd2873428918%_
                                                 (##car _%$%e2873328914%_)))
                                            (let ((__tmp31032
                                                   (cons _%$%lp-hd2873428918%_
                                                         _%$%arg2873628912%_)))
                                              (declare (not safe))
                                              (_%$%loop2873228905%_
                                               _%$%lp-tl2873528921%_
                                               __tmp31032))))
                                        (let ((_%$%arg2873728924%_
                                               (reverse _%$%arg2873628912%_)))
                                          (let ((_%$%g2871728927%_
                                                 _%$%arg2873728924%_)
                                                (_%$%g2871828929%_
                                                 _%$%hd2872728893%_)
                                                (_%$%g2871928930%_
                                                 _%$%hd2872428883%_))
                                            (if (and (gx#identifier?
                                                      _%$%g2871928930%_)
                                                     (gx#stx-ormap
                                                      gx#ellipsis?
                                                      (foldr (lambda (_%$%g2894928952%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g2895028955%_)
                       (cons _%$%g2894928952%_ _%$%g2895028955%_))
                     '()
                     _%$%g2871728927%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont3041630417%_
                                                 _%$%g2871728927%_
                                                 _%$%g2871828929%_
                                                 _%$%g2871928930%_)
                                                (_%__match3052430525%_
                                                 _%$%e2872028869%_
                                                 _%$%hd2872128873%_
                                                 _%$%tl2872228876%_
                                                 _%$%e2872328879%_
                                                 _%$%hd2872428883%_
                                                 _%$%tl2872528886%_
                                                 _%$%e2872628889%_
                                                 _%$%hd2872728893%_
                                                 _%$%tl2872828896%_
                                                 _%__splice3041830419%_
                                                 _%$%target2872928899%_
                                                 _%$%tl2873128902%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop2873228905%_
                             _%$%target2872928899%_
                             '())))))
                     (_%__match3048430485%_
                      (lambda (_%$%e2872028869%_
                               _%$%hd2872128873%_
                               _%$%tl2872228876%_
                               _%$%e2872328879%_
                               _%$%hd2872428883%_
                               _%$%tl2872528886%_)
                        (if (gx#stx-pair? _%$%tl2872528886%_)
                            (let ((_%$%e2872628889%_
                                   (gx#syntax-e _%$%tl2872528886%_)))
                              (let ((_%$%tl2872828896%_
                                     (##cdr _%$%e2872628889%_))
                                    (_%$%hd2872728893%_
                                     (##car _%$%e2872628889%_)))
                                (if (gx#stx-pair/null? _%$%tl2872828896%_)
                                    (let ((_%__splice3041830419%_
                                           (gx#syntax-split-splice->vector
                                            _%$%tl2872828896%_
                                            '0)))
                                      (let ((_%$%tl2873128902%_
                                             (##vector-ref
                                              _%__splice3041830419%_
                                              '1))
                                            (_%$%target2872928899%_
                                             (##vector-ref
                                              _%__splice3041830419%_
                                              '0)))
                                        (if (gx#stx-null? _%$%tl2873128902%_)
                                            (_%__match3049830499%_
                                             _%$%e2872028869%_
                                             _%$%hd2872128873%_
                                             _%$%tl2872228876%_
                                             _%$%e2872328879%_
                                             _%$%hd2872428883%_
                                             _%$%tl2872528886%_
                                             _%$%e2872628889%_
                                             _%$%hd2872728893%_
                                             _%$%tl2872828896%_
                                             _%__splice3041830419%_
                                             _%$%target2872928899%_
                                             _%$%tl2873128902%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2867728764%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g2867728764%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g2867728764%_)))))
                     (_%__match3047230473%_
                      (lambda (_%$%e2870228973%_
                               _%$%hd2870328977%_
                               _%$%tl2870428980%_
                               _%$%e2870528983%_
                               _%$%hd2870628987%_
                               _%$%tl2870728990%_
                               _%__splice3041430415%_
                               _%$%target2870828993%_
                               _%$%tl2871028996%_)
                        (letrec ((_%$%loop2871128999%_
                                  (lambda (_%$%hd2870929003%_
                                           _%$%arg2871529006%_)
                                    (if (gx#stx-pair? _%$%hd2870929003%_)
                                        (let ((_%$%e2871229008%_
                                               (gx#syntax-e
                                                _%$%hd2870929003%_)))
                                          (let ((_%$%lp-tl2871429015%_
                                                 (##cdr _%$%e2871229008%_))
                                                (_%$%lp-hd2871329012%_
                                                 (##car _%$%e2871229008%_)))
                                            (let ((__tmp31033
                                                   (cons _%$%lp-hd2871329012%_
                                                         _%$%arg2871529006%_)))
                                              (declare (not safe))
                                              (_%$%loop2871128999%_
                                               _%$%lp-tl2871429015%_
                                               __tmp31033))))
                                        (let ((_%$%arg2871629018%_
                                               (reverse _%$%arg2871529006%_)))
                                          (let ((_%$%g2870029021%_
                                                 _%$%arg2871629018%_)
                                                (_%$%g2870129023%_
                                                 _%$%hd2870628987%_))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (_%dotted-identifier?28670%_
                                                   _%$%g2870129023%_))
                                                (_%__kont3041230413%_
                                                 _%$%g2870029021%_
                                                 _%$%g2870129023%_)
                                                (_%__match3048430485%_
                                                 _%$%e2870228973%_
                                                 _%$%hd2870328977%_
                                                 _%$%tl2870428980%_
                                                 _%$%e2870528983%_
                                                 _%$%hd2870628987%_
                                                 _%$%tl2870728990%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop2871128999%_
                             _%$%target2870828993%_
                             '())))))
                     (_%__match3047030471%_
                      (lambda (_%$%e2870228973%_
                               _%$%hd2870328977%_
                               _%$%tl2870428980%_
                               _%$%e2870528983%_
                               _%$%hd2870628987%_
                               _%$%tl2870728990%_
                               _%__splice3041430415%_
                               _%$%target2870828993%_
                               _%$%tl2871028996%_)
                        (if (gx#stx-null? _%$%tl2871028996%_)
                            (_%__match3047230473%_
                             _%$%e2870228973%_
                             _%$%hd2870328977%_
                             _%$%tl2870428980%_
                             _%$%e2870528983%_
                             _%$%hd2870628987%_
                             _%$%tl2870728990%_
                             _%__splice3041430415%_
                             _%$%target2870828993%_
                             _%$%tl2871028996%_)
                            (_%__match3048430485%_
                             _%$%e2870228973%_
                             _%$%hd2870328977%_
                             _%$%tl2870428980%_
                             _%$%e2870528983%_
                             _%$%hd2870628987%_
                             _%$%tl2870728990%_))))
                     (_%__match3045230453%_
                      (lambda (_%$%e2868229119%_
                               _%$%hd2868329123%_
                               _%$%tl2868429126%_
                               _%$%e2868529129%_
                               _%$%hd2868629133%_
                               _%$%tl2868729136%_
                               _%__splice3041030411%_
                               _%$%target2868829139%_
                               _%$%tl2869029142%_
                               _%$%e2869729145%_
                               _%$%hd2869829149%_
                               _%$%tl2869929152%_)
                        (letrec ((_%$%loop2869129155%_
                                  (lambda (_%$%hd2868929159%_
                                           _%$%arg2869529162%_)
                                    (if (gx#stx-pair? _%$%hd2868929159%_)
                                        (let ((_%$%e2869229164%_
                                               (gx#syntax-e
                                                _%$%hd2868929159%_)))
                                          (let ((_%$%lp-tl2869429171%_
                                                 (##cdr _%$%e2869229164%_))
                                                (_%$%lp-hd2869329168%_
                                                 (##car _%$%e2869229164%_)))
                                            (let ((__tmp31034
                                                   (cons _%$%lp-hd2869329168%_
                                                         _%$%arg2869529162%_)))
                                              (declare (not safe))
                                              (_%$%loop2869129155%_
                                               _%$%lp-tl2869429171%_
                                               __tmp31034))))
                                        (let ((_%$%arg2869629174%_
                                               (reverse _%$%arg2869529162%_)))
                                          (let ((_%$%g2867929177%_
                                                 _%$%hd2869829149%_)
                                                (_%$%g2868029179%_
                                                 _%$%arg2869629174%_)
                                                (_%$%g2868129180%_
                                                 _%$%hd2868629133%_))
                                            (if (and (let ()
                                                       (declare (not safe))
                                                       (_%dotted-identifier?28670%_
                                                        _%$%g2868129180%_))
                                                     (gx#stx-ormap
                                                      gx#ellipsis?
                                                      (foldr (lambda (_%$%g2919929202%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g2920029205%_)
                       (cons _%$%g2919929202%_ _%$%g2920029205%_))
                     '()
                     _%$%g2868029179%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont3040830409%_
                                                 _%$%g2867929177%_
                                                 _%$%g2868029179%_
                                                 _%$%g2868129180%_)
                                                (let ((_%__splice3041430415%_
                                                       (gx#syntax-split-splice->vector
                                                        _%$%tl2868729136%_
                                                        '0)))
                                                  (let ((_%$%tl2871028996%_
                                                         (##vector-ref
                                                          _%__splice3041430415%_
                                                          '1))
                                                        (_%$%target2870828993%_
                                                         (##vector-ref
                                                          _%__splice3041430415%_
                                                          '0)))
                                                    (_%__match3047030471%_
                                                     _%$%e2868229119%_
                                                     _%$%hd2868329123%_
                                                     _%$%tl2868429126%_
                                                     _%$%e2868529129%_
                                                     _%$%hd2868629133%_
                                                     _%$%tl2868729136%_
                                                     _%__splice3041430415%_
                                                     _%$%target2870828993%_
                                                     _%$%tl2871028996%_))))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop2869129155%_
                             _%$%target2868829139%_
                             '()))))))
                (if (gx#stx-pair? _%__stx3040530407%_)
                    (let ((_%$%e2868229119%_
                           (gx#syntax-e _%__stx3040530407%_)))
                      (let ((_%$%tl2868429126%_ (##cdr _%$%e2868229119%_))
                            (_%$%hd2868329123%_ (##car _%$%e2868229119%_)))
                        (if (gx#stx-pair? _%$%tl2868429126%_)
                            (let ((_%$%e2868529129%_
                                   (gx#syntax-e _%$%tl2868429126%_)))
                              (let ((_%$%tl2868729136%_
                                     (##cdr _%$%e2868529129%_))
                                    (_%$%hd2868629133%_
                                     (##car _%$%e2868529129%_)))
                                (if (gx#stx-pair/null? _%$%tl2868729136%_)
                                    (if (fx>= (gx#stx-length
                                               _%$%tl2868729136%_)
                                              '1)
                                        (let ((_%__splice3041030411%_
                                               (gx#syntax-split-splice->vector
                                                _%$%tl2868729136%_
                                                '1)))
                                          (let ((_%$%tl2869029142%_
                                                 (##vector-ref
                                                  _%__splice3041030411%_
                                                  '1))
                                                (_%$%target2868829139%_
                                                 (##vector-ref
                                                  _%__splice3041030411%_
                                                  '0)))
                                            (if (gx#stx-pair?
                                                 _%$%tl2869029142%_)
                                                (let ((_%$%e2869729145%_
                                                       (gx#syntax-e
                                                        _%$%tl2869029142%_)))
                                                  (let ((_%$%tl2869929152%_
                                                         (##cdr _%$%e2869729145%_))
                                                        (_%$%hd2869829149%_
                                                         (##car _%$%e2869729145%_)))
                                                    (if (gx#stx-null?
                                                         _%$%tl2869929152%_)
                                                        (_%__match3045230453%_
                                                         _%$%e2868229119%_
                                                         _%$%hd2868329123%_
                                                         _%$%tl2868429126%_
                                                         _%$%e2868529129%_
                                                         _%$%hd2868629133%_
                                                         _%$%tl2868729136%_
                                                         _%__splice3041030411%_
                                                         _%$%target2868829139%_
                                                         _%$%tl2869029142%_
                                                         _%$%e2869729145%_
                                                         _%$%hd2869829149%_
                                                         _%$%tl2869929152%_)
                                                        (let ((_%__splice3041430415%_
                                                               (gx#syntax-split-splice->vector
                                                                _%$%tl2868729136%_
                                                                '0)))
                                                          (let ((_%$%tl2871028996%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##vector-ref _%__splice3041430415%_ '1))
                        (_%$%target2870828993%_
                         (##vector-ref _%__splice3041430415%_ '0)))
                    (_%__match3047030471%_
                     _%$%e2868229119%_
                     _%$%hd2868329123%_
                     _%$%tl2868429126%_
                     _%$%e2868529129%_
                     _%$%hd2868629133%_
                     _%$%tl2868729136%_
                     _%__splice3041430415%_
                     _%$%target2870828993%_
                     _%$%tl2871028996%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%__splice3041430415%_
                                                       (gx#syntax-split-splice->vector
                                                        _%$%tl2868729136%_
                                                        '0)))
                                                  (let ((_%$%tl2871028996%_
                                                         (##vector-ref
                                                          _%__splice3041430415%_
                                                          '1))
                                                        (_%$%target2870828993%_
                                                         (##vector-ref
                                                          _%__splice3041430415%_
                                                          '0)))
                                                    (_%__match3047030471%_
                                                     _%$%e2868229119%_
                                                     _%$%hd2868329123%_
                                                     _%$%tl2868429126%_
                                                     _%$%e2868529129%_
                                                     _%$%hd2868629133%_
                                                     _%$%tl2868729136%_
                                                     _%__splice3041430415%_
                                                     _%$%target2870828993%_
                                                     _%$%tl2871028996%_))))))
                                        (let ((_%__splice3041430415%_
                                               (gx#syntax-split-splice->vector
                                                _%$%tl2868729136%_
                                                '0)))
                                          (let ((_%$%tl2871028996%_
                                                 (##vector-ref
                                                  _%__splice3041430415%_
                                                  '1))
                                                (_%$%target2870828993%_
                                                 (##vector-ref
                                                  _%__splice3041430415%_
                                                  '0)))
                                            (_%__match3047030471%_
                                             _%$%e2868229119%_
                                             _%$%hd2868329123%_
                                             _%$%tl2868429126%_
                                             _%$%e2868529129%_
                                             _%$%hd2868629133%_
                                             _%$%tl2868729136%_
                                             _%__splice3041430415%_
                                             _%$%target2870828993%_
                                             _%$%tl2871028996%_))))
                                    (_%__match3048430485%_
                                     _%$%e2868229119%_
                                     _%$%hd2868329123%_
                                     _%$%tl2868429126%_
                                     _%$%e2868529129%_
                                     _%$%hd2868629133%_
                                     _%$%tl2868729136%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%g2867728764%_)))))
                    (let () (declare (not safe)) (_%$%g2867728764%_)))))))))
    (define |gerbil/core/mop~MOP-4[:0:]#@|
      (lambda (_%$stx29308%_)
        (let* ((_%__stx3052730529%_ _%$stx29308%_)
               (_%$%g2931329353%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx3052730529%_))))
          (let ((_%__kont3053030531%_
                 (lambda (_%$%g2931529489%_ _%$%g2931629491%_)
                   (cons (gx#datum->syntax '#f 'slot-ref)
                         (cons _%$%g2931629491%_
                               (cons (cons (gx#datum->syntax '#f 'quote)
                                           (cons _%$%g2931529489%_ '()))
                                     '())))))
                (_%__kont3053230533%_
                 (lambda (_%$%g2932629418%_
                          _%$%g2932729420%_
                          _%$%g2932829421%_
                          _%$%g2932929422%_)
                   (cons _%$%g2932929422%_
                         (cons (cons _%$%g2932929422%_
                                     (cons _%$%g2932829421%_
                                           (cons _%$%g2932729420%_ '())))
                               (foldr (lambda (_%$%g2944329446%_
                                               _%$%g2944429449%_)
                                        (cons _%$%g2944329446%_
                                              _%$%g2944429449%_))
                                      '()
                                      _%$%g2932629418%_))))))
            (let* ((_%__match3058230583%_
                    (lambda (_%$%e2933029360%_
                             _%$%hd2933129364%_
                             _%$%tl2933229367%_
                             _%$%e2933329370%_
                             _%$%hd2933429374%_
                             _%$%tl2933529377%_
                             _%$%e2933629380%_
                             _%$%hd2933729384%_
                             _%$%tl2933829387%_
                             _%__splice3053430535%_
                             _%$%target2933929390%_
                             _%$%tl2934129393%_)
                      (letrec ((_%$%loop2934229396%_
                                (lambda (_%$%hd2934029400%_
                                         _%$%rest2934629403%_)
                                  (if (gx#stx-pair? _%$%hd2934029400%_)
                                      (let ((_%$%e2934329405%_
                                             (gx#syntax-e _%$%hd2934029400%_)))
                                        (let ((_%$%lp-tl2934529412%_
                                               (##cdr _%$%e2934329405%_))
                                              (_%$%lp-hd2934429409%_
                                               (##car _%$%e2934329405%_)))
                                          (let ((__tmp31035
                                                 (cons _%$%lp-hd2934429409%_
                                                       _%$%rest2934629403%_)))
                                            (declare (not safe))
                                            (_%$%loop2934229396%_
                                             _%$%lp-tl2934529412%_
                                             __tmp31035))))
                                      (let ((_%$%rest2934729415%_
                                             (reverse _%$%rest2934629403%_)))
                                        (_%__kont3053230533%_
                                         _%$%rest2934729415%_
                                         _%$%hd2933729384%_
                                         _%$%hd2933429374%_
                                         _%$%hd2933129364%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop2934229396%_ _%$%target2933929390%_ '())))))
                   (_%__match3057430575%_
                    (lambda (_%$%e2933029360%_
                             _%$%hd2933129364%_
                             _%$%tl2933229367%_
                             _%$%e2933329370%_
                             _%$%hd2933429374%_
                             _%$%tl2933529377%_
                             _%$%e2933629380%_
                             _%$%hd2933729384%_
                             _%$%tl2933829387%_)
                      (if (gx#stx-pair/null? _%$%tl2933829387%_)
                          (let ((_%__splice3053430535%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl2933829387%_
                                  '0)))
                            (let ((_%$%tl2934129393%_
                                   (##vector-ref _%__splice3053430535%_ '1))
                                  (_%$%target2933929390%_
                                   (##vector-ref _%__splice3053430535%_ '0)))
                              (if (gx#stx-null? _%$%tl2934129393%_)
                                  (_%__match3058230583%_
                                   _%$%e2933029360%_
                                   _%$%hd2933129364%_
                                   _%$%tl2933229367%_
                                   _%$%e2933329370%_
                                   _%$%hd2933429374%_
                                   _%$%tl2933529377%_
                                   _%$%e2933629380%_
                                   _%$%hd2933729384%_
                                   _%$%tl2933829387%_
                                   _%__splice3053430535%_
                                   _%$%target2933929390%_
                                   _%$%tl2934129393%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2931329353%_)))))
                          (let () (declare (not safe)) (_%$%g2931329353%_)))))
                   (_%__match3055630557%_
                    (lambda (_%$%e2931729459%_
                             _%$%hd2931829463%_
                             _%$%tl2931929466%_
                             _%$%e2932029469%_
                             _%$%hd2932129473%_
                             _%$%tl2932229476%_
                             _%$%e2932329479%_
                             _%$%hd2932429483%_
                             _%$%tl2932529486%_)
                      (let ((_%$%g2931529489%_ _%$%hd2932429483%_)
                            (_%$%g2931629491%_ _%$%hd2932129473%_))
                        (if (gx#identifier? _%$%g2931529489%_)
                            (_%__kont3053030531%_
                             _%$%g2931529489%_
                             _%$%g2931629491%_)
                            (_%__match3057430575%_
                             _%$%e2931729459%_
                             _%$%hd2931829463%_
                             _%$%tl2931929466%_
                             _%$%e2932029469%_
                             _%$%hd2932129473%_
                             _%$%tl2932229476%_
                             _%$%e2932329479%_
                             _%$%hd2932429483%_
                             _%$%tl2932529486%_))))))
              (if (gx#stx-pair? _%__stx3052730529%_)
                  (let ((_%$%e2931729459%_ (gx#syntax-e _%__stx3052730529%_)))
                    (let ((_%$%tl2931929466%_ (##cdr _%$%e2931729459%_))
                          (_%$%hd2931829463%_ (##car _%$%e2931729459%_)))
                      (if (gx#stx-pair? _%$%tl2931929466%_)
                          (let ((_%$%e2932029469%_
                                 (gx#syntax-e _%$%tl2931929466%_)))
                            (let ((_%$%tl2932229476%_
                                   (##cdr _%$%e2932029469%_))
                                  (_%$%hd2932129473%_
                                   (##car _%$%e2932029469%_)))
                              (if (gx#stx-pair? _%$%tl2932229476%_)
                                  (let ((_%$%e2932329479%_
                                         (gx#syntax-e _%$%tl2932229476%_)))
                                    (let ((_%$%tl2932529486%_
                                           (##cdr _%$%e2932329479%_))
                                          (_%$%hd2932429483%_
                                           (##car _%$%e2932329479%_)))
                                      (if (gx#stx-null? _%$%tl2932529486%_)
                                          (_%__match3055630557%_
                                           _%$%e2931729459%_
                                           _%$%hd2931829463%_
                                           _%$%tl2931929466%_
                                           _%$%e2932029469%_
                                           _%$%hd2932129473%_
                                           _%$%tl2932229476%_
                                           _%$%e2932329479%_
                                           _%$%hd2932429483%_
                                           _%$%tl2932529486%_)
                                          (_%__match3057430575%_
                                           _%$%e2931729459%_
                                           _%$%hd2931829463%_
                                           _%$%tl2931929466%_
                                           _%$%e2932029469%_
                                           _%$%hd2932129473%_
                                           _%$%tl2932229476%_
                                           _%$%e2932329479%_
                                           _%$%hd2932429483%_
                                           _%$%tl2932529486%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2931329353%_)))))
                          (let () (declare (not safe)) (_%$%g2931329353%_)))))
                  (let () (declare (not safe)) (_%$%g2931329353%_))))))))
    (define |gerbil/core/mop~MOP-4[:0:]#@-set!|
      (lambda (_%$stx29511%_)
        (let* ((_%__stx3058530587%_ _%$stx29511%_)
               (_%$%g2951629568%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx3058530587%_))))
          (let ((_%__kont3058830589%_
                 (lambda (_%$%g2951829742%_
                          _%$%g2951929744%_
                          _%$%g2952029745%_)
                   (cons (gx#datum->syntax '#f 'slot-set!)
                         (cons _%$%g2952029745%_
                               (cons (cons (gx#datum->syntax '#f 'quote)
                                           (cons _%$%g2951929744%_ '()))
                                     (cons _%$%g2951829742%_ '()))))))
                (_%__kont3059030591%_
                 (lambda (_%$%g2953329653%_
                          _%$%g2953429655%_
                          _%$%g2953529656%_
                          _%$%g2953629657%_
                          _%$%g2953729658%_
                          _%$%g2953829659%_)
                   (cons _%$%g2953829659%_
                         (cons (cons (gx#datum->syntax '#f '@)
                                     (cons _%$%g2953729658%_
                                           (cons _%$%g2953629657%_
                                                 (foldr (lambda (_%$%g2968629689%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g2968729692%_)
                  (cons _%$%g2968629689%_ _%$%g2968729692%_))
                '()
                _%$%g2953529656%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               (cons _%$%g2953429655%_
                                     (cons _%$%g2953329653%_ '())))))))
            (let* ((_%__match3066030661%_
                    (lambda (_%$%e2953929575%_
                             _%$%hd2954029579%_
                             _%$%tl2954129582%_
                             _%$%e2954229585%_
                             _%$%hd2954329589%_
                             _%$%tl2954429592%_
                             _%$%e2954529595%_
                             _%$%hd2954629599%_
                             _%$%tl2954729602%_
                             _%__splice3059230593%_
                             _%$%target2954829605%_
                             _%$%tl2955029608%_
                             _%$%e2955729611%_
                             _%$%hd2955829615%_
                             _%$%tl2955929618%_
                             _%$%e2956029621%_
                             _%$%hd2956129625%_
                             _%$%tl2956229628%_)
                      (letrec ((_%$%loop2955129631%_
                                (lambda (_%$%hd2954929635%_
                                         _%$%path2955529638%_)
                                  (if (gx#stx-pair? _%$%hd2954929635%_)
                                      (let ((_%$%e2955229640%_
                                             (gx#syntax-e _%$%hd2954929635%_)))
                                        (let ((_%$%lp-tl2955429647%_
                                               (##cdr _%$%e2955229640%_))
                                              (_%$%lp-hd2955329644%_
                                               (##car _%$%e2955229640%_)))
                                          (let ((__tmp31036
                                                 (cons _%$%lp-hd2955329644%_
                                                       _%$%path2955529638%_)))
                                            (declare (not safe))
                                            (_%$%loop2955129631%_
                                             _%$%lp-tl2955429647%_
                                             __tmp31036))))
                                      (let ((_%$%path2955629650%_
                                             (reverse _%$%path2955529638%_)))
                                        (_%__kont3059030591%_
                                         _%$%hd2956129625%_
                                         _%$%hd2955829615%_
                                         _%$%path2955629650%_
                                         _%$%hd2954629599%_
                                         _%$%hd2954329589%_
                                         _%$%hd2954029579%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop2955129631%_ _%$%target2954829605%_ '())))))
                   (_%__match3063830639%_
                    (lambda (_%$%e2953929575%_
                             _%$%hd2954029579%_
                             _%$%tl2954129582%_
                             _%$%e2954229585%_
                             _%$%hd2954329589%_
                             _%$%tl2954429592%_
                             _%$%e2954529595%_
                             _%$%hd2954629599%_
                             _%$%tl2954729602%_)
                      (if (gx#stx-pair/null? _%$%tl2954729602%_)
                          (if (fx>= (gx#stx-length _%$%tl2954729602%_) '2)
                              (let ((_%__splice3059230593%_
                                     (gx#syntax-split-splice->vector
                                      _%$%tl2954729602%_
                                      '2)))
                                (let ((_%$%tl2955029608%_
                                       (##vector-ref
                                        _%__splice3059230593%_
                                        '1))
                                      (_%$%target2954829605%_
                                       (##vector-ref
                                        _%__splice3059230593%_
                                        '0)))
                                  (if (gx#stx-pair? _%$%tl2955029608%_)
                                      (let ((_%$%e2955729611%_
                                             (gx#syntax-e _%$%tl2955029608%_)))
                                        (let ((_%$%tl2955929618%_
                                               (##cdr _%$%e2955729611%_))
                                              (_%$%hd2955829615%_
                                               (##car _%$%e2955729611%_)))
                                          (if (gx#stx-pair? _%$%tl2955929618%_)
                                              (let ((_%$%e2956029621%_
                                                     (gx#syntax-e
                                                      _%$%tl2955929618%_)))
                                                (let ((_%$%tl2956229628%_
                                                       (##cdr _%$%e2956029621%_))
                                                      (_%$%hd2956129625%_
                                                       (##car _%$%e2956029621%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl2956229628%_)
                                                      (_%__match3066030661%_
                                                       _%$%e2953929575%_
                                                       _%$%hd2954029579%_
                                                       _%$%tl2954129582%_
                                                       _%$%e2954229585%_
                                                       _%$%hd2954329589%_
                                                       _%$%tl2954429592%_
                                                       _%$%e2954529595%_
                                                       _%$%hd2954629599%_
                                                       _%$%tl2954729602%_
                                                       _%__splice3059230593%_
                                                       _%$%target2954829605%_
                                                       _%$%tl2955029608%_
                                                       _%$%e2955729611%_
                                                       _%$%hd2955829615%_
                                                       _%$%tl2955929618%_
                                                       _%$%e2956029621%_
                                                       _%$%hd2956129625%_
                                                       _%$%tl2956229628%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%g2951629568%_)))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g2951629568%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g2951629568%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g2951629568%_)))
                          (let () (declare (not safe)) (_%$%g2951629568%_)))))
                   (_%__match3062030621%_
                    (lambda (_%$%e2952129702%_
                             _%$%hd2952229706%_
                             _%$%tl2952329709%_
                             _%$%e2952429712%_
                             _%$%hd2952529716%_
                             _%$%tl2952629719%_
                             _%$%e2952729722%_
                             _%$%hd2952829726%_
                             _%$%tl2952929729%_
                             _%$%e2953029732%_
                             _%$%hd2953129736%_
                             _%$%tl2953229739%_)
                      (let ((_%$%g2951829742%_ _%$%hd2953129736%_)
                            (_%$%g2951929744%_ _%$%hd2952829726%_)
                            (_%$%g2952029745%_ _%$%hd2952529716%_))
                        (if (gx#identifier? _%$%g2951929744%_)
                            (_%__kont3058830589%_
                             _%$%g2951829742%_
                             _%$%g2951929744%_
                             _%$%g2952029745%_)
                            (_%__match3063830639%_
                             _%$%e2952129702%_
                             _%$%hd2952229706%_
                             _%$%tl2952329709%_
                             _%$%e2952429712%_
                             _%$%hd2952529716%_
                             _%$%tl2952629719%_
                             _%$%e2952729722%_
                             _%$%hd2952829726%_
                             _%$%tl2952929729%_))))))
              (if (gx#stx-pair? _%__stx3058530587%_)
                  (let ((_%$%e2952129702%_ (gx#syntax-e _%__stx3058530587%_)))
                    (let ((_%$%tl2952329709%_ (##cdr _%$%e2952129702%_))
                          (_%$%hd2952229706%_ (##car _%$%e2952129702%_)))
                      (if (gx#stx-pair? _%$%tl2952329709%_)
                          (let ((_%$%e2952429712%_
                                 (gx#syntax-e _%$%tl2952329709%_)))
                            (let ((_%$%tl2952629719%_
                                   (##cdr _%$%e2952429712%_))
                                  (_%$%hd2952529716%_
                                   (##car _%$%e2952429712%_)))
                              (if (gx#stx-pair? _%$%tl2952629719%_)
                                  (let ((_%$%e2952729722%_
                                         (gx#syntax-e _%$%tl2952629719%_)))
                                    (let ((_%$%tl2952929729%_
                                           (##cdr _%$%e2952729722%_))
                                          (_%$%hd2952829726%_
                                           (##car _%$%e2952729722%_)))
                                      (if (gx#stx-pair? _%$%tl2952929729%_)
                                          (let ((_%$%e2953029732%_
                                                 (gx#syntax-e
                                                  _%$%tl2952929729%_)))
                                            (let ((_%$%tl2953229739%_
                                                   (##cdr _%$%e2953029732%_))
                                                  (_%$%hd2953129736%_
                                                   (##car _%$%e2953029732%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl2953229739%_)
                                                  (_%__match3062030621%_
                                                   _%$%e2952129702%_
                                                   _%$%hd2952229706%_
                                                   _%$%tl2952329709%_
                                                   _%$%e2952429712%_
                                                   _%$%hd2952529716%_
                                                   _%$%tl2952629719%_
                                                   _%$%e2952729722%_
                                                   _%$%hd2952829726%_
                                                   _%$%tl2952929729%_
                                                   _%$%e2953029732%_
                                                   _%$%hd2953129736%_
                                                   _%$%tl2953229739%_)
                                                  (_%__match3063830639%_
                                                   _%$%e2952129702%_
                                                   _%$%hd2952229706%_
                                                   _%$%tl2952329709%_
                                                   _%$%e2952429712%_
                                                   _%$%hd2952529716%_
                                                   _%$%tl2952629719%_
                                                   _%$%e2952729722%_
                                                   _%$%hd2952829726%_
                                                   _%$%tl2952929729%_))))
                                          (_%__match3063830639%_
                                           _%$%e2952129702%_
                                           _%$%hd2952229706%_
                                           _%$%tl2952329709%_
                                           _%$%e2952429712%_
                                           _%$%hd2952529716%_
                                           _%$%tl2952629719%_
                                           _%$%e2952729722%_
                                           _%$%hd2952829726%_
                                           _%$%tl2952929729%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2951629568%_)))))
                          (let () (declare (not safe)) (_%$%g2951629568%_)))))
                  (let () (declare (not safe)) (_%$%g2951629568%_))))))))))
