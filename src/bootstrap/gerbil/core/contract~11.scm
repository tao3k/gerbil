(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g159933_|
    (##structure
     gx#syntax-quote::t
     ':^
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g159944_|
    (##structure
     gx#syntax-quote::t
     ':^
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g159951_|
    (##structure
     gx#syntax-quote::t
     'quantified-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g159953_|
    (##structure
     gx#syntax-quote::t
     'unchecked-quantified-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#expand-with-procedure-signature|
      (lambda (_%stx121636%_)
        (let* ((_%__stx154593154595%_ _%stx121636%_)
               (_%$%g121641121726%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx154593154595%_))))
          (let ((_%__kont154596154597%_
                 (lambda (_%$%g121643122103%_
                          _%$%g121644122105%_
                          _%$%g121645122106%_)
                   (let* ((_%arm122132%_
                           (let ()
                             (declare (not safe))
                             (|gerbil/core/contract~Interface[1]#procedure-arm__0|
                              _%$%g121645122106%_
                              '#f)))
                          (_%premises122212%_
                           (filter-map
                            (lambda (_%formal122135%_)
                              (let* ((_%__stx154565154567%_
                                      (##structure-ref
                                       _%formal122135%_
                                       '4
                                       gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                       '#f))
                                     (_%$%g122139122153%_
                                      (lambda ()
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%__stx154565154567%_))))
                                (let ((_%__kont154568154569%_
                                       (lambda (_%$%g122141122191%_)
                                         (cons (gx#core-quote-syntax
                                                (##structure-ref
                                                 _%formal122135%_
                                                 '1
                                                 gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                                 '#f))
                                               (cons (let ()
                                                       (declare (not safe))
                                                       (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                                        _%stx121636%_
                                                        _%$%g122141122191%_))
                                                     '()))))
                                      (_%__kont154570154571%_ (lambda () '#f)))
                                  (if (gx#stx-pair? _%__stx154565154567%_)
                                      (let ((_%$%e122142122171%_
                                             (gx#syntax-e
                                              _%__stx154565154567%_)))
                                        (let ((_%$%tl122144122178%_
                                               (##cdr _%$%e122142122171%_))
                                              (_%$%hd122143122175%_
                                               (##car _%$%e122142122171%_)))
                                          (if (gx#identifier?
                                               _%$%hd122143122175%_)
                                              (if (gx#free-identifier=?
                                                   |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g159933_|
                                                   _%$%hd122143122175%_)
                                                  (if (gx#stx-pair?
                                                       _%$%tl122144122178%_)
                                                      (let ((_%$%e122145122181%_
                                                             (gx#syntax-e
                                                              _%$%tl122144122178%_)))
                                                        (let ((_%$%tl122147122188%_
                                                               (##cdr _%$%e122145122181%_))
                                                              (_%$%hd122146122185%_
                                                               (##car _%$%e122145122181%_)))
                                                          (if (gx#stx-null?
                                                               _%$%tl122147122188%_)
                                                              (_%__kont154568154569%_
                                                               _%$%hd122146122185%_)
                                                              (_%__kont154570154571%_))))
                                                      (_%__kont154570154571%_))
                                                  (_%__kont154570154571%_))
                                              (_%__kont154570154571%_))))
                                      (_%__kont154570154571%_)))))
                            (##structure-ref
                             _%arm122132%_
                             '1
                             gerbil/core/contract~TypeInfo#procedure-arm-info::t
                             '#f)))
                          (_%$%g122217122250%_
                           (lambda (_%$%g122218122246%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g122218122246%_)))
                          (_%$%g122216122371%_
                           (lambda (_%$%g122218122254%_)
                             (if (gx#stx-pair? _%$%g122218122254%_)
                                 (let ((_%$%e122222122257%_
                                        (gx#syntax-e _%$%g122218122254%_)))
                                   (let ((_%$%hd122223122261%_
                                          (##car _%$%e122222122257%_))
                                         (_%$%tl122224122264%_
                                          (##cdr _%$%e122222122257%_)))
                                     (if (gx#stx-pair/null?
                                          _%$%hd122223122261%_)
                                         (let ((_g159934_
                                                (gx#syntax-split-splice
                                                 _%$%hd122223122261%_
                                                 '0)))
                                           (begin
                                             (let ((_g159935_
                                                    (if (##values? _g159934_)
                                                        (##values-length
                                                         _g159934_)
                                                        1)))
                                               (if (not (##fx= _g159935_ 2))
                                                   (error "Context expects 2 values"
                                                          _g159935_)))
                                             (let ((_%$%target122225122267%_
                                                    (##values-ref _g159934_ 0))
                                                   (_%$%tl122227122270%_
                                                    (##values-ref
                                                     _g159934_
                                                     1)))
                                               (if (gx#stx-null?
                                                    _%$%tl122227122270%_)
                                                   (letrec ((_%$%loop122228122273%_
                                                             (lambda (_%$%hd122226122277%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%type122232122280%_
                              _%$%arg122233122281%_)
                       (if (gx#stx-pair? _%$%hd122226122277%_)
                           (let ((_%$%e122229122283%_
                                  (gx#syntax-e _%$%hd122226122277%_)))
                             (let ((_%$%lp-hd122230122287%_
                                    (##car _%$%e122229122283%_))
                                   (_%$%lp-tl122231122290%_
                                    (##cdr _%$%e122229122283%_)))
                               (if (gx#stx-pair? _%$%lp-hd122230122287%_)
                                   (let ((_%$%e122236122293%_
                                          (gx#syntax-e
                                           _%$%lp-hd122230122287%_)))
                                     (let ((_%$%hd122237122297%_
                                            (##car _%$%e122236122293%_))
                                           (_%$%tl122238122300%_
                                            (##cdr _%$%e122236122293%_)))
                                       (if (gx#stx-pair? _%$%tl122238122300%_)
                                           (let ((_%$%e122239122303%_
                                                  (gx#syntax-e
                                                   _%$%tl122238122300%_)))
                                             (let ((_%$%hd122240122307%_
                                                    (##car _%$%e122239122303%_))
                                                   (_%$%tl122241122310%_
                                                    (##cdr _%$%e122239122303%_)))
                                               (if (gx#stx-null?
                                                    _%$%tl122241122310%_)
                                                   (let ((__tmp159937
                                                          (cons _%$%hd122240122307%_
                                                                _%$%type122232122280%_))
                                                         (__tmp159936
                                                          (cons _%$%hd122237122297%_
                                                                _%$%arg122233122281%_)))
                                                     (declare (not safe))
                                                     (_%$%loop122228122273%_
                                                      _%$%lp-tl122231122290%_
                                                      __tmp159937
                                                      __tmp159936))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g122217122250%_
                                                      _%$%g122218122254%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g122217122250%_
                                              _%$%g122218122254%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g122217122250%_
                                      _%$%g122218122254%_)))))
                           (let ((_%$%type122234122313%_
                                  (reverse _%$%type122232122280%_))
                                 (_%$%arg122235122315%_
                                  (reverse _%$%arg122233122281%_)))
                             (if (gx#stx-pair? _%$%tl122224122264%_)
                                 (let ((_%$%e122242122317%_
                                        (gx#syntax-e _%$%tl122224122264%_)))
                                   (let ((_%$%hd122243122321%_
                                          (##car _%$%e122242122317%_))
                                         (_%$%tl122244122324%_
                                          (##cdr _%$%e122242122317%_)))
                                     (if (gx#stx-null? _%$%tl122244122324%_)
                                         (cons (gx#datum->syntax
                                                '#f
                                                'with-formal-bindings)
                                               (cons _%$%g121645122106%_
                                                     (cons '#t
                                                           (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '#f
                                'begin-annotation)
                               (cons (cons (gx#datum->syntax '#f '@soft-return)
                                           (cons _%$%hd122243122321%_
                                                 (begin
                                                   (gx#syntax-check-splice-targets
                                                    _%$%type122234122313%_
                                                    _%$%arg122235122315%_)
                                                   (foldr (lambda (_%$%g122351122357%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g122352122360%_
                           _%$%g122353122362%_)
                    (cons (cons _%$%g122352122360%_
                                (cons _%$%g122351122357%_ '()))
                          _%$%g122353122362%_))
                  '()
                  _%$%type122234122313%_
                  _%$%arg122235122315%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (cons (cons (gx#datum->syntax '#f 'let)
                                                 (cons '()
                                                       (foldr (lambda (_%$%g122354122365%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g122355122368%_)
                        (cons _%$%g122354122365%_ _%$%g122355122368%_))
                      '()
                      _%$%g121643122103%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '())))
                         '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g122217122250%_
                                            _%$%g122218122254%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g122217122250%_
                                    _%$%g122218122254%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%loop122228122273%_
                                                        _%$%target122225122267%_
                                                        '()
                                                        '())))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g122217122250%_
                                                      _%$%g122218122254%_))))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g122217122250%_
                                            _%$%g122218122254%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g122217122250%_
                                    _%$%g122218122254%_)))))
                          (__tmp159938
                           (list _%premises122212%_
                                 (let ()
                                   (declare (not safe))
                                   (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                    _%stx121636%_
                                    _%$%g121644122105%_)))))
                     (declare (not safe))
                     (_%$%g122216122371%_ __tmp159938))))
                (_%__kont154600154601%_
                 (lambda (_%$%g121673121945%_ _%$%g121674121947%_)
                   (let* ((_%$%g121969121977%_
                           (lambda (_%$%g121970121973%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g121970121973%_)))
                          (_%$%g121968122004%_
                           (lambda (_%$%g121970121981%_)
                             (cons (gx#datum->syntax '#f 'begin-annotation)
                                   (cons (cons (gx#datum->syntax '#f '@return)
                                               (cons _%$%g121970121981%_ '()))
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'return-contract)
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'let)
                         (cons '()
                               (foldr (lambda (_%$%g121995121998%_
                                               _%$%g121996122001%_)
                                        (cons _%$%g121995121998%_
                                              _%$%g121996122001%_))
                                      '()
                                      _%$%g121673121945%_)))
                   (cons _%$%g121674121947%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '())))))
                          (__tmp159939
                           (let ()
                             (declare (not safe))
                             (|gerbil/core/contract~TypeCast[1]#resolve-return-type->type-descriptor|
                              _%stx121636%_
                              _%$%g121674121947%_))))
                     (declare (not safe))
                     (_%$%g121968122004%_ __tmp159939))))
                (_%__kont154604154605%_
                 (lambda (_%$%g121697121801%_
                          _%$%g121698121803%_
                          _%$%g121699121804%_)
                   (let* ((_%$%g121827121835%_
                           (lambda (_%$%g121828121831%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g121828121831%_)))
                          (_%$%g121826121862%_
                           (lambda (_%$%g121828121839%_)
                             (cons (gx#datum->syntax '#f 'begin-annotation)
                                   (cons (cons (gx#datum->syntax '#f '@return)
                                               (cons _%$%g121828121839%_ '()))
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'with-formal-bindings)
                                                     (cons _%$%g121699121804%_
                                                           (cons '#t
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (cons (gx#datum->syntax '#f 'return-contract)
                                     (cons (cons (gx#datum->syntax '#f 'let)
                                                 (cons '()
                                                       (foldr (lambda (_%$%g121853121856%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g121854121859%_)
                        (cons _%$%g121853121856%_ _%$%g121854121859%_))
                      '()
                      _%$%g121697121801%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (cons _%$%g121698121803%_ '())))
                               '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '())))))
                          (__tmp159940
                           (let ()
                             (declare (not safe))
                             (|gerbil/core/contract~TypeCast[1]#resolve-return-type->type-descriptor|
                              _%stx121636%_
                              _%$%g121698121803%_))))
                     (declare (not safe))
                     (_%$%g121826121862%_ __tmp159940)))))
            (let* ((_%__match154734154735%_
                    (lambda (_%$%e121700121733%_
                             _%$%hd121701121737%_
                             _%$%tl121702121740%_
                             _%$%e121703121743%_
                             _%$%hd121704121747%_
                             _%$%tl121705121750%_
                             _%$%e121706121753%_
                             _%$%hd121707121757%_
                             _%$%tl121708121760%_
                             _%$%e121709121763%_
                             _%$%hd121710121767%_
                             _%$%tl121711121770%_
                             _%__splice154606154607%_
                             _%$%target121712121773%_
                             _%$%tl121714121776%_)
                      (letrec ((_%$%loop121715121779%_
                                (lambda (_%$%hd121713121783%_
                                         _%$%body121719121786%_)
                                  (if (gx#stx-pair? _%$%hd121713121783%_)
                                      (let ((_%$%e121716121788%_
                                             (gx#syntax-e
                                              _%$%hd121713121783%_)))
                                        (let ((_%$%lp-tl121718121795%_
                                               (##cdr _%$%e121716121788%_))
                                              (_%$%lp-hd121717121792%_
                                               (##car _%$%e121716121788%_)))
                                          (let ((__tmp159941
                                                 (cons _%$%lp-hd121717121792%_
                                                       _%$%body121719121786%_)))
                                            (declare (not safe))
                                            (_%$%loop121715121779%_
                                             _%$%lp-tl121718121795%_
                                             __tmp159941))))
                                      (let ((_%$%body121720121798%_
                                             (reverse _%$%body121719121786%_)))
                                        (_%__kont154604154605%_
                                         _%$%body121720121798%_
                                         _%$%hd121710121767%_
                                         _%$%hd121707121757%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop121715121779%_
                           _%$%target121712121773%_
                           '())))))
                   (_%__match154718154719%_
                    (lambda (_%$%e121700121733%_
                             _%$%hd121701121737%_
                             _%$%tl121702121740%_
                             _%$%e121703121743%_
                             _%$%hd121704121747%_
                             _%$%tl121705121750%_
                             _%$%e121706121753%_
                             _%$%hd121707121757%_
                             _%$%tl121708121760%_)
                      (if (gx#stx-pair? _%$%tl121708121760%_)
                          (let ((_%$%e121709121763%_
                                 (gx#syntax-e _%$%tl121708121760%_)))
                            (let ((_%$%tl121711121770%_
                                   (##cdr _%$%e121709121763%_))
                                  (_%$%hd121710121767%_
                                   (##car _%$%e121709121763%_)))
                              (if (gx#stx-null? _%$%tl121711121770%_)
                                  (if (gx#stx-pair/null? _%$%tl121705121750%_)
                                      (let ((_%__splice154606154607%_
                                             (gx#syntax-split-splice->vector
                                              _%$%tl121705121750%_
                                              '0)))
                                        (let ((_%$%tl121714121776%_
                                               (##vector-ref
                                                _%__splice154606154607%_
                                                '1))
                                              (_%$%target121712121773%_
                                               (##vector-ref
                                                _%__splice154606154607%_
                                                '0)))
                                          (if (gx#stx-null?
                                               _%$%tl121714121776%_)
                                              (_%__match154734154735%_
                                               _%$%e121700121733%_
                                               _%$%hd121701121737%_
                                               _%$%tl121702121740%_
                                               _%$%e121703121743%_
                                               _%$%hd121704121747%_
                                               _%$%tl121705121750%_
                                               _%$%e121706121753%_
                                               _%$%hd121707121757%_
                                               _%$%tl121708121760%_
                                               _%$%e121709121763%_
                                               _%$%hd121710121767%_
                                               _%$%tl121711121770%_
                                               _%__splice154606154607%_
                                               _%$%target121712121773%_
                                               _%$%tl121714121776%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g121641121726%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g121641121726%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g121641121726%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g121641121726%_)))))
                   (_%__match154700154701%_
                    (lambda (_%$%e121675121873%_
                             _%$%hd121676121877%_
                             _%$%tl121677121880%_
                             _%$%e121678121883%_
                             _%$%hd121679121887%_
                             _%$%tl121680121890%_
                             _%$%e121681121893%_
                             _%$%hd121682121897%_
                             _%$%tl121683121900%_
                             _%$%e121684121903%_
                             _%$%e121685121907%_
                             _%$%hd121686121911%_
                             _%$%tl121687121914%_
                             _%__splice154602154603%_
                             _%$%target121688121917%_
                             _%$%tl121690121920%_)
                      (letrec ((_%$%loop121691121923%_
                                (lambda (_%$%hd121689121927%_
                                         _%$%body121695121930%_)
                                  (if (gx#stx-pair? _%$%hd121689121927%_)
                                      (let ((_%$%e121692121932%_
                                             (gx#syntax-e
                                              _%$%hd121689121927%_)))
                                        (let ((_%$%lp-tl121694121939%_
                                               (##cdr _%$%e121692121932%_))
                                              (_%$%lp-hd121693121936%_
                                               (##car _%$%e121692121932%_)))
                                          (let ((__tmp159942
                                                 (cons _%$%lp-hd121693121936%_
                                                       _%$%body121695121930%_)))
                                            (declare (not safe))
                                            (_%$%loop121691121923%_
                                             _%$%lp-tl121694121939%_
                                             __tmp159942))))
                                      (let ((_%$%body121696121942%_
                                             (reverse _%$%body121695121930%_)))
                                        (_%__kont154600154601%_
                                         _%$%body121696121942%_
                                         _%$%hd121686121911%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop121691121923%_
                           _%$%target121688121917%_
                           '())))))
                   (_%__match154678154679%_
                    (lambda (_%$%e121675121873%_
                             _%$%hd121676121877%_
                             _%$%tl121677121880%_
                             _%$%e121678121883%_
                             _%$%hd121679121887%_
                             _%$%tl121680121890%_
                             _%$%e121681121893%_
                             _%$%hd121682121897%_
                             _%$%tl121683121900%_)
                      (if (gx#stx-datum? _%$%hd121682121897%_)
                          (let ((_%$%e121684121903%_
                                 (gx#stx-e _%$%hd121682121897%_)))
                            (if (equal? _%$%e121684121903%_ '#f)
                                (if (gx#stx-pair? _%$%tl121683121900%_)
                                    (let ((_%$%e121685121907%_
                                           (gx#syntax-e _%$%tl121683121900%_)))
                                      (let ((_%$%tl121687121914%_
                                             (##cdr _%$%e121685121907%_))
                                            (_%$%hd121686121911%_
                                             (##car _%$%e121685121907%_)))
                                        (if (gx#stx-null? _%$%tl121687121914%_)
                                            (if (gx#stx-pair/null?
                                                 _%$%tl121680121890%_)
                                                (let ((_%__splice154602154603%_
                                                       (gx#syntax-split-splice->vector
                                                        _%$%tl121680121890%_
                                                        '0)))
                                                  (let ((_%$%tl121690121920%_
                                                         (##vector-ref
                                                          _%__splice154602154603%_
                                                          '1))
                                                        (_%$%target121688121917%_
                                                         (##vector-ref
                                                          _%__splice154602154603%_
                                                          '0)))
                                                    (if (gx#stx-null?
                                                         _%$%tl121690121920%_)
                                                        (_%__match154700154701%_
                                                         _%$%e121675121873%_
                                                         _%$%hd121676121877%_
                                                         _%$%tl121677121880%_
                                                         _%$%e121678121883%_
                                                         _%$%hd121679121887%_
                                                         _%$%tl121680121890%_
                                                         _%$%e121681121893%_
                                                         _%$%hd121682121897%_
                                                         _%$%tl121683121900%_
                                                         _%$%e121684121903%_
                                                         _%$%e121685121907%_
                                                         _%$%hd121686121911%_
                                                         _%$%tl121687121914%_
                                                         _%__splice154602154603%_
                                                         _%$%target121688121917%_
                                                         _%$%tl121690121920%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g121641121726%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g121641121726%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g121641121726%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g121641121726%_)))
                                (_%__match154718154719%_
                                 _%$%e121675121873%_
                                 _%$%hd121676121877%_
                                 _%$%tl121677121880%_
                                 _%$%e121678121883%_
                                 _%$%hd121679121887%_
                                 _%$%tl121680121890%_
                                 _%$%e121681121893%_
                                 _%$%hd121682121897%_
                                 _%$%tl121683121900%_)))
                          (_%__match154718154719%_
                           _%$%e121675121873%_
                           _%$%hd121676121877%_
                           _%$%tl121677121880%_
                           _%$%e121678121883%_
                           _%$%hd121679121887%_
                           _%$%tl121680121890%_
                           _%$%e121681121893%_
                           _%$%hd121682121897%_
                           _%$%tl121683121900%_))))
                   (_%__match154660154661%_
                    (lambda (_%$%e121646122015%_
                             _%$%hd121647122019%_
                             _%$%tl121648122022%_
                             _%$%e121649122025%_
                             _%$%hd121650122029%_
                             _%$%tl121651122032%_
                             _%$%e121652122035%_
                             _%$%hd121653122039%_
                             _%$%tl121654122042%_
                             _%$%e121655122045%_
                             _%$%hd121656122049%_
                             _%$%tl121657122052%_
                             _%$%e121658122055%_
                             _%$%hd121659122059%_
                             _%$%tl121660122062%_
                             _%$%e121661122065%_
                             _%$%hd121662122069%_
                             _%$%tl121663122072%_
                             _%__splice154598154599%_
                             _%$%target121664122075%_
                             _%$%tl121666122078%_)
                      (letrec ((_%$%loop121667122081%_
                                (lambda (_%$%hd121665122085%_
                                         _%$%body121671122088%_)
                                  (if (gx#stx-pair? _%$%hd121665122085%_)
                                      (let ((_%$%e121668122090%_
                                             (gx#syntax-e
                                              _%$%hd121665122085%_)))
                                        (let ((_%$%lp-tl121670122097%_
                                               (##cdr _%$%e121668122090%_))
                                              (_%$%lp-hd121669122094%_
                                               (##car _%$%e121668122090%_)))
                                          (let ((__tmp159943
                                                 (cons _%$%lp-hd121669122094%_
                                                       _%$%body121671122088%_)))
                                            (declare (not safe))
                                            (_%$%loop121667122081%_
                                             _%$%lp-tl121670122097%_
                                             __tmp159943))))
                                      (let ((_%$%body121672122100%_
                                             (reverse _%$%body121671122088%_)))
                                        (_%__kont154596154597%_
                                         _%$%body121672122100%_
                                         _%$%hd121662122069%_
                                         _%$%hd121653122039%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop121667122081%_
                           _%$%target121664122075%_
                           '()))))))
              (if (gx#stx-pair? _%__stx154593154595%_)
                  (let ((_%$%e121646122015%_
                         (gx#syntax-e _%__stx154593154595%_)))
                    (let ((_%$%tl121648122022%_ (##cdr _%$%e121646122015%_))
                          (_%$%hd121647122019%_ (##car _%$%e121646122015%_)))
                      (if (gx#stx-pair? _%$%tl121648122022%_)
                          (let ((_%$%e121649122025%_
                                 (gx#syntax-e _%$%tl121648122022%_)))
                            (let ((_%$%tl121651122032%_
                                   (##cdr _%$%e121649122025%_))
                                  (_%$%hd121650122029%_
                                   (##car _%$%e121649122025%_)))
                              (if (gx#stx-pair? _%$%hd121650122029%_)
                                  (let ((_%$%e121652122035%_
                                         (gx#syntax-e _%$%hd121650122029%_)))
                                    (let ((_%$%tl121654122042%_
                                           (##cdr _%$%e121652122035%_))
                                          (_%$%hd121653122039%_
                                           (##car _%$%e121652122035%_)))
                                      (if (gx#stx-pair? _%$%tl121654122042%_)
                                          (let ((_%$%e121655122045%_
                                                 (gx#syntax-e
                                                  _%$%tl121654122042%_)))
                                            (let ((_%$%tl121657122052%_
                                                   (##cdr _%$%e121655122045%_))
                                                  (_%$%hd121656122049%_
                                                   (##car _%$%e121655122045%_)))
                                              (if (gx#stx-pair?
                                                   _%$%hd121656122049%_)
                                                  (let ((_%$%e121658122055%_
                                                         (gx#syntax-e
                                                          _%$%hd121656122049%_)))
                                                    (let ((_%$%tl121660122062%_
                                                           (##cdr _%$%e121658122055%_))
                                                          (_%$%hd121659122059%_
                                                           (##car _%$%e121658122055%_)))
                                                      (if (gx#identifier?
                                                           _%$%hd121659122059%_)
                                                          (if (gx#free-identifier=?
                                                               |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g159944_|
                                                               _%$%hd121659122059%_)
                                                              (if (gx#stx-pair?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%tl121660122062%_)
                          (let ((_%$%e121661122065%_
                                 (gx#syntax-e _%$%tl121660122062%_)))
                            (let ((_%$%tl121663122072%_
                                   (##cdr _%$%e121661122065%_))
                                  (_%$%hd121662122069%_
                                   (##car _%$%e121661122065%_)))
                              (if (gx#stx-null? _%$%tl121663122072%_)
                                  (if (gx#stx-null? _%$%tl121657122052%_)
                                      (if (gx#stx-pair/null?
                                           _%$%tl121651122032%_)
                                          (let ((_%__splice154598154599%_
                                                 (gx#syntax-split-splice->vector
                                                  _%$%tl121651122032%_
                                                  '0)))
                                            (let ((_%$%tl121666122078%_
                                                   (##vector-ref
                                                    _%__splice154598154599%_
                                                    '1))
                                                  (_%$%target121664122075%_
                                                   (##vector-ref
                                                    _%__splice154598154599%_
                                                    '0)))
                                              (if (gx#stx-null?
                                                   _%$%tl121666122078%_)
                                                  (_%__match154660154661%_
                                                   _%$%e121646122015%_
                                                   _%$%hd121647122019%_
                                                   _%$%tl121648122022%_
                                                   _%$%e121649122025%_
                                                   _%$%hd121650122029%_
                                                   _%$%tl121651122032%_
                                                   _%$%e121652122035%_
                                                   _%$%hd121653122039%_
                                                   _%$%tl121654122042%_
                                                   _%$%e121655122045%_
                                                   _%$%hd121656122049%_
                                                   _%$%tl121657122052%_
                                                   _%$%e121658122055%_
                                                   _%$%hd121659122059%_
                                                   _%$%tl121660122062%_
                                                   _%$%e121661122065%_
                                                   _%$%hd121662122069%_
                                                   _%$%tl121663122072%_
                                                   _%__splice154598154599%_
                                                   _%$%target121664122075%_
                                                   _%$%tl121666122078%_)
                                                  (_%__match154678154679%_
                                                   _%$%e121646122015%_
                                                   _%$%hd121647122019%_
                                                   _%$%tl121648122022%_
                                                   _%$%e121649122025%_
                                                   _%$%hd121650122029%_
                                                   _%$%tl121651122032%_
                                                   _%$%e121652122035%_
                                                   _%$%hd121653122039%_
                                                   _%$%tl121654122042%_))))
                                          (_%__match154678154679%_
                                           _%$%e121646122015%_
                                           _%$%hd121647122019%_
                                           _%$%tl121648122022%_
                                           _%$%e121649122025%_
                                           _%$%hd121650122029%_
                                           _%$%tl121651122032%_
                                           _%$%e121652122035%_
                                           _%$%hd121653122039%_
                                           _%$%tl121654122042%_))
                                      (_%__match154678154679%_
                                       _%$%e121646122015%_
                                       _%$%hd121647122019%_
                                       _%$%tl121648122022%_
                                       _%$%e121649122025%_
                                       _%$%hd121650122029%_
                                       _%$%tl121651122032%_
                                       _%$%e121652122035%_
                                       _%$%hd121653122039%_
                                       _%$%tl121654122042%_))
                                  (_%__match154678154679%_
                                   _%$%e121646122015%_
                                   _%$%hd121647122019%_
                                   _%$%tl121648122022%_
                                   _%$%e121649122025%_
                                   _%$%hd121650122029%_
                                   _%$%tl121651122032%_
                                   _%$%e121652122035%_
                                   _%$%hd121653122039%_
                                   _%$%tl121654122042%_))))
                          (_%__match154678154679%_
                           _%$%e121646122015%_
                           _%$%hd121647122019%_
                           _%$%tl121648122022%_
                           _%$%e121649122025%_
                           _%$%hd121650122029%_
                           _%$%tl121651122032%_
                           _%$%e121652122035%_
                           _%$%hd121653122039%_
                           _%$%tl121654122042%_))
                      (_%__match154678154679%_
                       _%$%e121646122015%_
                       _%$%hd121647122019%_
                       _%$%tl121648122022%_
                       _%$%e121649122025%_
                       _%$%hd121650122029%_
                       _%$%tl121651122032%_
                       _%$%e121652122035%_
                       _%$%hd121653122039%_
                       _%$%tl121654122042%_))
                  (_%__match154678154679%_
                   _%$%e121646122015%_
                   _%$%hd121647122019%_
                   _%$%tl121648122022%_
                   _%$%e121649122025%_
                   _%$%hd121650122029%_
                   _%$%tl121651122032%_
                   _%$%e121652122035%_
                   _%$%hd121653122039%_
                   _%$%tl121654122042%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__match154678154679%_
                                                   _%$%e121646122015%_
                                                   _%$%hd121647122019%_
                                                   _%$%tl121648122022%_
                                                   _%$%e121649122025%_
                                                   _%$%hd121650122029%_
                                                   _%$%tl121651122032%_
                                                   _%$%e121652122035%_
                                                   _%$%hd121653122039%_
                                                   _%$%tl121654122042%_))))
                                          (_%__match154678154679%_
                                           _%$%e121646122015%_
                                           _%$%hd121647122019%_
                                           _%$%tl121648122022%_
                                           _%$%e121649122025%_
                                           _%$%hd121650122029%_
                                           _%$%tl121651122032%_
                                           _%$%e121652122035%_
                                           _%$%hd121653122039%_
                                           _%$%tl121654122042%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g121641121726%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g121641121726%_)))))
                  (let () (declare (not safe)) (_%$%g121641121726%_))))))))
    (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#expand-with-quantified-call-contract|
      (lambda (_%stx121492%_)
        (let* ((_%$%g121495121513%_
                (lambda (_%$%g121496121509%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g121496121509%_)))
               (_%$%g121494121632%_
                (lambda (_%$%g121496121517%_)
                  (if (gx#stx-pair? _%$%g121496121517%_)
                      (let ((_%$%e121499121520%_
                             (gx#syntax-e _%$%g121496121517%_)))
                        (let ((_%$%hd121500121524%_
                               (##car _%$%e121499121520%_))
                              (_%$%tl121501121527%_
                               (##cdr _%$%e121499121520%_)))
                          (if (gx#stx-pair? _%$%tl121501121527%_)
                              (let ((_%$%e121502121530%_
                                     (gx#syntax-e _%$%tl121501121527%_)))
                                (let ((_%$%hd121503121534%_
                                       (##car _%$%e121502121530%_))
                                      (_%$%tl121504121537%_
                                       (##cdr _%$%e121502121530%_)))
                                  (if (gx#stx-pair? _%$%tl121504121537%_)
                                      (let ((_%$%e121505121540%_
                                             (gx#syntax-e
                                              _%$%tl121504121537%_)))
                                        (let ((_%$%hd121506121544%_
                                               (##car _%$%e121505121540%_))
                                              (_%$%tl121507121547%_
                                               (##cdr _%$%e121505121540%_)))
                                          (if (gx#stx-null?
                                               _%$%tl121507121547%_)
                                              (let* ((_%$%g121568121583%_
                                                      (lambda (_%$%g121569121579%_)
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%$%g121569121579%_)))
                                                     (_%$%g121567121628%_
                                                      (lambda (_%$%g121569121587%_)
                                                        (if (gx#stx-pair?
                                                             _%$%g121569121587%_)
                                                            (let ((_%$%e121572121590%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%g121569121587%_)))
                      (let ((_%$%hd121573121594%_ (##car _%$%e121572121590%_))
                            (_%$%tl121574121597%_ (##cdr _%$%e121572121590%_)))
                        (if (gx#stx-pair? _%$%tl121574121597%_)
                            (let ((_%$%e121575121600%_
                                   (gx#syntax-e _%$%tl121574121597%_)))
                              (let ((_%$%hd121576121604%_
                                     (##car _%$%e121575121600%_))
                                    (_%$%tl121577121607%_
                                     (##cdr _%$%e121575121600%_)))
                                (if (gx#stx-null? _%$%tl121577121607%_)
                                    (cons (gx#datum->syntax '#f 'using)
                                          (cons _%$%hd121573121594%_
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'with-template-inputs)
                                                            (cons _%$%hd121576121604%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%hd121506121544%_ '())))
              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g121568121583%_
                                       _%$%g121569121587%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g121568121583%_ _%$%g121569121587%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g121568121583%_ _%$%g121569121587%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (__tmp159945
                                                      (list (let ()
                                                              (declare
                                                                (not safe))
                                                              (|gerbil/core/contract~Interface[1]#make-procedure-contract__1|
                                                               _%stx121492%_
                                                               _%$%hd121503121534%_
                                                               '#t
                                                               'dispatch))
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (|gerbil/core/contract~Interface[1]#template-input-relations|
                                                               _%$%hd121503121534%_)))))
                                                (declare (not safe))
                                                (_%$%g121567121628%_
                                                 __tmp159945))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g121495121513%_
                                                 _%$%g121496121517%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g121495121513%_
                                         _%$%g121496121517%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g121495121513%_ _%$%g121496121517%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g121495121513%_ _%$%g121496121517%_))))))
          (declare (not safe))
          (_%$%g121494121632%_ _%stx121492%_))))
    (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#expand-with-procedure-contract|
      (lambda (_%stx120989%_)
        (let* ((_%__stx154737154739%_ _%stx120989%_)
               (_%$%g120994121058%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx154737154739%_))))
          (let ((_%__kont154740154741%_
                 (lambda (_%$%g120996121395%_ _%$%g120997121397%_)
                   (let* ((_%$%g121416121431%_
                           (lambda (_%$%g121417121427%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g121417121427%_)))
                          (_%$%g121415121484%_
                           (lambda (_%$%g121417121435%_)
                             (if (gx#stx-pair? _%$%g121417121435%_)
                                 (let ((_%$%e121420121438%_
                                        (gx#syntax-e _%$%g121417121435%_)))
                                   (let ((_%$%hd121421121442%_
                                          (##car _%$%e121420121438%_))
                                         (_%$%tl121422121445%_
                                          (##cdr _%$%e121420121438%_)))
                                     (if (gx#stx-pair? _%$%tl121422121445%_)
                                         (let ((_%$%e121423121448%_
                                                (gx#syntax-e
                                                 _%$%tl121422121445%_)))
                                           (let ((_%$%hd121424121452%_
                                                  (##car _%$%e121423121448%_))
                                                 (_%$%tl121425121455%_
                                                  (##cdr _%$%e121423121448%_)))
                                             (if (gx#stx-null?
                                                  _%$%tl121425121455%_)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'using)
                                                       (cons _%$%hd121421121442%_
                                                             (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  'with-formal-bindings)
                                 (cons _%$%g120997121397%_
                                       (cons 'quantified:
                                             (cons (cons (gx#datum->syntax
                                                          '#f
                                                          'assume-template-inputs)
                                                         (cons _%$%hd121424121452%_
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    'let)
                                   (cons '()
                                         (foldr (lambda (_%$%g121475121478%_
                                                         _%$%g121476121481%_)
                                                  (cons _%$%g121475121478%_
                                                        _%$%g121476121481%_))
                                                '()
                                                _%$%g120996121395%_)))
                             '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '()))))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g121416121431%_
                                                    _%$%g121417121435%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g121416121431%_
                                            _%$%g121417121435%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g121416121431%_
                                    _%$%g121417121435%_)))))
                          (__tmp159946
                           (list (let ()
                                   (declare (not safe))
                                   (|gerbil/core/contract~Interface[1]#make-procedure-contract__1|
                                    _%stx120989%_
                                    _%$%g120997121397%_
                                    '#f
                                    'unchecked))
                                 (let ()
                                   (declare (not safe))
                                   (|gerbil/core/contract~Interface[1]#template-input-relations|
                                    _%$%g120997121397%_)))))
                     (declare (not safe))
                     (_%$%g121415121484%_ __tmp159946))))
                (_%__kont154744154745%_
                 (lambda (_%$%g121016121237%_ _%$%g121017121239%_)
                   (let* ((_%$%g121258121273%_
                           (lambda (_%$%g121259121269%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g121259121269%_)))
                          (_%$%g121257121326%_
                           (lambda (_%$%g121259121277%_)
                             (if (gx#stx-pair? _%$%g121259121277%_)
                                 (let ((_%$%e121262121280%_
                                        (gx#syntax-e _%$%g121259121277%_)))
                                   (let ((_%$%hd121263121284%_
                                          (##car _%$%e121262121280%_))
                                         (_%$%tl121264121287%_
                                          (##cdr _%$%e121262121280%_)))
                                     (if (gx#stx-pair? _%$%tl121264121287%_)
                                         (let ((_%$%e121265121290%_
                                                (gx#syntax-e
                                                 _%$%tl121264121287%_)))
                                           (let ((_%$%hd121266121294%_
                                                  (##car _%$%e121265121290%_))
                                                 (_%$%tl121267121297%_
                                                  (##cdr _%$%e121265121290%_)))
                                             (if (gx#stx-null?
                                                  _%$%tl121267121297%_)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'using)
                                                       (cons _%$%hd121263121284%_
                                                             (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  'with-template-inputs)
                                 (cons _%$%hd121266121294%_
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'with-formal-bindings)
                                                   (cons _%$%g121017121239%_
                                                         (cons 'quantified:
                                                               (foldr (lambda (_%$%g121317121320%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                       _%$%g121318121323%_)
                                (cons _%$%g121317121320%_ _%$%g121318121323%_))
                              '()
                              _%$%g121016121237%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             '())))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g121258121273%_
                                                    _%$%g121259121277%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g121258121273%_
                                            _%$%g121259121277%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g121258121273%_
                                    _%$%g121259121277%_)))))
                          (__tmp159947
                           (list (let ()
                                   (declare (not safe))
                                   (|gerbil/core/contract~Interface[1]#make-procedure-contract__1|
                                    _%stx120989%_
                                    _%$%g121017121239%_
                                    '#t
                                    '#t))
                                 (let ()
                                   (declare (not safe))
                                   (|gerbil/core/contract~Interface[1]#template-input-relations|
                                    _%$%g121017121239%_)))))
                     (declare (not safe))
                     (_%$%g121257121326%_ __tmp159947))))
                (_%__kont154748154749%_
                 (lambda (_%$%g121036121113%_ _%$%g121037121115%_)
                   (let* ((_%$%g121133121141%_
                           (lambda (_%$%g121134121137%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g121134121137%_)))
                          (_%$%g121132121168%_
                           (lambda (_%$%g121134121145%_)
                             (cons (gx#datum->syntax '#f 'using)
                                   (cons _%$%g121134121145%_
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'with-formal-bindings)
                                                     (cons _%$%g121037121115%_
                                                           (cons '#f
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (foldr (lambda (_%$%g121159121162%_
                                         _%$%g121160121165%_)
                                  (cons _%$%g121159121162%_
                                        _%$%g121160121165%_))
                                '()
                                _%$%g121036121113%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '())))))
                          (__tmp159948
                           (let ()
                             (declare (not safe))
                             (|gerbil/core/contract~Interface[1]#make-procedure-contract__0|
                              _%stx120989%_
                              _%$%g121037121115%_
                              '#t))))
                     (declare (not safe))
                     (_%$%g121132121168%_ __tmp159948)))))
            (let* ((_%__match154832154833%_
                    (lambda (_%$%e121038121065%_
                             _%$%hd121039121069%_
                             _%$%tl121040121072%_
                             _%$%e121041121075%_
                             _%$%hd121042121079%_
                             _%$%tl121043121082%_
                             _%__splice154750154751%_
                             _%$%target121044121085%_
                             _%$%tl121046121088%_)
                      (letrec ((_%$%loop121047121091%_
                                (lambda (_%$%hd121045121095%_
                                         _%$%body121051121098%_)
                                  (if (gx#stx-pair? _%$%hd121045121095%_)
                                      (let ((_%$%e121048121100%_
                                             (gx#syntax-e
                                              _%$%hd121045121095%_)))
                                        (let ((_%$%lp-tl121050121107%_
                                               (##cdr _%$%e121048121100%_))
                                              (_%$%lp-hd121049121104%_
                                               (##car _%$%e121048121100%_)))
                                          (let ((__tmp159949
                                                 (cons _%$%lp-hd121049121104%_
                                                       _%$%body121051121098%_)))
                                            (declare (not safe))
                                            (_%$%loop121047121091%_
                                             _%$%lp-tl121050121107%_
                                             __tmp159949))))
                                      (let ((_%$%body121052121110%_
                                             (reverse _%$%body121051121098%_)))
                                        (_%__kont154748154749%_
                                         _%$%body121052121110%_
                                         _%$%hd121042121079%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop121047121091%_
                           _%$%target121044121085%_
                           '())))))
                   (_%__match154824154825%_
                    (lambda (_%$%e121038121065%_
                             _%$%hd121039121069%_
                             _%$%tl121040121072%_
                             _%$%e121041121075%_
                             _%$%hd121042121079%_
                             _%$%tl121043121082%_)
                      (if (gx#stx-pair/null? _%$%tl121043121082%_)
                          (let ((_%__splice154750154751%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl121043121082%_
                                  '0)))
                            (let ((_%$%tl121046121088%_
                                   (##vector-ref _%__splice154750154751%_ '1))
                                  (_%$%target121044121085%_
                                   (##vector-ref _%__splice154750154751%_ '0)))
                              (if (gx#stx-null? _%$%tl121046121088%_)
                                  (_%__match154832154833%_
                                   _%$%e121038121065%_
                                   _%$%hd121039121069%_
                                   _%$%tl121040121072%_
                                   _%$%e121041121075%_
                                   _%$%hd121042121079%_
                                   _%$%tl121043121082%_
                                   _%__splice154750154751%_
                                   _%$%target121044121085%_
                                   _%$%tl121046121088%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g120994121058%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g120994121058%_)))))
                   (_%__match154812154813%_
                    (lambda (_%$%e121018121179%_
                             _%$%hd121019121183%_
                             _%$%tl121020121186%_
                             _%$%e121021121189%_
                             _%$%hd121022121193%_
                             _%$%tl121023121196%_
                             _%$%e121024121199%_
                             _%$%hd121025121203%_
                             _%$%tl121026121206%_
                             _%__splice154746154747%_
                             _%$%target121027121209%_
                             _%$%tl121029121212%_)
                      (letrec ((_%$%loop121030121215%_
                                (lambda (_%$%hd121028121219%_
                                         _%$%body121034121222%_)
                                  (if (gx#stx-pair? _%$%hd121028121219%_)
                                      (let ((_%$%e121031121224%_
                                             (gx#syntax-e
                                              _%$%hd121028121219%_)))
                                        (let ((_%$%lp-tl121033121231%_
                                               (##cdr _%$%e121031121224%_))
                                              (_%$%lp-hd121032121228%_
                                               (##car _%$%e121031121224%_)))
                                          (let ((__tmp159950
                                                 (cons _%$%lp-hd121032121228%_
                                                       _%$%body121034121222%_)))
                                            (declare (not safe))
                                            (_%$%loop121030121215%_
                                             _%$%lp-tl121033121231%_
                                             __tmp159950))))
                                      (let ((_%$%body121035121234%_
                                             (reverse _%$%body121034121222%_)))
                                        (_%__kont154744154745%_
                                         _%$%body121035121234%_
                                         _%$%hd121025121203%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop121030121215%_
                           _%$%target121027121209%_
                           '())))))
                   (_%__match154796154797%_
                    (lambda (_%$%e121018121179%_
                             _%$%hd121019121183%_
                             _%$%tl121020121186%_
                             _%$%e121021121189%_
                             _%$%hd121022121193%_
                             _%$%tl121023121196%_)
                      (if (gx#free-identifier=?
                           |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g159951_|
                           _%$%hd121022121193%_)
                          (if (gx#stx-pair? _%$%tl121023121196%_)
                              (let ((_%$%e121024121199%_
                                     (gx#syntax-e _%$%tl121023121196%_)))
                                (let ((_%$%tl121026121206%_
                                       (##cdr _%$%e121024121199%_))
                                      (_%$%hd121025121203%_
                                       (##car _%$%e121024121199%_)))
                                  (if (gx#stx-pair/null? _%$%tl121026121206%_)
                                      (let ((_%__splice154746154747%_
                                             (gx#syntax-split-splice->vector
                                              _%$%tl121026121206%_
                                              '0)))
                                        (let ((_%$%tl121029121212%_
                                               (##vector-ref
                                                _%__splice154746154747%_
                                                '1))
                                              (_%$%target121027121209%_
                                               (##vector-ref
                                                _%__splice154746154747%_
                                                '0)))
                                          (if (gx#stx-null?
                                               _%$%tl121029121212%_)
                                              (_%__match154812154813%_
                                               _%$%e121018121179%_
                                               _%$%hd121019121183%_
                                               _%$%tl121020121186%_
                                               _%$%e121021121189%_
                                               _%$%hd121022121193%_
                                               _%$%tl121023121196%_
                                               _%$%e121024121199%_
                                               _%$%hd121025121203%_
                                               _%$%tl121026121206%_
                                               _%__splice154746154747%_
                                               _%$%target121027121209%_
                                               _%$%tl121029121212%_)
                                              (_%__match154824154825%_
                                               _%$%e121018121179%_
                                               _%$%hd121019121183%_
                                               _%$%tl121020121186%_
                                               _%$%e121021121189%_
                                               _%$%hd121022121193%_
                                               _%$%tl121023121196%_))))
                                      (_%__match154824154825%_
                                       _%$%e121018121179%_
                                       _%$%hd121019121183%_
                                       _%$%tl121020121186%_
                                       _%$%e121021121189%_
                                       _%$%hd121022121193%_
                                       _%$%tl121023121196%_))))
                              (_%__match154824154825%_
                               _%$%e121018121179%_
                               _%$%hd121019121183%_
                               _%$%tl121020121186%_
                               _%$%e121021121189%_
                               _%$%hd121022121193%_
                               _%$%tl121023121196%_))
                          (_%__match154824154825%_
                           _%$%e121018121179%_
                           _%$%hd121019121183%_
                           _%$%tl121020121186%_
                           _%$%e121021121189%_
                           _%$%hd121022121193%_
                           _%$%tl121023121196%_))))
                   (_%__match154782154783%_
                    (lambda (_%$%e120998121337%_
                             _%$%hd120999121341%_
                             _%$%tl121000121344%_
                             _%$%e121001121347%_
                             _%$%hd121002121351%_
                             _%$%tl121003121354%_
                             _%$%e121004121357%_
                             _%$%hd121005121361%_
                             _%$%tl121006121364%_
                             _%__splice154742154743%_
                             _%$%target121007121367%_
                             _%$%tl121009121370%_)
                      (letrec ((_%$%loop121010121373%_
                                (lambda (_%$%hd121008121377%_
                                         _%$%body121014121380%_)
                                  (if (gx#stx-pair? _%$%hd121008121377%_)
                                      (let ((_%$%e121011121382%_
                                             (gx#syntax-e
                                              _%$%hd121008121377%_)))
                                        (let ((_%$%lp-tl121013121389%_
                                               (##cdr _%$%e121011121382%_))
                                              (_%$%lp-hd121012121386%_
                                               (##car _%$%e121011121382%_)))
                                          (let ((__tmp159952
                                                 (cons _%$%lp-hd121012121386%_
                                                       _%$%body121014121380%_)))
                                            (declare (not safe))
                                            (_%$%loop121010121373%_
                                             _%$%lp-tl121013121389%_
                                             __tmp159952))))
                                      (let ((_%$%body121015121392%_
                                             (reverse _%$%body121014121380%_)))
                                        (_%__kont154740154741%_
                                         _%$%body121015121392%_
                                         _%$%hd121005121361%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop121010121373%_
                           _%$%target121007121367%_
                           '()))))))
              (if (gx#stx-pair? _%__stx154737154739%_)
                  (let ((_%$%e120998121337%_
                         (gx#syntax-e _%__stx154737154739%_)))
                    (let ((_%$%tl121000121344%_ (##cdr _%$%e120998121337%_))
                          (_%$%hd120999121341%_ (##car _%$%e120998121337%_)))
                      (if (gx#stx-pair? _%$%tl121000121344%_)
                          (let ((_%$%e121001121347%_
                                 (gx#syntax-e _%$%tl121000121344%_)))
                            (let ((_%$%tl121003121354%_
                                   (##cdr _%$%e121001121347%_))
                                  (_%$%hd121002121351%_
                                   (##car _%$%e121001121347%_)))
                              (if (gx#identifier? _%$%hd121002121351%_)
                                  (if (gx#free-identifier=?
                                       |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g159953_|
                                       _%$%hd121002121351%_)
                                      (if (gx#stx-pair? _%$%tl121003121354%_)
                                          (let ((_%$%e121004121357%_
                                                 (gx#syntax-e
                                                  _%$%tl121003121354%_)))
                                            (let ((_%$%tl121006121364%_
                                                   (##cdr _%$%e121004121357%_))
                                                  (_%$%hd121005121361%_
                                                   (##car _%$%e121004121357%_)))
                                              (if (gx#stx-pair/null?
                                                   _%$%tl121006121364%_)
                                                  (let ((_%__splice154742154743%_
                                                         (gx#syntax-split-splice->vector
                                                          _%$%tl121006121364%_
                                                          '0)))
                                                    (let ((_%$%tl121009121370%_
                                                           (##vector-ref
                                                            _%__splice154742154743%_
                                                            '1))
                                                          (_%$%target121007121367%_
                                                           (##vector-ref
                                                            _%__splice154742154743%_
                                                            '0)))
                                                      (if (gx#stx-null?
                                                           _%$%tl121009121370%_)
                                                          (_%__match154782154783%_
                                                           _%$%e120998121337%_
                                                           _%$%hd120999121341%_
                                                           _%$%tl121000121344%_
                                                           _%$%e121001121347%_
                                                           _%$%hd121002121351%_
                                                           _%$%tl121003121354%_
                                                           _%$%e121004121357%_
                                                           _%$%hd121005121361%_
                                                           _%$%tl121006121364%_
                                                           _%__splice154742154743%_
                                                           _%$%target121007121367%_
                                                           _%$%tl121009121370%_)
                                                          (_%__match154824154825%_
                                                           _%$%e120998121337%_
                                                           _%$%hd120999121341%_
                                                           _%$%tl121000121344%_
                                                           _%$%e121001121347%_
                                                           _%$%hd121002121351%_
                                                           _%$%tl121003121354%_))))
                                                  (_%__match154824154825%_
                                                   _%$%e120998121337%_
                                                   _%$%hd120999121341%_
                                                   _%$%tl121000121344%_
                                                   _%$%e121001121347%_
                                                   _%$%hd121002121351%_
                                                   _%$%tl121003121354%_))))
                                          (_%__match154824154825%_
                                           _%$%e120998121337%_
                                           _%$%hd120999121341%_
                                           _%$%tl121000121344%_
                                           _%$%e121001121347%_
                                           _%$%hd121002121351%_
                                           _%$%tl121003121354%_))
                                      (_%__match154796154797%_
                                       _%$%e120998121337%_
                                       _%$%hd120999121341%_
                                       _%$%tl121000121344%_
                                       _%$%e121001121347%_
                                       _%$%hd121002121351%_
                                       _%$%tl121003121354%_))
                                  (_%__match154824154825%_
                                   _%$%e120998121337%_
                                   _%$%hd120999121341%_
                                   _%$%tl121000121344%_
                                   _%$%e121001121347%_
                                   _%$%hd121002121351%_
                                   _%$%tl121003121354%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g120994121058%_)))))
                  (let () (declare (not safe)) (_%$%g120994121058%_))))))))
    (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#expand-with-procedure-unchecked-contract|
      (lambda (_%stx120843%_)
        (let* ((_%$%g120846120870%_
                (lambda (_%$%g120847120866%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g120847120866%_)))
               (_%$%g120845120985%_
                (lambda (_%$%g120847120874%_)
                  (if (gx#stx-pair? _%$%g120847120874%_)
                      (let ((_%$%e120850120877%_
                             (gx#syntax-e _%$%g120847120874%_)))
                        (let ((_%$%hd120851120881%_
                               (##car _%$%e120850120877%_))
                              (_%$%tl120852120884%_
                               (##cdr _%$%e120850120877%_)))
                          (if (gx#stx-pair? _%$%tl120852120884%_)
                              (let ((_%$%e120853120887%_
                                     (gx#syntax-e _%$%tl120852120884%_)))
                                (let ((_%$%hd120854120891%_
                                       (##car _%$%e120853120887%_))
                                      (_%$%tl120855120894%_
                                       (##cdr _%$%e120853120887%_)))
                                  (if (gx#stx-pair/null? _%$%tl120855120894%_)
                                      (let ((_g159954_
                                             (gx#syntax-split-splice
                                              _%$%tl120855120894%_
                                              '0)))
                                        (begin
                                          (let ((_g159955_
                                                 (if (##values? _g159954_)
                                                     (##values-length
                                                      _g159954_)
                                                     1)))
                                            (if (not (##fx= _g159955_ 2))
                                                (error "Context expects 2 values"
                                                       _g159955_)))
                                          (let ((_%$%target120856120897%_
                                                 (##values-ref _g159954_ 0))
                                                (_%$%tl120858120900%_
                                                 (##values-ref _g159954_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl120858120900%_)
                                                (letrec ((_%$%loop120859120903%_
                                                          (lambda (_%$%hd120857120907%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%body120863120910%_)
                    (if (gx#stx-pair? _%$%hd120857120907%_)
                        (let ((_%$%e120860120912%_
                               (gx#syntax-e _%$%hd120857120907%_)))
                          (let ((_%$%lp-hd120861120916%_
                                 (##car _%$%e120860120912%_))
                                (_%$%lp-tl120862120919%_
                                 (##cdr _%$%e120860120912%_)))
                            (let ((__tmp159956
                                   (cons _%$%lp-hd120861120916%_
                                         _%$%body120863120910%_)))
                              (declare (not safe))
                              (_%$%loop120859120903%_
                               _%$%lp-tl120862120919%_
                               __tmp159956))))
                        (let* ((_%$%body120864120922%_
                                (reverse _%$%body120863120910%_))
                               (_%$%g120946120954%_
                                (lambda (_%$%g120947120950%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g120947120950%_)))
                               (_%$%g120945120981%_
                                (lambda (_%$%g120947120958%_)
                                  (cons (gx#datum->syntax '#f 'using)
                                        (cons _%$%g120947120958%_
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'with-formal-bindings)
                                                          (cons _%$%hd120854120891%_
                                                                (cons '#f
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (foldr (lambda (_%$%g120972120975%_
                                              _%$%g120973120978%_)
                                       (cons _%$%g120972120975%_
                                             _%$%g120973120978%_))
                                     '()
                                     _%$%body120864120922%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())))))
                               (__tmp159957
                                (let ()
                                  (declare (not safe))
                                  (|gerbil/core/contract~Interface[1]#make-procedure-contract__0|
                                   _%stx120843%_
                                   _%$%hd120854120891%_
                                   '#f))))
                          (declare (not safe))
                          (_%$%g120945120981%_ __tmp159957))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop120859120903%_
                                                     _%$%target120856120897%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g120846120870%_
                                                   _%$%g120847120874%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g120846120870%_
                                         _%$%g120847120874%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g120846120870%_ _%$%g120847120874%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g120846120870%_ _%$%g120847120874%_))))))
          (declare (not safe))
          (_%$%g120845120985%_ _%stx120843%_))))))
