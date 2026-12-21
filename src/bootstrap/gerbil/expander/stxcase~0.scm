(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gx#syntax-pattern::t
    (let ((__tmp250173 (list gx#expander::t))
          (__tmp250172 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gx#syntax-pattern::t
       'syntax-pattern
       __tmp250173
       '(id depth)
       __tmp250172
       '#f)))
  (define gx#syntax-pattern?
    (let () (##fast-call __make-class-predicate gx#syntax-pattern::t)))
  (define gx#make-syntax-pattern
    (lambda _%$args250167%_
      (##apply make-instance gx#syntax-pattern::t _%$args250167%_)))
  (define gx#syntax-pattern-id
    (let () (##fast-call __make-class-slot-accessor gx#syntax-pattern::t 'id)))
  (define gx#syntax-pattern-depth
    (let ()
      (##fast-call __make-class-slot-accessor gx#syntax-pattern::t 'depth)))
  (define gx#syntax-pattern-e
    (let () (##fast-call __make-class-slot-accessor gx#syntax-pattern::t 'e)))
  (define gx#syntax-pattern-id-set!
    (let () (##fast-call __make-class-slot-mutator gx#syntax-pattern::t 'id)))
  (define gx#syntax-pattern-depth-set!
    (let ()
      (##fast-call __make-class-slot-mutator gx#syntax-pattern::t 'depth)))
  (define gx#syntax-pattern-e-set!
    (let () (##fast-call __make-class-slot-mutator gx#syntax-pattern::t 'e)))
  (define gx#&syntax-pattern-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gx#syntax-pattern::t
       'id)))
  (define gx#&syntax-pattern-depth
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gx#syntax-pattern::t
       'depth)))
  (define gx#&syntax-pattern-e
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gx#syntax-pattern::t
       'e)))
  (define gx#&syntax-pattern-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gx#syntax-pattern::t
       'id)))
  (define gx#&syntax-pattern-depth-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gx#syntax-pattern::t
       'depth)))
  (define gx#&syntax-pattern-e-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gx#syntax-pattern::t
       'e)))
  (define gx#syntax-pattern::apply-macro-expander
    (lambda (_%self250144%_ _%stx250145%_)
      (let ((_%self250155%_ _%self250144%_))
        (declare (not safe))
        (gx#raise-syntax-error
         '#f
         '"Identifier used out of context"
         _%stx250145%_))))
  (let ()
    (##fast-call
     bind-method!__%
     gx#syntax-pattern::t
     'apply-macro-expander
     gx#syntax-pattern::apply-macro-expander
     '#f))
  (define gx#macro-expand-syntax
    (lambda (_%stx249610%_)
      (letrec ((_%generate249612%_
                (lambda (_%e249852%_)
                  (letrec ((_%BUG249854%_
                            (lambda (_%q250020%_)
                              (let ()
                                (declare (not safe))
                                (error '"BUG: syntax; generate"
                                       _%stx249610%_
                                       _%e249852%_
                                       _%q250020%_))))
                           (_%local-pattern-e249855%_
                            (lambda (_%pat250018%_)
                              (let ((__tmp250174
                                     (##structure-ref
                                      _%pat250018%_
                                      '2
                                      gx#syntax-pattern::t
                                      '#f)))
                                (##fast-call
                                 gx#syntax-local-rewrap
                                 __tmp250174))))
                           (_%getvar249856%_
                            (lambda (_%q250014%_ _%vars250015%_)
                              (let ((__tmp250175
                                     (lambda ()
                                       (let ()
                                         (declare (not safe))
                                         (_%BUG249854%_ _%q250014%_)))))
                                (##fast-call
                                 agetq/else
                                 _%q250014%_
                                 _%vars250015%_
                                 __tmp250175))))
                           (_%getarg249857%_
                            (lambda (_%arg249980%_ _%vars249981%_)
                              (let* ((_%$%arg249982249989%_ _%arg249980%_)
                                     (_%$%E249984249993%_
                                      (lambda ()
                                        (let ()
                                          (declare (not safe))
                                          (error '"No clause matching"
                                                 _%$%arg249982249989%_
                                                 '([tag . e])))
                                        '#!void))
                                     (_%$%K249985250002%_
                                      (lambda (_%e249996%_ _%tag249997%_)
                                        (let ((_%$e249999%_ _%tag249997%_))
                                          (if (eq? 'ref _%$e249999%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%getvar249856%_
                                                 _%e249996%_
                                                 _%vars249981%_))
                                              (if (eq? 'pattern _%$e249999%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%local-pattern-e249855%_
                                                     _%e249996%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%BUG249854%_
                                                     _%arg249980%_))))))))
                                (if (pair? _%$%arg249982249989%_)
                                    (let ((_%$%hd249986250005%_
                                           (##car _%$%arg249982249989%_))
                                          (_%$%tl249987250007%_
                                           (##cdr _%$%arg249982249989%_)))
                                      (let* ((_%tag250010%_
                                              _%$%hd249986250005%_)
                                             (_%e250012%_
                                              _%$%tl249987250007%_))
                                        (declare (not safe))
                                        (_%$%K249985250002%_
                                         _%e250012%_
                                         _%tag250010%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%E249984249993%_)))))))
                    (let _%recur249859%_ ((_%e249861%_ _%e249852%_)
                                          (_%vars249862%_ '()))
                      (let* ((_%$%e249863249870%_ _%e249861%_)
                             (_%$%E249865249874%_
                              (lambda ()
                                (let ()
                                  (declare (not safe))
                                  (error '"No clause matching"
                                         _%$%e249863249870%_
                                         '([tag . body])))
                                '#!void))
                             (_%$%K249866249968%_
                              (lambda (_%body249877%_ _%tag249878%_)
                                (let ((_%$e249880%_ _%tag249878%_))
                                  (if (eq? 'datum _%$e249880%_)
                                      (let ()
                                        (declare (not safe))
                                        (gx#core-list 'quote _%body249877%_))
                                      (if (eq? 'term _%$e249880%_)
                                          (let ((_%id249883%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#syntax-local-unwrap
                                                    _%body249877%_))))
                                            (if (##structure-direct-instance-of?
                                                 _%id249883%_
                                                 'gx#identifier-wrap::t)
                                                (let ((_%marks249886%_
                                                       (##unchecked-structure-ref
                                                        _%id249883%_
                                                        '3
                                                        '#f
                                                        '#f)))
                                                  (if (null? _%marks249886%_)
                                                      (let ((__tmp250176
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#core-list 'quote _%body249877%_))))
                (declare (not safe))
                (gx#core-list 'datum->syntax '#f __tmp250176))
              (let ((__tmp250178
                     (let ()
                       (declare (not safe))
                       (gx#core-list 'quote-syntax _%body249877%_)))
                    (__tmp250177
                     (let ()
                       (declare (not safe))
                       (gx#core-list 'quote _%body249877%_))))
                (declare (not safe))
                (gx#core-list
                 'datum->syntax
                 __tmp250178
                 __tmp250177
                 '#f
                 '#f))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if (##structure-direct-instance-of?
                                                     _%id249883%_
                                                     'gx#syntax-quote::t)
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#core-list
                                                       'quote-syntax
                                                       _%body249877%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%BUG249854%_
                                                       _%e249861%_)))))
                                          (if (eq? 'pattern _%$e249880%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%local-pattern-e249855%_
                                                 _%body249877%_))
                                              (if (eq? 'ref _%$e249880%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%getvar249856%_
                                                     _%body249877%_
                                                     _%vars249862%_))
                                                  (if (eq? 'cons _%$e249880%_)
                                                      (let ((__tmp250181
                                                             (let ((__tmp250182
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (car _%body249877%_)))
                       (declare (not safe))
                       (_%recur249859%_ __tmp250182 _%vars249862%_)))
                    (__tmp250179
                     (let ((__tmp250180 (cdr _%body249877%_)))
                       (declare (not safe))
                       (_%recur249859%_ __tmp250180 _%vars249862%_))))
                (declare (not safe))
                (gx#core-list 'cons __tmp250181 __tmp250179))
              (if (eq? 'vector _%$e249880%_)
                  (let ((__tmp250183
                         (let ()
                           (declare (not safe))
                           (_%recur249859%_ _%body249877%_ _%vars249862%_))))
                    (declare (not safe))
                    (gx#core-list 'list->vector __tmp250183))
                  (if (eq? 'box _%$e249880%_)
                      (let ((__tmp250184
                             (let ()
                               (declare (not safe))
                               (_%recur249859%_
                                _%body249877%_
                                _%vars249862%_))))
                        (declare (not safe))
                        (gx#core-list 'box __tmp250184))
                      (if (eq? 'splice _%$e249880%_)
                          (let* ((_%$%body249889249900%_ _%body249877%_)
                                 (_%$%E249891249904%_
                                  (lambda ()
                                    (let ()
                                      (declare (not safe))
                                      (error '"No clause matching"
                                             _%$%body249889249900%_
                                             '([depth hd iv . args])))
                                    '#!void))
                                 (_%$%K249892249942%_
                                  (lambda (_%args249907%_
                                           _%iv249908%_
                                           _%hd249909%_
                                           _%depth249910%_)
                                    (let* ((_%targets249916%_
                                            (map (lambda (_%$%g249911249913%_)
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%getarg249857%_
                                                      _%$%g249911249913%_
                                                      _%vars249862%_)))
                                                 _%args249907%_))
                                           (_%fold-in249918%_
                                            (let ()
                                              (##fast-call
                                               gx#gentemps
                                               _%args249907%_)))
                                           (_%fold-out249920%_
                                            (let ()
                                              (##fast-call gx#genident__0)))
                                           (_%lambda-args249922%_
                                            (append _%fold-in249918%_
                                                    (cons _%fold-out249920%_
                                                          '())))
                                           (_%lambda-body249939%_
                                            (if (fx> _%depth249910%_ '1)
                                                (let ((_%r-args249930%_
                                                       (map (lambda (_%arg249924%_)
                                                              (cons 'ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cdr _%arg249924%_)))
                    _%args249907%_))
              (_%r-vars249931%_
               (let ((__tmp250185
                      (lambda (_%arg249926%_ _%var249927%_ _%r249928%_)
                        (cons (cons (cdr _%arg249926%_) _%var249927%_)
                              _%r249928%_))))
                 (##fast-call
                  foldr__1
                  __tmp250185
                  _%vars249862%_
                  _%args249907%_
                  _%fold-in249918%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((__tmp250186
                                                         (cons 'splice
                                                               (cons (fx- _%depth249910%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '1)
                             (cons _%hd249909%_
                                   (cons (cons 'var _%fold-out249920%_)
                                         _%r-args249930%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%recur249859%_
                                                     __tmp250186
                                                     _%r-vars249931%_)))
                                                (let* ((_%hd-vars249937%_
                                                        (let ((__tmp250187
                                                               (lambda (_%arg249933%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%var249934%_
                                _%r249935%_)
                         (cons (cons (cdr _%arg249933%_) _%var249934%_)
                               _%r249935%_))))
                  (##fast-call
                   foldr__1
                   __tmp250187
                   _%vars249862%_
                   _%args249907%_
                   _%fold-in249918%_)))
               (__tmp250188
                (let ()
                  (declare (not safe))
                  (_%recur249859%_ _%hd249909%_ _%hd-vars249937%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (gx#core-list
                                                   'cons
                                                   __tmp250188
                                                   _%fold-out249920%_)))))
                                      (let ((__tmp250192
                                             (if (##fx> (##length
                                                         _%targets249916%_)
                                                        '1)
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#core-cons*
                                                    'syntax-check-splice-targets
                                                    _%targets249916%_))
                                                 '#!void))
                                            (__tmp250189
                                             (let ((__tmp250191
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#core-list
                                                       'lambda%
                                                       _%lambda-args249922%_
                                                       _%lambda-body249939%_)))
                                                   (__tmp250190
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%recur249859%_
                                                       _%iv249908%_
                                                       _%vars249862%_))))
                                               (declare (not safe))
                                               (gx#core-cons*
                                                'foldr
                                                __tmp250191
                                                __tmp250190
                                                _%targets249916%_))))
                                        (declare (not safe))
                                        (gx#core-list
                                         'begin
                                         __tmp250192
                                         __tmp250189))))))
                            (if (pair? _%$%body249889249900%_)
                                (let ((_%$%hd249893249945%_
                                       (##car _%$%body249889249900%_))
                                      (_%$%tl249894249947%_
                                       (##cdr _%$%body249889249900%_)))
                                  (let ((_%depth249950%_ _%$%hd249893249945%_))
                                    (if (pair? _%$%tl249894249947%_)
                                        (let ((_%$%hd249895249952%_
                                               (##car _%$%tl249894249947%_))
                                              (_%$%tl249896249954%_
                                               (##cdr _%$%tl249894249947%_)))
                                          (let ((_%hd249957%_
                                                 _%$%hd249895249952%_))
                                            (if (pair? _%$%tl249896249954%_)
                                                (let ((_%$%hd249897249959%_
                                                       (##car _%$%tl249896249954%_))
                                                      (_%$%tl249898249961%_
                                                       (##cdr _%$%tl249896249954%_)))
                                                  (let* ((_%iv249964%_
                                                          _%$%hd249897249959%_)
                                                         (_%args249966%_
                                                          _%$%tl249898249961%_))
                                                    (declare (not safe))
                                                    (_%$%K249892249942%_
                                                     _%args249966%_
                                                     _%iv249964%_
                                                     _%hd249957%_
                                                     _%depth249950%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%E249891249904%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%E249891249904%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%E249891249904%_))))
                          (if (eq? 'var _%$e249880%_)
                              _%body249877%_
                              (let ()
                                (declare (not safe))
                                (_%BUG249854%_ _%e249861%_)))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                        (if (pair? _%$%e249863249870%_)
                            (let ((_%$%hd249867249971%_
                                   (##car _%$%e249863249870%_))
                                  (_%$%tl249868249973%_
                                   (##cdr _%$%e249863249870%_)))
                              (let* ((_%tag249976%_ _%$%hd249867249971%_)
                                     (_%body249978%_ _%$%tl249868249973%_))
                                (declare (not safe))
                                (_%$%K249866249968%_
                                 _%body249978%_
                                 _%tag249976%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%E249865249874%_))))))))
               (_%parse249613%_
                (lambda (_%e249654%_)
                  (letrec ((_%make-cons249656%_
                            (lambda (_%hd249844%_ _%tl249845%_)
                              (let ((_g250193_ _%hd249844%_)
                                    (_g250195_ _%tl249845%_))
                                (begin
                                  (let ((_g250194_
                                         (if (##values? _g250193_)
                                             (##values-length _g250193_)
                                             1)))
                                    (if (not (##fx= _g250194_ 2))
                                        (error "Context expects 2 values"
                                               _g250194_)))
                                  (let ((_g250196_
                                         (if (##values? _g250195_)
                                             (##values-length _g250195_)
                                             1)))
                                    (if (not (##fx= _g250196_ 2))
                                        (error "Context expects 2 values"
                                               _g250196_)))
                                  (let ((_%hd-e249847%_
                                         (##values-ref _g250193_ 0))
                                        (_%hd-vars249848%_
                                         (##values-ref _g250193_ 1)))
                                    (let ((_%tl-e249849%_
                                           (##values-ref _g250195_ 0))
                                          (_%tl-vars249850%_
                                           (##values-ref _g250195_ 1)))
                                      (values (cons 'cons
                                                    (cons _%hd-e249847%_
                                                          _%tl-e249849%_))
                                              (append _%hd-vars249848%_
                                                      _%tl-vars249850%_))))))))
                           (_%make-splice249657%_
                            (lambda (_%where249780%_
                                     _%depth249781%_
                                     _%hd249782%_
                                     _%tl249783%_)
                              (let ((_g250197_ _%hd249782%_)
                                    (_g250199_ _%tl249783%_))
                                (begin
                                  (let ((_g250198_
                                         (if (##values? _g250197_)
                                             (##values-length _g250197_)
                                             1)))
                                    (if (not (##fx= _g250198_ 2))
                                        (error "Context expects 2 values"
                                               _g250198_)))
                                  (let ((_g250200_
                                         (if (##values? _g250199_)
                                             (##values-length _g250199_)
                                             1)))
                                    (if (not (##fx= _g250200_ 2))
                                        (error "Context expects 2 values"
                                               _g250200_)))
                                  (let ((_%hd-e249785%_
                                         (##values-ref _g250197_ 0))
                                        (_%hd-vars249786%_
                                         (##values-ref _g250197_ 1)))
                                    (let ((_%tl-e249787%_
                                           (##values-ref _g250199_ 0))
                                          (_%tl-vars249788%_
                                           (##values-ref _g250199_ 1)))
                                      (let _%lp249790%_ ((_%rest249792%_
                                                          _%hd-vars249786%_)
                                                         (_%targets249793%_
                                                          '())
                                                         (_%vars249794%_
                                                          _%tl-vars249788%_))
                                        (let* ((_%$%rest249795249805%_
                                                _%rest249792%_)
                                               (_%$%else249797249813%_
                                                (lambda ()
                                                  (if (null? _%targets249793%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Misplaced ellipsis"
                                                         _%stx249610%_
                                                         _%where249780%_))
                                                      (values (cons 'splice
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%depth249781%_
                                  (cons _%hd-e249785%_
                                        (cons _%tl-e249787%_
                                              _%targets249793%_))))
                      _%vars249794%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%$%K249799249825%_
                                                (lambda (_%rest249816%_
                                                         _%hd-pat249817%_
                                                         _%hd-depth*249818%_)
                                                  (let ((_%hd-depth249820%_
                                                         (fx- _%hd-depth*249818%_
                                                              _%depth249781%_)))
                                                    (if (##fxpositive?
                                                         _%hd-depth249820%_)
                                                        (let ((__tmp250202
                                                               (cons (cons 'ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   _%hd-pat249817%_)
                             _%targets249793%_))
                      (__tmp250201
                       (cons (cons _%hd-depth249820%_ _%hd-pat249817%_)
                             _%vars249794%_)))
                  (declare (not safe))
                  (_%lp249790%_ _%rest249816%_ __tmp250202 __tmp250201))
                (if (##fxzero? _%hd-depth249820%_)
                    (let ((__tmp250203
                           (cons (cons 'pattern _%hd-pat249817%_)
                                 _%targets249793%_)))
                      (declare (not safe))
                      (_%lp249790%_ _%rest249816%_ __tmp250203 _%vars249794%_))
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Too many ellipses"
                       _%stx249610%_
                       _%where249780%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (if (pair? _%$%rest249795249805%_)
                                              (let ((_%$%hd249800249828%_
                                                     (##car _%$%rest249795249805%_))
                                                    (_%$%tl249801249830%_
                                                     (##cdr _%$%rest249795249805%_)))
                                                (if (pair? _%$%hd249800249828%_)
                                                    (let ((_%$%hd249802249833%_
                                                           (##car _%$%hd249800249828%_))
                                                          (_%$%tl249803249835%_
                                                           (##cdr _%$%hd249800249828%_)))
                                                      (let* ((_%hd-depth*249838%_
                                                              _%$%hd249802249833%_)
                                                             (_%hd-pat249840%_
                                                              _%$%tl249803249835%_)
                                                             (_%rest249842%_
                                                              _%$%tl249801249830%_))
                                                        (declare (not safe))
                                                        (_%$%K249799249825%_
                                                         _%rest249842%_
                                                         _%hd-pat249840%_
                                                         _%hd-depth*249838%_)))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else249797249813%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else249797249813%_)))))))))))
                           (_%recur249658%_
                            (lambda (_%e249663%_ _%is-e?249664%_)
                              (if (_%is-e?249664%_ _%e249663%_)
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Mislpaced ellipsis"
                                     _%stx249610%_))
                                  (if (gx#syntax-local-pattern? _%e249663%_)
                                      (let* ((_%pat249668%_
                                              (let ()
                                                (##fast-call
                                                 gx#syntax-local-e__0
                                                 _%e249663%_)))
                                             (_%depth249670%_
                                              (##structure-ref
                                               _%pat249668%_
                                               '3
                                               gx#syntax-pattern::t
                                               '#f)))
                                        (if (fxpositive? _%depth249670%_)
                                            (values (cons 'ref _%pat249668%_)
                                                    (cons (cons _%depth249670%_
                                                                _%pat249668%_)
                                                          '()))
                                            (values (cons 'pattern
                                                          _%pat249668%_)
                                                    '())))
                                      (if (let ()
                                            (##fast-call
                                             gx#identifier?
                                             _%e249663%_))
                                          (values (cons 'term _%e249663%_) '())
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%e249663%_))
                                              (let* ((_%$%e249674249681%_
                                                      _%e249663%_)
                                                     (_%$%E249676249685%_
                                                      (lambda ()
                                                        (let ()
                                                          (declare (not safe))
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid syntax-case clause"
                                                           _%$%e249674249681%_))))
                                                     (_%$%E249675249767%_
                                                      (lambda ()
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%e249674249681%_))
                                                            (let ((_%$%e249677249689%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#syntax-e _%$%e249674249681%_))))
                      (let ((_%$%hd249678249692%_ (##car _%$%e249677249689%_))
                            (_%$%tl249679249694%_ (##cdr _%$%e249677249689%_)))
                        (let* ((_%hd249697%_ _%$%hd249678249692%_)
                               (_%rest249699%_ _%$%tl249679249694%_))
                          (if (_%is-e?249664%_ _%hd249697%_)
                              (let* ((_%$%e249700249707%_ _%rest249699%_)
                                     (_%$%E249702249711%_
                                      (lambda ()
                                        (let ()
                                          (declare (not safe))
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad ellipsis syntax"
                                           _%stx249610%_
                                           _%e249663%_))))
                                     (_%$%E249701249725%_
                                      (lambda ()
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%e249700249707%_))
                                            (let ((_%$%e249703249715%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#syntax-e
                                                      _%$%e249700249707%_))))
                                              (let ((_%$%hd249704249718%_
                                                     (##car _%$%e249703249715%_))
                                                    (_%$%tl249705249720%_
                                                     (##cdr _%$%e249703249715%_)))
                                                (let ((_%rest249723%_
                                                       _%$%hd249704249718%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl249705249720%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%recur249658%_
                                                         _%rest249723%_
                                                         false))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%E249702249711%_))))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%E249702249711%_))))))
                                (declare (not safe))
                                (_%$%E249701249725%_))
                              (let _%lp249729%_ ((_%rest249731%_
                                                  _%rest249699%_)
                                                 (_%depth249732%_ '0))
                                (let* ((_%$%e249733249740%_ _%rest249731%_)
                                       (_%$%E249735249744%_
                                        (lambda ()
                                          (if (##fxpositive? _%depth249732%_)
                                              (let ((__tmp250205
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%recur249658%_
                                                        _%hd249697%_
                                                        _%is-e?249664%_)))
                                                    (__tmp250204
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%recur249658%_
                                                        _%rest249731%_
                                                        _%is-e?249664%_))))
                                                (declare (not safe))
                                                (_%make-splice249657%_
                                                 _%e249663%_
                                                 _%depth249732%_
                                                 __tmp250205
                                                 __tmp250204))
                                              (let ((__tmp250207
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%recur249658%_
                                                        _%hd249697%_
                                                        _%is-e?249664%_)))
                                                    (__tmp250206
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%recur249658%_
                                                        _%rest249731%_
                                                        _%is-e?249664%_))))
                                                (declare (not safe))
                                                (_%make-cons249656%_
                                                 __tmp250207
                                                 __tmp250206)))))
                                       (_%$%E249734249763%_
                                        (lambda ()
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%e249733249740%_))
                                              (let ((_%$%e249736249748%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#syntax-e
                                                        _%$%e249733249740%_))))
                                                (let ((_%$%hd249737249751%_
                                                       (##car _%$%e249736249748%_))
                                                      (_%$%tl249738249753%_
                                                       (##cdr _%$%e249736249748%_)))
                                                  (let* ((_%rest-hd249756%_
                                                          _%$%hd249737249751%_)
                                                         (_%rest-tl249758%_
                                                          _%$%tl249738249753%_))
                                                    (if (_%is-e?249664%_
                                                         _%rest-hd249756%_)
                                                        (let ((__tmp250208
                                                               (fx+ _%depth249732%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '1)))
                  (declare (not safe))
                  (_%lp249729%_ _%rest-tl249758%_ __tmp250208))
                (if (##fxpositive? _%depth249732%_)
                    (let ((__tmp250210
                           (let ()
                             (declare (not safe))
                             (_%recur249658%_ _%hd249697%_ _%is-e?249664%_)))
                          (__tmp250209
                           (let ()
                             (declare (not safe))
                             (_%recur249658%_
                              _%rest249731%_
                              _%is-e?249664%_))))
                      (declare (not safe))
                      (_%make-splice249657%_
                       _%e249663%_
                       _%depth249732%_
                       __tmp250210
                       __tmp250209))
                    (let ((__tmp250212
                           (let ()
                             (declare (not safe))
                             (_%recur249658%_ _%hd249697%_ _%is-e?249664%_)))
                          (__tmp250211
                           (let ()
                             (declare (not safe))
                             (_%recur249658%_
                              _%rest249731%_
                              _%is-e?249664%_))))
                      (declare (not safe))
                      (_%make-cons249656%_ __tmp250212 __tmp250211)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%E249735249744%_))))))
                                  (declare (not safe))
                                  (_%$%E249734249763%_)))))))
                    (let () (declare (not safe)) (_%$%E249676249685%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%$%E249675249767%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-vector?
                                                     _%e249663%_))
                                                  (let ((_g250213_
                                                         (let ((__tmp250214
                                                                (vector->list
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-unwrap__0 _%e249663%_)))))
                   (declare (not safe))
                   (_%recur249658%_ __tmp250214 _%is-e?249664%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (begin
                                                      #!void
                                                      (let ((_%e249772%_
                                                             (##values-ref
                                                              _g250213_
                                                              0))
                                                            (_%vars249773%_
                                                             (##values-ref
                                                              _g250213_
                                                              1)))
                                                        (values (cons 'vector
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%e249772%_)
                        _%vars249773%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-box?
                                                         _%e249663%_))
                                                      (let ((_g250215_
                                                             (let ((__tmp250216
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (unbox (let ()
                                     (##fast-call
                                      gx#stx-unwrap__0
                                      _%e249663%_)))))
                       (declare (not safe))
                       (_%recur249658%_ __tmp250216 _%is-e?249664%_))))
                (begin
                  #!void
                  (let ((_%e249776%_ (##values-ref _g250215_ 0))
                        (_%vars249777%_ (##values-ref _g250215_ 1)))
                    (values (cons 'box _%e249776%_) _%vars249777%_))))
              (values (cons 'datum _%e249663%_) '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                    (let ((_g250217_
                           (let ()
                             (declare (not safe))
                             (_%recur249658%_ _%e249654%_ gx#ellipsis?))))
                      (begin
                        #!void
                        (let ((_%tree249660%_ (##values-ref _g250217_ 0))
                              (_%vars249661%_ (##values-ref _g250217_ 1)))
                          (if (null? _%vars249661%_)
                              _%tree249660%_
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Missing ellipsis"
                                 _%stx249610%_
                                 _%vars249661%_))))))))))
        (let* ((_%$%e249614249624%_ _%stx249610%_)
               (_%$%E249616249628%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; expand-syntax expects a single argument"
                     _%stx249610%_))))
               (_%$%E249615249650%_
                (lambda ()
                  (if (let () (##fast-call gx#stx-pair? _%$%e249614249624%_))
                      (let ((_%$%e249617249632%_
                             (let ()
                               (##fast-call gx#syntax-e _%$%e249614249624%_))))
                        (let ((_%$%hd249618249635%_
                               (##car _%$%e249617249632%_))
                              (_%$%tl249619249637%_
                               (##cdr _%$%e249617249632%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl249619249637%_))
                              (let ((_%$%e249620249640%_
                                     (let ()
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%tl249619249637%_))))
                                (let ((_%$%hd249621249643%_
                                       (##car _%$%e249620249640%_))
                                      (_%$%tl249622249645%_
                                       (##cdr _%$%e249620249640%_)))
                                  (let ((_%form249648%_ _%$%hd249621249643%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl249622249645%_))
                                        (let ((__tmp250219
                                               (let ((__tmp250220
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%parse249613%_
                                                         _%form249648%_))))
                                                 (declare (not safe))
                                                 (_%generate249612%_
                                                  __tmp250220)))
                                              (__tmp250218
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-source
                                                  _%stx249610%_))))
                                          (##fast-call
                                           gx#stx-wrap-source
                                           __tmp250219
                                           __tmp250218))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%E249616249628%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%E249616249628%_)))))
                      (let () (declare (not safe)) (_%$%E249616249628%_))))))
          (declare (not safe))
          (_%$%E249615249650%_)))))
  (define gx#macro-expand-syntax-case__%
    (lambda (_%stx248855%_
             _%identifier=?248856%_
             _%unwrap-e248857%_
             _%wrap-e248858%_)
      (letrec ((_%generate-bindings248860%_
                (lambda (_%target249474%_
                         _%ids249475%_
                         _%clauses249476%_
                         _%clause-ids249477%_
                         _%E249478%_)
                  (letrec ((_%generate1249480%_
                            (lambda (_%clause249577%_
                                     _%clause-id249578%_
                                     _%E249579%_)
                              (cons (cons _%clause-id249578%_ '())
                                    (cons (let ((__tmp250222
                                                 (cons _%target249474%_ '()))
                                                (__tmp250221
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%generate-clause248862%_
                                                    _%target249474%_
                                                    _%ids249475%_
                                                    _%clause249577%_
                                                    _%E249579%_))))
                                            (declare (not safe))
                                            (gx#core-list
                                             'lambda%
                                             __tmp250222
                                             __tmp250221))
                                          '())))))
                    (let _%lp249482%_ ((_%rest249484%_ _%clauses249476%_)
                                       (_%rest-ids249485%_
                                        _%clause-ids249477%_)
                                       (_%bindings249486%_ '()))
                      (let* ((_%$%rest249487249495%_ _%rest249484%_)
                             (_%$%else249489249503%_
                              (lambda () _%bindings249486%_))
                             (_%$%K249491249565%_
                              (lambda (_%rest249506%_ _%clause249507%_)
                                (let* ((_%$%rest-ids249508249515%_
                                        _%rest-ids249485%_)
                                       (_%$%E249510249519%_
                                        (lambda ()
                                          (let ()
                                            (declare (not safe))
                                            (error '"No clause matching"
                                                   _%$%rest-ids249508249515%_
                                                   '([clause-id . rest-ids])))
                                          '#!void))
                                       (_%$%K249511249553%_
                                        (lambda (_%rest-ids249522%_
                                                 _%clause-id249523%_)
                                          (let* ((_%$%rest-ids249524249532%_
                                                  _%rest-ids249522%_)
                                                 (_%$%else249526249540%_
                                                  (lambda ()
                                                    (cons (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%generate1249480%_
                                                             _%clause249507%_
                                                             _%clause-id249523%_
                                                             _%E249478%_))
                                                          _%bindings249486%_)))
                                                 (_%$%K249528249545%_
                                                  (lambda (_%next-clause-id249543%_)
                                                    (let ((__tmp250223
                                                           (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (declare (not safe))
                           (_%generate1249480%_
                            _%clause249507%_
                            _%clause-id249523%_
                            _%next-clause-id249543%_))
                         _%bindings249486%_)))
              (declare (not safe))
              (_%lp249482%_ _%rest249506%_ _%rest-ids249522%_ __tmp250223)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (if (pair? _%$%rest-ids249524249532%_)
                                                (let* ((_%$%hd249529249548%_
                                                        (##car _%$%rest-ids249524249532%_))
                                                       (_%next-clause-id249551%_
                                                        _%$%hd249529249548%_))
                                                  (declare (not safe))
                                                  (_%$%K249528249545%_
                                                   _%next-clause-id249551%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%else249526249540%_)))))))
                                  (if (pair? _%$%rest-ids249508249515%_)
                                      (let ((_%$%hd249512249556%_
                                             (##car _%$%rest-ids249508249515%_))
                                            (_%$%tl249513249558%_
                                             (##cdr _%$%rest-ids249508249515%_)))
                                        (let* ((_%clause-id249561%_
                                                _%$%hd249512249556%_)
                                               (_%rest-ids249563%_
                                                _%$%tl249513249558%_))
                                          (declare (not safe))
                                          (_%$%K249511249553%_
                                           _%rest-ids249563%_
                                           _%clause-id249561%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%E249510249519%_)))))))
                        (if (pair? _%$%rest249487249495%_)
                            (let ((_%$%hd249492249568%_
                                   (##car _%$%rest249487249495%_))
                                  (_%$%tl249493249570%_
                                   (##cdr _%$%rest249487249495%_)))
                              (let* ((_%clause249573%_ _%$%hd249492249568%_)
                                     (_%rest249575%_ _%$%tl249493249570%_))
                                (declare (not safe))
                                (_%$%K249491249565%_
                                 _%rest249575%_
                                 _%clause249573%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else249489249503%_))))))))
               (_%generate-body248861%_
                (lambda (_%bindings249434%_ _%body249435%_)
                  (let _%recur249437%_ ((_%rest249439%_ _%bindings249434%_))
                    (let* ((_%$%rest249440249448%_ _%rest249439%_)
                           (_%$%else249442249456%_ (lambda () _%body249435%_))
                           (_%$%K249444249462%_
                            (lambda (_%rest249459%_ _%hd249460%_)
                              (let ((__tmp250225 (cons _%hd249460%_ '()))
                                    (__tmp250224
                                     (let ()
                                       (declare (not safe))
                                       (_%recur249437%_ _%rest249459%_))))
                                (declare (not safe))
                                (gx#core-list
                                 'let-values
                                 __tmp250225
                                 __tmp250224)))))
                      (if (pair? _%$%rest249440249448%_)
                          (let ((_%$%hd249445249465%_
                                 (##car _%$%rest249440249448%_))
                                (_%$%tl249446249467%_
                                 (##cdr _%$%rest249440249448%_)))
                            (let* ((_%hd249470%_ _%$%hd249445249465%_)
                                   (_%rest249472%_ _%$%tl249446249467%_))
                              (declare (not safe))
                              (_%$%K249444249462%_
                               _%rest249472%_
                               _%hd249470%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else249442249456%_)))))))
               (_%generate-clause248862%_
                (lambda (_%target249297%_
                         _%ids249298%_
                         _%clause249299%_
                         _%E249300%_)
                  (letrec ((_%generate1249302%_
                            (lambda (_%hd249389%_
                                     _%fender249390%_
                                     _%body249391%_)
                              (let ((_g250226_
                                     (let ()
                                       (declare (not safe))
                                       (_%parse-clause248864%_
                                        _%hd249389%_
                                        _%ids249298%_))))
                                (begin
                                  #!void
                                  (let ((_%e249393%_
                                         (##values-ref _g250226_ 0))
                                        (_%mvars249394%_
                                         (##values-ref _g250226_ 1)))
                                    (let* ((_%pvars249396%_
                                            (map gx#syntax-local-rewrap
                                                 (let ()
                                                   (##fast-call
                                                    gx#gentemps
                                                    _%mvars249394%_))))
                                           (_%E249398%_
                                            (cons _%E249300%_
                                                  (cons _%target249297%_ '())))
                                           (_%K249431%_
                                            (let ((__tmp250227
                                                   (let ((__tmp250229
                                                          (map (lambda (_%mvar249400%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%pvar249401%_)
                         (let* ((_%$%mvar249402249409%_ _%mvar249400%_)
                                (_%$%E249404249413%_
                                 (lambda ()
                                   (let ()
                                     (declare (not safe))
                                     (error '"No clause matching"
                                            _%$%mvar249402249409%_
                                            '([id . depth])))
                                   '#!void))
                                (_%$%K249405249419%_
                                 (lambda (_%depth249416%_ _%id249417%_)
                                   (cons _%id249417%_
                                         (cons (let ((__tmp250231
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#core-list
                                                         'quote
                                                         _%id249417%_)))
                                                     (__tmp250230
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#core-list
                                                         'quote
                                                         _%pvar249401%_))))
                                                 (declare (not safe))
                                                 (gx#core-list
                                                  'make-syntax-pattern
                                                  __tmp250231
                                                  __tmp250230
                                                  _%depth249416%_))
                                               '())))))
                           (if (pair? _%$%mvar249402249409%_)
                               (let ((_%$%hd249406249422%_
                                      (##car _%$%mvar249402249409%_))
                                     (_%$%tl249407249424%_
                                      (##cdr _%$%mvar249402249409%_)))
                                 (let* ((_%id249427%_ _%$%hd249406249422%_)
                                        (_%depth249429%_ _%$%tl249407249424%_))
                                   (declare (not safe))
                                   (_%$%K249405249419%_
                                    _%depth249429%_
                                    _%id249427%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%E249404249413%_)))))
                       _%mvars249394%_
                       _%pvars249396%_))
                 (__tmp250228
                  (if (eq? _%fender249390%_ '#t)
                      _%body249391%_
                      (let ()
                        (declare (not safe))
                        (gx#core-list
                         'if
                         _%fender249390%_
                         _%body249391%_
                         _%E249398%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (gx#core-list
                                                      'let-syntax
                                                      __tmp250229
                                                      __tmp250228))))
                                              (declare (not safe))
                                              (gx#core-list
                                               'lambda%
                                               _%pvars249396%_
                                               __tmp250227))))
                                      (declare (not safe))
                                      (_%generate-match248863%_
                                       _%hd249389%_
                                       _%target249297%_
                                       _%e249393%_
                                       _%mvars249394%_
                                       _%K249431%_
                                       _%E249398%_))))))))
                    (let* ((_%$%e249303249323%_ _%clause249299%_)
                           (_%$%E249312249327%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid syntax-case clause"
                                 _%$%e249303249323%_))))
                           (_%$%E249305249361%_
                            (lambda ()
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%e249303249323%_))
                                  (let ((_%$%e249313249331%_
                                         (let ()
                                           (##fast-call
                                            gx#syntax-e
                                            _%$%e249303249323%_))))
                                    (let ((_%$%hd249314249334%_
                                           (##car _%$%e249313249331%_))
                                          (_%$%tl249315249336%_
                                           (##cdr _%$%e249313249331%_)))
                                      (let ((_%hd249339%_
                                             _%$%hd249314249334%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl249315249336%_))
                                            (let ((_%$%e249316249341%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#syntax-e
                                                      _%$%tl249315249336%_))))
                                              (let ((_%$%hd249317249344%_
                                                     (##car _%$%e249316249341%_))
                                                    (_%$%tl249318249346%_
                                                     (##cdr _%$%e249316249341%_)))
                                                (let ((_%fender249349%_
                                                       _%$%hd249317249344%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl249318249346%_))
                                                      (let ((_%$%e249319249351%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#syntax-e
                                                                _%$%tl249318249346%_))))
                                                        (let ((_%$%hd249320249354%_
                                                               (##car _%$%e249319249351%_))
                                                              (_%$%tl249321249356%_
                                                               (##cdr _%$%e249319249351%_)))
                                                          (let ((_%body249359%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd249320249354%_))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl249321249356%_))
                        (let ()
                          (declare (not safe))
                          (_%generate1249302%_
                           _%hd249339%_
                           _%fender249349%_
                           _%body249359%_))
                        (let () (declare (not safe)) (_%$%E249312249327%_))))))
              (let () (declare (not safe)) (_%$%E249312249327%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%E249312249327%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E249312249327%_)))))
                           (_%$%E249304249385%_
                            (lambda ()
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%e249303249323%_))
                                  (let ((_%$%e249306249365%_
                                         (let ()
                                           (##fast-call
                                            gx#syntax-e
                                            _%$%e249303249323%_))))
                                    (let ((_%$%hd249307249368%_
                                           (##car _%$%e249306249365%_))
                                          (_%$%tl249308249370%_
                                           (##cdr _%$%e249306249365%_)))
                                      (let ((_%hd249373%_
                                             _%$%hd249307249368%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl249308249370%_))
                                            (let ((_%$%e249309249375%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#syntax-e
                                                      _%$%tl249308249370%_))))
                                              (let ((_%$%hd249310249378%_
                                                     (##car _%$%e249309249375%_))
                                                    (_%$%tl249311249380%_
                                                     (##cdr _%$%e249309249375%_)))
                                                (let ((_%body249383%_
                                                       _%$%hd249310249378%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl249311249380%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%generate1249302%_
                                                         _%hd249373%_
                                                         '#t
                                                         _%body249383%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%E249305249361%_))))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%E249305249361%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E249305249361%_))))))
                      (declare (not safe))
                      (_%$%E249304249385%_)))))
               (_%generate-match248863%_
                (lambda (_%where249042%_
                         _%target249043%_
                         _%hd249044%_
                         _%mvars249045%_
                         _%K249046%_
                         _%E249047%_)
                  (letrec ((_%BUG249049%_
                            (lambda (_%q249295%_)
                              (let ()
                                (declare (not safe))
                                (error '"BUG: syntax-case; generate"
                                       _%stx248855%_
                                       _%hd249044%_
                                       _%q249295%_))))
                           (_%recur249050%_
                            (lambda (_%e249144%_
                                     _%vars249145%_
                                     _%target249146%_
                                     _%E249147%_
                                     _%k249148%_)
                              (let* ((_%$%e249149249156%_ _%e249144%_)
                                     (_%$%E249151249160%_
                                      (lambda ()
                                        (let ()
                                          (declare (not safe))
                                          (error '"No clause matching"
                                                 _%$%e249149249156%_
                                                 '([tag . body])))
                                        '#!void))
                                     (_%$%K249152249283%_
                                      (lambda (_%body249163%_ _%tag249164%_)
                                        (let ((_%$e249166%_ _%tag249164%_))
                                          (if (eq? 'any _%$e249166%_)
                                              (_%k249148%_ _%vars249145%_)
                                              (if (eq? 'id _%$e249166%_)
                                                  (let ((__tmp250236
                                                         (let ()
                                                           (declare (not safe))
                                                           (gx#core-list
                                                            'identifier?
                                                            _%target249146%_)))
                                                        (__tmp250232
                                                         (let ((__tmp250234
                                                                (let ((__tmp250235
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (let ()
                                 (declare (not safe))
                                 (gx#core-list
                                  _%wrap-e248858%_
                                  _%body249163%_))))
                          (declare (not safe))
                          (gx#core-list
                           _%identifier=?248856%_
                           __tmp250235
                           _%target249146%_)))
                       (__tmp250233 (_%k249148%_ _%vars249145%_)))
                   (declare (not safe))
                   (gx#core-list 'if __tmp250234 __tmp250233 _%E249147%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (gx#core-list
                                                     'if
                                                     __tmp250236
                                                     __tmp250232
                                                     _%E249147%_))
                                                  (if (eq? 'var _%$e249166%_)
                                                      (_%k249148%_
                                                       (cons (cons _%body249163%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%target249146%_)
                     _%vars249145%_))
              (if (eq? 'cons _%$e249166%_)
                  (let ((_%$e249169%_ (let () (##fast-call gx#genident__1 'e)))
                        (_%$hd249170%_
                         (let () (##fast-call gx#genident__1 'hd)))
                        (_%$tl249171%_
                         (let () (##fast-call gx#genident__1 'tl))))
                    (let ((__tmp250243
                           (let ()
                             (declare (not safe))
                             (gx#core-list 'stx-pair? _%target249146%_)))
                          (__tmp250237
                           (let ((__tmp250242
                                  (cons (cons (cons _%$e249169%_ '())
                                              (cons (let ()
                                                      (declare (not safe))
                                                      (gx#core-list
                                                       _%unwrap-e248857%_
                                                       _%target249146%_))
                                                    '()))
                                        '()))
                                 (__tmp250238
                                  (let ((__tmp250241
                                         (cons (cons (cons _%$hd249170%_ '())
                                                     (cons (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#core-list
                                                              '##car
                                                              _%$e249169%_))
                                                           '()))
                                               (cons (cons (cons _%$tl249171%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())
                   (cons (let ()
                           (declare (not safe))
                           (gx#core-list '##cdr _%$e249169%_))
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '())))
                                        (__tmp250239
                                         (let* ((_%$%body249172249179%_
                                                 _%body249163%_)
                                                (_%$%E249174249183%_
                                                 (lambda ()
                                                   (let ()
                                                     (declare (not safe))
                                                     (error '"No clause matching"
                                                            _%$%body249172249179%_
                                                            '([hd . tl])))
                                                   '#!void))
                                                (_%$%K249175249191%_
                                                 (lambda (_%tl249186%_
                                                          _%hd249187%_)
                                                   (let ((__tmp250240
                                                          (lambda (_%vars249189%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%recur249050%_
                                                               _%tl249186%_
                                                               _%vars249189%_
                                                               _%$tl249171%_
                                                               _%E249147%_
                                                               _%k249148%_)))))
                                                     (declare (not safe))
                                                     (_%recur249050%_
                                                      _%hd249187%_
                                                      _%vars249145%_
                                                      _%$hd249170%_
                                                      _%E249147%_
                                                      __tmp250240)))))
                                           (if (pair? _%$%body249172249179%_)
                                               (let ((_%$%hd249176249194%_
                                                      (##car _%$%body249172249179%_))
                                                     (_%$%tl249177249196%_
                                                      (##cdr _%$%body249172249179%_)))
                                                 (let* ((_%hd249199%_
                                                         _%$%hd249176249194%_)
                                                        (_%tl249201%_
                                                         _%$%tl249177249196%_))
                                                   (declare (not safe))
                                                   (_%$%K249175249191%_
                                                    _%tl249201%_
                                                    _%hd249199%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%E249174249183%_))))))
                                    (declare (not safe))
                                    (gx#core-list
                                     'let-values
                                     __tmp250241
                                     __tmp250239))))
                             (declare (not safe))
                             (gx#core-list
                              'let-values
                              __tmp250242
                              __tmp250238))))
                      (declare (not safe))
                      (gx#core-list 'if __tmp250243 __tmp250237 _%E249147%_)))
                  (if (eq? 'splice _%$e249166%_)
                      (let* ((_%$%body249202249209%_ _%body249163%_)
                             (_%$%E249204249213%_
                              (lambda ()
                                (let ()
                                  (declare (not safe))
                                  (error '"No clause matching"
                                         _%$%body249202249209%_
                                         '([hd . tl])))
                                '#!void))
                             (_%$%K249205249265%_
                              (lambda (_%tl249216%_ _%hd249217%_)
                                (let* ((_%rlen249219%_
                                        (let ()
                                          (declare (not safe))
                                          (_%splice-rlen249051%_
                                           _%tl249216%_)))
                                       (_%$target249221%_
                                        (let ()
                                          (##fast-call
                                           gx#genident__1
                                           'target)))
                                       (_%$hd249223%_
                                        (let ()
                                          (##fast-call gx#genident__1 'hd)))
                                       (_%$tl249225%_
                                        (let ()
                                          (##fast-call gx#genident__1 'tl)))
                                       (_%$lp249227%_
                                        (let ()
                                          (##fast-call gx#genident__1 'loop)))
                                       (_%$lp-e249229%_
                                        (let ()
                                          (##fast-call gx#genident__1 'e)))
                                       (_%$lp-hd249231%_
                                        (let ()
                                          (##fast-call gx#genident__1 'lp-hd)))
                                       (_%$lp-tl249233%_
                                        (let ()
                                          (##fast-call gx#genident__1 'lp-tl)))
                                       (_%svars249235%_
                                        (let ()
                                          (declare (not safe))
                                          (_%splice-vars249052%_
                                           _%hd249217%_)))
                                       (_%lvars249237%_
                                        (let ()
                                          (##fast-call
                                           gx#gentemps
                                           _%svars249235%_)))
                                       (_%tlvars249239%_
                                        (let ()
                                          (##fast-call
                                           gx#gentemps
                                           _%svars249235%_)))
                                       (_%linit249243%_
                                        (map (lambda (_%var249241%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#core-list 'quote '())))
                                             _%lvars249237%_)))
                                  (letrec ((_%make-loop249246%_
                                            (lambda (_%vars249250%_)
                                              (let ((__tmp250245
                                                     (cons (cons (cons _%$lp249227%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '())
                         (cons (let ((__tmp250260
                                      (cons _%$hd249223%_ _%lvars249237%_))
                                     (__tmp250246
                                      (let ((__tmp250259
                                             (let ()
                                               (declare (not safe))
                                               (gx#core-list
                                                'stx-pair?
                                                _%$hd249223%_)))
                                            (__tmp250251
                                             (let ((__tmp250258
                                                    (cons (cons (cons _%$lp-e249229%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '())
                        (cons (let ()
                                (declare (not safe))
                                (gx#core-list
                                 _%unwrap-e248857%_
                                 _%$hd249223%_))
                              '()))
                  '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp250252
                                                    (let ((__tmp250257
                                                           (cons (cons (cons _%$lp-hd249231%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     '())
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#core-list '##car _%$lp-e249229%_))
                                     '()))
                         (cons (cons (cons _%$lp-tl249233%_ '())
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#core-list
                                              '##cdr
                                              _%$lp-e249229%_))
                                           '()))
                               '())))
                  (__tmp250253
                   (let ((__tmp250254
                          (lambda (_%hdvars249252%_)
                            (cons _%$lp249227%_
                                  (cons _%$lp-tl249233%_
                                        (map (lambda (_%svar249254%_
                                                      _%lvar249255%_)
                                               (let ((__tmp250255
                                                      (let ((__tmp250256
                                                             (lambda ()
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (_%BUG249049%_ _%svar249254%_)))))
                (##fast-call
                 agetq/else
                 _%svar249254%_
                 _%hdvars249252%_
                 __tmp250256))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (gx#core-list
                                                  'cons
                                                  __tmp250255
                                                  _%lvar249255%_)))
                                             _%svars249235%_
                                             _%lvars249237%_))))))
                     (declare (not safe))
                     (_%recur249050%_
                      _%hd249217%_
                      '()
                      _%$lp-hd249231%_
                      _%E249147%_
                      __tmp250254))))
              (declare (not safe))
              (gx#core-list 'let-values __tmp250257 __tmp250253))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (declare (not safe))
                                               (gx#core-list
                                                'let-values
                                                __tmp250258
                                                __tmp250252)))
                                            (__tmp250247
                                             (let ((__tmp250250
                                                    (map (lambda (_%lvar249258%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%tlvar249259%_)
                   (cons (cons _%tlvar249259%_ '())
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#core-list 'reverse _%lvar249258%_))
                               '())))
                 _%lvars249237%_
                 _%tlvars249239%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp250248
                                                    (_%k249148%_
                                                     (let ((__tmp250249
                                                            (lambda (_%svar249261%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%tlvar249262%_
                             _%r249263%_)
                      (cons (cons _%svar249261%_ _%tlvar249262%_)
                            _%r249263%_))))
               (##fast-call
                foldl__1
                __tmp250249
                _%vars249250%_
                _%svars249235%_
                _%tlvars249239%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (declare (not safe))
                                               (gx#core-list
                                                'let-values
                                                __tmp250250
                                                __tmp250248))))
                                        (declare (not safe))
                                        (gx#core-list
                                         'if
                                         __tmp250259
                                         __tmp250251
                                         __tmp250247))))
                                 (declare (not safe))
                                 (gx#core-list
                                  'lambda%
                                  __tmp250260
                                  __tmp250246))
                               '()))
                   '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (__tmp250244
                                                     (cons _%$lp249227%_
                                                           (cons _%$target249221%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%linit249243%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (gx#core-list
                                                 'letrec-values
                                                 __tmp250245
                                                 __tmp250244)))))
                                    (let ((_%body249248%_
                                           (let ((__tmp250262
                                                  (cons (cons (cons _%$target249221%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$tl249225%_ '()))
                      (cons (let ()
                              (declare (not safe))
                              (gx#core-list
                               'syntax-split-splice
                               _%target249146%_
                               _%rlen249219%_))
                            '()))
                '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp250261
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%recur249050%_
                                                     _%tl249216%_
                                                     _%vars249145%_
                                                     _%$tl249225%_
                                                     _%E249147%_
                                                     _%make-loop249246%_))))
                                             (declare (not safe))
                                             (gx#core-list
                                              'let-values
                                              __tmp250262
                                              __tmp250261))))
                                      (let ((__tmp250266
                                             (let ()
                                               (declare (not safe))
                                               (gx#core-list
                                                'stx-pair/null?
                                                _%target249146%_)))
                                            (__tmp250263
                                             (if (zero? _%rlen249219%_)
                                                 _%body249248%_
                                                 (let ((__tmp250264
                                                        (let ((__tmp250265
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#core-list 'stx-length _%target249146%_))))
                  (declare (not safe))
                  (gx#core-list 'fx>= __tmp250265 _%rlen249219%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (gx#core-list
                                                    'if
                                                    __tmp250264
                                                    _%body249248%_
                                                    _%E249147%_)))))
                                        (declare (not safe))
                                        (gx#core-list
                                         'if
                                         __tmp250266
                                         __tmp250263
                                         _%E249147%_))))))))
                        (if (pair? _%$%body249202249209%_)
                            (let ((_%$%hd249206249268%_
                                   (##car _%$%body249202249209%_))
                                  (_%$%tl249207249270%_
                                   (##cdr _%$%body249202249209%_)))
                              (let* ((_%hd249273%_ _%$%hd249206249268%_)
                                     (_%tl249275%_ _%$%tl249207249270%_))
                                (declare (not safe))
                                (_%$%K249205249265%_
                                 _%tl249275%_
                                 _%hd249273%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%E249204249213%_))))
                      (if (eq? 'null _%$e249166%_)
                          (let ((__tmp250268
                                 (let ()
                                   (declare (not safe))
                                   (gx#core-list 'stx-null? _%target249146%_)))
                                (__tmp250267 (_%k249148%_ _%vars249145%_)))
                            (declare (not safe))
                            (gx#core-list
                             'if
                             __tmp250268
                             __tmp250267
                             _%E249147%_))
                          (if (eq? 'vector _%$e249166%_)
                              (let ((_%$e249277%_
                                     (let () (##fast-call gx#genident__1 'e))))
                                (let ((__tmp250273
                                       (let ()
                                         (declare (not safe))
                                         (gx#core-list
                                          'stx-vector?
                                          _%target249146%_)))
                                      (__tmp250269
                                       (let ((__tmp250271
                                              (cons (cons (cons _%$e249277%_
                                                                '())
                                                          (cons (let ((__tmp250272
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (let ()
                                 (declare (not safe))
                                 (gx#core-list
                                  _%unwrap-e248857%_
                                  _%target249146%_))))
                          (declare (not safe))
                          (gx#core-list 'vector->list __tmp250272))
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))
                                             (__tmp250270
                                              (let ()
                                                (declare (not safe))
                                                (_%recur249050%_
                                                 _%body249163%_
                                                 _%vars249145%_
                                                 _%$e249277%_
                                                 _%E249147%_
                                                 _%k249148%_))))
                                         (declare (not safe))
                                         (gx#core-list
                                          'let-values
                                          __tmp250271
                                          __tmp250270))))
                                  (declare (not safe))
                                  (gx#core-list
                                   'if
                                   __tmp250273
                                   __tmp250269
                                   _%E249147%_)))
                              (if (eq? 'box _%$e249166%_)
                                  (let ((_%$e249279%_
                                         (let ()
                                           (##fast-call gx#genident__1 'e))))
                                    (let ((__tmp250278
                                           (let ()
                                             (declare (not safe))
                                             (gx#core-list
                                              'stx-box?
                                              _%target249146%_)))
                                          (__tmp250274
                                           (let ((__tmp250276
                                                  (cons (cons (cons _%$e249279%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())
                      (cons (let ((__tmp250277
                                   (let ()
                                     (declare (not safe))
                                     (gx#core-list
                                      _%unwrap-e248857%_
                                      _%target249146%_))))
                              (declare (not safe))
                              (gx#core-list 'unbox __tmp250277))
                            '()))
                '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp250275
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%recur249050%_
                                                     _%body249163%_
                                                     _%vars249145%_
                                                     _%$e249279%_
                                                     _%E249147%_
                                                     _%k249148%_))))
                                             (declare (not safe))
                                             (gx#core-list
                                              'let-values
                                              __tmp250276
                                              __tmp250275))))
                                      (declare (not safe))
                                      (gx#core-list
                                       'if
                                       __tmp250278
                                       __tmp250274
                                       _%E249147%_)))
                                  (if (eq? 'datum _%$e249166%_)
                                      (let ((_%$e249281%_
                                             (let ()
                                               (##fast-call
                                                gx#genident__1
                                                'e))))
                                        (let ((__tmp250284
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#core-list
                                                  'stx-datum?
                                                  _%target249146%_)))
                                              (__tmp250279
                                               (let ((__tmp250283
                                                      (cons (cons (cons _%$e249281%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '())
                          (cons (let ()
                                  (declare (not safe))
                                  (gx#core-list 'stx-e _%target249146%_))
                                '()))
                    '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (__tmp250280
                                                      (let ((__tmp250282
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#core-list 'equal? _%$e249281%_ _%body249163%_)))
                    (__tmp250281 (_%k249148%_ _%vars249145%_)))
                (declare (not safe))
                (gx#core-list 'if __tmp250282 __tmp250281 _%E249147%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (gx#core-list
                                                  'let-values
                                                  __tmp250283
                                                  __tmp250280))))
                                          (declare (not safe))
                                          (gx#core-list
                                           'if
                                           __tmp250284
                                           __tmp250279
                                           _%E249147%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%BUG249049%_
                                         _%e249144%_)))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                (if (pair? _%$%e249149249156%_)
                                    (let ((_%$%hd249153249286%_
                                           (##car _%$%e249149249156%_))
                                          (_%$%tl249154249288%_
                                           (##cdr _%$%e249149249156%_)))
                                      (let* ((_%tag249291%_
                                              _%$%hd249153249286%_)
                                             (_%body249293%_
                                              _%$%tl249154249288%_))
                                        (declare (not safe))
                                        (_%$%K249152249283%_
                                         _%body249293%_
                                         _%tag249291%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%E249151249160%_))))))
                           (_%splice-rlen249051%_
                            (lambda (_%e249106%_)
                              (let _%lp249108%_ ((_%e249110%_ _%e249106%_)
                                                 (_%n249111%_ '0))
                                (let* ((_%$%e249112249119%_ _%e249110%_)
                                       (_%$%E249114249123%_
                                        (lambda ()
                                          (let ()
                                            (declare (not safe))
                                            (error '"No clause matching"
                                                   _%$%e249112249119%_
                                                   '([tag . body])))
                                          '#!void))
                                       (_%$%K249115249132%_
                                        (lambda (_%body249126%_ _%tag249127%_)
                                          (let ((_%$e249129%_ _%tag249127%_))
                                            (if (eq? 'splice _%$e249129%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Ambiguous pattern"
                                                   _%stx248855%_
                                                   _%where249042%_))
                                                (if (eq? 'cons _%$e249129%_)
                                                    (let ((__tmp250286
                                                           (cdr _%body249126%_))
                                                          (__tmp250285
                                                           (fx+ _%n249111%_
                                                                '1)))
                                                      (declare (not safe))
                                                      (_%lp249108%_
                                                       __tmp250286
                                                       __tmp250285))
                                                    _%n249111%_))))))
                                  (if (pair? _%$%e249112249119%_)
                                      (let ((_%$%hd249116249135%_
                                             (##car _%$%e249112249119%_))
                                            (_%$%tl249117249137%_
                                             (##cdr _%$%e249112249119%_)))
                                        (let* ((_%tag249140%_
                                                _%$%hd249116249135%_)
                                               (_%body249142%_
                                                _%$%tl249117249137%_))
                                          (declare (not safe))
                                          (_%$%K249115249132%_
                                           _%body249142%_
                                           _%tag249140%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%E249114249123%_)))))))
                           (_%splice-vars249052%_
                            (lambda (_%e249062%_)
                              (let _%recur249064%_ ((_%e249066%_ _%e249062%_)
                                                    (_%vars249067%_ '()))
                                (let* ((_%$%e249068249075%_ _%e249066%_)
                                       (_%$%E249070249079%_
                                        (lambda ()
                                          (let ()
                                            (declare (not safe))
                                            (error '"No clause matching"
                                                   _%$%e249068249075%_
                                                   '([tag . body])))
                                          '#!void))
                                       (_%$%K249071249094%_
                                        (lambda (_%body249082%_ _%tag249083%_)
                                          (let ((_%$e249085%_ _%tag249083%_))
                                            (if (eq? 'var _%$e249085%_)
                                                (cons _%body249082%_
                                                      _%vars249067%_)
                                                (if (or (eq? 'cons
                                                             _%$e249085%_)
                                                        (eq? 'splice
                                                             _%$e249085%_))
                                                    (let ((__tmp250289
                                                           (cdr _%body249082%_))
                                                          (__tmp250287
                                                           (let ((__tmp250288
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (car _%body249082%_)))
                     (declare (not safe))
                     (_%recur249064%_ __tmp250288 _%vars249067%_))))
              (declare (not safe))
              (_%recur249064%_ __tmp250289 __tmp250287))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if (or (eq? 'vector
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$e249085%_)
                    (eq? 'box _%$e249085%_))
                (let ()
                  (declare (not safe))
                  (_%recur249064%_ _%body249082%_ _%vars249067%_))
                _%vars249067%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (if (pair? _%$%e249068249075%_)
                                      (let ((_%$%hd249072249097%_
                                             (##car _%$%e249068249075%_))
                                            (_%$%tl249073249099%_
                                             (##cdr _%$%e249068249075%_)))
                                        (let* ((_%tag249102%_
                                                _%$%hd249072249097%_)
                                               (_%body249104%_
                                                _%$%tl249073249099%_))
                                          (declare (not safe))
                                          (_%$%K249071249094%_
                                           _%body249104%_
                                           _%tag249102%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%E249070249079%_)))))))
                           (_%make-body249053%_
                            (lambda (_%vars249055%_)
                              (cons _%K249046%_
                                    (map (lambda (_%mvar249057%_)
                                           (let* ((_%id249059%_
                                                   (car _%mvar249057%_))
                                                  (__tmp250290
                                                   (lambda ()
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%BUG249049%_
                                                        _%id249059%_)))))
                                             (##fast-call
                                              agetq/else
                                              _%id249059%_
                                              _%vars249055%_
                                              __tmp250290)))
                                         _%mvars249045%_)))))
                    (let ()
                      (declare (not safe))
                      (_%recur249050%_
                       _%hd249044%_
                       '()
                       _%target249043%_
                       _%E249047%_
                       _%make-body249053%_)))))
               (_%parse-clause248864%_
                (lambda (_%hd248936%_ _%ids248937%_)
                  (let _%recur248939%_ ((_%e248941%_ _%hd248936%_)
                                        (_%vars248942%_ '())
                                        (_%depth248943%_ '0))
                    (if (let () (##fast-call gx#identifier? _%e248941%_))
                        (if (let () (##fast-call gx#underscore? _%e248941%_))
                            (values '(any) _%vars248942%_)
                            (if (let () (##fast-call gx#ellipsis? _%e248941%_))
                                (let ()
                                  (declare (not safe))
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Misplaced ellipsis"
                                   _%stx248855%_
                                   _%hd248936%_))
                                (if (let ((__tmp250291
                                           (lambda (_%id248948%_)
                                             (let ()
                                               (##fast-call
                                                gx#bound-identifier=?
                                                _%e248941%_
                                                _%id248948%_)))))
                                      (##fast-call
                                       find
                                       __tmp250291
                                       _%ids248937%_))
                                    (values (cons 'id _%e248941%_)
                                            _%vars248942%_)
                                    (if (let ((__tmp250292
                                               (lambda (_%var248951%_)
                                                 (let ((__tmp250293
                                                        (car _%var248951%_)))
                                                   (##fast-call
                                                    gx#bound-identifier=?
                                                    _%e248941%_
                                                    __tmp250293)))))
                                          (##fast-call
                                           find
                                           __tmp250292
                                           _%vars248942%_))
                                        (let ()
                                          (declare (not safe))
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Duplicate pattern variable"
                                           _%stx248855%_
                                           _%e248941%_))
                                        (values (cons 'var _%e248941%_)
                                                (cons (cons _%e248941%_
                                                            _%depth248943%_)
                                                      _%vars248942%_))))))
                        (if (let () (##fast-call gx#stx-pair? _%e248941%_))
                            (let* ((_%$%e248955248962%_ _%e248941%_)
                                   (_%$%E248957248966%_
                                    (lambda ()
                                      (let ()
                                        (declare (not safe))
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid syntax-case clause"
                                         _%$%e248955248962%_))))
                                   (_%$%E248956249027%_
                                    (lambda ()
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%e248955248962%_))
                                          (let ((_%$%e248958248970%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#syntax-e
                                                    _%$%e248955248962%_))))
                                            (let ((_%$%hd248959248973%_
                                                   (##car _%$%e248958248970%_))
                                                  (_%$%tl248960248975%_
                                                   (##cdr _%$%e248958248970%_)))
                                              (let* ((_%hd248978%_
                                                      _%$%hd248959248973%_)
                                                     (_%rest248980%_
                                                      _%$%tl248960248975%_)
                                                     (_%make-pair248995%_
                                                      (lambda (_%tag248982%_
                                                               _%hd248983%_
                                                               _%tl248984%_)
                                                        (let* ((_%hd-depth248986%_
                                                                (if (eq? _%tag248982%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 'splice)
                            (fx+ _%depth248943%_ '1)
                            _%depth248943%_))
                       (_g250294_
                        (let ()
                          (declare (not safe))
                          (_%recur248939%_
                           _%hd248983%_
                           _%vars248942%_
                           _%hd-depth248986%_))))
                  (begin
                    #!void
                    (let ((_%hd248988%_ (##values-ref _g250294_ 0))
                          (_%vars248989%_ (##values-ref _g250294_ 1)))
                      (let ((_g250295_
                             (let ()
                               (declare (not safe))
                               (_%recur248939%_
                                _%tl248984%_
                                _%vars248989%_
                                _%depth248943%_))))
                        (begin
                          #!void
                          (let ((_%tl248991%_ (##values-ref _g250295_ 0))
                                (_%vars248992%_ (##values-ref _g250295_ 1)))
                            (values (cons _%tag248982%_
                                          (cons _%hd248988%_ _%tl248991%_))
                                    _%vars248992%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%e248996249003%_
                                                      _%rest248980%_)
                                                     (_%$%E248998249007%_
                                                      (lambda ()
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%make-pair248995%_
                                                           'cons
                                                           _%hd248978%_
                                                           _%rest248980%_))))
                                                     (_%$%E248997249023%_
                                                      (lambda ()
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%e248996249003%_))
                                                            (let ((_%$%e248999249011%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#syntax-e _%$%e248996249003%_))))
                      (let ((_%$%hd249000249014%_ (##car _%$%e248999249011%_))
                            (_%$%tl249001249016%_ (##cdr _%$%e248999249011%_)))
                        (let* ((_%rest-hd249019%_ _%$%hd249000249014%_)
                               (_%rest-tl249021%_ _%$%tl249001249016%_))
                          (if (let ()
                                (##fast-call gx#ellipsis? _%rest-hd249019%_))
                              (let ()
                                (declare (not safe))
                                (_%make-pair248995%_
                                 'splice
                                 _%hd248978%_
                                 _%rest-tl249021%_))
                              (let ()
                                (declare (not safe))
                                (_%make-pair248995%_
                                 'cons
                                 _%hd248978%_
                                 _%rest248980%_))))))
                    (let () (declare (not safe)) (_%$%E248998249007%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%$%E248997249023%_))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%E248957248966%_))))))
                              (declare (not safe))
                              (_%$%E248956249027%_))
                            (if (let () (##fast-call gx#stx-null? _%e248941%_))
                                (values '(null) _%vars248942%_)
                                (if (let ()
                                      (##fast-call gx#stx-vector? _%e248941%_))
                                    (let ((_g250296_
                                           (let ((__tmp250297
                                                  (vector->list
                                                   (let ()
                                                     (##fast-call
                                                      gx#syntax-e
                                                      _%e248941%_)))))
                                             (declare (not safe))
                                             (_%recur248939%_
                                              __tmp250297
                                              _%vars248942%_
                                              _%depth248943%_))))
                                      (begin
                                        #!void
                                        (let ((_%e249033%_
                                               (##values-ref _g250296_ 0))
                                              (_%vars249034%_
                                               (##values-ref _g250296_ 1)))
                                          (values (cons 'vector _%e249033%_)
                                                  _%vars249034%_))))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-box?
                                           _%e248941%_))
                                        (let ((_g250298_
                                               (let ((__tmp250299
                                                      (unbox (let ()
                                                               (##fast-call
                                                                gx#syntax-e
                                                                _%e248941%_)))))
                                                 (declare (not safe))
                                                 (_%recur248939%_
                                                  __tmp250299
                                                  _%vars248942%_
                                                  _%depth248943%_))))
                                          (begin
                                            #!void
                                            (let ((_%e249037%_
                                                   (##values-ref _g250298_ 0))
                                                  (_%vars249038%_
                                                   (##values-ref _g250298_ 1)))
                                              (values (cons 'box _%e249037%_)
                                                      _%vars249038%_))))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-datum?
                                               _%e248941%_))
                                            (values (cons 'datum
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%e248941%_)))
                                                    _%vars248942%_)
                                            (let ()
                                              (declare (not safe))
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad pattern"
                                               _%stx248855%_
                                               _%e248941%_))))))))))))
        (let* ((_%$%e248865248878%_ _%stx248855%_)
               (_%$%E248867248882%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid syntax-case clause"
                     _%$%e248865248878%_))))
               (_%$%E248866248932%_
                (lambda ()
                  (if (let () (##fast-call gx#stx-pair? _%$%e248865248878%_))
                      (let ((_%$%e248868248886%_
                             (let ()
                               (##fast-call gx#syntax-e _%$%e248865248878%_))))
                        (let ((_%$%hd248869248889%_
                               (##car _%$%e248868248886%_))
                              (_%$%tl248870248891%_
                               (##cdr _%$%e248868248886%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl248870248891%_))
                              (let ((_%$%e248871248894%_
                                     (let ()
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%tl248870248891%_))))
                                (let ((_%$%hd248872248897%_
                                       (##car _%$%e248871248894%_))
                                      (_%$%tl248873248899%_
                                       (##cdr _%$%e248871248894%_)))
                                  (let ((_%expr248902%_ _%$%hd248872248897%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl248873248899%_))
                                        (let ((_%$%e248874248904%_
                                               (let ()
                                                 (##fast-call
                                                  gx#syntax-e
                                                  _%$%tl248873248899%_))))
                                          (let ((_%$%hd248875248907%_
                                                 (##car _%$%e248874248904%_))
                                                (_%$%tl248876248909%_
                                                 (##cdr _%$%e248874248904%_)))
                                            (let* ((_%ids248912%_
                                                    _%$%hd248875248907%_)
                                                   (_%clauses248914%_
                                                    _%$%tl248876248909%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#identifier-list?
                                                     _%ids248912%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-list?
                                                         _%clauses248914%_))
                                                      (let* ((_%ids248919%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#syntax->list
                         _%ids248912%_)))
                     (_%clauses248921%_
                      (let () (##fast-call gx#syntax->list _%clauses248914%_)))
                     (_%clause-ids248923%_
                      (let () (##fast-call gx#gentemps _%clauses248921%_)))
                     (_%E248925%_ (let () (##fast-call gx#genident__0)))
                     (_%target248927%_ (let () (##fast-call gx#genident__0)))
                     (_%first248929%_
                      (if (null? _%clauses248921%_)
                          _%E248925%_
                          (car _%clause-ids248923%_))))
                (let ((__tmp250301
                       (let ((__tmp250302
                              (let ((__tmp250304
                                     (let ((__tmp250308
                                            (cons (cons (cons _%E248925%_ '())
                                                        (cons (let ((__tmp250310
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons _%target248927%_ '()))
                            (__tmp250309
                             (let ()
                               (declare (not safe))
                               (gx#core-list
                                'raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%target248927%_))))
                        (declare (not safe))
                        (gx#core-list 'lambda% __tmp250310 __tmp250309))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '()))
                                           (__tmp250305
                                            (let ((__tmp250307
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%generate-bindings248860%_
                                                      _%target248927%_
                                                      _%ids248919%_
                                                      _%clauses248921%_
                                                      _%clause-ids248923%_
                                                      _%E248925%_)))
                                                  (__tmp250306
                                                   (cons _%first248929%_
                                                         (cons _%expr248902%_
                                                               '()))))
                                              (declare (not safe))
                                              (_%generate-body248861%_
                                               __tmp250307
                                               __tmp250306))))
                                       (declare (not safe))
                                       (gx#core-list
                                        'let-values
                                        __tmp250308
                                        __tmp250305)))
                                    (__tmp250303
                                     (let ()
                                       (##fast-call
                                        gx#stx-source
                                        _%stx248855%_))))
                                (##fast-call
                                 gx#stx-wrap-source
                                 __tmp250304
                                 __tmp250303))))
                         (declare (not safe))
                         (gx#core-list
                          'begin-annotation
                          '@syntax-case
                          __tmp250302)))
                      (__tmp250300
                       (let () (##fast-call gx#stx-source _%stx248855%_))))
                  (##fast-call gx#stx-wrap-source __tmp250301 __tmp250300)))
              (let ()
                (declare (not safe))
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; clauses expected"
                 _%stx248855%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad template identifier list"
                                                     _%stx248855%_
                                                     _%ids248912%_))))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%E248867248882%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%E248867248882%_)))))
                      (let () (declare (not safe)) (_%$%E248867248882%_))))))
          (declare (not safe))
          (_%$%E248866248932%_)))))
  (define gx#macro-expand-syntax-case__0
    (lambda (_%stx249584%_)
      (let* ((_%identifier=?249586%_ 'free-identifier=?)
             (_%unwrap-e249588%_ 'syntax-e)
             (_%wrap-e249590%_ 'quote-syntax))
        (gx#macro-expand-syntax-case__%
         _%stx249584%_
         _%identifier=?249586%_
         _%unwrap-e249588%_
         _%wrap-e249590%_))))
  (define gx#macro-expand-syntax-case__1
    (lambda (_%stx249592%_ _%identifier=?249593%_)
      (let* ((_%unwrap-e249595%_ 'syntax-e) (_%wrap-e249597%_ 'quote-syntax))
        (gx#macro-expand-syntax-case__%
         _%stx249592%_
         _%identifier=?249593%_
         _%unwrap-e249595%_
         _%wrap-e249597%_))))
  (define gx#macro-expand-syntax-case__2
    (lambda (_%stx249599%_ _%identifier=?249600%_ _%unwrap-e249601%_)
      (let ((_%wrap-e249603%_ 'quote-syntax))
        (gx#macro-expand-syntax-case__%
         _%stx249599%_
         _%identifier=?249600%_
         _%unwrap-e249601%_
         _%wrap-e249603%_))))
  (define gx#macro-expand-syntax-case
    (lambda (_g250311_
             #!optional
             (_g250312_ '#!missing-argument)
             (_g250313_ '#!missing-argument)
             (_g250314_ '#!missing-argument))
      (cond ((##eq? _g250312_ '#!missing-argument)
             (gx#macro-expand-syntax-case__0 _g250311_))
            ((##eq? _g250313_ '#!missing-argument)
             (gx#macro-expand-syntax-case__1 _g250311_ _g250312_))
            ((##eq? _g250314_ '#!missing-argument)
             (gx#macro-expand-syntax-case__2 _g250311_ _g250312_ _g250313_))
            (else
             (gx#macro-expand-syntax-case__%
              _g250311_
              _g250312_
              _g250313_
              _g250314_)))))
  (define gx#syntax-local-pattern?
    (lambda (_%stx248852%_)
      (if (let () (##fast-call gx#identifier? _%stx248852%_))
          (##structure-instance-of?
           (let () (##fast-call gx#syntax-local-e__% _%stx248852%_ false))
           'gx#syntax-pattern::t)
          '#f)))
  (define gx#syntax-check-splice-targets
    (lambda (_%hd248810%_ . _%rest248811%_)
      (let ((_%len248813%_ (length _%hd248810%_)))
        (let _%lp248815%_ ((_%rest248817%_ _%rest248811%_))
          (let* ((_%$%rest248818248826%_ _%rest248817%_)
                 (_%$%else248820248834%_ (lambda () '#!void))
                 (_%$%K248822248840%_
                  (lambda (_%rest248837%_ _%hd248838%_)
                    (if (##fx= _%len248813%_ (length _%hd248838%_))
                        (let ()
                          (declare (not safe))
                          (_%lp248815%_ _%rest248837%_))
                        (let ()
                          (declare (not safe))
                          (gx#raise-syntax-error
                           '#f
                           '"Splice length mismatch"
                           _%hd248838%_))))))
            (if (pair? _%$%rest248818248826%_)
                (let ((_%$%hd248823248843%_ (##car _%$%rest248818248826%_))
                      (_%$%tl248824248845%_ (##cdr _%$%rest248818248826%_)))
                  (let* ((_%hd248848%_ _%$%hd248823248843%_)
                         (_%rest248850%_ _%$%tl248824248845%_))
                    (declare (not safe))
                    (_%$%K248822248840%_ _%rest248850%_ _%hd248848%_)))
                '#!void))))))
  (define gx#syntax-split-splice
    (lambda (_%stx248760%_ _%n248761%_)
      (let _%lp248763%_ ((_%rest248766%_ _%stx248760%_) (_%r248768%_ '()))
        (if (let () (##fast-call gx#stx-pair? _%rest248766%_))
            (let* ((_%$%g248770248777%_
                    (let () (##fast-call gx#syntax-e _%rest248766%_)))
                   (_%$%E248772248781%_
                    (lambda ()
                      (let ()
                        (declare (not safe))
                        (error '"No clause matching"
                               _%$%g248770248777%_
                               '([hd . rest])))
                      '#!void))
                   (_%$%K248773248788%_
                    (lambda (_%rest248784%_ _%hd248785%_)
                      (let ((__tmp250315 (cons _%hd248785%_ _%r248768%_)))
                        (declare (not safe))
                        (_%lp248763%_ _%rest248784%_ __tmp250315)))))
              (if (pair? _%$%g248770248777%_)
                  (let ((_%$%hd248774248791%_ (##car _%$%g248770248777%_))
                        (_%$%tl248775248793%_ (##cdr _%$%g248770248777%_)))
                    (let* ((_%hd248796%_ _%$%hd248774248791%_)
                           (_%rest248798%_ _%$%tl248775248793%_))
                      (declare (not safe))
                      (_%$%K248773248788%_ _%rest248798%_ _%hd248796%_)))
                  (let () (declare (not safe)) (_%$%E248772248781%_))))
            (let _%lp248800%_ ((_%n248802%_ _%n248761%_)
                               (_%l248803%_ _%r248768%_)
                               (_%r248805%_ _%rest248766%_))
              (if (null? _%l248803%_)
                  (values _%l248803%_ _%r248805%_)
                  (if (fxpositive? _%n248802%_)
                      (let ((__tmp250318 (fx- _%n248802%_ '1))
                            (__tmp250317 (cdr _%l248803%_))
                            (__tmp250316 (cons (car _%l248803%_) _%r248805%_)))
                        (declare (not safe))
                        (_%lp248800%_ __tmp250318 __tmp250317 __tmp250316))
                      (values (reverse! _%l248803%_) _%r248805%_))))))))
  (define gx#syntax-split-splice->vector
    (lambda (_%stx248710%_ _%n248711%_)
      (let _%lp248713%_ ((_%rest248716%_ _%stx248710%_) (_%r248718%_ '()))
        (if (let () (##fast-call gx#stx-pair? _%rest248716%_))
            (let* ((_%$%g248720248727%_
                    (let () (##fast-call gx#syntax-e _%rest248716%_)))
                   (_%$%E248722248731%_
                    (lambda ()
                      (let ()
                        (declare (not safe))
                        (error '"No clause matching"
                               _%$%g248720248727%_
                               '([hd . rest])))
                      '#!void))
                   (_%$%K248723248738%_
                    (lambda (_%rest248734%_ _%hd248735%_)
                      (let ((__tmp250319 (cons _%hd248735%_ _%r248718%_)))
                        (declare (not safe))
                        (_%lp248713%_ _%rest248734%_ __tmp250319)))))
              (if (pair? _%$%g248720248727%_)
                  (let ((_%$%hd248724248741%_ (##car _%$%g248720248727%_))
                        (_%$%tl248725248743%_ (##cdr _%$%g248720248727%_)))
                    (let* ((_%hd248746%_ _%$%hd248724248741%_)
                           (_%rest248748%_ _%$%tl248725248743%_))
                      (declare (not safe))
                      (_%$%K248723248738%_ _%rest248748%_ _%hd248746%_)))
                  (let () (declare (not safe)) (_%$%E248722248731%_))))
            (let _%lp248750%_ ((_%n248752%_ _%n248711%_)
                               (_%l248753%_ _%r248718%_)
                               (_%r248755%_ _%rest248716%_))
              (if (null? _%l248753%_)
                  (vector _%l248753%_ _%r248755%_)
                  (if (fxpositive? _%n248752%_)
                      (let ((__tmp250322 (fx- _%n248752%_ '1))
                            (__tmp250321 (cdr _%l248753%_))
                            (__tmp250320 (cons (car _%l248753%_) _%r248755%_)))
                        (declare (not safe))
                        (_%lp248750%_ __tmp250322 __tmp250321 __tmp250320))
                      (vector (reverse! _%l248753%_) _%r248755%_)))))))))
