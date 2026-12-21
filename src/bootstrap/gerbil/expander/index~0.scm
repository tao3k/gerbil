(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define gx#local-table-view::t
    (##fast-call
     make-class-type
     'gx#local-table-view::t
     'local-table-view
     (list)
     '(index id boundary)
     (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '((print: id))))
     '#f))
  (define gx#local-table-view?
    (##fast-call __make-class-predicate gx#local-table-view::t))
  (define gx#make-local-table-view
    (lambda _%$args232843%_
      (##apply make-instance gx#local-table-view::t _%$args232843%_)))
  (define gx#local-table-view-index
    (##fast-call __make-class-slot-accessor gx#local-table-view::t 'index))
  (define gx#local-table-view-id
    (##fast-call __make-class-slot-accessor gx#local-table-view::t 'id))
  (define gx#local-table-view-boundary
    (##fast-call __make-class-slot-accessor gx#local-table-view::t 'boundary))
  (define gx#local-table-view-index-set!
    (##fast-call __make-class-slot-mutator gx#local-table-view::t 'index))
  (define gx#local-table-view-id-set!
    (##fast-call __make-class-slot-mutator gx#local-table-view::t 'id))
  (define gx#local-table-view-boundary-set!
    (##fast-call __make-class-slot-mutator gx#local-table-view::t 'boundary))
  (define gx#&local-table-view-index
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-table-view::t
     'index))
  (define gx#&local-table-view-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-table-view::t
     'id))
  (define gx#&local-table-view-boundary
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-table-view::t
     'boundary))
  (define gx#&local-table-view-index-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#local-table-view::t
     'index))
  (define gx#&local-table-view-id-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#local-table-view::t
     'id))
  (define gx#&local-table-view-boundary-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#local-table-view::t
     'boundary))
  (define gx#current-local-index (make-parameter '#f))
  (define gx#make-local-index
    (lambda ()
      (##fast-call
       make-raw-table__0
       '#f
       (lambda (_%key232838%_)
         (if (pair? _%key232838%_)
             (##fxxor (fxarithmetic-shift-left
                       (##symbol-hash (##car _%key232838%_))
                       '1)
                      (##symbol-hash (##cdr _%key232838%_)))
             (##symbol-hash _%key232838%_)))
       (lambda (_%a232840%_ _%b232841%_)
         (if (pair? _%a232840%_)
             (if (pair? _%b232841%_)
                 (if (eq? (##car _%a232840%_) (##car _%b232841%_))
                     (eq? (##cdr _%a232840%_) (##cdr _%b232841%_))
                     '#f)
                 '#f)
             (eq? _%a232840%_ _%b232841%_))))))
  (define gx#local-name-present?
    (lambda (_%index232792%_ _%name232793%_)
      (let ((_%table232795%_ (##fast-call &raw-table-table _%index232792%_))
            (_%seed232796%_ (##fast-call &raw-table-seed _%index232792%_)))
        (let* ((_%h232798%_
                (fxxor (##symbol-hash _%name232793%_) _%seed232796%_))
               (_%size232801%_ (vector-length _%table232795%_))
               (_%entries232804%_ (##fxquotient _%size232801%_ '2))
               (_%start232807%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h232798%_ _%entries232804%_)
                 '1)))
          (let _%loop232811%_ ((_%probe232814%_ _%start232807%_)
                               (_%i232816%_ '1)
                               (_%deleted232818%_ '#f))
            (let ((_%k232821%_ (vector-ref _%table232795%_ _%probe232814%_)))
              (if (eq? _%k232821%_ (macro-unused-obj))
                  '#f
                  (if (eq? _%k232821%_ (macro-deleted-obj))
                      (_%loop232811%_
                       (let ((_%next-probe232826%_
                              (fx+ _%start232807%_
                                   _%i232816%_
                                   (let ((_g232847_ _%i232816%_)
                                         (_g232848_ _%i232816%_))
                                     (let ((_g232849_
                                            (##fx*? _g232847_ _g232848_)))
                                       (if _g232849_
                                           _g232849_
                                           (fx* _g232847_ _g232848_)))))))
                         (fxmodulo _%next-probe232826%_ _%size232801%_))
                       (let ((_g232850_ _%i232816%_) (_g232851_ '1))
                         (let ((_g232852_ (##fx+? _g232850_ _g232851_)))
                           (if _g232852_ _g232852_ (fx+ _g232850_ _g232851_))))
                       (let ((_%$e232829%_ _%deleted232818%_))
                         (if _%$e232829%_ _%$e232829%_ _%probe232814%_)))
                      (if (eq? _%name232793%_ _%k232821%_)
                          (vector-ref
                           _%table232795%_
                           (let ((_g232853_ _%probe232814%_) (_g232854_ '1))
                             (let ((_g232855_ (##fx+? _g232853_ _g232854_)))
                               (if _g232855_
                                   _g232855_
                                   (fx+ _g232853_ _g232854_)))))
                          (_%loop232811%_
                           (let ((_%next-probe232834%_
                                  (fx+ _%start232807%_
                                       _%i232816%_
                                       (let ((_g232856_ _%i232816%_)
                                             (_g232857_ _%i232816%_))
                                         (let ((_g232858_
                                                (##fx*? _g232856_ _g232857_)))
                                           (if _g232858_
                                               _g232858_
                                               (fx* _g232856_ _g232857_)))))))
                             (fxmodulo _%next-probe232834%_ _%size232801%_))
                           (let ((_g232859_ _%i232816%_) (_g232860_ '1))
                             (let ((_g232861_ (##fx+? _g232859_ _g232860_)))
                               (if _g232861_
                                   _g232861_
                                   (fx+ _g232859_ _g232860_))))
                           _%deleted232818%_))))))))))
  (define gx#probe-local-binding
    (lambda (_%index232594%_ _%id232595%_ _%name232596%_ _%default232597%_)
      (let ((_%table232750%_ (##fast-call &raw-table-table _%index232594%_))
            (_%seed232751%_ (##fast-call &raw-table-seed _%index232594%_)))
        (let* ((_%h232753%_
                (fxxor (##fxxor (fxarithmetic-shift-left
                                 (##symbol-hash _%id232595%_)
                                 '1)
                                (##symbol-hash _%name232596%_))
                       _%seed232751%_))
               (_%size232756%_ (vector-length _%table232750%_))
               (_%entries232759%_ (##fxquotient _%size232756%_ '2))
               (_%start232762%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h232753%_ _%entries232759%_)
                 '1)))
          (let _%loop232766%_ ((_%probe232769%_ _%start232762%_)
                               (_%i232771%_ '1)
                               (_%deleted232773%_ '#f))
            (let ((_%k232776%_ (vector-ref _%table232750%_ _%probe232769%_)))
              (if (eq? _%k232776%_ (macro-unused-obj))
                  _%default232597%_
                  (if (eq? _%k232776%_ (macro-deleted-obj))
                      (_%loop232766%_
                       (let ((_%next-probe232781%_
                              (fx+ _%start232762%_
                                   _%i232771%_
                                   (let ((_g232864_ _%i232771%_)
                                         (_g232865_ _%i232771%_))
                                     (let ((_g232866_
                                            (##fx*? _g232864_ _g232865_)))
                                       (if _g232866_
                                           _g232866_
                                           (fx* _g232864_ _g232865_)))))))
                         (fxmodulo _%next-probe232781%_ _%size232756%_))
                       (let ((_g232867_ _%i232771%_) (_g232868_ '1))
                         (let ((_g232869_ (##fx+? _g232867_ _g232868_)))
                           (if _g232869_ _g232869_ (fx+ _g232867_ _g232868_))))
                       (let ((_%$e232784%_ _%deleted232773%_))
                         (if _%$e232784%_ _%$e232784%_ _%probe232769%_)))
                      (if (and (pair? _%k232776%_)
                               (eq? _%id232595%_ (##car _%k232776%_))
                               (eq? _%name232596%_ (##cdr _%k232776%_)))
                          (vector-ref
                           _%table232750%_
                           (let ((_g232870_ _%probe232769%_) (_g232871_ '1))
                             (let ((_g232872_ (##fx+? _g232870_ _g232871_)))
                               (if _g232872_
                                   _g232872_
                                   (fx+ _g232870_ _g232871_)))))
                          (_%loop232766%_
                           (let ((_%next-probe232789%_
                                  (fx+ _%start232762%_
                                       _%i232771%_
                                       (let ((_g232873_ _%i232771%_)
                                             (_g232874_ _%i232771%_))
                                         (let ((_g232875_
                                                (##fx*? _g232873_ _g232874_)))
                                           (if _g232875_
                                               _g232875_
                                               (fx* _g232873_ _g232874_)))))))
                             (fxmodulo _%next-probe232789%_ _%size232756%_))
                           (let ((_g232876_ _%i232771%_) (_g232877_ '1))
                             (let ((_g232878_ (##fx+? _g232876_ _g232877_)))
                               (if _g232878_
                                   _g232878_
                                   (fx+ _g232876_ _g232877_))))
                           _%deleted232773%_))))))))))
  (define gx#make-local-view__%
    (lambda (_%id232567%_
             _%parent-table232568%_
             _%super232569%_
             _%origin232570%_)
      (if (##structure-direct-instance-of?
           _%parent-table232568%_
           'gx#local-table-view::t)
          (##structure
           gx#local-table-view::t
           (##unchecked-structure-ref _%parent-table232568%_ '1 '#f '#f)
           _%id232567%_
           (##unchecked-structure-ref _%parent-table232568%_ '3 '#f '#f))
          (let ((_%index232578%_
                 (let ((_%$e232572%_
                        (if _%origin232570%_
                            (##unchecked-structure-ref
                             _%origin232570%_
                             '1
                             '#f
                             '#f)
                            '#f)))
                   (if _%$e232572%_
                       _%$e232572%_
                       (let ((_%$e232575%_ (gx#current-local-index)))
                         (if _%$e232575%_
                             _%$e232575%_
                             (gx#make-local-index)))))))
            (##structure
             gx#local-table-view::t
             _%index232578%_
             _%id232567%_
             _%super232569%_)))))
  (define gx#make-local-view__0
    (lambda (_%id232583%_ _%parent-table232584%_ _%super232585%_)
      (let ((_%origin232587%_ '#f))
        (gx#make-local-view__%
         _%id232583%_
         _%parent-table232584%_
         _%super232585%_
         _%origin232587%_))))
  (define gx#make-local-view
    (lambda (_g232880_
             _g232881_
             _g232882_
             #!optional
             (_g232883_ '#!missing-argument))
      (cond ((##eq? _g232883_ '#!missing-argument)
             (gx#make-local-view__0 _g232880_ _g232881_ _g232882_))
            (else
             (gx#make-local-view__%
              _g232880_
              _g232881_
              _g232882_
              _g232883_)))))
  (define gx#local-table-ref
    (lambda (_%view232562%_ _%key232563%_ _%default232564%_)
      (gx#probe-local-binding
       (##unchecked-structure-ref _%view232562%_ '1 '#f '#f)
       (##unchecked-structure-ref _%view232562%_ '2 '#f '#f)
       _%key232563%_
       _%default232564%_)))
  (define gx#local-table-set!
    (lambda (_%view232556%_ _%key232557%_ _%value232558%_)
      (let ((_%index232560%_
             (##unchecked-structure-ref _%view232556%_ '1 '#f '#f)))
        (if (gx#local-name-present? _%index232560%_ _%key232557%_)
            '#!void
            (##fast-call raw-table-set! _%index232560%_ _%key232557%_ '#t))
        (##fast-call
         raw-table-set!
         _%index232560%_
         (cons (##unchecked-structure-ref _%view232556%_ '2 '#f '#f)
               _%key232557%_)
         _%value232558%_))))
  (define gx#local-table-for-each
    (lambda (_%view232548%_ _%visit232549%_)
      (let ((_%id232551%_
             (##unchecked-structure-ref _%view232548%_ '2 '#f '#f)))
        (##fast-call
         raw-table-for-each
         (##unchecked-structure-ref _%view232548%_ '1 '#f '#f)
         (lambda (_%key232553%_ _%value232554%_)
           (if (and (pair? _%key232553%_)
                    (eq? (##car _%key232553%_) _%id232551%_))
               (_%visit232549%_ (##cdr _%key232553%_) _%value232554%_)
               '#!void))))))
  (define gx#context-table->list
    (lambda (_%table232539%_)
      (let ((_%entries232541%_ '()))
        (letrec ((_%collect232543%_
                  (lambda (_%key232545%_ _%value232546%_)
                    (set! _%entries232541%_
                          (cons (cons _%key232545%_ _%value232546%_)
                                _%entries232541%_)))))
          (if (##structure-direct-instance-of?
               _%table232539%_
               'gx#local-table-view::t)
              (gx#local-table-for-each _%table232539%_ _%collect232543%_)
              (##fast-call
               raw-table-for-each
               _%table232539%_
               _%collect232543%_))
          _%entries232541%_)))))
