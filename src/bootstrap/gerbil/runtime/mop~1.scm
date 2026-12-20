(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[1]#_g199668_|
    (gx#core-deserialize-mark
     '(0)
     (gx#import-module '(:gerbil/core/contract TypedDefinitions))))
  (define |[1]#_g199669_|
    (##structure
     gx#syntax-quote::t
     'return-contract
     #f
     (gx#current-expander-context)
     (list |[1]#_g199668_|)
     #f))
  (define |[1]#_g199670_|
    (##structure
     gx#syntax-quote::t
     'using
     #f
     (gx#current-expander-context)
     (list |[1]#_g199668_|)
     #f))
  (define |[1]#_g199807_|
    (gx#core-deserialize-mark
     '(0)
     (gx#import-module '(:gerbil/core/contract TypedDefinitions))))
  (define |[1]#_g199808_|
    (##structure
     gx#syntax-quote::t
     'return-contract
     #f
     (gx#current-expander-context)
     (list |[1]#_g199807_|)
     #f))
  (define |[1]#_g199809_|
    (##structure
     gx#syntax-quote::t
     'using
     #f
     (gx#current-expander-context)
     (list |[1]#_g199807_|)
     #f))
  (begin
    (define |[:0:]#@class-type|
      (let ((__tmp199651 (gx#datum->syntax '#f 'class-type))
            (__tmp199650 (gx#datum->syntax '#f '__class-type))
            (__tmp199649
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199651
         __tmp199650
         __tmp199649)))
    (define |[:0:]#@class-type=?|
      (let ((__tmp199654 (gx#datum->syntax '#f 'class-type=?))
            (__tmp199653 (gx#datum->syntax '#f '__class-type=?))
            (__tmp199652
             (cons (cons (gx#datum->syntax '#f 'x)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'y)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':class)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199654
         __tmp199653
         __tmp199652)))
    (define |[:0:]#fxflag-set?|
      (lambda (_%$stx188307%_)
        (let* ((_%__stx199249199251%_ _%$stx188307%_)
               (_%$%g188312188341%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx199249199251%_))))
          (let ((_%__kont199252199253%_
                 (lambda (_%$%g188314188434%_ _%$%g188315188436%_)
                   (cons (gx#datum->syntax '#f '##fx=)
                         (cons (cons (gx#datum->syntax '#f '##fxand)
                                     (cons _%$%g188315188436%_
                                           (cons _%$%g188314188434%_ '())))
                               (cons _%$%g188314188434%_ '())))))
                (_%__kont199254199255%_
                 (lambda (_%$%g188325188378%_ _%$%g188326188380%_)
                   (cons (gx#datum->syntax '#f 'let)
                         (cons (cons _%$%g188325188378%_
                                     (cons _%$%g188325188378%_ '()))
                               (cons (cons (gx#datum->syntax '#f '##fx=)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        '##fxand)
                                                       (cons _%$%g188326188380%_
                                                             (cons _%$%g188325188378%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (cons _%$%g188325188378%_
                                                       '())))
                                     '()))))))
            (let ((_%__match199276199277%_
                   (lambda (_%$%e188316188404%_
                            _%$%hd188317188408%_
                            _%$%tl188318188411%_
                            _%$%e188319188414%_
                            _%$%hd188320188418%_
                            _%$%tl188321188421%_
                            _%$%e188322188424%_
                            _%$%hd188323188428%_
                            _%$%tl188324188431%_)
                     (let ((_%$%g188314188434%_ _%$%hd188323188428%_)
                           (_%$%g188315188436%_ _%$%hd188320188418%_))
                       (if (or (gx#identifier? _%$%g188314188434%_)
                               (gx#stx-fixnum? _%$%g188314188434%_))
                           (_%__kont199252199253%_
                            _%$%g188314188434%_
                            _%$%g188315188436%_)
                           (_%__kont199254199255%_
                            _%$%hd188323188428%_
                            _%$%hd188320188418%_))))))
              (if (gx#stx-pair? _%__stx199249199251%_)
                  (let ((_%$%e188316188404%_
                         (gx#syntax-e _%__stx199249199251%_)))
                    (let ((_%$%tl188318188411%_ (##cdr _%$%e188316188404%_))
                          (_%$%hd188317188408%_ (##car _%$%e188316188404%_)))
                      (if (gx#stx-pair? _%$%tl188318188411%_)
                          (let ((_%$%e188319188414%_
                                 (gx#syntax-e _%$%tl188318188411%_)))
                            (let ((_%$%tl188321188421%_
                                   (##cdr _%$%e188319188414%_))
                                  (_%$%hd188320188418%_
                                   (##car _%$%e188319188414%_)))
                              (if (gx#stx-pair? _%$%tl188321188421%_)
                                  (let ((_%$%e188322188424%_
                                         (gx#syntax-e _%$%tl188321188421%_)))
                                    (let ((_%$%tl188324188431%_
                                           (##cdr _%$%e188322188424%_))
                                          (_%$%hd188323188428%_
                                           (##car _%$%e188322188424%_)))
                                      (if (gx#stx-null? _%$%tl188324188431%_)
                                          (_%__match199276199277%_
                                           _%$%e188316188404%_
                                           _%$%hd188317188408%_
                                           _%$%tl188318188411%_
                                           _%$%e188319188414%_
                                           _%$%hd188320188418%_
                                           _%$%tl188321188421%_
                                           _%$%e188322188424%_
                                           _%$%hd188323188428%_
                                           _%$%tl188324188431%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g188312188341%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g188312188341%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g188312188341%_)))))
                  (let () (declare (not safe)) (_%$%g188312188341%_))))))))
    (define |[:0:]#fxflag-unset?|
      (lambda (_%$stx188459%_)
        (let* ((_%__stx199299199301%_ _%$stx188459%_)
               (_%$%g188464188493%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx199299199301%_))))
          (let ((_%__kont199302199303%_
                 (lambda (_%$%g188466188585%_ _%$%g188467188587%_)
                   (cons (gx#datum->syntax '#f '##fx=)
                         (cons (cons (gx#datum->syntax '#f '##fxand)
                                     (cons _%$%g188467188587%_
                                           (cons _%$%g188466188585%_ '())))
                               (cons '0 '())))))
                (_%__kont199304199305%_
                 (lambda (_%$%g188477188530%_ _%$%g188478188532%_)
                   (cons (gx#datum->syntax '#f 'let)
                         (cons (cons _%$%g188477188530%_
                                     (cons _%$%g188477188530%_ '()))
                               (cons (cons (gx#datum->syntax '#f '##fx=)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        '##fxand)
                                                       (cons _%$%g188478188532%_
                                                             (cons _%$%g188477188530%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (cons '0 '())))
                                     '()))))))
            (let ((_%__match199326199327%_
                   (lambda (_%$%e188468188555%_
                            _%$%hd188469188559%_
                            _%$%tl188470188562%_
                            _%$%e188471188565%_
                            _%$%hd188472188569%_
                            _%$%tl188473188572%_
                            _%$%e188474188575%_
                            _%$%hd188475188579%_
                            _%$%tl188476188582%_)
                     (let ((_%$%g188466188585%_ _%$%hd188475188579%_)
                           (_%$%g188467188587%_ _%$%hd188472188569%_))
                       (if (or (gx#identifier? _%$%g188466188585%_)
                               (gx#stx-fixnum? _%$%g188466188585%_))
                           (_%__kont199302199303%_
                            _%$%g188466188585%_
                            _%$%g188467188587%_)
                           (_%__kont199304199305%_
                            _%$%hd188475188579%_
                            _%$%hd188472188569%_))))))
              (if (gx#stx-pair? _%__stx199299199301%_)
                  (let ((_%$%e188468188555%_
                         (gx#syntax-e _%__stx199299199301%_)))
                    (let ((_%$%tl188470188562%_ (##cdr _%$%e188468188555%_))
                          (_%$%hd188469188559%_ (##car _%$%e188468188555%_)))
                      (if (gx#stx-pair? _%$%tl188470188562%_)
                          (let ((_%$%e188471188565%_
                                 (gx#syntax-e _%$%tl188470188562%_)))
                            (let ((_%$%tl188473188572%_
                                   (##cdr _%$%e188471188565%_))
                                  (_%$%hd188472188569%_
                                   (##car _%$%e188471188565%_)))
                              (if (gx#stx-pair? _%$%tl188473188572%_)
                                  (let ((_%$%e188474188575%_
                                         (gx#syntax-e _%$%tl188473188572%_)))
                                    (let ((_%$%tl188476188582%_
                                           (##cdr _%$%e188474188575%_))
                                          (_%$%hd188475188579%_
                                           (##car _%$%e188474188575%_)))
                                      (if (gx#stx-null? _%$%tl188476188582%_)
                                          (_%__match199326199327%_
                                           _%$%e188468188555%_
                                           _%$%hd188469188559%_
                                           _%$%tl188470188562%_
                                           _%$%e188471188565%_
                                           _%$%hd188472188569%_
                                           _%$%tl188473188572%_
                                           _%$%e188474188575%_
                                           _%$%hd188475188579%_
                                           _%$%tl188476188582%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g188464188493%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g188464188493%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g188464188493%_)))))
                  (let () (declare (not safe)) (_%$%g188464188493%_))))))))
    (define |[:0:]#@type-opaque?|
      (let ((__tmp199657 (gx#datum->syntax '#f 'type-opaque?))
            (__tmp199656 (gx#datum->syntax '#f '__type-opaque?))
            (__tmp199655
             (cons (cons (gx#datum->syntax '#f 'type)
                         (cons (gx#datum->syntax '#f ':~)
                               (cons (gx#datum->syntax '#f '##type?)
                                     (cons (gx#datum->syntax '#f ':-)
                                           (cons (gx#datum->syntax '#f ':t)
                                                 '())))))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199657
         __tmp199656
         __tmp199655)))
    (define |[:0:]#@class-type-opaque?|
      (let ((__tmp199660 (gx#datum->syntax '#f 'class-type-opaque?))
            (__tmp199659 (gx#datum->syntax '#f '__class-type-opaque?))
            (__tmp199658
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199660
         __tmp199659
         __tmp199658)))
    (define |[:0:]#@type-extensible?|
      (let ((__tmp199663 (gx#datum->syntax '#f 'type-extensible?))
            (__tmp199662 (gx#datum->syntax '#f '__type-extensible?))
            (__tmp199661
             (cons (cons (gx#datum->syntax '#f 'type)
                         (cons (gx#datum->syntax '#f ':~)
                               (cons (gx#datum->syntax '#f '##type?)
                                     (cons (gx#datum->syntax '#f ':-)
                                           (cons (gx#datum->syntax '#f ':t)
                                                 '())))))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199663
         __tmp199662
         __tmp199661)))
    (define |[:0:]#@class-type-final?|
      (let ((__tmp199666 (gx#datum->syntax '#f 'class-type-final?))
            (__tmp199665 (gx#datum->syntax '#f '__class-type-final?))
            (__tmp199664
             (cons (cons (gx#datum->syntax '#f 'type)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199666
         __tmp199665
         __tmp199664)))
    (define |[:0:]#@class-type-abstract?|
      (let ((__tmp199672 (gx#datum->syntax '#f 'class-type-abstract?))
            (__tmp199671 (cons (gx#datum->syntax '#f 'klass) '()))
            (__tmp199667
             (cons (cons (gx#datum->syntax
                          |[1]#_g199669_|
                          'return-contract
                          '#f
                          '#f)
                         (cons (cons (gx#datum->syntax
                                      |[1]#_g199670_|
                                      'using
                                      '#f
                                      '#f)
                                     (cons (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'klass)
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              ':)
                                                             (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            ':class)
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'fxflag-unset?)
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            '##type-flags)
                           (cons (gx#datum->syntax '#f 'klass) '()))
                     (cons (gx#datum->syntax '#f 'type-flag-concrete) '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())))
                               (cons (gx#datum->syntax '#f ':boolean)
                                     (cons '#t '()))))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~Interface[1]#make-dispatch-expander|
         __tmp199672
         __tmp199671
         __tmp199667)))
    (define |[:0:]#@class-type-struct?|
      (let ((__tmp199675 (gx#datum->syntax '#f 'class-type-struct?))
            (__tmp199674 (gx#datum->syntax '#f '__class-type-struct?))
            (__tmp199673
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199675
         __tmp199674
         __tmp199673)))
    (define |[:0:]#@class-type-sealed?|
      (let ((__tmp199678 (gx#datum->syntax '#f 'class-type-sealed?))
            (__tmp199677 (gx#datum->syntax '#f '__class-type-sealed?))
            (__tmp199676
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199678
         __tmp199677
         __tmp199676)))
    (define |[:0:]#@class-type-metaclass?|
      (let ((__tmp199681 (gx#datum->syntax '#f 'class-type-metaclass?))
            (__tmp199680 (gx#datum->syntax '#f '__class-type-metaclass?))
            (__tmp199679
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199681
         __tmp199680
         __tmp199679)))
    (define |[:0:]#@class-type-system?|
      (let ((__tmp199684 (gx#datum->syntax '#f 'class-type-system?))
            (__tmp199683 (gx#datum->syntax '#f '__class-type-system?))
            (__tmp199682
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199684
         __tmp199683
         __tmp199682)))
    (define |[:0:]#@class-type-acyclic?|
      (let ((__tmp199687 (gx#datum->syntax '#f 'class-type-acyclic?))
            (__tmp199686 (gx#datum->syntax '#f '__class-type-acyclic?))
            (__tmp199685
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199687
         __tmp199686
         __tmp199685)))
    (define |[:0:]#defrefset|
      (lambda (_%stx188610%_)
        (let* ((_%$%g188613188634%_
                (lambda (_%$%g188614188630%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g188614188630%_)))
               (_%$%g188612188862%_
                (lambda (_%$%g188614188638%_)
                  (if (gx#stx-pair? _%$%g188614188638%_)
                      (let ((_%$%e188617188641%_
                             (gx#syntax-e _%$%g188614188638%_)))
                        (let ((_%$%hd188618188645%_
                               (##car _%$%e188617188641%_))
                              (_%$%tl188619188648%_
                               (##cdr _%$%e188617188641%_)))
                          (if (gx#stx-pair? _%$%tl188619188648%_)
                              (let ((_%$%e188620188651%_
                                     (gx#syntax-e _%$%tl188619188648%_)))
                                (let ((_%$%hd188621188655%_
                                       (##car _%$%e188620188651%_))
                                      (_%$%tl188622188658%_
                                       (##cdr _%$%e188620188651%_)))
                                  (if (gx#stx-pair? _%$%hd188621188655%_)
                                      (let ((_%$%e188623188661%_
                                             (gx#syntax-e
                                              _%$%hd188621188655%_)))
                                        (let ((_%$%hd188624188665%_
                                               (##car _%$%e188623188661%_))
                                              (_%$%tl188625188668%_
                                               (##cdr _%$%e188623188661%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl188625188668%_)
                                              (let ((_%$%e188626188671%_
                                                     (gx#syntax-e
                                                      _%$%tl188625188668%_)))
                                                (let ((_%$%hd188627188675%_
                                                       (##car _%$%e188626188671%_))
                                                      (_%$%tl188628188678%_
                                                       (##cdr _%$%e188626188671%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl188628188678%_)
                                                      (if (gx#stx-null?
                                                           _%$%tl188622188658%_)
                                                          (let* ((_%$%g188701188709%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%g188702188705%_)
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%$%g188702188705%_)))
                         (_%$%g188700188858%_
                          (lambda (_%$%g188702188713%_)
                            (let* ((_%$%g188728188736%_
                                    (lambda (_%$%g188729188732%_)
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; invalid match target"
                                       _%$%g188729188732%_)))
                                   (_%$%g188727188854%_
                                    (lambda (_%$%g188729188740%_)
                                      (let* ((_%$%g188756188764%_
                                              (lambda (_%$%g188757188760%_)
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%$%g188757188760%_)))
                                             (_%$%g188755188850%_
                                              (lambda (_%$%g188757188768%_)
                                                (let* ((_%$%g188784188792%_
                                                        (lambda (_%$%g188785188788%_)
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid match target"
                                                           _%$%g188785188788%_)))
                                                       (_%$%g188783188846%_
                                                        (lambda (_%$%g188785188796%_)
                                                          (let* ((_%$%g188812188820%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%g188813188816%_)
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%$%g188813188816%_)))
                         (_%$%g188811188842%_
                          (lambda (_%$%g188813188824%_)
                            (cons (gx#datum->syntax '#f 'begin)
                                  (cons (cons (gx#datum->syntax '#f 'def)
                                              (cons _%$%g188729188740%_
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'begin-annotation)
                        (cons (cons (gx#datum->syntax '#f '@mop.accessor)
                                    (cons _%$%g188702188713%_
                                          (cons _%$%hd188624188665%_
                                                (cons '#t '()))))
                              (cons (cons (gx#datum->syntax '#f 'lambda)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'klass)
                                                      '())
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             '##structure-ref)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'klass)
                          (cons _%$%hd188627188675%_
                                (cons (gx#datum->syntax '#f 'class::t)
                                      (cons (cons (gx#datum->syntax '#f 'quote)
                                                  (cons _%$%hd188624188665%_
                                                        '()))
                                            '())))))
              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '())))
                  '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (cons (cons (gx#datum->syntax '#f 'def)
                                                    (cons _%$%g188757188768%_
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'begin-annotation)
                              (cons (cons (gx#datum->syntax '#f '@mop.accessor)
                                          (cons _%$%g188702188713%_
                                                (cons _%$%hd188624188665%_
                                                      (cons '#f '()))))
                                    (cons (cons (gx#datum->syntax '#f 'lambda)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'klass)
                                                            '())
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           '##unchecked-structure-ref)
                          (cons (gx#datum->syntax '#f 'klass)
                                (cons _%$%hd188627188675%_
                                      (cons (gx#datum->syntax '#f 'class::t)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'quote)
                                                        (cons _%$%hd188624188665%_
                                                              '()))
                                                  '())))))
                    '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '())))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'def)
                                                          (cons _%$%g188785188796%_
                                                                (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     '#f
                                     'begin-annotation)
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 '@mop.mutator)
                                                (cons _%$%g188702188713%_
                                                      (cons _%$%hd188624188665%_
                                                            (cons '#t '()))))
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'lambda)
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'klass)
                          (cons (gx#datum->syntax '#f 'val) '()))
                    (cons (cons (gx#datum->syntax '#f '##structure-set!)
                                (cons (gx#datum->syntax '#f 'klass)
                                      (cons (gx#datum->syntax '#f 'val)
                                            (cons _%$%hd188627188675%_
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'class::t)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'quote)
                            (cons _%$%hd188624188665%_ '()))
                      '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '())))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'def)
                        (cons _%$%g188813188824%_
                              (cons (cons (gx#datum->syntax
                                           '#f
                                           'begin-annotation)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       '@mop.mutator)
                                                      (cons _%$%g188702188713%_
                                                            (cons _%$%hd188624188665%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons '#f '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'lambda)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'klass)
                                (cons (gx#datum->syntax '#f 'val) '()))
                          (cons (cons (gx#datum->syntax
                                       '#f
                                       '##unchecked-structure-set!)
                                      (cons (gx#datum->syntax '#f 'klass)
                                            (cons (gx#datum->syntax '#f 'val)
                                                  (cons _%$%hd188627188675%_
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'class::t)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'quote)
                                  (cons _%$%hd188624188665%_ '()))
                            '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                '())))
              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '())))
                  '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                         (__tmp199688
                          (gx#stx-identifier
                           _%$%hd188624188665%_
                           '"&"
                           _%$%g188785188796%_)))
                    (declare (not safe))
                    (_%$%g188811188842%_ __tmp199688))))
               (__tmp199689
                (gx#stx-identifier
                 _%$%hd188624188665%_
                 _%$%g188729188740%_
                 '"-set!")))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%$%g188783188846%_
                                                   __tmp199689))))
                                             (__tmp199690
                                              (gx#stx-identifier
                                               _%$%hd188624188665%_
                                               '"&"
                                               _%$%g188729188740%_)))
                                        (declare (not safe))
                                        (_%$%g188755188850%_ __tmp199690))))
                                   (__tmp199691
                                    (gx#stx-identifier
                                     _%$%hd188624188665%_
                                     '"class-type-"
                                     _%$%hd188624188665%_)))
                              (declare (not safe))
                              (_%$%g188727188854%_ __tmp199691))))
                         (__tmp199692 (gx#core-quote-syntax 'class::t)))
                    (declare (not safe))
                    (_%$%g188700188858%_ __tmp199692))
                  (let ()
                    (declare (not safe))
                    (_%$%g188613188634%_ _%$%g188614188638%_)))
              (let ()
                (declare (not safe))
                (_%$%g188613188634%_ _%$%g188614188638%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g188613188634%_
                                                 _%$%g188614188638%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g188613188634%_
                                         _%$%g188614188638%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g188613188634%_ _%$%g188614188638%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g188613188634%_ _%$%g188614188638%_))))))
          (declare (not safe))
          (_%$%g188612188862%_ _%stx188610%_))))
    (define |[:0:]#defrefset*|
      (lambda (_%$stx188866%_)
        (let* ((_%$%g188870188899%_
                (lambda (_%$%g188871188895%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g188871188895%_)))
               (_%$%g188869188995%_
                (lambda (_%$%g188871188903%_)
                  (if (gx#stx-pair? _%$%g188871188903%_)
                      (let ((_%$%e188874188906%_
                             (gx#syntax-e _%$%g188871188903%_)))
                        (let ((_%$%hd188875188910%_
                               (##car _%$%e188874188906%_))
                              (_%$%tl188876188913%_
                               (##cdr _%$%e188874188906%_)))
                          (if (gx#stx-pair/null? _%$%tl188876188913%_)
                              (let ((_g199693_
                                     (gx#syntax-split-splice
                                      _%$%tl188876188913%_
                                      '0)))
                                (begin
                                  (let ((_g199694_
                                         (if (##values? _g199693_)
                                             (##values-length _g199693_)
                                             1)))
                                    (if (not (##fx= _g199694_ 2))
                                        (error "Context expects 2 values"
                                               _g199694_)))
                                  (let ((_%$%target188877188916%_
                                         (##values-ref _g199693_ 0))
                                        (_%$%tl188879188919%_
                                         (##values-ref _g199693_ 1)))
                                    (if (gx#stx-null? _%$%tl188879188919%_)
                                        (letrec ((_%$%loop188880188922%_
                                                  (lambda (_%$%hd188878188926%_
                                                           _%$%field188884188929%_
                                                           _%$%slot188885188930%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd188878188926%_)
                                                        (let ((_%$%e188881188932%_
                                                               (gx#syntax-e
                                                                _%$%hd188878188926%_)))
                                                          (let ((_%$%lp-hd188882188936%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e188881188932%_))
                        (_%$%lp-tl188883188939%_ (##cdr _%$%e188881188932%_)))
                    (if (gx#stx-pair? _%$%lp-hd188882188936%_)
                        (let ((_%$%e188888188942%_
                               (gx#syntax-e _%$%lp-hd188882188936%_)))
                          (let ((_%$%hd188889188946%_
                                 (##car _%$%e188888188942%_))
                                (_%$%tl188890188949%_
                                 (##cdr _%$%e188888188942%_)))
                            (if (gx#stx-pair? _%$%tl188890188949%_)
                                (let ((_%$%e188891188952%_
                                       (gx#syntax-e _%$%tl188890188949%_)))
                                  (let ((_%$%hd188892188956%_
                                         (##car _%$%e188891188952%_))
                                        (_%$%tl188893188959%_
                                         (##cdr _%$%e188891188952%_)))
                                    (if (gx#stx-null? _%$%tl188893188959%_)
                                        (let ((__tmp199696
                                               (cons _%$%hd188892188956%_
                                                     _%$%field188884188929%_))
                                              (__tmp199695
                                               (cons _%$%hd188889188946%_
                                                     _%$%slot188885188930%_)))
                                          (declare (not safe))
                                          (_%$%loop188880188922%_
                                           _%$%lp-tl188883188939%_
                                           __tmp199696
                                           __tmp199695))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g188870188899%_
                                           _%$%g188871188903%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g188870188899%_ _%$%g188871188903%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g188870188899%_ _%$%g188871188903%_)))))
                (let ((_%$%field188886188962%_
                       (reverse _%$%field188884188929%_))
                      (_%$%slot188887188964%_
                       (reverse _%$%slot188885188930%_)))
                  (cons (gx#datum->syntax '#f 'begin)
                        (begin
                          (gx#syntax-check-splice-targets
                           _%$%field188886188962%_
                           _%$%slot188887188964%_)
                          (let ((__tmp199697
                                 (lambda (_%$%g188983188987%_
                                          _%$%g188984188990%_
                                          _%$%g188985188992%_)
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                'defrefset)
                                               (cons (cons _%$%g188984188990%_
                                                           (cons _%$%g188983188987%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '()))
                                         _%$%g188985188992%_))))
                            (declare (not safe))
                            (foldr__1
                             __tmp199697
                             '()
                             _%$%field188886188962%_
                             _%$%slot188887188964%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop188880188922%_
                                             _%$%target188877188916%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g188870188899%_
                                           _%$%g188871188903%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g188870188899%_ _%$%g188871188903%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g188870188899%_ _%$%g188871188903%_))))))
          (declare (not safe))
          (_%$%g188869188995%_ _%$stx188866%_))))
    (define |[:0:]#@class-type-field-list|
      (let ((__tmp199700 (gx#datum->syntax '#f 'class-type-field-list))
            (__tmp199699 (gx#datum->syntax '#f '__class-type-field-list))
            (__tmp199698
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199700
         __tmp199699
         __tmp199698)))
    (define |[:0:]#@class-type-slot-list|
      (let ((__tmp199703 (gx#datum->syntax '#f 'class-type-slot-list))
            (__tmp199702 (gx#datum->syntax '#f '__class-type-slot-list))
            (__tmp199701
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199703
         __tmp199702
         __tmp199701)))
    (define |[:0:]#@class-type-field-count|
      (let ((__tmp199706 (gx#datum->syntax '#f 'class-type-field-count))
            (__tmp199705 (gx#datum->syntax '#f '__class-type-field-count))
            (__tmp199704
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199706
         __tmp199705
         __tmp199704)))
    (define |[:0:]#@class-type-seal!|
      (let ((__tmp199709 (gx#datum->syntax '#f 'class-type-seal!))
            (__tmp199708 (gx#datum->syntax '#f '__class-type-seal!))
            (__tmp199707
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199709
         __tmp199708
         __tmp199707)))
    (define |[:0:]#@class-type-properties-put!|
      (let ((__tmp199712 (gx#datum->syntax '#f 'class-type-properties-put!))
            (__tmp199711 (gx#datum->syntax '#f '__class-type-properties-put!))
            (__tmp199710
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'key)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':keyword)
                                           '())))
                         (cons (gx#datum->syntax '#f 'val) '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199712
         __tmp199711
         __tmp199710)))
    (define |[:0:]#@class-type-printable-slots|
      (let ((__tmp199715 (gx#datum->syntax '#f 'class-type-printable-slots))
            (__tmp199714 (gx#datum->syntax '#f '__class-type-printable-slots))
            (__tmp199713
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199715
         __tmp199714
         __tmp199713)))
    (define |[:0:]#@substruct?|
      (let ((__tmp199718 (gx#datum->syntax '#f 'substruct?))
            (__tmp199717 (gx#datum->syntax '#f '__substruct?))
            (__tmp199716
             (cons (cons (gx#datum->syntax '#f 'maybe-sub-struct)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'maybe-super-struct)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':class)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199718
         __tmp199717
         __tmp199716)))
    (define |[:0:]#@make-class-type|
      (let ((__tmp199721 (gx#datum->syntax '#f 'make-class-type))
            (__tmp199720 (gx#datum->syntax '#f '__make-class-type))
            (__tmp199719
             (cons (cons (gx#datum->syntax '#f 'id)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':symbol) '())))
                   (cons (cons (gx#datum->syntax '#f 'name)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         (cons (cons (gx#datum->syntax '#f 'direct-supers)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'List)
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              ':class)
                                                             '()))
                                                 '())))
                               (cons (cons (gx#datum->syntax '#f 'direct-slots)
                                           (cons (gx#datum->syntax '#f ':)
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'List)
                                                             (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            ':symbol)
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (cons (cons (gx#datum->syntax
                                                  '#f
                                                  'properties)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        ':)
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'AList)
                           (cons (gx#datum->syntax '#f ':t)
                                 (cons (gx#datum->syntax '#f ':t) '())))
                     '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'constructor)
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              ':~)
                                                             (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  '?)
                                 (cons (cons (gx#datum->syntax '#f 'or)
                                             (cons (gx#datum->syntax '#f 'not)
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'symbol?)
                                                         '())))
                                       '()))
                           (cons (gx#datum->syntax '#f ':-)
                                 (cons (gx#datum->syntax '#f ':symbol) '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '()))))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199721
         __tmp199720
         __tmp199719)))
    (define |[:0:]#@class-precedence-list|
      (let ((__tmp199724 (gx#datum->syntax '#f 'class-precedence-list))
            (__tmp199723 (gx#datum->syntax '#f '__class-precedence-list))
            (__tmp199722
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199724
         __tmp199723
         __tmp199722)))
    (define |[:0:]#@make-class-predicate|
      (let ((__tmp199727 (gx#datum->syntax '#f 'make-class-predicate))
            (__tmp199726 (gx#datum->syntax '#f '__make-class-predicate))
            (__tmp199725
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199727
         __tmp199726
         __tmp199725)))
    (define |[:0:]#if-class-slot-field|
      (lambda (_%$stx189000%_)
        (let* ((_%$%g189004189038%_
                (lambda (_%$%g189005189034%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g189005189034%_)))
               (_%$%g189003189149%_
                (lambda (_%$%g189005189042%_)
                  (if (gx#stx-pair? _%$%g189005189042%_)
                      (let ((_%$%e189012189045%_
                             (gx#syntax-e _%$%g189005189042%_)))
                        (let ((_%$%hd189013189049%_
                               (##car _%$%e189012189045%_))
                              (_%$%tl189014189052%_
                               (##cdr _%$%e189012189045%_)))
                          (if (gx#stx-pair? _%$%tl189014189052%_)
                              (let ((_%$%e189015189055%_
                                     (gx#syntax-e _%$%tl189014189052%_)))
                                (let ((_%$%hd189016189059%_
                                       (##car _%$%e189015189055%_))
                                      (_%$%tl189017189062%_
                                       (##cdr _%$%e189015189055%_)))
                                  (if (gx#stx-pair? _%$%tl189017189062%_)
                                      (let ((_%$%e189018189065%_
                                             (gx#syntax-e
                                              _%$%tl189017189062%_)))
                                        (let ((_%$%hd189019189069%_
                                               (##car _%$%e189018189065%_))
                                              (_%$%tl189020189072%_
                                               (##cdr _%$%e189018189065%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl189020189072%_)
                                              (let ((_%$%e189021189075%_
                                                     (gx#syntax-e
                                                      _%$%tl189020189072%_)))
                                                (let ((_%$%hd189022189079%_
                                                       (##car _%$%e189021189075%_))
                                                      (_%$%tl189023189082%_
                                                       (##cdr _%$%e189021189075%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl189023189082%_)
                                                      (let ((_%$%e189024189085%_
                                                             (gx#syntax-e
                                                              _%$%tl189023189082%_)))
                                                        (let ((_%$%hd189025189089%_
                                                               (##car _%$%e189024189085%_))
                                                              (_%$%tl189026189092%_
                                                               (##cdr _%$%e189024189085%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%tl189026189092%_)
                                                              (let ((_%$%e189027189095%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl189026189092%_)))
                        (let ((_%$%hd189028189099%_
                               (##car _%$%e189027189095%_))
                              (_%$%tl189029189102%_
                               (##cdr _%$%e189027189095%_)))
                          (if (gx#stx-pair? _%$%tl189029189102%_)
                              (let ((_%$%e189030189105%_
                                     (gx#syntax-e _%$%tl189029189102%_)))
                                (let ((_%$%hd189031189109%_
                                       (##car _%$%e189030189105%_))
                                      (_%$%tl189032189112%_
                                       (##cdr _%$%e189030189105%_)))
                                  (if (gx#stx-null? _%$%tl189032189112%_)
                                      (cons (gx#datum->syntax '#f 'let)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'field)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'symbolic-table-ref)
                            (cons (cons (gx#datum->syntax
                                         '#f
                                         '&class-type-slot-table)
                                        (cons _%$%hd189016189059%_ '()))
                                  (cons _%$%hd189019189069%_ (cons '#f '()))))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'cond)
                                                              (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                         '#f
                                         'not)
                                        (cons (gx#datum->syntax '#f 'field)
                                              '()))
                                  (cons (cons (gx#datum->syntax '#f 'abort!)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'error)
                                                          (cons '"unknown slot"
                                                                (cons 'class:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%$%hd189016189059%_
                                    (cons 'slot:
                                          (cons _%$%hd189019189069%_ '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))
                                        '()))
                            (cons (cons (cons (gx#datum->syntax
                                               '#f
                                               'class-type-final?)
                                              (cons _%$%hd189016189059%_ '()))
                                        (cons (cons _%$%hd189022189079%_
                                                    (cons _%$%hd189016189059%_
                                                          (cons _%$%hd189019189069%_
                                                                (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'field)
                              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))
                                  (cons (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'class-type-struct?)
                                                    (cons _%$%hd189016189059%_
                                                          '()))
                                              (cons (cons _%$%hd189025189089%_
                                                          (cons _%$%hd189016189059%_
                                                                (cons _%$%hd189019189069%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons (gx#datum->syntax '#f 'field) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))
                                        (cons (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'let)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'strukt)
                              (cons (cons (gx#datum->syntax '#f 'base-struct/1)
                                          (cons _%$%hd189016189059%_ '()))
                                    '()))
                        (cons (cons (gx#datum->syntax '#f 'and)
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 'class-type?)
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'strukt)
                                                      '()))
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       '##fx<)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'field)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 '##vector-length)
                                (cons (cons (gx#datum->syntax
                                             '#f
                                             '&class-type-slot-vector)
                                            (cons (gx#datum->syntax
                                                   '#f
                                                   'strukt)
                                                  '()))
                                      '()))
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '())))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons _%$%hd189028189099%_
                                                                (cons _%$%hd189016189059%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%$%hd189019189069%_
                                    (cons (gx#datum->syntax '#f 'field) '()))))
                  '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'else)
                                                          (cons (cons _%$%hd189031189109%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%$%hd189016189059%_
                                    (cons _%$%hd189019189069%_
                                          (cons (gx#datum->syntax '#f 'field)
                                                '()))))
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))))))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g189004189038%_
                                         _%$%g189005189042%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g189004189038%_ _%$%g189005189042%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g189004189038%_ _%$%g189005189042%_)))))
              (let ()
                (declare (not safe))
                (_%$%g189004189038%_ _%$%g189005189042%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g189004189038%_
                                                 _%$%g189005189042%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g189004189038%_
                                         _%$%g189005189042%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g189004189038%_ _%$%g189005189042%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g189004189038%_ _%$%g189005189042%_))))))
          (declare (not safe))
          (_%$%g189003189149%_ _%$stx189000%_))))
    (define |[:0:]#@make-class-slot-accessor|
      (let ((__tmp199730 (gx#datum->syntax '#f 'make-class-slot-accessor))
            (__tmp199729 (gx#datum->syntax '#f '__make-class-slot-accessor))
            (__tmp199728
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'slot)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199730
         __tmp199729
         __tmp199728)))
    (define |[:0:]#@make-class-slot-mutator|
      (let ((__tmp199733 (gx#datum->syntax '#f 'make-class-slot-mutator))
            (__tmp199732 (gx#datum->syntax '#f '__make-class-slot-mutator))
            (__tmp199731
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'slot)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199733
         __tmp199732
         __tmp199731)))
    (define |[:0:]#@make-class-slot-unchecked-accessor|
      (let ((__tmp199736
             (gx#datum->syntax '#f 'make-class-slot-unchecked-accessor))
            (__tmp199735
             (gx#datum->syntax '#f '__make-class-slot-unchecked-accessor))
            (__tmp199734
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'slot)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199736
         __tmp199735
         __tmp199734)))
    (define |[:0:]#@make-class-slot-unchecked-mutator|
      (let ((__tmp199739
             (gx#datum->syntax '#f 'make-class-slot-unchecked-mutator))
            (__tmp199738
             (gx#datum->syntax '#f '__make-class-slot-unchecked-mutator))
            (__tmp199737
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'slot)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199739
         __tmp199738
         __tmp199737)))
    (define |[:0:]#@class-slot-offset|
      (let ((__tmp199742 (gx#datum->syntax '#f 'class-slot-offset))
            (__tmp199741 (gx#datum->syntax '#f '__class-slot-offset))
            (__tmp199740
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'slot)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbolic)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199742
         __tmp199741
         __tmp199740)))
    (define |[:0:]#__checked-class-slot-offset|
      (lambda (_%$stx189153%_)
        (let* ((_%$%g189157189179%_
                (lambda (_%$%g189158189175%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g189158189175%_)))
               (_%$%g189156189248%_
                (lambda (_%$%g189158189183%_)
                  (if (gx#stx-pair? _%$%g189158189183%_)
                      (let ((_%$%e189162189186%_
                             (gx#syntax-e _%$%g189158189183%_)))
                        (let ((_%$%hd189163189190%_
                               (##car _%$%e189162189186%_))
                              (_%$%tl189164189193%_
                               (##cdr _%$%e189162189186%_)))
                          (if (gx#stx-pair? _%$%tl189164189193%_)
                              (let ((_%$%e189165189196%_
                                     (gx#syntax-e _%$%tl189164189193%_)))
                                (let ((_%$%hd189166189200%_
                                       (##car _%$%e189165189196%_))
                                      (_%$%tl189167189203%_
                                       (##cdr _%$%e189165189196%_)))
                                  (if (gx#stx-pair? _%$%tl189167189203%_)
                                      (let ((_%$%e189168189206%_
                                             (gx#syntax-e
                                              _%$%tl189167189203%_)))
                                        (let ((_%$%hd189169189210%_
                                               (##car _%$%e189168189206%_))
                                              (_%$%tl189170189213%_
                                               (##cdr _%$%e189168189206%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl189170189213%_)
                                              (let ((_%$%e189171189216%_
                                                     (gx#syntax-e
                                                      _%$%tl189170189213%_)))
                                                (let ((_%$%hd189172189220%_
                                                       (##car _%$%e189171189216%_))
                                                      (_%$%tl189173189223%_
                                                       (##cdr _%$%e189171189216%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl189173189223%_)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'let)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'actual)
                                (cons (cons (gx#datum->syntax '#f 'and)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         '##structure?)
                                                        (cons _%$%hd189169189210%_
                                                              '()))
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               '##structure-type)
                                                              (cons _%$%hd189169189210%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '()))
                          (cons (cons (gx#datum->syntax '#f 'if)
                                      (cons (cons (gx#datum->syntax '#f 'and)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'class-type?)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'actual)
                            '()))
                (cons (cons (gx#datum->syntax '#f 'subclass?)
                            (cons (gx#datum->syntax '#f 'actual)
                                  (cons _%$%hd189166189200%_ '())))
                      '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'or)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'class-slot-offset)
                            (cons (gx#datum->syntax '#f 'actual)
                                  (cons _%$%hd189172189220%_ '())))
                      (cons (cons (gx#datum->syntax '#f '__slot-error)
                                  (cons _%$%hd189169189210%_
                                        (cons _%$%hd189172189220%_ '())))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'not-an-instance)
                                                              (cons _%$%hd189169189210%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$%hd189166189200%_ '())))
                '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                '())))
              (let ()
                (declare (not safe))
                (_%$%g189157189179%_ _%$%g189158189183%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g189157189179%_
                                                 _%$%g189158189183%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g189157189179%_
                                         _%$%g189158189183%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g189157189179%_ _%$%g189158189183%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g189157189179%_ _%$%g189158189183%_))))))
          (declare (not safe))
          (_%$%g189156189248%_ _%$stx189153%_))))
    (define |[:0:]#@class-slot-ref|
      (let ((__tmp199745 (gx#datum->syntax '#f 'class-slot-ref))
            (__tmp199744 (gx#datum->syntax '#f '__class-slot-ref))
            (__tmp199743
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'slot)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbolic)
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199745
         __tmp199744
         __tmp199743)))
    (define |[:0:]#@class-slot-set!|
      (let ((__tmp199748 (gx#datum->syntax '#f 'class-slot-set!))
            (__tmp199747 (gx#datum->syntax '#f '__class-slot-set!))
            (__tmp199746
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'slot)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbolic)
                                                 '())))
                               (cons (gx#datum->syntax '#f 'val) '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199748
         __tmp199747
         __tmp199746)))
    (define |[:0:]#__slot-e|
      (lambda (_%$stx189252%_)
        (let* ((_%$%g189256189282%_
                (lambda (_%$%g189257189278%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g189257189278%_)))
               (_%$%g189255189365%_
                (lambda (_%$%g189257189286%_)
                  (if (gx#stx-pair? _%$%g189257189286%_)
                      (let ((_%$%e189262189289%_
                             (gx#syntax-e _%$%g189257189286%_)))
                        (let ((_%$%hd189263189293%_
                               (##car _%$%e189262189289%_))
                              (_%$%tl189264189296%_
                               (##cdr _%$%e189262189289%_)))
                          (if (gx#stx-pair? _%$%tl189264189296%_)
                              (let ((_%$%e189265189299%_
                                     (gx#syntax-e _%$%tl189264189296%_)))
                                (let ((_%$%hd189266189303%_
                                       (##car _%$%e189265189299%_))
                                      (_%$%tl189267189306%_
                                       (##cdr _%$%e189265189299%_)))
                                  (if (gx#stx-pair? _%$%tl189267189306%_)
                                      (let ((_%$%e189268189309%_
                                             (gx#syntax-e
                                              _%$%tl189267189306%_)))
                                        (let ((_%$%hd189269189313%_
                                               (##car _%$%e189268189309%_))
                                              (_%$%tl189270189316%_
                                               (##cdr _%$%e189268189309%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl189270189316%_)
                                              (let ((_%$%e189271189319%_
                                                     (gx#syntax-e
                                                      _%$%tl189270189316%_)))
                                                (let ((_%$%hd189272189323%_
                                                       (##car _%$%e189271189319%_))
                                                      (_%$%tl189273189326%_
                                                       (##cdr _%$%e189271189319%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl189273189326%_)
                                                      (let ((_%$%e189274189329%_
                                                             (gx#syntax-e
                                                              _%$%tl189273189326%_)))
                                                        (let ((_%$%hd189275189333%_
                                                               (##car _%$%e189274189329%_))
                                                              (_%$%tl189276189336%_
                                                               (##cdr _%$%e189274189329%_)))
                                                          (if (gx#stx-null?
                                                               _%$%tl189276189336%_)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'let)
                            (cons (cons (gx#datum->syntax '#f 'klass)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'class-of)
                                                    (cons _%$%hd189266189303%_
                                                          '()))
                                              '()))
                                  (cons (cons (gx#datum->syntax '#f 'cond)
                                              (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'class-slot-offset)
                        (cons (gx#datum->syntax '#f 'klass)
                              (cons _%$%hd189269189313%_ '())))
                  (cons (gx#datum->syntax '#f '=>)
                        (cons _%$%hd189272189323%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'else)
                        (cons (cons _%$%hd189275189333%_
                                    (cons _%$%hd189266189303%_
                                          (cons _%$%hd189269189313%_ '())))
                              '()))
                  '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '())))
                      (let ()
                        (declare (not safe))
                        (_%$%g189256189282%_ _%$%g189257189286%_)))))
              (let ()
                (declare (not safe))
                (_%$%g189256189282%_ _%$%g189257189286%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g189256189282%_
                                                 _%$%g189257189286%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g189256189282%_
                                         _%$%g189257189286%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g189256189282%_ _%$%g189257189286%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g189256189282%_ _%$%g189257189286%_))))))
          (declare (not safe))
          (_%$%g189255189365%_ _%$stx189252%_))))
    (define |[:0:]#@slot-ref|
      (let ((__tmp199751 (gx#datum->syntax '#f 'slot-ref))
            (__tmp199750 (gx#datum->syntax '#f '__slot-ref))
            (__tmp199749
             (cons (gx#datum->syntax '#f 'obj)
                   (cons (cons (gx#datum->syntax '#f 'slot)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         (cons (cons (gx#datum->syntax '#f 'E)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':procedure)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        ':=)
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              '__slot-error)
                                                             '())))))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199751
         __tmp199750
         __tmp199749)))
    (define |[:0:]#@slot-set!|
      (let ((__tmp199754 (gx#datum->syntax '#f 'slot-set!))
            (__tmp199753 (gx#datum->syntax '#f '__slot-set!))
            (__tmp199752
             (cons (gx#datum->syntax '#f 'obj)
                   (cons (cons (gx#datum->syntax '#f 'slot)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         (cons (gx#datum->syntax '#f 'val)
                               (cons (cons (gx#datum->syntax '#f 'E)
                                           (cons (gx#datum->syntax '#f ':)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        ':procedure)
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              ':=)
                                                             (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            '__slot-error)
                           '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199754
         __tmp199753
         __tmp199752)))
    (define |[:0:]#@subclass?|
      (let ((__tmp199757 (gx#datum->syntax '#f 'subclass?))
            (__tmp199756 (gx#datum->syntax '#f '__subclass?))
            (__tmp199755
             (cons (cons (gx#datum->syntax '#f 'maybe-sub-class)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'maybe-super-class)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':class)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199757
         __tmp199756
         __tmp199755)))
    (define |[:0:]#@direct-instance?|
      (let ((__tmp199760 (gx#datum->syntax '#f 'direct-instance?))
            (__tmp199759 (gx#datum->syntax '#f '__direct-instance?))
            (__tmp199758
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj) '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199760
         __tmp199759
         __tmp199758)))
    (define |[:0:]#@struct-instance?|
      (let ((__tmp199763 (gx#datum->syntax '#f 'struct-instance?))
            (__tmp199762 (gx#datum->syntax '#f '__struct-instance?))
            (__tmp199761
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj) '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199763
         __tmp199762
         __tmp199761)))
    (define |[:0:]#@class-instance?|
      (let ((__tmp199766 (gx#datum->syntax '#f 'class-instance?))
            (__tmp199765 (gx#datum->syntax '#f '__class-instance?))
            (__tmp199764
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj) '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199766
         __tmp199765
         __tmp199764)))
    (define |[:0:]#@object-class|
      (let ((__tmp199769 (gx#datum->syntax '#f 'object-class))
            (__tmp199768 (gx#datum->syntax '#f '__object-class))
            (__tmp199767
             (cons (cons (gx#datum->syntax '#f 'obj)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':object) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199769
         __tmp199768
         __tmp199767)))
    (define |[:0:]#@object-fill!|
      (let ((__tmp199772 (gx#datum->syntax '#f 'object-fill!))
            (__tmp199771 (gx#datum->syntax '#f '__object-fill!))
            (__tmp199770
             (cons (cons (gx#datum->syntax '#f 'obj)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':object) '())))
                   (cons (gx#datum->syntax '#f 'fill) '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199772
         __tmp199771
         __tmp199770)))
    (define |[:0:]#check-concrete-class!|
      (lambda (_%$stx189369%_)
        (let* ((_%$%g189373189387%_
                (lambda (_%$%g189374189383%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g189374189383%_)))
               (_%$%g189372189428%_
                (lambda (_%$%g189374189391%_)
                  (if (gx#stx-pair? _%$%g189374189391%_)
                      (let ((_%$%e189376189394%_
                             (gx#syntax-e _%$%g189374189391%_)))
                        (let ((_%$%hd189377189398%_
                               (##car _%$%e189376189394%_))
                              (_%$%tl189378189401%_
                               (##cdr _%$%e189376189394%_)))
                          (if (gx#stx-pair? _%$%tl189378189401%_)
                              (let ((_%$%e189379189404%_
                                     (gx#syntax-e _%$%tl189378189401%_)))
                                (let ((_%$%hd189380189408%_
                                       (##car _%$%e189379189404%_))
                                      (_%$%tl189381189411%_
                                       (##cdr _%$%e189379189404%_)))
                                  (if (gx#stx-null? _%$%tl189381189411%_)
                                      (cons (gx#datum->syntax '#f 'let)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'type)
                                                        (cons _%$%hd189380189408%_
                                                              '()))
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'when)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'class-type-abstract?)
                                  (cons (gx#datum->syntax '#f 'type) '()))
                            (cons (cons (gx#datum->syntax '#f 'error)
                                        (cons '"cannot instantiate abstract class"
                                              (cons 'class:
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'type)
                                                          '()))))
                                  '())))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g189373189387%_
                                         _%$%g189374189391%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g189373189387%_ _%$%g189374189391%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g189373189387%_ _%$%g189374189391%_))))))
          (declare (not safe))
          (_%$%g189372189428%_ _%$stx189369%_))))
    (define |[:0:]#@struct-instance-init!|
      (let ((__tmp199775 (gx#datum->syntax '#f 'struct-instance-init!))
            (__tmp199774 (gx#datum->syntax '#f '__struct-instance-init!))
            (__tmp199773
             (cons (cons (gx#datum->syntax '#f 'obj)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':object) '())))
                   (gx#datum->syntax '#f 'args))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199775
         __tmp199774
         __tmp199773)))
    (define |[:0:]#@class-instance-init!|
      (let ((__tmp199778 (gx#datum->syntax '#f 'class-instance-init!))
            (__tmp199777 (gx#datum->syntax '#f '__class-instance-init!))
            (__tmp199776
             (cons (cons (gx#datum->syntax '#f 'obj)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':object) '())))
                   (gx#datum->syntax '#f 'args))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199778
         __tmp199777
         __tmp199776)))
    (define |[:0:]#@constructor-init!|
      (let ((__tmp199781 (gx#datum->syntax '#f 'constructor-init!))
            (__tmp199780 (gx#datum->syntax '#f '__constructor-init!))
            (__tmp199779
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'kons-id)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         (cons (cons (gx#datum->syntax '#f 'obj)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':object)
                                                 '())))
                               (gx#datum->syntax '#f 'args))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199781
         __tmp199780
         __tmp199779)))
    (define |[:0:]#@struct-copy|
      (let ((__tmp199784 (gx#datum->syntax '#f 'struct-copy))
            (__tmp199783 (gx#datum->syntax '#f '__struct-copy))
            (__tmp199782
             (cons (cons (gx#datum->syntax '#f 'struct)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':object) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199784
         __tmp199783
         __tmp199782)))
    (define |[:0:]#@struct->list|
      (let ((__tmp199787 (gx#datum->syntax '#f 'struct->list))
            (__tmp199786 (gx#datum->syntax '#f '__struct->list))
            (__tmp199785
             (cons (cons (gx#datum->syntax '#f 'obj)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':object) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199787
         __tmp199786
         __tmp199785)))
    (define |[:0:]#@class->list|
      (let ((__tmp199790 (gx#datum->syntax '#f 'class->list))
            (__tmp199789 (gx#datum->syntax '#f '__class->list))
            (__tmp199788
             (cons (cons (gx#datum->syntax '#f 'obj)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':object) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199790
         __tmp199789
         __tmp199788)))
    (define |[:0:]#@call-method|
      (let ((__tmp199793 (gx#datum->syntax '#f 'call-method))
            (__tmp199792 (gx#datum->syntax '#f '__call-method))
            (__tmp199791
             (cons (gx#datum->syntax '#f 'obj)
                   (cons (cons (gx#datum->syntax '#f 'id)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         (gx#datum->syntax '#f 'args)))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199793
         __tmp199792
         __tmp199791)))
    (define |[:0:]#@method-ref|
      (let ((__tmp199796 (gx#datum->syntax '#f 'method-ref))
            (__tmp199795 (gx#datum->syntax '#f '__method-ref))
            (__tmp199794
             (cons (gx#datum->syntax '#f 'obj)
                   (cons (cons (gx#datum->syntax '#f 'id)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199796
         __tmp199795
         __tmp199794)))
    (define |[:0:]#@bound-method-ref|
      (let ((__tmp199799 (gx#datum->syntax '#f 'bound-method-ref))
            (__tmp199798 (gx#datum->syntax '#f '__bound-method-ref))
            (__tmp199797
             (cons (gx#datum->syntax '#f 'obj)
                   (cons (cons (gx#datum->syntax '#f 'id)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199799
         __tmp199798
         __tmp199797)))
    (define |[:0:]#@checked-bound-method-ref|
      (let ((__tmp199802 (gx#datum->syntax '#f 'checked-bound-method-ref))
            (__tmp199801 (gx#datum->syntax '#f '__checked-bound-method-ref))
            (__tmp199800
             (cons (gx#datum->syntax '#f 'obj)
                   (cons (cons (gx#datum->syntax '#f 'id)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199802
         __tmp199801
         __tmp199800)))
    (define |[:0:]#@find-method|
      (let ((__tmp199805 (gx#datum->syntax '#f 'find-method))
            (__tmp199804 (gx#datum->syntax '#f '__find-method))
            (__tmp199803
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'id)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbol)
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199805
         __tmp199804
         __tmp199803)))
    (define |[:0:]#@__class-initializer|
      (let ((__tmp199811 (gx#datum->syntax '#f '__class-initializer))
            (__tmp199810
             (cons (gx#datum->syntax '#f 'klass)
                   (cons (gx#datum->syntax '#f 'obj) '())))
            (__tmp199806
             (cons (cons (gx#datum->syntax
                          |[1]#_g199808_|
                          'return-contract
                          '#f
                          '#f)
                         (cons (cons (gx#datum->syntax
                                      |[1]#_g199809_|
                                      'using
                                      '#f
                                      '#f)
                                     (cons '()
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'or)
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            '&class-type-initializer)
                           (cons (gx#datum->syntax '#f 'klass) '()))
                     (cons (cons (gx#datum->syntax
                                  '#f
                                  '__resolve-class-initializer)
                                 (cons (gx#datum->syntax '#f 'klass)
                                       (cons (gx#datum->syntax '#f 'obj) '())))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())))
                               (cons (cons (gx#datum->syntax '#f ':-)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'Maybe)
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              ':procedure)
                                                             '()))
                                                 '()))
                                     (cons '#t '()))))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~Interface[1]#make-dispatch-expander|
         __tmp199811
         __tmp199810
         __tmp199806)))
    (define |[:0:]#@mixin-find-method|
      (let ((__tmp199814 (gx#datum->syntax '#f 'mixin-find-method))
            (__tmp199813 (gx#datum->syntax '#f '__mixin-find-method))
            (__tmp199812
             (cons (gx#datum->syntax '#f 'mixins)
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'id)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbol)
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199814
         __tmp199813
         __tmp199812)))
    (define |[:0:]#@direct-method-ref|
      (let ((__tmp199817 (gx#datum->syntax '#f 'direct-method-ref))
            (__tmp199816 (gx#datum->syntax '#f '__direct-method-ref))
            (__tmp199815
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'id)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbol)
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199817
         __tmp199816
         __tmp199815)))
    (define |[:0:]#@mixin-method-ref|
      (let ((__tmp199820 (gx#datum->syntax '#f 'mixin-method-ref))
            (__tmp199819 (gx#datum->syntax '#f '__mixin-method-ref))
            (__tmp199818
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'id)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbol)
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199820
         __tmp199819
         __tmp199818)))
    (define |[:0:]#@bind-method!|
      (let ((__tmp199823 (gx#datum->syntax '#f 'bind-method!))
            (__tmp199822 (gx#datum->syntax '#f '__bind-method!))
            (__tmp199821
             (cons (gx#datum->syntax '#f 'klass)
                   (cons (cons (gx#datum->syntax '#f 'id)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         (cons (cons (gx#datum->syntax '#f 'proc)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':procedure)
                                                 '())))
                               (cons (cons (gx#datum->syntax '#f 'rebind?)
                                           (cons '#f '()))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199823
         __tmp199822
         __tmp199821)))
    (define |[:0:]#@specialize-class|
      (let ((__tmp199826 (gx#datum->syntax '#f 'specialize-class))
            (__tmp199825 (gx#datum->syntax '#f '__specialize-class))
            (__tmp199824
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199826
         __tmp199825
         __tmp199824)))
    (define |[:0:]#@seal-class!|
      (let ((__tmp199829 (gx#datum->syntax '#f 'seal-class!))
            (__tmp199828 (gx#datum->syntax '#f '__seal-class!))
            (__tmp199827
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199829
         __tmp199828
         __tmp199827)))
    (define |[:0:]#@next-method|
      (let ((__tmp199832 (gx#datum->syntax '#f 'next-method))
            (__tmp199831 (gx#datum->syntax '#f '__next-method))
            (__tmp199830
             (cons (cons (gx#datum->syntax '#f 'subklass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'id)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbol)
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199832
         __tmp199831
         __tmp199830)))
    (define |[:0:]#@call-next-method|
      (let ((__tmp199835 (gx#datum->syntax '#f 'call-next-method))
            (__tmp199834 (gx#datum->syntax '#f '__call-next-method))
            (__tmp199833
             (cons (cons (gx#datum->syntax '#f 'subklass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'id)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbol)
                                                 '())))
                               (gx#datum->syntax '#f 'args))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp199835
         __tmp199834
         __tmp199833)))
    (define |[:0:]#@primclass|
      (lambda (_%$stx189432%_)
        (let* ((_%$%g189436189454%_
                (lambda (_%$%g189437189450%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g189437189450%_)))
               (_%$%g189435189509%_
                (lambda (_%$%g189437189458%_)
                  (if (gx#stx-pair? _%$%g189437189458%_)
                      (let ((_%$%e189440189461%_
                             (gx#syntax-e _%$%g189437189458%_)))
                        (let ((_%$%hd189441189465%_
                               (##car _%$%e189440189461%_))
                              (_%$%tl189442189468%_
                               (##cdr _%$%e189440189461%_)))
                          (if (gx#stx-pair? _%$%tl189442189468%_)
                              (let ((_%$%e189443189471%_
                                     (gx#syntax-e _%$%tl189442189468%_)))
                                (let ((_%$%hd189444189475%_
                                       (##car _%$%e189443189471%_))
                                      (_%$%tl189445189478%_
                                       (##cdr _%$%e189443189471%_)))
                                  (if (gx#stx-pair? _%$%tl189445189478%_)
                                      (let ((_%$%e189446189481%_
                                             (gx#syntax-e
                                              _%$%tl189445189478%_)))
                                        (let ((_%$%hd189447189485%_
                                               (##car _%$%e189446189481%_))
                                              (_%$%tl189448189488%_
                                               (##cdr _%$%e189446189481%_)))
                                          (if (gx#stx-null?
                                               _%$%tl189448189488%_)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'cond)
                                                    (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               '##vector-ref)
                              (cons (gx#datum->syntax '#f '__primitive-class)
                                    (cons _%$%hd189444189475%_ '())))
                        '())
                  (cons (cons (gx#datum->syntax '#f 'else)
                              (cons (cons (gx#datum->syntax '#f 'let)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'klass)
                                                      (cons _%$%hd189447189485%_
                                                            '()))
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             '##vector-set!)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           '__primitive-class)
                          (cons _%$%hd189444189475%_
                                (cons (gx#datum->syntax '#f 'klass) '()))))
              (cons (gx#datum->syntax '#f 'klass) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '()))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g189436189454%_
                                                 _%$%g189437189458%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g189436189454%_
                                         _%$%g189437189458%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g189436189454%_ _%$%g189437189458%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g189436189454%_ _%$%g189437189458%_))))))
          (declare (not safe))
          (_%$%g189435189509%_ _%$stx189432%_))))
    (define |[:0:]#@boxvalues|
      (lambda (_%$stx189513%_)
        (let* ((_%$%g189517189539%_
                (lambda (_%$%g189518189535%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g189518189535%_)))
               (_%$%g189516189608%_
                (lambda (_%$%g189518189543%_)
                  (if (gx#stx-pair? _%$%g189518189543%_)
                      (let ((_%$%e189522189546%_
                             (gx#syntax-e _%$%g189518189543%_)))
                        (let ((_%$%hd189523189550%_
                               (##car _%$%e189522189546%_))
                              (_%$%tl189524189553%_
                               (##cdr _%$%e189522189546%_)))
                          (if (gx#stx-pair? _%$%tl189524189553%_)
                              (let ((_%$%e189525189556%_
                                     (gx#syntax-e _%$%tl189524189553%_)))
                                (let ((_%$%hd189526189560%_
                                       (##car _%$%e189525189556%_))
                                      (_%$%tl189527189563%_
                                       (##cdr _%$%e189525189556%_)))
                                  (if (gx#stx-pair? _%$%tl189527189563%_)
                                      (let ((_%$%e189528189566%_
                                             (gx#syntax-e
                                              _%$%tl189527189563%_)))
                                        (let ((_%$%hd189529189570%_
                                               (##car _%$%e189528189566%_))
                                              (_%$%tl189530189573%_
                                               (##cdr _%$%e189528189566%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl189530189573%_)
                                              (let ((_%$%e189531189576%_
                                                     (gx#syntax-e
                                                      _%$%tl189530189573%_)))
                                                (let ((_%$%hd189532189580%_
                                                       (##car _%$%e189531189576%_))
                                                      (_%$%tl189533189583%_
                                                       (##cdr _%$%e189531189576%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl189533189583%_)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'if)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'fx=)
                                (cons (cons (gx#datum->syntax
                                             '#f
                                             '##values-length)
                                            (cons _%$%hd189526189560%_ '()))
                                      (cons '1 '())))
                          (cons (cons (gx#datum->syntax '#f 'cond)
                                      (cons (cons (cons (gx#datum->syntax
                                                         '#f
                                                         '##vector-ref)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               '__boxvalues-class)
                                                              (cons '0 '())))
                                                  '())
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'else)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'let)
                            (cons (cons (gx#datum->syntax '#f 'klass)
                                        (cons _%$%hd189529189570%_ '()))
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '##vector-set!)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     '__boxvalues-class)
                                                    (cons '0
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'klass)
                        '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (cons (gx#datum->syntax '#f 'klass)
                                              '()))))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))
                                (cons (cons (gx#datum->syntax '#f 'cond)
                                            (cons (cons (cons (gx#datum->syntax
                                                               '#f
                                                               '##vector-ref)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             '__boxvalues-class)
                            (cons '1 '())))
                '())
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'else)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'let)
                                  (cons (cons (gx#datum->syntax '#f 'klass)
                                              (cons _%$%hd189532189580%_ '()))
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     '##vector-set!)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           '__boxvalues-class)
                                                          (cons '1
                                                                (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'klass)
                              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'klass)
                                                    '()))))
                            '()))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '()))))
              (let ()
                (declare (not safe))
                (_%$%g189517189539%_ _%$%g189518189543%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g189517189539%_
                                                 _%$%g189518189543%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g189517189539%_
                                         _%$%g189518189543%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g189517189539%_ _%$%g189518189543%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g189517189539%_ _%$%g189518189543%_))))))
          (declare (not safe))
          (_%$%g189516189608%_ _%$stx189513%_))))
    (define |[:0:]#@subclass|
      (lambda (_%$stx189612%_)
        (let* ((_%$%g189616189634%_
                (lambda (_%$%g189617189630%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g189617189630%_)))
               (_%$%g189615189689%_
                (lambda (_%$%g189617189638%_)
                  (if (gx#stx-pair? _%$%g189617189638%_)
                      (let ((_%$%e189620189641%_
                             (gx#syntax-e _%$%g189617189638%_)))
                        (let ((_%$%hd189621189645%_
                               (##car _%$%e189620189641%_))
                              (_%$%tl189622189648%_
                               (##cdr _%$%e189620189641%_)))
                          (if (gx#stx-pair? _%$%tl189622189648%_)
                              (let ((_%$%e189623189651%_
                                     (gx#syntax-e _%$%tl189622189648%_)))
                                (let ((_%$%hd189624189655%_
                                       (##car _%$%e189623189651%_))
                                      (_%$%tl189625189658%_
                                       (##cdr _%$%e189623189651%_)))
                                  (if (gx#stx-pair? _%$%tl189625189658%_)
                                      (let ((_%$%e189626189661%_
                                             (gx#syntax-e
                                              _%$%tl189625189658%_)))
                                        (let ((_%$%hd189627189665%_
                                               (##car _%$%e189626189661%_))
                                              (_%$%tl189628189668%_
                                               (##cdr _%$%e189626189661%_)))
                                          (if (gx#stx-null?
                                               _%$%tl189628189668%_)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'cond)
                                                    (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               '##vector-ref)
                              (cons (gx#datum->syntax '#f '__subtype-class)
                                    (cons _%$%hd189624189655%_ '())))
                        '())
                  (cons (cons (gx#datum->syntax '#f 'else)
                              (cons (cons (gx#datum->syntax '#f 'let)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'klass)
                                                      (cons _%$%hd189627189665%_
                                                            '()))
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             '##vector-set!)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           '__subtype-class)
                          (cons _%$%hd189624189655%_
                                (cons (gx#datum->syntax '#f 'klass) '()))))
              (cons (gx#datum->syntax '#f 'klass) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '()))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g189616189634%_
                                                 _%$%g189617189638%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g189616189634%_
                                         _%$%g189617189638%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g189616189634%_ _%$%g189617189638%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g189616189634%_ _%$%g189617189638%_))))))
          (declare (not safe))
          (_%$%g189615189689%_ _%$stx189612%_))))
    (define |[:0:]#@special|
      (lambda (_%$stx189693%_)
        (let* ((_%$%g189697189719%_
                (lambda (_%$%g189698189715%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g189698189715%_)))
               (_%$%g189696189788%_
                (lambda (_%$%g189698189723%_)
                  (if (gx#stx-pair? _%$%g189698189723%_)
                      (let ((_%$%e189702189726%_
                             (gx#syntax-e _%$%g189698189723%_)))
                        (let ((_%$%hd189703189730%_
                               (##car _%$%e189702189726%_))
                              (_%$%tl189704189733%_
                               (##cdr _%$%e189702189726%_)))
                          (if (gx#stx-pair? _%$%tl189704189733%_)
                              (let ((_%$%e189705189736%_
                                     (gx#syntax-e _%$%tl189704189733%_)))
                                (let ((_%$%hd189706189740%_
                                       (##car _%$%e189705189736%_))
                                      (_%$%tl189707189743%_
                                       (##cdr _%$%e189705189736%_)))
                                  (if (gx#stx-pair? _%$%tl189707189743%_)
                                      (let ((_%$%e189708189746%_
                                             (gx#syntax-e
                                              _%$%tl189707189743%_)))
                                        (let ((_%$%hd189709189750%_
                                               (##car _%$%e189708189746%_))
                                              (_%$%tl189710189753%_
                                               (##cdr _%$%e189708189746%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl189710189753%_)
                                              (let ((_%$%e189711189756%_
                                                     (gx#syntax-e
                                                      _%$%tl189710189753%_)))
                                                (let ((_%$%hd189712189760%_
                                                       (##car _%$%e189711189756%_))
                                                      (_%$%tl189713189763%_
                                                       (##cdr _%$%e189711189756%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl189713189763%_)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'let)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'x)
                                (cons (cons (gx#datum->syntax '#f '##type-cast)
                                            (cons _%$%hd189706189740%_
                                                  (cons '0 '())))
                                      '()))
                          (cons (cons (gx#datum->syntax '#f 'if)
                                      (cons (cons (gx#datum->syntax '#f 'fx>)
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'x)
                                                        (cons '0 '())))
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'cond)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             '__char-class)
                            '())
                      (cons (cons (gx#datum->syntax '#f 'else)
                                  (cons (cons (gx#datum->syntax '#f 'let)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'klass)
                                                          (cons _%$%hd189709189750%_
                                                                '()))
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'set!)
                        (cons (gx#datum->syntax '#f '__char-class)
                              (cons (gx#datum->syntax '#f 'klass) '())))
                  (cons (gx#datum->syntax '#f 'klass) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '()))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'let)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   't)
                                  (cons (cons (gx#datum->syntax '#f 'fx-)
                                              (cons (gx#datum->syntax '#f 'x)
                                                    '()))
                                        '()))
                            (cons (cons (gx#datum->syntax '#f 'cond)
                                        (cons (cons (cons (gx#datum->syntax
                                                           '#f
                                                           '##vector-ref)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '__special-class)
                        (cons (gx#datum->syntax '#f 't) '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'else)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'let)
                              (cons (cons (gx#datum->syntax '#f 'klass)
                                          (cons _%$%hd189712189760%_ '()))
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 '##vector-set!)
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       '__special-class)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             't)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'klass)
                          '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons (gx#datum->syntax '#f 'klass)
                                                '()))))
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())))
                                  '())))
                '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                '())))
              (let ()
                (declare (not safe))
                (_%$%g189697189719%_ _%$%g189698189723%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g189697189719%_
                                                 _%$%g189698189723%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g189697189719%_
                                         _%$%g189698189723%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g189697189719%_ _%$%g189698189723%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g189697189719%_ _%$%g189698189723%_))))))
          (declare (not safe))
          (_%$%g189696189788%_ _%$stx189693%_))))
    (define |[:0:]#defsubtype|
      (lambda (_%$stx189792%_)
        (let* ((_%$%g189796189825%_
                (lambda (_%$%g189797189821%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g189797189821%_)))
               (_%$%g189795189921%_
                (lambda (_%$%g189797189829%_)
                  (if (gx#stx-pair? _%$%g189797189829%_)
                      (let ((_%$%e189800189832%_
                             (gx#syntax-e _%$%g189797189829%_)))
                        (let ((_%$%hd189801189836%_
                               (##car _%$%e189800189832%_))
                              (_%$%tl189802189839%_
                               (##cdr _%$%e189800189832%_)))
                          (if (gx#stx-pair/null? _%$%tl189802189839%_)
                              (let ((_g199836_
                                     (gx#syntax-split-splice
                                      _%$%tl189802189839%_
                                      '0)))
                                (begin
                                  (let ((_g199837_
                                         (if (##values? _g199836_)
                                             (##values-length _g199836_)
                                             1)))
                                    (if (not (##fx= _g199837_ 2))
                                        (error "Context expects 2 values"
                                               _g199837_)))
                                  (let ((_%$%target189803189842%_
                                         (##values-ref _g199836_ 0))
                                        (_%$%tl189805189845%_
                                         (##values-ref _g199836_ 1)))
                                    (if (gx#stx-null? _%$%tl189805189845%_)
                                        (letrec ((_%$%loop189806189848%_
                                                  (lambda (_%$%hd189804189852%_
                                                           _%$%name189810189855%_
                                                           _%$%t189811189856%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd189804189852%_)
                                                        (let ((_%$%e189807189858%_
                                                               (gx#syntax-e
                                                                _%$%hd189804189852%_)))
                                                          (let ((_%$%lp-hd189808189862%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e189807189858%_))
                        (_%$%lp-tl189809189865%_ (##cdr _%$%e189807189858%_)))
                    (if (gx#stx-pair? _%$%lp-hd189808189862%_)
                        (let ((_%$%e189814189868%_
                               (gx#syntax-e _%$%lp-hd189808189862%_)))
                          (let ((_%$%hd189815189872%_
                                 (##car _%$%e189814189868%_))
                                (_%$%tl189816189875%_
                                 (##cdr _%$%e189814189868%_)))
                            (if (gx#stx-pair? _%$%tl189816189875%_)
                                (let ((_%$%e189817189878%_
                                       (gx#syntax-e _%$%tl189816189875%_)))
                                  (let ((_%$%hd189818189882%_
                                         (##car _%$%e189817189878%_))
                                        (_%$%tl189819189885%_
                                         (##cdr _%$%e189817189878%_)))
                                    (if (gx#stx-null? _%$%tl189819189885%_)
                                        (let ((__tmp199839
                                               (cons _%$%hd189818189882%_
                                                     _%$%name189810189855%_))
                                              (__tmp199838
                                               (cons _%$%hd189815189872%_
                                                     _%$%t189811189856%_)))
                                          (declare (not safe))
                                          (_%$%loop189806189848%_
                                           _%$%lp-tl189809189865%_
                                           __tmp199839
                                           __tmp199838))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g189796189825%_
                                           _%$%g189797189829%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g189796189825%_ _%$%g189797189829%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g189796189825%_ _%$%g189797189829%_)))))
                (let ((_%$%name189812189888%_ (reverse _%$%name189810189855%_))
                      (_%$%t189813189890%_ (reverse _%$%t189811189856%_)))
                  (cons (gx#datum->syntax '#f 'begin)
                        (begin
                          (gx#syntax-check-splice-targets
                           _%$%name189812189888%_
                           _%$%t189813189890%_)
                          (let ((__tmp199840
                                 (lambda (_%$%g189909189913%_
                                          _%$%g189910189916%_
                                          _%$%g189911189918%_)
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                'vector-set!)
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      '__subtype-id)
                                                     (cons _%$%g189910189916%_
                                                           (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '#f
                                'quote)
                               (cons _%$%g189909189913%_ '()))
                         '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         _%$%g189911189918%_))))
                            (declare (not safe))
                            (foldr__1
                             __tmp199840
                             '()
                             _%$%name189812189888%_
                             _%$%t189813189890%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop189806189848%_
                                             _%$%target189803189842%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g189796189825%_
                                           _%$%g189797189829%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g189796189825%_ _%$%g189797189829%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g189796189825%_ _%$%g189797189829%_))))))
          (declare (not safe))
          (_%$%g189795189921%_ _%$stx189792%_))))
    (define |[:0:]#defsystem-class|
      (lambda (_%$stx189926%_)
        (let* ((_%__stx199374199376%_ _%$stx189926%_)
               (_%$%g189931189990%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx199374199376%_))))
          (let ((_%__kont199377199378%_
                 (lambda (_%$%g189933190184%_
                          _%$%g189934190186%_
                          _%$%g189935190187%_
                          _%$%g189936190188%_)
                   (cons (gx#datum->syntax '#f 'def)
                         (cons _%$%g189936190188%_
                               (cons (cons (gx#datum->syntax
                                            '#f
                                            'begin-annotation)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        '@mop.system)
                                                       (cons _%$%g189935190187%_
                                                             (cons (let ((__tmp199841
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (lambda (_%$%g190212190217%_
                                           _%$%g190213190220%_)
                                    (cons _%$%g190212190217%_
                                          _%$%g190213190220%_))))
                             (declare (not safe))
                             (foldr__0 __tmp199841 '() _%$%g189934190186%_))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              '__make-system-class)
                                                             (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  'quote)
                                 (cons _%$%g189935190187%_ '()))
                           (cons (cons (gx#datum->syntax '#f '@list)
                                       (let ((__tmp199842
                                              (lambda (_%$%g190214190223%_
                                                       _%$%g190215190226%_)
                                                (cons _%$%g190214190223%_
                                                      _%$%g190215190226%_))))
                                         (declare (not safe))
                                         (foldr__0
                                          __tmp199842
                                          '()
                                          _%$%g189934190186%_)))
                                 (cons (cons (gx#datum->syntax '#f 'quote)
                                             (cons _%$%g189933190184%_ '()))
                                       '()))))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont199381199382%_
                 (lambda (_%$%g189961190065%_
                          _%$%g189962190067%_
                          _%$%g189963190068%_)
                   (cons (gx#datum->syntax '#f 'defsystem-class)
                         (cons _%$%g189963190068%_
                               (cons _%$%g189962190067%_
                                     (cons (let ((__tmp199843
                                                  (lambda (_%$%g190090190093%_
                                                           _%$%g190091190096%_)
                                                    (cons _%$%g190090190093%_
                                                          _%$%g190091190096%_))))
                                             (declare (not safe))
                                             (foldr__0
                                              __tmp199843
                                              '()
                                              _%$%g189961190065%_))
                                           (cons '() '()))))))))
            (let* ((_%__match199449199450%_
                    (lambda (_%$%e189964189997%_
                             _%$%hd189965190001%_
                             _%$%tl189966190004%_
                             _%$%e189967190007%_
                             _%$%hd189968190011%_
                             _%$%tl189969190014%_
                             _%$%e189970190017%_
                             _%$%hd189971190021%_
                             _%$%tl189972190024%_
                             _%$%e189973190027%_
                             _%$%hd189974190031%_
                             _%$%tl189975190034%_
                             _%__splice199383199384%_
                             _%$%target189976190037%_
                             _%$%tl189978190040%_)
                      (letrec ((_%$%loop189979190043%_
                                (lambda (_%$%hd189977190047%_
                                         _%$%super189983190050%_)
                                  (if (gx#stx-pair? _%$%hd189977190047%_)
                                      (let ((_%$%e189980190052%_
                                             (gx#syntax-e
                                              _%$%hd189977190047%_)))
                                        (let ((_%$%lp-tl189982190059%_
                                               (##cdr _%$%e189980190052%_))
                                              (_%$%lp-hd189981190056%_
                                               (##car _%$%e189980190052%_)))
                                          (let ((__tmp199844
                                                 (cons _%$%lp-hd189981190056%_
                                                       _%$%super189983190050%_)))
                                            (declare (not safe))
                                            (_%$%loop189979190043%_
                                             _%$%lp-tl189982190059%_
                                             __tmp199844))))
                                      (let ((_%$%super189984190062%_
                                             (reverse _%$%super189983190050%_)))
                                        (if (gx#stx-null? _%$%tl189975190034%_)
                                            (_%__kont199381199382%_
                                             _%$%super189984190062%_
                                             _%$%hd189971190021%_
                                             _%$%hd189968190011%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g189931189990%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop189979190043%_
                           _%$%target189976190037%_
                           '())))))
                   (_%__match199417199418%_
                    (lambda (_%$%e189937190106%_
                             _%$%hd189938190110%_
                             _%$%tl189939190113%_
                             _%$%e189940190116%_
                             _%$%hd189941190120%_
                             _%$%tl189942190123%_
                             _%$%e189943190126%_
                             _%$%hd189944190130%_
                             _%$%tl189945190133%_
                             _%$%e189946190136%_
                             _%$%hd189947190140%_
                             _%$%tl189948190143%_
                             _%__splice199379199380%_
                             _%$%target189949190146%_
                             _%$%tl189951190149%_)
                      (letrec ((_%$%loop189952190152%_
                                (lambda (_%$%hd189950190156%_
                                         _%$%super189956190159%_)
                                  (if (gx#stx-pair? _%$%hd189950190156%_)
                                      (let ((_%$%e189953190161%_
                                             (gx#syntax-e
                                              _%$%hd189950190156%_)))
                                        (let ((_%$%lp-tl189955190168%_
                                               (##cdr _%$%e189953190161%_))
                                              (_%$%lp-hd189954190165%_
                                               (##car _%$%e189953190161%_)))
                                          (let ((__tmp199845
                                                 (cons _%$%lp-hd189954190165%_
                                                       _%$%super189956190159%_)))
                                            (declare (not safe))
                                            (_%$%loop189952190152%_
                                             _%$%lp-tl189955190168%_
                                             __tmp199845))))
                                      (let ((_%$%super189957190171%_
                                             (reverse _%$%super189956190159%_)))
                                        (if (gx#stx-pair? _%$%tl189948190143%_)
                                            (let ((_%$%e189958190174%_
                                                   (gx#syntax-e
                                                    _%$%tl189948190143%_)))
                                              (let ((_%$%tl189960190181%_
                                                     (##cdr _%$%e189958190174%_))
                                                    (_%$%hd189959190178%_
                                                     (##car _%$%e189958190174%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl189960190181%_)
                                                    (_%__kont199377199378%_
                                                     _%$%hd189959190178%_
                                                     _%$%super189957190171%_
                                                     _%$%hd189944190130%_
                                                     _%$%hd189941190120%_)
                                                    (_%__match199449199450%_
                                                     _%$%e189937190106%_
                                                     _%$%hd189938190110%_
                                                     _%$%tl189939190113%_
                                                     _%$%e189940190116%_
                                                     _%$%hd189941190120%_
                                                     _%$%tl189942190123%_
                                                     _%$%e189943190126%_
                                                     _%$%hd189944190130%_
                                                     _%$%tl189945190133%_
                                                     _%$%e189946190136%_
                                                     _%$%hd189947190140%_
                                                     _%$%tl189948190143%_
                                                     _%__splice199379199380%_
                                                     _%$%target189949190146%_
                                                     _%$%tl189951190149%_))))
                                            (_%__match199449199450%_
                                             _%$%e189937190106%_
                                             _%$%hd189938190110%_
                                             _%$%tl189939190113%_
                                             _%$%e189940190116%_
                                             _%$%hd189941190120%_
                                             _%$%tl189942190123%_
                                             _%$%e189943190126%_
                                             _%$%hd189944190130%_
                                             _%$%tl189945190133%_
                                             _%$%e189946190136%_
                                             _%$%hd189947190140%_
                                             _%$%tl189948190143%_
                                             _%__splice199379199380%_
                                             _%$%target189949190146%_
                                             _%$%tl189951190149%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop189952190152%_
                           _%$%target189949190146%_
                           '()))))))
              (if (gx#stx-pair? _%__stx199374199376%_)
                  (let ((_%$%e189937190106%_
                         (gx#syntax-e _%__stx199374199376%_)))
                    (let ((_%$%tl189939190113%_ (##cdr _%$%e189937190106%_))
                          (_%$%hd189938190110%_ (##car _%$%e189937190106%_)))
                      (if (gx#stx-pair? _%$%tl189939190113%_)
                          (let ((_%$%e189940190116%_
                                 (gx#syntax-e _%$%tl189939190113%_)))
                            (let ((_%$%tl189942190123%_
                                   (##cdr _%$%e189940190116%_))
                                  (_%$%hd189941190120%_
                                   (##car _%$%e189940190116%_)))
                              (if (gx#stx-pair? _%$%tl189942190123%_)
                                  (let ((_%$%e189943190126%_
                                         (gx#syntax-e _%$%tl189942190123%_)))
                                    (let ((_%$%tl189945190133%_
                                           (##cdr _%$%e189943190126%_))
                                          (_%$%hd189944190130%_
                                           (##car _%$%e189943190126%_)))
                                      (if (gx#stx-pair? _%$%tl189945190133%_)
                                          (let ((_%$%e189946190136%_
                                                 (gx#syntax-e
                                                  _%$%tl189945190133%_)))
                                            (let ((_%$%tl189948190143%_
                                                   (##cdr _%$%e189946190136%_))
                                                  (_%$%hd189947190140%_
                                                   (##car _%$%e189946190136%_)))
                                              (if (gx#stx-pair/null?
                                                   _%$%hd189947190140%_)
                                                  (let ((_%__splice199379199380%_
                                                         (gx#syntax-split-splice->vector
                                                          _%$%hd189947190140%_
                                                          '0)))
                                                    (let ((_%$%tl189951190149%_
                                                           (##vector-ref
                                                            _%__splice199379199380%_
                                                            '1))
                                                          (_%$%target189949190146%_
                                                           (##vector-ref
                                                            _%__splice199379199380%_
                                                            '0)))
                                                      (if (gx#stx-null?
                                                           _%$%tl189951190149%_)
                                                          (_%__match199417199418%_
                                                           _%$%e189937190106%_
                                                           _%$%hd189938190110%_
                                                           _%$%tl189939190113%_
                                                           _%$%e189940190116%_
                                                           _%$%hd189941190120%_
                                                           _%$%tl189942190123%_
                                                           _%$%e189943190126%_
                                                           _%$%hd189944190130%_
                                                           _%$%tl189945190133%_
                                                           _%$%e189946190136%_
                                                           _%$%hd189947190140%_
                                                           _%$%tl189948190143%_
                                                           _%__splice199379199380%_
                                                           _%$%target189949190146%_
                                                           _%$%tl189951190149%_)
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%g189931189990%_)))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g189931189990%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g189931189990%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g189931189990%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g189931189990%_)))))
                  (let () (declare (not safe)) (_%$%g189931189990%_))))))))
    (define |[:0:]#defshadow-class|
      (lambda (_%$stx190235%_)
        (let* ((_%__stx199452199454%_ _%$stx190235%_)
               (_%$%g190240190299%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx199452199454%_))))
          (let ((_%__kont199455199456%_
                 (lambda (_%$%g190242190493%_
                          _%$%g190243190495%_
                          _%$%g190244190496%_
                          _%$%g190245190497%_)
                   (cons (gx#datum->syntax '#f 'def)
                         (cons _%$%g190245190497%_
                               (cons (cons (gx#datum->syntax
                                            '#f
                                            'begin-annotation)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        '@mop.system)
                                                       (cons _%$%g190245190497%_
                                                             (cons (let ((__tmp199846
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (lambda (_%$%g190521190524%_
                                           _%$%g190522190527%_)
                                    (cons _%$%g190521190524%_
                                          _%$%g190522190527%_))))
                             (declare (not safe))
                             (foldr__0 __tmp199846 '() _%$%g190244190496%_))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              '__shadow-class)
                                                             (cons _%$%g190243190495%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons (cons (gx#datum->syntax '#f 'quote)
                                       (cons _%$%g190242190493%_ '()))
                                 '())))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont199459199460%_
                 (lambda (_%$%g190270190374%_
                          _%$%g190271190376%_
                          _%$%g190272190377%_)
                   (cons (gx#datum->syntax '#f 'defshadow-class)
                         (cons _%$%g190272190377%_
                               (cons (let ((__tmp199847
                                            (lambda (_%$%g190399190402%_
                                                     _%$%g190400190405%_)
                                              (cons _%$%g190399190402%_
                                                    _%$%g190400190405%_))))
                                       (declare (not safe))
                                       (foldr__0
                                        __tmp199847
                                        '()
                                        _%$%g190271190376%_))
                                     (cons _%$%g190270190374%_
                                           (cons '() '()))))))))
            (let* ((_%__match199515199516%_
                    (lambda (_%$%e190273190306%_
                             _%$%hd190274190310%_
                             _%$%tl190275190313%_
                             _%$%e190276190316%_
                             _%$%hd190277190320%_
                             _%$%tl190278190323%_
                             _%$%e190279190326%_
                             _%$%hd190280190330%_
                             _%$%tl190281190333%_
                             _%__splice199461199462%_
                             _%$%target190282190336%_
                             _%$%tl190284190339%_)
                      (letrec ((_%$%loop190285190342%_
                                (lambda (_%$%hd190283190346%_
                                         _%$%super190289190349%_)
                                  (if (gx#stx-pair? _%$%hd190283190346%_)
                                      (let ((_%$%e190286190351%_
                                             (gx#syntax-e
                                              _%$%hd190283190346%_)))
                                        (let ((_%$%lp-tl190288190358%_
                                               (##cdr _%$%e190286190351%_))
                                              (_%$%lp-hd190287190355%_
                                               (##car _%$%e190286190351%_)))
                                          (let ((__tmp199848
                                                 (cons _%$%lp-hd190287190355%_
                                                       _%$%super190289190349%_)))
                                            (declare (not safe))
                                            (_%$%loop190285190342%_
                                             _%$%lp-tl190288190358%_
                                             __tmp199848))))
                                      (let ((_%$%super190290190361%_
                                             (reverse _%$%super190289190349%_)))
                                        (if (gx#stx-pair? _%$%tl190281190333%_)
                                            (let ((_%$%e190291190364%_
                                                   (gx#syntax-e
                                                    _%$%tl190281190333%_)))
                                              (let ((_%$%tl190293190371%_
                                                     (##cdr _%$%e190291190364%_))
                                                    (_%$%hd190292190368%_
                                                     (##car _%$%e190291190364%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl190293190371%_)
                                                    (_%__kont199459199460%_
                                                     _%$%hd190292190368%_
                                                     _%$%super190290190361%_
                                                     _%$%hd190277190320%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g190240190299%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g190240190299%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop190285190342%_
                           _%$%target190282190336%_
                           '())))))
                   (_%__match199489199490%_
                    (lambda (_%$%e190246190415%_
                             _%$%hd190247190419%_
                             _%$%tl190248190422%_
                             _%$%e190249190425%_
                             _%$%hd190250190429%_
                             _%$%tl190251190432%_
                             _%$%e190252190435%_
                             _%$%hd190253190439%_
                             _%$%tl190254190442%_
                             _%__splice199457199458%_
                             _%$%target190255190445%_
                             _%$%tl190257190448%_)
                      (letrec ((_%$%loop190258190451%_
                                (lambda (_%$%hd190256190455%_
                                         _%$%super190262190458%_)
                                  (if (gx#stx-pair? _%$%hd190256190455%_)
                                      (let ((_%$%e190259190460%_
                                             (gx#syntax-e
                                              _%$%hd190256190455%_)))
                                        (let ((_%$%lp-tl190261190467%_
                                               (##cdr _%$%e190259190460%_))
                                              (_%$%lp-hd190260190464%_
                                               (##car _%$%e190259190460%_)))
                                          (let ((__tmp199849
                                                 (cons _%$%lp-hd190260190464%_
                                                       _%$%super190262190458%_)))
                                            (declare (not safe))
                                            (_%$%loop190258190451%_
                                             _%$%lp-tl190261190467%_
                                             __tmp199849))))
                                      (let ((_%$%super190263190470%_
                                             (reverse _%$%super190262190458%_)))
                                        (if (gx#stx-pair? _%$%tl190254190442%_)
                                            (let ((_%$%e190264190473%_
                                                   (gx#syntax-e
                                                    _%$%tl190254190442%_)))
                                              (let ((_%$%tl190266190480%_
                                                     (##cdr _%$%e190264190473%_))
                                                    (_%$%hd190265190477%_
                                                     (##car _%$%e190264190473%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl190266190480%_)
                                                    (let ((_%$%e190267190483%_
                                                           (gx#syntax-e
                                                            _%$%tl190266190480%_)))
                                                      (let ((_%$%tl190269190490%_
                                                             (##cdr _%$%e190267190483%_))
                                                            (_%$%hd190268190487%_
                                                             (##car _%$%e190267190483%_)))
                                                        (if (gx#stx-null?
                                                             _%$%tl190269190490%_)
                                                            (_%__kont199455199456%_
                                                             _%$%hd190268190487%_
                                                             _%$%hd190265190477%_
                                                             _%$%super190263190470%_
                                                             _%$%hd190250190429%_)
                                                            (_%__match199515199516%_
                                                             _%$%e190246190415%_
                                                             _%$%hd190247190419%_
                                                             _%$%tl190248190422%_
                                                             _%$%e190249190425%_
                                                             _%$%hd190250190429%_
                                                             _%$%tl190251190432%_
                                                             _%$%e190252190435%_
                                                             _%$%hd190253190439%_
                                                             _%$%tl190254190442%_
                                                             _%__splice199457199458%_
                                                             _%$%target190255190445%_
                                                             _%$%tl190257190448%_))))
                                                    (_%__match199515199516%_
                                                     _%$%e190246190415%_
                                                     _%$%hd190247190419%_
                                                     _%$%tl190248190422%_
                                                     _%$%e190249190425%_
                                                     _%$%hd190250190429%_
                                                     _%$%tl190251190432%_
                                                     _%$%e190252190435%_
                                                     _%$%hd190253190439%_
                                                     _%$%tl190254190442%_
                                                     _%__splice199457199458%_
                                                     _%$%target190255190445%_
                                                     _%$%tl190257190448%_))))
                                            (_%__match199515199516%_
                                             _%$%e190246190415%_
                                             _%$%hd190247190419%_
                                             _%$%tl190248190422%_
                                             _%$%e190249190425%_
                                             _%$%hd190250190429%_
                                             _%$%tl190251190432%_
                                             _%$%e190252190435%_
                                             _%$%hd190253190439%_
                                             _%$%tl190254190442%_
                                             _%__splice199457199458%_
                                             _%$%target190255190445%_
                                             _%$%tl190257190448%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop190258190451%_
                           _%$%target190255190445%_
                           '()))))))
              (if (gx#stx-pair? _%__stx199452199454%_)
                  (let ((_%$%e190246190415%_
                         (gx#syntax-e _%__stx199452199454%_)))
                    (let ((_%$%tl190248190422%_ (##cdr _%$%e190246190415%_))
                          (_%$%hd190247190419%_ (##car _%$%e190246190415%_)))
                      (if (gx#stx-pair? _%$%tl190248190422%_)
                          (let ((_%$%e190249190425%_
                                 (gx#syntax-e _%$%tl190248190422%_)))
                            (let ((_%$%tl190251190432%_
                                   (##cdr _%$%e190249190425%_))
                                  (_%$%hd190250190429%_
                                   (##car _%$%e190249190425%_)))
                              (if (gx#stx-pair? _%$%tl190251190432%_)
                                  (let ((_%$%e190252190435%_
                                         (gx#syntax-e _%$%tl190251190432%_)))
                                    (let ((_%$%tl190254190442%_
                                           (##cdr _%$%e190252190435%_))
                                          (_%$%hd190253190439%_
                                           (##car _%$%e190252190435%_)))
                                      (if (gx#stx-pair/null?
                                           _%$%hd190253190439%_)
                                          (let ((_%__splice199457199458%_
                                                 (gx#syntax-split-splice->vector
                                                  _%$%hd190253190439%_
                                                  '0)))
                                            (let ((_%$%tl190257190448%_
                                                   (##vector-ref
                                                    _%__splice199457199458%_
                                                    '1))
                                                  (_%$%target190255190445%_
                                                   (##vector-ref
                                                    _%__splice199457199458%_
                                                    '0)))
                                              (if (gx#stx-null?
                                                   _%$%tl190257190448%_)
                                                  (_%__match199489199490%_
                                                   _%$%e190246190415%_
                                                   _%$%hd190247190419%_
                                                   _%$%tl190248190422%_
                                                   _%$%e190249190425%_
                                                   _%$%hd190250190429%_
                                                   _%$%tl190251190432%_
                                                   _%$%e190252190435%_
                                                   _%$%hd190253190439%_
                                                   _%$%tl190254190442%_
                                                   _%__splice199457199458%_
                                                   _%$%target190255190445%_
                                                   _%$%tl190257190448%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g190240190299%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g190240190299%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g190240190299%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g190240190299%_)))))
                  (let () (declare (not safe)) (_%$%g190240190299%_))))))))))
