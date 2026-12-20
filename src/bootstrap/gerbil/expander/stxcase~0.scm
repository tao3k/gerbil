(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gx#syntax-pattern::t
    (let ((__tmp249390 (list gx#expander::t))
          (__tmp249389 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gx#syntax-pattern::t
       'syntax-pattern
       __tmp249390
       '(id depth)
       __tmp249389
       '#f)))
  (define gx#syntax-pattern?
    (let () (##fast-call __make-class-predicate gx#syntax-pattern::t)))
  (define gx#make-syntax-pattern
    (lambda _%$args249384%_
      (##apply make-instance gx#syntax-pattern::t _%$args249384%_)))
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
    (lambda (_%self249361%_ _%stx249362%_)
      (let ((_%self249372%_ _%self249361%_))
        (declare (not safe))
        (gx#raise-syntax-error
         '#f
         '"Identifier used out of context"
         _%stx249362%_))))
  (let ()
    (##fast-call
     bind-method!__%
     gx#syntax-pattern::t
     'apply-macro-expander
     gx#syntax-pattern::apply-macro-expander
     '#f))
  (define gx#macro-expand-syntax
    (lambda (_%stx248827%_)
      (letrec ((_%generate248829%_
                (lambda (_%e249069%_)
                  (letrec ((_%BUG249071%_
                            (lambda (_%q249237%_)
                              (let ()
                                (declare (not safe))
                                (error '"BUG: syntax; generate"
                                       _%stx248827%_
                                       _%e249069%_
                                       _%q249237%_))))
                           (_%local-pattern-e249072%_
                            (lambda (_%pat249235%_)
                              (let ((__tmp249391
                                     (##structure-ref
                                      _%pat249235%_
                                      '2
                                      gx#syntax-pattern::t
                                      '#f)))
                                (##fast-call
                                 gx#syntax-local-rewrap
                                 __tmp249391))))
                           (_%getvar249073%_
                            (lambda (_%q249231%_ _%vars249232%_)
                              (let ((__tmp249392
                                     (lambda ()
                                       (let ()
                                         (declare (not safe))
                                         (_%BUG249071%_ _%q249231%_)))))
                                (##fast-call
                                 agetq/else
                                 _%q249231%_
                                 _%vars249232%_
                                 __tmp249392))))
                           (_%getarg249074%_
                            (lambda (_%arg249197%_ _%vars249198%_)
                              (let* ((_%$%arg249199249206%_ _%arg249197%_)
                                     (_%$%E249201249210%_
                                      (lambda ()
                                        (let ()
                                          (declare (not safe))
                                          (error '"No clause matching"
                                                 _%$%arg249199249206%_
                                                 '([tag . e])))
                                        '#!void))
                                     (_%$%K249202249219%_
                                      (lambda (_%e249213%_ _%tag249214%_)
                                        (let ((_%$e249216%_ _%tag249214%_))
                                          (if (eq? 'ref _%$e249216%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%getvar249073%_
                                                 _%e249213%_
                                                 _%vars249198%_))
                                              (if (eq? 'pattern _%$e249216%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%local-pattern-e249072%_
                                                     _%e249213%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%BUG249071%_
                                                     _%arg249197%_))))))))
                                (if (pair? _%$%arg249199249206%_)
                                    (let ((_%$%hd249203249222%_
                                           (##car _%$%arg249199249206%_))
                                          (_%$%tl249204249224%_
                                           (##cdr _%$%arg249199249206%_)))
                                      (let* ((_%tag249227%_
                                              _%$%hd249203249222%_)
                                             (_%e249229%_
                                              _%$%tl249204249224%_))
                                        (declare (not safe))
                                        (_%$%K249202249219%_
                                         _%e249229%_
                                         _%tag249227%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%E249201249210%_)))))))
                    (let _%recur249076%_ ((_%e249078%_ _%e249069%_)
                                          (_%vars249079%_ '()))
                      (let* ((_%$%e249080249087%_ _%e249078%_)
                             (_%$%E249082249091%_
                              (lambda ()
                                (let ()
                                  (declare (not safe))
                                  (error '"No clause matching"
                                         _%$%e249080249087%_
                                         '([tag . body])))
                                '#!void))
                             (_%$%K249083249185%_
                              (lambda (_%body249094%_ _%tag249095%_)
                                (let ((_%$e249097%_ _%tag249095%_))
                                  (if (eq? 'datum _%$e249097%_)
                                      (let ()
                                        (declare (not safe))
                                        (gx#core-list 'quote _%body249094%_))
                                      (if (eq? 'term _%$e249097%_)
                                          (let ((_%id249100%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#syntax-local-unwrap
                                                    _%body249094%_))))
                                            (if (##structure-direct-instance-of?
                                                 _%id249100%_
                                                 'gx#identifier-wrap::t)
                                                (let ((_%marks249103%_
                                                       (##unchecked-structure-ref
                                                        _%id249100%_
                                                        '3
                                                        '#f
                                                        '#f)))
                                                  (if (null? _%marks249103%_)
                                                      (let ((__tmp249393
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#core-list 'quote _%body249094%_))))
                (declare (not safe))
                (gx#core-list 'datum->syntax '#f __tmp249393))
              (let ((__tmp249395
                     (let ()
                       (declare (not safe))
                       (gx#core-list 'quote-syntax _%body249094%_)))
                    (__tmp249394
                     (let ()
                       (declare (not safe))
                       (gx#core-list 'quote _%body249094%_))))
                (declare (not safe))
                (gx#core-list
                 'datum->syntax
                 __tmp249395
                 __tmp249394
                 '#f
                 '#f))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if (##structure-direct-instance-of?
                                                     _%id249100%_
                                                     'gx#syntax-quote::t)
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#core-list
                                                       'quote-syntax
                                                       _%body249094%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%BUG249071%_
                                                       _%e249078%_)))))
                                          (if (eq? 'pattern _%$e249097%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%local-pattern-e249072%_
                                                 _%body249094%_))
                                              (if (eq? 'ref _%$e249097%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%getvar249073%_
                                                     _%body249094%_
                                                     _%vars249079%_))
                                                  (if (eq? 'cons _%$e249097%_)
                                                      (let ((__tmp249398
                                                             (let ((__tmp249399
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (car _%body249094%_)))
                       (declare (not safe))
                       (_%recur249076%_ __tmp249399 _%vars249079%_)))
                    (__tmp249396
                     (let ((__tmp249397 (cdr _%body249094%_)))
                       (declare (not safe))
                       (_%recur249076%_ __tmp249397 _%vars249079%_))))
                (declare (not safe))
                (gx#core-list 'cons __tmp249398 __tmp249396))
              (if (eq? 'vector _%$e249097%_)
                  (let ((__tmp249400
                         (let ()
                           (declare (not safe))
                           (_%recur249076%_ _%body249094%_ _%vars249079%_))))
                    (declare (not safe))
                    (gx#core-list 'list->vector __tmp249400))
                  (if (eq? 'box _%$e249097%_)
                      (let ((__tmp249401
                             (let ()
                               (declare (not safe))
                               (_%recur249076%_
                                _%body249094%_
                                _%vars249079%_))))
                        (declare (not safe))
                        (gx#core-list 'box __tmp249401))
                      (if (eq? 'splice _%$e249097%_)
                          (let* ((_%$%body249106249117%_ _%body249094%_)
                                 (_%$%E249108249121%_
                                  (lambda ()
                                    (let ()
                                      (declare (not safe))
                                      (error '"No clause matching"
                                             _%$%body249106249117%_
                                             '([depth hd iv . args])))
                                    '#!void))
                                 (_%$%K249109249159%_
                                  (lambda (_%args249124%_
                                           _%iv249125%_
                                           _%hd249126%_
                                           _%depth249127%_)
                                    (let* ((_%targets249133%_
                                            (map (lambda (_%$%g249128249130%_)
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%getarg249074%_
                                                      _%$%g249128249130%_
                                                      _%vars249079%_)))
                                                 _%args249124%_))
                                           (_%fold-in249135%_
                                            (let ()
                                              (##fast-call
                                               gx#gentemps
                                               _%args249124%_)))
                                           (_%fold-out249137%_
                                            (let ()
                                              (##fast-call gx#genident__0)))
                                           (_%lambda-args249139%_
                                            (append _%fold-in249135%_
                                                    (cons _%fold-out249137%_
                                                          '())))
                                           (_%lambda-body249156%_
                                            (if (fx> _%depth249127%_ '1)
                                                (let ((_%r-args249147%_
                                                       (map (lambda (_%arg249141%_)
                                                              (cons 'ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cdr _%arg249141%_)))
                    _%args249124%_))
              (_%r-vars249148%_
               (let ((__tmp249402
                      (lambda (_%arg249143%_ _%var249144%_ _%r249145%_)
                        (cons (cons (cdr _%arg249143%_) _%var249144%_)
                              _%r249145%_))))
                 (##fast-call
                  foldr__1
                  __tmp249402
                  _%vars249079%_
                  _%args249124%_
                  _%fold-in249135%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((__tmp249403
                                                         (cons 'splice
                                                               (cons (fx- _%depth249127%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '1)
                             (cons _%hd249126%_
                                   (cons (cons 'var _%fold-out249137%_)
                                         _%r-args249147%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%recur249076%_
                                                     __tmp249403
                                                     _%r-vars249148%_)))
                                                (let* ((_%hd-vars249154%_
                                                        (let ((__tmp249404
                                                               (lambda (_%arg249150%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%var249151%_
                                _%r249152%_)
                         (cons (cons (cdr _%arg249150%_) _%var249151%_)
                               _%r249152%_))))
                  (##fast-call
                   foldr__1
                   __tmp249404
                   _%vars249079%_
                   _%args249124%_
                   _%fold-in249135%_)))
               (__tmp249405
                (let ()
                  (declare (not safe))
                  (_%recur249076%_ _%hd249126%_ _%hd-vars249154%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (gx#core-list
                                                   'cons
                                                   __tmp249405
                                                   _%fold-out249137%_)))))
                                      (let ((__tmp249409
                                             (if (##fx> (##length
                                                         _%targets249133%_)
                                                        '1)
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#core-cons*
                                                    'syntax-check-splice-targets
                                                    _%targets249133%_))
                                                 '#!void))
                                            (__tmp249406
                                             (let ((__tmp249408
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#core-list
                                                       'lambda%
                                                       _%lambda-args249139%_
                                                       _%lambda-body249156%_)))
                                                   (__tmp249407
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%recur249076%_
                                                       _%iv249125%_
                                                       _%vars249079%_))))
                                               (declare (not safe))
                                               (gx#core-cons*
                                                'foldr
                                                __tmp249408
                                                __tmp249407
                                                _%targets249133%_))))
                                        (declare (not safe))
                                        (gx#core-list
                                         'begin
                                         __tmp249409
                                         __tmp249406))))))
                            (if (pair? _%$%body249106249117%_)
                                (let ((_%$%hd249110249162%_
                                       (##car _%$%body249106249117%_))
                                      (_%$%tl249111249164%_
                                       (##cdr _%$%body249106249117%_)))
                                  (let ((_%depth249167%_ _%$%hd249110249162%_))
                                    (if (pair? _%$%tl249111249164%_)
                                        (let ((_%$%hd249112249169%_
                                               (##car _%$%tl249111249164%_))
                                              (_%$%tl249113249171%_
                                               (##cdr _%$%tl249111249164%_)))
                                          (let ((_%hd249174%_
                                                 _%$%hd249112249169%_))
                                            (if (pair? _%$%tl249113249171%_)
                                                (let ((_%$%hd249114249176%_
                                                       (##car _%$%tl249113249171%_))
                                                      (_%$%tl249115249178%_
                                                       (##cdr _%$%tl249113249171%_)))
                                                  (let* ((_%iv249181%_
                                                          _%$%hd249114249176%_)
                                                         (_%args249183%_
                                                          _%$%tl249115249178%_))
                                                    (declare (not safe))
                                                    (_%$%K249109249159%_
                                                     _%args249183%_
                                                     _%iv249181%_
                                                     _%hd249174%_
                                                     _%depth249167%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%E249108249121%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%E249108249121%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%E249108249121%_))))
                          (if (eq? 'var _%$e249097%_)
                              _%body249094%_
                              (let ()
                                (declare (not safe))
                                (_%BUG249071%_ _%e249078%_)))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                        (if (pair? _%$%e249080249087%_)
                            (let ((_%$%hd249084249188%_
                                   (##car _%$%e249080249087%_))
                                  (_%$%tl249085249190%_
                                   (##cdr _%$%e249080249087%_)))
                              (let* ((_%tag249193%_ _%$%hd249084249188%_)
                                     (_%body249195%_ _%$%tl249085249190%_))
                                (declare (not safe))
                                (_%$%K249083249185%_
                                 _%body249195%_
                                 _%tag249193%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%E249082249091%_))))))))
               (_%parse248830%_
                (lambda (_%e248871%_)
                  (letrec ((_%make-cons248873%_
                            (lambda (_%hd249061%_ _%tl249062%_)
                              (let ((_g249410_ _%hd249061%_)
                                    (_g249412_ _%tl249062%_))
                                (begin
                                  (let ((_g249411_
                                         (if (##values? _g249410_)
                                             (##values-length _g249410_)
                                             1)))
                                    (if (not (##fx= _g249411_ 2))
                                        (error "Context expects 2 values"
                                               _g249411_)))
                                  (let ((_g249413_
                                         (if (##values? _g249412_)
                                             (##values-length _g249412_)
                                             1)))
                                    (if (not (##fx= _g249413_ 2))
                                        (error "Context expects 2 values"
                                               _g249413_)))
                                  (let ((_%hd-e249064%_
                                         (##values-ref _g249410_ 0))
                                        (_%hd-vars249065%_
                                         (##values-ref _g249410_ 1)))
                                    (let ((_%tl-e249066%_
                                           (##values-ref _g249412_ 0))
                                          (_%tl-vars249067%_
                                           (##values-ref _g249412_ 1)))
                                      (values (cons 'cons
                                                    (cons _%hd-e249064%_
                                                          _%tl-e249066%_))
                                              (append _%hd-vars249065%_
                                                      _%tl-vars249067%_))))))))
                           (_%make-splice248874%_
                            (lambda (_%where248997%_
                                     _%depth248998%_
                                     _%hd248999%_
                                     _%tl249000%_)
                              (let ((_g249414_ _%hd248999%_)
                                    (_g249416_ _%tl249000%_))
                                (begin
                                  (let ((_g249415_
                                         (if (##values? _g249414_)
                                             (##values-length _g249414_)
                                             1)))
                                    (if (not (##fx= _g249415_ 2))
                                        (error "Context expects 2 values"
                                               _g249415_)))
                                  (let ((_g249417_
                                         (if (##values? _g249416_)
                                             (##values-length _g249416_)
                                             1)))
                                    (if (not (##fx= _g249417_ 2))
                                        (error "Context expects 2 values"
                                               _g249417_)))
                                  (let ((_%hd-e249002%_
                                         (##values-ref _g249414_ 0))
                                        (_%hd-vars249003%_
                                         (##values-ref _g249414_ 1)))
                                    (let ((_%tl-e249004%_
                                           (##values-ref _g249416_ 0))
                                          (_%tl-vars249005%_
                                           (##values-ref _g249416_ 1)))
                                      (let _%lp249007%_ ((_%rest249009%_
                                                          _%hd-vars249003%_)
                                                         (_%targets249010%_
                                                          '())
                                                         (_%vars249011%_
                                                          _%tl-vars249005%_))
                                        (let* ((_%$%rest249012249022%_
                                                _%rest249009%_)
                                               (_%$%else249014249030%_
                                                (lambda ()
                                                  (if (null? _%targets249010%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Misplaced ellipsis"
                                                         _%stx248827%_
                                                         _%where248997%_))
                                                      (values (cons 'splice
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%depth248998%_
                                  (cons _%hd-e249002%_
                                        (cons _%tl-e249004%_
                                              _%targets249010%_))))
                      _%vars249011%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%$%K249016249042%_
                                                (lambda (_%rest249033%_
                                                         _%hd-pat249034%_
                                                         _%hd-depth*249035%_)
                                                  (let ((_%hd-depth249037%_
                                                         (fx- _%hd-depth*249035%_
                                                              _%depth248998%_)))
                                                    (if (##fxpositive?
                                                         _%hd-depth249037%_)
                                                        (let ((__tmp249419
                                                               (cons (cons 'ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   _%hd-pat249034%_)
                             _%targets249010%_))
                      (__tmp249418
                       (cons (cons _%hd-depth249037%_ _%hd-pat249034%_)
                             _%vars249011%_)))
                  (declare (not safe))
                  (_%lp249007%_ _%rest249033%_ __tmp249419 __tmp249418))
                (if (##fxzero? _%hd-depth249037%_)
                    (let ((__tmp249420
                           (cons (cons 'pattern _%hd-pat249034%_)
                                 _%targets249010%_)))
                      (declare (not safe))
                      (_%lp249007%_ _%rest249033%_ __tmp249420 _%vars249011%_))
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Too many ellipses"
                       _%stx248827%_
                       _%where248997%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (if (pair? _%$%rest249012249022%_)
                                              (let ((_%$%hd249017249045%_
                                                     (##car _%$%rest249012249022%_))
                                                    (_%$%tl249018249047%_
                                                     (##cdr _%$%rest249012249022%_)))
                                                (if (pair? _%$%hd249017249045%_)
                                                    (let ((_%$%hd249019249050%_
                                                           (##car _%$%hd249017249045%_))
                                                          (_%$%tl249020249052%_
                                                           (##cdr _%$%hd249017249045%_)))
                                                      (let* ((_%hd-depth*249055%_
                                                              _%$%hd249019249050%_)
                                                             (_%hd-pat249057%_
                                                              _%$%tl249020249052%_)
                                                             (_%rest249059%_
                                                              _%$%tl249018249047%_))
                                                        (declare (not safe))
                                                        (_%$%K249016249042%_
                                                         _%rest249059%_
                                                         _%hd-pat249057%_
                                                         _%hd-depth*249055%_)))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else249014249030%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else249014249030%_)))))))))))
                           (_%recur248875%_
                            (lambda (_%e248880%_ _%is-e?248881%_)
                              (if (_%is-e?248881%_ _%e248880%_)
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Mislpaced ellipsis"
                                     _%stx248827%_))
                                  (if (gx#syntax-local-pattern? _%e248880%_)
                                      (let* ((_%pat248885%_
                                              (let ()
                                                (##fast-call
                                                 gx#syntax-local-e__0
                                                 _%e248880%_)))
                                             (_%depth248887%_
                                              (##structure-ref
                                               _%pat248885%_
                                               '3
                                               gx#syntax-pattern::t
                                               '#f)))
                                        (if (fxpositive? _%depth248887%_)
                                            (values (cons 'ref _%pat248885%_)
                                                    (cons (cons _%depth248887%_
                                                                _%pat248885%_)
                                                          '()))
                                            (values (cons 'pattern
                                                          _%pat248885%_)
                                                    '())))
                                      (if (let ()
                                            (##fast-call
                                             gx#identifier?
                                             _%e248880%_))
                                          (values (cons 'term _%e248880%_) '())
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%e248880%_))
                                              (let* ((_%$%e248891248898%_
                                                      _%e248880%_)
                                                     (_%$%E248893248902%_
                                                      (lambda ()
                                                        (let ()
                                                          (declare (not safe))
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid syntax-case clause"
                                                           _%$%e248891248898%_))))
                                                     (_%$%E248892248984%_
                                                      (lambda ()
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%e248891248898%_))
                                                            (let ((_%$%e248894248906%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#syntax-e _%$%e248891248898%_))))
                      (let ((_%$%hd248895248909%_ (##car _%$%e248894248906%_))
                            (_%$%tl248896248911%_ (##cdr _%$%e248894248906%_)))
                        (let* ((_%hd248914%_ _%$%hd248895248909%_)
                               (_%rest248916%_ _%$%tl248896248911%_))
                          (if (_%is-e?248881%_ _%hd248914%_)
                              (let* ((_%$%e248917248924%_ _%rest248916%_)
                                     (_%$%E248919248928%_
                                      (lambda ()
                                        (let ()
                                          (declare (not safe))
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad ellipsis syntax"
                                           _%stx248827%_
                                           _%e248880%_))))
                                     (_%$%E248918248942%_
                                      (lambda ()
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%e248917248924%_))
                                            (let ((_%$%e248920248932%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#syntax-e
                                                      _%$%e248917248924%_))))
                                              (let ((_%$%hd248921248935%_
                                                     (##car _%$%e248920248932%_))
                                                    (_%$%tl248922248937%_
                                                     (##cdr _%$%e248920248932%_)))
                                                (let ((_%rest248940%_
                                                       _%$%hd248921248935%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl248922248937%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%recur248875%_
                                                         _%rest248940%_
                                                         false))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%E248919248928%_))))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%E248919248928%_))))))
                                (declare (not safe))
                                (_%$%E248918248942%_))
                              (let _%lp248946%_ ((_%rest248948%_
                                                  _%rest248916%_)
                                                 (_%depth248949%_ '0))
                                (let* ((_%$%e248950248957%_ _%rest248948%_)
                                       (_%$%E248952248961%_
                                        (lambda ()
                                          (if (##fxpositive? _%depth248949%_)
                                              (let ((__tmp249422
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%recur248875%_
                                                        _%hd248914%_
                                                        _%is-e?248881%_)))
                                                    (__tmp249421
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%recur248875%_
                                                        _%rest248948%_
                                                        _%is-e?248881%_))))
                                                (declare (not safe))
                                                (_%make-splice248874%_
                                                 _%e248880%_
                                                 _%depth248949%_
                                                 __tmp249422
                                                 __tmp249421))
                                              (let ((__tmp249424
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%recur248875%_
                                                        _%hd248914%_
                                                        _%is-e?248881%_)))
                                                    (__tmp249423
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%recur248875%_
                                                        _%rest248948%_
                                                        _%is-e?248881%_))))
                                                (declare (not safe))
                                                (_%make-cons248873%_
                                                 __tmp249424
                                                 __tmp249423)))))
                                       (_%$%E248951248980%_
                                        (lambda ()
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%e248950248957%_))
                                              (let ((_%$%e248953248965%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#syntax-e
                                                        _%$%e248950248957%_))))
                                                (let ((_%$%hd248954248968%_
                                                       (##car _%$%e248953248965%_))
                                                      (_%$%tl248955248970%_
                                                       (##cdr _%$%e248953248965%_)))
                                                  (let* ((_%rest-hd248973%_
                                                          _%$%hd248954248968%_)
                                                         (_%rest-tl248975%_
                                                          _%$%tl248955248970%_))
                                                    (if (_%is-e?248881%_
                                                         _%rest-hd248973%_)
                                                        (let ((__tmp249425
                                                               (fx+ _%depth248949%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '1)))
                  (declare (not safe))
                  (_%lp248946%_ _%rest-tl248975%_ __tmp249425))
                (if (##fxpositive? _%depth248949%_)
                    (let ((__tmp249427
                           (let ()
                             (declare (not safe))
                             (_%recur248875%_ _%hd248914%_ _%is-e?248881%_)))
                          (__tmp249426
                           (let ()
                             (declare (not safe))
                             (_%recur248875%_
                              _%rest248948%_
                              _%is-e?248881%_))))
                      (declare (not safe))
                      (_%make-splice248874%_
                       _%e248880%_
                       _%depth248949%_
                       __tmp249427
                       __tmp249426))
                    (let ((__tmp249429
                           (let ()
                             (declare (not safe))
                             (_%recur248875%_ _%hd248914%_ _%is-e?248881%_)))
                          (__tmp249428
                           (let ()
                             (declare (not safe))
                             (_%recur248875%_
                              _%rest248948%_
                              _%is-e?248881%_))))
                      (declare (not safe))
                      (_%make-cons248873%_ __tmp249429 __tmp249428)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%E248952248961%_))))))
                                  (declare (not safe))
                                  (_%$%E248951248980%_)))))))
                    (let () (declare (not safe)) (_%$%E248893248902%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%$%E248892248984%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-vector?
                                                     _%e248880%_))
                                                  (let ((_g249430_
                                                         (let ((__tmp249431
                                                                (vector->list
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-unwrap__0 _%e248880%_)))))
                   (declare (not safe))
                   (_%recur248875%_ __tmp249431 _%is-e?248881%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (begin
                                                      #!void
                                                      (let ((_%e248989%_
                                                             (##values-ref
                                                              _g249430_
                                                              0))
                                                            (_%vars248990%_
                                                             (##values-ref
                                                              _g249430_
                                                              1)))
                                                        (values (cons 'vector
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%e248989%_)
                        _%vars248990%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-box?
                                                         _%e248880%_))
                                                      (let ((_g249432_
                                                             (let ((__tmp249433
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (unbox (let ()
                                     (##fast-call
                                      gx#stx-unwrap__0
                                      _%e248880%_)))))
                       (declare (not safe))
                       (_%recur248875%_ __tmp249433 _%is-e?248881%_))))
                (begin
                  #!void
                  (let ((_%e248993%_ (##values-ref _g249432_ 0))
                        (_%vars248994%_ (##values-ref _g249432_ 1)))
                    (values (cons 'box _%e248993%_) _%vars248994%_))))
              (values (cons 'datum _%e248880%_) '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                    (let ((_g249434_
                           (let ()
                             (declare (not safe))
                             (_%recur248875%_ _%e248871%_ gx#ellipsis?))))
                      (begin
                        #!void
                        (let ((_%tree248877%_ (##values-ref _g249434_ 0))
                              (_%vars248878%_ (##values-ref _g249434_ 1)))
                          (if (null? _%vars248878%_)
                              _%tree248877%_
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Missing ellipsis"
                                 _%stx248827%_
                                 _%vars248878%_))))))))))
        (let* ((_%$%e248831248841%_ _%stx248827%_)
               (_%$%E248833248845%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; expand-syntax expects a single argument"
                     _%stx248827%_))))
               (_%$%E248832248867%_
                (lambda ()
                  (if (let () (##fast-call gx#stx-pair? _%$%e248831248841%_))
                      (let ((_%$%e248834248849%_
                             (let ()
                               (##fast-call gx#syntax-e _%$%e248831248841%_))))
                        (let ((_%$%hd248835248852%_
                               (##car _%$%e248834248849%_))
                              (_%$%tl248836248854%_
                               (##cdr _%$%e248834248849%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl248836248854%_))
                              (let ((_%$%e248837248857%_
                                     (let ()
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%tl248836248854%_))))
                                (let ((_%$%hd248838248860%_
                                       (##car _%$%e248837248857%_))
                                      (_%$%tl248839248862%_
                                       (##cdr _%$%e248837248857%_)))
                                  (let ((_%form248865%_ _%$%hd248838248860%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl248839248862%_))
                                        (let ((__tmp249436
                                               (let ((__tmp249437
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%parse248830%_
                                                         _%form248865%_))))
                                                 (declare (not safe))
                                                 (_%generate248829%_
                                                  __tmp249437)))
                                              (__tmp249435
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-source
                                                  _%stx248827%_))))
                                          (##fast-call
                                           gx#stx-wrap-source
                                           __tmp249436
                                           __tmp249435))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%E248833248845%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%E248833248845%_)))))
                      (let () (declare (not safe)) (_%$%E248833248845%_))))))
          (declare (not safe))
          (_%$%E248832248867%_)))))
  (define gx#macro-expand-syntax-case__%
    (lambda (_%stx248072%_
             _%identifier=?248073%_
             _%unwrap-e248074%_
             _%wrap-e248075%_)
      (letrec ((_%generate-bindings248077%_
                (lambda (_%target248691%_
                         _%ids248692%_
                         _%clauses248693%_
                         _%clause-ids248694%_
                         _%E248695%_)
                  (letrec ((_%generate1248697%_
                            (lambda (_%clause248794%_
                                     _%clause-id248795%_
                                     _%E248796%_)
                              (cons (cons _%clause-id248795%_ '())
                                    (cons (let ((__tmp249439
                                                 (cons _%target248691%_ '()))
                                                (__tmp249438
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%generate-clause248079%_
                                                    _%target248691%_
                                                    _%ids248692%_
                                                    _%clause248794%_
                                                    _%E248796%_))))
                                            (declare (not safe))
                                            (gx#core-list
                                             'lambda%
                                             __tmp249439
                                             __tmp249438))
                                          '())))))
                    (let _%lp248699%_ ((_%rest248701%_ _%clauses248693%_)
                                       (_%rest-ids248702%_
                                        _%clause-ids248694%_)
                                       (_%bindings248703%_ '()))
                      (let* ((_%$%rest248704248712%_ _%rest248701%_)
                             (_%$%else248706248720%_
                              (lambda () _%bindings248703%_))
                             (_%$%K248708248782%_
                              (lambda (_%rest248723%_ _%clause248724%_)
                                (let* ((_%$%rest-ids248725248732%_
                                        _%rest-ids248702%_)
                                       (_%$%E248727248736%_
                                        (lambda ()
                                          (let ()
                                            (declare (not safe))
                                            (error '"No clause matching"
                                                   _%$%rest-ids248725248732%_
                                                   '([clause-id . rest-ids])))
                                          '#!void))
                                       (_%$%K248728248770%_
                                        (lambda (_%rest-ids248739%_
                                                 _%clause-id248740%_)
                                          (let* ((_%$%rest-ids248741248749%_
                                                  _%rest-ids248739%_)
                                                 (_%$%else248743248757%_
                                                  (lambda ()
                                                    (cons (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%generate1248697%_
                                                             _%clause248724%_
                                                             _%clause-id248740%_
                                                             _%E248695%_))
                                                          _%bindings248703%_)))
                                                 (_%$%K248745248762%_
                                                  (lambda (_%next-clause-id248760%_)
                                                    (let ((__tmp249440
                                                           (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (declare (not safe))
                           (_%generate1248697%_
                            _%clause248724%_
                            _%clause-id248740%_
                            _%next-clause-id248760%_))
                         _%bindings248703%_)))
              (declare (not safe))
              (_%lp248699%_ _%rest248723%_ _%rest-ids248739%_ __tmp249440)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (if (pair? _%$%rest-ids248741248749%_)
                                                (let* ((_%$%hd248746248765%_
                                                        (##car _%$%rest-ids248741248749%_))
                                                       (_%next-clause-id248768%_
                                                        _%$%hd248746248765%_))
                                                  (declare (not safe))
                                                  (_%$%K248745248762%_
                                                   _%next-clause-id248768%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%else248743248757%_)))))))
                                  (if (pair? _%$%rest-ids248725248732%_)
                                      (let ((_%$%hd248729248773%_
                                             (##car _%$%rest-ids248725248732%_))
                                            (_%$%tl248730248775%_
                                             (##cdr _%$%rest-ids248725248732%_)))
                                        (let* ((_%clause-id248778%_
                                                _%$%hd248729248773%_)
                                               (_%rest-ids248780%_
                                                _%$%tl248730248775%_))
                                          (declare (not safe))
                                          (_%$%K248728248770%_
                                           _%rest-ids248780%_
                                           _%clause-id248778%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%E248727248736%_)))))))
                        (if (pair? _%$%rest248704248712%_)
                            (let ((_%$%hd248709248785%_
                                   (##car _%$%rest248704248712%_))
                                  (_%$%tl248710248787%_
                                   (##cdr _%$%rest248704248712%_)))
                              (let* ((_%clause248790%_ _%$%hd248709248785%_)
                                     (_%rest248792%_ _%$%tl248710248787%_))
                                (declare (not safe))
                                (_%$%K248708248782%_
                                 _%rest248792%_
                                 _%clause248790%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else248706248720%_))))))))
               (_%generate-body248078%_
                (lambda (_%bindings248651%_ _%body248652%_)
                  (let _%recur248654%_ ((_%rest248656%_ _%bindings248651%_))
                    (let* ((_%$%rest248657248665%_ _%rest248656%_)
                           (_%$%else248659248673%_ (lambda () _%body248652%_))
                           (_%$%K248661248679%_
                            (lambda (_%rest248676%_ _%hd248677%_)
                              (let ((__tmp249442 (cons _%hd248677%_ '()))
                                    (__tmp249441
                                     (let ()
                                       (declare (not safe))
                                       (_%recur248654%_ _%rest248676%_))))
                                (declare (not safe))
                                (gx#core-list
                                 'let-values
                                 __tmp249442
                                 __tmp249441)))))
                      (if (pair? _%$%rest248657248665%_)
                          (let ((_%$%hd248662248682%_
                                 (##car _%$%rest248657248665%_))
                                (_%$%tl248663248684%_
                                 (##cdr _%$%rest248657248665%_)))
                            (let* ((_%hd248687%_ _%$%hd248662248682%_)
                                   (_%rest248689%_ _%$%tl248663248684%_))
                              (declare (not safe))
                              (_%$%K248661248679%_
                               _%rest248689%_
                               _%hd248687%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else248659248673%_)))))))
               (_%generate-clause248079%_
                (lambda (_%target248514%_
                         _%ids248515%_
                         _%clause248516%_
                         _%E248517%_)
                  (letrec ((_%generate1248519%_
                            (lambda (_%hd248606%_
                                     _%fender248607%_
                                     _%body248608%_)
                              (let ((_g249443_
                                     (let ()
                                       (declare (not safe))
                                       (_%parse-clause248081%_
                                        _%hd248606%_
                                        _%ids248515%_))))
                                (begin
                                  #!void
                                  (let ((_%e248610%_
                                         (##values-ref _g249443_ 0))
                                        (_%mvars248611%_
                                         (##values-ref _g249443_ 1)))
                                    (let* ((_%pvars248613%_
                                            (map gx#syntax-local-rewrap
                                                 (let ()
                                                   (##fast-call
                                                    gx#gentemps
                                                    _%mvars248611%_))))
                                           (_%E248615%_
                                            (cons _%E248517%_
                                                  (cons _%target248514%_ '())))
                                           (_%K248648%_
                                            (let ((__tmp249444
                                                   (let ((__tmp249446
                                                          (map (lambda (_%mvar248617%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%pvar248618%_)
                         (let* ((_%$%mvar248619248626%_ _%mvar248617%_)
                                (_%$%E248621248630%_
                                 (lambda ()
                                   (let ()
                                     (declare (not safe))
                                     (error '"No clause matching"
                                            _%$%mvar248619248626%_
                                            '([id . depth])))
                                   '#!void))
                                (_%$%K248622248636%_
                                 (lambda (_%depth248633%_ _%id248634%_)
                                   (cons _%id248634%_
                                         (cons (let ((__tmp249448
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#core-list
                                                         'quote
                                                         _%id248634%_)))
                                                     (__tmp249447
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#core-list
                                                         'quote
                                                         _%pvar248618%_))))
                                                 (declare (not safe))
                                                 (gx#core-list
                                                  'make-syntax-pattern
                                                  __tmp249448
                                                  __tmp249447
                                                  _%depth248633%_))
                                               '())))))
                           (if (pair? _%$%mvar248619248626%_)
                               (let ((_%$%hd248623248639%_
                                      (##car _%$%mvar248619248626%_))
                                     (_%$%tl248624248641%_
                                      (##cdr _%$%mvar248619248626%_)))
                                 (let* ((_%id248644%_ _%$%hd248623248639%_)
                                        (_%depth248646%_ _%$%tl248624248641%_))
                                   (declare (not safe))
                                   (_%$%K248622248636%_
                                    _%depth248646%_
                                    _%id248644%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%E248621248630%_)))))
                       _%mvars248611%_
                       _%pvars248613%_))
                 (__tmp249445
                  (if (eq? _%fender248607%_ '#t)
                      _%body248608%_
                      (let ()
                        (declare (not safe))
                        (gx#core-list
                         'if
                         _%fender248607%_
                         _%body248608%_
                         _%E248615%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (gx#core-list
                                                      'let-syntax
                                                      __tmp249446
                                                      __tmp249445))))
                                              (declare (not safe))
                                              (gx#core-list
                                               'lambda%
                                               _%pvars248613%_
                                               __tmp249444))))
                                      (declare (not safe))
                                      (_%generate-match248080%_
                                       _%hd248606%_
                                       _%target248514%_
                                       _%e248610%_
                                       _%mvars248611%_
                                       _%K248648%_
                                       _%E248615%_))))))))
                    (let* ((_%$%e248520248540%_ _%clause248516%_)
                           (_%$%E248529248544%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid syntax-case clause"
                                 _%$%e248520248540%_))))
                           (_%$%E248522248578%_
                            (lambda ()
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%e248520248540%_))
                                  (let ((_%$%e248530248548%_
                                         (let ()
                                           (##fast-call
                                            gx#syntax-e
                                            _%$%e248520248540%_))))
                                    (let ((_%$%hd248531248551%_
                                           (##car _%$%e248530248548%_))
                                          (_%$%tl248532248553%_
                                           (##cdr _%$%e248530248548%_)))
                                      (let ((_%hd248556%_
                                             _%$%hd248531248551%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl248532248553%_))
                                            (let ((_%$%e248533248558%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#syntax-e
                                                      _%$%tl248532248553%_))))
                                              (let ((_%$%hd248534248561%_
                                                     (##car _%$%e248533248558%_))
                                                    (_%$%tl248535248563%_
                                                     (##cdr _%$%e248533248558%_)))
                                                (let ((_%fender248566%_
                                                       _%$%hd248534248561%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl248535248563%_))
                                                      (let ((_%$%e248536248568%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#syntax-e
                                                                _%$%tl248535248563%_))))
                                                        (let ((_%$%hd248537248571%_
                                                               (##car _%$%e248536248568%_))
                                                              (_%$%tl248538248573%_
                                                               (##cdr _%$%e248536248568%_)))
                                                          (let ((_%body248576%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd248537248571%_))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl248538248573%_))
                        (let ()
                          (declare (not safe))
                          (_%generate1248519%_
                           _%hd248556%_
                           _%fender248566%_
                           _%body248576%_))
                        (let () (declare (not safe)) (_%$%E248529248544%_))))))
              (let () (declare (not safe)) (_%$%E248529248544%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%E248529248544%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E248529248544%_)))))
                           (_%$%E248521248602%_
                            (lambda ()
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%e248520248540%_))
                                  (let ((_%$%e248523248582%_
                                         (let ()
                                           (##fast-call
                                            gx#syntax-e
                                            _%$%e248520248540%_))))
                                    (let ((_%$%hd248524248585%_
                                           (##car _%$%e248523248582%_))
                                          (_%$%tl248525248587%_
                                           (##cdr _%$%e248523248582%_)))
                                      (let ((_%hd248590%_
                                             _%$%hd248524248585%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl248525248587%_))
                                            (let ((_%$%e248526248592%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#syntax-e
                                                      _%$%tl248525248587%_))))
                                              (let ((_%$%hd248527248595%_
                                                     (##car _%$%e248526248592%_))
                                                    (_%$%tl248528248597%_
                                                     (##cdr _%$%e248526248592%_)))
                                                (let ((_%body248600%_
                                                       _%$%hd248527248595%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl248528248597%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%generate1248519%_
                                                         _%hd248590%_
                                                         '#t
                                                         _%body248600%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%E248522248578%_))))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%E248522248578%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E248522248578%_))))))
                      (declare (not safe))
                      (_%$%E248521248602%_)))))
               (_%generate-match248080%_
                (lambda (_%where248259%_
                         _%target248260%_
                         _%hd248261%_
                         _%mvars248262%_
                         _%K248263%_
                         _%E248264%_)
                  (letrec ((_%BUG248266%_
                            (lambda (_%q248512%_)
                              (let ()
                                (declare (not safe))
                                (error '"BUG: syntax-case; generate"
                                       _%stx248072%_
                                       _%hd248261%_
                                       _%q248512%_))))
                           (_%recur248267%_
                            (lambda (_%e248361%_
                                     _%vars248362%_
                                     _%target248363%_
                                     _%E248364%_
                                     _%k248365%_)
                              (let* ((_%$%e248366248373%_ _%e248361%_)
                                     (_%$%E248368248377%_
                                      (lambda ()
                                        (let ()
                                          (declare (not safe))
                                          (error '"No clause matching"
                                                 _%$%e248366248373%_
                                                 '([tag . body])))
                                        '#!void))
                                     (_%$%K248369248500%_
                                      (lambda (_%body248380%_ _%tag248381%_)
                                        (let ((_%$e248383%_ _%tag248381%_))
                                          (if (eq? 'any _%$e248383%_)
                                              (_%k248365%_ _%vars248362%_)
                                              (if (eq? 'id _%$e248383%_)
                                                  (let ((__tmp249453
                                                         (let ()
                                                           (declare (not safe))
                                                           (gx#core-list
                                                            'identifier?
                                                            _%target248363%_)))
                                                        (__tmp249449
                                                         (let ((__tmp249451
                                                                (let ((__tmp249452
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (let ()
                                 (declare (not safe))
                                 (gx#core-list
                                  _%wrap-e248075%_
                                  _%body248380%_))))
                          (declare (not safe))
                          (gx#core-list
                           _%identifier=?248073%_
                           __tmp249452
                           _%target248363%_)))
                       (__tmp249450 (_%k248365%_ _%vars248362%_)))
                   (declare (not safe))
                   (gx#core-list 'if __tmp249451 __tmp249450 _%E248364%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (gx#core-list
                                                     'if
                                                     __tmp249453
                                                     __tmp249449
                                                     _%E248364%_))
                                                  (if (eq? 'var _%$e248383%_)
                                                      (_%k248365%_
                                                       (cons (cons _%body248380%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%target248363%_)
                     _%vars248362%_))
              (if (eq? 'cons _%$e248383%_)
                  (let ((_%$e248386%_ (let () (##fast-call gx#genident__1 'e)))
                        (_%$hd248387%_
                         (let () (##fast-call gx#genident__1 'hd)))
                        (_%$tl248388%_
                         (let () (##fast-call gx#genident__1 'tl))))
                    (let ((__tmp249460
                           (let ()
                             (declare (not safe))
                             (gx#core-list 'stx-pair? _%target248363%_)))
                          (__tmp249454
                           (let ((__tmp249459
                                  (cons (cons (cons _%$e248386%_ '())
                                              (cons (let ()
                                                      (declare (not safe))
                                                      (gx#core-list
                                                       _%unwrap-e248074%_
                                                       _%target248363%_))
                                                    '()))
                                        '()))
                                 (__tmp249455
                                  (let ((__tmp249458
                                         (cons (cons (cons _%$hd248387%_ '())
                                                     (cons (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#core-list
                                                              '##car
                                                              _%$e248386%_))
                                                           '()))
                                               (cons (cons (cons _%$tl248388%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())
                   (cons (let ()
                           (declare (not safe))
                           (gx#core-list '##cdr _%$e248386%_))
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '())))
                                        (__tmp249456
                                         (let* ((_%$%body248389248396%_
                                                 _%body248380%_)
                                                (_%$%E248391248400%_
                                                 (lambda ()
                                                   (let ()
                                                     (declare (not safe))
                                                     (error '"No clause matching"
                                                            _%$%body248389248396%_
                                                            '([hd . tl])))
                                                   '#!void))
                                                (_%$%K248392248408%_
                                                 (lambda (_%tl248403%_
                                                          _%hd248404%_)
                                                   (let ((__tmp249457
                                                          (lambda (_%vars248406%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%recur248267%_
                                                               _%tl248403%_
                                                               _%vars248406%_
                                                               _%$tl248388%_
                                                               _%E248364%_
                                                               _%k248365%_)))))
                                                     (declare (not safe))
                                                     (_%recur248267%_
                                                      _%hd248404%_
                                                      _%vars248362%_
                                                      _%$hd248387%_
                                                      _%E248364%_
                                                      __tmp249457)))))
                                           (if (pair? _%$%body248389248396%_)
                                               (let ((_%$%hd248393248411%_
                                                      (##car _%$%body248389248396%_))
                                                     (_%$%tl248394248413%_
                                                      (##cdr _%$%body248389248396%_)))
                                                 (let* ((_%hd248416%_
                                                         _%$%hd248393248411%_)
                                                        (_%tl248418%_
                                                         _%$%tl248394248413%_))
                                                   (declare (not safe))
                                                   (_%$%K248392248408%_
                                                    _%tl248418%_
                                                    _%hd248416%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%E248391248400%_))))))
                                    (declare (not safe))
                                    (gx#core-list
                                     'let-values
                                     __tmp249458
                                     __tmp249456))))
                             (declare (not safe))
                             (gx#core-list
                              'let-values
                              __tmp249459
                              __tmp249455))))
                      (declare (not safe))
                      (gx#core-list 'if __tmp249460 __tmp249454 _%E248364%_)))
                  (if (eq? 'splice _%$e248383%_)
                      (let* ((_%$%body248419248426%_ _%body248380%_)
                             (_%$%E248421248430%_
                              (lambda ()
                                (let ()
                                  (declare (not safe))
                                  (error '"No clause matching"
                                         _%$%body248419248426%_
                                         '([hd . tl])))
                                '#!void))
                             (_%$%K248422248482%_
                              (lambda (_%tl248433%_ _%hd248434%_)
                                (let* ((_%rlen248436%_
                                        (let ()
                                          (declare (not safe))
                                          (_%splice-rlen248268%_
                                           _%tl248433%_)))
                                       (_%$target248438%_
                                        (let ()
                                          (##fast-call
                                           gx#genident__1
                                           'target)))
                                       (_%$hd248440%_
                                        (let ()
                                          (##fast-call gx#genident__1 'hd)))
                                       (_%$tl248442%_
                                        (let ()
                                          (##fast-call gx#genident__1 'tl)))
                                       (_%$lp248444%_
                                        (let ()
                                          (##fast-call gx#genident__1 'loop)))
                                       (_%$lp-e248446%_
                                        (let ()
                                          (##fast-call gx#genident__1 'e)))
                                       (_%$lp-hd248448%_
                                        (let ()
                                          (##fast-call gx#genident__1 'lp-hd)))
                                       (_%$lp-tl248450%_
                                        (let ()
                                          (##fast-call gx#genident__1 'lp-tl)))
                                       (_%svars248452%_
                                        (let ()
                                          (declare (not safe))
                                          (_%splice-vars248269%_
                                           _%hd248434%_)))
                                       (_%lvars248454%_
                                        (let ()
                                          (##fast-call
                                           gx#gentemps
                                           _%svars248452%_)))
                                       (_%tlvars248456%_
                                        (let ()
                                          (##fast-call
                                           gx#gentemps
                                           _%svars248452%_)))
                                       (_%linit248460%_
                                        (map (lambda (_%var248458%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#core-list 'quote '())))
                                             _%lvars248454%_)))
                                  (letrec ((_%make-loop248463%_
                                            (lambda (_%vars248467%_)
                                              (let ((__tmp249462
                                                     (cons (cons (cons _%$lp248444%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '())
                         (cons (let ((__tmp249477
                                      (cons _%$hd248440%_ _%lvars248454%_))
                                     (__tmp249463
                                      (let ((__tmp249476
                                             (let ()
                                               (declare (not safe))
                                               (gx#core-list
                                                'stx-pair?
                                                _%$hd248440%_)))
                                            (__tmp249468
                                             (let ((__tmp249475
                                                    (cons (cons (cons _%$lp-e248446%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '())
                        (cons (let ()
                                (declare (not safe))
                                (gx#core-list
                                 _%unwrap-e248074%_
                                 _%$hd248440%_))
                              '()))
                  '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp249469
                                                    (let ((__tmp249474
                                                           (cons (cons (cons _%$lp-hd248448%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     '())
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#core-list '##car _%$lp-e248446%_))
                                     '()))
                         (cons (cons (cons _%$lp-tl248450%_ '())
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#core-list
                                              '##cdr
                                              _%$lp-e248446%_))
                                           '()))
                               '())))
                  (__tmp249470
                   (let ((__tmp249471
                          (lambda (_%hdvars248469%_)
                            (cons _%$lp248444%_
                                  (cons _%$lp-tl248450%_
                                        (map (lambda (_%svar248471%_
                                                      _%lvar248472%_)
                                               (let ((__tmp249472
                                                      (let ((__tmp249473
                                                             (lambda ()
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (_%BUG248266%_ _%svar248471%_)))))
                (##fast-call
                 agetq/else
                 _%svar248471%_
                 _%hdvars248469%_
                 __tmp249473))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (gx#core-list
                                                  'cons
                                                  __tmp249472
                                                  _%lvar248472%_)))
                                             _%svars248452%_
                                             _%lvars248454%_))))))
                     (declare (not safe))
                     (_%recur248267%_
                      _%hd248434%_
                      '()
                      _%$lp-hd248448%_
                      _%E248364%_
                      __tmp249471))))
              (declare (not safe))
              (gx#core-list 'let-values __tmp249474 __tmp249470))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (declare (not safe))
                                               (gx#core-list
                                                'let-values
                                                __tmp249475
                                                __tmp249469)))
                                            (__tmp249464
                                             (let ((__tmp249467
                                                    (map (lambda (_%lvar248475%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%tlvar248476%_)
                   (cons (cons _%tlvar248476%_ '())
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#core-list 'reverse _%lvar248475%_))
                               '())))
                 _%lvars248454%_
                 _%tlvars248456%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp249465
                                                    (_%k248365%_
                                                     (let ((__tmp249466
                                                            (lambda (_%svar248478%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%tlvar248479%_
                             _%r248480%_)
                      (cons (cons _%svar248478%_ _%tlvar248479%_)
                            _%r248480%_))))
               (##fast-call
                foldl__1
                __tmp249466
                _%vars248467%_
                _%svars248452%_
                _%tlvars248456%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (declare (not safe))
                                               (gx#core-list
                                                'let-values
                                                __tmp249467
                                                __tmp249465))))
                                        (declare (not safe))
                                        (gx#core-list
                                         'if
                                         __tmp249476
                                         __tmp249468
                                         __tmp249464))))
                                 (declare (not safe))
                                 (gx#core-list
                                  'lambda%
                                  __tmp249477
                                  __tmp249463))
                               '()))
                   '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (__tmp249461
                                                     (cons _%$lp248444%_
                                                           (cons _%$target248438%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%linit248460%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (gx#core-list
                                                 'letrec-values
                                                 __tmp249462
                                                 __tmp249461)))))
                                    (let ((_%body248465%_
                                           (let ((__tmp249479
                                                  (cons (cons (cons _%$target248438%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$tl248442%_ '()))
                      (cons (let ()
                              (declare (not safe))
                              (gx#core-list
                               'syntax-split-splice
                               _%target248363%_
                               _%rlen248436%_))
                            '()))
                '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp249478
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%recur248267%_
                                                     _%tl248433%_
                                                     _%vars248362%_
                                                     _%$tl248442%_
                                                     _%E248364%_
                                                     _%make-loop248463%_))))
                                             (declare (not safe))
                                             (gx#core-list
                                              'let-values
                                              __tmp249479
                                              __tmp249478))))
                                      (let ((__tmp249483
                                             (let ()
                                               (declare (not safe))
                                               (gx#core-list
                                                'stx-pair/null?
                                                _%target248363%_)))
                                            (__tmp249480
                                             (if (zero? _%rlen248436%_)
                                                 _%body248465%_
                                                 (let ((__tmp249481
                                                        (let ((__tmp249482
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#core-list 'stx-length _%target248363%_))))
                  (declare (not safe))
                  (gx#core-list 'fx>= __tmp249482 _%rlen248436%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (gx#core-list
                                                    'if
                                                    __tmp249481
                                                    _%body248465%_
                                                    _%E248364%_)))))
                                        (declare (not safe))
                                        (gx#core-list
                                         'if
                                         __tmp249483
                                         __tmp249480
                                         _%E248364%_))))))))
                        (if (pair? _%$%body248419248426%_)
                            (let ((_%$%hd248423248485%_
                                   (##car _%$%body248419248426%_))
                                  (_%$%tl248424248487%_
                                   (##cdr _%$%body248419248426%_)))
                              (let* ((_%hd248490%_ _%$%hd248423248485%_)
                                     (_%tl248492%_ _%$%tl248424248487%_))
                                (declare (not safe))
                                (_%$%K248422248482%_
                                 _%tl248492%_
                                 _%hd248490%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%E248421248430%_))))
                      (if (eq? 'null _%$e248383%_)
                          (let ((__tmp249485
                                 (let ()
                                   (declare (not safe))
                                   (gx#core-list 'stx-null? _%target248363%_)))
                                (__tmp249484 (_%k248365%_ _%vars248362%_)))
                            (declare (not safe))
                            (gx#core-list
                             'if
                             __tmp249485
                             __tmp249484
                             _%E248364%_))
                          (if (eq? 'vector _%$e248383%_)
                              (let ((_%$e248494%_
                                     (let () (##fast-call gx#genident__1 'e))))
                                (let ((__tmp249490
                                       (let ()
                                         (declare (not safe))
                                         (gx#core-list
                                          'stx-vector?
                                          _%target248363%_)))
                                      (__tmp249486
                                       (let ((__tmp249488
                                              (cons (cons (cons _%$e248494%_
                                                                '())
                                                          (cons (let ((__tmp249489
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (let ()
                                 (declare (not safe))
                                 (gx#core-list
                                  _%unwrap-e248074%_
                                  _%target248363%_))))
                          (declare (not safe))
                          (gx#core-list 'vector->list __tmp249489))
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))
                                             (__tmp249487
                                              (let ()
                                                (declare (not safe))
                                                (_%recur248267%_
                                                 _%body248380%_
                                                 _%vars248362%_
                                                 _%$e248494%_
                                                 _%E248364%_
                                                 _%k248365%_))))
                                         (declare (not safe))
                                         (gx#core-list
                                          'let-values
                                          __tmp249488
                                          __tmp249487))))
                                  (declare (not safe))
                                  (gx#core-list
                                   'if
                                   __tmp249490
                                   __tmp249486
                                   _%E248364%_)))
                              (if (eq? 'box _%$e248383%_)
                                  (let ((_%$e248496%_
                                         (let ()
                                           (##fast-call gx#genident__1 'e))))
                                    (let ((__tmp249495
                                           (let ()
                                             (declare (not safe))
                                             (gx#core-list
                                              'stx-box?
                                              _%target248363%_)))
                                          (__tmp249491
                                           (let ((__tmp249493
                                                  (cons (cons (cons _%$e248496%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())
                      (cons (let ((__tmp249494
                                   (let ()
                                     (declare (not safe))
                                     (gx#core-list
                                      _%unwrap-e248074%_
                                      _%target248363%_))))
                              (declare (not safe))
                              (gx#core-list 'unbox __tmp249494))
                            '()))
                '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp249492
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%recur248267%_
                                                     _%body248380%_
                                                     _%vars248362%_
                                                     _%$e248496%_
                                                     _%E248364%_
                                                     _%k248365%_))))
                                             (declare (not safe))
                                             (gx#core-list
                                              'let-values
                                              __tmp249493
                                              __tmp249492))))
                                      (declare (not safe))
                                      (gx#core-list
                                       'if
                                       __tmp249495
                                       __tmp249491
                                       _%E248364%_)))
                                  (if (eq? 'datum _%$e248383%_)
                                      (let ((_%$e248498%_
                                             (let ()
                                               (##fast-call
                                                gx#genident__1
                                                'e))))
                                        (let ((__tmp249501
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#core-list
                                                  'stx-datum?
                                                  _%target248363%_)))
                                              (__tmp249496
                                               (let ((__tmp249500
                                                      (cons (cons (cons _%$e248498%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '())
                          (cons (let ()
                                  (declare (not safe))
                                  (gx#core-list 'stx-e _%target248363%_))
                                '()))
                    '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (__tmp249497
                                                      (let ((__tmp249499
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#core-list 'equal? _%$e248498%_ _%body248380%_)))
                    (__tmp249498 (_%k248365%_ _%vars248362%_)))
                (declare (not safe))
                (gx#core-list 'if __tmp249499 __tmp249498 _%E248364%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (gx#core-list
                                                  'let-values
                                                  __tmp249500
                                                  __tmp249497))))
                                          (declare (not safe))
                                          (gx#core-list
                                           'if
                                           __tmp249501
                                           __tmp249496
                                           _%E248364%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%BUG248266%_
                                         _%e248361%_)))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                (if (pair? _%$%e248366248373%_)
                                    (let ((_%$%hd248370248503%_
                                           (##car _%$%e248366248373%_))
                                          (_%$%tl248371248505%_
                                           (##cdr _%$%e248366248373%_)))
                                      (let* ((_%tag248508%_
                                              _%$%hd248370248503%_)
                                             (_%body248510%_
                                              _%$%tl248371248505%_))
                                        (declare (not safe))
                                        (_%$%K248369248500%_
                                         _%body248510%_
                                         _%tag248508%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%E248368248377%_))))))
                           (_%splice-rlen248268%_
                            (lambda (_%e248323%_)
                              (let _%lp248325%_ ((_%e248327%_ _%e248323%_)
                                                 (_%n248328%_ '0))
                                (let* ((_%$%e248329248336%_ _%e248327%_)
                                       (_%$%E248331248340%_
                                        (lambda ()
                                          (let ()
                                            (declare (not safe))
                                            (error '"No clause matching"
                                                   _%$%e248329248336%_
                                                   '([tag . body])))
                                          '#!void))
                                       (_%$%K248332248349%_
                                        (lambda (_%body248343%_ _%tag248344%_)
                                          (let ((_%$e248346%_ _%tag248344%_))
                                            (if (eq? 'splice _%$e248346%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Ambiguous pattern"
                                                   _%stx248072%_
                                                   _%where248259%_))
                                                (if (eq? 'cons _%$e248346%_)
                                                    (let ((__tmp249503
                                                           (cdr _%body248343%_))
                                                          (__tmp249502
                                                           (fx+ _%n248328%_
                                                                '1)))
                                                      (declare (not safe))
                                                      (_%lp248325%_
                                                       __tmp249503
                                                       __tmp249502))
                                                    _%n248328%_))))))
                                  (if (pair? _%$%e248329248336%_)
                                      (let ((_%$%hd248333248352%_
                                             (##car _%$%e248329248336%_))
                                            (_%$%tl248334248354%_
                                             (##cdr _%$%e248329248336%_)))
                                        (let* ((_%tag248357%_
                                                _%$%hd248333248352%_)
                                               (_%body248359%_
                                                _%$%tl248334248354%_))
                                          (declare (not safe))
                                          (_%$%K248332248349%_
                                           _%body248359%_
                                           _%tag248357%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%E248331248340%_)))))))
                           (_%splice-vars248269%_
                            (lambda (_%e248279%_)
                              (let _%recur248281%_ ((_%e248283%_ _%e248279%_)
                                                    (_%vars248284%_ '()))
                                (let* ((_%$%e248285248292%_ _%e248283%_)
                                       (_%$%E248287248296%_
                                        (lambda ()
                                          (let ()
                                            (declare (not safe))
                                            (error '"No clause matching"
                                                   _%$%e248285248292%_
                                                   '([tag . body])))
                                          '#!void))
                                       (_%$%K248288248311%_
                                        (lambda (_%body248299%_ _%tag248300%_)
                                          (let ((_%$e248302%_ _%tag248300%_))
                                            (if (eq? 'var _%$e248302%_)
                                                (cons _%body248299%_
                                                      _%vars248284%_)
                                                (if (or (eq? 'cons
                                                             _%$e248302%_)
                                                        (eq? 'splice
                                                             _%$e248302%_))
                                                    (let ((__tmp249506
                                                           (cdr _%body248299%_))
                                                          (__tmp249504
                                                           (let ((__tmp249505
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (car _%body248299%_)))
                     (declare (not safe))
                     (_%recur248281%_ __tmp249505 _%vars248284%_))))
              (declare (not safe))
              (_%recur248281%_ __tmp249506 __tmp249504))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if (or (eq? 'vector
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$e248302%_)
                    (eq? 'box _%$e248302%_))
                (let ()
                  (declare (not safe))
                  (_%recur248281%_ _%body248299%_ _%vars248284%_))
                _%vars248284%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (if (pair? _%$%e248285248292%_)
                                      (let ((_%$%hd248289248314%_
                                             (##car _%$%e248285248292%_))
                                            (_%$%tl248290248316%_
                                             (##cdr _%$%e248285248292%_)))
                                        (let* ((_%tag248319%_
                                                _%$%hd248289248314%_)
                                               (_%body248321%_
                                                _%$%tl248290248316%_))
                                          (declare (not safe))
                                          (_%$%K248288248311%_
                                           _%body248321%_
                                           _%tag248319%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%E248287248296%_)))))))
                           (_%make-body248270%_
                            (lambda (_%vars248272%_)
                              (cons _%K248263%_
                                    (map (lambda (_%mvar248274%_)
                                           (let* ((_%id248276%_
                                                   (car _%mvar248274%_))
                                                  (__tmp249507
                                                   (lambda ()
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%BUG248266%_
                                                        _%id248276%_)))))
                                             (##fast-call
                                              agetq/else
                                              _%id248276%_
                                              _%vars248272%_
                                              __tmp249507)))
                                         _%mvars248262%_)))))
                    (let ()
                      (declare (not safe))
                      (_%recur248267%_
                       _%hd248261%_
                       '()
                       _%target248260%_
                       _%E248264%_
                       _%make-body248270%_)))))
               (_%parse-clause248081%_
                (lambda (_%hd248153%_ _%ids248154%_)
                  (let _%recur248156%_ ((_%e248158%_ _%hd248153%_)
                                        (_%vars248159%_ '())
                                        (_%depth248160%_ '0))
                    (if (let () (##fast-call gx#identifier? _%e248158%_))
                        (if (let () (##fast-call gx#underscore? _%e248158%_))
                            (values '(any) _%vars248159%_)
                            (if (let () (##fast-call gx#ellipsis? _%e248158%_))
                                (let ()
                                  (declare (not safe))
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Misplaced ellipsis"
                                   _%stx248072%_
                                   _%hd248153%_))
                                (if (let ((__tmp249508
                                           (lambda (_%id248165%_)
                                             (let ()
                                               (##fast-call
                                                gx#bound-identifier=?
                                                _%e248158%_
                                                _%id248165%_)))))
                                      (##fast-call
                                       find
                                       __tmp249508
                                       _%ids248154%_))
                                    (values (cons 'id _%e248158%_)
                                            _%vars248159%_)
                                    (if (let ((__tmp249509
                                               (lambda (_%var248168%_)
                                                 (let ((__tmp249510
                                                        (car _%var248168%_)))
                                                   (##fast-call
                                                    gx#bound-identifier=?
                                                    _%e248158%_
                                                    __tmp249510)))))
                                          (##fast-call
                                           find
                                           __tmp249509
                                           _%vars248159%_))
                                        (let ()
                                          (declare (not safe))
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Duplicate pattern variable"
                                           _%stx248072%_
                                           _%e248158%_))
                                        (values (cons 'var _%e248158%_)
                                                (cons (cons _%e248158%_
                                                            _%depth248160%_)
                                                      _%vars248159%_))))))
                        (if (let () (##fast-call gx#stx-pair? _%e248158%_))
                            (let* ((_%$%e248172248179%_ _%e248158%_)
                                   (_%$%E248174248183%_
                                    (lambda ()
                                      (let ()
                                        (declare (not safe))
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid syntax-case clause"
                                         _%$%e248172248179%_))))
                                   (_%$%E248173248244%_
                                    (lambda ()
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%e248172248179%_))
                                          (let ((_%$%e248175248187%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#syntax-e
                                                    _%$%e248172248179%_))))
                                            (let ((_%$%hd248176248190%_
                                                   (##car _%$%e248175248187%_))
                                                  (_%$%tl248177248192%_
                                                   (##cdr _%$%e248175248187%_)))
                                              (let* ((_%hd248195%_
                                                      _%$%hd248176248190%_)
                                                     (_%rest248197%_
                                                      _%$%tl248177248192%_)
                                                     (_%make-pair248212%_
                                                      (lambda (_%tag248199%_
                                                               _%hd248200%_
                                                               _%tl248201%_)
                                                        (let* ((_%hd-depth248203%_
                                                                (if (eq? _%tag248199%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 'splice)
                            (fx+ _%depth248160%_ '1)
                            _%depth248160%_))
                       (_g249511_
                        (let ()
                          (declare (not safe))
                          (_%recur248156%_
                           _%hd248200%_
                           _%vars248159%_
                           _%hd-depth248203%_))))
                  (begin
                    #!void
                    (let ((_%hd248205%_ (##values-ref _g249511_ 0))
                          (_%vars248206%_ (##values-ref _g249511_ 1)))
                      (let ((_g249512_
                             (let ()
                               (declare (not safe))
                               (_%recur248156%_
                                _%tl248201%_
                                _%vars248206%_
                                _%depth248160%_))))
                        (begin
                          #!void
                          (let ((_%tl248208%_ (##values-ref _g249512_ 0))
                                (_%vars248209%_ (##values-ref _g249512_ 1)))
                            (values (cons _%tag248199%_
                                          (cons _%hd248205%_ _%tl248208%_))
                                    _%vars248209%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%e248213248220%_
                                                      _%rest248197%_)
                                                     (_%$%E248215248224%_
                                                      (lambda ()
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%make-pair248212%_
                                                           'cons
                                                           _%hd248195%_
                                                           _%rest248197%_))))
                                                     (_%$%E248214248240%_
                                                      (lambda ()
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%e248213248220%_))
                                                            (let ((_%$%e248216248228%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#syntax-e _%$%e248213248220%_))))
                      (let ((_%$%hd248217248231%_ (##car _%$%e248216248228%_))
                            (_%$%tl248218248233%_ (##cdr _%$%e248216248228%_)))
                        (let* ((_%rest-hd248236%_ _%$%hd248217248231%_)
                               (_%rest-tl248238%_ _%$%tl248218248233%_))
                          (if (let ()
                                (##fast-call gx#ellipsis? _%rest-hd248236%_))
                              (let ()
                                (declare (not safe))
                                (_%make-pair248212%_
                                 'splice
                                 _%hd248195%_
                                 _%rest-tl248238%_))
                              (let ()
                                (declare (not safe))
                                (_%make-pair248212%_
                                 'cons
                                 _%hd248195%_
                                 _%rest248197%_))))))
                    (let () (declare (not safe)) (_%$%E248215248224%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%$%E248214248240%_))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%E248174248183%_))))))
                              (declare (not safe))
                              (_%$%E248173248244%_))
                            (if (let () (##fast-call gx#stx-null? _%e248158%_))
                                (values '(null) _%vars248159%_)
                                (if (let ()
                                      (##fast-call gx#stx-vector? _%e248158%_))
                                    (let ((_g249513_
                                           (let ((__tmp249514
                                                  (vector->list
                                                   (let ()
                                                     (##fast-call
                                                      gx#syntax-e
                                                      _%e248158%_)))))
                                             (declare (not safe))
                                             (_%recur248156%_
                                              __tmp249514
                                              _%vars248159%_
                                              _%depth248160%_))))
                                      (begin
                                        #!void
                                        (let ((_%e248250%_
                                               (##values-ref _g249513_ 0))
                                              (_%vars248251%_
                                               (##values-ref _g249513_ 1)))
                                          (values (cons 'vector _%e248250%_)
                                                  _%vars248251%_))))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-box?
                                           _%e248158%_))
                                        (let ((_g249515_
                                               (let ((__tmp249516
                                                      (unbox (let ()
                                                               (##fast-call
                                                                gx#syntax-e
                                                                _%e248158%_)))))
                                                 (declare (not safe))
                                                 (_%recur248156%_
                                                  __tmp249516
                                                  _%vars248159%_
                                                  _%depth248160%_))))
                                          (begin
                                            #!void
                                            (let ((_%e248254%_
                                                   (##values-ref _g249515_ 0))
                                                  (_%vars248255%_
                                                   (##values-ref _g249515_ 1)))
                                              (values (cons 'box _%e248254%_)
                                                      _%vars248255%_))))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-datum?
                                               _%e248158%_))
                                            (values (cons 'datum
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%e248158%_)))
                                                    _%vars248159%_)
                                            (let ()
                                              (declare (not safe))
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad pattern"
                                               _%stx248072%_
                                               _%e248158%_))))))))))))
        (let* ((_%$%e248082248095%_ _%stx248072%_)
               (_%$%E248084248099%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid syntax-case clause"
                     _%$%e248082248095%_))))
               (_%$%E248083248149%_
                (lambda ()
                  (if (let () (##fast-call gx#stx-pair? _%$%e248082248095%_))
                      (let ((_%$%e248085248103%_
                             (let ()
                               (##fast-call gx#syntax-e _%$%e248082248095%_))))
                        (let ((_%$%hd248086248106%_
                               (##car _%$%e248085248103%_))
                              (_%$%tl248087248108%_
                               (##cdr _%$%e248085248103%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl248087248108%_))
                              (let ((_%$%e248088248111%_
                                     (let ()
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%tl248087248108%_))))
                                (let ((_%$%hd248089248114%_
                                       (##car _%$%e248088248111%_))
                                      (_%$%tl248090248116%_
                                       (##cdr _%$%e248088248111%_)))
                                  (let ((_%expr248119%_ _%$%hd248089248114%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl248090248116%_))
                                        (let ((_%$%e248091248121%_
                                               (let ()
                                                 (##fast-call
                                                  gx#syntax-e
                                                  _%$%tl248090248116%_))))
                                          (let ((_%$%hd248092248124%_
                                                 (##car _%$%e248091248121%_))
                                                (_%$%tl248093248126%_
                                                 (##cdr _%$%e248091248121%_)))
                                            (let* ((_%ids248129%_
                                                    _%$%hd248092248124%_)
                                                   (_%clauses248131%_
                                                    _%$%tl248093248126%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#identifier-list?
                                                     _%ids248129%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-list?
                                                         _%clauses248131%_))
                                                      (let* ((_%ids248136%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#syntax->list
                         _%ids248129%_)))
                     (_%clauses248138%_
                      (let () (##fast-call gx#syntax->list _%clauses248131%_)))
                     (_%clause-ids248140%_
                      (let () (##fast-call gx#gentemps _%clauses248138%_)))
                     (_%E248142%_ (let () (##fast-call gx#genident__0)))
                     (_%target248144%_ (let () (##fast-call gx#genident__0)))
                     (_%first248146%_
                      (if (null? _%clauses248138%_)
                          _%E248142%_
                          (car _%clause-ids248140%_))))
                (let ((__tmp249518
                       (let ((__tmp249519
                              (let ((__tmp249521
                                     (let ((__tmp249525
                                            (cons (cons (cons _%E248142%_ '())
                                                        (cons (let ((__tmp249527
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons _%target248144%_ '()))
                            (__tmp249526
                             (let ()
                               (declare (not safe))
                               (gx#core-list
                                'raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%target248144%_))))
                        (declare (not safe))
                        (gx#core-list 'lambda% __tmp249527 __tmp249526))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '()))
                                           (__tmp249522
                                            (let ((__tmp249524
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%generate-bindings248077%_
                                                      _%target248144%_
                                                      _%ids248136%_
                                                      _%clauses248138%_
                                                      _%clause-ids248140%_
                                                      _%E248142%_)))
                                                  (__tmp249523
                                                   (cons _%first248146%_
                                                         (cons _%expr248119%_
                                                               '()))))
                                              (declare (not safe))
                                              (_%generate-body248078%_
                                               __tmp249524
                                               __tmp249523))))
                                       (declare (not safe))
                                       (gx#core-list
                                        'let-values
                                        __tmp249525
                                        __tmp249522)))
                                    (__tmp249520
                                     (let ()
                                       (##fast-call
                                        gx#stx-source
                                        _%stx248072%_))))
                                (##fast-call
                                 gx#stx-wrap-source
                                 __tmp249521
                                 __tmp249520))))
                         (declare (not safe))
                         (gx#core-list
                          'begin-annotation
                          '@syntax-case
                          __tmp249519)))
                      (__tmp249517
                       (let () (##fast-call gx#stx-source _%stx248072%_))))
                  (##fast-call gx#stx-wrap-source __tmp249518 __tmp249517)))
              (let ()
                (declare (not safe))
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; clauses expected"
                 _%stx248072%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad template identifier list"
                                                     _%stx248072%_
                                                     _%ids248129%_))))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%E248084248099%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%E248084248099%_)))))
                      (let () (declare (not safe)) (_%$%E248084248099%_))))))
          (declare (not safe))
          (_%$%E248083248149%_)))))
  (define gx#macro-expand-syntax-case__0
    (lambda (_%stx248801%_)
      (let* ((_%identifier=?248803%_ 'free-identifier=?)
             (_%unwrap-e248805%_ 'syntax-e)
             (_%wrap-e248807%_ 'quote-syntax))
        (gx#macro-expand-syntax-case__%
         _%stx248801%_
         _%identifier=?248803%_
         _%unwrap-e248805%_
         _%wrap-e248807%_))))
  (define gx#macro-expand-syntax-case__1
    (lambda (_%stx248809%_ _%identifier=?248810%_)
      (let* ((_%unwrap-e248812%_ 'syntax-e) (_%wrap-e248814%_ 'quote-syntax))
        (gx#macro-expand-syntax-case__%
         _%stx248809%_
         _%identifier=?248810%_
         _%unwrap-e248812%_
         _%wrap-e248814%_))))
  (define gx#macro-expand-syntax-case__2
    (lambda (_%stx248816%_ _%identifier=?248817%_ _%unwrap-e248818%_)
      (let ((_%wrap-e248820%_ 'quote-syntax))
        (gx#macro-expand-syntax-case__%
         _%stx248816%_
         _%identifier=?248817%_
         _%unwrap-e248818%_
         _%wrap-e248820%_))))
  (define gx#macro-expand-syntax-case
    (lambda (_g249528_
             #!optional
             (_g249529_ '#!missing-argument)
             (_g249530_ '#!missing-argument)
             (_g249531_ '#!missing-argument))
      (cond ((##eq? _g249529_ '#!missing-argument)
             (gx#macro-expand-syntax-case__0 _g249528_))
            ((##eq? _g249530_ '#!missing-argument)
             (gx#macro-expand-syntax-case__1 _g249528_ _g249529_))
            ((##eq? _g249531_ '#!missing-argument)
             (gx#macro-expand-syntax-case__2 _g249528_ _g249529_ _g249530_))
            (else
             (gx#macro-expand-syntax-case__%
              _g249528_
              _g249529_
              _g249530_
              _g249531_)))))
  (define gx#syntax-local-pattern?
    (lambda (_%stx248069%_)
      (if (let () (##fast-call gx#identifier? _%stx248069%_))
          (##structure-instance-of?
           (let () (##fast-call gx#syntax-local-e__% _%stx248069%_ false))
           'gx#syntax-pattern::t)
          '#f)))
  (define gx#syntax-check-splice-targets
    (lambda (_%hd248027%_ . _%rest248028%_)
      (let ((_%len248030%_ (length _%hd248027%_)))
        (let _%lp248032%_ ((_%rest248034%_ _%rest248028%_))
          (let* ((_%$%rest248035248043%_ _%rest248034%_)
                 (_%$%else248037248051%_ (lambda () '#!void))
                 (_%$%K248039248057%_
                  (lambda (_%rest248054%_ _%hd248055%_)
                    (if (##fx= _%len248030%_ (length _%hd248055%_))
                        (let ()
                          (declare (not safe))
                          (_%lp248032%_ _%rest248054%_))
                        (let ()
                          (declare (not safe))
                          (gx#raise-syntax-error
                           '#f
                           '"Splice length mismatch"
                           _%hd248055%_))))))
            (if (pair? _%$%rest248035248043%_)
                (let ((_%$%hd248040248060%_ (##car _%$%rest248035248043%_))
                      (_%$%tl248041248062%_ (##cdr _%$%rest248035248043%_)))
                  (let* ((_%hd248065%_ _%$%hd248040248060%_)
                         (_%rest248067%_ _%$%tl248041248062%_))
                    (declare (not safe))
                    (_%$%K248039248057%_ _%rest248067%_ _%hd248065%_)))
                '#!void))))))
  (define gx#syntax-split-splice
    (lambda (_%stx247977%_ _%n247978%_)
      (let _%lp247980%_ ((_%rest247983%_ _%stx247977%_) (_%r247985%_ '()))
        (if (let () (##fast-call gx#stx-pair? _%rest247983%_))
            (let* ((_%$%g247987247994%_
                    (let () (##fast-call gx#syntax-e _%rest247983%_)))
                   (_%$%E247989247998%_
                    (lambda ()
                      (let ()
                        (declare (not safe))
                        (error '"No clause matching"
                               _%$%g247987247994%_
                               '([hd . rest])))
                      '#!void))
                   (_%$%K247990248005%_
                    (lambda (_%rest248001%_ _%hd248002%_)
                      (let ((__tmp249532 (cons _%hd248002%_ _%r247985%_)))
                        (declare (not safe))
                        (_%lp247980%_ _%rest248001%_ __tmp249532)))))
              (if (pair? _%$%g247987247994%_)
                  (let ((_%$%hd247991248008%_ (##car _%$%g247987247994%_))
                        (_%$%tl247992248010%_ (##cdr _%$%g247987247994%_)))
                    (let* ((_%hd248013%_ _%$%hd247991248008%_)
                           (_%rest248015%_ _%$%tl247992248010%_))
                      (declare (not safe))
                      (_%$%K247990248005%_ _%rest248015%_ _%hd248013%_)))
                  (let () (declare (not safe)) (_%$%E247989247998%_))))
            (let _%lp248017%_ ((_%n248019%_ _%n247978%_)
                               (_%l248020%_ _%r247985%_)
                               (_%r248022%_ _%rest247983%_))
              (if (null? _%l248020%_)
                  (values _%l248020%_ _%r248022%_)
                  (if (fxpositive? _%n248019%_)
                      (let ((__tmp249535 (fx- _%n248019%_ '1))
                            (__tmp249534 (cdr _%l248020%_))
                            (__tmp249533 (cons (car _%l248020%_) _%r248022%_)))
                        (declare (not safe))
                        (_%lp248017%_ __tmp249535 __tmp249534 __tmp249533))
                      (values (reverse! _%l248020%_) _%r248022%_))))))))
  (define gx#syntax-split-splice->vector
    (lambda (_%stx247927%_ _%n247928%_)
      (let _%lp247930%_ ((_%rest247933%_ _%stx247927%_) (_%r247935%_ '()))
        (if (let () (##fast-call gx#stx-pair? _%rest247933%_))
            (let* ((_%$%g247937247944%_
                    (let () (##fast-call gx#syntax-e _%rest247933%_)))
                   (_%$%E247939247948%_
                    (lambda ()
                      (let ()
                        (declare (not safe))
                        (error '"No clause matching"
                               _%$%g247937247944%_
                               '([hd . rest])))
                      '#!void))
                   (_%$%K247940247955%_
                    (lambda (_%rest247951%_ _%hd247952%_)
                      (let ((__tmp249536 (cons _%hd247952%_ _%r247935%_)))
                        (declare (not safe))
                        (_%lp247930%_ _%rest247951%_ __tmp249536)))))
              (if (pair? _%$%g247937247944%_)
                  (let ((_%$%hd247941247958%_ (##car _%$%g247937247944%_))
                        (_%$%tl247942247960%_ (##cdr _%$%g247937247944%_)))
                    (let* ((_%hd247963%_ _%$%hd247941247958%_)
                           (_%rest247965%_ _%$%tl247942247960%_))
                      (declare (not safe))
                      (_%$%K247940247955%_ _%rest247965%_ _%hd247963%_)))
                  (let () (declare (not safe)) (_%$%E247939247948%_))))
            (let _%lp247967%_ ((_%n247969%_ _%n247928%_)
                               (_%l247970%_ _%r247935%_)
                               (_%r247972%_ _%rest247933%_))
              (if (null? _%l247970%_)
                  (vector _%l247970%_ _%r247972%_)
                  (if (fxpositive? _%n247969%_)
                      (let ((__tmp249539 (fx- _%n247969%_ '1))
                            (__tmp249538 (cdr _%l247970%_))
                            (__tmp249537 (cons (car _%l247970%_) _%r247972%_)))
                        (declare (not safe))
                        (_%lp247967%_ __tmp249539 __tmp249538 __tmp249537))
                      (vector (reverse! _%l247970%_) _%r247972%_)))))))))
