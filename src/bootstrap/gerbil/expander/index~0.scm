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
    (lambda _%$args232080%_
      (##apply make-instance gx#local-table-view::t _%$args232080%_)))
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
       (lambda (_%key232075%_)
         (if (pair? _%key232075%_)
             (##fxxor (fxarithmetic-shift-left
                       (##symbol-hash (##car _%key232075%_))
                       '1)
                      (##symbol-hash (##cdr _%key232075%_)))
             (##symbol-hash _%key232075%_)))
       (lambda (_%a232077%_ _%b232078%_)
         (if (pair? _%a232077%_)
             (if (pair? _%b232078%_)
                 (if (eq? (##car _%a232077%_) (##car _%b232078%_))
                     (eq? (##cdr _%a232077%_) (##cdr _%b232078%_))
                     '#f)
                 '#f)
             (eq? _%a232077%_ _%b232078%_))))))
  (define gx#local-name-present?
    (lambda (_%index232029%_ _%name232030%_)
      (let ((_%table232032%_ (##fast-call &raw-table-table _%index232029%_))
            (_%seed232033%_ (##fast-call &raw-table-seed _%index232029%_)))
        (let* ((_%h232035%_
                (fxxor (##symbol-hash _%name232030%_) _%seed232033%_))
               (_%size232038%_ (vector-length _%table232032%_))
               (_%entries232041%_ (##fxquotient _%size232038%_ '2))
               (_%start232044%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h232035%_ _%entries232041%_)
                 '1)))
          (let _%loop232048%_ ((_%probe232051%_ _%start232044%_)
                               (_%i232053%_ '1)
                               (_%deleted232055%_ '#f))
            (let ((_%k232058%_ (vector-ref _%table232032%_ _%probe232051%_)))
              (if (eq? _%k232058%_ (macro-unused-obj))
                  '#f
                  (if (eq? _%k232058%_ (macro-deleted-obj))
                      (_%loop232048%_
                       (let ((_%next-probe232063%_
                              (fx+ _%start232044%_
                                   _%i232053%_
                                   (let ((_g232084_ _%i232053%_)
                                         (_g232085_ _%i232053%_))
                                     (let ((_g232086_
                                            (##fx*? _g232084_ _g232085_)))
                                       (if _g232086_
                                           _g232086_
                                           (fx* _g232084_ _g232085_)))))))
                         (fxmodulo _%next-probe232063%_ _%size232038%_))
                       (let ((_g232087_ _%i232053%_) (_g232088_ '1))
                         (let ((_g232089_ (##fx+? _g232087_ _g232088_)))
                           (if _g232089_ _g232089_ (fx+ _g232087_ _g232088_))))
                       (let ((_%$e232066%_ _%deleted232055%_))
                         (if _%$e232066%_ _%$e232066%_ _%probe232051%_)))
                      (if (eq? _%name232030%_ _%k232058%_)
                          (vector-ref
                           _%table232032%_
                           (let ((_g232090_ _%probe232051%_) (_g232091_ '1))
                             (let ((_g232092_ (##fx+? _g232090_ _g232091_)))
                               (if _g232092_
                                   _g232092_
                                   (fx+ _g232090_ _g232091_)))))
                          (_%loop232048%_
                           (let ((_%next-probe232071%_
                                  (fx+ _%start232044%_
                                       _%i232053%_
                                       (let ((_g232093_ _%i232053%_)
                                             (_g232094_ _%i232053%_))
                                         (let ((_g232095_
                                                (##fx*? _g232093_ _g232094_)))
                                           (if _g232095_
                                               _g232095_
                                               (fx* _g232093_ _g232094_)))))))
                             (fxmodulo _%next-probe232071%_ _%size232038%_))
                           (let ((_g232096_ _%i232053%_) (_g232097_ '1))
                             (let ((_g232098_ (##fx+? _g232096_ _g232097_)))
                               (if _g232098_
                                   _g232098_
                                   (fx+ _g232096_ _g232097_))))
                           _%deleted232055%_))))))))))
  (define gx#probe-local-binding
    (lambda (_%index231831%_ _%id231832%_ _%name231833%_ _%default231834%_)
      (let ((_%table231987%_ (##fast-call &raw-table-table _%index231831%_))
            (_%seed231988%_ (##fast-call &raw-table-seed _%index231831%_)))
        (let* ((_%h231990%_
                (fxxor (##fxxor (fxarithmetic-shift-left
                                 (##symbol-hash _%id231832%_)
                                 '1)
                                (##symbol-hash _%name231833%_))
                       _%seed231988%_))
               (_%size231993%_ (vector-length _%table231987%_))
               (_%entries231996%_ (##fxquotient _%size231993%_ '2))
               (_%start231999%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h231990%_ _%entries231996%_)
                 '1)))
          (let _%loop232003%_ ((_%probe232006%_ _%start231999%_)
                               (_%i232008%_ '1)
                               (_%deleted232010%_ '#f))
            (let ((_%k232013%_ (vector-ref _%table231987%_ _%probe232006%_)))
              (if (eq? _%k232013%_ (macro-unused-obj))
                  _%default231834%_
                  (if (eq? _%k232013%_ (macro-deleted-obj))
                      (_%loop232003%_
                       (let ((_%next-probe232018%_
                              (fx+ _%start231999%_
                                   _%i232008%_
                                   (let ((_g232101_ _%i232008%_)
                                         (_g232102_ _%i232008%_))
                                     (let ((_g232103_
                                            (##fx*? _g232101_ _g232102_)))
                                       (if _g232103_
                                           _g232103_
                                           (fx* _g232101_ _g232102_)))))))
                         (fxmodulo _%next-probe232018%_ _%size231993%_))
                       (let ((_g232104_ _%i232008%_) (_g232105_ '1))
                         (let ((_g232106_ (##fx+? _g232104_ _g232105_)))
                           (if _g232106_ _g232106_ (fx+ _g232104_ _g232105_))))
                       (let ((_%$e232021%_ _%deleted232010%_))
                         (if _%$e232021%_ _%$e232021%_ _%probe232006%_)))
                      (if (and (pair? _%k232013%_)
                               (eq? _%id231832%_ (##car _%k232013%_))
                               (eq? _%name231833%_ (##cdr _%k232013%_)))
                          (vector-ref
                           _%table231987%_
                           (let ((_g232107_ _%probe232006%_) (_g232108_ '1))
                             (let ((_g232109_ (##fx+? _g232107_ _g232108_)))
                               (if _g232109_
                                   _g232109_
                                   (fx+ _g232107_ _g232108_)))))
                          (_%loop232003%_
                           (let ((_%next-probe232026%_
                                  (fx+ _%start231999%_
                                       _%i232008%_
                                       (let ((_g232110_ _%i232008%_)
                                             (_g232111_ _%i232008%_))
                                         (let ((_g232112_
                                                (##fx*? _g232110_ _g232111_)))
                                           (if _g232112_
                                               _g232112_
                                               (fx* _g232110_ _g232111_)))))))
                             (fxmodulo _%next-probe232026%_ _%size231993%_))
                           (let ((_g232113_ _%i232008%_) (_g232114_ '1))
                             (let ((_g232115_ (##fx+? _g232113_ _g232114_)))
                               (if _g232115_
                                   _g232115_
                                   (fx+ _g232113_ _g232114_))))
                           _%deleted232010%_))))))))))
  (define gx#make-local-view__%
    (lambda (_%id231804%_
             _%parent-table231805%_
             _%super231806%_
             _%origin231807%_)
      (if (##structure-direct-instance-of?
           _%parent-table231805%_
           'gx#local-table-view::t)
          (##structure
           gx#local-table-view::t
           (##unchecked-structure-ref _%parent-table231805%_ '1 '#f '#f)
           _%id231804%_
           (##unchecked-structure-ref _%parent-table231805%_ '3 '#f '#f))
          (let ((_%index231815%_
                 (let ((_%$e231809%_
                        (if _%origin231807%_
                            (##unchecked-structure-ref
                             _%origin231807%_
                             '1
                             '#f
                             '#f)
                            '#f)))
                   (if _%$e231809%_
                       _%$e231809%_
                       (let ((_%$e231812%_ (gx#current-local-index)))
                         (if _%$e231812%_
                             _%$e231812%_
                             (gx#make-local-index)))))))
            (##structure
             gx#local-table-view::t
             _%index231815%_
             _%id231804%_
             _%super231806%_)))))
  (define gx#make-local-view__0
    (lambda (_%id231820%_ _%parent-table231821%_ _%super231822%_)
      (let ((_%origin231824%_ '#f))
        (gx#make-local-view__%
         _%id231820%_
         _%parent-table231821%_
         _%super231822%_
         _%origin231824%_))))
  (define gx#make-local-view
    (lambda (_g232117_
             _g232118_
             _g232119_
             #!optional
             (_g232120_ '#!missing-argument))
      (cond ((##eq? _g232120_ '#!missing-argument)
             (gx#make-local-view__0 _g232117_ _g232118_ _g232119_))
            (else
             (gx#make-local-view__%
              _g232117_
              _g232118_
              _g232119_
              _g232120_)))))
  (define gx#local-table-ref
    (lambda (_%view231799%_ _%key231800%_ _%default231801%_)
      (gx#probe-local-binding
       (##unchecked-structure-ref _%view231799%_ '1 '#f '#f)
       (##unchecked-structure-ref _%view231799%_ '2 '#f '#f)
       _%key231800%_
       _%default231801%_)))
  (define gx#local-table-set!
    (lambda (_%view231793%_ _%key231794%_ _%value231795%_)
      (let ((_%index231797%_
             (##unchecked-structure-ref _%view231793%_ '1 '#f '#f)))
        (if (gx#local-name-present? _%index231797%_ _%key231794%_)
            '#!void
            (##fast-call raw-table-set! _%index231797%_ _%key231794%_ '#t))
        (##fast-call
         raw-table-set!
         _%index231797%_
         (cons (##unchecked-structure-ref _%view231793%_ '2 '#f '#f)
               _%key231794%_)
         _%value231795%_))))
  (define gx#local-table-for-each
    (lambda (_%view231785%_ _%visit231786%_)
      (let ((_%id231788%_
             (##unchecked-structure-ref _%view231785%_ '2 '#f '#f)))
        (##fast-call
         raw-table-for-each
         (##unchecked-structure-ref _%view231785%_ '1 '#f '#f)
         (lambda (_%key231790%_ _%value231791%_)
           (if (and (pair? _%key231790%_)
                    (eq? (##car _%key231790%_) _%id231788%_))
               (_%visit231786%_ (##cdr _%key231790%_) _%value231791%_)
               '#!void))))))
  (define gx#context-table->list
    (lambda (_%table231776%_)
      (let ((_%entries231778%_ '()))
        (letrec ((_%collect231780%_
                  (lambda (_%key231782%_ _%value231783%_)
                    (set! _%entries231778%_
                          (cons (cons _%key231782%_ _%value231783%_)
                                _%entries231778%_)))))
          (if (##structure-direct-instance-of?
               _%table231776%_
               'gx#local-table-view::t)
              (gx#local-table-for-each _%table231776%_ _%collect231780%_)
              (##fast-call
               raw-table-for-each
               _%table231776%_
               _%collect231780%_))
          _%entries231778%_)))))
