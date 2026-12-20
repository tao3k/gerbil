(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g159868_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g159882_|
    (##structure
     gx#syntax-quote::t
     ':-
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g159926_|
    (##structure
     gx#syntax-quote::t
     '@method
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g159938_|
    (##structure
     gx#syntax-quote::t
     ':-
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g159940_|
    (##structure
     gx#syntax-quote::t
     ':=
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g159941_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g159942_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g159944_|
    (##structure
     gx#syntax-quote::t
     ':=
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g159945_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g159959_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gerbil/core/contract~TypedDefinitions~TypedMOP[:0:]#with-method-result|
      (lambda (_%stx127576%_)
        (let* ((_%$%g127579127597%_
                (lambda (_%$%g127580127593%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g127580127593%_)))
               (_%$%g127578127699%_
                (lambda (_%$%g127580127601%_)
                  (if (gx#stx-pair? _%$%g127580127601%_)
                      (let ((_%$%e127583127604%_
                             (gx#syntax-e _%$%g127580127601%_)))
                        (let ((_%$%hd127584127608%_
                               (##car _%$%e127583127604%_))
                              (_%$%tl127585127611%_
                               (##cdr _%$%e127583127604%_)))
                          (if (gx#stx-pair? _%$%tl127585127611%_)
                              (let ((_%$%e127586127614%_
                                     (gx#syntax-e _%$%tl127585127611%_)))
                                (let ((_%$%hd127587127618%_
                                       (##car _%$%e127586127614%_))
                                      (_%$%tl127588127621%_
                                       (##cdr _%$%e127586127614%_)))
                                  (if (gx#stx-pair? _%$%tl127588127621%_)
                                      (let ((_%$%e127589127624%_
                                             (gx#syntax-e
                                              _%$%tl127588127621%_)))
                                        (let ((_%$%hd127590127628%_
                                               (##car _%$%e127589127624%_))
                                              (_%$%tl127591127631%_
                                               (##cdr _%$%e127589127624%_)))
                                          (if (gx#stx-null?
                                               _%$%tl127591127631%_)
                                              (let* ((_%type127653%_
                                                      (gx#runtime-binding-type
                                                       (gx#resolve-identifier
                                                        _%$%hd127587127618%_)))
                                                     (_%signature127656%_
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (class-instance?
                                                             gerbil/core/contract~TypeInfo#quantified-type-info::t
                                                             _%type127653%_))
                                                          (let ((__obj157618
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%type127653%_))
                    (if (##structure-direct-instance-of?
                         __obj157618
                         'gerbil/core/contract~TypeInfo#quantified-type-info::t)
                        (##unchecked-structure-ref __obj157618 '2 '#f '#f)
                        (unchecked-slot-ref __obj157618 'signature)))
                  _%type127653%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%result127659%_
                                                      (##structure-ref
                                                       (car (let ((__obj157619
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%signature127656%_))
                      (if (##structure-direct-instance-of?
                           __obj157619
                           'gerbil/core/contract~TypeInfo#lambda-type-info::t)
                          (##unchecked-structure-ref __obj157619 '1 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#lambda-type-info::t
                           __obj157619
                           'arms))))
               '2
               gerbil/core/contract~TypeInfo#procedure-arm-info::t
               '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%g127664127672%_
                                                      (lambda (_%$%g127665127668%_)
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%$%g127665127668%_)))
                                                     (_%$%g127663127695%_
                                                      (lambda (_%$%g127665127676%_)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'return-contract)
                                                              (cons _%$%hd127590127628%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$%g127665127676%_ '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%$%g127663127695%_
                                                 _%result127659%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g127579127597%_
                                                 _%$%g127580127601%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g127579127597%_
                                         _%$%g127580127601%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g127579127597%_ _%$%g127580127601%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g127579127597%_ _%$%g127580127601%_))))))
          (declare (not safe))
          (_%$%g127578127699%_ _%stx127576%_))))
    (define |gerbil/core/contract~TypedDefinitions~TypedMOP[:0:]#defmethod/c|
      (lambda (_%stx127703%_)
        (letrec ((_%interface-declaration?127706%_
                  (lambda (_%body131670%_)
                    (let* ((_%__stx155672155674%_ _%body131670%_)
                           (_%$%g131676131699%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx155672155674%_))))
                      (let ((_%__kont155675155676%_
                             (lambda (_%$%g131678131797%_) '#t))
                            (_%__kont155677155678%_
                             (lambda (_%$%g131686131748%_ _%$%g131687131750%_)
                               (let ()
                                 (declare (not safe))
                                 (_%interface-declaration?127706%_
                                  _%$%g131686131748%_))))
                            (_%__kont155679155680%_ (lambda () '#f))
                            (_%__kont155681155682%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"illegal method definition attributes"
                                _%stx127703%_
                                _%body131670%_))))
                        (let* ((_%$%g131674131721%_
                                (lambda ()
                                  (if (gx#stx-null? _%__stx155672155674%_)
                                      (_%__kont155679155680%_)
                                      (_%__kont155681155682%_))))
                               (_%__match155713155714%_
                                (lambda (_%$%e131688131728%_
                                         _%$%hd131689131732%_
                                         _%$%tl131690131735%_
                                         _%$%e131691131738%_
                                         _%$%hd131692131742%_
                                         _%$%tl131693131745%_)
                                  (let ((_%$%g131686131748%_
                                         _%$%tl131693131745%_)
                                        (_%$%g131687131750%_
                                         _%$%hd131689131732%_))
                                    (if (gx#stx-keyword? _%$%g131687131750%_)
                                        (_%__kont155677155678%_
                                         _%$%g131686131748%_
                                         _%$%g131687131750%_)
                                        (_%__kont155681155682%_)))))
                               (_%__match155707155708%_
                                (lambda (_%$%e131688131728%_
                                         _%$%hd131689131732%_
                                         _%$%tl131690131735%_)
                                  (if (gx#stx-pair? _%$%tl131690131735%_)
                                      (let ((_%$%e131691131738%_
                                             (gx#syntax-e
                                              _%$%tl131690131735%_)))
                                        (let ((_%$%tl131693131745%_
                                               (##cdr _%$%e131691131738%_))
                                              (_%$%hd131692131742%_
                                               (##car _%$%e131691131738%_)))
                                          (_%__match155713155714%_
                                           _%$%e131688131728%_
                                           _%$%hd131689131732%_
                                           _%$%tl131690131735%_
                                           _%$%e131691131738%_
                                           _%$%hd131692131742%_
                                           _%$%tl131693131745%_)))
                                      (_%__kont155681155682%_)))))
                          (if (gx#stx-pair? _%__stx155672155674%_)
                              (let ((_%$%e131679131773%_
                                     (gx#syntax-e _%__stx155672155674%_)))
                                (let ((_%$%tl131681131780%_
                                       (##cdr _%$%e131679131773%_))
                                      (_%$%hd131680131777%_
                                       (##car _%$%e131679131773%_)))
                                  (if (gx#stx-datum? _%$%hd131680131777%_)
                                      (let ((_%$%e131682131783%_
                                             (gx#stx-e _%$%hd131680131777%_)))
                                        (if (equal? _%$%e131682131783%_
                                                    'interface:)
                                            (if (gx#stx-pair?
                                                 _%$%tl131681131780%_)
                                                (let ((_%$%e131683131787%_
                                                       (gx#syntax-e
                                                        _%$%tl131681131780%_)))
                                                  (let ((_%$%tl131685131794%_
                                                         (##cdr _%$%e131683131787%_))
                                                        (_%$%hd131684131791%_
                                                         (##car _%$%e131683131787%_)))
                                                    (_%__kont155675155676%_
                                                     _%$%tl131685131794%_)))
                                                (_%__kont155681155682%_))
                                            (_%__match155707155708%_
                                             _%$%e131679131773%_
                                             _%$%hd131680131777%_
                                             _%$%tl131681131780%_)))
                                      (_%__match155707155708%_
                                       _%$%e131679131773%_
                                       _%$%hd131680131777%_
                                       _%$%tl131681131780%_))))
                              (let ()
                                (declare (not safe))
                                (_%$%g131674131721%_))))))))
                 (_%interface-declaration127708%_
                  (lambda (_%body131528%_)
                    (let _%loop131531%_ ((_%rest131534%_ _%body131528%_)
                                         (_%pre131536%_ '()))
                      (let* ((_%__stx155718155720%_ _%rest131534%_)
                             (_%$%g131539131564%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx155718155720%_))))
                        (let ((_%__kont155721155722%_
                               (lambda (_%$%g131541131642%_
                                        _%$%g131542131644%_)
                                 (if (gx#identifier? _%$%g131542131644%_)
                                     '#!void
                                     (gx#raise-syntax-error
                                      '#f
                                      '"bad interface specification"
                                      _%stx127703%_
                                      _%$%g131542131644%_))
                                 (if (let ()
                                       (declare (not safe))
                                       (_%interface-declaration?127706%_
                                        _%$%g131541131642%_))
                                     (gx#raise-syntax-error
                                      '#f
                                      '"duplicate interface declaration"
                                      _%stx127703%_)
                                     '#!void)
                                 (let* ((_%meta131658%_
                                         (gx#syntax-local-value
                                          _%$%g131542131644%_
                                          false))
                                        (_%id131661%_
                                         (if (##structure-instance-of?
                                              _%meta131658%_
                                              'gerbil/core/contract~TypeInfo#template-info::t)
                                             (##unchecked-structure-ref
                                              _%meta131658%_
                                              '8
                                              '#f
                                              '#f)
                                             _%$%g131542131644%_)))
                                   (if (let ()
                                         (declare (not safe))
                                         (gerbil/core/contract~TypeInfo#syntax-local-interface-info?__0
                                          _%id131661%_))
                                       '#!void
                                       (gx#raise-syntax-error
                                        '#f
                                        '"not defined as an interface"
                                        _%stx127703%_
                                        _%$%g131542131644%_))
                                   (cons _%id131661%_
                                         (append (reverse! _%pre131536%_)
                                                 (gx#syntax->list
                                                  _%$%g131541131642%_))))))
                              (_%__kont155723155724%_
                               (lambda (_%$%g131550131591%_
                                        _%$%g131551131593%_
                                        _%$%g131552131594%_)
                                 (let ((__tmp159838
                                        (cons _%$%g131551131593%_
                                              (cons _%$%g131552131594%_
                                                    _%pre131536%_))))
                                   (declare (not safe))
                                   (_%loop131531%_
                                    _%$%g131550131591%_
                                    __tmp159838)))))
                          (let* ((_%__match155755155756%_
                                  (lambda (_%$%e131553131571%_
                                           _%$%hd131554131575%_
                                           _%$%tl131555131578%_
                                           _%$%e131556131581%_
                                           _%$%hd131557131585%_
                                           _%$%tl131558131588%_)
                                    (let ((_%$%g131550131591%_
                                           _%$%tl131558131588%_)
                                          (_%$%g131551131593%_
                                           _%$%hd131557131585%_)
                                          (_%$%g131552131594%_
                                           _%$%hd131554131575%_))
                                      (if (gx#stx-keyword? _%$%g131552131594%_)
                                          (_%__kont155723155724%_
                                           _%$%g131550131591%_
                                           _%$%g131551131593%_
                                           _%$%g131552131594%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g131539131564%_))))))
                                 (_%__match155749155750%_
                                  (lambda (_%$%e131553131571%_
                                           _%$%hd131554131575%_
                                           _%$%tl131555131578%_)
                                    (if (gx#stx-pair? _%$%tl131555131578%_)
                                        (let ((_%$%e131556131581%_
                                               (gx#syntax-e
                                                _%$%tl131555131578%_)))
                                          (let ((_%$%tl131558131588%_
                                                 (##cdr _%$%e131556131581%_))
                                                (_%$%hd131557131585%_
                                                 (##car _%$%e131556131581%_)))
                                            (_%__match155755155756%_
                                             _%$%e131553131571%_
                                             _%$%hd131554131575%_
                                             _%$%tl131555131578%_
                                             _%$%e131556131581%_
                                             _%$%hd131557131585%_
                                             _%$%tl131558131588%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g131539131564%_))))))
                            (if (gx#stx-pair? _%__stx155718155720%_)
                                (let ((_%$%e131543131618%_
                                       (gx#syntax-e _%__stx155718155720%_)))
                                  (let ((_%$%tl131545131625%_
                                         (##cdr _%$%e131543131618%_))
                                        (_%$%hd131544131622%_
                                         (##car _%$%e131543131618%_)))
                                    (if (gx#stx-datum? _%$%hd131544131622%_)
                                        (let ((_%$%e131546131628%_
                                               (gx#stx-e
                                                _%$%hd131544131622%_)))
                                          (if (equal? _%$%e131546131628%_
                                                      'interface:)
                                              (if (gx#stx-pair?
                                                   _%$%tl131545131625%_)
                                                  (let ((_%$%e131547131632%_
                                                         (gx#syntax-e
                                                          _%$%tl131545131625%_)))
                                                    (let ((_%$%tl131549131639%_
                                                           (##cdr _%$%e131547131632%_))
                                                          (_%$%hd131548131636%_
                                                           (##car _%$%e131547131632%_)))
                                                      (_%__kont155721155722%_
                                                       _%$%tl131549131639%_
                                                       _%$%hd131548131636%_)))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g131539131564%_)))
                                              (_%__match155749155750%_
                                               _%$%e131543131618%_
                                               _%$%hd131544131622%_
                                               _%$%tl131545131625%_)))
                                        (_%__match155749155750%_
                                         _%$%e131543131618%_
                                         _%$%hd131544131622%_
                                         _%$%tl131545131625%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g131539131564%_)))))))))
                 (_%generate-interface-method127709%_
                  (lambda (_%method-id131307%_
                           _%type-id131309%_
                           _%impl131310%_
                           _%rest131311%_)
                    (let* ((_%$%g131313131341%_
                            (lambda (_%$%g131314131337%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g131314131337%_)))
                           (_%$%g131312131524%_
                            (lambda (_%$%g131314131345%_)
                              (if (gx#stx-pair? _%$%g131314131345%_)
                                  (let ((_%$%e131318131348%_
                                         (gx#syntax-e _%$%g131314131345%_)))
                                    (let ((_%$%hd131319131352%_
                                           (##car _%$%e131318131348%_))
                                          (_%$%tl131320131355%_
                                           (##cdr _%$%e131318131348%_)))
                                      (if (gx#stx-pair? _%$%hd131319131352%_)
                                          (let ((_%$%e131321131358%_
                                                 (gx#syntax-e
                                                  _%$%hd131319131352%_)))
                                            (let ((_%$%hd131322131362%_
                                                   (##car _%$%e131321131358%_))
                                                  (_%$%tl131323131365%_
                                                   (##cdr _%$%e131321131358%_)))
                                              (if (gx#stx-pair/null?
                                                   _%$%tl131323131365%_)
                                                  (let ((_g159839_
                                                         (gx#syntax-split-splice
                                                          _%$%tl131323131365%_
                                                          '0)))
                                                    (begin
                                                      (let ((_g159840_
                                                             (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _g159839_)
                         (##values-length _g159839_)
                         1)))
                (if (not (##fx= _g159840_ 2))
                    (error "Context expects 2 values" _g159840_)))
              (let ((_%$%target131324131368%_ (##values-ref _g159839_ 0))
                    (_%$%tl131326131371%_ (##values-ref _g159839_ 1)))
                (if (gx#stx-null? _%$%tl131326131371%_)
                    (letrec ((_%$%loop131327131374%_
                              (lambda (_%$%hd131325131378%_
                                       _%$%rest131331131381%_)
                                (if (gx#stx-pair? _%$%hd131325131378%_)
                                    (let ((_%$%e131328131383%_
                                           (gx#syntax-e _%$%hd131325131378%_)))
                                      (let ((_%$%lp-hd131329131387%_
                                             (##car _%$%e131328131383%_))
                                            (_%$%lp-tl131330131390%_
                                             (##cdr _%$%e131328131383%_)))
                                        (let ((__tmp159841
                                               (cons _%$%lp-hd131329131387%_
                                                     _%$%rest131331131381%_)))
                                          (declare (not safe))
                                          (_%$%loop131327131374%_
                                           _%$%lp-tl131330131390%_
                                           __tmp159841))))
                                    (let ((_%$%rest131332131393%_
                                           (reverse _%$%rest131331131381%_)))
                                      (if (gx#stx-pair? _%$%tl131320131355%_)
                                          (let ((_%$%e131333131396%_
                                                 (gx#syntax-e
                                                  _%$%tl131320131355%_)))
                                            (let ((_%$%hd131334131400%_
                                                   (##car _%$%e131333131396%_))
                                                  (_%$%tl131335131403%_
                                                   (##cdr _%$%e131333131396%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl131335131403%_)
                                                  (let* ((_%info131432%_
                                                          (gx#syntax-local-value
                                                           _%$%hd131322131362%_))
                                                         (_%method-name131435%_
                                                          (gx#stx-e
                                                           _%method-id131307%_))
                                                         (_%template?131438%_
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (class-instance?
                                                             gerbil/core/contract~TypeInfo#template-interface-info::t
                                                             _%info131432%_)))
                                                         (_%method-sig131441%_
                                                          (if _%template?131438%_
                                                              (agetq _%method-name131435%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (let ((__obj157620 _%info131432%_))
                               (if (##structure-direct-instance-of?
                                    __obj157620
                                    'gerbil/core/contract~TypeInfo#template-interface-info::t)
                                   (##unchecked-structure-ref
                                    __obj157620
                                    '19
                                    '#f
                                    '#f)
                                   (class-slot-ref
                                    gerbil/core/contract~TypeInfo#template-interface-info::t
                                    __obj157620
                                    'method-signatures))))
                      (let ()
                        (declare (not safe))
                        (gerbil/core/contract~TypeInfo#interface-info-method-signature
                         _%info131432%_
                         _%method-name131435%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if _%method-sig131441%_
                                                        '#!void
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"unknown interface method"
                                                         _%stx127703%_
                                                         _%$%hd131322131362%_
                                                         _%method-id131307%_))
                                                    (let* ((_%$%g131446131461%_
                                                            (lambda (_%$%g131447131457%_)
                                                              (gx#raise-syntax-error
                                                               '#f
                                                               '"Bad syntax; invalid match target"
                                                               _%$%g131447131457%_)))
                                                           (_%$%g131445131520%_
                                                            (lambda (_%$%g131447131465%_)
                                                              (if (gx#stx-pair?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g131447131465%_)
                          (let ((_%$%e131450131468%_
                                 (gx#syntax-e _%$%g131447131465%_)))
                            (let ((_%$%hd131451131472%_
                                   (##car _%$%e131450131468%_))
                                  (_%$%tl131452131475%_
                                   (##cdr _%$%e131450131468%_)))
                              (if (gx#stx-pair? _%$%tl131452131475%_)
                                  (let ((_%$%e131453131478%_
                                         (gx#syntax-e _%$%tl131452131475%_)))
                                    (let ((_%$%hd131454131482%_
                                           (##car _%$%e131453131478%_))
                                          (_%$%tl131455131485%_
                                           (##cdr _%$%e131453131478%_)))
                                      (if (gx#stx-null? _%$%tl131455131485%_)
                                          (cons (gx#datum->syntax
                                                 '#f
                                                 'defmethod)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             '@method~)
                                                            (cons _%$%hd131451131472%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%hd131334131400%_ '())))
              (cons _%$%hd131454131482%_
                    (foldr (lambda (_%$%g131511131514%_ _%$%g131512131517%_)
                             (cons _%$%g131511131514%_ _%$%g131512131517%_))
                           '()
                           _%$%rest131332131393%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g131446131461%_
                                             _%$%g131447131465%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g131446131461%_
                                     _%$%g131447131465%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g131446131461%_ _%$%g131447131465%_)))))
                   (__tmp159842
                    (list (let ()
                            (declare (not safe))
                            (_%generate-interface-method-name127710%_
                             _%info131432%_
                             _%method-id131307%_))
                          (let ()
                            (declare (not safe))
                            (_%generate-interface-method-implementation127711%_
                             _%type-id131309%_
                             _%method-id131307%_
                             _%impl131310%_
                             _%method-sig131441%_
                             _%info131432%_
                             _%template?131438%_)))))
              (declare (not safe))
              (_%$%g131445131520%_ __tmp159842)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g131313131341%_
                                                     _%$%g131314131345%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g131313131341%_
                                             _%$%g131314131345%_))))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop131327131374%_ _%$%target131324131368%_ '())))
                    (let ()
                      (declare (not safe))
                      (_%$%g131313131341%_ _%$%g131314131345%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g131313131341%_
                                                     _%$%g131314131345%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g131313131341%_
                                             _%$%g131314131345%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g131313131341%_
                                     _%$%g131314131345%_)))))
                           (__tmp159843
                            (list (let ()
                                    (declare (not safe))
                                    (_%interface-declaration127708%_
                                     _%rest131311%_))
                                  _%type-id131309%_)))
                      (declare (not safe))
                      (_%$%g131312131524%_ __tmp159843))))
                 (_%generate-interface-method-name127710%_
                  (lambda (_%info131303%_ _%method-id131305%_)
                    (gx#stx-identifier
                     _%method-id131305%_
                     (let ((__obj157621 _%info131303%_))
                       (if (##structure-direct-instance-of?
                            __obj157621
                            'gerbil/core/contract~TypeInfo#interface-info::t)
                           (##unchecked-structure-ref __obj157621 '5 '#f '#f)
                           (class-slot-ref
                            gerbil/core/contract~TypeInfo#interface-info::t
                            __obj157621
                            'namespace)))
                     '"::"
                     _%method-id131305%_)))
                 (_%generate-interface-method-implementation127711%_
                  (lambda (_%type-id130719%_
                           _%method-id130721%_
                           _%impl130722%_
                           _%method-sig130723%_
                           _%info130724%_
                           _%template?130725%_)
                    (let* ((_%__stx155758155760%_ _%impl130722%_)
                           (_%$%g130728130757%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx155758155760%_))))
                      (let ((_%__kont155761155762%_
                             (lambda (_%$%g130730130994%_
                                      _%$%g130731130996%_
                                      _%$%g130732130997%_
                                      _%$%g130733130998%_)
                               (let* ((_%$%g131023131035%_
                                       (lambda (_%$%g131024131031%_)
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g131024131031%_)))
                                      (_%$%g131022131295%_
                                       (lambda (_%$%g131024131039%_)
                                         (if (gx#stx-pair? _%$%g131024131039%_)
                                             (let ((_%$%e131027131042%_
                                                    (gx#syntax-e
                                                     _%$%g131024131039%_)))
                                               (let ((_%$%hd131028131046%_
                                                      (##car _%$%e131027131042%_))
                                                     (_%$%tl131029131049%_
                                                      (##cdr _%$%e131027131042%_)))
                                                 (let* ((_%$%g131068131076%_
                                                         (lambda (_%$%g131069131072%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g131069131072%_)))
                                                        (_%$%g131067131291%_
                                                         (lambda (_%$%g131069131080%_)
                                                           (let* ((_%$%g131096131104%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g131097131100%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g131097131100%_)))
                          (_%$%g131095131287%_
                           (lambda (_%$%g131097131108%_)
                             (let* ((_%$%g131124131132%_
                                     (lambda (_%$%g131125131128%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g131125131128%_)))
                                    (_%$%g131123131283%_
                                     (lambda (_%$%g131125131136%_)
                                       (let* ((_%$%g131152131169%_
                                               (lambda (_%$%g131153131165%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g131153131165%_)))
                                              (_%$%g131151131271%_
                                               (lambda (_%$%g131153131173%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g131153131173%_)
                                                     (let ((_g159844_
                                                            (gx#syntax-split-splice
                                                             _%$%g131153131173%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g159845_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g159844_)
                            (##values-length _g159844_)
                            1)))
                   (if (not (##fx= _g159845_ 2))
                       (error "Context expects 2 values" _g159845_)))
                 (let ((_%$%target131155131176%_ (##values-ref _g159844_ 0))
                       (_%$%tl131157131179%_ (##values-ref _g159844_ 1)))
                   (if (gx#stx-null? _%$%tl131157131179%_)
                       (letrec ((_%$%loop131158131182%_
                                 (lambda (_%$%hd131156131186%_
                                          _%$%body131162131189%_)
                                   (if (gx#stx-pair? _%$%hd131156131186%_)
                                       (let ((_%$%e131159131191%_
                                              (gx#syntax-e
                                               _%$%hd131156131186%_)))
                                         (let ((_%$%lp-hd131160131195%_
                                                (##car _%$%e131159131191%_))
                                               (_%$%lp-tl131161131198%_
                                                (##cdr _%$%e131159131191%_)))
                                           (let ((__tmp159846
                                                  (cons _%$%lp-hd131160131195%_
                                                        _%$%body131162131189%_)))
                                             (declare (not safe))
                                             (_%$%loop131158131182%_
                                              _%$%lp-tl131161131198%_
                                              __tmp159846))))
                                       (let* ((_%$%body131163131201%_
                                               (reverse _%$%body131162131189%_))
                                              (_%$%g131221131229%_
                                               (lambda (_%$%g131222131225%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g131222131225%_)))
                                              (_%$%g131220131251%_
                                               (lambda (_%$%g131222131233%_)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'lambda/c)
                                                       (cons _%$%tl131029131049%_
                                                             (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  'begin-annotation)
                                 (cons (cons (gx#datum->syntax '#f '@return)
                                             (cons _%$%g131125131136%_ '()))
                                       (cons _%$%g131222131233%_ '())))
                           '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (__tmp159847
                                               (if (let ()
                                                     (declare (not safe))
                                                     (|gerbil/core/contract~TypeCast[1]#result-predicate|
                                                      _%$%g131097131108%_))
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'with-method-result)
                                                         (cons _%$%g131069131080%_
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    'with-entry-preconditions)
                                   (cons _%$%g131069131080%_
                                         (cons _%$%tl131029131049%_
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'let)
                                                           (cons '()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (foldr (lambda (_%$%g131254131257%_
                                         _%$%g131255131260%_)
                                  (cons _%$%g131254131257%_
                                        _%$%g131255131260%_))
                                '()
                                _%$%body131163131201%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '()))))
                             '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'with-entry-preconditions)
                                                         (cons _%$%g131069131080%_
                                                               (cons _%$%tl131029131049%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons (cons (gx#datum->syntax '#f 'let)
                                         (cons '()
                                               (foldr (lambda (_%$%g131262131265%_
                                                               _%$%g131263131268%_)
                                                        (cons _%$%g131262131265%_
                                                              _%$%g131263131268%_))
                                                      '()
                                                      _%$%body131163131201%_)))
                                   '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (declare (not safe))
                                         (_%$%g131220131251%_ __tmp159847))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop131158131182%_
                            _%$%target131155131176%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g131152131169%_ _%$%g131153131173%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g131152131169%_
                                                        _%$%g131153131173%_)))))
                                              (__tmp159848
                                               (let ((__tmp159849
                                                      (foldr (lambda (_%$%g131274131277%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g131275131280%_)
                       (cons _%$%g131274131277%_ _%$%g131275131280%_))
                     '()
                     _%$%g130730130994%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%method-body127715%_
                                                  _%$%hd131028131046%_
                                                  __tmp159849
                                                  '#t))))
                                         (declare (not safe))
                                         (_%$%g131151131271%_ __tmp159848))))
                                    (__tmp159850
                                     (let ()
                                       (declare (not safe))
                                       (|gerbil/core/contract~TypeCast[1]#resolve-return-type->type-descriptor|
                                        _%stx127703%_
                                        _%$%g131097131108%_))))
                               (declare (not safe))
                               (_%$%g131123131283%_ __tmp159850))))
                          (__tmp159851
                           (gx#syntax-local-introduce
                            (cadr _%method-sig130723%_))))
                     (declare (not safe))
                     (_%$%g131095131287%_ __tmp159851))))
                (__tmp159852
                 (list-ref
                  (let ((__obj157622 _%info130724%_))
                    (if (##structure-direct-instance-of?
                         __obj157622
                         'gerbil/core/contract~TypeInfo#interface-info::t)
                        (##unchecked-structure-ref __obj157622 '14 '#f '#f)
                        (class-slot-ref
                         gerbil/core/contract~TypeInfo#interface-info::t
                         __obj157622
                         'implementation-methods)))
                  (fx- (let ((__tmp159853 (gx#stx-e _%method-id130721%_)))
                         (declare (not safe))
                         (gerbil/core/contract~TypeInfo#interface-info-method-offset
                          _%info130724%_
                          __tmp159853))
                       '2))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g131067131291%_
                                                    __tmp159852))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g131023131035%_
                                                _%$%g131024131039%_)))))
                                      (__tmp159854
                                       (let ((__tmp159855
                                              (car _%method-sig130723%_)))
                                         (declare (not safe))
                                         (_%generate-interface-lambda-head127712%_
                                          _%$%g130732130997%_
                                          _%$%g130731130996%_
                                          _%type-id130719%_
                                          _%method-id130721%_
                                          __tmp159855))))
                                 (declare (not safe))
                                 (_%$%g131022131295%_ __tmp159854))))
                            (_%__kont155765155766%_
                             (lambda ()
                               (let* ((_%index130768%_
                                       (fx- (let ((__tmp159856
                                                   (gx#stx-e
                                                    _%method-id130721%_)))
                                              (declare (not safe))
                                              (gerbil/core/contract~TypeInfo#interface-info-method-offset
                                               _%info130724%_
                                               __tmp159856))
                                            '2))
                                      (_%$%g130771130803%_
                                       (lambda (_%$%g130772130799%_)
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g130772130799%_)))
                                      (_%$%g130770130921%_
                                       (lambda (_%$%g130772130807%_)
                                         (if (gx#stx-pair? _%$%g130772130807%_)
                                             (let ((_%$%e130777130810%_
                                                    (gx#syntax-e
                                                     _%$%g130772130807%_)))
                                               (let ((_%$%hd130778130814%_
                                                      (##car _%$%e130777130810%_))
                                                     (_%$%tl130779130817%_
                                                      (##cdr _%$%e130777130810%_)))
                                                 (if (gx#stx-pair?
                                                      _%$%tl130779130817%_)
                                                     (let ((_%$%e130780130820%_
                                                            (gx#syntax-e
                                                             _%$%tl130779130817%_)))
                                                       (let ((_%$%hd130781130824%_
                                                              (##car _%$%e130780130820%_))
                                                             (_%$%tl130782130827%_
                                                              (##cdr _%$%e130780130820%_)))
                                                         (if (gx#stx-pair/null?
                                                              _%$%hd130781130824%_)
                                                             (let ((_g159857_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-split-splice _%$%hd130781130824%_ '0)))
                       (begin
                         (let ((_g159858_
                                (if (##values? _g159857_)
                                    (##values-length _g159857_)
                                    1)))
                           (if (not (##fx= _g159858_ 2))
                               (error "Context expects 2 values" _g159858_)))
                         (let ((_%$%target130783130830%_
                                (##values-ref _g159857_ 0))
                               (_%$%tl130785130833%_
                                (##values-ref _g159857_ 1)))
                           (if (gx#stx-null? _%$%tl130785130833%_)
                               (letrec ((_%$%loop130786130836%_
                                         (lambda (_%$%hd130784130840%_
                                                  _%$%signature130790130843%_)
                                           (if (gx#stx-pair?
                                                _%$%hd130784130840%_)
                                               (let ((_%$%e130787130845%_
                                                      (gx#syntax-e
                                                       _%$%hd130784130840%_)))
                                                 (let ((_%$%lp-hd130788130849%_
                                                        (##car _%$%e130787130845%_))
                                                       (_%$%lp-tl130789130852%_
                                                        (##cdr _%$%e130787130845%_)))
                                                   (let ((__tmp159859
                                                          (cons _%$%lp-hd130788130849%_
                                                                _%$%signature130790130843%_)))
                                                     (declare (not safe))
                                                     (_%$%loop130786130836%_
                                                      _%$%lp-tl130789130852%_
                                                      __tmp159859))))
                                               (let ((_%$%signature130791130855%_
                                                      (reverse _%$%signature130790130843%_)))
                                                 (if (gx#stx-pair?
                                                      _%$%tl130782130827%_)
                                                     (let ((_%$%e130792130858%_
                                                            (gx#syntax-e
                                                             _%$%tl130782130827%_)))
                                                       (let ((_%$%hd130793130862%_
                                                              (##car _%$%e130792130858%_))
                                                             (_%$%tl130794130865%_
                                                              (##cdr _%$%e130792130858%_)))
                                                         (if (gx#stx-pair?
                                                              _%$%tl130794130865%_)
                                                             (let ((_%$%e130795130868%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%tl130794130865%_)))
                       (let ((_%$%hd130796130872%_ (##car _%$%e130795130868%_))
                             (_%$%tl130797130875%_
                              (##cdr _%$%e130795130868%_)))
                         (if (gx#stx-null? _%$%tl130797130875%_)
                             (cons (gx#datum->syntax '#f 'begin-annotation)
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                '@interface-implementation)
                                               (cons _%$%hd130778130814%_
                                                     (cons _%$%hd130793130862%_
                                                           (foldr (lambda (_%$%g130912130915%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   _%$%g130913130918%_)
                            (cons _%$%g130912130915%_ _%$%g130913130918%_))
                          '()
                          _%$%signature130791130855%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (cons _%$%hd130796130872%_ '())))
                             (let ()
                               (declare (not safe))
                               (_%$%g130771130803%_ _%$%g130772130807%_)))))
                     (let ()
                       (declare (not safe))
                       (_%$%g130771130803%_ _%$%g130772130807%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g130771130803%_
                                                        _%$%g130772130807%_))))))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%loop130786130836%_
                                    _%$%target130783130830%_
                                    '())))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g130771130803%_ _%$%g130772130807%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%g130771130803%_ _%$%g130772130807%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g130771130803%_
                                                        _%$%g130772130807%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g130771130803%_
                                                _%$%g130772130807%_)))))
                                      (__tmp159860
                                       (list (gx#core-quote-syntax
                                              (list-ref
                                               (let ((__obj157623
                                                      _%info130724%_))
                                                 (if (##structure-direct-instance-of?
                                                      __obj157623
                                                      'gerbil/core/contract~TypeInfo#interface-info::t)
                                                     (##unchecked-structure-ref
                                                      __obj157623
                                                      '14
                                                      '#f
                                                      '#f)
                                                     (class-slot-ref
                                                      gerbil/core/contract~TypeInfo#interface-info::t
                                                      __obj157623
                                                      'implementation-methods)))
                                               _%index130768%_))
                                             (if (or _%template?130725%_
                                                     (pair? (cddr _%method-sig130723%_)))
                                                 (cons (let ((__obj157624
                                                              (##structure
                                                               gerbil/core/contract~TypeInfo#lambda-type-info::t
                                                               '#f)))
                                                         (##unchecked-structure-set!
                                                          __obj157624
                                                          (cons (let ((__tmp159862
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (cons (gx#genident 'self)
                                     (car _%method-sig130723%_)))
                              (__tmp159861 (cadr _%method-sig130723%_)))
                          (declare (not safe))
                          (|gerbil/core/contract~Interface[1]#procedure-arm__0|
                           __tmp159862
                           __tmp159861))
                        '())
                  '1
                  '#f
                  '#f)
                 __obj157624)
               '())
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())
                                             (let ()
                                               (declare (not safe))
                                               (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                                _%stx127703%_
                                                _%type-id130719%_))
                                             _%impl130722%_)))
                                 (declare (not safe))
                                 (_%$%g130770130921%_ __tmp159860)))))
                        (let ((_%__match155793155794%_
                               (lambda (_%$%e130734130936%_
                                        _%$%hd130735130940%_
                                        _%$%tl130736130943%_
                                        _%$%e130737130946%_
                                        _%$%hd130738130950%_
                                        _%$%tl130739130953%_
                                        _%$%e130740130956%_
                                        _%$%hd130741130960%_
                                        _%$%tl130742130963%_
                                        _%__splice155763155764%_
                                        _%$%target130743130966%_
                                        _%$%tl130745130969%_)
                                 (letrec ((_%$%loop130746130972%_
                                           (lambda (_%$%hd130744130976%_
                                                    _%$%body130750130979%_)
                                             (if (gx#stx-pair?
                                                  _%$%hd130744130976%_)
                                                 (let ((_%$%e130747130981%_
                                                        (gx#syntax-e
                                                         _%$%hd130744130976%_)))
                                                   (let ((_%$%lp-tl130749130988%_
                                                          (##cdr _%$%e130747130981%_))
                                                         (_%$%lp-hd130748130985%_
                                                          (##car _%$%e130747130981%_)))
                                                     (let ((__tmp159863
                                                            (cons _%$%lp-hd130748130985%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%body130750130979%_)))
               (declare (not safe))
               (_%$%loop130746130972%_ _%$%lp-tl130749130988%_ __tmp159863))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%body130751130991%_
                                                        (reverse _%$%body130750130979%_)))
                                                   (let ((_%$%g130730130994%_
                                                          _%$%body130751130991%_)
                                                         (_%$%g130731130996%_
                                                          _%$%tl130742130963%_)
                                                         (_%$%g130732130997%_
                                                          _%$%hd130741130960%_)
                                                         (_%$%g130733130998%_
                                                          _%$%hd130735130940%_))
                                                     (if (and (gx#identifier?
                                                               _%$%g130733130998%_)
                                                              (or (gx#free-identifier=?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g130733130998%_
                           (gx#datum->syntax '#f 'lambda/c))
                          (gx#free-identifier=?
                           _%$%g130733130998%_
                           (gx#datum->syntax '#f 'lambda)))
                      (let ()
                        (declare (not safe))
                        (_%method-receiver?127713%_ _%$%g130732130997%_)))
                 (_%__kont155761155762%_
                  _%$%g130730130994%_
                  _%$%g130731130996%_
                  _%$%g130732130997%_
                  _%$%g130733130998%_)
                 (_%__kont155765155766%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop130746130972%_
                                      _%$%target130743130966%_
                                      '()))))))
                          (if (gx#stx-pair? _%__stx155758155760%_)
                              (let ((_%$%e130734130936%_
                                     (gx#syntax-e _%__stx155758155760%_)))
                                (let ((_%$%tl130736130943%_
                                       (##cdr _%$%e130734130936%_))
                                      (_%$%hd130735130940%_
                                       (##car _%$%e130734130936%_)))
                                  (if (gx#stx-pair? _%$%tl130736130943%_)
                                      (let ((_%$%e130737130946%_
                                             (gx#syntax-e
                                              _%$%tl130736130943%_)))
                                        (let ((_%$%tl130739130953%_
                                               (##cdr _%$%e130737130946%_))
                                              (_%$%hd130738130950%_
                                               (##car _%$%e130737130946%_)))
                                          (if (gx#stx-pair?
                                               _%$%hd130738130950%_)
                                              (let ((_%$%e130740130956%_
                                                     (gx#syntax-e
                                                      _%$%hd130738130950%_)))
                                                (let ((_%$%tl130742130963%_
                                                       (##cdr _%$%e130740130956%_))
                                                      (_%$%hd130741130960%_
                                                       (##car _%$%e130740130956%_)))
                                                  (if (gx#stx-pair/null?
                                                       _%$%tl130739130953%_)
                                                      (let ((_%__splice155763155764%_
                                                             (gx#syntax-split-splice->vector
                                                              _%$%tl130739130953%_
                                                              '0)))
                                                        (let ((_%$%tl130745130969%_
                                                               (##vector-ref
                                                                _%__splice155763155764%_
                                                                '1))
                                                              (_%$%target130743130966%_
                                                               (##vector-ref
                                                                _%__splice155763155764%_
                                                                '0)))
                                                          (if (gx#stx-null?
                                                               _%$%tl130745130969%_)
                                                              (_%__match155793155794%_
                                                               _%$%e130734130936%_
                                                               _%$%hd130735130940%_
                                                               _%$%tl130736130943%_
                                                               _%$%e130737130946%_
                                                               _%$%hd130738130950%_
                                                               _%$%tl130739130953%_
                                                               _%$%e130740130956%_
                                                               _%$%hd130741130960%_
                                                               _%$%tl130742130963%_
                                                               _%__splice155763155764%_
                                                               _%$%target130743130966%_
                                                               _%$%tl130745130969%_)
                                                              (_%__kont155765155766%_))))
                                                      (_%__kont155765155766%_))))
                                              (_%__kont155765155766%_))))
                                      (_%__kont155765155766%_))))
                              (_%__kont155765155766%_)))))))
                 (_%generate-interface-lambda-head127712%_
                  (lambda (_%self130699%_
                           _%args130701%_
                           _%type-id130702%_
                           _%method-id130703%_
                           _%sig130704%_)
                    (let* ((_%receiver130706%_
                            (let ()
                              (declare (not safe))
                              (_%lambda-receiver127716%_ _%self130699%_)))
                           (_g159864_
                            (let ()
                              (declare (not safe))
                              (_%lambda-signature-explode127717%_
                               _%sig130704%_))))
                      (begin
                        (let ((_g159865_
                               (if (##values? _g159864_)
                                   (##values-length _g159864_)
                                   1)))
                          (if (not (##fx= _g159865_ 3))
                              (error "Context expects 3 values" _g159865_)))
                        (let ((_%positionals130709%_
                               (##values-ref _g159864_ 0))
                              (_%keywords130711%_ (##values-ref _g159864_ 1))
                              (_%tail130712%_ (##values-ref _g159864_ 2)))
                          (let ((_%head130714%_
                                 (let ()
                                   (declare (not safe))
                                   (_%lambda-head127722%_
                                    _%self130699%_
                                    _%args130701%_
                                    _%positionals130709%_
                                    _%keywords130711%_
                                    _%tail130712%_
                                    _%type-id130702%_))))
                            (cons _%receiver130706%_ _%head130714%_)))))))
                 (_%method-receiver?127713%_
                  (lambda (_%self130595%_)
                    (let* ((_%__stx155796155798%_ _%self130595%_)
                           (_%$%g130599130618%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx155796155798%_))))
                      (let ((_%__kont155799155800%_
                             (lambda (_%$%g130601130666%_
                                      _%$%g130602130668%_
                                      _%$%g130603130669%_)
                               (if (gx#identifier? _%$%g130603130669%_)
                                   (if (gx#identifier? _%$%g130602130668%_)
                                       (let ((_%$e130687%_
                                              (gx#free-identifier=?
                                               _%$%g130602130668%_
                                               (gx#datum->syntax '#f ':))))
                                         (if _%$e130687%_
                                             _%$e130687%_
                                             (let ((_%$e130691%_
                                                    (gx#free-identifier=?
                                                     _%$%g130602130668%_
                                                     (gx#datum->syntax
                                                      '#f
                                                      ':-))))
                                               (if _%$e130691%_
                                                   _%$e130691%_
                                                   (gx#free-identifier=?
                                                    _%$%g130602130668%_
                                                    (gx#datum->syntax
                                                     '#f
                                                     '::-))))))
                                       '#f)
                                   '#f)))
                            (_%__kont155801155802%_
                             (lambda () (gx#identifier? _%self130595%_))))
                        (if (gx#stx-pair? _%__stx155796155798%_)
                            (let ((_%$%e130604130636%_
                                   (gx#syntax-e _%__stx155796155798%_)))
                              (let ((_%$%tl130606130643%_
                                     (##cdr _%$%e130604130636%_))
                                    (_%$%hd130605130640%_
                                     (##car _%$%e130604130636%_)))
                                (if (gx#stx-pair? _%$%tl130606130643%_)
                                    (let ((_%$%e130607130646%_
                                           (gx#syntax-e _%$%tl130606130643%_)))
                                      (let ((_%$%tl130609130653%_
                                             (##cdr _%$%e130607130646%_))
                                            (_%$%hd130608130650%_
                                             (##car _%$%e130607130646%_)))
                                        (if (gx#stx-pair? _%$%tl130609130653%_)
                                            (let ((_%$%e130610130656%_
                                                   (gx#syntax-e
                                                    _%$%tl130609130653%_)))
                                              (let ((_%$%tl130612130663%_
                                                     (##cdr _%$%e130610130656%_))
                                                    (_%$%hd130611130660%_
                                                     (##car _%$%e130610130656%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl130612130663%_)
                                                    (_%__kont155799155800%_
                                                     _%$%hd130611130660%_
                                                     _%$%hd130608130650%_
                                                     _%$%hd130605130640%_)
                                                    (_%__kont155801155802%_))))
                                            (_%__kont155801155802%_))))
                                    (_%__kont155801155802%_))))
                            (_%__kont155801155802%_))))))
                 (_%method-receiver127714%_
                  (lambda (_%self130507%_ _%type-id130509%_)
                    (if (gx#identifier? _%self130507%_)
                        (cons _%self130507%_
                              (cons '::- (cons _%type-id130509%_ '())))
                        (let* ((_%$%g130511130530%_
                                (lambda (_%$%g130512130526%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g130512130526%_)))
                               (_%$%g130510130591%_
                                (lambda (_%$%g130512130534%_)
                                  (if (gx#stx-pair? _%$%g130512130534%_)
                                      (let ((_%$%e130516130537%_
                                             (gx#syntax-e
                                              _%$%g130512130534%_)))
                                        (let ((_%$%hd130517130541%_
                                               (##car _%$%e130516130537%_))
                                              (_%$%tl130518130544%_
                                               (##cdr _%$%e130516130537%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl130518130544%_)
                                              (let ((_%$%e130519130547%_
                                                     (gx#syntax-e
                                                      _%$%tl130518130544%_)))
                                                (let ((_%$%hd130520130551%_
                                                       (##car _%$%e130519130547%_))
                                                      (_%$%tl130521130554%_
                                                       (##cdr _%$%e130519130547%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl130521130554%_)
                                                      (let ((_%$%e130522130557%_
                                                             (gx#syntax-e
                                                              _%$%tl130521130554%_)))
                                                        (let ((_%$%hd130523130561%_
                                                               (##car _%$%e130522130557%_))
                                                              (_%$%tl130524130564%_
                                                               (##cdr _%$%e130522130557%_)))
                                                          (if (gx#stx-null?
                                                               _%$%tl130524130564%_)
                                                              (if (eq? (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 (declare (not safe))
                                 (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                  _%stx127703%_
                                  _%$%hd130523130561%_))
                               (let ()
                                 (declare (not safe))
                                 (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                  _%stx127703%_
                                  _%type-id130509%_)))
                          (if (or (gx#free-identifier=?
                                   _%$%hd130520130551%_
                                   (gx#datum->syntax '#f ':))
                                  (gx#free-identifier=?
                                   _%$%hd130520130551%_
                                   (gx#datum->syntax '#f '::-)))
                              (cons _%$%hd130517130541%_
                                    (cons '::- (cons _%type-id130509%_ '())))
                              (cons _%$%hd130517130541%_
                                    (cons ':- (cons _%type-id130509%_ '()))))
                          (gx#raise-syntax-error
                           '#f
                           '"unexpected self type"
                           _%stx127703%_
                           _%self130507%_
                           _%type-id130509%_))
                      (let ()
                        (declare (not safe))
                        (_%$%g130511130530%_ _%$%g130512130534%_)))))
              (let ()
                (declare (not safe))
                (_%$%g130511130530%_ _%$%g130512130534%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g130511130530%_
                                                 _%$%g130512130534%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g130511130530%_
                                         _%$%g130512130534%_))))))
                          (declare (not safe))
                          (_%$%g130510130591%_ _%self130507%_)))))
                 (_%method-body127715%_
                  (lambda (_%receiver130292%_
                           _%body130294%_
                           _%interface?130295%_)
                    (let* ((_%$%g130297130305%_
                            (lambda (_%$%g130298130301%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g130298130301%_)))
                           (_%$%g130296130503%_
                            (lambda (_%$%g130298130309%_)
                              (let* ((_%__stx155826155828%_ _%body130294%_)
                                     (_%$%g130325130359%_
                                      (lambda ()
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%__stx155826155828%_))))
                                (let ((_%__kont155829155830%_
                                       (lambda (_%$%g130327130472%_
                                                _%$%g130328130474%_)
                                         (if _%interface?130295%_
                                             (gx#raise-syntax-error
                                              '#f
                                              '"unexpected return type"
                                              _%stx127703%_
                                              _%$%g130328130474%_)
                                             (cons (gx#datum->syntax '#f '=>)
                                                   (cons _%$%g130328130474%_
                                                         (cons (gx#stx-wrap-source
                                                                (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'with-receiver)
                              (cons _%$%g130298130309%_
                                    (foldr (lambda (_%$%g130490130493%_
                                                    _%$%g130491130496%_)
                                             (cons _%$%g130490130493%_
                                                   _%$%g130491130496%_))
                                           '()
                                           _%$%g130327130472%_)))
                        (gx#stx-source _%stx127703%_))
                       '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (_%__kont155833155834%_
                                       (lambda (_%$%g130344130394%_)
                                         (cons (gx#stx-wrap-source
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'with-receiver)
                                                      (cons _%$%g130298130309%_
                                                            (foldr (lambda (_%$%g130408130411%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    _%$%g130409130414%_)
                             (cons _%$%g130408130411%_ _%$%g130409130414%_))
                           '()
                           _%$%g130344130394%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (gx#stx-source _%stx127703%_))
                                               '()))))
                                  (let* ((_%__match155869155870%_
                                          (lambda (_%__splice155835155836%_
                                                   _%$%target130345130366%_
                                                   _%$%tl130347130369%_)
                                            (letrec ((_%$%loop130348130372%_
                                                      (lambda (_%$%hd130346130376%_
                                                               _%$%body130352130379%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd130346130376%_)
                                                            (let ((_%$%e130349130381%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd130346130376%_)))
                      (let ((_%$%lp-tl130351130388%_
                             (##cdr _%$%e130349130381%_))
                            (_%$%lp-hd130350130385%_
                             (##car _%$%e130349130381%_)))
                        (let ((__tmp159866
                               (cons _%$%lp-hd130350130385%_
                                     _%$%body130352130379%_)))
                          (declare (not safe))
                          (_%$%loop130348130372%_
                           _%$%lp-tl130351130388%_
                           __tmp159866))))
                    (let ((_%$%body130353130391%_
                           (reverse _%$%body130352130379%_)))
                      (declare (not safe))
                      (_%__kont155833155834%_ _%$%body130353130391%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop130348130372%_
                                                 _%$%target130345130366%_
                                                 '())))))
                                         (_%$%g130324130417%_
                                          (lambda ()
                                            (if (gx#stx-pair/null?
                                                 _%__stx155826155828%_)
                                                (let ((_%__splice155835155836%_
                                                       (gx#syntax-split-splice->vector
                                                        _%__stx155826155828%_
                                                        '0)))
                                                  (let ((_%$%tl130347130369%_
                                                         (##vector-ref
                                                          _%__splice155835155836%_
                                                          '1))
                                                        (_%$%target130345130366%_
                                                         (##vector-ref
                                                          _%__splice155835155836%_
                                                          '0)))
                                                    (if (gx#stx-null?
                                                         _%$%tl130347130369%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%__match155869155870%_
                                                           _%__splice155835155836%_
                                                           _%$%target130345130366%_
                                                           _%$%tl130347130369%_))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g130325130359%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g130325130359%_)))))
                                         (_%__match155861155862%_
                                          (lambda (_%$%e130329130424%_
                                                   _%$%hd130330130428%_
                                                   _%$%tl130331130431%_
                                                   _%$%e130332130434%_
                                                   _%$%hd130333130438%_
                                                   _%$%tl130334130441%_
                                                   _%__splice155831155832%_
                                                   _%$%target130335130444%_
                                                   _%$%tl130337130447%_)
                                            (letrec ((_%$%loop130338130450%_
                                                      (lambda (_%$%hd130336130454%_
                                                               _%$%body130342130457%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd130336130454%_)
                                                            (let ((_%$%e130339130459%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd130336130454%_)))
                      (let ((_%$%lp-tl130341130466%_
                             (##cdr _%$%e130339130459%_))
                            (_%$%lp-hd130340130463%_
                             (##car _%$%e130339130459%_)))
                        (let ((__tmp159867
                               (cons _%$%lp-hd130340130463%_
                                     _%$%body130342130457%_)))
                          (declare (not safe))
                          (_%$%loop130338130450%_
                           _%$%lp-tl130341130466%_
                           __tmp159867))))
                    (let ((_%$%body130343130469%_
                           (reverse _%$%body130342130457%_)))
                      (declare (not safe))
                      (_%__kont155829155830%_
                       _%$%body130343130469%_
                       _%$%hd130333130438%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop130338130450%_
                                                 _%$%target130335130444%_
                                                 '()))))))
                                    (if (gx#stx-pair? _%__stx155826155828%_)
                                        (let ((_%$%e130329130424%_
                                               (gx#syntax-e
                                                _%__stx155826155828%_)))
                                          (let ((_%$%tl130331130431%_
                                                 (##cdr _%$%e130329130424%_))
                                                (_%$%hd130330130428%_
                                                 (##car _%$%e130329130424%_)))
                                            (if (gx#identifier?
                                                 _%$%hd130330130428%_)
                                                (if (gx#free-identifier=?
                                                     |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g159868_|
                                                     _%$%hd130330130428%_)
                                                    (if (gx#stx-pair?
                                                         _%$%tl130331130431%_)
                                                        (let ((_%$%e130332130434%_
                                                               (gx#syntax-e
                                                                _%$%tl130331130431%_)))
                                                          (let ((_%$%tl130334130441%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##cdr _%$%e130332130434%_))
                        (_%$%hd130333130438%_ (##car _%$%e130332130434%_)))
                    (if (gx#stx-pair/null? _%$%tl130334130441%_)
                        (let ((_%__splice155831155832%_
                               (gx#syntax-split-splice->vector
                                _%$%tl130334130441%_
                                '0)))
                          (let ((_%$%tl130337130447%_
                                 (##vector-ref _%__splice155831155832%_ '1))
                                (_%$%target130335130444%_
                                 (##vector-ref _%__splice155831155832%_ '0)))
                            (if (gx#stx-null? _%$%tl130337130447%_)
                                (let ()
                                  (declare (not safe))
                                  (_%__match155861155862%_
                                   _%$%e130329130424%_
                                   _%$%hd130330130428%_
                                   _%$%tl130331130431%_
                                   _%$%e130332130434%_
                                   _%$%hd130333130438%_
                                   _%$%tl130334130441%_
                                   _%__splice155831155832%_
                                   _%$%target130335130444%_
                                   _%$%tl130337130447%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g130324130417%_)))))
                        (let () (declare (not safe)) (_%$%g130324130417%_)))))
                (let () (declare (not safe)) (_%$%g130324130417%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g130324130417%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g130324130417%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g130324130417%_)))))))))
                      (declare (not safe))
                      (_%$%g130296130503%_ _%receiver130292%_))))
                 (_%lambda-receiver127716%_
                  (lambda (_%self130289%_)
                    (if (gx#identifier? _%self130289%_)
                        _%self130289%_
                        (gx#stx-car _%self130289%_))))
                 (_%lambda-signature-explode127717%_
                  (lambda (_%sig130182%_)
                    (let _%loop130185%_ ((_%rest130188%_ _%sig130182%_)
                                         (_%args130190%_ '())
                                         (_%kws130191%_ '()))
                      (let* ((_%$%rest130192130207%_ _%rest130188%_)
                             (_%$%E130196130213%_
                              (lambda ()
                                (error '"No clause matching"
                                       _%$%rest130192130207%_
                                       '([(? keyword? key) hd . rest])
                                       '([hd . rest])
                                       '(tail))
                                (void))))
                        (let ((_%$%K130201130264%_
                               (lambda (_%rest130259%_
                                        _%hd130261%_
                                        _%key130262%_)
                                 (let ((__tmp159869
                                        (cons (let ()
                                                (declare (not safe))
                                                (_%argument-type127718%_
                                                 _%hd130261%_))
                                              (cons _%key130262%_
                                                    _%kws130191%_))))
                                   (declare (not safe))
                                   (_%loop130185%_
                                    _%rest130259%_
                                    _%args130190%_
                                    __tmp159869))))
                              (_%$%K130198130239%_
                               (lambda (_%rest130235%_ _%hd130237%_)
                                 (let ((__tmp159870
                                        (cons (let ()
                                                (declare (not safe))
                                                (_%argument-type127718%_
                                                 _%hd130237%_))
                                              _%args130190%_)))
                                   (declare (not safe))
                                   (_%loop130185%_
                                    _%rest130235%_
                                    __tmp159870
                                    _%kws130191%_))))
                              (_%$%K130197130222%_
                               (lambda (_%tail130219%_)
                                 (values (reverse! _%args130190%_)
                                         (reverse! _%kws130191%_)
                                         (gx#stx-e _%tail130219%_)))))
                          (if (pair? _%$%rest130192130207%_)
                              (let ((_%$%tl130203130271%_
                                     (##cdr _%$%rest130192130207%_))
                                    (_%$%hd130202130268%_
                                     (##car _%$%rest130192130207%_)))
                                (if (keyword? _%$%hd130202130268%_)
                                    (if (pair? _%$%tl130203130271%_)
                                        (let ((_%$%tl130205130280%_
                                               (##cdr _%$%tl130203130271%_))
                                              (_%$%hd130204130277%_
                                               (##car _%$%tl130203130271%_)))
                                          (let ((_%key130274%_
                                                 _%$%hd130202130268%_)
                                                (_%hd130283%_
                                                 _%$%hd130204130277%_)
                                                (_%rest130286%_
                                                 _%$%tl130205130280%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%K130201130264%_
                                               _%rest130286%_
                                               _%hd130283%_
                                               _%key130274%_))))
                                        (let ((_%hd130249%_
                                               _%$%hd130202130268%_)
                                              (_%rest130252%_
                                               _%$%tl130203130271%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K130198130239%_
                                             _%rest130252%_
                                             _%hd130249%_))))
                                    (let ((_%hd130249%_ _%$%hd130202130268%_)
                                          (_%rest130252%_
                                           _%$%tl130203130271%_))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%K130198130239%_
                                         _%rest130252%_
                                         _%hd130249%_)))))
                              (let ((_%tail130226%_ _%$%rest130192130207%_))
                                (declare (not safe))
                                (_%$%K130197130222%_ _%tail130226%_))))))))
                 (_%argument-type127718%_
                  (lambda (_%arg130078%_)
                    (let* ((_%$%arg130080130096%_ _%arg130078%_)
                           (_%$%else130084130108%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"BUG: unexpected argument in signature"
                               _%stx127703%_
                               _%arg130078%_))))
                      (let ((_%$%K130094130178%_ (lambda () '(:- :t)))
                            (_%$%K130089130150%_
                             (lambda (_%default130146%_ _%id130148%_)
                               '(:- :t)))
                            (_%$%K130086130124%_
                             (lambda (_%contract130114%_ _%id130116%_)
                               (if (let ()
                                     (declare (not safe))
                                     (|gerbil/core/contract~Interface[1]#signature-contract?|
                                      _%contract130114%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%extract-type127719%_
                                      _%contract130114%_))
                                   (if (and (pair? _%contract130114%_)
                                            (let ((__tmp159871
                                                   (##cdr _%contract130114%_)))
                                              (declare (not safe))
                                              (|gerbil/core/contract~Interface[1]#signature-contract?|
                                               __tmp159871)))
                                       (let ((__tmp159872
                                              (##cdr _%contract130114%_)))
                                         (declare (not safe))
                                         (_%extract-type127719%_ __tmp159872))
                                       (gx#raise-syntax-error
                                        '#f
                                        '"BUG: unexpected argument contract in signature"
                                        _%stx127703%_
                                        _%arg130078%_))))))
                        (let ((_%$%try-match130082130172%_
                               (lambda ()
                                 (if (pair? _%$%arg130080130096%_)
                                     (let ((_%$%tl130091130157%_
                                            (##cdr _%$%arg130080130096%_))
                                           (_%$%hd130090130154%_
                                            (##car _%$%arg130080130096%_)))
                                       (if (pair? _%$%tl130091130157%_)
                                           (let ((_%$%tl130093130166%_
                                                  (##cdr _%$%tl130091130157%_))
                                                 (_%$%hd130092130163%_
                                                  (##car _%$%tl130091130157%_)))
                                             (if (null? _%$%tl130093130166%_)
                                                 (let ((_%id130160%_
                                                        _%$%hd130090130154%_)
                                                       (_%default130169%_
                                                        _%$%hd130092130163%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%K130089130150%_
                                                      _%default130169%_
                                                      _%id130160%_)))
                                                 (let ((_%id130134%_
                                                        _%$%hd130090130154%_)
                                                       (_%contract130137%_
                                                        _%$%tl130091130157%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%K130086130124%_
                                                      _%contract130137%_
                                                      _%id130134%_)))))
                                           (let ((_%id130134%_
                                                  _%$%hd130090130154%_)
                                                 (_%contract130137%_
                                                  _%$%tl130091130157%_))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%K130086130124%_
                                                _%contract130137%_
                                                _%id130134%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%else130084130108%_))))))
                          (if (gx#identifier? _%$%arg130080130096%_)
                              (let ()
                                (declare (not safe))
                                (_%$%K130094130178%_))
                              (let ()
                                (declare (not safe))
                                (_%$%try-match130082130172%_))))))))
                 (_%extract-type127719%_
                  (lambda (_%contract129957%_)
                    (let* ((_%$%contract129959129970%_ _%contract129957%_)
                           (_%$%E129962129976%_
                            (lambda ()
                              (error '"No clause matching"
                                     _%$%contract129959129970%_
                                     '([sigil detail . rest])
                                     '([]))
                              (void))))
                      (let ((_%$%K129964130053%_
                             (lambda (_%rest129992%_
                                      _%detail129994%_
                                      _%sigil129995%_)
                               (if (or (gx#free-identifier=?
                                        _%sigil129995%_
                                        (gx#datum->syntax '#f ':))
                                       (gx#free-identifier=?
                                        _%sigil129995%_
                                        (gx#datum->syntax '#f '::-)))
                                   (cons '::-
                                         (cons (gx#syntax-local-introduce
                                                _%detail129994%_)
                                               '()))
                                   (if (gx#free-identifier=?
                                        _%sigil129995%_
                                        (gx#datum->syntax '#f ':-))
                                       (cons ':-
                                             (cons (gx#syntax-local-introduce
                                                    _%detail129994%_)
                                                   '()))
                                       (if (gx#free-identifier=?
                                            _%sigil129995%_
                                            (gx#datum->syntax '#f ':^))
                                           (cons ':^
                                                 (cons (gx#syntax-local-introduce
                                                        _%detail129994%_)
                                                       '()))
                                           (if (gx#free-identifier=?
                                                _%sigil129995%_
                                                (gx#datum->syntax '#f ':?))
                                               (let* ((_%$%g130009130017%_
                                                       (lambda (_%$%g130010130013%_)
                                                         (gx#raise-syntax-error
                                                          '#f
                                                          '"Bad syntax; invalid match target"
                                                          _%$%g130010130013%_)))
                                                      (_%$%g130008130041%_
                                                       (lambda (_%$%g130010130021%_)
                                                         (cons (gx#datum->syntax
                                                                '#f
                                                                '::-)
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    'Maybe)
                                   (cons _%$%g130010130021%_ '()))
                             '()))))
              (__tmp159873 (gx#syntax-local-introduce _%detail129994%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%$%g130008130041%_
                                                  __tmp159873))
                                               (if (or (gx#free-identifier=?
                                                        _%sigil129995%_
                                                        (gx#datum->syntax
                                                         '#f
                                                         ':~))
                                                       (gx#free-identifier=?
                                                        _%sigil129995%_
                                                        (gx#datum->syntax
                                                         '#f
                                                         ':=)))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%extract-type127719%_
                                                      _%rest129992%_))
                                                   (gx#raise-syntax-error
                                                    '#f
                                                    '"BUG: unexpected contract sigil in signature"
                                                    _%stx127703%_
                                                    _%sigil129995%_))))))))
                            (_%$%K129963129984%_ (lambda () '(:- :t))))
                        (let ((_%$%try-match129961129988%_
                               (lambda ()
                                 (if (null? _%$%contract129959129970%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%$%K129963129984%_))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E129962129976%_))))))
                          (if (pair? _%$%contract129959129970%_)
                              (let ((_%$%tl129966130060%_
                                     (##cdr _%$%contract129959129970%_))
                                    (_%$%hd129965130057%_
                                     (##car _%$%contract129959129970%_)))
                                (if (pair? _%$%tl129966130060%_)
                                    (let ((_%$%tl129968130069%_
                                           (##cdr _%$%tl129966130060%_))
                                          (_%$%hd129967130066%_
                                           (##car _%$%tl129966130060%_)))
                                      (let ((_%sigil130063%_
                                             _%$%hd129965130057%_)
                                            (_%detail130072%_
                                             _%$%hd129967130066%_)
                                            (_%rest130075%_
                                             _%$%tl129968130069%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K129964130053%_
                                           _%rest130075%_
                                           _%detail130072%_
                                           _%sigil130063%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%E129962129976%_))))
                              (let ()
                                (declare (not safe))
                                (_%$%try-match129961129988%_))))))))
                 (_%lambda-argument?127720%_
                  (lambda (_%arg129848%_)
                    (let ((_%$e129851%_ (gx#identifier? _%arg129848%_)))
                      (if _%$e129851%_
                          _%$e129851%_
                          (let* ((_%__stx155920155922%_ _%arg129848%_)
                                 (_%$%g129856129877%_
                                  (lambda ()
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%__stx155920155922%_))))
                            (let ((_%__kont155923155924%_
                                   (lambda (_%$%g129858129933%_
                                            _%$%g129859129935%_)
                                     (gx#identifier? _%$%g129859129935%_)))
                                  (_%__kont155927155928%_ (lambda () '#f)))
                              (let ((_%__match155943155944%_
                                     (lambda (_%$%e129860129895%_
                                              _%$%hd129861129899%_
                                              _%$%tl129862129902%_
                                              _%__splice155925155926%_
                                              _%$%target129863129905%_
                                              _%$%tl129865129908%_)
                                       (letrec ((_%$%loop129866129911%_
                                                 (lambda (_%$%hd129864129915%_
                                                          _%$%contract129870129918%_)
                                                   (if (gx#stx-pair?
                                                        _%$%hd129864129915%_)
                                                       (let ((_%$%e129867129920%_
                                                              (gx#syntax-e
                                                               _%$%hd129864129915%_)))
                                                         (let ((_%$%lp-tl129869129927%_
                                                                (##cdr _%$%e129867129920%_))
                                                               (_%$%lp-hd129868129924%_
                                                                (##car _%$%e129867129920%_)))
                                                           (let ((__tmp159874
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%lp-hd129868129924%_
                                _%$%contract129870129918%_)))
                     (declare (not safe))
                     (_%$%loop129866129911%_
                      _%$%lp-tl129869129927%_
                      __tmp159874))))
               (let ((_%$%contract129871129930%_
                      (reverse _%$%contract129870129918%_)))
                 (_%__kont155923155924%_
                  _%$%contract129871129930%_
                  _%$%hd129861129899%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (let ()
                                           (declare (not safe))
                                           (_%$%loop129866129911%_
                                            _%$%target129863129905%_
                                            '()))))))
                                (if (gx#stx-pair? _%__stx155920155922%_)
                                    (let ((_%$%e129860129895%_
                                           (gx#syntax-e
                                            _%__stx155920155922%_)))
                                      (let ((_%$%tl129862129902%_
                                             (##cdr _%$%e129860129895%_))
                                            (_%$%hd129861129899%_
                                             (##car _%$%e129860129895%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%tl129862129902%_)
                                            (let ((_%__splice155925155926%_
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl129862129902%_
                                                    '0)))
                                              (let ((_%$%tl129865129908%_
                                                     (##vector-ref
                                                      _%__splice155925155926%_
                                                      '1))
                                                    (_%$%target129863129905%_
                                                     (##vector-ref
                                                      _%__splice155925155926%_
                                                      '0)))
                                                (if (gx#stx-null?
                                                     _%$%tl129865129908%_)
                                                    (_%__match155943155944%_
                                                     _%$%e129860129895%_
                                                     _%$%hd129861129899%_
                                                     _%$%tl129862129902%_
                                                     _%__splice155925155926%_
                                                     _%$%target129863129905%_
                                                     _%$%tl129865129908%_)
                                                    (_%__kont155927155928%_))))
                                            (_%__kont155927155928%_))))
                                    (_%__kont155927155928%_)))))))))
                 (_%lambda-argument-contract127721%_
                  (lambda (_%arg129547%_ _%sig-contract129549%_)
                    (letrec ((_%verify-type129551%_
                              (lambda (_%type129844%_ _%sig-type129846%_)
                                (if (let ((__tmp159876
                                           (let ()
                                             (declare (not safe))
                                             (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                              _%stx127703%_
                                              _%type129844%_)))
                                          (__tmp159875
                                           (let ()
                                             (declare (not safe))
                                             (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                              _%stx127703%_
                                              _%sig-type129846%_))))
                                      (declare (not safe))
                                      (gerbil/core/contract~TypeInfo#same-type?
                                       __tmp159876
                                       __tmp159875))
                                    '#!void
                                    (gx#raise-syntax-error
                                     '#f
                                     '"invalid interface method implementation; unexpected argument type"
                                     _%stx127703%_
                                     _%arg129547%_
                                     _%type129844%_
                                     _%sig-type129846%_)))))
                      (if (gx#identifier? _%arg129547%_)
                          (cons _%arg129547%_ _%sig-contract129549%_)
                          (let* ((_%$%g129554129575%_
                                  (lambda (_%$%g129555129571%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g129555129571%_)))
                                 (_%$%g129553129840%_
                                  (lambda (_%$%g129555129579%_)
                                    (if (gx#stx-pair? _%$%g129555129579%_)
                                        (let ((_%$%e129558129582%_
                                               (gx#syntax-e
                                                _%$%g129555129579%_)))
                                          (let ((_%$%hd129559129586%_
                                                 (##car _%$%e129558129582%_))
                                                (_%$%tl129560129589%_
                                                 (##cdr _%$%e129558129582%_)))
                                            (if (gx#stx-pair/null?
                                                 _%$%tl129560129589%_)
                                                (let ((_g159877_
                                                       (gx#syntax-split-splice
                                                        _%$%tl129560129589%_
                                                        '0)))
                                                  (begin
                                                    (let ((_g159878_
                                                           (if (##values?
                                                                _g159877_)
                                                               (##values-length
                                                                _g159877_)
                                                               1)))
                                                      (if (not (##fx= _g159878_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              2))
                  (error "Context expects 2 values" _g159878_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%target129561129592%_
                                                           (##values-ref
                                                            _g159877_
                                                            0))
                                                          (_%$%tl129563129595%_
                                                           (##values-ref
                                                            _g159877_
                                                            1)))
                                                      (if (gx#stx-null?
                                                           _%$%tl129563129595%_)
                                                          (letrec ((_%$%loop129564129598%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%hd129562129602%_
                                     _%$%contract129568129605%_)
                              (if (gx#stx-pair? _%$%hd129562129602%_)
                                  (let ((_%$%e129565129607%_
                                         (gx#syntax-e _%$%hd129562129602%_)))
                                    (let ((_%$%lp-hd129566129611%_
                                           (##car _%$%e129565129607%_))
                                          (_%$%lp-tl129567129614%_
                                           (##cdr _%$%e129565129607%_)))
                                      (let ((__tmp159879
                                             (cons _%$%lp-hd129566129611%_
                                                   _%$%contract129568129605%_)))
                                        (declare (not safe))
                                        (_%$%loop129564129598%_
                                         _%$%lp-tl129567129614%_
                                         __tmp159879))))
                                  (let ((_%$%contract129569129617%_
                                         (reverse _%$%contract129568129605%_)))
                                    (let _%loop129639%_ ((_%rest129642%_
                                                          (foldr (lambda (_%$%g129831129834%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  _%$%g129832129837%_)
                           (cons _%$%g129831129834%_ _%$%g129832129837%_))
                         '()
                         _%$%contract129569129617%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let* ((_%__stx155946155948%_
                                              _%rest129642%_)
                                             (_%$%g129648129679%_
                                              (lambda ()
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%__stx155946155948%_))))
                                        (let ((_%__kont155949155950%_
                                               (lambda (_%$%g129650129815%_)
                                                 (let ((__tmp159880
                                                        (cadr _%sig-contract129549%_)))
                                                   (declare (not safe))
                                                   (_%verify-type129551%_
                                                    _%$%g129650129815%_
                                                    __tmp159880))
                                                 (cons _%$%hd129559129586%_
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              ':-)
                                                             (cons _%$%g129650129815%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont155951155952%_
                                               (lambda (_%$%g129657129765%_
                                                        _%$%g129658129767%_)
                                                 (let ((__tmp159881
                                                        (cadr _%sig-contract129549%_)))
                                                   (declare (not safe))
                                                   (_%verify-type129551%_
                                                    _%$%g129657129765%_
                                                    __tmp159881))
                                                 (cons _%$%hd129559129586%_
                                                       _%sig-contract129549%_)))
                                              (_%__kont155953155954%_
                                               (lambda (_%$%g129665129717%_
                                                        _%$%g129666129719%_
                                                        _%$%g129667129720%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%loop129639%_
                                                    _%$%g129665129717%_))))
                                              (_%__kont155955155956%_
                                               (lambda ()
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  _%stx127703%_
                                                  '"invalid interface method implementation; unexpected argument contract"
                                                  _%stx127703%_
                                                  _%arg129547%_))))
                                          (let* ((_%__match155985155986%_
                                                  (lambda (_%$%e129659129745%_
                                                           _%$%hd129660129749%_
                                                           _%$%tl129661129752%_
                                                           _%$%e129662129755%_
                                                           _%$%hd129663129759%_
                                                           _%$%tl129664129762%_)
                                                    (let ((_%$%g129657129765%_
                                                           _%$%hd129663129759%_)
                                                          (_%$%g129658129767%_
                                                           _%$%hd129660129749%_))
                                                      (if (or (gx#free-identifier=?
                                                               _%$%g129658129767%_
                                                               (gx#datum->syntax
                                                                '#f
                                                                ':))
                                                              (gx#free-identifier=?
                                                               _%$%g129658129767%_
                                                               (gx#datum->syntax
                                                                '#f
                                                                '::-))
                                                              (gx#free-identifier=?
                                                               _%$%g129658129767%_
                                                               (gx#datum->syntax
                                                                '#f
                                                                ':?)))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%__kont155951155952%_
                                                             _%$%g129657129765%_
                                                             _%$%g129658129767%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%__kont155953155954%_
                                                             _%$%tl129664129762%_
                                                             _%$%hd129663129759%_
                                                             _%$%hd129660129749%_))))))
                                                 (_%__match155979155980%_
                                                  (lambda (_%$%e129659129745%_
                                                           _%$%hd129660129749%_
                                                           _%$%tl129661129752%_)
                                                    (if (gx#stx-pair?
                                                         _%$%tl129661129752%_)
                                                        (let ((_%$%e129662129755%_
                                                               (gx#syntax-e
                                                                _%$%tl129661129752%_)))
                                                          (let ((_%$%tl129664129762%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##cdr _%$%e129662129755%_))
                        (_%$%hd129663129759%_ (##car _%$%e129662129755%_)))
                    (let ()
                      (declare (not safe))
                      (_%__match155985155986%_
                       _%$%e129659129745%_
                       _%$%hd129660129749%_
                       _%$%tl129661129752%_
                       _%$%e129662129755%_
                       _%$%hd129663129759%_
                       _%$%tl129664129762%_))))
                (let () (declare (not safe)) (_%__kont155955155956%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (if (gx#stx-pair?
                                                 _%__stx155946155948%_)
                                                (let ((_%$%e129651129795%_
                                                       (gx#syntax-e
                                                        _%__stx155946155948%_)))
                                                  (let ((_%$%tl129653129802%_
                                                         (##cdr _%$%e129651129795%_))
                                                        (_%$%hd129652129799%_
                                                         (##car _%$%e129651129795%_)))
                                                    (if (gx#identifier?
                                                         _%$%hd129652129799%_)
                                                        (if (gx#free-identifier=?
                                                             |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g159882_|
                                                             _%$%hd129652129799%_)
                                                            (if (gx#stx-pair?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl129653129802%_)
                        (let ((_%$%e129654129805%_
                               (gx#syntax-e _%$%tl129653129802%_)))
                          (let ((_%$%tl129656129812%_
                                 (##cdr _%$%e129654129805%_))
                                (_%$%hd129655129809%_
                                 (##car _%$%e129654129805%_)))
                            (let ()
                              (declare (not safe))
                              (_%__kont155949155950%_ _%$%hd129655129809%_))))
                        (let () (declare (not safe)) (_%__kont155955155956%_)))
                    (let ()
                      (declare (not safe))
                      (_%__match155979155980%_
                       _%$%e129651129795%_
                       _%$%hd129652129799%_
                       _%$%tl129653129802%_)))
                (let ()
                  (declare (not safe))
                  (_%__match155979155980%_
                   _%$%e129651129795%_
                   _%$%hd129652129799%_
                   _%$%tl129653129802%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%__kont155955155956%_))))))))))))
                    (let ()
                      (declare (not safe))
                      (_%$%loop129564129598%_ _%$%target129561129592%_ '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g129554129575%_ _%$%g129555129579%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g129554129575%_
                                                   _%$%g129555129579%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g129554129575%_
                                           _%$%g129555129579%_))))))
                            (declare (not safe))
                            (_%$%g129553129840%_ _%arg129547%_))))))
                 (_%lambda-head127722%_
                  (lambda (_%self129226%_
                           _%args129228%_
                           _%positionals129229%_
                           _%keywords129230%_
                           _%tail129231%_
                           _%type-id129232%_)
                    (letrec ((_%syntax-error!129234%_
                              (lambda (_%what129543%_ _%detail129545%_)
                                (gx#raise-syntax-error
                                 '#f
                                 (string-append
                                  '"invalid interface method implementation; "
                                  _%what129543%_)
                                 _%stx127703%_
                                 _%args129228%_
                                 _%detail129545%_)))
                             (_%finish129236%_
                              (lambda (_%pos129483%_
                                       _%kws129485%_
                                       _%tail129486%_)
                                (let _%loop129488%_ ((_%rest129491%_
                                                      _%keywords129230%_))
                                  (let* ((_%$%rest129493129503%_
                                          _%rest129491%_)
                                         (_%$%else129495129515%_
                                          (lambda ()
                                            (cons (let ()
                                                    (declare (not safe))
                                                    (_%method-receiver127714%_
                                                     _%self129226%_
                                                     _%type-id129232%_))
                                                  (append (reverse!
                                                           _%pos129483%_)
                                                          (##append
                                                           (reverse!
                                                            _%kws129485%_)
                                                           _%tail129486%_)))))
                                         (_%$%K129497129523%_
                                          (lambda (_%rest129519%_
                                                   _%key129521%_)
                                            (if (memq _%key129521%_
                                                      _%kws129485%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%loop129488%_
                                                   _%rest129519%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%syntax-error!129234%_
                                                   '"missing keyword argument"
                                                   _%key129521%_))))))
                                    (if (pair? _%$%rest129493129503%_)
                                        (let ((_%$%hd129498129527%_
                                               (##car _%$%rest129493129503%_))
                                              (_%$%tl129499129530%_
                                               (##cdr _%$%rest129493129503%_)))
                                          (let ((_%key129533%_
                                                 _%$%hd129498129527%_))
                                            (if (pair? _%$%tl129499129530%_)
                                                (let* ((_%$%tl129501129536%_
                                                        (##cdr _%$%tl129499129530%_))
                                                       (_%rest129540%_
                                                        _%$%tl129501129536%_))
                                                  (declare (not safe))
                                                  (_%$%K129497129523%_
                                                   _%rest129540%_
                                                   _%key129533%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%else129495129515%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else129495129515%_))))))))
                      (let _%loop129238%_ ((_%rest-args129241%_ _%args129228%_)
                                           (_%rest-pos129243%_
                                            _%positionals129229%_)
                                           (_%pos129244%_ '())
                                           (_%kws129245%_ '()))
                        (let* ((_%__stx156000156002%_ _%rest-args129241%_)
                               (_%$%g129253129276%_
                                (lambda ()
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%__stx156000156002%_))))
                          (let ((_%__kont156003156004%_
                                 (lambda (_%$%g129255129423%_
                                          _%$%g129256129425%_)
                                   (let* ((_%$%rest-pos129435129443%_
                                           _%rest-pos129243%_)
                                          (_%$%else129437129455%_
                                           (lambda ()
                                             (let ()
                                               (declare (not safe))
                                               (_%syntax-error!129234%_
                                                '"unexpected positional argument"
                                                _%$%g129256129425%_))))
                                          (_%$%K129439129463%_
                                           (lambda (_%rest-pos129459%_
                                                    _%contract129461%_)
                                             (let ((__tmp159883
                                                    (cons (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%lambda-argument-contract127721%_
                                                             _%$%g129256129425%_
                                                             _%contract129461%_))
                                                          _%pos129244%_)))
                                               (declare (not safe))
                                               (_%loop129238%_
                                                _%$%g129255129423%_
                                                _%rest-pos129459%_
                                                __tmp159883
                                                _%kws129245%_)))))
                                     (if (pair? _%$%rest-pos129435129443%_)
                                         (let ((_%$%hd129440129467%_
                                                (##car _%$%rest-pos129435129443%_))
                                               (_%$%tl129441129470%_
                                                (##cdr _%$%rest-pos129435129443%_)))
                                           (let* ((_%contract129473%_
                                                   _%$%hd129440129467%_)
                                                  (_%rest-pos129476%_
                                                   _%$%tl129441129470%_))
                                             (declare (not safe))
                                             (_%$%K129439129463%_
                                              _%rest-pos129476%_
                                              _%contract129473%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%else129437129455%_))))))
                                (_%__kont156005156006%_
                                 (lambda (_%$%g129260129375%_
                                          _%$%g129261129377%_
                                          _%$%g129262129378%_)
                                   (let ((_%key129392%_
                                          (gx#stx-e _%$%g129262129378%_)))
                                     (if (memq _%key129392%_ _%kws129245%_)
                                         (let ()
                                           (declare (not safe))
                                           (_%syntax-error!129234%_
                                            '"duplicate keyword argument"
                                            _%key129392%_))
                                         (let ((_%$e129397%_
                                                (pgetq _%key129392%_
                                                       _%keywords129230%_)))
                                           (if _%$e129397%_
                                               (let ((__tmp159884
                                                      (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%lambda-argument-contract127721%_
                                                               _%$%g129261129377%_
                                                               _%$e129397%_))
                                                            (cons _%key129392%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%kws129245%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%loop129238%_
                                                  _%$%g129260129375%_
                                                  _%rest-pos129243%_
                                                  _%pos129244%_
                                                  __tmp159884))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%syntax-error!129234%_
                                                  '"unexpected keyword argument"
                                                  _%key129392%_))))))))
                                (_%__kont156007156008%_
                                 (lambda (_%$%g129269129339%_)
                                   (let ()
                                     (declare (not safe))
                                     (_%syntax-error!129234%_
                                      '"missing positional arguments"
                                      _%$%g129269129339%_))))
                                (_%__kont156009156010%_
                                 (lambda (_%$%g129270129316%_)
                                   (if (symbol? _%tail129231%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%finish129236%_
                                          _%pos129244%_
                                          _%kws129245%_
                                          _%$%g129270129316%_))
                                       (let ()
                                         (declare (not safe))
                                         (_%syntax-error!129234%_
                                          '"unexpected tail argument"
                                          _%$%g129270129316%_)))))
                                (_%__kont156011156012%_
                                 (lambda ()
                                   (let ()
                                     (declare (not safe))
                                     (_%syntax-error!129234%_
                                      '"missing positional arguments"
                                      _%rest-pos129243%_))))
                                (_%__kont156013156014%_
                                 (lambda ()
                                   (if (null? _%tail129231%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%finish129236%_
                                          _%pos129244%_
                                          _%kws129245%_
                                          '()))
                                       (let ()
                                         (declare (not safe))
                                         (_%syntax-error!129234%_
                                          '"missing tail argument"
                                          _%tail129231%_)))))
                                (_%__kont156015156016%_
                                 (lambda ()
                                   (let ()
                                     (declare (not safe))
                                     (_%syntax-error!129234%_
                                      '"unexpected formal in lambda"
                                      _%rest-args129241%_)))))
                            (let* ((_%$%g129250129309%_
                                    (lambda ()
                                      (if (gx#stx-null? _%__stx156000156002%_)
                                          (if (pair? _%rest-pos129243%_)
                                              (_%__kont156011156012%_)
                                              (_%__kont156013156014%_))
                                          (_%__kont156015156016%_))))
                                   (_%$%g129249129332%_
                                    (lambda ()
                                      (let ((_%$%g129270129316%_
                                             _%__stx156000156002%_))
                                        (if (gx#identifier?
                                             _%$%g129270129316%_)
                                            (_%__kont156009156010%_
                                             _%$%g129270129316%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g129250129309%_))))))
                                   (_%$%g129248129348%_
                                    (lambda ()
                                      (let ((_%$%g129269129339%_
                                             _%__stx156000156002%_))
                                        (if (and (gx#identifier?
                                                  _%$%g129269129339%_)
                                                 (pair? _%rest-pos129243%_))
                                            (_%__kont156007156008%_
                                             _%$%g129269129339%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g129249129332%_))))))
                                   (_%__match156035156036%_
                                    (lambda (_%$%e129263129355%_
                                             _%$%hd129264129359%_
                                             _%$%tl129265129362%_
                                             _%$%e129266129365%_
                                             _%$%hd129267129369%_
                                             _%$%tl129268129372%_)
                                      (let ((_%$%g129260129375%_
                                             _%$%tl129268129372%_)
                                            (_%$%g129261129377%_
                                             _%$%hd129267129369%_)
                                            (_%$%g129262129378%_
                                             _%$%hd129264129359%_))
                                        (if (and (gx#stx-keyword?
                                                  _%$%g129262129378%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%lambda-argument?127720%_
                                                    _%$%g129261129377%_)))
                                            (_%__kont156005156006%_
                                             _%$%g129260129375%_
                                             _%$%g129261129377%_
                                             _%$%g129262129378%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g129248129348%_))))))
                                   (_%__match156029156030%_
                                    (lambda (_%$%e129263129355%_
                                             _%$%hd129264129359%_
                                             _%$%tl129265129362%_)
                                      (if (gx#stx-pair? _%$%tl129265129362%_)
                                          (let ((_%$%e129266129365%_
                                                 (gx#syntax-e
                                                  _%$%tl129265129362%_)))
                                            (let ((_%$%tl129268129372%_
                                                   (##cdr _%$%e129266129365%_))
                                                  (_%$%hd129267129369%_
                                                   (##car _%$%e129266129365%_)))
                                              (_%__match156035156036%_
                                               _%$%e129263129355%_
                                               _%$%hd129264129359%_
                                               _%$%tl129265129362%_
                                               _%$%e129266129365%_
                                               _%$%hd129267129369%_
                                               _%$%tl129268129372%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g129248129348%_)))))
                                   (_%__match156023156024%_
                                    (lambda (_%$%e129257129413%_
                                             _%$%hd129258129417%_
                                             _%$%tl129259129420%_)
                                      (let ((_%$%g129255129423%_
                                             _%$%tl129259129420%_)
                                            (_%$%g129256129425%_
                                             _%$%hd129258129417%_))
                                        (if (let ()
                                              (declare (not safe))
                                              (_%lambda-argument?127720%_
                                               _%$%g129256129425%_))
                                            (_%__kont156003156004%_
                                             _%$%g129255129423%_
                                             _%$%g129256129425%_)
                                            (_%__match156029156030%_
                                             _%$%e129257129413%_
                                             _%$%hd129258129417%_
                                             _%$%tl129259129420%_))))))
                              (if (gx#stx-pair? _%__stx156000156002%_)
                                  (let ((_%$%e129257129413%_
                                         (gx#syntax-e _%__stx156000156002%_)))
                                    (let ((_%$%tl129259129420%_
                                           (##cdr _%$%e129257129413%_))
                                          (_%$%hd129258129417%_
                                           (##car _%$%e129257129413%_)))
                                      (_%__match156023156024%_
                                       _%$%e129257129413%_
                                       _%$%hd129258129417%_
                                       _%$%tl129259129420%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g129248129348%_))))))))))
                 (_%generate-class-method127723%_
                  (lambda (_%method-id127922%_
                           _%type-id127924%_
                           _%impl127925%_
                           _%rest127926%_)
                    (let* ((_%__stx156044156046%_ _%impl127925%_)
                           (_%$%g127930127994%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx156044156046%_))))
                      (let ((_%__kont156047156048%_
                             (lambda (_%$%g127932128862%_
                                      _%$%g127933128864%_
                                      _%$%g127934128865%_
                                      _%$%g127935128866%_)
                               (let* ((_%$%g128891128899%_
                                       (lambda (_%$%g128892128895%_)
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g128892128895%_)))
                                      (_%$%g128890129218%_
                                       (lambda (_%$%g128892128903%_)
                                         (let* ((_%$%g128918128926%_
                                                 (lambda (_%$%g128919128922%_)
                                                   (gx#raise-syntax-error
                                                    '#f
                                                    '"Bad syntax; invalid match target"
                                                    _%$%g128919128922%_)))
                                                (_%$%g128917129214%_
                                                 (lambda (_%$%g128919128930%_)
                                                   (let* ((_%$%g128946128963%_
                                                           (lambda (_%$%g128947128959%_)
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%$%g128947128959%_)))
                                                          (_%$%g128945129202%_
                                                           (lambda (_%$%g128947128967%_)
                                                             (if (gx#stx-pair/null?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g128947128967%_)
                         (let ((_g159885_
                                (gx#syntax-split-splice
                                 _%$%g128947128967%_
                                 '0)))
                           (begin
                             (let ((_g159886_
                                    (if (##values? _g159885_)
                                        (##values-length _g159885_)
                                        1)))
                               (if (not (##fx= _g159886_ 2))
                                   (error "Context expects 2 values"
                                          _g159886_)))
                             (let ((_%$%target128949128970%_
                                    (##values-ref _g159885_ 0))
                                   (_%$%tl128951128973%_
                                    (##values-ref _g159885_ 1)))
                               (if (gx#stx-null? _%$%tl128951128973%_)
                                   (letrec ((_%$%loop128952128976%_
                                             (lambda (_%$%hd128950128980%_
                                                      _%$%body128956128983%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd128950128980%_)
                                                   (let ((_%$%e128953128985%_
                                                          (gx#syntax-e
                                                           _%$%hd128950128980%_)))
                                                     (let ((_%$%lp-hd128954128989%_
                                                            (##car _%$%e128953128985%_))
                                                           (_%$%lp-tl128955128992%_
                                                            (##cdr _%$%e128953128985%_)))
                                                       (let ((__tmp159887
                                                              (cons _%$%lp-hd128954128989%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%body128956128983%_)))
                 (declare (not safe))
                 (_%$%loop128952128976%_
                  _%$%lp-tl128955128992%_
                  __tmp159887))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let* ((_%$%body128957128995%_
                                                           (reverse _%$%body128956128983%_))
                                                          (_%$%g129015129023%_
                                                           (lambda (_%$%g129016129019%_)
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%$%g129016129019%_)))
                                                          (_%$%g129014129190%_
                                                           (lambda (_%$%g129016129027%_)
                                                             (let* ((_%$%g129043129060%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (lambda (_%$%g129044129056%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g129044129056%_)))
                            (_%$%g129042129186%_
                             (lambda (_%$%g129044129064%_)
                               (if (gx#stx-pair/null? _%$%g129044129064%_)
                                   (let ((_g159888_
                                          (gx#syntax-split-splice
                                           _%$%g129044129064%_
                                           '0)))
                                     (begin
                                       (let ((_g159889_
                                              (if (##values? _g159888_)
                                                  (##values-length _g159888_)
                                                  1)))
                                         (if (not (##fx= _g159889_ 2))
                                             (error "Context expects 2 values"
                                                    _g159889_)))
                                       (let ((_%$%target129046129067%_
                                              (##values-ref _g159888_ 0))
                                             (_%$%tl129048129070%_
                                              (##values-ref _g159888_ 1)))
                                         (if (gx#stx-null?
                                              _%$%tl129048129070%_)
                                             (letrec ((_%$%loop129049129073%_
                                                       (lambda (_%$%hd129047129077%_
                                                                _%$%rest129053129080%_)
                                                         (if (gx#stx-pair?
                                                              _%$%hd129047129077%_)
                                                             (let ((_%$%e129050129082%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%hd129047129077%_)))
                       (let ((_%$%lp-hd129051129086%_
                              (##car _%$%e129050129082%_))
                             (_%$%lp-tl129052129089%_
                              (##cdr _%$%e129050129082%_)))
                         (let ((__tmp159890
                                (cons _%$%lp-hd129051129086%_
                                      _%$%rest129053129080%_)))
                           (declare (not safe))
                           (_%$%loop129049129073%_
                            _%$%lp-tl129052129089%_
                            __tmp159890))))
                     (let* ((_%$%rest129054129092%_
                             (reverse _%$%rest129053129080%_))
                            (_%$%g129112129120%_
                             (lambda (_%$%g129113129116%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g129113129116%_)))
                            (_%$%g129111129182%_
                             (lambda (_%$%g129113129124%_)
                               (let* ((_%$%g129140129148%_
                                       (lambda (_%$%g129141129144%_)
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g129141129144%_)))
                                      (_%$%g129139129178%_
                                       (lambda (_%$%g129141129152%_)
                                         (cons (gx#datum->syntax
                                                '#f
                                                'defmethod)
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            '@method~)
                                                           (cons _%$%g129113129124%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%g129141129152%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%$%g129016129027%_
                                                           (foldr (lambda (_%$%g129169129172%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   _%$%g129170129175%_)
                            (cons _%$%g129169129172%_ _%$%g129170129175%_))
                          '()
                          _%$%rest129054129092%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (declare (not safe))
                                 (_%$%g129139129178%_ _%type-id127924%_)))))
                       (declare (not safe))
                       (_%$%g129111129182%_ _%method-id127922%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%loop129049129073%_
                                                  _%$%target129046129067%_
                                                  '())))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g129043129060%_
                                                _%$%g129044129064%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g129043129060%_
                                      _%$%g129044129064%_))))))
                       (declare (not safe))
                       (_%$%g129042129186%_ _%rest127926%_))))
                  (__tmp159891
                   (gx#stx-wrap-source
                    (cons (gx#datum->syntax '#f 'lambda/c)
                          (cons (cons _%$%g128919128930%_ _%$%g127933128864%_)
                                (foldr (lambda (_%$%g129193129196%_
                                                _%$%g129194129199%_)
                                         (cons _%$%g129193129196%_
                                               _%$%g129194129199%_))
                                       '()
                                       _%$%body128957128995%_)))
                    (gx#stx-source _%stx127703%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (_%$%g129014129190%_
                                                      __tmp159891))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop128952128976%_
                                        _%$%target128949128970%_
                                        '())))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g128946128963%_
                                      _%$%g128947128967%_))))))
                         (let ()
                           (declare (not safe))
                           (_%$%g128946128963%_ _%$%g128947128967%_)))))
                  (__tmp159892
                   (let ((__tmp159893
                          (foldr (lambda (_%$%g129205129208%_
                                          _%$%g129206129211%_)
                                   (cons _%$%g129205129208%_
                                         _%$%g129206129211%_))
                                 '()
                                 _%$%g127932128862%_)))
                     (declare (not safe))
                     (_%method-body127715%_
                      _%$%g128892128903%_
                      __tmp159893
                      '#f))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (_%$%g128945129202%_
                                                      __tmp159892))))
                                                (__tmp159894
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%method-receiver127714%_
                                                    _%$%g127934128865%_
                                                    _%type-id127924%_))))
                                           (declare (not safe))
                                           (_%$%g128917129214%_ __tmp159894))))
                                      (__tmp159895
                                       (let ()
                                         (declare (not safe))
                                         (_%lambda-receiver127716%_
                                          _%$%g127934128865%_))))
                                 (declare (not safe))
                                 (_%$%g128890129218%_ __tmp159895))))
                            (_%__kont156051156052%_
                             (lambda (_%$%g127954128255%_
                                      _%$%g127955128257%_
                                      _%$%g127956128258%_
                                      _%$%g127957128259%_)
                               (let* ((_%$%g128288128305%_
                                       (lambda (_%$%g128289128301%_)
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g128289128301%_)))
                                      (_%$%g128287128785%_
                                       (lambda (_%$%g128289128309%_)
                                         (if (gx#stx-pair/null?
                                              _%$%g128289128309%_)
                                             (let ((_g159896_
                                                    (gx#syntax-split-splice
                                                     _%$%g128289128309%_
                                                     '0)))
                                               (begin
                                                 (let ((_g159897_
                                                        (if (##values?
                                                             _g159896_)
                                                            (##values-length
                                                             _g159896_)
                                                            1)))
                                                   (if (not (##fx= _g159897_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           2))
               (error "Context expects 2 values" _g159897_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%target128291128312%_
                                                        (##values-ref
                                                         _g159896_
                                                         0))
                                                       (_%$%tl128293128315%_
                                                        (##values-ref
                                                         _g159896_
                                                         1)))
                                                   (if (gx#stx-null?
                                                        _%$%tl128293128315%_)
                                                       (letrec ((_%$%loop128294128318%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (lambda (_%$%hd128292128322%_
                                  _%$%receiver128298128325%_)
                           (if (gx#stx-pair? _%$%hd128292128322%_)
                               (let ((_%$%e128295128327%_
                                      (gx#syntax-e _%$%hd128292128322%_)))
                                 (let ((_%$%lp-hd128296128331%_
                                        (##car _%$%e128295128327%_))
                                       (_%$%lp-tl128297128334%_
                                        (##cdr _%$%e128295128327%_)))
                                   (let ((__tmp159898
                                          (cons _%$%lp-hd128296128331%_
                                                _%$%receiver128298128325%_)))
                                     (declare (not safe))
                                     (_%$%loop128294128318%_
                                      _%$%lp-tl128297128334%_
                                      __tmp159898))))
                               (let* ((_%$%receiver128299128337%_
                                       (reverse _%$%receiver128298128325%_))
                                      (_%$%g128356128382%_
                                       (lambda (_%$%g128357128378%_)
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g128357128378%_)))
                                      (_%$%g128355128749%_
                                       (lambda (_%$%g128357128386%_)
                                         (if (gx#stx-pair/null?
                                              _%$%g128357128386%_)
                                             (let ((_g159899_
                                                    (gx#syntax-split-splice
                                                     _%$%g128357128386%_
                                                     '0)))
                                               (begin
                                                 (let ((_g159900_
                                                        (if (##values?
                                                             _g159899_)
                                                            (##values-length
                                                             _g159899_)
                                                            1)))
                                                   (if (not (##fx= _g159900_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           2))
               (error "Context expects 2 values" _g159900_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%target128359128389%_
                                                        (##values-ref
                                                         _g159899_
                                                         0))
                                                       (_%$%tl128361128392%_
                                                        (##values-ref
                                                         _g159899_
                                                         1)))
                                                   (if (gx#stx-null?
                                                        _%$%tl128361128392%_)
                                                       (letrec ((_%$%loop128362128395%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (lambda (_%$%hd128360128399%_ _%$%body128366128402%_)
                           (if (gx#stx-pair? _%$%hd128360128399%_)
                               (let ((_%$%e128363128404%_
                                      (gx#syntax-e _%$%hd128360128399%_)))
                                 (let ((_%$%lp-hd128364128408%_
                                        (##car _%$%e128363128404%_))
                                       (_%$%lp-tl128365128411%_
                                        (##cdr _%$%e128363128404%_)))
                                   (if (gx#stx-pair/null?
                                        _%$%lp-hd128364128408%_)
                                       (let ((_g159901_
                                              (gx#syntax-split-splice
                                               _%$%lp-hd128364128408%_
                                               '0)))
                                         (begin
                                           (let ((_g159902_
                                                  (if (##values? _g159901_)
                                                      (##values-length
                                                       _g159901_)
                                                      1)))
                                             (if (not (##fx= _g159902_ 2))
                                                 (error "Context expects 2 values"
                                                        _g159902_)))
                                           (let ((_%$%target128368128414%_
                                                  (##values-ref _g159901_ 0))
                                                 (_%$%tl128370128417%_
                                                  (##values-ref _g159901_ 1)))
                                             (if (gx#stx-null?
                                                  _%$%tl128370128417%_)
                                                 (letrec ((_%$%loop128371128420%_
                                                           (lambda (_%$%hd128369128424%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%body128375128427%_)
                     (if (gx#stx-pair? _%$%hd128369128424%_)
                         (let ((_%$%e128372128429%_
                                (gx#syntax-e _%$%hd128369128424%_)))
                           (let ((_%$%lp-hd128373128433%_
                                  (##car _%$%e128372128429%_))
                                 (_%$%lp-tl128374128436%_
                                  (##cdr _%$%e128372128429%_)))
                             (let ((__tmp159903
                                    (cons _%$%lp-hd128373128433%_
                                          _%$%body128375128427%_)))
                               (declare (not safe))
                               (_%$%loop128371128420%_
                                _%$%lp-tl128374128436%_
                                __tmp159903))))
                         (let* ((_%$%body128376128439%_
                                 (reverse _%$%body128375128427%_))
                                (__tmp159904
                                 (cons _%$%body128376128439%_
                                       _%$%body128366128402%_)))
                           (declare (not safe))
                           (_%$%loop128362128395%_
                            _%$%lp-tl128365128411%_
                            __tmp159904))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%loop128371128420%_
                                                      _%$%target128368128414%_
                                                      '())))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g128356128382%_
                                                    _%$%g128357128386%_))))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g128356128382%_
                                          _%$%g128357128386%_)))))
                               (let* ((_%$%body128367128442%_
                                       (reverse _%$%body128366128402%_))
                                      (_%$%g128462128479%_
                                       (lambda (_%$%g128463128475%_)
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g128463128475%_)))
                                      (_%$%g128461128732%_
                                       (lambda (_%$%g128463128483%_)
                                         (if (gx#stx-pair/null?
                                              _%$%g128463128483%_)
                                             (let ((_g159905_
                                                    (gx#syntax-split-splice
                                                     _%$%g128463128483%_
                                                     '0)))
                                               (begin
                                                 (let ((_g159906_
                                                        (if (##values?
                                                             _g159905_)
                                                            (##values-length
                                                             _g159905_)
                                                            1)))
                                                   (if (not (##fx= _g159906_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           2))
               (error "Context expects 2 values" _g159906_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%target128465128486%_
                                                        (##values-ref
                                                         _g159905_
                                                         0))
                                                       (_%$%tl128467128489%_
                                                        (##values-ref
                                                         _g159905_
                                                         1)))
                                                   (if (gx#stx-null?
                                                        _%$%tl128467128489%_)
                                                       (letrec ((_%$%loop128468128492%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (lambda (_%$%hd128466128496%_ _%$%self128472128499%_)
                           (if (gx#stx-pair? _%$%hd128466128496%_)
                               (let ((_%$%e128469128501%_
                                      (gx#syntax-e _%$%hd128466128496%_)))
                                 (let ((_%$%lp-hd128470128505%_
                                        (##car _%$%e128469128501%_))
                                       (_%$%lp-tl128471128508%_
                                        (##cdr _%$%e128469128501%_)))
                                   (let ((__tmp159907
                                          (cons _%$%lp-hd128470128505%_
                                                _%$%self128472128499%_)))
                                     (declare (not safe))
                                     (_%$%loop128468128492%_
                                      _%$%lp-tl128471128508%_
                                      __tmp159907))))
                               (let* ((_%$%self128473128511%_
                                       (reverse _%$%self128472128499%_))
                                      (_%$%g128531128539%_
                                       (lambda (_%$%g128532128535%_)
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g128532128535%_)))
                                      (_%$%g128530128706%_
                                       (lambda (_%$%g128532128543%_)
                                         (let* ((_%$%g128559128576%_
                                                 (lambda (_%$%g128560128572%_)
                                                   (gx#raise-syntax-error
                                                    '#f
                                                    '"Bad syntax; invalid match target"
                                                    _%$%g128560128572%_)))
                                                (_%$%g128558128702%_
                                                 (lambda (_%$%g128560128580%_)
                                                   (if (gx#stx-pair/null?
                                                        _%$%g128560128580%_)
                                                       (let ((_g159908_
                                                              (gx#syntax-split-splice
                                                               _%$%g128560128580%_
                                                               '0)))
                                                         (begin
                                                           (let ((_g159909_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (if (##values? _g159908_)
                              (##values-length _g159908_)
                              1)))
                     (if (not (##fx= _g159909_ 2))
                         (error "Context expects 2 values" _g159909_)))
                   (let ((_%$%target128562128583%_ (##values-ref _g159908_ 0))
                         (_%$%tl128564128586%_ (##values-ref _g159908_ 1)))
                     (if (gx#stx-null? _%$%tl128564128586%_)
                         (letrec ((_%$%loop128565128589%_
                                   (lambda (_%$%hd128563128593%_
                                            _%$%rest128569128596%_)
                                     (if (gx#stx-pair? _%$%hd128563128593%_)
                                         (let ((_%$%e128566128598%_
                                                (gx#syntax-e
                                                 _%$%hd128563128593%_)))
                                           (let ((_%$%lp-hd128567128602%_
                                                  (##car _%$%e128566128598%_))
                                                 (_%$%lp-tl128568128605%_
                                                  (##cdr _%$%e128566128598%_)))
                                             (let ((__tmp159910
                                                    (cons _%$%lp-hd128567128602%_
                                                          _%$%rest128569128596%_)))
                                               (declare (not safe))
                                               (_%$%loop128565128589%_
                                                _%$%lp-tl128568128605%_
                                                __tmp159910))))
                                         (let* ((_%$%rest128570128608%_
                                                 (reverse _%$%rest128569128596%_))
                                                (_%$%g128628128636%_
                                                 (lambda (_%$%g128629128632%_)
                                                   (gx#raise-syntax-error
                                                    '#f
                                                    '"Bad syntax; invalid match target"
                                                    _%$%g128629128632%_)))
                                                (_%$%g128627128698%_
                                                 (lambda (_%$%g128629128640%_)
                                                   (let* ((_%$%g128656128664%_
                                                           (lambda (_%$%g128657128660%_)
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%$%g128657128660%_)))
                                                          (_%$%g128655128694%_
                                                           (lambda (_%$%g128657128668%_)
                                                             (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'defmethod)
                           (cons (cons (gx#datum->syntax '#f '@method~)
                                       (cons _%$%g128629128640%_
                                             (cons _%$%g128657128668%_ '())))
                                 (cons _%$%g128532128543%_
                                       (foldr (lambda (_%$%g128685128688%_
                                                       _%$%g128686128691%_)
                                                (cons _%$%g128685128688%_
                                                      _%$%g128686128691%_))
                                              '()
                                              _%$%rest128570128608%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (_%$%g128655128694%_
                                                      _%type-id127924%_)))))
                                           (declare (not safe))
                                           (_%$%g128627128698%_
                                            _%method-id127922%_))))))
                           (let ()
                             (declare (not safe))
                             (_%$%loop128565128589%_
                              _%$%target128562128583%_
                              '())))
                         (let ()
                           (declare (not safe))
                           (_%$%g128559128576%_ _%$%g128560128580%_))))))
               (let ()
                 (declare (not safe))
                 (_%$%g128559128576%_ _%$%g128560128580%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (declare (not safe))
                                           (_%$%g128558128702%_
                                            _%rest127926%_))))
                                      (__tmp159911
                                       (gx#stx-wrap-source
                                        (cons (gx#datum->syntax
                                               '#f
                                               'case-lambda/c)
                                              (begin
                                                (gx#syntax-check-splice-targets
                                                 _%$%body128367128442%_
                                                 _%$%g127955128257%_
                                                 _%$%self128473128511%_)
                                                (foldr (lambda (_%$%g128709128716%_
                                                                _%$%g128710128719%_
                                                                _%$%g128711128721%_
                                                                _%$%g128712128723%_)
                                                         (cons (cons (cons _%$%g128711128721%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   _%$%g128710128719%_)
                             (foldr (lambda (_%$%g128713128726%_
                                             _%$%g128714128729%_)
                                      (cons _%$%g128713128726%_
                                            _%$%g128714128729%_))
                                    '()
                                    _%$%g128709128716%_))
                       _%$%g128712128723%_))
               '()
               _%$%body128367128442%_
               _%$%g127955128257%_
               _%$%self128473128511%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (gx#stx-source _%stx127703%_))))
                                 (declare (not safe))
                                 (_%$%g128530128706%_ __tmp159911))))))
                 (let ()
                   (declare (not safe))
                   (_%$%loop128468128492%_ _%$%target128465128486%_ '())))
               (let ()
                 (declare (not safe))
                 (_%$%g128462128479%_ _%$%g128463128483%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g128462128479%_
                                                _%$%g128463128483%_)))))
                                      (__tmp159912
                                       (gx#stx-map
                                        (lambda (_%$%g128735128737%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%method-receiver127714%_
                                             _%$%g128735128737%_
                                             _%type-id127924%_)))
                                        (foldr (lambda (_%$%g128740128743%_
                                                        _%$%g128741128746%_)
                                                 (cons _%$%g128740128743%_
                                                       _%$%g128741128746%_))
                                               '()
                                               _%$%g127956128258%_))))
                                 (declare (not safe))
                                 (_%$%g128461128732%_ __tmp159912))))))
                 (let ()
                   (declare (not safe))
                   (_%$%loop128362128395%_ _%$%target128359128389%_ '())))
               (let ()
                 (declare (not safe))
                 (_%$%g128356128382%_ _%$%g128357128386%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g128356128382%_
                                                _%$%g128357128386%_)))))
                                      (__tmp159913
                                       (gx#stx-map
                                        (lambda (_%$%g128752128755%_
                                                 _%$%g128753128758%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%method-body127715%_
                                             _%$%g128752128755%_
                                             _%$%g128753128758%_
                                             '#f)))
                                        (foldr (lambda (_%$%g128760128763%_
                                                        _%$%g128761128766%_)
                                                 (cons _%$%g128760128763%_
                                                       _%$%g128761128766%_))
                                               '()
                                               _%$%receiver128299128337%_)
                                        (foldr (lambda (_%$%g128768128773%_
                                                        _%$%g128769128776%_)
                                                 (cons (foldr (lambda (_%$%g128770128779%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g128771128782%_)
                        (cons _%$%g128770128779%_ _%$%g128771128782%_))
                      '()
                      _%$%g128768128773%_)
               _%$%g128769128776%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '()
                                               _%$%g127954128255%_))))
                                 (declare (not safe))
                                 (_%$%g128355128749%_ __tmp159913))))))
                 (let ()
                   (declare (not safe))
                   (_%$%loop128294128318%_ _%$%target128291128312%_ '())))
               (let ()
                 (declare (not safe))
                 (_%$%g128288128305%_ _%$%g128289128309%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g128288128305%_
                                                _%$%g128289128309%_)))))
                                      (__tmp159914
                                       (gx#stx-map
                                        _%lambda-receiver127716%_
                                        (foldr (lambda (_%$%g128788128791%_
                                                        _%$%g128789128794%_)
                                                 (cons _%$%g128788128791%_
                                                       _%$%g128789128794%_))
                                               '()
                                               _%$%g127956128258%_))))
                                 (declare (not safe))
                                 (_%$%g128287128785%_ __tmp159914))))
                            (_%__kont156055156056%_
                             (lambda ()
                               (let* ((_%$%g128005128037%_
                                       (lambda (_%$%g128006128033%_)
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g128006128033%_)))
                                      (_%$%g128004128154%_
                                       (lambda (_%$%g128006128041%_)
                                         (if (gx#stx-pair? _%$%g128006128041%_)
                                             (let ((_%$%e128011128044%_
                                                    (gx#syntax-e
                                                     _%$%g128006128041%_)))
                                               (let ((_%$%hd128012128048%_
                                                      (##car _%$%e128011128044%_))
                                                     (_%$%tl128013128051%_
                                                      (##cdr _%$%e128011128044%_)))
                                                 (if (gx#stx-pair?
                                                      _%$%tl128013128051%_)
                                                     (let ((_%$%e128014128054%_
                                                            (gx#syntax-e
                                                             _%$%tl128013128051%_)))
                                                       (let ((_%$%hd128015128058%_
                                                              (##car _%$%e128014128054%_))
                                                             (_%$%tl128016128061%_
                                                              (##cdr _%$%e128014128054%_)))
                                                         (if (gx#stx-pair?
                                                              _%$%tl128016128061%_)
                                                             (let ((_%$%e128017128064%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%tl128016128061%_)))
                       (let ((_%$%hd128018128068%_ (##car _%$%e128017128064%_))
                             (_%$%tl128019128071%_
                              (##cdr _%$%e128017128064%_)))
                         (if (gx#stx-pair? _%$%tl128019128071%_)
                             (let ((_%$%e128020128074%_
                                    (gx#syntax-e _%$%tl128019128071%_)))
                               (let ((_%$%hd128021128078%_
                                      (##car _%$%e128020128074%_))
                                     (_%$%tl128022128081%_
                                      (##cdr _%$%e128020128074%_)))
                                 (if (gx#stx-pair/null? _%$%hd128021128078%_)
                                     (let ((_g159915_
                                            (gx#syntax-split-splice
                                             _%$%hd128021128078%_
                                             '0)))
                                       (begin
                                         (let ((_g159916_
                                                (if (##values? _g159915_)
                                                    (##values-length _g159915_)
                                                    1)))
                                           (if (not (##fx= _g159916_ 2))
                                               (error "Context expects 2 values"
                                                      _g159916_)))
                                         (let ((_%$%target128023128084%_
                                                (##values-ref _g159915_ 0))
                                               (_%$%tl128025128087%_
                                                (##values-ref _g159915_ 1)))
                                           (if (gx#stx-null?
                                                _%$%tl128025128087%_)
                                               (letrec ((_%$%loop128026128090%_
                                                         (lambda (_%$%hd128024128094%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%rest128030128097%_)
                   (if (gx#stx-pair? _%$%hd128024128094%_)
                       (let ((_%$%e128027128099%_
                              (gx#syntax-e _%$%hd128024128094%_)))
                         (let ((_%$%lp-hd128028128103%_
                                (##car _%$%e128027128099%_))
                               (_%$%lp-tl128029128106%_
                                (##cdr _%$%e128027128099%_)))
                           (let ((__tmp159917
                                  (cons _%$%lp-hd128028128103%_
                                        _%$%rest128030128097%_)))
                             (declare (not safe))
                             (_%$%loop128026128090%_
                              _%$%lp-tl128029128106%_
                              __tmp159917))))
                       (let ((_%$%rest128031128109%_
                              (reverse _%$%rest128030128097%_)))
                         (if (gx#stx-null? _%$%tl128022128081%_)
                             (cons (gx#datum->syntax '#f 'defmethod)
                                   (cons (cons (gx#datum->syntax '#f '@method~)
                                               (cons _%$%hd128012128048%_
                                                     (cons _%$%hd128015128058%_
                                                           '())))
                                         (cons _%$%hd128018128068%_
                                               (foldr (lambda (_%$%g128145128148%_
                                                               _%$%g128146128151%_)
                                                        (cons _%$%g128145128148%_
                                                              _%$%g128146128151%_))
                                                      '()
                                                      _%$%rest128031128109%_))))
                             (let ()
                               (declare (not safe))
                               (_%$%g128005128037%_ _%$%g128006128041%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%loop128026128090%_
                                                    _%$%target128023128084%_
                                                    '())))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g128005128037%_
                                                  _%$%g128006128041%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g128005128037%_
                                        _%$%g128006128041%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g128005128037%_ _%$%g128006128041%_)))))
                     (let ()
                       (declare (not safe))
                       (_%$%g128005128037%_ _%$%g128006128041%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g128005128037%_
                                                        _%$%g128006128041%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g128005128037%_
                                                _%$%g128006128041%_)))))
                                      (__tmp159918
                                       (list _%method-id127922%_
                                             _%type-id127924%_
                                             _%impl127925%_
                                             _%rest127926%_)))
                                 (declare (not safe))
                                 (_%$%g128004128154%_ __tmp159918)))))
                        (let* ((_%$%g127929128158%_
                                (lambda () (_%__kont156055156056%_)))
                               (_%__match156097156098%_
                                (lambda (_%$%e127958128165%_
                                         _%$%hd127959128169%_
                                         _%$%tl127960128172%_
                                         _%__splice156053156054%_
                                         _%$%target127961128175%_
                                         _%$%tl127963128178%_)
                                  (letrec ((_%$%loop127964128181%_
                                            (lambda (_%$%hd127962128185%_
                                                     _%$%body127968128188%_
                                                     _%$%args127969128189%_
                                                     _%$%self127970128190%_)
                                              (if (gx#stx-pair?
                                                   _%$%hd127962128185%_)
                                                  (let ((_%$%e127965128192%_
                                                         (gx#syntax-e
                                                          _%$%hd127962128185%_)))
                                                    (let ((_%$%lp-tl127967128199%_
                                                           (##cdr _%$%e127965128192%_))
                                                          (_%$%lp-hd127966128196%_
                                                           (##car _%$%e127965128192%_)))
                                                      (if (gx#stx-pair?
                                                           _%$%lp-hd127966128196%_)
                                                          (let ((_%$%e127974128202%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%lp-hd127966128196%_)))
                    (let ((_%$%tl127976128209%_ (##cdr _%$%e127974128202%_))
                          (_%$%hd127975128206%_ (##car _%$%e127974128202%_)))
                      (if (gx#stx-pair? _%$%hd127975128206%_)
                          (let ((_%$%e127977128212%_
                                 (gx#syntax-e _%$%hd127975128206%_)))
                            (let ((_%$%tl127979128219%_
                                   (##cdr _%$%e127977128212%_))
                                  (_%$%hd127978128216%_
                                   (##car _%$%e127977128212%_)))
                              (if (gx#stx-pair/null? _%$%tl127976128209%_)
                                  (let ((_g159919_
                                         (gx#syntax-split-splice
                                          _%$%tl127976128209%_
                                          '0)))
                                    (begin
                                      (let ((_g159920_
                                             (if (##values? _g159919_)
                                                 (##values-length _g159919_)
                                                 1)))
                                        (if (not (##fx= _g159920_ 2))
                                            (error "Context expects 2 values"
                                                   _g159920_)))
                                      (let ((_%$%target127980128222%_
                                             (##values-ref _g159919_ 0))
                                            (_%$%tl127982128225%_
                                             (##values-ref _g159919_ 1)))
                                        (if (gx#stx-null? _%$%tl127982128225%_)
                                            (letrec ((_%$%loop127983128228%_
                                                      (lambda (_%$%hd127981128232%_
                                                               _%$%body127987128235%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd127981128232%_)
                                                            (let ((_%$%e127984128237%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd127981128232%_)))
                      (let ((_%$%lp-hd127985128241%_
                             (##car _%$%e127984128237%_))
                            (_%$%lp-tl127986128244%_
                             (##cdr _%$%e127984128237%_)))
                        (let ((__tmp159921
                               (cons _%$%lp-hd127985128241%_
                                     _%$%body127987128235%_)))
                          (declare (not safe))
                          (_%$%loop127983128228%_
                           _%$%lp-tl127986128244%_
                           __tmp159921))))
                    (let ((_%$%body127988128247%_
                           (reverse _%$%body127987128235%_)))
                      (let ((__tmp159924
                             (cons _%$%body127988128247%_
                                   _%$%body127968128188%_))
                            (__tmp159923
                             (cons _%$%tl127979128219%_
                                   _%$%args127969128189%_))
                            (__tmp159922
                             (cons _%$%hd127978128216%_
                                   _%$%self127970128190%_)))
                        (declare (not safe))
                        (_%$%loop127964128181%_
                         _%$%lp-tl127967128199%_
                         __tmp159924
                         __tmp159923
                         __tmp159922)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop127983128228%_
                                                 _%$%target127980128222%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g127929128158%_))))))
                                  (_%__kont156055156056%_))))
                          (_%__kont156055156056%_))))
                  (_%__kont156055156056%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%self127973128253%_
                                                         (reverse _%$%self127970128190%_))
                                                        (_%$%args127972128252%_
                                                         (reverse _%$%args127969128189%_))
                                                        (_%$%body127971128250%_
                                                         (reverse _%$%body127968128188%_)))
                                                    (let ((_%$%g127954128255%_
                                                           _%$%body127971128250%_)
                                                          (_%$%g127955128257%_
                                                           _%$%args127972128252%_)
                                                          (_%$%g127956128258%_
                                                           _%$%self127973128253%_)
                                                          (_%$%g127957128259%_
                                                           _%$%hd127959128169%_))
                                                      (if (and (gx#identifier?
                                                                _%$%g127957128259%_)
                                                               (or (gx#free-identifier=?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%g127957128259%_
                            (gx#datum->syntax '#f 'case-lambda/c))
                           (gx#free-identifier=?
                            _%$%g127957128259%_
                            (gx#datum->syntax '#f 'case-lambda)))
                       (gx#stx-map
                        _%method-receiver?127713%_
                        (foldr (lambda (_%$%g128279128282%_
                                        _%$%g128280128285%_)
                                 (cons _%$%g128279128282%_
                                       _%$%g128280128285%_))
                               '()
                               _%$%g127956128258%_)))
                  (_%__kont156051156052%_
                   _%$%g127954128255%_
                   _%$%g127955128257%_
                   _%$%g127956128258%_
                   _%$%g127957128259%_)
                  (_%__kont156055156056%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (let ()
                                      (declare (not safe))
                                      (_%$%loop127964128181%_
                                       _%$%target127961128175%_
                                       '()
                                       '()
                                       '())))))
                               (_%__match156089156090%_
                                (lambda (_%$%e127958128165%_
                                         _%$%hd127959128169%_
                                         _%$%tl127960128172%_)
                                  (if (gx#stx-pair/null? _%$%tl127960128172%_)
                                      (let ((_%__splice156053156054%_
                                             (gx#syntax-split-splice->vector
                                              _%$%tl127960128172%_
                                              '0)))
                                        (let ((_%$%tl127963128178%_
                                               (##vector-ref
                                                _%__splice156053156054%_
                                                '1))
                                              (_%$%target127961128175%_
                                               (##vector-ref
                                                _%__splice156053156054%_
                                                '0)))
                                          (if (gx#stx-null?
                                               _%$%tl127963128178%_)
                                              (_%__match156097156098%_
                                               _%$%e127958128165%_
                                               _%$%hd127959128169%_
                                               _%$%tl127960128172%_
                                               _%__splice156053156054%_
                                               _%$%target127961128175%_
                                               _%$%tl127963128178%_)
                                              (_%__kont156055156056%_))))
                                      (_%__kont156055156056%_))))
                               (_%__match156083156084%_
                                (lambda (_%$%e127936128804%_
                                         _%$%hd127937128808%_
                                         _%$%tl127938128811%_
                                         _%$%e127939128814%_
                                         _%$%hd127940128818%_
                                         _%$%tl127941128821%_
                                         _%$%e127942128824%_
                                         _%$%hd127943128828%_
                                         _%$%tl127944128831%_
                                         _%__splice156049156050%_
                                         _%$%target127945128834%_
                                         _%$%tl127947128837%_)
                                  (letrec ((_%$%loop127948128840%_
                                            (lambda (_%$%hd127946128844%_
                                                     _%$%body127952128847%_)
                                              (if (gx#stx-pair?
                                                   _%$%hd127946128844%_)
                                                  (let ((_%$%e127949128849%_
                                                         (gx#syntax-e
                                                          _%$%hd127946128844%_)))
                                                    (let ((_%$%lp-tl127951128856%_
                                                           (##cdr _%$%e127949128849%_))
                                                          (_%$%lp-hd127950128853%_
                                                           (##car _%$%e127949128849%_)))
                                                      (let ((__tmp159925
                                                             (cons _%$%lp-hd127950128853%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%body127952128847%_)))
                (declare (not safe))
                (_%$%loop127948128840%_ _%$%lp-tl127951128856%_ __tmp159925))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%body127953128859%_
                                                         (reverse _%$%body127952128847%_)))
                                                    (let ((_%$%g127932128862%_
                                                           _%$%body127953128859%_)
                                                          (_%$%g127933128864%_
                                                           _%$%tl127944128831%_)
                                                          (_%$%g127934128865%_
                                                           _%$%hd127943128828%_)
                                                          (_%$%g127935128866%_
                                                           _%$%hd127937128808%_))
                                                      (if (and (gx#identifier?
                                                                _%$%g127935128866%_)
                                                               (or (gx#free-identifier=?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%g127935128866%_
                            (gx#datum->syntax '#f 'lambda/c))
                           (gx#free-identifier=?
                            _%$%g127935128866%_
                            (gx#datum->syntax '#f 'lambda)))
                       (let ()
                         (declare (not safe))
                         (_%method-receiver?127713%_ _%$%g127934128865%_)))
                  (_%__kont156047156048%_
                   _%$%g127932128862%_
                   _%$%g127933128864%_
                   _%$%g127934128865%_
                   _%$%g127935128866%_)
                  (_%__match156089156090%_
                   _%$%e127936128804%_
                   _%$%hd127937128808%_
                   _%$%tl127938128811%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (let ()
                                      (declare (not safe))
                                      (_%$%loop127948128840%_
                                       _%$%target127945128834%_
                                       '()))))))
                          (if (gx#stx-pair? _%__stx156044156046%_)
                              (let ((_%$%e127936128804%_
                                     (gx#syntax-e _%__stx156044156046%_)))
                                (let ((_%$%tl127938128811%_
                                       (##cdr _%$%e127936128804%_))
                                      (_%$%hd127937128808%_
                                       (##car _%$%e127936128804%_)))
                                  (if (gx#stx-pair? _%$%tl127938128811%_)
                                      (let ((_%$%e127939128814%_
                                             (gx#syntax-e
                                              _%$%tl127938128811%_)))
                                        (let ((_%$%tl127941128821%_
                                               (##cdr _%$%e127939128814%_))
                                              (_%$%hd127940128818%_
                                               (##car _%$%e127939128814%_)))
                                          (if (gx#stx-pair?
                                               _%$%hd127940128818%_)
                                              (let ((_%$%e127942128824%_
                                                     (gx#syntax-e
                                                      _%$%hd127940128818%_)))
                                                (let ((_%$%tl127944128831%_
                                                       (##cdr _%$%e127942128824%_))
                                                      (_%$%hd127943128828%_
                                                       (##car _%$%e127942128824%_)))
                                                  (if (gx#stx-pair/null?
                                                       _%$%tl127941128821%_)
                                                      (let ((_%__splice156049156050%_
                                                             (gx#syntax-split-splice->vector
                                                              _%$%tl127941128821%_
                                                              '0)))
                                                        (let ((_%$%tl127947128837%_
                                                               (##vector-ref
                                                                _%__splice156049156050%_
                                                                '1))
                                                              (_%$%target127945128834%_
                                                               (##vector-ref
                                                                _%__splice156049156050%_
                                                                '0)))
                                                          (if (gx#stx-null?
                                                               _%$%tl127947128837%_)
                                                              (_%__match156083156084%_
                                                               _%$%e127936128804%_
                                                               _%$%hd127937128808%_
                                                               _%$%tl127938128811%_
                                                               _%$%e127939128814%_
                                                               _%$%hd127940128818%_
                                                               _%$%tl127941128821%_
                                                               _%$%e127942128824%_
                                                               _%$%hd127943128828%_
                                                               _%$%tl127944128831%_
                                                               _%__splice156049156050%_
                                                               _%$%target127945128834%_
                                                               _%$%tl127947128837%_)
                                                              (_%__match156089156090%_
                                                               _%$%e127936128804%_
                                                               _%$%hd127937128808%_
                                                               _%$%tl127938128811%_))))
                                                      (_%__match156089156090%_
                                                       _%$%e127936128804%_
                                                       _%$%hd127937128808%_
                                                       _%$%tl127938128811%_))))
                                              (_%__match156089156090%_
                                               _%$%e127936128804%_
                                               _%$%hd127937128808%_
                                               _%$%tl127938128811%_))))
                                      (_%__match156089156090%_
                                       _%$%e127936128804%_
                                       _%$%hd127937128808%_
                                       _%$%tl127938128811%_))))
                              (_%__kont156055156056%_))))))))
          (let* ((_%$%g127725127763%_
                  (lambda (_%$%g127726127759%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g127726127759%_)))
                 (_%$%g127724127918%_
                  (lambda (_%$%g127726127767%_)
                    (if (gx#stx-pair? _%$%g127726127767%_)
                        (let ((_%$%e127731127770%_
                               (gx#syntax-e _%$%g127726127767%_)))
                          (let ((_%$%hd127732127774%_
                                 (##car _%$%e127731127770%_))
                                (_%$%tl127733127777%_
                                 (##cdr _%$%e127731127770%_)))
                            (if (gx#stx-pair? _%$%tl127733127777%_)
                                (let ((_%$%e127734127780%_
                                       (gx#syntax-e _%$%tl127733127777%_)))
                                  (let ((_%$%hd127735127784%_
                                         (##car _%$%e127734127780%_))
                                        (_%$%tl127736127787%_
                                         (##cdr _%$%e127734127780%_)))
                                    (if (gx#stx-pair? _%$%hd127735127784%_)
                                        (let ((_%$%e127737127790%_
                                               (gx#syntax-e
                                                _%$%hd127735127784%_)))
                                          (let ((_%$%hd127738127794%_
                                                 (##car _%$%e127737127790%_))
                                                (_%$%tl127739127797%_
                                                 (##cdr _%$%e127737127790%_)))
                                            (if (gx#identifier?
                                                 _%$%hd127738127794%_)
                                                (if (gx#free-identifier=?
                                                     |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g159926_|
                                                     _%$%hd127738127794%_)
                                                    (if (gx#stx-pair?
                                                         _%$%tl127739127797%_)
                                                        (let ((_%$%e127740127800%_
                                                               (gx#syntax-e
                                                                _%$%tl127739127797%_)))
                                                          (let ((_%$%hd127741127804%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e127740127800%_))
                        (_%$%tl127742127807%_ (##cdr _%$%e127740127800%_)))
                    (if (gx#stx-pair? _%$%tl127742127807%_)
                        (let ((_%$%e127743127810%_
                               (gx#syntax-e _%$%tl127742127807%_)))
                          (let ((_%$%hd127744127814%_
                                 (##car _%$%e127743127810%_))
                                (_%$%tl127745127817%_
                                 (##cdr _%$%e127743127810%_)))
                            (if (gx#stx-null? _%$%tl127745127817%_)
                                (if (gx#stx-pair? _%$%tl127736127787%_)
                                    (let ((_%$%e127746127820%_
                                           (gx#syntax-e _%$%tl127736127787%_)))
                                      (let ((_%$%hd127747127824%_
                                             (##car _%$%e127746127820%_))
                                            (_%$%tl127748127827%_
                                             (##cdr _%$%e127746127820%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%tl127748127827%_)
                                            (let ((_g159927_
                                                   (gx#syntax-split-splice
                                                    _%$%tl127748127827%_
                                                    '0)))
                                              (begin
                                                (let ((_g159928_
                                                       (if (##values?
                                                            _g159927_)
                                                           (##values-length
                                                            _g159927_)
                                                           1)))
                                                  (if (not (##fx= _g159928_ 2))
                                                      (error "Context expects 2 values"
                                                             _g159928_)))
                                                (let ((_%$%target127749127830%_
                                                       (##values-ref
                                                        _g159927_
                                                        0))
                                                      (_%$%tl127751127833%_
                                                       (##values-ref
                                                        _g159927_
                                                        1)))
                                                  (if (gx#stx-null?
                                                       _%$%tl127751127833%_)
                                                      (letrec ((_%$%loop127752127836%_
                                                                (lambda (_%$%hd127750127840%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%rest127756127843%_)
                          (if (gx#stx-pair? _%$%hd127750127840%_)
                              (let ((_%$%e127753127845%_
                                     (gx#syntax-e _%$%hd127750127840%_)))
                                (let ((_%$%lp-hd127754127849%_
                                       (##car _%$%e127753127845%_))
                                      (_%$%lp-tl127755127852%_
                                       (##cdr _%$%e127753127845%_)))
                                  (let ((__tmp159929
                                         (cons _%$%lp-hd127754127849%_
                                               _%$%rest127756127843%_)))
                                    (declare (not safe))
                                    (_%$%loop127752127836%_
                                     _%$%lp-tl127755127852%_
                                     __tmp159929))))
                              (let ((_%$%rest127757127855%_
                                     (reverse _%$%rest127756127843%_)))
                                (if (and (gx#identifier? _%$%hd127741127804%_)
                                         (gx#identifier? _%$%hd127744127814%_))
                                    (let ((_%klass127891%_
                                           (gx#syntax-local-value
                                            _%$%hd127744127814%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (class-instance?
                                             gerbil/core/mop~MOP-2#runtime-type-info::t
                                             _%klass127891%_))
                                          (if (let ((__tmp159930
                                                     (foldr (lambda (_%$%g127893127896%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g127894127899%_)
                      (cons _%$%g127893127896%_ _%$%g127894127899%_))
                    '()
                    _%$%rest127757127855%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%interface-declaration?127706%_
                                                 __tmp159930))
                                              (let ((__tmp159931
                                                     (foldr (lambda (_%$%g127901127904%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g127902127907%_)
                      (cons _%$%g127901127904%_ _%$%g127902127907%_))
                    '()
                    _%$%rest127757127855%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%generate-interface-method127709%_
                                                 _%$%hd127741127804%_
                                                 _%$%hd127744127814%_
                                                 _%$%hd127747127824%_
                                                 __tmp159931))
                                              (let ((__tmp159932
                                                     (foldr (lambda (_%$%g127909127912%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g127910127915%_)
                      (cons _%$%g127909127912%_ _%$%g127910127915%_))
                    '()
                    _%$%rest127757127855%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%generate-class-method127723%_
                                                 _%$%hd127741127804%_
                                                 _%$%hd127744127814%_
                                                 _%$%hd127747127824%_
                                                 __tmp159932)))
                                          (gx#raise-syntax-error
                                           '#f
                                           '"not a valid class type"
                                           _%stx127703%_
                                           _%$%hd127744127814%_
                                           _%klass127891%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g127725127763%_
                                       _%$%g127726127767%_))))))))
                (let ()
                  (declare (not safe))
                  (_%$%loop127752127836%_ _%$%target127749127830%_ '())))
              (let ()
                (declare (not safe))
                (_%$%g127725127763%_ _%$%g127726127767%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g127725127763%_
                                               _%$%g127726127767%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g127725127763%_
                                       _%$%g127726127767%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g127725127763%_ _%$%g127726127767%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g127725127763%_ _%$%g127726127767%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g127725127763%_ _%$%g127726127767%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g127725127763%_
                                                       _%$%g127726127767%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g127725127763%_
                                                   _%$%g127726127767%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g127725127763%_
                                           _%$%g127726127767%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g127725127763%_ _%$%g127726127767%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g127725127763%_ _%$%g127726127767%_))))))
            (declare (not safe))
            (_%$%g127724127918%_ _%stx127703%_)))))
    (define |gerbil/core/contract~TypedDefinitions~TypedMOP[:0:]#with-receiver|
      (lambda (_%stx131836%_)
        (let* ((_%__stx156108156110%_ _%stx131836%_)
               (_%$%g131840131880%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx156108156110%_))))
          (let ((_%__kont156111156112%_
                 (lambda (_%$%g131842132016%_ _%$%g131843132018%_)
                   (let* ((_%$%g132033132041%_
                           (lambda (_%$%g132034132037%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g132034132037%_)))
                          (_%$%g132032132060%_
                           (lambda (_%$%g132034132045%_)
                             (cons (gx#datum->syntax '#f 'begin-annotation)
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                '@receiver)
                                               (cons _%$%g132034132045%_ '()))
                                         (cons _%$%g131842132016%_ '())))))
                          (__tmp159933
                           (gx#core-quote-syntax _%$%g131843132018%_)))
                     (declare (not safe))
                     (_%$%g132032132060%_ __tmp159933))))
                (_%__kont156113156114%_
                 (lambda (_%$%g131853131945%_
                          _%$%g131854131947%_
                          _%$%g131855131948%_
                          _%$%g131856131949%_)
                   (cons _%$%g131856131949%_
                         (cons _%$%g131855131948%_
                               (cons (cons (gx#datum->syntax '#f 'let)
                                           (cons '()
                                                 (cons _%$%g131854131947%_
                                                       (foldr (lambda (_%$%g131970131973%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g131971131976%_)
                        (cons _%$%g131970131973%_ _%$%g131971131976%_))
                      '()
                      _%$%g131853131945%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
            (let* ((_%__match156163156164%_
                    (lambda (_%$%e131857131887%_
                             _%$%hd131858131891%_
                             _%$%tl131859131894%_
                             _%$%e131860131897%_
                             _%$%hd131861131901%_
                             _%$%tl131862131904%_
                             _%$%e131863131907%_
                             _%$%hd131864131911%_
                             _%$%tl131865131914%_
                             _%__splice156115156116%_
                             _%$%target131866131917%_
                             _%$%tl131868131920%_)
                      (letrec ((_%$%loop131869131923%_
                                (lambda (_%$%hd131867131927%_
                                         _%$%rest131873131930%_)
                                  (if (gx#stx-pair? _%$%hd131867131927%_)
                                      (let ((_%$%e131870131932%_
                                             (gx#syntax-e
                                              _%$%hd131867131927%_)))
                                        (let ((_%$%lp-tl131872131939%_
                                               (##cdr _%$%e131870131932%_))
                                              (_%$%lp-hd131871131936%_
                                               (##car _%$%e131870131932%_)))
                                          (let ((__tmp159934
                                                 (cons _%$%lp-hd131871131936%_
                                                       _%$%rest131873131930%_)))
                                            (declare (not safe))
                                            (_%$%loop131869131923%_
                                             _%$%lp-tl131872131939%_
                                             __tmp159934))))
                                      (let ((_%$%rest131874131942%_
                                             (reverse _%$%rest131873131930%_)))
                                        (_%__kont156113156114%_
                                         _%$%rest131874131942%_
                                         _%$%hd131864131911%_
                                         _%$%hd131861131901%_
                                         _%$%hd131858131891%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop131869131923%_
                           _%$%target131866131917%_
                           '())))))
                   (_%__match156155156156%_
                    (lambda (_%$%e131857131887%_
                             _%$%hd131858131891%_
                             _%$%tl131859131894%_
                             _%$%e131860131897%_
                             _%$%hd131861131901%_
                             _%$%tl131862131904%_
                             _%$%e131863131907%_
                             _%$%hd131864131911%_
                             _%$%tl131865131914%_)
                      (if (gx#stx-pair/null? _%$%tl131865131914%_)
                          (let ((_%__splice156115156116%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl131865131914%_
                                  '0)))
                            (let ((_%$%tl131868131920%_
                                   (##vector-ref _%__splice156115156116%_ '1))
                                  (_%$%target131866131917%_
                                   (##vector-ref _%__splice156115156116%_ '0)))
                              (if (gx#stx-null? _%$%tl131868131920%_)
                                  (_%__match156163156164%_
                                   _%$%e131857131887%_
                                   _%$%hd131858131891%_
                                   _%$%tl131859131894%_
                                   _%$%e131860131897%_
                                   _%$%hd131861131901%_
                                   _%$%tl131862131904%_
                                   _%$%e131863131907%_
                                   _%$%hd131864131911%_
                                   _%$%tl131865131914%_
                                   _%__splice156115156116%_
                                   _%$%target131866131917%_
                                   _%$%tl131868131920%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g131840131880%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g131840131880%_))))))
              (if (gx#stx-pair? _%__stx156108156110%_)
                  (let ((_%$%e131844131986%_
                         (gx#syntax-e _%__stx156108156110%_)))
                    (let ((_%$%tl131846131993%_ (##cdr _%$%e131844131986%_))
                          (_%$%hd131845131990%_ (##car _%$%e131844131986%_)))
                      (if (gx#stx-pair? _%$%tl131846131993%_)
                          (let ((_%$%e131847131996%_
                                 (gx#syntax-e _%$%tl131846131993%_)))
                            (let ((_%$%tl131849132003%_
                                   (##cdr _%$%e131847131996%_))
                                  (_%$%hd131848132000%_
                                   (##car _%$%e131847131996%_)))
                              (if (gx#stx-pair? _%$%tl131849132003%_)
                                  (let ((_%$%e131850132006%_
                                         (gx#syntax-e _%$%tl131849132003%_)))
                                    (let ((_%$%tl131852132013%_
                                           (##cdr _%$%e131850132006%_))
                                          (_%$%hd131851132010%_
                                           (##car _%$%e131850132006%_)))
                                      (if (gx#stx-null? _%$%tl131852132013%_)
                                          (_%__kont156111156112%_
                                           _%$%hd131851132010%_
                                           _%$%hd131848132000%_)
                                          (_%__match156155156156%_
                                           _%$%e131844131986%_
                                           _%$%hd131845131990%_
                                           _%$%tl131846131993%_
                                           _%$%e131847131996%_
                                           _%$%hd131848132000%_
                                           _%$%tl131849132003%_
                                           _%$%e131850132006%_
                                           _%$%hd131851132010%_
                                           _%$%tl131852132013%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g131840131880%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g131840131880%_)))))
                  (let () (declare (not safe)) (_%$%g131840131880%_))))))))
    (define |gerbil/core/contract~TypedDefinitions~TypedMOP[:0:]#declare-class/c|
      (lambda (_%stx132069%_)
        (letrec* ((_%mode132072%_ (gx#stx-car (gx#stx-cdr _%stx132069%_)))
                  (_%generate132074%_
                   (lambda (_%hd138478%_ _%slots138480%_ _%body138481%_)
                     (let* ((_%__stx156166156168%_ _%hd138478%_)
                            (_%$%g138485138507%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx156166156168%_))))
                       (let ((_%__kont156169156170%_
                              (lambda (_%$%g138487138581%_ _%$%g138488138583%_)
                                (let ((__tmp159935
                                       (foldr (lambda (_%$%g138605138608%_
                                                       _%$%g138606138611%_)
                                                (cons _%$%g138605138608%_
                                                      _%$%g138606138611%_))
                                              '()
                                              _%$%g138487138581%_)))
                                  (declare (not safe))
                                  (_%generate-defclass132090%_
                                   _%$%g138488138583%_
                                   __tmp159935
                                   _%slots138480%_
                                   _%body138481%_))))
                             (_%__kont156173156174%_
                              (lambda (_%$%g138501138525%_)
                                (let ()
                                  (declare (not safe))
                                  (_%generate-defclass132090%_
                                   _%$%g138501138525%_
                                   '()
                                   _%slots138480%_
                                   _%body138481%_))))
                             (_%__kont156175156176%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"bad class head"
                                 _%stx132069%_
                                 _%hd138478%_))))
                         (let* ((_%$%g138483138536%_
                                 (lambda ()
                                   (let ((_%$%g138501138525%_
                                          _%__stx156166156168%_))
                                     (if (gx#identifier? _%$%g138501138525%_)
                                         (_%__kont156173156174%_
                                          _%$%g138501138525%_)
                                         (_%__kont156175156176%_)))))
                                (_%__match156191156192%_
                                 (lambda (_%$%e138489138543%_
                                          _%$%hd138490138547%_
                                          _%$%tl138491138550%_
                                          _%__splice156171156172%_
                                          _%$%target138492138553%_
                                          _%$%tl138494138556%_)
                                   (letrec ((_%$%loop138495138559%_
                                             (lambda (_%$%hd138493138563%_
                                                      _%$%super138499138566%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd138493138563%_)
                                                   (let ((_%$%e138496138568%_
                                                          (gx#syntax-e
                                                           _%$%hd138493138563%_)))
                                                     (let ((_%$%lp-tl138498138575%_
                                                            (##cdr _%$%e138496138568%_))
                                                           (_%$%lp-hd138497138572%_
                                                            (##car _%$%e138496138568%_)))
                                                       (let ((__tmp159936
                                                              (cons _%$%lp-hd138497138572%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%super138499138566%_)))
                 (declare (not safe))
                 (_%$%loop138495138559%_
                  _%$%lp-tl138498138575%_
                  __tmp159936))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%super138500138578%_
                                                          (reverse _%$%super138499138566%_)))
                                                     (let ((_%$%g138487138581%_
                                                            _%$%super138500138578%_)
                                                           (_%$%g138488138583%_
                                                            _%$%hd138490138547%_))
                                                       (if (and (gx#identifier?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g138488138583%_)
                        (andmap gerbil/core/mop~MOP-2#syntax-local-class-type-info?
                                (foldr (lambda (_%$%g138597138600%_
                                                _%$%g138598138603%_)
                                         (cons _%$%g138597138600%_
                                               _%$%g138598138603%_))
                                       '()
                                       _%$%g138487138581%_)))
                   (_%__kont156169156170%_
                    _%$%g138487138581%_
                    _%$%g138488138583%_)
                   (let () (declare (not safe)) (_%$%g138483138536%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop138495138559%_
                                        _%$%target138492138553%_
                                        '()))))))
                           (if (gx#stx-pair? _%__stx156166156168%_)
                               (let ((_%$%e138489138543%_
                                      (gx#syntax-e _%__stx156166156168%_)))
                                 (let ((_%$%tl138491138550%_
                                        (##cdr _%$%e138489138543%_))
                                       (_%$%hd138490138547%_
                                        (##car _%$%e138489138543%_)))
                                   (if (gx#stx-pair/null? _%$%tl138491138550%_)
                                       (let ((_%__splice156171156172%_
                                              (gx#syntax-split-splice->vector
                                               _%$%tl138491138550%_
                                               '0)))
                                         (let ((_%$%tl138494138556%_
                                                (##vector-ref
                                                 _%__splice156171156172%_
                                                 '1))
                                               (_%$%target138492138553%_
                                                (##vector-ref
                                                 _%__splice156171156172%_
                                                 '0)))
                                           (if (gx#stx-null?
                                                _%$%tl138494138556%_)
                                               (_%__match156191156192%_
                                                _%$%e138489138543%_
                                                _%$%hd138490138547%_
                                                _%$%tl138491138550%_
                                                _%__splice156171156172%_
                                                _%$%target138492138553%_
                                                _%$%tl138494138556%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g138483138536%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g138483138536%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g138483138536%_))))))))
                  (_%check-typedef-body!132075%_
                   (lambda (_%body138469%_)
                     (letrec ((_%body-opt?138472%_
                               (lambda (_%key138475%_)
                                 (memq (gx#stx-e _%key138475%_)
                                       '(id:
                                         struct:
                                         name:
                                         constructor:
                                         transparent:
                                         final:
                                         print:
                                         equal:
                                         metaclass:
                                         acyclic:
                                         abstract:)))))
                       (if (gx#stx-plist? _%body138469%_ _%body-opt?138472%_)
                           '#!void
                           (gx#raise-syntax-error
                            '#f
                            '"invalid defclass body"
                            _%stx132069%_
                            _%body138469%_)))))
                  (_%slot-name132076%_
                   (lambda (_%slot-spec138466%_)
                     (gx#stx-e
                      (if (gx#identifier? _%slot-spec138466%_)
                          _%slot-spec138466%_
                          (gx#stx-car _%slot-spec138466%_)))))
                  (_%slot-contract132077%_
                   (lambda (_%slot-spec138347%_)
                     (let* ((_%__stx156194156196%_ _%slot-spec138347%_)
                            (_%$%g138352138373%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx156194156196%_))))
                       (let ((_%__kont156197156198%_
                              (lambda (_%$%g138354138453%_) '#f))
                             (_%__kont156199156200%_
                              (lambda (_%$%g138355138431%_ _%$%g138356138433%_)
                                '#f))
                             (_%__kont156201156202%_
                              (lambda (_%$%g138363138390%_ _%$%g138364138392%_)
                                _%$%g138363138390%_)))
                         (let* ((_%$%g138350138446%_
                                 (lambda ()
                                   (if (gx#stx-pair? _%__stx156194156196%_)
                                       (let ((_%$%e138357138411%_
                                              (gx#syntax-e
                                               _%__stx156194156196%_)))
                                         (let ((_%$%tl138359138418%_
                                                (##cdr _%$%e138357138411%_))
                                               (_%$%hd138358138415%_
                                                (##car _%$%e138357138411%_)))
                                           (if (gx#stx-pair?
                                                _%$%tl138359138418%_)
                                               (let ((_%$%e138360138421%_
                                                      (gx#syntax-e
                                                       _%$%tl138359138418%_)))
                                                 (let ((_%$%tl138362138428%_
                                                        (##cdr _%$%e138360138421%_))
                                                       (_%$%hd138361138425%_
                                                        (##car _%$%e138360138421%_)))
                                                   (if (gx#stx-null?
                                                        _%$%tl138362138428%_)
                                                       (_%__kont156199156200%_
                                                        _%$%hd138361138425%_
                                                        _%$%hd138358138415%_)
                                                       (_%__kont156201156202%_
                                                        _%$%tl138359138418%_
                                                        _%$%hd138358138415%_))))
                                               (_%__kont156201156202%_
                                                _%$%tl138359138418%_
                                                _%$%hd138358138415%_))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g138352138373%_)))))
                                (_%$%g138354138453%_ _%__stx156194156196%_))
                           (if (gx#identifier? _%$%g138354138453%_)
                               (_%__kont156197156198%_ _%$%g138354138453%_)
                               (let ()
                                 (declare (not safe))
                                 (_%$%g138350138446%_))))))))
                  (_%contract-normalize132078%_
                   (lambda (_%contract138175%_)
                     (let* ((_%__stx156226156228%_ _%contract138175%_)
                            (_%$%g138180138210%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx156226156228%_))))
                       (let ((_%__kont156229156230%_
                              (lambda (_%$%g138182138318%_)
                                (let ((__tmp159937
                                       (foldr (lambda (_%$%g138334138337%_
                                                       _%$%g138335138340%_)
                                                (cons _%$%g138334138337%_
                                                      _%$%g138335138340%_))
                                              '()
                                              _%$%g138182138318%_)))
                                  (declare (not safe))
                                  (_%contract-normalize132078%_ __tmp159937))))
                             (_%__kont156233156234%_
                              (lambda (_%$%g138198138248%_) '#f))
                             (_%__kont156235156236%_
                              (lambda ()
                                (let ()
                                  (declare (not safe))
                                  (|gerbil/core/contract~TypeCast[1]#normalized-formal-contract|
                                   _%contract138175%_)))))
                         (let* ((_%$%g138178138263%_
                                 (lambda ()
                                   (if (gx#stx-pair? _%__stx156226156228%_)
                                       (let ((_%$%e138199138228%_
                                              (gx#syntax-e
                                               _%__stx156226156228%_)))
                                         (let ((_%$%tl138201138235%_
                                                (##cdr _%$%e138199138228%_))
                                               (_%$%hd138200138232%_
                                                (##car _%$%e138199138228%_)))
                                           (if (gx#identifier?
                                                _%$%hd138200138232%_)
                                               (if (gx#free-identifier=?
                                                    |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g159938_|
                                                    _%$%hd138200138232%_)
                                                   (if (gx#stx-pair?
                                                        _%$%tl138201138235%_)
                                                       (let ((_%$%e138202138238%_
                                                              (gx#syntax-e
                                                               _%$%tl138201138235%_)))
                                                         (let ((_%$%tl138204138245%_
                                                                (##cdr _%$%e138202138238%_))
                                                               (_%$%hd138203138242%_
                                                                (##car _%$%e138202138238%_)))
                                                           (if (gx#stx-null?
                                                                _%$%tl138204138245%_)
                                                               (_%__kont156233156234%_
                                                                _%$%hd138203138242%_)
                                                               (_%__kont156235156236%_))))
                                                       (_%__kont156235156236%_))
                                                   (_%__kont156235156236%_))
                                               (_%__kont156235156236%_))))
                                       (_%__kont156235156236%_))))
                                (_%__match156263156264%_
                                 (lambda (_%__splice156231156232%_
                                          _%$%target138183138270%_
                                          _%$%tl138185138273%_
                                          _%$%e138192138276%_
                                          _%$%hd138193138280%_
                                          _%$%tl138194138283%_
                                          _%$%e138195138286%_
                                          _%$%hd138196138290%_
                                          _%$%tl138197138293%_)
                                   (letrec ((_%$%loop138186138296%_
                                             (lambda (_%$%hd138184138300%_
                                                      _%$%pre138190138303%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd138184138300%_)
                                                   (let ((_%$%e138187138305%_
                                                          (gx#syntax-e
                                                           _%$%hd138184138300%_)))
                                                     (let ((_%$%lp-tl138189138312%_
                                                            (##cdr _%$%e138187138305%_))
                                                           (_%$%lp-hd138188138309%_
                                                            (##car _%$%e138187138305%_)))
                                                       (let ((__tmp159939
                                                              (cons _%$%lp-hd138188138309%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%pre138190138303%_)))
                 (declare (not safe))
                 (_%$%loop138186138296%_
                  _%$%lp-tl138189138312%_
                  __tmp159939))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%pre138191138315%_
                                                          (reverse _%$%pre138190138303%_)))
                                                     (_%__kont156229156230%_
                                                      _%$%pre138191138315%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop138186138296%_
                                        _%$%target138183138270%_
                                        '()))))))
                           (if (gx#stx-pair/null? _%__stx156226156228%_)
                               (if (fx>= (gx#stx-length _%__stx156226156228%_)
                                         '2)
                                   (let ((_%__splice156231156232%_
                                          (gx#syntax-split-splice->vector
                                           _%__stx156226156228%_
                                           '2)))
                                     (let ((_%$%tl138185138273%_
                                            (##vector-ref
                                             _%__splice156231156232%_
                                             '1))
                                           (_%$%target138183138270%_
                                            (##vector-ref
                                             _%__splice156231156232%_
                                             '0)))
                                       (if (gx#stx-pair? _%$%tl138185138273%_)
                                           (let ((_%$%e138192138276%_
                                                  (gx#syntax-e
                                                   _%$%tl138185138273%_)))
                                             (let ((_%$%tl138194138283%_
                                                    (##cdr _%$%e138192138276%_))
                                                   (_%$%hd138193138280%_
                                                    (##car _%$%e138192138276%_)))
                                               (if (gx#identifier?
                                                    _%$%hd138193138280%_)
                                                   (if (gx#free-identifier=?
                                                        |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g159940_|
                                                        _%$%hd138193138280%_)
                                                       (if (gx#stx-pair?
                                                            _%$%tl138194138283%_)
                                                           (let ((_%$%e138195138286%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#syntax-e _%$%tl138194138283%_)))
                     (let ((_%$%tl138197138293%_ (##cdr _%$%e138195138286%_))
                           (_%$%hd138196138290%_ (##car _%$%e138195138286%_)))
                       (if (gx#stx-null? _%$%tl138197138293%_)
                           (_%__match156263156264%_
                            _%__splice156231156232%_
                            _%$%target138183138270%_
                            _%$%tl138185138273%_
                            _%$%e138192138276%_
                            _%$%hd138193138280%_
                            _%$%tl138194138283%_
                            _%$%e138195138286%_
                            _%$%hd138196138290%_
                            _%$%tl138197138293%_)
                           (let ()
                             (declare (not safe))
                             (_%$%g138178138263%_)))))
                   (let () (declare (not safe)) (_%$%g138178138263%_)))
               (let () (declare (not safe)) (_%$%g138178138263%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g138178138263%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g138178138263%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g138178138263%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g138178138263%_))))))))
                  (_%slot-contract-type132079%_
                   (lambda (_%slot-spec138165%_)
                     (let ((_%$%contract138167138169%_
                            (let ()
                              (declare (not safe))
                              (_%slot-contract132077%_ _%slot-spec138165%_))))
                       (if _%$%contract138167138169%_
                           (let ((_%contract138172%_
                                  _%$%contract138167138169%_))
                             (declare (not safe))
                             (_%contract-type132080%_ _%contract138172%_))
                           '#f))))
                  (_%contract-type132080%_
                   (lambda (_%contract137973%_)
                     (let* ((_%__stx156284156286%_
                             (let ()
                               (declare (not safe))
                               (|gerbil/core/contract~TypeCast[1]#normalized-formal-contract|
                                _%contract137973%_)))
                            (_%$%g137978138010%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx156284156286%_))))
                       (let ((_%__kont156287156288%_
                              (lambda (_%$%g137980138132%_
                                       _%$%g137981138134%_
                                       _%$%g137982138135%_)
                                _%$%g137981138134%_))
                             (_%__kont156289156290%_
                              (lambda (_%$%g137989138068%_
                                       _%$%g137990138070%_
                                       _%$%g137991138071%_
                                       _%$%g137992138072%_)
                                _%$%g137990138070%_))
                             (_%__kont156291156292%_ (lambda () '#f)))
                         (let* ((_%__match156333156334%_
                                 (lambda (_%$%e137993138028%_
                                          _%$%hd137994138032%_
                                          _%$%tl137995138035%_
                                          _%$%e137996138038%_
                                          _%$%hd137997138042%_
                                          _%$%tl137998138045%_
                                          _%$%e137999138048%_
                                          _%$%hd138000138052%_
                                          _%$%tl138001138055%_
                                          _%$%e138002138058%_
                                          _%$%hd138003138062%_
                                          _%$%tl138004138065%_)
                                   (let ((_%$%g137989138068%_
                                          _%$%tl138004138065%_)
                                         (_%$%g137990138070%_
                                          _%$%hd138003138062%_)
                                         (_%$%g137991138071%_
                                          _%$%hd138000138052%_)
                                         (_%$%g137992138072%_
                                          _%$%hd137997138042%_))
                                     (if (and (gx#identifier?
                                               _%$%g137991138071%_)
                                              (or (gx#free-identifier=?
                                                   _%$%g137991138071%_
                                                   (gx#datum->syntax '#f ':))
                                                  (gx#free-identifier=?
                                                   _%$%g137991138071%_
                                                   (gx#datum->syntax '#f ':?))
                                                  (gx#free-identifier=?
                                                   _%$%g137991138071%_
                                                   (gx#datum->syntax '#f ':-))
                                                  (gx#free-identifier=?
                                                   _%$%g137991138071%_
                                                   (gx#datum->syntax
                                                    '#f
                                                    '::-))))
                                         (_%__kont156289156290%_
                                          _%$%g137989138068%_
                                          _%$%g137990138070%_
                                          _%$%g137991138071%_
                                          _%$%g137992138072%_)
                                         (_%__kont156291156292%_)))))
                                (_%__match156311156312%_
                                 (lambda (_%$%e137993138028%_
                                          _%$%hd137994138032%_
                                          _%$%tl137995138035%_)
                                   (if (gx#identifier? _%$%hd137994138032%_)
                                       (if (gx#free-identifier=?
                                            |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g159941_|
                                            _%$%hd137994138032%_)
                                           (if (gx#stx-pair?
                                                _%$%tl137995138035%_)
                                               (let ((_%$%e137996138038%_
                                                      (gx#syntax-e
                                                       _%$%tl137995138035%_)))
                                                 (let ((_%$%tl137998138045%_
                                                        (##cdr _%$%e137996138038%_))
                                                       (_%$%hd137997138042%_
                                                        (##car _%$%e137996138038%_)))
                                                   (if (gx#stx-pair?
                                                        _%$%tl137998138045%_)
                                                       (let ((_%$%e137999138048%_
                                                              (gx#syntax-e
                                                               _%$%tl137998138045%_)))
                                                         (let ((_%$%tl138001138055%_
                                                                (##cdr _%$%e137999138048%_))
                                                               (_%$%hd138000138052%_
                                                                (##car _%$%e137999138048%_)))
                                                           (if (gx#stx-pair?
                                                                _%$%tl138001138055%_)
                                                               (let ((_%$%e138002138058%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-e _%$%tl138001138055%_)))
                         (let ((_%$%tl138004138065%_
                                (##cdr _%$%e138002138058%_))
                               (_%$%hd138003138062%_
                                (##car _%$%e138002138058%_)))
                           (_%__match156333156334%_
                            _%$%e137993138028%_
                            _%$%hd137994138032%_
                            _%$%tl137995138035%_
                            _%$%e137996138038%_
                            _%$%hd137997138042%_
                            _%$%tl137998138045%_
                            _%$%e137999138048%_
                            _%$%hd138000138052%_
                            _%$%tl138001138055%_
                            _%$%e138002138058%_
                            _%$%hd138003138062%_
                            _%$%tl138004138065%_)))
                       (_%__kont156291156292%_))))
               (_%__kont156291156292%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%__kont156291156292%_))
                                           (_%__kont156291156292%_))
                                       (_%__kont156291156292%_))))
                                (_%__match156305156306%_
                                 (lambda (_%$%e137983138112%_
                                          _%$%hd137984138116%_
                                          _%$%tl137985138119%_
                                          _%$%e137986138122%_
                                          _%$%hd137987138126%_
                                          _%$%tl137988138129%_)
                                   (let ((_%$%g137980138132%_
                                          _%$%tl137988138129%_)
                                         (_%$%g137981138134%_
                                          _%$%hd137987138126%_)
                                         (_%$%g137982138135%_
                                          _%$%hd137984138116%_))
                                     (if (and (gx#identifier?
                                               _%$%g137982138135%_)
                                              (or (gx#free-identifier=?
                                                   _%$%g137982138135%_
                                                   (gx#datum->syntax '#f ':))
                                                  (gx#free-identifier=?
                                                   _%$%g137982138135%_
                                                   (gx#datum->syntax '#f ':?))
                                                  (gx#free-identifier=?
                                                   _%$%g137982138135%_
                                                   (gx#datum->syntax '#f ':-))
                                                  (gx#free-identifier=?
                                                   _%$%g137982138135%_
                                                   (gx#datum->syntax
                                                    '#f
                                                    '::-))))
                                         (_%__kont156287156288%_
                                          _%$%g137980138132%_
                                          _%$%g137981138134%_
                                          _%$%g137982138135%_)
                                         (_%__match156311156312%_
                                          _%$%e137983138112%_
                                          _%$%hd137984138116%_
                                          _%$%tl137985138119%_))))))
                           (if (gx#stx-pair? _%__stx156284156286%_)
                               (let ((_%$%e137983138112%_
                                      (gx#syntax-e _%__stx156284156286%_)))
                                 (let ((_%$%tl137985138119%_
                                        (##cdr _%$%e137983138112%_))
                                       (_%$%hd137984138116%_
                                        (##car _%$%e137983138112%_)))
                                   (if (gx#stx-pair? _%$%tl137985138119%_)
                                       (let ((_%$%e137986138122%_
                                              (gx#syntax-e
                                               _%$%tl137985138119%_)))
                                         (let ((_%$%tl137988138129%_
                                                (##cdr _%$%e137986138122%_))
                                               (_%$%hd137987138126%_
                                                (##car _%$%e137986138122%_)))
                                           (_%__match156305156306%_
                                            _%$%e137983138112%_
                                            _%$%hd137984138116%_
                                            _%$%tl137985138119%_
                                            _%$%e137986138122%_
                                            _%$%hd137987138126%_
                                            _%$%tl137988138129%_)))
                                       (_%__match156311156312%_
                                        _%$%e137983138112%_
                                        _%$%hd137984138116%_
                                        _%$%tl137985138119%_))))
                               (_%__kont156291156292%_)))))))
                  (_%contract-predicate132081%_
                   (lambda (_%contract137895%_)
                     (let* ((_%__stx156336156338%_ _%contract137895%_)
                            (_%$%g137899137914%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx156336156338%_))))
                       (let ((_%__kont156339156340%_
                              (lambda (_%$%g137901137952%_ _%$%g137902137954%_)
                                _%$%g137902137954%_))
                             (_%__kont156341156342%_ (lambda () '#f)))
                         (if (gx#stx-pair? _%__stx156336156338%_)
                             (let ((_%$%e137903137932%_
                                    (gx#syntax-e _%__stx156336156338%_)))
                               (let ((_%$%tl137905137939%_
                                      (##cdr _%$%e137903137932%_))
                                     (_%$%hd137904137936%_
                                      (##car _%$%e137903137932%_)))
                                 (if (gx#identifier? _%$%hd137904137936%_)
                                     (if (gx#free-identifier=?
                                          |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g159942_|
                                          _%$%hd137904137936%_)
                                         (if (gx#stx-pair?
                                              _%$%tl137905137939%_)
                                             (let ((_%$%e137906137942%_
                                                    (gx#syntax-e
                                                     _%$%tl137905137939%_)))
                                               (let ((_%$%tl137908137949%_
                                                      (##cdr _%$%e137906137942%_))
                                                     (_%$%hd137907137946%_
                                                      (##car _%$%e137906137942%_)))
                                                 (_%__kont156339156340%_
                                                  _%$%tl137908137949%_
                                                  _%$%hd137907137946%_)))
                                             (_%__kont156341156342%_))
                                         (_%__kont156341156342%_))
                                     (_%__kont156341156342%_))))
                             (_%__kont156341156342%_))))))
                  (_%slot-default132082%_
                   (lambda (_%slot-spec137725%_)
                     (let* ((_%__stx156362156364%_ _%slot-spec137725%_)
                            (_%$%g137730137762%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx156362156364%_))))
                       (let ((_%__kont156365156366%_
                              (lambda (_%$%g137732137876%_ _%$%g137733137878%_)
                                _%$%g137732137876%_))
                             (_%__kont156367156368%_
                              (lambda (_%$%g137740137828%_ _%$%g137741137830%_)
                                _%$%g137740137828%_))
                             (_%__kont156371156372%_ (lambda () '#f)))
                         (let* ((_%__match156413156414%_
                                 (lambda (_%__splice156369156370%_
                                          _%$%target137742137780%_
                                          _%$%tl137744137783%_
                                          _%$%e137751137786%_
                                          _%$%hd137752137790%_
                                          _%$%tl137753137793%_
                                          _%$%e137754137796%_
                                          _%$%hd137755137800%_
                                          _%$%tl137756137803%_)
                                   (letrec ((_%$%loop137745137806%_
                                             (lambda (_%$%hd137743137810%_
                                                      _%$%id137749137813%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd137743137810%_)
                                                   (let ((_%$%e137746137815%_
                                                          (gx#syntax-e
                                                           _%$%hd137743137810%_)))
                                                     (let ((_%$%lp-tl137748137822%_
                                                            (##cdr _%$%e137746137815%_))
                                                           (_%$%lp-hd137747137819%_
                                                            (##car _%$%e137746137815%_)))
                                                       (let ((__tmp159943
                                                              (cons _%$%lp-hd137747137819%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%id137749137813%_)))
                 (declare (not safe))
                 (_%$%loop137745137806%_
                  _%$%lp-tl137748137822%_
                  __tmp159943))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%id137750137825%_
                                                          (reverse _%$%id137749137813%_)))
                                                     (_%__kont156367156368%_
                                                      _%$%hd137755137800%_
                                                      _%$%id137750137825%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop137745137806%_
                                        _%$%target137742137780%_
                                        '())))))
                                (_%$%g137728137849%_
                                 (lambda ()
                                   (if (gx#stx-pair/null?
                                        _%__stx156362156364%_)
                                       (if (fx>= (gx#stx-length
                                                  _%__stx156362156364%_)
                                                 '2)
                                           (let ((_%__splice156369156370%_
                                                  (gx#syntax-split-splice->vector
                                                   _%__stx156362156364%_
                                                   '2)))
                                             (let ((_%$%tl137744137783%_
                                                    (##vector-ref
                                                     _%__splice156369156370%_
                                                     '1))
                                                   (_%$%target137742137780%_
                                                    (##vector-ref
                                                     _%__splice156369156370%_
                                                     '0)))
                                               (if (gx#stx-pair?
                                                    _%$%tl137744137783%_)
                                                   (let ((_%$%e137751137786%_
                                                          (gx#syntax-e
                                                           _%$%tl137744137783%_)))
                                                     (let ((_%$%tl137753137793%_
                                                            (##cdr _%$%e137751137786%_))
                                                           (_%$%hd137752137790%_
                                                            (##car _%$%e137751137786%_)))
                                                       (if (gx#identifier?
                                                            _%$%hd137752137790%_)
                                                           (if (gx#free-identifier=?
                                                                |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g159944_|
                                                                _%$%hd137752137790%_)
                                                               (if (gx#stx-pair?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%tl137753137793%_)
                           (let ((_%$%e137754137796%_
                                  (gx#syntax-e _%$%tl137753137793%_)))
                             (let ((_%$%tl137756137803%_
                                    (##cdr _%$%e137754137796%_))
                                   (_%$%hd137755137800%_
                                    (##car _%$%e137754137796%_)))
                               (if (gx#stx-null? _%$%tl137756137803%_)
                                   (_%__match156413156414%_
                                    _%__splice156369156370%_
                                    _%$%target137742137780%_
                                    _%$%tl137744137783%_
                                    _%$%e137751137786%_
                                    _%$%hd137752137790%_
                                    _%$%tl137753137793%_
                                    _%$%e137754137796%_
                                    _%$%hd137755137800%_
                                    _%$%tl137756137803%_)
                                   (_%__kont156371156372%_))))
                           (_%__kont156371156372%_))
                       (_%__kont156371156372%_))
                   (_%__kont156371156372%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont156371156372%_))))
                                           (_%__kont156371156372%_))
                                       (_%__kont156371156372%_)))))
                           (if (gx#stx-pair? _%__stx156362156364%_)
                               (let ((_%$%e137734137856%_
                                      (gx#syntax-e _%__stx156362156364%_)))
                                 (let ((_%$%tl137736137863%_
                                        (##cdr _%$%e137734137856%_))
                                       (_%$%hd137735137860%_
                                        (##car _%$%e137734137856%_)))
                                   (if (gx#stx-pair? _%$%tl137736137863%_)
                                       (let ((_%$%e137737137866%_
                                              (gx#syntax-e
                                               _%$%tl137736137863%_)))
                                         (let ((_%$%tl137739137873%_
                                                (##cdr _%$%e137737137866%_))
                                               (_%$%hd137738137870%_
                                                (##car _%$%e137737137866%_)))
                                           (if (gx#stx-null?
                                                _%$%tl137739137873%_)
                                               (_%__kont156365156366%_
                                                _%$%hd137738137870%_
                                                _%$%hd137735137860%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g137728137849%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g137728137849%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g137728137849%_))))))))
                  (_%check-slot-declarations!132083%_
                   (lambda (_%slot137489%_
                            _%a137491%_
                            _%ac137492%_
                            _%b137493%_
                            _%bc137494%_)
                     (letrec ((_%sigil137496%_
                               (lambda (_%contract137532%_)
                                 (if _%contract137532%_
                                     (let* ((_%__stx156416156418%_
                                             _%contract137532%_)
                                            (_%$%g137537137572%_
                                             (lambda ()
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%__stx156416156418%_))))
                                       (let ((_%__kont156419156420%_
                                              (lambda (_%$%g137539137702%_
                                                       _%$%g137540137704%_)
                                                _%$%g137539137702%_))
                                             (_%__kont156421156422%_
                                              (lambda (_%$%g137553137642%_)
                                                '#f))
                                             (_%__kont156423156424%_
                                              (lambda (_%$%g137560137599%_)
                                                _%$%g137560137599%_)))
                                         (let* ((_%__match156479156480%_
                                                 (lambda (_%$%e137561137579%_
                                                          _%$%hd137562137583%_
                                                          _%$%tl137563137586%_)
                                                   (if (gx#stx-pair?
                                                        _%$%tl137563137586%_)
                                                       (let ((_%$%e137564137589%_
                                                              (gx#syntax-e
                                                               _%$%tl137563137586%_)))
                                                         (let ((_%$%tl137566137596%_
                                                                (##cdr _%$%e137564137589%_))
                                                               (_%$%hd137565137593%_
                                                                (##car _%$%e137564137589%_)))
                                                           (if (gx#stx-null?
                                                                _%$%tl137566137596%_)
                                                               (_%__kont156423156424%_
                                                                _%$%hd137562137583%_)
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (_%$%g137537137572%_)))))
               (let () (declare (not safe)) (_%$%g137537137572%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match156471156472%_
                                                 (lambda (_%$%e137554137622%_
                                                          _%$%hd137555137626%_
                                                          _%$%tl137556137629%_
                                                          _%$%e137557137632%_
                                                          _%$%hd137558137636%_
                                                          _%$%tl137559137639%_)
                                                   (if (gx#stx-null?
                                                        _%$%tl137559137639%_)
                                                       (_%__kont156421156422%_
                                                        _%$%hd137558137636%_)
                                                       (let ()
                                                         (declare (not safe))
                                                         (_%$%g137537137572%_))))))
                                           (if (gx#stx-pair?
                                                _%__stx156416156418%_)
                                               (let ((_%$%e137541137662%_
                                                      (gx#syntax-e
                                                       _%__stx156416156418%_)))
                                                 (let ((_%$%tl137543137669%_
                                                        (##cdr _%$%e137541137662%_))
                                                       (_%$%hd137542137666%_
                                                        (##car _%$%e137541137662%_)))
                                                   (if (gx#identifier?
                                                        _%$%hd137542137666%_)
                                                       (if (gx#free-identifier=?
                                                            |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g159945_|
                                                            _%$%hd137542137666%_)
                                                           (if (gx#stx-pair?
                                                                _%$%tl137543137669%_)
                                                               (let ((_%$%e137544137672%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-e _%$%tl137543137669%_)))
                         (let ((_%$%tl137546137679%_
                                (##cdr _%$%e137544137672%_))
                               (_%$%hd137545137676%_
                                (##car _%$%e137544137672%_)))
                           (if (gx#stx-pair? _%$%tl137546137679%_)
                               (let ((_%$%e137547137682%_
                                      (gx#syntax-e _%$%tl137546137679%_)))
                                 (let ((_%$%tl137549137689%_
                                        (##cdr _%$%e137547137682%_))
                                       (_%$%hd137548137686%_
                                        (##car _%$%e137547137682%_)))
                                   (if (gx#stx-pair? _%$%tl137549137689%_)
                                       (let ((_%$%e137550137692%_
                                              (gx#syntax-e
                                               _%$%tl137549137689%_)))
                                         (let ((_%$%tl137552137699%_
                                                (##cdr _%$%e137550137692%_))
                                               (_%$%hd137551137696%_
                                                (##car _%$%e137550137692%_)))
                                           (if (gx#stx-null?
                                                _%$%tl137552137699%_)
                                               (_%__kont156419156420%_
                                                _%$%hd137548137686%_
                                                _%$%hd137545137676%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g137537137572%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g137537137572%_)))))
                               (_%__match156471156472%_
                                _%$%e137541137662%_
                                _%$%hd137542137666%_
                                _%$%tl137543137669%_
                                _%$%e137544137672%_
                                _%$%hd137545137676%_
                                _%$%tl137546137679%_))))
                       (let () (declare (not safe)) (_%$%g137537137572%_)))
                   (_%__match156479156480%_
                    _%$%e137541137662%_
                    _%$%hd137542137666%_
                    _%$%tl137543137669%_))
               (_%__match156479156480%_
                _%$%e137541137662%_
                _%$%hd137542137666%_
                _%$%tl137543137669%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g137537137572%_))))))
                                     '#f)))
                              (_%same-id?137498%_
                               (lambda (_%a137528%_ _%b137530%_)
                                 (if _%a137528%_
                                     (if (gx#identifier? _%a137528%_)
                                         (if (gx#identifier? _%b137530%_)
                                             (gx#free-identifier=?
                                              _%a137528%_
                                              _%b137530%_)
                                             '#f)
                                         '#f)
                                     (not _%b137530%_)))))
                       (let ((_%a-mode137500%_
                              (let ()
                                (declare (not safe))
                                (_%sigil137496%_ _%ac137492%_)))
                             (_%b-mode137502%_
                              (let ()
                                (declare (not safe))
                                (_%sigil137496%_ _%bc137494%_))))
                         (if (and (let ()
                                    (declare (not safe))
                                    (_%same-id?137498%_
                                     _%a-mode137500%_
                                     _%b-mode137502%_))
                                  (let ((__tmp159947
                                         (and _%ac137492%_
                                              (let ()
                                                (declare (not safe))
                                                (_%contract-predicate132081%_
                                                 _%ac137492%_))))
                                        (__tmp159946
                                         (and _%bc137494%_
                                              (let ()
                                                (declare (not safe))
                                                (_%contract-predicate132081%_
                                                 _%bc137494%_)))))
                                    (declare (not safe))
                                    (_%same-id?137498%_
                                     __tmp159947
                                     __tmp159946))
                                  (let ((__tmp159949
                                         (or _%a137491%_
                                             (gx#datum->syntax '#f ':t)))
                                        (__tmp159948
                                         (or _%b137493%_
                                             (gx#datum->syntax '#f ':t))))
                                    (declare (not safe))
                                    (|gerbil/core/contract~Interface[1]#contract-type-subtype?|
                                     __tmp159949
                                     __tmp159948))
                                  (let ((__tmp159951
                                         (or _%b137493%_
                                             (gx#datum->syntax '#f ':t)))
                                        (__tmp159950
                                         (or _%a137491%_
                                             (gx#datum->syntax '#f ':t))))
                                    (declare (not safe))
                                    (|gerbil/core/contract~Interface[1]#contract-type-subtype?|
                                     __tmp159951
                                     __tmp159950)))
                             '#!void
                             (gx#raise-syntax-error
                              '#f
                              '"Writable slot must keep its inherited type and contract"
                              _%stx132069%_
                              _%slot137489%_
                              (let ((_%$e137520%_ _%ac137492%_))
                                (if _%$e137520%_ _%$e137520%_ _%a137491%_))
                              (let ((_%$e137524%_ _%bc137494%_))
                                (if _%$e137524%_
                                    _%$e137524%_
                                    _%b137493%_))))))))
                  (_%collect-slots132084%_
                   (lambda (_%id137319%_ _%slots137321%_ _%super137322%_)
                     (letrec* ((_%types137324%_ (make-hash-table-eq))
                               (_%contracts137326%_ (make-hash-table-eq))
                               (_%inherited137327%_ '())
                               (_%guards137328%_ '())
                               (_%record!137329%_
                                (lambda (_%slot137480%_
                                         _%type137482%_
                                         _%contract137483%_)
                                  (if (hash-key?
                                       _%types137324%_
                                       _%slot137480%_)
                                      (let ((__tmp159953
                                             (hash-get
                                              _%types137324%_
                                              _%slot137480%_))
                                            (__tmp159952
                                             (hash-get
                                              _%contracts137326%_
                                              _%slot137480%_)))
                                        (declare (not safe))
                                        (_%check-slot-declarations!132083%_
                                         _%slot137480%_
                                         __tmp159953
                                         __tmp159952
                                         _%type137482%_
                                         _%contract137483%_))
                                      (let ()
                                        (hash-put!
                                         _%types137324%_
                                         _%slot137480%_
                                         _%type137482%_)
                                        (if _%contract137483%_
                                            (hash-put!
                                             _%contracts137326%_
                                             _%slot137480%_
                                             _%contract137483%_)
                                            '#!void)))))
                               (_%visit137330%_
                                (lambda (_%super137467%_)
                                  (let ((_%klass137470%_
                                         (let ()
                                           (declare (not safe))
                                           (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                            _%stx132069%_
                                            _%super137467%_))))
                                    (for-each
                                     (lambda (_%slot137473%_)
                                       (if (hash-key?
                                            _%types137324%_
                                            _%slot137473%_)
                                           '#!void
                                           (set! _%inherited137327%_
                                                 (cons _%slot137473%_
                                                       _%inherited137327%_)))
                                       (let ((__tmp159955
                                              (let ()
                                                (declare (not safe))
                                                (|gerbil/core/contract~Using[1]#!class-slot-type|
                                                 _%klass137470%_
                                                 _%slot137473%_)))
                                             (__tmp159954
                                              (let ()
                                                (declare (not safe))
                                                (|gerbil/core/contract~Using[1]#!class-slot-contract|
                                                 _%klass137470%_
                                                 _%slot137473%_))))
                                         (declare (not safe))
                                         (_%record!137329%_
                                          _%slot137473%_
                                          __tmp159955
                                          __tmp159954)))
                                     (let ((_%$e137476%_
                                            (let ((__obj157625
                                                   _%klass137470%_))
                                              (if (##structure-direct-instance-of?
                                                   __obj157625
                                                   'gerbil/core#class-type-info::t)
                                                  (##unchecked-structure-ref
                                                   __obj157625
                                                   '9
                                                   '#f
                                                   '#f)
                                                  (class-slot-ref
                                                   gerbil/core/mop~MOP-2#class-type-info::t
                                                   __obj157625
                                                   'ordered-slots)))))
                                       (if _%$e137476%_
                                           _%$e137476%_
                                           (let ((__tmp159957
                                                  (let ((__obj157626
                                                         _%klass137470%_))
                                                    (if (##structure-direct-instance-of?
                                                         __obj157626
                                                         'gerbil/core#class-type-info::t)
                                                        (##unchecked-structure-ref
                                                         __obj157626
                                                         '7
                                                         '#f
                                                         '#f)
                                                        (class-slot-ref
                                                         gerbil/core/mop~MOP-2#class-type-info::t
                                                         __obj157626
                                                         'slots))))
                                                 (__tmp159956
                                                  (let ((__obj157627
                                                         _%klass137470%_))
                                                    (if (##structure-direct-instance-of?
                                                         __obj157627
                                                         'gerbil/core#class-type-info::t)
                                                        (##unchecked-structure-ref
                                                         __obj157627
                                                         '6
                                                         '#f
                                                         '#f)
                                                        (class-slot-ref
                                                         gerbil/core/mop~MOP-2#class-type-info::t
                                                         __obj157627
                                                         'super)))))
                                             (declare (not safe))
                                             (_%order-slots132088%_
                                              __tmp159957
                                              __tmp159956))))))))
                               (_%name-predicate137331%_
                                (lambda (_%slot137355%_ _%contract137357%_)
                                  (let* ((_%__stx156490156492%_
                                          _%contract137357%_)
                                         (_%$%g137360137375%_
                                          (lambda ()
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%__stx156490156492%_))))
                                    (let ((_%__kont156493156494%_
                                           (lambda (_%$%g137362137413%_
                                                    _%$%g137363137415%_)
                                             (let* ((_%$%g137432137440%_
                                                     (lambda (_%$%g137433137436%_)
                                                       (gx#raise-syntax-error
                                                        '#f
                                                        '"Bad syntax; invalid match target"
                                                        _%$%g137433137436%_)))
                                                    (_%$%g137431137459%_
                                                     (lambda (_%$%g137433137444%_)
                                                       (let ()
                                                         (set! _%guards137328%_
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    'defrule)
                                   (cons (cons _%$%g137433137444%_
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      'value)
                                                     '()))
                                         (cons (cons _%$%g137363137415%_
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            'value)
                                                           '()))
                                               '())))
                             _%guards137328%_))
                 (cons (gx#datum->syntax '#f ':~)
                       (cons _%$%g137433137444%_ _%$%g137362137413%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (__tmp159958
                                                     (gx#stx-identifier
                                                      (gx#datum->syntax
                                                       '#f
                                                       'defclass/c)
                                                      '"@slot-"
                                                      _%id137319%_
                                                      '"-"
                                                      _%slot137355%_)))
                                               (declare (not safe))
                                               (_%$%g137431137459%_
                                                __tmp159958))))
                                          (_%__kont156495156496%_
                                           (lambda () _%contract137357%_)))
                                      (let ((_%__match156513156514%_
                                             (lambda (_%$%e137364137393%_
                                                      _%$%hd137365137397%_
                                                      _%$%tl137366137400%_
                                                      _%$%e137367137403%_
                                                      _%$%hd137368137407%_
                                                      _%$%tl137369137410%_)
                                               (let ((_%$%g137362137413%_
                                                      _%$%tl137369137410%_)
                                                     (_%$%g137363137415%_
                                                      _%$%hd137368137407%_))
                                                 (if (gx#identifier?
                                                      _%$%g137363137415%_)
                                                     (_%__kont156495156496%_)
                                                     (_%__kont156493156494%_
                                                      _%$%g137362137413%_
                                                      _%$%g137363137415%_))))))
                                        (if (gx#stx-pair?
                                             _%__stx156490156492%_)
                                            (let ((_%$%e137364137393%_
                                                   (gx#syntax-e
                                                    _%__stx156490156492%_)))
                                              (let ((_%$%tl137366137400%_
                                                     (##cdr _%$%e137364137393%_))
                                                    (_%$%hd137365137397%_
                                                     (##car _%$%e137364137393%_)))
                                                (if (gx#identifier?
                                                     _%$%hd137365137397%_)
                                                    (if (gx#free-identifier=?
                                                         |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g159959_|
                                                         _%$%hd137365137397%_)
                                                        (if (gx#stx-pair?
                                                             _%$%tl137366137400%_)
                                                            (let ((_%$%e137367137403%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl137366137400%_)))
                      (let ((_%$%tl137369137410%_ (##cdr _%$%e137367137403%_))
                            (_%$%hd137368137407%_ (##car _%$%e137367137403%_)))
                        (_%__match156513156514%_
                         _%$%e137364137393%_
                         _%$%hd137365137397%_
                         _%$%tl137366137400%_
                         _%$%e137367137403%_
                         _%$%hd137368137407%_
                         _%$%tl137369137410%_)))
                    (_%__kont156495156496%_))
                (_%__kont156495156496%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont156495156496%_))))
                                            (_%__kont156495156496%_))))))))
                       (for-each _%visit137330%_ _%super137322%_)
                       (for-each
                        (lambda (_%spec137333%_)
                          (let* ((_%slot137336%_
                                  (let ()
                                    (declare (not safe))
                                    (_%slot-name132076%_ _%spec137333%_)))
                                 (_%type137339%_
                                  (let ()
                                    (declare (not safe))
                                    (_%slot-contract-type132079%_
                                     _%spec137333%_)))
                                 (_%contract137342%_
                                  (if (let ()
                                        (declare (not safe))
                                        (_%slot-contract132077%_
                                         _%spec137333%_))
                                      (let ((__tmp159960
                                             (let ()
                                               (declare (not safe))
                                               (_%slot-contract132077%_
                                                _%spec137333%_))))
                                        (declare (not safe))
                                        (_%contract-normalize132078%_
                                         __tmp159960))
                                      '#f)))
                            (if (or _%type137339%_
                                    _%contract137342%_
                                    (not (hash-key?
                                          _%types137324%_
                                          _%slot137336%_)))
                                (let ((__tmp159961
                                       (if _%contract137342%_
                                           (let ()
                                             (declare (not safe))
                                             (_%name-predicate137331%_
                                              _%slot137336%_
                                              _%contract137342%_))
                                           '#f)))
                                  (declare (not safe))
                                  (_%record!137329%_
                                   _%slot137336%_
                                   _%type137339%_
                                   __tmp159961))
                                '#!void)))
                        _%slots137321%_)
                       (values (reverse! _%inherited137327%_)
                               _%types137324%_
                               _%contracts137326%_
                               (reverse! _%guards137328%_)))))
                  (_%get-slot-table132085%_
                   (lambda (_%slots137262%_
                            _%mixin-slots137264%_
                            _%super137265%_
                            _%contract-e137266%_
                            _%getf137267%_
                            _%mixf137268%_)
                     (letrec* ((_%tab137270%_ (make-hash-table-eq)))
                       (for-each
                        (lambda (_%slot137273%_)
                          (for-each
                           (lambda (_%super-type137276%_)
                             (let* ((_%klass137279%_
                                     (gx#syntax-local-value
                                      _%super-type137276%_))
                                    (_%$e137282%_
                                     (hash-get _%tab137270%_ _%slot137273%_)))
                               (if _%$e137282%_
                                   (let ((_%$e137289%_
                                          (_%getf137267%_
                                           _%klass137279%_
                                           _%slot137273%_)))
                                     (if _%$e137289%_
                                         (hash-put!
                                          _%tab137270%_
                                          _%slot137273%_
                                          (_%mixf137268%_
                                           _%slot137273%_
                                           _%$e137282%_
                                           _%$e137289%_))
                                         '#!void))
                                   (let ((_%$e137296%_
                                          (_%getf137267%_
                                           _%klass137279%_
                                           _%slot137273%_)))
                                     (if _%$e137296%_
                                         (hash-put!
                                          _%tab137270%_
                                          _%slot137273%_
                                          _%$e137296%_)
                                         '#!void)))))
                           _%super137265%_))
                        _%mixin-slots137264%_)
                       (for-each
                        (lambda (_%slot-spec137303%_)
                          (let ((_%slot137306%_
                                 (let ()
                                   (declare (not safe))
                                   (_%slot-name132076%_ _%slot-spec137303%_)))
                                (_%a137308%_
                                 (_%contract-e137266%_ _%slot-spec137303%_)))
                            (if _%a137308%_
                                (let ((_%$e137310%_
                                       (hash-get
                                        _%tab137270%_
                                        _%slot137306%_)))
                                  (if _%$e137310%_
                                      (hash-put!
                                       _%tab137270%_
                                       _%slot137306%_
                                       (_%mixf137268%_
                                        _%slot137306%_
                                        _%a137308%_
                                        _%$e137310%_))
                                      (hash-put!
                                       _%tab137270%_
                                       _%slot137306%_
                                       _%a137308%_)))
                                '#!void)))
                        _%slots137262%_)
                       _%tab137270%_)))
                  (_%get-slot-defaults132086%_
                   (lambda (_%slots137252%_
                            _%mixin-slots137254%_
                            _%super137255%_)
                     (let ((__tmp159962
                            (lambda (_%slot137257%_ _%a137259%_ _%b137260%_)
                              _%a137259%_)))
                       (declare (not safe))
                       (_%get-slot-table132085%_
                        _%slots137252%_
                        _%mixin-slots137254%_
                        _%super137255%_
                        _%slot-default132082%_
                        |gerbil/core/contract~Using[1]#!class-slot-default|
                        __tmp159962))))
                  (_%syntax-local-value/context132087%_
                   (lambda (_%id137246%_)
                     (gx#syntax-local-value
                      _%id137246%_
                      (lambda (_%id137249%_)
                        (gx#raise-syntax-error
                         '#f
                         '"not a class meta type binding"
                         _%stx132069%_
                         _%id137249%_)))))
                  (_%order-slots132088%_
                   (lambda (_%slots137225%_ _%super137227%_)
                     (let ((_g159963_
                            (c4-linearize
                             '()
                             _%super137227%_
                             'get-precedence-list:
                             (lambda (_%id137229%_)
                               (cons _%id137229%_
                                     (let ((__tmp159965
                                            (let ()
                                              (declare (not safe))
                                              (_%syntax-local-value/context132087%_
                                               _%id137229%_))))
                                       (declare (not safe))
                                       (gerbil/core/contract~ClassMeta#!class-precedence-list
                                        __tmp159965))))
                             'struct:
                             (lambda (_%id137232%_)
                               (let ((__obj157628
                                      (let ()
                                        (declare (not safe))
                                        (_%syntax-local-value/context132087%_
                                         _%id137232%_))))
                                 (if (##structure-direct-instance-of?
                                      __obj157628
                                      'gerbil/core#class-type-info::t)
                                     (##unchecked-structure-ref
                                      __obj157628
                                      '10
                                      '#f
                                      '#f)
                                     (class-slot-ref
                                      gerbil/core/mop~MOP-2#class-type-info::t
                                      __obj157628
                                      'struct?))))
                             'eq:
                             gx#free-identifier=?
                             'get-name:
                             gx#stx-e)))
                       (begin
                         (let ((_g159964_
                                (if (##values? _g159963_)
                                    (##values-length _g159963_)
                                    1)))
                           (if (not (##fx= _g159964_ 2))
                               (error "Context expects 2 values" _g159964_)))
                         (let ((_%precedence137235%_
                                (##values-ref _g159963_ 0))
                               (_%base-struct137237%_
                                (##values-ref _g159963_ 1)))
                           (c4-compute-class-slots
                            _%precedence137235%_
                            _%slots137225%_
                            (lambda (_%id137239%_)
                              (let ((__obj157629
                                     (let ()
                                       (declare (not safe))
                                       (_%syntax-local-value/context132087%_
                                        _%id137239%_))))
                                (if (##structure-direct-instance-of?
                                     __obj157629
                                     'gerbil/core#class-type-info::t)
                                    (##unchecked-structure-ref
                                     __obj157629
                                     '7
                                     '#f
                                     '#f)
                                    (class-slot-ref
                                     gerbil/core/mop~MOP-2#class-type-info::t
                                     __obj157629
                                     'slots))))
                            (lambda (_%layout137242%_ _%offsets137244%_)
                              (cdr _%layout137242%_))))))))
                  (_%wrap132089%_
                   (lambda (_%e-stx137222%_)
                     (gx#stx-wrap-source
                      _%e-stx137222%_
                      (gx#stx-source _%stx132069%_))))
                  (_%generate-defclass132090%_
                   (lambda (_%id132240%_
                            _%declared-supers132242%_
                            _%slots132243%_
                            _%body132244%_)
                     (letrec ((_%make-id132246%_
                               (lambda _%args137219%_
                                 (apply gx#stx-identifier
                                        _%id132240%_
                                        _%args137219%_))))
                       (gx#check-duplicate-identifiers
                        (map _%slot-name132076%_ _%slots132243%_)
                        _%stx132069%_)
                       (let ()
                         (declare (not safe))
                         (|gerbil/core/contract~Interface[1]#check-signature-spec!__%|
                          '#f
                          absent-value
                          '#f
                          _%stx132069%_
                          _%slots132243%_))
                       (let ()
                         (declare (not safe))
                         (_%check-typedef-body!132075%_ _%body132244%_))
                       (let* ((_%super-ref132328%_
                               (let* ((_%__stx156516156518%_ _%mode132072%_)
                                      (_%$%g132250132265%_
                                       (lambda ()
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%__stx156516156518%_))))
                                 (let ((_%__kont156519156520%_
                                        (lambda (_%$%g132252132307%_)
                                          (cons _%$%g132252132307%_ '())))
                                       (_%__kont156521156522%_
                                        (lambda () _%declared-supers132242%_)))
                                   (if (gx#stx-pair? _%__stx156516156518%_)
                                       (let ((_%$%e132253132283%_
                                              (gx#syntax-e
                                               _%__stx156516156518%_)))
                                         (let ((_%$%tl132255132290%_
                                                (##cdr _%$%e132253132283%_))
                                               (_%$%hd132254132287%_
                                                (##car _%$%e132253132283%_)))
                                           (if (gx#stx-datum?
                                                _%$%hd132254132287%_)
                                               (let ((_%$%e132256132293%_
                                                      (gx#stx-e
                                                       _%$%hd132254132287%_)))
                                                 (if (equal? _%$%e132256132293%_
                                                             'instance:)
                                                     (if (gx#stx-pair?
                                                          _%$%tl132255132290%_)
                                                         (let ((_%$%e132257132297%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl132255132290%_)))
                   (let ((_%$%tl132259132304%_ (##cdr _%$%e132257132297%_))
                         (_%$%hd132258132301%_ (##car _%$%e132257132297%_)))
                     (if (gx#stx-null? _%$%tl132259132304%_)
                         (_%__kont156519156520%_ _%$%hd132258132301%_)
                         (_%__kont156521156522%_))))
                 (_%__kont156521156522%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont156521156522%_)))
                                               (_%__kont156521156522%_))))
                                       (_%__kont156521156522%_)))))
                              (_g159966_
                               (let ()
                                 (declare (not safe))
                                 (_%collect-slots132084%_
                                  _%id132240%_
                                  _%slots132243%_
                                  _%declared-supers132242%_))))
                         (begin
                           #!void
                           (let ((_%mixin-slots132331%_
                                  (##values-ref _g159966_ 0))
                                 (_%slot-type-table132333%_
                                  (##values-ref _g159966_ 1))
                                 (_%slot-contract-table132334%_
                                  (##values-ref _g159966_ 2))
                                 (_%guards132335%_ (##values-ref _g159966_ 3)))
                             (let* ((_%slot-default-table132337%_
                                     (let ()
                                       (declare (not safe))
                                       (_%get-slot-defaults132086%_
                                        _%slots132243%_
                                        _%mixin-slots132331%_
                                        _%declared-supers132242%_)))
                                    (_%ordered-slots132340%_
                                     (let ((__tmp159967
                                            (map _%slot-name132076%_
                                                 _%slots132243%_)))
                                       (declare (not safe))
                                       (_%order-slots132088%_
                                        __tmp159967
                                        _%super-ref132328%_)))
                                    (_%slots132345%_
                                     (map _%slot-name132076%_ _%slots132243%_))
                                    (_%mixin-slots132351%_
                                     (filter (lambda (_%slot132348%_)
                                               (not (memq _%slot132348%_
                                                          _%slots132345%_)))
                                             _%mixin-slots132331%_))
                                    (_%name132354%_
                                     (symbol->string (gx#stx-e _%id132240%_)))
                                    (_%super132357%_
                                     (map gx#syntax-local-value
                                          _%super-ref132328%_))
                                    (_%struct?132360%_
                                     (gx#stx-e
                                      (gx#stx-getq 'struct: _%body132244%_)))
                                    (_%$%g132363132371%_
                                     (lambda (_%$%g132364132367%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g132364132367%_)))
                                    (_%$%g132362137215%_
                                     (lambda (_%$%g132364132375%_)
                                       (let* ((_%$%g132399132407%_
                                               (lambda (_%$%g132400132403%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g132400132403%_)))
                                              (_%$%g132398137211%_
                                               (lambda (_%$%g132400132411%_)
                                                 (let* ((_%$%g132427132435%_
                                                         (lambda (_%$%g132428132431%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g132428132431%_)))
                                                        (_%$%g132426137207%_
                                                         (lambda (_%$%g132428132439%_)
                                                           (let* ((_%$%g132455132463%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g132456132459%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g132456132459%_)))
                          (_%$%g132454137203%_
                           (lambda (_%$%g132456132467%_)
                             (let* ((_%$%g132483132491%_
                                     (lambda (_%$%g132484132487%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g132484132487%_)))
                                    (_%$%g132482137199%_
                                     (lambda (_%$%g132484132495%_)
                                       (let* ((_%$%g132511132528%_
                                               (lambda (_%$%g132512132524%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g132512132524%_)))
                                              (_%$%g132510137195%_
                                               (lambda (_%$%g132512132532%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g132512132532%_)
                                                     (let ((_g159968_
                                                            (gx#syntax-split-splice
                                                             _%$%g132512132532%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g159969_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g159968_)
                            (##values-length _g159968_)
                            1)))
                   (if (not (##fx= _g159969_ 2))
                       (error "Context expects 2 values" _g159969_)))
                 (let ((_%$%target132514132535%_ (##values-ref _g159968_ 0))
                       (_%$%tl132516132538%_ (##values-ref _g159968_ 1)))
                   (if (gx#stx-null? _%$%tl132516132538%_)
                       (letrec ((_%$%loop132517132541%_
                                 (lambda (_%$%hd132515132545%_
                                          _%$%slot132521132548%_)
                                   (if (gx#stx-pair? _%$%hd132515132545%_)
                                       (let ((_%$%e132518132550%_
                                              (gx#syntax-e
                                               _%$%hd132515132545%_)))
                                         (let ((_%$%lp-hd132519132554%_
                                                (##car _%$%e132518132550%_))
                                               (_%$%lp-tl132520132557%_
                                                (##cdr _%$%e132518132550%_)))
                                           (let ((__tmp159970
                                                  (cons _%$%lp-hd132519132554%_
                                                        _%$%slot132521132548%_)))
                                             (declare (not safe))
                                             (_%$%loop132517132541%_
                                              _%$%lp-tl132520132557%_
                                              __tmp159970))))
                                       (let* ((_%$%slot132522132560%_
                                               (reverse _%$%slot132521132548%_))
                                              (_%$%g132580132597%_
                                               (lambda (_%$%g132581132593%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g132581132593%_)))
                                              (_%$%g132579137191%_
                                               (lambda (_%$%g132581132601%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g132581132601%_)
                                                     (let ((_g159971_
                                                            (gx#syntax-split-splice
                                                             _%$%g132581132601%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g159972_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g159971_)
                            (##values-length _g159971_)
                            1)))
                   (if (not (##fx= _g159972_ 2))
                       (error "Context expects 2 values" _g159972_)))
                 (let ((_%$%target132583132604%_ (##values-ref _g159971_ 0))
                       (_%$%tl132585132607%_ (##values-ref _g159971_ 1)))
                   (if (gx#stx-null? _%$%tl132585132607%_)
                       (letrec ((_%$%loop132586132610%_
                                 (lambda (_%$%hd132584132614%_
                                          _%$%ordered-slot132590132617%_)
                                   (if (gx#stx-pair? _%$%hd132584132614%_)
                                       (let ((_%$%e132587132619%_
                                              (gx#syntax-e
                                               _%$%hd132584132614%_)))
                                         (let ((_%$%lp-hd132588132623%_
                                                (##car _%$%e132587132619%_))
                                               (_%$%lp-tl132589132626%_
                                                (##cdr _%$%e132587132619%_)))
                                           (let ((__tmp159973
                                                  (cons _%$%lp-hd132588132623%_
                                                        _%$%ordered-slot132590132617%_)))
                                             (declare (not safe))
                                             (_%$%loop132586132610%_
                                              _%$%lp-tl132589132626%_
                                              __tmp159973))))
                                       (let* ((_%$%ordered-slot132591132629%_
                                               (reverse _%$%ordered-slot132590132617%_))
                                              (_%$%g132649132666%_
                                               (lambda (_%$%g132650132662%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g132650132662%_)))
                                              (_%$%g132648137182%_
                                               (lambda (_%$%g132650132670%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g132650132670%_)
                                                     (let ((_g159974_
                                                            (gx#syntax-split-splice
                                                             _%$%g132650132670%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g159975_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g159974_)
                            (##values-length _g159974_)
                            1)))
                   (if (not (##fx= _g159975_ 2))
                       (error "Context expects 2 values" _g159975_)))
                 (let ((_%$%target132652132673%_ (##values-ref _g159974_ 0))
                       (_%$%tl132654132676%_ (##values-ref _g159974_ 1)))
                   (if (gx#stx-null? _%$%tl132654132676%_)
                       (letrec ((_%$%loop132655132679%_
                                 (lambda (_%$%hd132653132683%_
                                          _%$%getf132659132686%_)
                                   (if (gx#stx-pair? _%$%hd132653132683%_)
                                       (let ((_%$%e132656132688%_
                                              (gx#syntax-e
                                               _%$%hd132653132683%_)))
                                         (let ((_%$%lp-hd132657132692%_
                                                (##car _%$%e132656132688%_))
                                               (_%$%lp-tl132658132695%_
                                                (##cdr _%$%e132656132688%_)))
                                           (let ((__tmp159976
                                                  (cons _%$%lp-hd132657132692%_
                                                        _%$%getf132659132686%_)))
                                             (declare (not safe))
                                             (_%$%loop132655132679%_
                                              _%$%lp-tl132658132695%_
                                              __tmp159976))))
                                       (let* ((_%$%getf132660132698%_
                                               (reverse _%$%getf132659132686%_))
                                              (_%$%g132718132735%_
                                               (lambda (_%$%g132719132731%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g132719132731%_)))
                                              (_%$%g132717137173%_
                                               (lambda (_%$%g132719132739%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g132719132739%_)
                                                     (let ((_g159977_
                                                            (gx#syntax-split-splice
                                                             _%$%g132719132739%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g159978_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g159977_)
                            (##values-length _g159977_)
                            1)))
                   (if (not (##fx= _g159978_ 2))
                       (error "Context expects 2 values" _g159978_)))
                 (let ((_%$%target132721132742%_ (##values-ref _g159977_ 0))
                       (_%$%tl132723132745%_ (##values-ref _g159977_ 1)))
                   (if (gx#stx-null? _%$%tl132723132745%_)
                       (letrec ((_%$%loop132724132748%_
                                 (lambda (_%$%hd132722132752%_
                                          _%$%setf132728132755%_)
                                   (if (gx#stx-pair? _%$%hd132722132752%_)
                                       (let ((_%$%e132725132757%_
                                              (gx#syntax-e
                                               _%$%hd132722132752%_)))
                                         (let ((_%$%lp-hd132726132761%_
                                                (##car _%$%e132725132757%_))
                                               (_%$%lp-tl132727132764%_
                                                (##cdr _%$%e132725132757%_)))
                                           (let ((__tmp159979
                                                  (cons _%$%lp-hd132726132761%_
                                                        _%$%setf132728132755%_)))
                                             (declare (not safe))
                                             (_%$%loop132724132748%_
                                              _%$%lp-tl132727132764%_
                                              __tmp159979))))
                                       (let* ((_%$%setf132729132767%_
                                               (reverse _%$%setf132728132755%_))
                                              (_%$%g132787132804%_
                                               (lambda (_%$%g132788132800%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g132788132800%_)))
                                              (_%$%g132786137164%_
                                               (lambda (_%$%g132788132808%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g132788132808%_)
                                                     (let ((_g159980_
                                                            (gx#syntax-split-splice
                                                             _%$%g132788132808%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g159981_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g159980_)
                            (##values-length _g159980_)
                            1)))
                   (if (not (##fx= _g159981_ 2))
                       (error "Context expects 2 values" _g159981_)))
                 (let ((_%$%target132790132811%_ (##values-ref _g159980_ 0))
                       (_%$%tl132792132814%_ (##values-ref _g159980_ 1)))
                   (if (gx#stx-null? _%$%tl132792132814%_)
                       (letrec ((_%$%loop132793132817%_
                                 (lambda (_%$%hd132791132821%_
                                          _%$%rawsetf132797132824%_)
                                   (if (gx#stx-pair? _%$%hd132791132821%_)
                                       (let ((_%$%e132794132826%_
                                              (gx#syntax-e
                                               _%$%hd132791132821%_)))
                                         (let ((_%$%lp-hd132795132830%_
                                                (##car _%$%e132794132826%_))
                                               (_%$%lp-tl132796132833%_
                                                (##cdr _%$%e132794132826%_)))
                                           (let ((__tmp159982
                                                  (cons _%$%lp-hd132795132830%_
                                                        _%$%rawsetf132797132824%_)))
                                             (declare (not safe))
                                             (_%$%loop132793132817%_
                                              _%$%lp-tl132796132833%_
                                              __tmp159982))))
                                       (let* ((_%$%rawsetf132798132836%_
                                               (reverse _%$%rawsetf132797132824%_))
                                              (_%$%g132856132873%_
                                               (lambda (_%$%g132857132869%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g132857132869%_)))
                                              (_%$%g132855137160%_
                                               (lambda (_%$%g132857132877%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g132857132877%_)
                                                     (let ((_g159983_
                                                            (gx#syntax-split-splice
                                                             _%$%g132857132877%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g159984_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g159983_)
                            (##values-length _g159983_)
                            1)))
                   (if (not (##fx= _g159984_ 2))
                       (error "Context expects 2 values" _g159984_)))
                 (let ((_%$%target132859132880%_ (##values-ref _g159983_ 0))
                       (_%$%tl132861132883%_ (##values-ref _g159983_ 1)))
                   (if (gx#stx-null? _%$%tl132861132883%_)
                       (letrec ((_%$%loop132862132886%_
                                 (lambda (_%$%hd132860132890%_
                                          _%$%mixin-slot132866132893%_)
                                   (if (gx#stx-pair? _%$%hd132860132890%_)
                                       (let ((_%$%e132863132895%_
                                              (gx#syntax-e
                                               _%$%hd132860132890%_)))
                                         (let ((_%$%lp-hd132864132899%_
                                                (##car _%$%e132863132895%_))
                                               (_%$%lp-tl132865132902%_
                                                (##cdr _%$%e132863132895%_)))
                                           (let ((__tmp159985
                                                  (cons _%$%lp-hd132864132899%_
                                                        _%$%mixin-slot132866132893%_)))
                                             (declare (not safe))
                                             (_%$%loop132862132886%_
                                              _%$%lp-tl132865132902%_
                                              __tmp159985))))
                                       (let* ((_%$%mixin-slot132867132905%_
                                               (reverse _%$%mixin-slot132866132893%_))
                                              (_%$%g132925132942%_
                                               (lambda (_%$%g132926132938%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g132926132938%_)))
                                              (_%$%g132924137151%_
                                               (lambda (_%$%g132926132946%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g132926132946%_)
                                                     (let ((_g159986_
                                                            (gx#syntax-split-splice
                                                             _%$%g132926132946%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g159987_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g159986_)
                            (##values-length _g159986_)
                            1)))
                   (if (not (##fx= _g159987_ 2))
                       (error "Context expects 2 values" _g159987_)))
                 (let ((_%$%target132928132949%_ (##values-ref _g159986_ 0))
                       (_%$%tl132930132952%_ (##values-ref _g159986_ 1)))
                   (if (gx#stx-null? _%$%tl132930132952%_)
                       (letrec ((_%$%loop132931132955%_
                                 (lambda (_%$%hd132929132959%_
                                          _%$%mixin-getf132935132962%_)
                                   (if (gx#stx-pair? _%$%hd132929132959%_)
                                       (let ((_%$%e132932132964%_
                                              (gx#syntax-e
                                               _%$%hd132929132959%_)))
                                         (let ((_%$%lp-hd132933132968%_
                                                (##car _%$%e132932132964%_))
                                               (_%$%lp-tl132934132971%_
                                                (##cdr _%$%e132932132964%_)))
                                           (let ((__tmp159988
                                                  (cons _%$%lp-hd132933132968%_
                                                        _%$%mixin-getf132935132962%_)))
                                             (declare (not safe))
                                             (_%$%loop132931132955%_
                                              _%$%lp-tl132934132971%_
                                              __tmp159988))))
                                       (let* ((_%$%mixin-getf132936132974%_
                                               (reverse _%$%mixin-getf132935132962%_))
                                              (_%$%g132994133011%_
                                               (lambda (_%$%g132995133007%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g132995133007%_)))
                                              (_%$%g132993137142%_
                                               (lambda (_%$%g132995133015%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g132995133015%_)
                                                     (let ((_g159989_
                                                            (gx#syntax-split-splice
                                                             _%$%g132995133015%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g159990_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g159989_)
                            (##values-length _g159989_)
                            1)))
                   (if (not (##fx= _g159990_ 2))
                       (error "Context expects 2 values" _g159990_)))
                 (let ((_%$%target132997133018%_ (##values-ref _g159989_ 0))
                       (_%$%tl132999133021%_ (##values-ref _g159989_ 1)))
                   (if (gx#stx-null? _%$%tl132999133021%_)
                       (letrec ((_%$%loop133000133024%_
                                 (lambda (_%$%hd132998133028%_
                                          _%$%mixin-setf133004133031%_)
                                   (if (gx#stx-pair? _%$%hd132998133028%_)
                                       (let ((_%$%e133001133033%_
                                              (gx#syntax-e
                                               _%$%hd132998133028%_)))
                                         (let ((_%$%lp-hd133002133037%_
                                                (##car _%$%e133001133033%_))
                                               (_%$%lp-tl133003133040%_
                                                (##cdr _%$%e133001133033%_)))
                                           (let ((__tmp159991
                                                  (cons _%$%lp-hd133002133037%_
                                                        _%$%mixin-setf133004133031%_)))
                                             (declare (not safe))
                                             (_%$%loop133000133024%_
                                              _%$%lp-tl133003133040%_
                                              __tmp159991))))
                                       (let* ((_%$%mixin-setf133005133043%_
                                               (reverse _%$%mixin-setf133004133031%_))
                                              (_%$%g133063133080%_
                                               (lambda (_%$%g133064133076%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g133064133076%_)))
                                              (_%$%g133062137133%_
                                               (lambda (_%$%g133064133084%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g133064133084%_)
                                                     (let ((_g159992_
                                                            (gx#syntax-split-splice
                                                             _%$%g133064133084%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g159993_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g159992_)
                            (##values-length _g159992_)
                            1)))
                   (if (not (##fx= _g159993_ 2))
                       (error "Context expects 2 values" _g159993_)))
                 (let ((_%$%target133066133087%_ (##values-ref _g159992_ 0))
                       (_%$%tl133068133090%_ (##values-ref _g159992_ 1)))
                   (if (gx#stx-null? _%$%tl133068133090%_)
                       (letrec ((_%$%loop133069133093%_
                                 (lambda (_%$%hd133067133097%_
                                          _%$%mixin-rawsetf133073133100%_)
                                   (if (gx#stx-pair? _%$%hd133067133097%_)
                                       (let ((_%$%e133070133102%_
                                              (gx#syntax-e
                                               _%$%hd133067133097%_)))
                                         (let ((_%$%lp-hd133071133106%_
                                                (##car _%$%e133070133102%_))
                                               (_%$%lp-tl133072133109%_
                                                (##cdr _%$%e133070133102%_)))
                                           (let ((__tmp159994
                                                  (cons _%$%lp-hd133071133106%_
                                                        _%$%mixin-rawsetf133073133100%_)))
                                             (declare (not safe))
                                             (_%$%loop133069133093%_
                                              _%$%lp-tl133072133109%_
                                              __tmp159994))))
                                       (let* ((_%$%mixin-rawsetf133074133112%_
                                               (reverse _%$%mixin-rawsetf133073133100%_))
                                              (_%$%g133132133149%_
                                               (lambda (_%$%g133133133145%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g133133133145%_)))
                                              (_%$%g133131137116%_
                                               (lambda (_%$%g133133133153%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g133133133153%_)
                                                     (let ((_g159995_
                                                            (gx#syntax-split-splice
                                                             _%$%g133133133153%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g159996_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g159995_)
                            (##values-length _g159995_)
                            1)))
                   (if (not (##fx= _g159996_ 2))
                       (error "Context expects 2 values" _g159996_)))
                 (let ((_%$%target133135133156%_ (##values-ref _g159995_ 0))
                       (_%$%tl133137133159%_ (##values-ref _g159995_ 1)))
                   (if (gx#stx-null? _%$%tl133137133159%_)
                       (letrec ((_%$%loop133138133162%_
                                 (lambda (_%$%hd133136133166%_
                                          _%$%ugetf133142133169%_)
                                   (if (gx#stx-pair? _%$%hd133136133166%_)
                                       (let ((_%$%e133139133171%_
                                              (gx#syntax-e
                                               _%$%hd133136133166%_)))
                                         (let ((_%$%lp-hd133140133175%_
                                                (##car _%$%e133139133171%_))
                                               (_%$%lp-tl133141133178%_
                                                (##cdr _%$%e133139133171%_)))
                                           (let ((__tmp159997
                                                  (cons _%$%lp-hd133140133175%_
                                                        _%$%ugetf133142133169%_)))
                                             (declare (not safe))
                                             (_%$%loop133138133162%_
                                              _%$%lp-tl133141133178%_
                                              __tmp159997))))
                                       (let* ((_%$%ugetf133143133181%_
                                               (reverse _%$%ugetf133142133169%_))
                                              (_%$%g133201133218%_
                                               (lambda (_%$%g133202133214%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g133202133214%_)))
                                              (_%$%g133200137099%_
                                               (lambda (_%$%g133202133222%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g133202133222%_)
                                                     (let ((_g159998_
                                                            (gx#syntax-split-splice
                                                             _%$%g133202133222%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g159999_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g159998_)
                            (##values-length _g159998_)
                            1)))
                   (if (not (##fx= _g159999_ 2))
                       (error "Context expects 2 values" _g159999_)))
                 (let ((_%$%target133204133225%_ (##values-ref _g159998_ 0))
                       (_%$%tl133206133228%_ (##values-ref _g159998_ 1)))
                   (if (gx#stx-null? _%$%tl133206133228%_)
                       (letrec ((_%$%loop133207133231%_
                                 (lambda (_%$%hd133205133235%_
                                          _%$%usetf133211133238%_)
                                   (if (gx#stx-pair? _%$%hd133205133235%_)
                                       (let ((_%$%e133208133240%_
                                              (gx#syntax-e
                                               _%$%hd133205133235%_)))
                                         (let ((_%$%lp-hd133209133244%_
                                                (##car _%$%e133208133240%_))
                                               (_%$%lp-tl133210133247%_
                                                (##cdr _%$%e133208133240%_)))
                                           (let ((__tmp160000
                                                  (cons _%$%lp-hd133209133244%_
                                                        _%$%usetf133211133238%_)))
                                             (declare (not safe))
                                             (_%$%loop133207133231%_
                                              _%$%lp-tl133210133247%_
                                              __tmp160000))))
                                       (let* ((_%$%usetf133212133250%_
                                               (reverse _%$%usetf133211133238%_))
                                              (_%$%g133270133287%_
                                               (lambda (_%$%g133271133283%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g133271133283%_)))
                                              (_%$%g133269137082%_
                                               (lambda (_%$%g133271133291%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g133271133291%_)
                                                     (let ((_g160001_
                                                            (gx#syntax-split-splice
                                                             _%$%g133271133291%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g160002_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g160001_)
                            (##values-length _g160001_)
                            1)))
                   (if (not (##fx= _g160002_ 2))
                       (error "Context expects 2 values" _g160002_)))
                 (let ((_%$%target133273133294%_ (##values-ref _g160001_ 0))
                       (_%$%tl133275133297%_ (##values-ref _g160001_ 1)))
                   (if (gx#stx-null? _%$%tl133275133297%_)
                       (letrec ((_%$%loop133276133300%_
                                 (lambda (_%$%hd133274133304%_
                                          _%$%mixin-ugetf133280133307%_)
                                   (if (gx#stx-pair? _%$%hd133274133304%_)
                                       (let ((_%$%e133277133309%_
                                              (gx#syntax-e
                                               _%$%hd133274133304%_)))
                                         (let ((_%$%lp-hd133278133313%_
                                                (##car _%$%e133277133309%_))
                                               (_%$%lp-tl133279133316%_
                                                (##cdr _%$%e133277133309%_)))
                                           (let ((__tmp160003
                                                  (cons _%$%lp-hd133278133313%_
                                                        _%$%mixin-ugetf133280133307%_)))
                                             (declare (not safe))
                                             (_%$%loop133276133300%_
                                              _%$%lp-tl133279133316%_
                                              __tmp160003))))
                                       (let* ((_%$%mixin-ugetf133281133319%_
                                               (reverse _%$%mixin-ugetf133280133307%_))
                                              (_%$%g133339133356%_
                                               (lambda (_%$%g133340133352%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g133340133352%_)))
                                              (_%$%g133338137065%_
                                               (lambda (_%$%g133340133360%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g133340133360%_)
                                                     (let ((_g160004_
                                                            (gx#syntax-split-splice
                                                             _%$%g133340133360%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g160005_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g160004_)
                            (##values-length _g160004_)
                            1)))
                   (if (not (##fx= _g160005_ 2))
                       (error "Context expects 2 values" _g160005_)))
                 (let ((_%$%target133342133363%_ (##values-ref _g160004_ 0))
                       (_%$%tl133344133366%_ (##values-ref _g160004_ 1)))
                   (if (gx#stx-null? _%$%tl133344133366%_)
                       (letrec ((_%$%loop133345133369%_
                                 (lambda (_%$%hd133343133373%_
                                          _%$%mixin-usetf133349133376%_)
                                   (if (gx#stx-pair? _%$%hd133343133373%_)
                                       (let ((_%$%e133346133378%_
                                              (gx#syntax-e
                                               _%$%hd133343133373%_)))
                                         (let ((_%$%lp-hd133347133382%_
                                                (##car _%$%e133346133378%_))
                                               (_%$%lp-tl133348133385%_
                                                (##cdr _%$%e133346133378%_)))
                                           (let ((__tmp160006
                                                  (cons _%$%lp-hd133347133382%_
                                                        _%$%mixin-usetf133349133376%_)))
                                             (declare (not safe))
                                             (_%$%loop133345133369%_
                                              _%$%lp-tl133348133385%_
                                              __tmp160006))))
                                       (let* ((_%$%mixin-usetf133350133388%_
                                               (reverse _%$%mixin-usetf133349133376%_))
                                              (_%type-slots133553%_
                                               (if (gx#stx-null?
                                                    _%slots132345%_)
                                                   '()
                                                   (cons 'slots:
                                                         (cons (map (lambda (_%slot133412%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     _%getf133414%_
                                     _%setf133415%_
                                     _%rawsetf133416%_)
                              (let* ((_%$%g133418133441%_
                                      (lambda (_%$%g133419133437%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g133419133437%_)))
                                     (_%$%g133417133517%_
                                      (lambda (_%$%g133419133445%_)
                                        (if (gx#stx-pair? _%$%g133419133445%_)
                                            (let ((_%$%e133424133448%_
                                                   (gx#syntax-e
                                                    _%$%g133419133445%_)))
                                              (let ((_%$%hd133425133452%_
                                                     (##car _%$%e133424133448%_))
                                                    (_%$%tl133426133455%_
                                                     (##cdr _%$%e133424133448%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl133426133455%_)
                                                    (let ((_%$%e133427133458%_
                                                           (gx#syntax-e
                                                            _%$%tl133426133455%_)))
                                                      (let ((_%$%hd133428133462%_
                                                             (##car _%$%e133427133458%_))
                                                            (_%$%tl133429133465%_
                                                             (##cdr _%$%e133427133458%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl133429133465%_)
                                                            (let ((_%$%e133430133468%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl133429133465%_)))
                      (let ((_%$%hd133431133472%_ (##car _%$%e133430133468%_))
                            (_%$%tl133432133475%_ (##cdr _%$%e133430133468%_)))
                        (if (gx#stx-pair? _%$%tl133432133475%_)
                            (let ((_%$%e133433133478%_
                                   (gx#syntax-e _%$%tl133432133475%_)))
                              (let ((_%$%hd133434133482%_
                                     (##car _%$%e133433133478%_))
                                    (_%$%tl133435133485%_
                                     (##cdr _%$%e133433133478%_)))
                                (if (gx#stx-null? _%$%tl133435133485%_)
                                    (if (hash-get
                                         _%slot-contract-table132334%_
                                         (gx#stx-e _%$%hd133425133452%_))
                                        (cons _%$%hd133425133452%_
                                              (cons _%$%hd133428133462%_
                                                    (cons _%$%hd133434133482%_
                                                          '())))
                                        (cons _%$%hd133425133452%_
                                              (cons _%$%hd133428133462%_
                                                    (cons _%$%hd133431133472%_
                                                          '()))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g133418133441%_
                                       _%$%g133419133445%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g133418133441%_ _%$%g133419133445%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g133418133441%_ _%$%g133419133445%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g133418133441%_
                                                       _%$%g133419133445%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g133418133441%_
                                               _%$%g133419133445%_)))))
                                     (__tmp160007
                                      (list _%slot133412%_
                                            _%getf133414%_
                                            _%setf133415%_
                                            _%rawsetf133416%_)))
                                (declare (not safe))
                                (_%$%g133417133517%_ __tmp160007)))
                            (foldr (lambda (_%$%g133520133523%_
                                            _%$%g133521133526%_)
                                     (cons _%$%g133520133523%_
                                           _%$%g133521133526%_))
                                   '()
                                   _%$%slot132522132560%_)
                            (foldr (lambda (_%$%g133528133531%_
                                            _%$%g133529133534%_)
                                     (cons _%$%g133528133531%_
                                           _%$%g133529133534%_))
                                   '()
                                   _%$%getf132660132698%_)
                            (foldr (lambda (_%$%g133536133539%_
                                            _%$%g133537133542%_)
                                     (cons _%$%g133536133539%_
                                           _%$%g133537133542%_))
                                   '()
                                   _%$%setf132729132767%_)
                            (foldr (lambda (_%$%g133544133547%_
                                            _%$%g133545133550%_)
                                     (cons _%$%g133544133547%_
                                           _%$%g133545133550%_))
                                   '()
                                   _%$%rawsetf132798132836%_))
                       '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%type-mixin-slots133700%_
                                               (if (gx#stx-null?
                                                    _%mixin-slots132351%_)
                                                   '()
                                                   (cons 'mixin:
                                                         (cons (map (lambda (_%slot133560%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     _%getf133562%_
                                     _%setf133563%_
                                     _%rawsetf133564%_)
                              (let* ((_%$%g133566133589%_
                                      (lambda (_%$%g133567133585%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g133567133585%_)))
                                     (_%$%g133565133664%_
                                      (lambda (_%$%g133567133593%_)
                                        (if (gx#stx-pair? _%$%g133567133593%_)
                                            (let ((_%$%e133572133596%_
                                                   (gx#syntax-e
                                                    _%$%g133567133593%_)))
                                              (let ((_%$%hd133573133600%_
                                                     (##car _%$%e133572133596%_))
                                                    (_%$%tl133574133603%_
                                                     (##cdr _%$%e133572133596%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl133574133603%_)
                                                    (let ((_%$%e133575133606%_
                                                           (gx#syntax-e
                                                            _%$%tl133574133603%_)))
                                                      (let ((_%$%hd133576133610%_
                                                             (##car _%$%e133575133606%_))
                                                            (_%$%tl133577133613%_
                                                             (##cdr _%$%e133575133606%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl133577133613%_)
                                                            (let ((_%$%e133578133616%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl133577133613%_)))
                      (let ((_%$%hd133579133620%_ (##car _%$%e133578133616%_))
                            (_%$%tl133580133623%_ (##cdr _%$%e133578133616%_)))
                        (if (gx#stx-pair? _%$%tl133580133623%_)
                            (let ((_%$%e133581133626%_
                                   (gx#syntax-e _%$%tl133580133623%_)))
                              (let ((_%$%hd133582133630%_
                                     (##car _%$%e133581133626%_))
                                    (_%$%tl133583133633%_
                                     (##cdr _%$%e133581133626%_)))
                                (if (gx#stx-null? _%$%tl133583133633%_)
                                    (if (hash-get
                                         _%slot-contract-table132334%_
                                         (gx#stx-e _%$%hd133573133600%_))
                                        (cons _%$%hd133573133600%_
                                              (cons _%$%hd133576133610%_
                                                    (cons _%$%hd133582133630%_
                                                          '())))
                                        (cons _%$%hd133573133600%_
                                              (cons _%$%hd133576133610%_
                                                    (cons _%$%hd133579133620%_
                                                          '()))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g133566133589%_
                                       _%$%g133567133593%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g133566133589%_ _%$%g133567133593%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g133566133589%_ _%$%g133567133593%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g133566133589%_
                                                       _%$%g133567133593%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g133566133589%_
                                               _%$%g133567133593%_)))))
                                     (__tmp160008
                                      (list _%slot133560%_
                                            _%getf133562%_
                                            _%setf133563%_
                                            _%rawsetf133564%_)))
                                (declare (not safe))
                                (_%$%g133565133664%_ __tmp160008)))
                            (foldr (lambda (_%$%g133667133670%_
                                            _%$%g133668133673%_)
                                     (cons _%$%g133667133670%_
                                           _%$%g133668133673%_))
                                   '()
                                   _%$%mixin-slot132867132905%_)
                            (foldr (lambda (_%$%g133675133678%_
                                            _%$%g133676133681%_)
                                     (cons _%$%g133675133678%_
                                           _%$%g133676133681%_))
                                   '()
                                   _%$%mixin-getf132936132974%_)
                            (foldr (lambda (_%$%g133683133686%_
                                            _%$%g133684133689%_)
                                     (cons _%$%g133683133686%_
                                           _%$%g133684133689%_))
                                   '()
                                   _%$%mixin-setf133005133043%_)
                            (foldr (lambda (_%$%g133691133694%_
                                            _%$%g133692133697%_)
                                     (cons _%$%g133691133694%_
                                           _%$%g133692133697%_))
                                   '()
                                   _%$%mixin-rawsetf133074133112%_))
                       '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%type-name133707%_
                                               (cons 'name:
                                                     (cons (let ((_%$e133703%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#stx-getq 'name: _%body132244%_)))
                     (if _%$e133703%_ _%$e133703%_ _%id132240%_))
                   '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%type-id133714%_
                                               (cons 'id:
                                                     (cons (let ((_%$e133710%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#stx-getq 'id: _%body132244%_)))
                     (if _%$e133710%_
                         _%$e133710%_
                         (let ()
                           (declare (not safe))
                           (|gerbil/core/mop~MOP-1[1]#make-class-type-id|
                            _%$%g132364132375%_))))
                   '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%type-constructor133732%_
                                               (let ((_%$e133728%_
                                                      (let ((_%$%e133716133722%_
                                                             (let ((_%$e133718%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#stx-getq 'constructor: _%body132244%_)))
                       (if _%$e133718%_
                           _%$e133718%_
                           (ormap gerbil/core/mop~MOP-2#!class-type-constructor-method
                                  _%super132357%_)))))
                (if _%$%e133716133722%_
                    (let ((_%e133725%_ _%$%e133716133722%_))
                      (cons 'constructor: (cons _%e133725%_ '())))
                    '#f))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if _%$e133728%_
                                                     _%$e133728%_
                                                     '())))
                                              (_%abstract?133735%_
                                               (gx#stx-e
                                                (gx#stx-getq
                                                 'abstract:
                                                 _%body132244%_)))
                                              (_%properties133788%_
                                               (let* ((_%properties133747%_
                                                       (let ((_%$e133738%_
                                                              (gx#stx-plist-assq
                                                               'transparent:
                                                               _%body132244%_)))
                                                         (if _%$e133738%_
                                                             (cons _%$e133738%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '())
                     '())))
              (_%properties133759%_
               (let ((_%$e133750%_ (gx#stx-plist-assq 'print: _%body132244%_)))
                 (if _%$e133750%_
                     (cons _%$e133750%_ _%properties133747%_)
                     _%properties133747%_)))
              (_%properties133771%_
               (let ((_%$e133762%_ (gx#stx-plist-assq 'equal: _%body132244%_)))
                 (if _%$e133762%_
                     (cons _%$e133762%_ _%properties133759%_)
                     _%properties133759%_)))
              (_%properties133783%_
               (let ((_%$e133774%_
                      (gx#stx-plist-assq 'acyclic: _%body132244%_)))
                 (if _%$e133774%_
                     (cons _%$e133774%_ _%properties133771%_)
                     _%properties133771%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if _%abstract?133735%_
                                                     (cons '(abstract: . #t)
                                                           _%properties133783%_)
                                                     _%properties133783%_)))
                                              (_%type-properties133827%_
                                               (if (null? _%properties133788%_)
                                                   '()
                                                   (let* ((_%$%g133791133799%_
                                                           (lambda (_%$%g133792133795%_)
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%$%g133792133795%_)))
                                                          (_%$%g133790133823%_
                                                           (lambda (_%$%g133792133803%_)
                                                             (cons 'properties:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons (cons (gx#datum->syntax '#f 'quote)
                                       (cons _%$%g133792133803%_ '()))
                                 '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (_%$%g133790133823%_
                                                      _%properties133788%_))))
                                              (_%metaclass133839%_
                                               (let ((_%$e133830%_
                                                      (gx#stx-getq
                                                       'metaclass:
                                                       _%body132244%_)))
                                                 (if _%$e133830%_
                                                     (if (gx#identifier?
                                                          _%$e133830%_)
                                                         _%$e133830%_
                                                         '#f)
                                                     '#f)))
                                              (_%final?133842%_
                                               (gx#stx-e
                                                (gx#stx-getq
                                                 'final:
                                                 _%body132244%_)))
                                              (_%type-struct133845%_
                                               (cons 'struct:
                                                     (cons _%struct?132360%_
                                                           '())))
                                              (_%type-final133848%_
                                               (cons 'final:
                                                     (cons _%final?133842%_
                                                           '())))
                                              (_%type-metaclass133851%_
                                               (if _%metaclass133839%_
                                                   (cons 'metaclass:
                                                         (cons _%metaclass133839%_
                                                               '()))
                                                   '()))
                                              (_%$%g133854133871%_
                                               (lambda (_%$%g133855133867%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g133855133867%_)))
                                              (_%$%g133853137061%_
                                               (lambda (_%$%g133855133875%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g133855133875%_)
                                                     (let ((_g160009_
                                                            (gx#syntax-split-splice
                                                             _%$%g133855133875%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g160010_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g160009_)
                            (##values-length _g160009_)
                            1)))
                   (if (not (##fx= _g160010_ 2))
                       (error "Context expects 2 values" _g160010_)))
                 (let ((_%$%target133857133878%_ (##values-ref _g160009_ 0))
                       (_%$%tl133859133881%_ (##values-ref _g160009_ 1)))
                   (if (gx#stx-null? _%$%tl133859133881%_)
                       (letrec ((_%$%loop133860133884%_
                                 (lambda (_%$%hd133858133888%_
                                          _%$%type-body133864133891%_)
                                   (if (gx#stx-pair? _%$%hd133858133888%_)
                                       (let ((_%$%e133861133893%_
                                              (gx#syntax-e
                                               _%$%hd133858133888%_)))
                                         (let ((_%$%lp-hd133862133897%_
                                                (##car _%$%e133861133893%_))
                                               (_%$%lp-tl133863133900%_
                                                (##cdr _%$%e133861133893%_)))
                                           (let ((__tmp160011
                                                  (cons _%$%lp-hd133862133897%_
                                                        _%$%type-body133864133891%_)))
                                             (declare (not safe))
                                             (_%$%loop133860133884%_
                                              _%$%lp-tl133863133900%_
                                              __tmp160011))))
                                       (let* ((_%$%type-body133865133903%_
                                               (reverse _%$%type-body133864133891%_))
                                              (_%$%g133927133935%_
                                               (lambda (_%$%g133928133931%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g133928133931%_)))
                                              (_%$%g133926137049%_
                                               (lambda (_%$%g133928133939%_)
                                                 (let* ((_%$%g133955133963%_
                                                         (lambda (_%$%g133956133959%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g133956133959%_)))
                                                        (_%$%g133954137037%_
                                                         (lambda (_%$%g133956133967%_)
                                                           (let* ((_%$%g133983133991%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g133984133987%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g133984133987%_)))
                          (_%$%g133982136966%_
                           (lambda (_%$%g133984133995%_)
                             (let* ((_%$%g134011134019%_
                                     (lambda (_%$%g134012134015%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g134012134015%_)))
                                    (_%$%g134010136931%_
                                     (lambda (_%$%g134012134023%_)
                                       (let* ((_%$%g134039134047%_
                                               (lambda (_%$%g134040134043%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g134040134043%_)))
                                              (_%$%g134038136847%_
                                               (lambda (_%$%g134040134051%_)
                                                 (let* ((_%$%g134067134075%_
                                                         (lambda (_%$%g134068134071%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g134068134071%_)))
                                                        (_%$%g134066136835%_
                                                         (lambda (_%$%g134068134079%_)
                                                           (let* ((_%$%g134095134103%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g134096134099%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g134096134099%_)))
                          (_%$%g134094136823%_
                           (lambda (_%$%g134096134107%_)
                             (let* ((_%$%g134123134131%_
                                     (lambda (_%$%g134124134127%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g134124134127%_)))
                                    (_%$%g134122136627%_
                                     (lambda (_%$%g134124134135%_)
                                       (let* ((_%$%g134151134159%_
                                               (lambda (_%$%g134152134155%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g134152134155%_)))
                                              (_%$%g134150136434%_
                                               (lambda (_%$%g134152134163%_)
                                                 (let* ((_%$%g134179134187%_
                                                         (lambda (_%$%g134180134183%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g134180134183%_)))
                                                        (_%$%g134178136327%_
                                                         (lambda (_%$%g134180134191%_)
                                                           (let* ((_%$%g134207134215%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g134208134211%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g134208134211%_)))
                          (_%$%g134206136323%_
                           (lambda (_%$%g134208134219%_)
                             (let* ((_%$%g134235134243%_
                                     (lambda (_%$%g134236134239%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g134236134239%_)))
                                    (_%$%g134234136319%_
                                     (lambda (_%$%g134236134247%_)
                                       (let* ((_%$%g134263134271%_
                                               (lambda (_%$%g134264134267%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g134264134267%_)))
                                              (_%$%g134262136284%_
                                               (lambda (_%$%g134264134275%_)
                                                 (let* ((_%$%g134291134299%_
                                                         (lambda (_%$%g134292134295%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g134292134295%_)))
                                                        (_%$%g134290136213%_
                                                         (lambda (_%$%g134292134303%_)
                                                           (let* ((_%$%g134319134327%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g134320134323%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g134320134323%_)))
                          (_%$%g134318136209%_
                           (lambda (_%$%g134320134331%_)
                             (let* ((_%$%g134347134355%_
                                     (lambda (_%$%g134348134351%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g134348134351%_)))
                                    (_%$%g134346136205%_
                                     (lambda (_%$%g134348134359%_)
                                       (let* ((_%$%g134375134383%_
                                               (lambda (_%$%g134376134379%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g134376134379%_)))
                                              (_%$%g134374136201%_
                                               (lambda (_%$%g134376134387%_)
                                                 (let* ((_%$%g134403134411%_
                                                         (lambda (_%$%g134404134407%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g134404134407%_)))
                                                        (_%$%g134402136175%_
                                                         (lambda (_%$%g134404134415%_)
                                                           (let* ((_%$%g134431134439%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g134432134435%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g134432134435%_)))
                          (_%$%g134430136149%_
                           (lambda (_%$%g134432134443%_)
                             (let* ((_%$%g134459134467%_
                                     (lambda (_%$%g134460134463%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g134460134463%_)))
                                    (_%$%g134458136123%_
                                     (lambda (_%$%g134460134471%_)
                                       (let* ((_%map-slot-usetf134497%_
                                               (lambda (_%slot134487%_
                                                        _%setf134489%_
                                                        _%rawsetf134490%_)
                                                 (cons 'cons
                                                       (cons (list 'quote
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%slot134487%_)
                     (cons (if (hash-get
                                _%slot-contract-table132334%_
                                (gx#stx-e _%slot134487%_))
                               (list 'quote-syntax
                                     (gx#stx-identifier
                                      _%rawsetf134490%_
                                      '"&"
                                      _%rawsetf134490%_))
                               (list 'quote-syntax _%setf134489%_))
                           '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%$%g134500134508%_
                                               (lambda (_%$%g134501134504%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g134501134504%_)))
                                              (_%$%g134499135909%_
                                               (lambda (_%$%g134501134512%_)
                                                 (let* ((_%$%g134529134537%_
                                                         (lambda (_%$%g134530134533%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g134530134533%_)))
                                                        (_%$%g134528135905%_
                                                         (lambda (_%$%g134530134541%_)
                                                           (let* ((_%$%g134557134565%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g134558134561%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g134558134561%_)))
                          (_%$%g134556135401%_
                           (lambda (_%$%g134558134569%_)
                             (let* ((_%$%g134585134602%_
                                     (lambda (_%$%g134586134598%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g134586134598%_)))
                                    (_%$%g134584135109%_
                                     (lambda (_%$%g134586134606%_)
                                       (if (gx#stx-pair/null?
                                            _%$%g134586134606%_)
                                           (let ((_g160012_
                                                  (gx#syntax-split-splice
                                                   _%$%g134586134606%_
                                                   '0)))
                                             (begin
                                               (let ((_g160013_
                                                      (if (##values? _g160012_)
                                                          (##values-length
                                                           _g160012_)
                                                          1)))
                                                 (if (not (##fx= _g160013_ 2))
                                                     (error "Context expects 2 values"
                                                            _g160013_)))
                                               (let ((_%$%target134588134609%_
                                                      (##values-ref
                                                       _g160012_
                                                       0))
                                                     (_%$%tl134590134612%_
                                                      (##values-ref
                                                       _g160012_
                                                       1)))
                                                 (if (gx#stx-null?
                                                      _%$%tl134590134612%_)
                                                     (letrec ((_%$%loop134591134615%_
                                                               (lambda (_%$%hd134589134619%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%$%defsetf134595134622%_)
                         (if (gx#stx-pair? _%$%hd134589134619%_)
                             (let ((_%$%e134592134624%_
                                    (gx#syntax-e _%$%hd134589134619%_)))
                               (let ((_%$%lp-hd134593134628%_
                                      (##car _%$%e134592134624%_))
                                     (_%$%lp-tl134594134631%_
                                      (##cdr _%$%e134592134624%_)))
                                 (let ((__tmp160014
                                        (cons _%$%lp-hd134593134628%_
                                              _%$%defsetf134595134622%_)))
                                   (declare (not safe))
                                   (_%$%loop134591134615%_
                                    _%$%lp-tl134594134631%_
                                    __tmp160014))))
                             (let ((_%$%defsetf134596134634%_
                                    (reverse _%$%defsetf134595134622%_)))
                               (letrec ((_%operation134656%_
                                         (lambda (_%id134984%_
                                                  _%kind134986%_
                                                  _%slot134987%_
                                                  _%checked?134988%_
                                                  _%contract?134989%_)
                                           (let* ((_%$%g134991135018%_
                                                   (lambda (_%$%g134992135014%_)
                                                     (gx#raise-syntax-error
                                                      '#f
                                                      '"Bad syntax; invalid match target"
                                                      _%$%g134992135014%_)))
                                                  (_%$%g134990135105%_
                                                   (lambda (_%$%g134992135022%_)
                                                     (if (gx#stx-pair?
                                                          _%$%g134992135022%_)
                                                         (let ((_%$%e134998135025%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g134992135022%_)))
                   (let ((_%$%hd134999135029%_ (##car _%$%e134998135025%_))
                         (_%$%tl135000135032%_ (##cdr _%$%e134998135025%_)))
                     (if (gx#stx-pair? _%$%tl135000135032%_)
                         (let ((_%$%e135001135035%_
                                (gx#syntax-e _%$%tl135000135032%_)))
                           (let ((_%$%hd135002135039%_
                                  (##car _%$%e135001135035%_))
                                 (_%$%tl135003135042%_
                                  (##cdr _%$%e135001135035%_)))
                             (if (gx#stx-pair? _%$%tl135003135042%_)
                                 (let ((_%$%e135004135045%_
                                        (gx#syntax-e _%$%tl135003135042%_)))
                                   (let ((_%$%hd135005135049%_
                                          (##car _%$%e135004135045%_))
                                         (_%$%tl135006135052%_
                                          (##cdr _%$%e135004135045%_)))
                                     (if (gx#stx-pair? _%$%tl135006135052%_)
                                         (let ((_%$%e135007135055%_
                                                (gx#syntax-e
                                                 _%$%tl135006135052%_)))
                                           (let ((_%$%hd135008135059%_
                                                  (##car _%$%e135007135055%_))
                                                 (_%$%tl135009135062%_
                                                  (##cdr _%$%e135007135055%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl135009135062%_)
                                                 (let ((_%$%e135010135065%_
                                                        (gx#syntax-e
                                                         _%$%tl135009135062%_)))
                                                   (let ((_%$%hd135011135069%_
                                                          (##car _%$%e135010135065%_))
                                                         (_%$%tl135012135072%_
                                                          (##cdr _%$%e135010135065%_)))
                                                     (if (gx#stx-null?
                                                          _%$%tl135012135072%_)
                                                         (cons (gx#datum->syntax
                                                                '#f
                                                                '%#bind-runtime-properties!)
                                                               (cons (cons _%$%hd134999135029%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '())
                             (cons (cons 'type:
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'make-slot-operation)
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'quote)
                         (cons _%$%hd135002135039%_ '()))
                   (cons (cons (gx#datum->syntax '#f 'declaration-type-value)
                               (cons (cons (gx#datum->syntax '#f 'quote-syntax)
                                           (cons _%$%g132364132375%_ '()))
                                     '()))
                         (cons (cons (gx#datum->syntax '#f 'quote)
                                     (cons _%$%hd135005135049%_ '()))
                               (cons _%$%hd135008135059%_
                                     (cons _%$%hd135011135069%_ '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '()))
                                   '())))
                 (let ()
                   (declare (not safe))
                   (_%$%g134991135018%_ _%$%g134992135022%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g134991135018%_
                                                    _%$%g134992135022%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g134991135018%_
                                            _%$%g134992135022%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g134991135018%_
                                    _%$%g134992135022%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g134991135018%_ _%$%g134992135022%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g134991135018%_ _%$%g134992135022%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (__tmp160015
                                                   (list _%id134984%_
                                                         _%kind134986%_
                                                         _%slot134987%_
                                                         _%checked?134988%_
                                                         _%contract?134989%_)))
                                             (declare (not safe))
                                             (_%$%g134990135105%_
                                              __tmp160015))))
                                        (_%slot-operations134658%_
                                         (lambda (_%slot134965%_
                                                  _%get134967%_
                                                  _%set134968%_
                                                  _%raw134969%_
                                                  _%uget134970%_
                                                  _%uset134971%_)
                                           (let* ((_%contract?134973%_
                                                   (if (hash-get
                                                        _%slot-contract-table132334%_
                                                        (gx#stx-e
                                                         _%slot134965%_))
                                                       '#t
                                                       '#f))
                                                  (_%actual134976%_
                                                   (if _%contract?134973%_
                                                       _%raw134969%_
                                                       _%set134968%_))
                                                  (_%uactual134979%_
                                                   (if _%contract?134973%_
                                                       (gx#stx-identifier
                                                        _%raw134969%_
                                                        '"&"
                                                        _%raw134969%_)
                                                       _%uset134971%_)))
                                             (cons (let ()
                                                     (declare (not safe))
                                                     (_%operation134656%_
                                                      _%get134967%_
                                                      'accessor
                                                      _%slot134965%_
                                                      '#t
                                                      '#f))
                                                   (cons (let ()
                                                           (declare (not safe))
                                                           (_%operation134656%_
                                                            _%uget134970%_
                                                            'accessor
                                                            _%slot134965%_
                                                            '#f
                                                            '#f))
                                                         (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (_%operation134656%_
                          _%actual134976%_
                          'mutator
                          _%slot134965%_
                          '#t
                          '#f))
                       (cons (let ()
                               (declare (not safe))
                               (_%operation134656%_
                                _%uactual134979%_
                                'mutator
                                _%slot134965%_
                                '#f
                                '#f))
                             (if _%contract?134973%_
                                 (cons (let ()
                                         (declare (not safe))
                                         (_%operation134656%_
                                          _%set134968%_
                                          'mutator
                                          _%slot134965%_
                                          '#t
                                          '#t))
                                       '())
                                 '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (let* ((_%$%g134660134701%_
                                         (lambda (_%$%g134661134697%_)
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%$%g134661134697%_)))
                                        (_%$%g134659134865%_
                                         (lambda (_%$%g134661134705%_)
                                           (if (gx#stx-pair?
                                                _%$%g134661134705%_)
                                               (let ((_%$%e134666134708%_
                                                      (gx#syntax-e
                                                       _%$%g134661134705%_)))
                                                 (let ((_%$%hd134667134712%_
                                                        (##car _%$%e134666134708%_))
                                                       (_%$%tl134668134715%_
                                                        (##cdr _%$%e134666134708%_)))
                                                   (if (gx#stx-pair/null?
                                                        _%$%hd134667134712%_)
                                                       (let ((_g160016_
                                                              (gx#syntax-split-splice
                                                               _%$%hd134667134712%_
                                                               '0)))
                                                         (begin
                                                           (let ((_g160017_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (if (##values? _g160016_)
                              (##values-length _g160016_)
                              1)))
                     (if (not (##fx= _g160017_ 2))
                         (error "Context expects 2 values" _g160017_)))
                   (let ((_%$%target134669134718%_ (##values-ref _g160016_ 0))
                         (_%$%tl134671134721%_ (##values-ref _g160016_ 1)))
                     (if (gx#stx-null? _%$%tl134671134721%_)
                         (letrec ((_%$%loop134672134724%_
                                   (lambda (_%$%hd134670134728%_
                                            _%$%guard134676134731%_)
                                     (if (gx#stx-pair? _%$%hd134670134728%_)
                                         (let ((_%$%e134673134733%_
                                                (gx#syntax-e
                                                 _%$%hd134670134728%_)))
                                           (let ((_%$%lp-hd134674134737%_
                                                  (##car _%$%e134673134733%_))
                                                 (_%$%lp-tl134675134740%_
                                                  (##cdr _%$%e134673134733%_)))
                                             (let ((__tmp160018
                                                    (cons _%$%lp-hd134674134737%_
                                                          _%$%guard134676134731%_)))
                                               (declare (not safe))
                                               (_%$%loop134672134724%_
                                                _%$%lp-tl134675134740%_
                                                __tmp160018))))
                                         (let ((_%$%guard134677134743%_
                                                (reverse _%$%guard134676134731%_)))
                                           (if (gx#stx-pair?
                                                _%$%tl134668134715%_)
                                               (let ((_%$%e134678134746%_
                                                      (gx#syntax-e
                                                       _%$%tl134668134715%_)))
                                                 (let ((_%$%hd134679134750%_
                                                        (##car _%$%e134678134746%_))
                                                       (_%$%tl134680134753%_
                                                        (##cdr _%$%e134678134746%_)))
                                                   (if (gx#stx-pair?
                                                        _%$%tl134680134753%_)
                                                       (let ((_%$%e134681134756%_
                                                              (gx#syntax-e
                                                               _%$%tl134680134753%_)))
                                                         (let ((_%$%hd134682134760%_
                                                                (##car _%$%e134681134756%_))
                                                               (_%$%tl134683134763%_
                                                                (##cdr _%$%e134681134756%_)))
                                                           (if (gx#stx-pair?
                                                                _%$%tl134683134763%_)
                                                               (let ((_%$%e134684134766%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-e _%$%tl134683134763%_)))
                         (let ((_%$%hd134685134770%_
                                (##car _%$%e134684134766%_))
                               (_%$%tl134686134773%_
                                (##cdr _%$%e134684134766%_)))
                           (if (gx#stx-pair/null? _%$%hd134685134770%_)
                               (let ((_g160019_
                                      (gx#syntax-split-splice
                                       _%$%hd134685134770%_
                                       '0)))
                                 (begin
                                   (let ((_g160020_
                                          (if (##values? _g160019_)
                                              (##values-length _g160019_)
                                              1)))
                                     (if (not (##fx= _g160020_ 2))
                                         (error "Context expects 2 values"
                                                _g160020_)))
                                   (let ((_%$%target134687134776%_
                                          (##values-ref _g160019_ 0))
                                         (_%$%tl134689134779%_
                                          (##values-ref _g160019_ 1)))
                                     (if (gx#stx-null? _%$%tl134689134779%_)
                                         (letrec ((_%$%loop134690134782%_
                                                   (lambda (_%$%hd134688134786%_
                                                            _%$%slot-decl134694134789%_)
                                                     (if (gx#stx-pair?
                                                          _%$%hd134688134786%_)
                                                         (let ((_%$%e134691134791%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd134688134786%_)))
                   (let ((_%$%lp-hd134692134795%_ (##car _%$%e134691134791%_))
                         (_%$%lp-tl134693134798%_ (##cdr _%$%e134691134791%_)))
                     (let ((__tmp160021
                            (cons _%$%lp-hd134692134795%_
                                  _%$%slot-decl134694134789%_)))
                       (declare (not safe))
                       (_%$%loop134690134782%_
                        _%$%lp-tl134693134798%_
                        __tmp160021))))
                 (let ((_%$%slot-decl134695134801%_
                        (reverse _%$%slot-decl134694134789%_)))
                   (if (gx#stx-null? _%$%tl134686134773%_)
                       (cons (gx#datum->syntax '#f 'begin)
                             (foldr (lambda (_%$%g134840134847%_
                                             _%$%g134841134850%_)
                                      (cons _%$%g134840134847%_
                                            _%$%g134841134850%_))
                                    (cons _%$%g133956133967%_
                                          (cons _%$%g134530134541%_
                                                (cons _%$%g134558134569%_
                                                      (foldr (lambda (_%$%g134842134853%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g134843134856%_)
                       (cons _%$%g134842134853%_ _%$%g134843134856%_))
                     (cons _%$%hd134679134750%_
                           (cons _%$%hd134682134760%_
                                 (foldr (lambda (_%$%g134844134859%_
                                                 _%$%g134845134862%_)
                                          (cons _%$%g134844134859%_
                                                _%$%g134845134862%_))
                                        '()
                                        _%$%slot-decl134695134801%_)))
                     _%$%defsetf134596134634%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    _%$%guard134677134743%_))
                       (let ()
                         (declare (not safe))
                         (_%$%g134660134701%_ _%$%g134661134705%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (let ()
                                             (declare (not safe))
                                             (_%$%loop134690134782%_
                                              _%$%target134687134776%_
                                              '())))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g134660134701%_
                                            _%$%g134661134705%_))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g134660134701%_ _%$%g134661134705%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g134660134701%_ _%$%g134661134705%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g134660134701%_ _%$%g134661134705%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g134660134701%_
                                                  _%$%g134661134705%_))))))))
                           (let ()
                             (declare (not safe))
                             (_%$%loop134672134724%_
                              _%$%target134669134718%_
                              '())))
                         (let ()
                           (declare (not safe))
                           (_%$%g134660134701%_ _%$%g134661134705%_))))))
               (let ()
                 (declare (not safe))
                 (_%$%g134660134701%_ _%$%g134661134705%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g134660134701%_
                                                  _%$%g134661134705%_)))))
                                        (__tmp160022
                                         (list _%guards132335%_
                                               (if (gx#stx-e
                                                    _%$%g133928133939%_)
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          '%#bind-runtime-properties!)
                                                         (cons (cons _%$%g132428132439%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '())
                       (cons (cons 'constructor-result:
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                'declaration-type-value)
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'quote-syntax)
                                                           (cons _%$%g132364132375%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '()))
                                         '()))
                             '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'begin)
                                                         '()))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%operation134656%_
                                                  _%$%g132456132467%_
                                                  'predicate
                                                  '#f
                                                  '#f
                                                  '#f))
                                               (let ((_g157630_ append)
                                                     (_g157631_
                                                      (map _%slot-operations134658%_
                                                           (foldr (lambda (_%$%g134868134873%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   _%$%g134869134876%_)
                            (cons _%$%g134868134873%_ _%$%g134869134876%_))
                          (foldr (lambda (_%$%g134870134879%_
                                          _%$%g134871134882%_)
                                   (cons _%$%g134870134879%_
                                         _%$%g134871134882%_))
                                 '()
                                 _%$%mixin-slot132867132905%_)
                          _%$%slot132522132560%_)
                   (foldr (lambda (_%$%g134884134889%_ _%$%g134885134892%_)
                            (cons _%$%g134884134889%_ _%$%g134885134892%_))
                          (foldr (lambda (_%$%g134886134895%_
                                          _%$%g134887134898%_)
                                   (cons _%$%g134886134895%_
                                         _%$%g134887134898%_))
                                 '()
                                 _%$%mixin-getf132936132974%_)
                          _%$%getf132660132698%_)
                   (foldr (lambda (_%$%g134900134905%_ _%$%g134901134908%_)
                            (cons _%$%g134900134905%_ _%$%g134901134908%_))
                          (foldr (lambda (_%$%g134902134911%_
                                          _%$%g134903134914%_)
                                   (cons _%$%g134902134911%_
                                         _%$%g134903134914%_))
                                 '()
                                 _%$%mixin-setf133005133043%_)
                          _%$%setf132729132767%_)
                   (foldr (lambda (_%$%g134916134921%_ _%$%g134917134924%_)
                            (cons _%$%g134916134921%_ _%$%g134917134924%_))
                          (foldr (lambda (_%$%g134918134927%_
                                          _%$%g134919134930%_)
                                   (cons _%$%g134918134927%_
                                         _%$%g134919134930%_))
                                 '()
                                 _%$%mixin-rawsetf133074133112%_)
                          _%$%rawsetf132798132836%_)
                   (foldr (lambda (_%$%g134932134937%_ _%$%g134933134940%_)
                            (cons _%$%g134932134937%_ _%$%g134933134940%_))
                          (foldr (lambda (_%$%g134934134943%_
                                          _%$%g134935134946%_)
                                   (cons _%$%g134934134943%_
                                         _%$%g134935134946%_))
                                 '()
                                 _%$%mixin-ugetf133281133319%_)
                          _%$%ugetf133143133181%_)
                   (foldr (lambda (_%$%g134948134953%_ _%$%g134949134956%_)
                            (cons _%$%g134948134953%_ _%$%g134949134956%_))
                          (foldr (lambda (_%$%g134950134959%_
                                          _%$%g134951134962%_)
                                   (cons _%$%g134950134959%_
                                         _%$%g134951134962%_))
                                 '()
                                 _%$%mixin-usetf133350133388%_)
                          _%$%usetf133212133250%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if (list? _g157631_)
                                                     (##apply _g157630_
                                                              _g157631_)
                                                     (apply _g157630_
                                                            _g157631_))))))
                                   (declare (not safe))
                                   (_%$%g134659134865%_ __tmp160022))))))))
               (let ()
                 (declare (not safe))
                 (_%$%loop134591134615%_ _%$%target134588134609%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g134585134602%_
                                                        _%$%g134586134606%_))))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g134585134602%_
                                              _%$%g134586134606%_)))))
                                    (__tmp160023
                                     (filter identity
                                             (map (lambda (_%slot135113%_
                                                           _%setf135115%_
                                                           _%rawsetf135116%_)
                                                    (let ((_%$%contract135117135119%_
                                                           (hash-get
                                                            _%slot-contract-table132334%_
                                                            (gx#stx-e
                                                             _%slot135113%_))))
                                                      (if _%$%contract135117135119%_
                                                          (let* ((_%contract135122%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%contract135117135119%_)
                         (_%$%g135125135152%_
                          (lambda (_%$%g135126135148%_)
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%$%g135126135148%_)))
                         (_%$%g135124135349%_
                          (lambda (_%$%g135126135156%_)
                            (if (gx#stx-pair? _%$%g135126135156%_)
                                (let ((_%$%e135132135159%_
                                       (gx#syntax-e _%$%g135126135156%_)))
                                  (let ((_%$%hd135133135163%_
                                         (##car _%$%e135132135159%_))
                                        (_%$%tl135134135166%_
                                         (##cdr _%$%e135132135159%_)))
                                    (if (gx#stx-pair? _%$%tl135134135166%_)
                                        (let ((_%$%e135135135169%_
                                               (gx#syntax-e
                                                _%$%tl135134135166%_)))
                                          (let ((_%$%hd135136135173%_
                                                 (##car _%$%e135135135169%_))
                                                (_%$%tl135137135176%_
                                                 (##cdr _%$%e135135135169%_)))
                                            (if (gx#stx-pair?
                                                 _%$%tl135137135176%_)
                                                (let ((_%$%e135138135179%_
                                                       (gx#syntax-e
                                                        _%$%tl135137135176%_)))
                                                  (let ((_%$%hd135139135183%_
                                                         (##car _%$%e135138135179%_))
                                                        (_%$%tl135140135186%_
                                                         (##cdr _%$%e135138135179%_)))
                                                    (if (gx#stx-pair?
                                                         _%$%tl135140135186%_)
                                                        (let ((_%$%e135141135189%_
                                                               (gx#syntax-e
                                                                _%$%tl135140135186%_)))
                                                          (let ((_%$%hd135142135193%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e135141135189%_))
                        (_%$%tl135143135196%_ (##cdr _%$%e135141135189%_)))
                    (if (gx#stx-pair? _%$%tl135143135196%_)
                        (let ((_%$%e135144135199%_
                               (gx#syntax-e _%$%tl135143135196%_)))
                          (let ((_%$%hd135145135203%_
                                 (##car _%$%e135144135199%_))
                                (_%$%tl135146135206%_
                                 (##cdr _%$%e135144135199%_)))
                            (if (gx#stx-null? _%$%tl135146135206%_)
                                (let ((__tmp160024
                                       (let* ((_%__stx156546156548%_
                                               _%mode132072%_)
                                              (_%$%g135243135257%_
                                               (lambda ()
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%__stx156546156548%_))))
                                         (let ((_%__kont156549156550%_
                                                (lambda ()
                                                  (let* ((_%$%g135303135311%_
                                                          (lambda (_%$%g135304135307%_)
                                                            (gx#raise-syntax-error
                                                             '#f
                                                             '"Bad syntax; invalid match target"
                                                             _%$%g135304135307%_)))
                                                         (_%$%g135302135341%_
                                                          (lambda (_%$%g135304135315%_)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'def/c)
                          (cons (cons _%$%hd135139135183%_
                                      (cons (cons (gx#datum->syntax '#f '$obj)
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         ':)
                                                        (cons _%$%g132364132375%_
                                                              '())))
                                            (cons _%$%hd135136135173%_ '())))
                                (cons (gx#datum->syntax '#f '=>)
                                      (cons (gx#datum->syntax '#f ':void)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'call-method)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               '$obj)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'quote)
                                  (cons _%$%g135304135315%_ '()))
                            (cons _%$%hd135136135173%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'void)
                                                              '())
                                                        '()))))))))
                 (__tmp160025
                  (let ((__tmp160026 (gx#stx-e _%$%hd135136135173%_)))
                    (declare (not safe))
                    (gerbil/core/contract~TypeInfo#slot-set-selector
                     __tmp160026))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%$%g135302135341%_
                                                     __tmp160025))))
                                               (_%__kont156551156552%_
                                                (lambda ()
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'begin)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'defsyntax)
                            (cons _%$%hd135142135193%_
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               'make-typed-call-expander)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'syntax)
                                                          (cons _%$%hd135139135183%_
                                                                '()))
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'syntax)
                        (cons _%$%hd135145135203%_ '()))
                  (cons (cons (gx#datum->syntax '#f 'syntax)
                              (cons (cons (cons (gx#datum->syntax '#f '$obj)
                                                (cons (gx#datum->syntax '#f ':)
                                                      (cons _%$%g132364132375%_
                                                            '())))
                                          (cons _%$%hd135133135163%_ '()))
                                    '()))
                        '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '())))
                      (cons (cons (gx#datum->syntax '#f 'def/c)
                                  (cons (cons _%$%hd135139135183%_
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           '$obj)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         ':)
                        (cons _%$%g132364132375%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons _%$%hd135133135163%_
                                                          '())))
                                        (cons (gx#datum->syntax '#f '=>)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     ':void)
                                                    (cons 'macro:
                                                          (cons _%$%hd135142135193%_
                                                                (cons (cons _%$%hd135145135203%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    (cons (gx#datum->syntax '#f '$obj)
                                          (cons _%$%hd135136135173%_ '())))
                              '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                            '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (if (gx#stx-pair?
                                                _%__stx156546156548%_)
                                               (let ((_%$%e135245135275%_
                                                      (gx#syntax-e
                                                       _%__stx156546156548%_)))
                                                 (let ((_%$%tl135247135282%_
                                                        (##cdr _%$%e135245135275%_))
                                                       (_%$%hd135246135279%_
                                                        (##car _%$%e135245135275%_)))
                                                   (if (gx#stx-datum?
                                                        _%$%hd135246135279%_)
                                                       (let ((_%$%e135248135285%_
                                                              (gx#stx-e
                                                               _%$%hd135246135279%_)))
                                                         (if (equal? _%$%e135248135285%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             'template:)
                     (if (gx#stx-pair? _%$%tl135247135282%_)
                         (let ((_%$%e135249135289%_
                                (gx#syntax-e _%$%tl135247135282%_)))
                           (let ((_%$%tl135251135296%_
                                  (##cdr _%$%e135249135289%_))
                                 (_%$%hd135250135293%_
                                  (##car _%$%e135249135289%_)))
                             (if (gx#stx-null? _%$%tl135251135296%_)
                                 (let ()
                                   (declare (not safe))
                                   (_%__kont156549156550%_))
                                 (let ()
                                   (declare (not safe))
                                   (_%__kont156551156552%_)))))
                         (let ()
                           (declare (not safe))
                           (_%__kont156551156552%_)))
                     (let () (declare (not safe)) (_%__kont156551156552%_))))
               (let () (declare (not safe)) (_%__kont156551156552%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%__kont156551156552%_)))))))
                                  (declare (not safe))
                                  (_%wrap132089%_ __tmp160024))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g135125135152%_ _%$%g135126135156%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g135125135152%_ _%$%g135126135156%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g135125135152%_ _%$%g135126135156%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g135125135152%_
                                                   _%$%g135126135156%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g135125135152%_
                                           _%$%g135126135156%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g135125135152%_ _%$%g135126135156%_)))))
                         (__tmp160027
                          (list (cons _%slot135113%_ _%contract135122%_)
                                _%slot135113%_
                                _%setf135115%_
                                (gx#stx-identifier
                                 _%setf135115%_
                                 '"@"
                                 _%setf135115%_)
                                (gx#stx-identifier
                                 _%rawsetf135116%_
                                 '"&"
                                 _%rawsetf135116%_))))
                    (declare (not safe))
                    (_%$%g135124135349%_ __tmp160027))
                  '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (foldr (lambda (_%$%g135352135357%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g135353135360%_)
                   (cons _%$%g135352135357%_ _%$%g135353135360%_))
                 (foldr (lambda (_%$%g135354135363%_ _%$%g135355135366%_)
                          (cons _%$%g135354135363%_ _%$%g135355135366%_))
                        '()
                        _%$%mixin-slot132867132905%_)
                 _%$%slot132522132560%_)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (foldr (lambda (_%$%g135368135373%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g135369135376%_)
                   (cons _%$%g135368135373%_ _%$%g135369135376%_))
                 (foldr (lambda (_%$%g135370135379%_ _%$%g135371135382%_)
                          (cons _%$%g135370135379%_ _%$%g135371135382%_))
                        '()
                        _%$%mixin-setf133005133043%_)
                 _%$%setf132729132767%_)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (foldr (lambda (_%$%g135384135389%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g135385135392%_)
                   (cons _%$%g135384135389%_ _%$%g135385135392%_))
                 (foldr (lambda (_%$%g135386135395%_ _%$%g135387135398%_)
                          (cons _%$%g135386135395%_ _%$%g135387135398%_))
                        '()
                        _%$%mixin-rawsetf133074133112%_)
                 _%$%rawsetf132798132836%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               (declare (not safe))
                               (_%$%g134584135109%_ __tmp160023))))
                          (__tmp160028
                           (if (or _%abstract?133735%_
                                   (gx#stx-e _%$%g133928133939%_))
                               (cons (gx#datum->syntax '#f 'begin) '())
                               (if (and _%struct?132360%_
                                        (zero? (hash-length
                                                _%slot-default-table132337%_)))
                                   (let* ((_%$%g135413135428%_
                                           (lambda (_%$%g135414135424%_)
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%$%g135414135424%_)))
                                          (_%$%g135412135482%_
                                           (lambda (_%$%g135414135432%_)
                                             (if (gx#stx-pair?
                                                  _%$%g135414135432%_)
                                                 (let ((_%$%e135417135435%_
                                                        (gx#syntax-e
                                                         _%$%g135414135432%_)))
                                                   (let ((_%$%hd135418135439%_
                                                          (##car _%$%e135417135435%_))
                                                         (_%$%tl135419135442%_
                                                          (##cdr _%$%e135417135435%_)))
                                                     (if (gx#stx-pair?
                                                          _%$%tl135419135442%_)
                                                         (let ((_%$%e135420135445%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl135419135442%_)))
                   (let ((_%$%hd135421135449%_ (##car _%$%e135420135445%_))
                         (_%$%tl135422135452%_ (##cdr _%$%e135420135445%_)))
                     (if (gx#stx-null? _%$%tl135422135452%_)
                         (let ((__tmp160029
                                (cons (gx#datum->syntax '#f 'def/c)
                                      (cons (cons _%$%g132428132439%_
                                                  _%$%hd135418135439%_)
                                            (cons (gx#datum->syntax '#f '=>)
                                                  (cons _%$%g132364132375%_
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'begin-annotation)
                            (cons (cons (gx#datum->syntax '#f '@type)
                                        (cons _%$%hd135421135449%_ '()))
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '##structure)
                                              (cons _%$%hd135421135449%_
                                                    (foldr (lambda (_%$%g135473135476%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%g135474135479%_)
                     (cons _%$%g135473135476%_ _%$%g135474135479%_))
                   '()
                   _%$%ordered-slot132591132629%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '())))
                      '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                           (declare (not safe))
                           (_%wrap132089%_ __tmp160029))
                         (let ()
                           (declare (not safe))
                           (_%$%g135413135428%_ _%$%g135414135432%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g135413135428%_ _%$%g135414135432%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g135413135428%_
                                                    _%$%g135414135432%_)))))
                                          (__tmp160030
                                           (list (foldr (lambda (_%slot135486%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%r135488%_)
                  (let ((_%$e135490%_
                         (hash-get
                          _%slot-contract-table132334%_
                          (gx#stx-e _%slot135486%_))))
                    (if _%$e135490%_
                        (let* ((_%$%g135497135521%_
                                (lambda (_%$%g135498135517%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g135498135517%_)))
                               (_%$%g135496135609%_
                                (lambda (_%$%g135498135525%_)
                                  (if (gx#stx-pair? _%$%g135498135525%_)
                                      (let ((_%$%e135501135528%_
                                             (gx#syntax-e
                                              _%$%g135498135525%_)))
                                        (let ((_%$%hd135502135532%_
                                               (##car _%$%e135501135528%_))
                                              (_%$%tl135503135535%_
                                               (##cdr _%$%e135501135528%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl135503135535%_)
                                              (let ((_%$%e135504135538%_
                                                     (gx#syntax-e
                                                      _%$%tl135503135535%_)))
                                                (let ((_%$%hd135505135542%_
                                                       (##car _%$%e135504135538%_))
                                                      (_%$%tl135506135545%_
                                                       (##cdr _%$%e135504135538%_)))
                                                  (if (gx#stx-pair/null?
                                                       _%$%hd135505135542%_)
                                                      (let ((_g160031_
                                                             (gx#syntax-split-splice
                                                              _%$%hd135505135542%_
                                                              '0)))
                                                        (begin
                                                          (let ((_g160032_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (if (##values? _g160031_)
                             (##values-length _g160031_)
                             1)))
                    (if (not (##fx= _g160032_ 2))
                        (error "Context expects 2 values" _g160032_)))
                  (let ((_%$%target135507135548%_ (##values-ref _g160031_ 0))
                        (_%$%tl135509135551%_ (##values-ref _g160031_ 1)))
                    (if (gx#stx-null? _%$%tl135509135551%_)
                        (letrec ((_%$%loop135510135554%_
                                  (lambda (_%$%hd135508135558%_
                                           _%$%contract135514135561%_)
                                    (if (gx#stx-pair? _%$%hd135508135558%_)
                                        (let ((_%$%e135511135563%_
                                               (gx#syntax-e
                                                _%$%hd135508135558%_)))
                                          (let ((_%$%lp-hd135512135567%_
                                                 (##car _%$%e135511135563%_))
                                                (_%$%lp-tl135513135570%_
                                                 (##cdr _%$%e135511135563%_)))
                                            (let ((__tmp160033
                                                   (cons _%$%lp-hd135512135567%_
                                                         _%$%contract135514135561%_)))
                                              (declare (not safe))
                                              (_%$%loop135510135554%_
                                               _%$%lp-tl135513135570%_
                                               __tmp160033))))
                                        (let ((_%$%contract135515135573%_
                                               (reverse _%$%contract135514135561%_)))
                                          (if (gx#stx-null?
                                               _%$%tl135506135545%_)
                                              (cons (cons _%$%hd135502135532%_
                                                          (foldr (lambda (_%$%g135600135603%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  _%$%g135601135606%_)
                           (cons _%$%g135600135603%_ _%$%g135601135606%_))
                         '()
                         _%$%contract135515135573%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%r135488%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g135497135521%_
                                                 _%$%g135498135525%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop135510135554%_
                             _%$%target135507135548%_
                             '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g135497135521%_ _%$%g135498135525%_))))))
              (let ()
                (declare (not safe))
                (_%$%g135497135521%_ _%$%g135498135525%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g135497135521%_
                                                 _%$%g135498135525%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g135497135521%_
                                         _%$%g135498135525%_)))))
                               (__tmp160034
                                (list _%slot135486%_ _%$e135490%_)))
                          (declare (not safe))
                          (_%$%g135496135609%_ __tmp160034))
                        (cons _%slot135486%_ _%r135488%_))))
                '()
                (foldr (lambda (_%$%g135614135617%_ _%$%g135615135620%_)
                         (cons _%$%g135614135617%_ _%$%g135615135620%_))
                       '()
                       _%$%ordered-slot132591132629%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (gx#core-quote-syntax
                                                  _%$%g132400132411%_))))
                                     (declare (not safe))
                                     (_%$%g135412135482%_ __tmp160030))
                                   (let* ((_%$%g135625135640%_
                                           (lambda (_%$%g135626135636%_)
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%$%g135626135636%_)))
                                          (_%$%g135624135693%_
                                           (lambda (_%$%g135626135644%_)
                                             (if (gx#stx-pair?
                                                  _%$%g135626135644%_)
                                                 (let ((_%$%e135629135647%_
                                                        (gx#syntax-e
                                                         _%$%g135626135644%_)))
                                                   (let ((_%$%hd135630135651%_
                                                          (##car _%$%e135629135647%_))
                                                         (_%$%tl135631135654%_
                                                          (##cdr _%$%e135629135647%_)))
                                                     (if (gx#stx-pair?
                                                          _%$%tl135631135654%_)
                                                         (let ((_%$%e135632135657%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl135631135654%_)))
                   (let ((_%$%hd135633135661%_ (##car _%$%e135632135657%_))
                         (_%$%tl135634135664%_ (##cdr _%$%e135632135657%_)))
                     (if (gx#stx-null? _%$%tl135634135664%_)
                         (let ((__tmp160035
                                (cons (gx#datum->syntax '#f 'def/c)
                                      (cons (cons _%$%g132428132439%_
                                                  _%$%hd135630135651%_)
                                            (cons (gx#datum->syntax '#f '=>)
                                                  (cons _%$%g132364132375%_
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'begin-annotation)
                            (cons (cons (gx#datum->syntax '#f '@type)
                                        (cons _%$%hd135633135661%_ '()))
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '##structure)
                                              (cons _%$%hd135633135661%_
                                                    (foldr (lambda (_%$%g135684135687%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%g135685135690%_)
                     (cons _%$%g135684135687%_ _%$%g135685135690%_))
                   '()
                   _%$%ordered-slot132591132629%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '())))
                      '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                           (declare (not safe))
                           (_%wrap132089%_ __tmp160035))
                         (let ()
                           (declare (not safe))
                           (_%$%g135625135640%_ _%$%g135626135644%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g135625135640%_ _%$%g135626135644%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g135625135640%_
                                                    _%$%g135626135644%_)))))
                                          (__tmp160036
                                           (list (foldr (lambda (_%slot135697%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%r135699%_)
                  (let* ((_%default135701%_
                          (hash-get
                           _%slot-default-table132337%_
                           (gx#stx-e _%slot135697%_)))
                         (_%$e135704%_
                          (hash-get
                           _%slot-contract-table132334%_
                           (gx#stx-e _%slot135697%_))))
                    (if _%$e135704%_
                        (let* ((_%$%g135711135748%_
                                (lambda (_%$%g135712135744%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g135712135744%_)))
                               (_%$%g135710135891%_
                                (lambda (_%$%g135712135752%_)
                                  (if (gx#stx-pair? _%$%g135712135752%_)
                                      (let ((_%$%e135716135755%_
                                             (gx#syntax-e
                                              _%$%g135712135752%_)))
                                        (let ((_%$%hd135717135759%_
                                               (##car _%$%e135716135755%_))
                                              (_%$%tl135718135762%_
                                               (##cdr _%$%e135716135755%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl135718135762%_)
                                              (let ((_%$%e135719135765%_
                                                     (gx#syntax-e
                                                      _%$%tl135718135762%_)))
                                                (let ((_%$%hd135720135769%_
                                                       (##car _%$%e135719135765%_))
                                                      (_%$%tl135721135772%_
                                                       (##cdr _%$%e135719135765%_)))
                                                  (if (gx#stx-pair/null?
                                                       _%$%hd135720135769%_)
                                                      (let ((_g160037_
                                                             (gx#syntax-split-splice
                                                              _%$%hd135720135769%_
                                                              '0)))
                                                        (begin
                                                          (let ((_g160038_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (if (##values? _g160037_)
                             (##values-length _g160037_)
                             1)))
                    (if (not (##fx= _g160038_ 2))
                        (error "Context expects 2 values" _g160038_)))
                  (let ((_%$%target135722135775%_ (##values-ref _g160037_ 0))
                        (_%$%tl135724135778%_ (##values-ref _g160037_ 1)))
                    (if (gx#stx-null? _%$%tl135724135778%_)
                        (letrec ((_%$%loop135725135781%_
                                  (lambda (_%$%hd135723135785%_
                                           _%$%contract135729135788%_)
                                    (if (gx#stx-pair? _%$%hd135723135785%_)
                                        (let ((_%$%e135726135790%_
                                               (gx#syntax-e
                                                _%$%hd135723135785%_)))
                                          (let ((_%$%lp-hd135727135794%_
                                                 (##car _%$%e135726135790%_))
                                                (_%$%lp-tl135728135797%_
                                                 (##cdr _%$%e135726135790%_)))
                                            (let ((__tmp160039
                                                   (cons _%$%lp-hd135727135794%_
                                                         _%$%contract135729135788%_)))
                                              (declare (not safe))
                                              (_%$%loop135725135781%_
                                               _%$%lp-tl135728135797%_
                                               __tmp160039))))
                                        (let ((_%$%contract135730135800%_
                                               (reverse _%$%contract135729135788%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl135721135772%_)
                                              (let ((_%$%e135731135803%_
                                                     (gx#syntax-e
                                                      _%$%tl135721135772%_)))
                                                (let ((_%$%hd135732135807%_
                                                       (##car _%$%e135731135803%_))
                                                      (_%$%tl135733135810%_
                                                       (##cdr _%$%e135731135803%_)))
                                                  (if (gx#stx-pair/null?
                                                       _%$%hd135732135807%_)
                                                      (let ((_g160040_
                                                             (gx#syntax-split-splice
                                                              _%$%hd135732135807%_
                                                              '0)))
                                                        (begin
                                                          (let ((_g160041_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (if (##values? _g160040_)
                             (##values-length _g160040_)
                             1)))
                    (if (not (##fx= _g160041_ 2))
                        (error "Context expects 2 values" _g160041_)))
                  (let ((_%$%target135734135813%_ (##values-ref _g160040_ 0))
                        (_%$%tl135736135816%_ (##values-ref _g160040_ 1)))
                    (if (gx#stx-null? _%$%tl135736135816%_)
                        (letrec ((_%$%loop135737135819%_
                                  (lambda (_%$%hd135735135823%_
                                           _%$%default135741135826%_)
                                    (if (gx#stx-pair? _%$%hd135735135823%_)
                                        (let ((_%$%e135738135828%_
                                               (gx#syntax-e
                                                _%$%hd135735135823%_)))
                                          (let ((_%$%lp-hd135739135832%_
                                                 (##car _%$%e135738135828%_))
                                                (_%$%lp-tl135740135835%_
                                                 (##cdr _%$%e135738135828%_)))
                                            (let ((__tmp160042
                                                   (cons _%$%lp-hd135739135832%_
                                                         _%$%default135741135826%_)))
                                              (declare (not safe))
                                              (_%$%loop135737135819%_
                                               _%$%lp-tl135740135835%_
                                               __tmp160042))))
                                        (let ((_%$%default135742135838%_
                                               (reverse _%$%default135741135826%_)))
                                          (if (gx#stx-null?
                                               _%$%tl135733135810%_)
                                              (cons (symbol->keyword
                                                     (gx#stx-e
                                                      _%$%hd135717135759%_))
                                                    (cons (cons _%$%hd135717135759%_
                                                                (foldr (lambda (_%$%g135874135879%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                        _%$%g135875135882%_)
                                 (cons _%$%g135874135879%_
                                       _%$%g135875135882%_))
                               (foldr (lambda (_%$%g135876135885%_
                                               _%$%g135877135888%_)
                                        (cons _%$%g135876135885%_
                                              _%$%g135877135888%_))
                                      '()
                                      _%$%default135742135838%_)
                               _%$%contract135730135800%_))
                  _%r135699%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g135711135748%_
                                                 _%$%g135712135752%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop135737135819%_
                             _%$%target135734135813%_
                             '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g135711135748%_ _%$%g135712135752%_))))))
              (let ()
                (declare (not safe))
                (_%$%g135711135748%_ _%$%g135712135752%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g135711135748%_
                                                 _%$%g135712135752%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop135725135781%_
                             _%$%target135722135775%_
                             '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g135711135748%_ _%$%g135712135752%_))))))
              (let ()
                (declare (not safe))
                (_%$%g135711135748%_ _%$%g135712135752%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g135711135748%_
                                                 _%$%g135712135752%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g135711135748%_
                                         _%$%g135712135752%_)))))
                               (__tmp160043
                                (list _%slot135697%_
                                      _%$e135704%_
                                      (if _%default135701%_
                                          (cons ':=
                                                (cons _%default135701%_ '()))
                                          '()))))
                          (declare (not safe))
                          (_%$%g135710135891%_ __tmp160043))
                        (cons (symbol->keyword (gx#stx-e _%slot135697%_))
                              (cons (cons _%slot135697%_
                                          (cons _%default135701%_ '()))
                                    _%r135699%_)))))
                '()
                (foldr (lambda (_%$%g135896135899%_ _%$%g135897135902%_)
                         (cons _%$%g135896135899%_ _%$%g135897135902%_))
                       '()
                       _%$%ordered-slot132591132629%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (gx#core-quote-syntax
                                                  _%$%g132400132411%_))))
                                     (declare (not safe))
                                     (_%$%g135624135693%_ __tmp160036))))))
                     (declare (not safe))
                     (_%$%g134556135401%_ __tmp160028))))
                (__tmp160044
                 (let ((__tmp160045
                        (cons (gx#datum->syntax '#f 'defsyntax)
                              (cons _%$%g132364132375%_
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 'make-class-type-info)
                                                (cons 'id:
                                                      (cons _%$%g133984133995%_
                                                            (cons 'name:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%g134012134023%_
                                (cons 'type-identifier:
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   'quote-syntax)
                                                  (cons _%$%g132364132375%_
                                                        '()))
                                            (cons 'slots:
                                                  (cons _%$%g134068134079%_
                                                        (cons 'ordered-slots:
                                                              (cons _%$%g134096134107%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons 'super:
                                  (cons _%$%g134040134051%_
                                        (cons 'struct?:
                                              (cons _%$%g134208134219%_
                                                    (cons 'final?:
                                                          (cons _%$%g134236134247%_
                                                                (cons 'metaclass:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%$%g134264134275%_
                                    (cons 'constructor-method:
                                          (cons _%$%g134292134303%_
                                                (cons 'type-descriptor:
                                                      (cons _%$%g134320134331%_
                                                            (cons 'constructor:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%g134348134359%_
                                (cons 'predicate:
                                      (cons _%$%g134376134387%_
                                            (cons 'accessors:
                                                  (cons _%$%g134404134415%_
                                                        (cons 'mutators:
                                                              (cons _%$%g134460134471%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons 'unchecked-accessors:
                                  (cons _%$%g134432134443%_
                                        (cons 'unchecked-mutators:
                                              (cons _%$%g134501134512%_
                                                    (cons 'slot-types:
                                                          (cons _%$%g134124134135%_
                                                                (cons 'slot-contracts:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%$%g134152134163%_
                                    (cons 'slot-defaults:
                                          (cons _%$%g134180134191%_
                                                '())))))))))))))))))))))))))))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '())))))
                   (declare (not safe))
                   (_%wrap132089%_ __tmp160045))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g134528135905%_
                                                    __tmp160044))))
                                              (__tmp160046
                                               (let* ((_%$%g135913135946%_
                                                       (lambda (_%$%g135914135942%_)
                                                         (gx#raise-syntax-error
                                                          '#f
                                                          '"Bad syntax; invalid match target"
                                                          _%$%g135914135942%_)))
                                                      (_%$%g135912136071%_
                                                       (lambda (_%$%g135914135950%_)
                                                         (if (gx#stx-pair?
                                                              _%$%g135914135950%_)
                                                             (let ((_%$%e135917135953%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%g135914135950%_)))
                       (let ((_%$%hd135918135957%_ (##car _%$%e135917135953%_))
                             (_%$%tl135919135960%_
                              (##cdr _%$%e135917135953%_)))
                         (if (gx#stx-pair/null? _%$%hd135918135957%_)
                             (let ((_g160047_
                                    (gx#syntax-split-splice
                                     _%$%hd135918135957%_
                                     '0)))
                               (begin
                                 (let ((_g160048_
                                        (if (##values? _g160047_)
                                            (##values-length _g160047_)
                                            1)))
                                   (if (not (##fx= _g160048_ 2))
                                       (error "Context expects 2 values"
                                              _g160048_)))
                                 (let ((_%$%target135920135963%_
                                        (##values-ref _g160047_ 0))
                                       (_%$%tl135922135966%_
                                        (##values-ref _g160047_ 1)))
                                   (if (gx#stx-null? _%$%tl135922135966%_)
                                       (letrec ((_%$%loop135923135969%_
                                                 (lambda (_%$%hd135921135973%_
                                                          _%$%slot-usetf135927135976%_)
                                                   (if (gx#stx-pair?
                                                        _%$%hd135921135973%_)
                                                       (let ((_%$%e135924135978%_
                                                              (gx#syntax-e
                                                               _%$%hd135921135973%_)))
                                                         (let ((_%$%lp-hd135925135982%_
                                                                (##car _%$%e135924135978%_))
                                                               (_%$%lp-tl135926135985%_
                                                                (##cdr _%$%e135924135978%_)))
                                                           (let ((__tmp160049
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%lp-hd135925135982%_
                                _%$%slot-usetf135927135976%_)))
                     (declare (not safe))
                     (_%$%loop135923135969%_
                      _%$%lp-tl135926135985%_
                      __tmp160049))))
               (let ((_%$%slot-usetf135928135988%_
                      (reverse _%$%slot-usetf135927135976%_)))
                 (if (gx#stx-pair? _%$%tl135919135960%_)
                     (let ((_%$%e135929135991%_
                            (gx#syntax-e _%$%tl135919135960%_)))
                       (let ((_%$%hd135930135995%_ (##car _%$%e135929135991%_))
                             (_%$%tl135931135998%_
                              (##cdr _%$%e135929135991%_)))
                         (if (gx#stx-pair/null? _%$%hd135930135995%_)
                             (let ((_g160050_
                                    (gx#syntax-split-splice
                                     _%$%hd135930135995%_
                                     '0)))
                               (begin
                                 (let ((_g160051_
                                        (if (##values? _g160050_)
                                            (##values-length _g160050_)
                                            1)))
                                   (if (not (##fx= _g160051_ 2))
                                       (error "Context expects 2 values"
                                              _g160051_)))
                                 (let ((_%$%target135932136001%_
                                        (##values-ref _g160050_ 0))
                                       (_%$%tl135934136004%_
                                        (##values-ref _g160050_ 1)))
                                   (if (gx#stx-null? _%$%tl135934136004%_)
                                       (letrec ((_%$%loop135935136007%_
                                                 (lambda (_%$%hd135933136011%_
                                                          _%$%mixin-slot-usetf135939136014%_)
                                                   (if (gx#stx-pair?
                                                        _%$%hd135933136011%_)
                                                       (let ((_%$%e135936136016%_
                                                              (gx#syntax-e
                                                               _%$%hd135933136011%_)))
                                                         (let ((_%$%lp-hd135937136020%_
                                                                (##car _%$%e135936136016%_))
                                                               (_%$%lp-tl135938136023%_
                                                                (##cdr _%$%e135936136016%_)))
                                                           (let ((__tmp160052
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%lp-hd135937136020%_
                                _%$%mixin-slot-usetf135939136014%_)))
                     (declare (not safe))
                     (_%$%loop135935136007%_
                      _%$%lp-tl135938136023%_
                      __tmp160052))))
               (let ((_%$%mixin-slot-usetf135940136026%_
                      (reverse _%$%mixin-slot-usetf135939136014%_)))
                 (if (gx#stx-null? _%$%tl135931135998%_)
                     (cons (gx#datum->syntax '#f '@list)
                           (foldr (lambda (_%$%g136054136059%_
                                           _%$%g136055136062%_)
                                    (cons _%$%g136054136059%_
                                          _%$%g136055136062%_))
                                  (foldr (lambda (_%$%g136056136065%_
                                                  _%$%g136057136068%_)
                                           (cons _%$%g136056136065%_
                                                 _%$%g136057136068%_))
                                         '()
                                         _%$%mixin-slot-usetf135940136026%_)
                                  _%$%slot-usetf135928135988%_))
                     (let ()
                       (declare (not safe))
                       (_%$%g135913135946%_ _%$%g135914135950%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (let ()
                                           (declare (not safe))
                                           (_%$%loop135935136007%_
                                            _%$%target135932136001%_
                                            '())))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g135913135946%_
                                          _%$%g135914135950%_))))))
                             (let ()
                               (declare (not safe))
                               (_%$%g135913135946%_ _%$%g135914135950%_)))))
                     (let ()
                       (declare (not safe))
                       (_%$%g135913135946%_ _%$%g135914135950%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (let ()
                                           (declare (not safe))
                                           (_%$%loop135923135969%_
                                            _%$%target135920135963%_
                                            '())))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g135913135946%_
                                          _%$%g135914135950%_))))))
                             (let ()
                               (declare (not safe))
                               (_%$%g135913135946%_ _%$%g135914135950%_)))))
                     (let ()
                       (declare (not safe))
                       (_%$%g135913135946%_ _%$%g135914135950%_)))))
              (__tmp160053
               (list (map _%map-slot-usetf134497%_
                          (foldr (lambda (_%$%g136074136077%_
                                          _%$%g136075136080%_)
                                   (cons _%$%g136074136077%_
                                         _%$%g136075136080%_))
                                 '()
                                 _%$%slot132522132560%_)
                          (foldr (lambda (_%$%g136082136085%_
                                          _%$%g136083136088%_)
                                   (cons _%$%g136082136085%_
                                         _%$%g136083136088%_))
                                 '()
                                 _%$%usetf133212133250%_)
                          (foldr (lambda (_%$%g136090136093%_
                                          _%$%g136091136096%_)
                                   (cons _%$%g136090136093%_
                                         _%$%g136091136096%_))
                                 '()
                                 _%$%rawsetf132798132836%_))
                     (map _%map-slot-usetf134497%_
                          (foldr (lambda (_%$%g136098136101%_
                                          _%$%g136099136104%_)
                                   (cons _%$%g136098136101%_
                                         _%$%g136099136104%_))
                                 '()
                                 _%$%mixin-slot132867132905%_)
                          (foldr (lambda (_%$%g136106136109%_
                                          _%$%g136107136112%_)
                                   (cons _%$%g136106136109%_
                                         _%$%g136107136112%_))
                                 '()
                                 _%$%mixin-usetf133350133388%_)
                          (foldr (lambda (_%$%g136114136117%_
                                          _%$%g136115136120%_)
                                   (cons _%$%g136114136117%_
                                         _%$%g136115136120%_))
                                 '()
                                 _%$%mixin-rawsetf133074133112%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%$%g135912136071%_
                                                  __tmp160053))))
                                         (declare (not safe))
                                         (_%$%g134499135909%_ __tmp160046))))
                                    (__tmp160054
                                     (cons (gx#datum->syntax '#f '@list)
                                           (begin
                                             (gx#syntax-check-splice-targets
                                              _%$%setf132729132767%_
                                              _%$%slot132522132560%_)
                                             (foldr (lambda (_%$%g136126136133%_
                                                             _%$%g136127136136%_
                                                             _%$%g136128136138%_)
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           '@list)
                          (cons (cons (gx#datum->syntax '#f 'quote)
                                      (cons _%$%g136127136136%_ '()))
                                (cons '::
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   'quote-syntax)
                                                  (cons _%$%g136126136133%_
                                                        '()))
                                            '()))))
                    _%$%g136128136138%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (begin
                                                      (gx#syntax-check-splice-targets
                                                       _%$%mixin-setf133005133043%_
                                                       _%$%mixin-slot132867132905%_)
                                                      (foldr (lambda (_%$%g136129136141%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g136130136144%_
                              _%$%g136131136146%_)
                       (cons (cons (gx#datum->syntax '#f '@list)
                                   (cons (cons (gx#datum->syntax '#f 'quote)
                                               (cons _%$%g136130136144%_ '()))
                                         (cons '::
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'quote-syntax)
                                                           (cons _%$%g136129136141%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '()))))
                             _%$%g136131136146%_))
                     '()
                     _%$%mixin-setf133005133043%_
                     _%$%mixin-slot132867132905%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%$%setf132729132767%_
                                                    _%$%slot132522132560%_)))))
                               (declare (not safe))
                               (_%$%g134458136123%_ __tmp160054))))
                          (__tmp160055
                           (cons (gx#datum->syntax '#f '@list)
                                 (begin
                                   (gx#syntax-check-splice-targets
                                    _%$%ugetf133143133181%_
                                    _%$%slot132522132560%_)
                                   (foldr (lambda (_%$%g136152136159%_
                                                   _%$%g136153136162%_
                                                   _%$%g136154136164%_)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         '@list)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'quote)
                            (cons _%$%g136153136162%_ '()))
                      (cons '::
                            (cons (cons (gx#datum->syntax '#f 'quote-syntax)
                                        (cons _%$%g136152136159%_ '()))
                                  '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%$%g136154136164%_))
                                          (begin
                                            (gx#syntax-check-splice-targets
                                             _%$%mixin-ugetf133281133319%_
                                             _%$%mixin-slot132867132905%_)
                                            (foldr (lambda (_%$%g136155136167%_
                                                            _%$%g136156136170%_
                                                            _%$%g136157136172%_)
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          '@list)
                         (cons (cons (gx#datum->syntax '#f 'quote)
                                     (cons _%$%g136156136170%_ '()))
                               (cons '::
                                     (cons (cons (gx#datum->syntax
                                                  '#f
                                                  'quote-syntax)
                                                 (cons _%$%g136155136167%_
                                                       '()))
                                           '()))))
                   _%$%g136157136172%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '()
                                                   _%$%mixin-ugetf133281133319%_
                                                   _%$%mixin-slot132867132905%_))
                                          _%$%ugetf133143133181%_
                                          _%$%slot132522132560%_)))))
                     (declare (not safe))
                     (_%$%g134430136149%_ __tmp160055))))
                (__tmp160056
                 (cons (gx#datum->syntax '#f '@list)
                       (begin
                         (gx#syntax-check-splice-targets
                          _%$%getf132660132698%_
                          _%$%slot132522132560%_)
                         (foldr (lambda (_%$%g136178136185%_
                                         _%$%g136179136188%_
                                         _%$%g136180136190%_)
                                  (cons (cons (gx#datum->syntax '#f '@list)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'quote)
                                                          (cons _%$%g136179136188%_
                                                                '()))
                                                    (cons '::
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'quote-syntax)
                              (cons _%$%g136178136185%_ '()))
                        '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        _%$%g136180136190%_))
                                (begin
                                  (gx#syntax-check-splice-targets
                                   _%$%mixin-getf132936132974%_
                                   _%$%mixin-slot132867132905%_)
                                  (foldr (lambda (_%$%g136181136193%_
                                                  _%$%g136182136196%_
                                                  _%$%g136183136198%_)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        '@list)
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'quote)
                           (cons _%$%g136182136196%_ '()))
                     (cons '::
                           (cons (cons (gx#datum->syntax '#f 'quote-syntax)
                                       (cons _%$%g136181136193%_ '()))
                                 '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 _%$%g136183136198%_))
                                         '()
                                         _%$%mixin-getf132936132974%_
                                         _%$%mixin-slot132867132905%_))
                                _%$%getf132660132698%_
                                _%$%slot132522132560%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g134402136175%_
                                                    __tmp160056))))
                                              (__tmp160057
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      'quote-syntax)
                                                     (cons _%$%g132456132467%_
                                                           '()))))
                                         (declare (not safe))
                                         (_%$%g134374136201%_ __tmp160057))))
                                    (__tmp160058
                                     (if _%abstract?133735%_
                                         '#f
                                         (cons (gx#datum->syntax
                                                '#f
                                                'quote-syntax)
                                               (cons _%$%g132428132439%_
                                                     '())))))
                               (declare (not safe))
                               (_%$%g134346136205%_ __tmp160058))))
                          (__tmp160059
                           (cons (gx#datum->syntax '#f 'quote-syntax)
                                 (cons _%$%g132400132411%_ '()))))
                     (declare (not safe))
                     (_%$%g134318136209%_ __tmp160059))))
                (__tmp160060
                 (if (null? _%type-constructor133732%_)
                     '#f
                     (let* ((_%$%g136217136232%_
                             (lambda (_%$%g136218136228%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g136218136228%_)))
                            (_%$%g136216136280%_
                             (lambda (_%$%g136218136236%_)
                               (if (gx#stx-pair? _%$%g136218136236%_)
                                   (let ((_%$%e136220136239%_
                                          (gx#syntax-e _%$%g136218136236%_)))
                                     (let ((_%$%hd136221136243%_
                                            (##car _%$%e136220136239%_))
                                           (_%$%tl136222136246%_
                                            (##cdr _%$%e136220136239%_)))
                                       (if (gx#stx-datum? _%$%hd136221136243%_)
                                           (let ((_%$%e136223136249%_
                                                  (gx#stx-e
                                                   _%$%hd136221136243%_)))
                                             (if (equal? _%$%e136223136249%_
                                                         'constructor:)
                                                 (if (gx#stx-pair?
                                                      _%$%tl136222136246%_)
                                                     (let ((_%$%e136224136253%_
                                                            (gx#syntax-e
                                                             _%$%tl136222136246%_)))
                                                       (let ((_%$%hd136225136257%_
                                                              (##car _%$%e136224136253%_))
                                                             (_%$%tl136226136260%_
                                                              (##cdr _%$%e136224136253%_)))
                                                         (if (gx#stx-null?
                                                              _%$%tl136226136260%_)
                                                             (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'quote)
                           (cons _%$%hd136225136257%_ '()))
                     (let ()
                       (declare (not safe))
                       (_%$%g136217136232%_ _%$%g136218136236%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g136217136232%_
                                                        _%$%g136218136236%_)))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g136217136232%_
                                                    _%$%g136218136236%_))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g136217136232%_
                                              _%$%g136218136236%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g136217136232%_
                                      _%$%g136218136236%_))))))
                       (declare (not safe))
                       (_%$%g136216136280%_ _%type-constructor133732%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g134290136213%_
                                                    __tmp160060))))
                                              (__tmp160061
                                               (if _%metaclass133839%_
                                                   (let* ((_%$%g136288136296%_
                                                           (lambda (_%$%g136289136292%_)
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%$%g136289136292%_)))
                                                          (_%$%g136287136315%_
                                                           (lambda (_%$%g136289136300%_)
                                                             (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'quote-syntax)
                           (cons _%$%g136289136300%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (_%$%g136287136315%_
                                                      _%metaclass133839%_))
                                                   '#f)))
                                         (declare (not safe))
                                         (_%$%g134262136284%_ __tmp160061)))))
                               (declare (not safe))
                               (_%$%g134234136319%_ _%final?133842%_)))))
                     (declare (not safe))
                     (_%$%g134206136323%_ _%struct?132360%_))))
                (__tmp160062
                 (let* ((_%$%g136331136354%_
                         (lambda (_%$%g136332136350%_)
                           (gx#raise-syntax-error
                            '#f
                            '"Bad syntax; invalid match target"
                            _%$%g136332136350%_)))
                        (_%$%g136330136430%_
                         (lambda (_%$%g136332136358%_)
                           (if (gx#stx-pair/null? _%$%g136332136358%_)
                               (let ((_g160063_
                                      (gx#syntax-split-splice
                                       _%$%g136332136358%_
                                       '0)))
                                 (begin
                                   (let ((_g160064_
                                          (if (##values? _g160063_)
                                              (##values-length _g160063_)
                                              1)))
                                     (if (not (##fx= _g160064_ 2))
                                         (error "Context expects 2 values"
                                                _g160064_)))
                                   (let ((_%$%target136335136361%_
                                          (##values-ref _g160063_ 0))
                                         (_%$%tl136337136364%_
                                          (##values-ref _g160063_ 1)))
                                     (if (gx#stx-null? _%$%tl136337136364%_)
                                         (letrec ((_%$%loop136338136367%_
                                                   (lambda (_%$%hd136336136371%_
                                                            _%$%default136342136374%_
                                                            _%$%slot136343136375%_)
                                                     (if (gx#stx-pair?
                                                          _%$%hd136336136371%_)
                                                         (let ((_%$%e136339136377%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd136336136371%_)))
                   (let ((_%$%lp-hd136340136381%_ (##car _%$%e136339136377%_))
                         (_%$%lp-tl136341136384%_ (##cdr _%$%e136339136377%_)))
                     (if (gx#stx-pair? _%$%lp-hd136340136381%_)
                         (let ((_%$%e136346136387%_
                                (gx#syntax-e _%$%lp-hd136340136381%_)))
                           (let ((_%$%hd136347136391%_
                                  (##car _%$%e136346136387%_))
                                 (_%$%tl136348136394%_
                                  (##cdr _%$%e136346136387%_)))
                             (let ((__tmp160066
                                    (cons _%$%tl136348136394%_
                                          _%$%default136342136374%_))
                                   (__tmp160065
                                    (cons _%$%hd136347136391%_
                                          _%$%slot136343136375%_)))
                               (declare (not safe))
                               (_%$%loop136338136367%_
                                _%$%lp-tl136341136384%_
                                __tmp160066
                                __tmp160065))))
                         (let ()
                           (declare (not safe))
                           (_%$%g136331136354%_ _%$%g136332136358%_)))))
                 (let ((_%$%default136344136397%_
                        (reverse _%$%default136342136374%_))
                       (_%$%slot136345136399%_
                        (reverse _%$%slot136343136375%_)))
                   (cons (gx#datum->syntax '#f '@list)
                         (begin
                           (gx#syntax-check-splice-targets
                            _%$%default136344136397%_
                            _%$%slot136345136399%_)
                           (foldr (lambda (_%$%g136418136422%_
                                           _%$%g136419136425%_
                                           _%$%g136420136427%_)
                                    (cons (cons (gx#datum->syntax '#f '@list)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'quote)
                                                            (cons _%$%g136419136425%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              (cons '::
                    (cons (cons (gx#datum->syntax '#f 'quote)
                                (cons _%$%g136418136422%_ '()))
                          '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          _%$%g136420136427%_))
                                  '()
                                  _%$%default136344136397%_
                                  _%$%slot136345136399%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (let ()
                                             (declare (not safe))
                                             (_%$%loop136338136367%_
                                              _%$%target136335136361%_
                                              '()
                                              '())))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g136331136354%_
                                            _%$%g136332136358%_))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g136331136354%_ _%$%g136332136358%_)))))
                        (__tmp160067
                         (hash->list _%slot-default-table132337%_)))
                   (declare (not safe))
                   (_%$%g136330136430%_ __tmp160067))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g134178136327%_
                                                    __tmp160062))))
                                              (__tmp160068
                                               (let* ((_%$%g136438136461%_
                                                       (lambda (_%$%g136439136457%_)
                                                         (gx#raise-syntax-error
                                                          '#f
                                                          '"Bad syntax; invalid match target"
                                                          _%$%g136439136457%_)))
                                                      (_%$%g136437136623%_
                                                       (lambda (_%$%g136439136465%_)
                                                         (if (gx#stx-pair/null?
                                                              _%$%g136439136465%_)
                                                             (let ((_g160069_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-split-splice _%$%g136439136465%_ '0)))
                       (begin
                         (let ((_g160070_
                                (if (##values? _g160069_)
                                    (##values-length _g160069_)
                                    1)))
                           (if (not (##fx= _g160070_ 2))
                               (error "Context expects 2 values" _g160070_)))
                         (let ((_%$%target136442136468%_
                                (##values-ref _g160069_ 0))
                               (_%$%tl136444136471%_
                                (##values-ref _g160069_ 1)))
                           (if (gx#stx-null? _%$%tl136444136471%_)
                               (letrec ((_%$%loop136445136474%_
                                         (lambda (_%$%hd136443136478%_
                                                  _%$%contract136449136481%_
                                                  _%$%slot136450136482%_)
                                           (if (gx#stx-pair?
                                                _%$%hd136443136478%_)
                                               (let ((_%$%e136446136484%_
                                                      (gx#syntax-e
                                                       _%$%hd136443136478%_)))
                                                 (let ((_%$%lp-hd136447136488%_
                                                        (##car _%$%e136446136484%_))
                                                       (_%$%lp-tl136448136491%_
                                                        (##cdr _%$%e136446136484%_)))
                                                   (if (gx#stx-pair?
                                                        _%$%lp-hd136447136488%_)
                                                       (let ((_%$%e136453136494%_
                                                              (gx#syntax-e
                                                               _%$%lp-hd136447136488%_)))
                                                         (let ((_%$%hd136454136498%_
                                                                (##car _%$%e136453136494%_))
                                                               (_%$%tl136455136501%_
                                                                (##cdr _%$%e136453136494%_)))
                                                           (let ((__tmp160072
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%tl136455136501%_
                                _%$%contract136449136481%_))
                         (__tmp160071
                          (cons _%$%hd136454136498%_ _%$%slot136450136482%_)))
                     (declare (not safe))
                     (_%$%loop136445136474%_
                      _%$%lp-tl136448136491%_
                      __tmp160072
                      __tmp160071))))
               (let ()
                 (declare (not safe))
                 (_%$%g136438136461%_ _%$%g136439136465%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ((_%$%contract136451136504%_
                                                      (reverse _%$%contract136449136481%_))
                                                     (_%$%slot136452136506%_
                                                      (reverse _%$%slot136450136482%_)))
                                                 (let* ((_%$%g136526136543%_
                                                         (lambda (_%$%g136527136539%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g136527136539%_)))
                                                        (_%$%g136525136608%_
                                                         (lambda (_%$%g136527136547%_)
                                                           (if (gx#stx-pair/null?
                                                                _%$%g136527136547%_)
                                                               (let ((_g160073_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-split-splice _%$%g136527136547%_ '0)))
                         (begin
                           (let ((_g160074_
                                  (if (##values? _g160073_)
                                      (##values-length _g160073_)
                                      1)))
                             (if (not (##fx= _g160074_ 2))
                                 (error "Context expects 2 values" _g160074_)))
                           (let ((_%$%target136529136550%_
                                  (##values-ref _g160073_ 0))
                                 (_%$%tl136531136553%_
                                  (##values-ref _g160073_ 1)))
                             (if (gx#stx-null? _%$%tl136531136553%_)
                                 (letrec ((_%$%loop136532136556%_
                                           (lambda (_%$%hd136530136560%_
                                                    _%$%repr136536136563%_)
                                             (if (gx#stx-pair?
                                                  _%$%hd136530136560%_)
                                                 (let ((_%$%e136533136565%_
                                                        (gx#syntax-e
                                                         _%$%hd136530136560%_)))
                                                   (let ((_%$%lp-hd136534136569%_
                                                          (##car _%$%e136533136565%_))
                                                         (_%$%lp-tl136535136572%_
                                                          (##cdr _%$%e136533136565%_)))
                                                     (let ((__tmp160075
                                                            (cons _%$%lp-hd136534136569%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%repr136536136563%_)))
               (declare (not safe))
               (_%$%loop136532136556%_ _%$%lp-tl136535136572%_ __tmp160075))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%repr136537136575%_
                                                        (reverse _%$%repr136536136563%_)))
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          '@list)
                                                         (begin
                                                           (gx#syntax-check-splice-targets
                                                            _%$%repr136537136575%_
                                                            _%$%slot136452136506%_)
                                                           (foldr (lambda (_%$%g136596136600%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   _%$%g136597136603%_
                                   _%$%g136598136605%_)
                            (cons (cons (gx#datum->syntax '#f '@list)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'quote)
                                                    (cons _%$%g136597136603%_
                                                          '()))
                                              (cons '::
                                                    (cons _%$%g136596136600%_
                                                          '()))))
                                  _%$%g136598136605%_))
                          '()
                          _%$%repr136537136575%_
                          _%$%slot136452136506%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop136532136556%_
                                      _%$%target136529136550%_
                                      '())))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g136526136543%_
                                    _%$%g136527136547%_))))))
                       (let ()
                         (declare (not safe))
                         (_%$%g136526136543%_ _%$%g136527136547%_)))))
                (__tmp160076
                 (gx#stx-map
                  (lambda (_%contract136612%_)
                    (let ()
                      (declare (not safe))
                      (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
                       _%contract136612%_
                       '#f)))
                  (foldr (lambda (_%$%g136614136617%_ _%$%g136615136620%_)
                           (cons _%$%g136614136617%_ _%$%g136615136620%_))
                         '()
                         _%$%contract136451136504%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g136525136608%_
                                                    __tmp160076)))))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%loop136445136474%_
                                    _%$%target136442136468%_
                                    '()
                                    '())))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g136438136461%_ _%$%g136439136465%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%g136438136461%_ _%$%g136439136465%_)))))
              (__tmp160077 (hash->list _%slot-contract-table132334%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%$%g136437136623%_
                                                  __tmp160077))))
                                         (declare (not safe))
                                         (_%$%g134150136434%_ __tmp160068))))
                                    (__tmp160078
                                     (let* ((_%$%g136631136654%_
                                             (lambda (_%$%g136632136650%_)
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g136632136650%_)))
                                            (_%$%g136630136816%_
                                             (lambda (_%$%g136632136658%_)
                                               (if (gx#stx-pair/null?
                                                    _%$%g136632136658%_)
                                                   (let ((_g160079_
                                                          (gx#syntax-split-splice
                                                           _%$%g136632136658%_
                                                           '0)))
                                                     (begin
                                                       (let ((_g160080_
                                                              (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _g160079_)
                          (##values-length _g160079_)
                          1)))
                 (if (not (##fx= _g160080_ 2))
                     (error "Context expects 2 values" _g160080_)))
               (let ((_%$%target136635136661%_ (##values-ref _g160079_ 0))
                     (_%$%tl136637136664%_ (##values-ref _g160079_ 1)))
                 (if (gx#stx-null? _%$%tl136637136664%_)
                     (letrec ((_%$%loop136638136667%_
                               (lambda (_%$%hd136636136671%_
                                        _%$%type136642136674%_
                                        _%$%slot136643136675%_)
                                 (if (gx#stx-pair? _%$%hd136636136671%_)
                                     (let ((_%$%e136639136677%_
                                            (gx#syntax-e
                                             _%$%hd136636136671%_)))
                                       (let ((_%$%lp-hd136640136681%_
                                              (##car _%$%e136639136677%_))
                                             (_%$%lp-tl136641136684%_
                                              (##cdr _%$%e136639136677%_)))
                                         (if (gx#stx-pair?
                                              _%$%lp-hd136640136681%_)
                                             (let ((_%$%e136646136687%_
                                                    (gx#syntax-e
                                                     _%$%lp-hd136640136681%_)))
                                               (let ((_%$%hd136647136691%_
                                                      (##car _%$%e136646136687%_))
                                                     (_%$%tl136648136694%_
                                                      (##cdr _%$%e136646136687%_)))
                                                 (let ((__tmp160082
                                                        (cons _%$%tl136648136694%_
                                                              _%$%type136642136674%_))
                                                       (__tmp160081
                                                        (cons _%$%hd136647136691%_
                                                              _%$%slot136643136675%_)))
                                                   (declare (not safe))
                                                   (_%$%loop136638136667%_
                                                    _%$%lp-tl136641136684%_
                                                    __tmp160082
                                                    __tmp160081))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g136631136654%_
                                                _%$%g136632136658%_)))))
                                     (let ((_%$%type136644136697%_
                                            (reverse _%$%type136642136674%_))
                                           (_%$%slot136645136699%_
                                            (reverse _%$%slot136643136675%_)))
                                       (let* ((_%$%g136719136736%_
                                               (lambda (_%$%g136720136732%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g136720136732%_)))
                                              (_%$%g136718136801%_
                                               (lambda (_%$%g136720136740%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g136720136740%_)
                                                     (let ((_g160083_
                                                            (gx#syntax-split-splice
                                                             _%$%g136720136740%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g160084_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g160083_)
                            (##values-length _g160083_)
                            1)))
                   (if (not (##fx= _g160084_ 2))
                       (error "Context expects 2 values" _g160084_)))
                 (let ((_%$%target136722136743%_ (##values-ref _g160083_ 0))
                       (_%$%tl136724136746%_ (##values-ref _g160083_ 1)))
                   (if (gx#stx-null? _%$%tl136724136746%_)
                       (letrec ((_%$%loop136725136749%_
                                 (lambda (_%$%hd136723136753%_
                                          _%$%repr136729136756%_)
                                   (if (gx#stx-pair? _%$%hd136723136753%_)
                                       (let ((_%$%e136726136758%_
                                              (gx#syntax-e
                                               _%$%hd136723136753%_)))
                                         (let ((_%$%lp-hd136727136762%_
                                                (##car _%$%e136726136758%_))
                                               (_%$%lp-tl136728136765%_
                                                (##cdr _%$%e136726136758%_)))
                                           (let ((__tmp160085
                                                  (cons _%$%lp-hd136727136762%_
                                                        _%$%repr136729136756%_)))
                                             (declare (not safe))
                                             (_%$%loop136725136749%_
                                              _%$%lp-tl136728136765%_
                                              __tmp160085))))
                                       (let ((_%$%repr136730136768%_
                                              (reverse _%$%repr136729136756%_)))
                                         (cons (gx#datum->syntax '#f '@list)
                                               (begin
                                                 (gx#syntax-check-splice-targets
                                                  _%$%repr136730136768%_
                                                  _%$%slot136645136699%_)
                                                 (foldr (lambda (_%$%g136789136793%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g136790136796%_
                         _%$%g136791136798%_)
                  (cons (cons (gx#datum->syntax '#f '@list)
                              (cons (cons (gx#datum->syntax '#f 'quote)
                                          (cons _%$%g136790136796%_ '()))
                                    (cons ':: (cons _%$%g136789136793%_ '()))))
                        _%$%g136791136798%_))
                '()
                _%$%repr136730136768%_
                _%$%slot136645136699%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                         (let ()
                           (declare (not safe))
                           (_%$%loop136725136749%_
                            _%$%target136722136743%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g136719136736%_ _%$%g136720136740%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g136719136736%_
                                                        _%$%g136720136740%_)))))
                                              (__tmp160086
                                               (gx#stx-map
                                                (lambda (_%type136805%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
                                                     _%type136805%_
                                                     '#f)))
                                                (foldr (lambda (_%$%g136807136810%_
                                                                _%$%g136808136813%_)
                                                         (cons _%$%g136807136810%_
                                                               _%$%g136808136813%_))
                                                       '()
                                                       _%$%type136644136697%_))))
                                         (declare (not safe))
                                         (_%$%g136718136801%_
                                          __tmp160086)))))))
                       (let ()
                         (declare (not safe))
                         (_%$%loop136638136667%_
                          _%$%target136635136661%_
                          '()
                          '())))
                     (let ()
                       (declare (not safe))
                       (_%$%g136631136654%_ _%$%g136632136658%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g136631136654%_
                                                      _%$%g136632136658%_)))))
                                            (__tmp160087
                                             (filter (lambda (_%st136820%_)
                                                       (cdr _%st136820%_))
                                                     (hash->list
                                                      _%slot-type-table132333%_))))
                                       (declare (not safe))
                                       (_%$%g136630136816%_ __tmp160087))))
                               (declare (not safe))
                               (_%$%g134122136627%_ __tmp160078))))
                          (__tmp160088
                           (cons (gx#datum->syntax '#f 'quote)
                                 (cons (foldr (lambda (_%$%g136826136829%_
                                                       _%$%g136827136832%_)
                                                (cons _%$%g136826136829%_
                                                      _%$%g136827136832%_))
                                              '()
                                              _%$%ordered-slot132591132629%_)
                                       '()))))
                     (declare (not safe))
                     (_%$%g134094136823%_ __tmp160088))))
                (__tmp160089
                 (cons (gx#datum->syntax '#f 'quote)
                       (cons (foldr (lambda (_%$%g136838136841%_
                                             _%$%g136839136844%_)
                                      (cons _%$%g136838136841%_
                                            _%$%g136839136844%_))
                                    '()
                                    _%$%slot132522132560%_)
                             '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g134066136835%_
                                                    __tmp160089))))
                                              (__tmp160090
                                               (let* ((_%$%g136851136868%_
                                                       (lambda (_%$%g136852136864%_)
                                                         (gx#raise-syntax-error
                                                          '#f
                                                          '"Bad syntax; invalid match target"
                                                          _%$%g136852136864%_)))
                                                      (_%$%g136850136927%_
                                                       (lambda (_%$%g136852136872%_)
                                                         (if (gx#stx-pair/null?
                                                              _%$%g136852136872%_)
                                                             (let ((_g160091_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-split-splice _%$%g136852136872%_ '0)))
                       (begin
                         (let ((_g160092_
                                (if (##values? _g160091_)
                                    (##values-length _g160091_)
                                    1)))
                           (if (not (##fx= _g160092_ 2))
                               (error "Context expects 2 values" _g160092_)))
                         (let ((_%$%target136854136875%_
                                (##values-ref _g160091_ 0))
                               (_%$%tl136856136878%_
                                (##values-ref _g160091_ 1)))
                           (if (gx#stx-null? _%$%tl136856136878%_)
                               (letrec ((_%$%loop136857136881%_
                                         (lambda (_%$%hd136855136885%_
                                                  _%$%super-id136861136888%_)
                                           (if (gx#stx-pair?
                                                _%$%hd136855136885%_)
                                               (let ((_%$%e136858136890%_
                                                      (gx#syntax-e
                                                       _%$%hd136855136885%_)))
                                                 (let ((_%$%lp-hd136859136894%_
                                                        (##car _%$%e136858136890%_))
                                                       (_%$%lp-tl136860136897%_
                                                        (##cdr _%$%e136858136890%_)))
                                                   (let ((__tmp160093
                                                          (cons _%$%lp-hd136859136894%_
                                                                _%$%super-id136861136888%_)))
                                                     (declare (not safe))
                                                     (_%$%loop136857136881%_
                                                      _%$%lp-tl136860136897%_
                                                      __tmp160093))))
                                               (let ((_%$%super-id136862136900%_
                                                      (reverse _%$%super-id136861136888%_)))
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        '@list)
                                                       (foldr (lambda (_%$%g136918136921%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g136919136924%_)
                        (cons (cons (gx#datum->syntax '#f 'quote-syntax)
                                    (cons _%$%g136918136921%_ '()))
                              _%$%g136919136924%_))
                      '()
                      _%$%super-id136862136900%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (let ()
                                   (declare (not safe))
                                   (_%$%loop136857136881%_
                                    _%$%target136854136875%_
                                    '())))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g136851136868%_ _%$%g136852136872%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%g136851136868%_ _%$%g136852136872%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%$%g136850136927%_
                                                  _%super-ref132328%_))))
                                         (declare (not safe))
                                         (_%$%g134038136847%_ __tmp160090))))
                                    (__tmp160094
                                     (let* ((_%$%g136935136943%_
                                             (lambda (_%$%g136936136939%_)
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g136936136939%_)))
                                            (_%$%g136934136962%_
                                             (lambda (_%$%g136936136947%_)
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      'quote)
                                                     (cons _%$%g136936136947%_
                                                           '()))))
                                            (__tmp160095
                                             (gx#stx-car
                                              (gx#stx-cdr
                                               _%type-name133707%_))))
                                       (declare (not safe))
                                       (_%$%g136934136962%_ __tmp160095))))
                               (declare (not safe))
                               (_%$%g134010136931%_ __tmp160094))))
                          (__tmp160096
                           (let* ((_%$%g136970136985%_
                                   (lambda (_%$%g136971136981%_)
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%$%g136971136981%_)))
                                  (_%$%g136969137033%_
                                   (lambda (_%$%g136971136989%_)
                                     (if (gx#stx-pair? _%$%g136971136989%_)
                                         (let ((_%$%e136973136992%_
                                                (gx#syntax-e
                                                 _%$%g136971136989%_)))
                                           (let ((_%$%hd136974136996%_
                                                  (##car _%$%e136973136992%_))
                                                 (_%$%tl136975136999%_
                                                  (##cdr _%$%e136973136992%_)))
                                             (if (gx#stx-datum?
                                                  _%$%hd136974136996%_)
                                                 (let ((_%$%e136976137002%_
                                                        (gx#stx-e
                                                         _%$%hd136974136996%_)))
                                                   (if (equal? _%$%e136976137002%_
                                                               'id:)
                                                       (if (gx#stx-pair?
                                                            _%$%tl136975136999%_)
                                                           (let ((_%$%e136977137006%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#syntax-e _%$%tl136975136999%_)))
                     (let ((_%$%hd136978137010%_ (##car _%$%e136977137006%_))
                           (_%$%tl136979137013%_ (##cdr _%$%e136977137006%_)))
                       (if (gx#stx-null? _%$%tl136979137013%_)
                           (cons (gx#datum->syntax '#f 'quote)
                                 (cons _%$%hd136978137010%_ '()))
                           (let ()
                             (declare (not safe))
                             (_%$%g136970136985%_ _%$%g136971136989%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g136970136985%_ _%$%g136971136989%_)))
               (let ()
                 (declare (not safe))
                 (_%$%g136970136985%_ _%$%g136971136989%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g136970136985%_
                                                    _%$%g136971136989%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g136970136985%_
                                            _%$%g136971136989%_))))))
                             (declare (not safe))
                             (_%$%g136969137033%_ _%type-id133714%_))))
                     (declare (not safe))
                     (_%$%g133982136966%_ __tmp160096))))
                (__tmp160097
                 (let ((__tmp160098
                        (cons (gx#datum->syntax '#f 'defclass-type)
                              (cons _%$%g132400132411%_
                                    (cons _%$%g132484132495%_
                                          (cons _%$%g133928133939%_
                                                (cons _%$%g132456132467%_
                                                      (foldr (lambda (_%$%g137040137043%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g137041137046%_)
                       (cons _%$%g137040137043%_ _%$%g137041137046%_))
                     '()
                     _%$%type-body133865133903%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                   (declare (not safe))
                   (_%wrap132089%_ __tmp160098))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g133954137037%_
                                                    __tmp160097))))
                                              (__tmp160099
                                               (if (if _%abstract?133735%_
                                                       '#f
                                                       (or (not (null? _%type-constructor133732%_))
                                                           (and (zero? (hash-length
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%slot-contract-table132334%_))
                        (zero? (hash-length _%slot-default-table132337%_)))
                   _%metaclass133839%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   _%$%g132428132439%_
                                                   '#f)))
                                         (declare (not safe))
                                         (_%$%g133926137049%_ __tmp160099))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop133860133884%_
                            _%$%target133857133878%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g133854133871%_ _%$%g133855133875%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g133854133871%_
                                                        _%$%g133855133875%_)))))
                                              (__tmp160100
                                               (append _%type-id133714%_
                                                       (append _%type-name133707%_
                                                               (append _%type-constructor133732%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (append _%type-struct133845%_
                                       (append _%type-final133848%_
                                               (append _%type-metaclass133851%_
                                                       (append _%type-properties133827%_
                                                               (append _%type-slots133553%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%type-mixin-slots133700%_))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (declare (not safe))
                                         (_%$%g133853137061%_ __tmp160100))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop133345133369%_
                            _%$%target133342133363%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g133339133356%_ _%$%g133340133360%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g133339133356%_
                                                        _%$%g133340133360%_)))))
                                              (__tmp160101
                                               (gx#stx-map
                                                (lambda (_%$%g137068137070%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id132246%_
                                                     '"&"
                                                     _%$%g137068137070%_)))
                                                (foldr (lambda (_%$%g137073137076%_
                                                                _%$%g137074137079%_)
                                                         (cons _%$%g137073137076%_
                                                               _%$%g137074137079%_))
                                                       '()
                                                       _%$%mixin-setf133005133043%_))))
                                         (declare (not safe))
                                         (_%$%g133338137065%_ __tmp160101))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop133276133300%_
                            _%$%target133273133294%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g133270133287%_ _%$%g133271133291%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g133270133287%_
                                                        _%$%g133271133291%_)))))
                                              (__tmp160102
                                               (gx#stx-map
                                                (lambda (_%$%g137085137087%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id132246%_
                                                     '"&"
                                                     _%$%g137085137087%_)))
                                                (foldr (lambda (_%$%g137090137093%_
                                                                _%$%g137091137096%_)
                                                         (cons _%$%g137090137093%_
                                                               _%$%g137091137096%_))
                                                       '()
                                                       _%$%mixin-getf132936132974%_))))
                                         (declare (not safe))
                                         (_%$%g133269137082%_ __tmp160102))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop133207133231%_
                            _%$%target133204133225%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g133201133218%_ _%$%g133202133222%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g133201133218%_
                                                        _%$%g133202133222%_)))))
                                              (__tmp160103
                                               (gx#stx-map
                                                (lambda (_%$%g137102137104%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id132246%_
                                                     '"&"
                                                     _%$%g137102137104%_)))
                                                (foldr (lambda (_%$%g137107137110%_
                                                                _%$%g137108137113%_)
                                                         (cons _%$%g137107137110%_
                                                               _%$%g137108137113%_))
                                                       '()
                                                       _%$%setf132729132767%_))))
                                         (declare (not safe))
                                         (_%$%g133200137099%_ __tmp160103))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop133138133162%_
                            _%$%target133135133156%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g133132133149%_ _%$%g133133133153%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g133132133149%_
                                                        _%$%g133133133153%_)))))
                                              (__tmp160104
                                               (gx#stx-map
                                                (lambda (_%$%g137119137121%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id132246%_
                                                     '"&"
                                                     _%$%g137119137121%_)))
                                                (foldr (lambda (_%$%g137124137127%_
                                                                _%$%g137125137130%_)
                                                         (cons _%$%g137124137127%_
                                                               _%$%g137125137130%_))
                                                       '()
                                                       _%$%getf132660132698%_))))
                                         (declare (not safe))
                                         (_%$%g133131137116%_ __tmp160104))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop133069133093%_
                            _%$%target133066133087%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g133063133080%_ _%$%g133064133084%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g133063133080%_
                                                        _%$%g133064133084%_)))))
                                              (__tmp160105
                                               (gx#stx-map
                                                (lambda (_%$%g137136137138%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id132246%_
                                                     _%name132354%_
                                                     '"-unchecked-"
                                                     _%$%g137136137138%_
                                                     '"-set!")))
                                                _%mixin-slots132351%_)))
                                         (declare (not safe))
                                         (_%$%g133062137133%_ __tmp160105))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop133000133024%_
                            _%$%target132997133018%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g132994133011%_ _%$%g132995133015%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g132994133011%_
                                                        _%$%g132995133015%_)))))
                                              (__tmp160106
                                               (gx#stx-map
                                                (lambda (_%$%g137145137147%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id132246%_
                                                     _%name132354%_
                                                     '"-"
                                                     _%$%g137145137147%_
                                                     '"-set!")))
                                                _%mixin-slots132351%_)))
                                         (declare (not safe))
                                         (_%$%g132993137142%_ __tmp160106))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop132931132955%_
                            _%$%target132928132949%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g132925132942%_ _%$%g132926132946%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g132925132942%_
                                                        _%$%g132926132946%_)))))
                                              (__tmp160107
                                               (gx#stx-map
                                                (lambda (_%$%g137154137156%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id132246%_
                                                     _%name132354%_
                                                     '"-"
                                                     _%$%g137154137156%_)))
                                                _%mixin-slots132351%_)))
                                         (declare (not safe))
                                         (_%$%g132924137151%_ __tmp160107))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop132862132886%_
                            _%$%target132859132880%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g132856132873%_ _%$%g132857132877%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g132856132873%_
                                                        _%$%g132857132877%_))))))
                                         (declare (not safe))
                                         (_%$%g132855137160%_
                                          _%mixin-slots132351%_))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop132793132817%_
                            _%$%target132790132811%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g132787132804%_ _%$%g132788132808%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g132787132804%_
                                                        _%$%g132788132808%_)))))
                                              (__tmp160108
                                               (gx#stx-map
                                                (lambda (_%$%g137167137169%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id132246%_
                                                     _%name132354%_
                                                     '"-unchecked-"
                                                     _%$%g137167137169%_
                                                     '"-set!")))
                                                _%slots132345%_)))
                                         (declare (not safe))
                                         (_%$%g132786137164%_ __tmp160108))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop132724132748%_
                            _%$%target132721132742%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g132718132735%_ _%$%g132719132739%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g132718132735%_
                                                        _%$%g132719132739%_)))))
                                              (__tmp160109
                                               (gx#stx-map
                                                (lambda (_%$%g137176137178%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id132246%_
                                                     _%name132354%_
                                                     '"-"
                                                     _%$%g137176137178%_
                                                     '"-set!")))
                                                _%slots132345%_)))
                                         (declare (not safe))
                                         (_%$%g132717137173%_ __tmp160109))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop132655132679%_
                            _%$%target132652132673%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g132649132666%_ _%$%g132650132670%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g132649132666%_
                                                        _%$%g132650132670%_)))))
                                              (__tmp160110
                                               (gx#stx-map
                                                (lambda (_%$%g137185137187%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id132246%_
                                                     _%name132354%_
                                                     '"-"
                                                     _%$%g137185137187%_)))
                                                _%slots132345%_)))
                                         (declare (not safe))
                                         (_%$%g132648137182%_ __tmp160110))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop132586132610%_
                            _%$%target132583132604%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g132580132597%_ _%$%g132581132601%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g132580132597%_
                                                        _%$%g132581132601%_))))))
                                         (declare (not safe))
                                         (_%$%g132579137191%_
                                          _%ordered-slots132340%_))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop132517132541%_
                            _%$%target132514132535%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g132511132528%_ _%$%g132512132532%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g132511132528%_
                                                        _%$%g132512132532%_))))))
                                         (declare (not safe))
                                         (_%$%g132510137195%_
                                          _%slots132345%_))))
                                    (__tmp160111
                                     (map gerbil/core/mop~MOP-2#!class-type-descriptor
                                          _%super132357%_)))
                               (declare (not safe))
                               (_%$%g132482137199%_ __tmp160111))))
                          (__tmp160112
                           (let ()
                             (declare (not safe))
                             (_%make-id132246%_ _%name132354%_ '"?"))))
                     (declare (not safe))
                     (_%$%g132454137203%_ __tmp160112))))
                (__tmp160113
                 (let ()
                   (declare (not safe))
                   (_%make-id132246%_ '"make-" _%name132354%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g132426137207%_
                                                    __tmp160113))))
                                              (__tmp160114
                                               (let ()
                                                 (declare (not safe))
                                                 (_%make-id132246%_
                                                  _%name132354%_
                                                  '"::t"))))
                                         (declare (not safe))
                                         (_%$%g132398137211%_ __tmp160114)))))
                               (declare (not safe))
                               (_%$%g132362137215%_ _%id132240%_)))))))))
          (let* ((_%$%g132092132124%_
                  (lambda (_%$%g132093132120%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g132093132120%_)))
                 (_%$%g132091132236%_
                  (lambda (_%$%g132093132128%_)
                    (if (gx#stx-pair? _%$%g132093132128%_)
                        (let ((_%$%e132098132131%_
                               (gx#syntax-e _%$%g132093132128%_)))
                          (let ((_%$%hd132099132135%_
                                 (##car _%$%e132098132131%_))
                                (_%$%tl132100132138%_
                                 (##cdr _%$%e132098132131%_)))
                            (if (gx#stx-pair? _%$%tl132100132138%_)
                                (let ((_%$%e132101132141%_
                                       (gx#syntax-e _%$%tl132100132138%_)))
                                  (let ((_%$%hd132102132145%_
                                         (##car _%$%e132101132141%_))
                                        (_%$%tl132103132148%_
                                         (##cdr _%$%e132101132141%_)))
                                    (if (gx#stx-pair? _%$%tl132103132148%_)
                                        (let ((_%$%e132104132151%_
                                               (gx#syntax-e
                                                _%$%tl132103132148%_)))
                                          (let ((_%$%hd132105132155%_
                                                 (##car _%$%e132104132151%_))
                                                (_%$%tl132106132158%_
                                                 (##cdr _%$%e132104132151%_)))
                                            (if (gx#stx-pair?
                                                 _%$%tl132106132158%_)
                                                (let ((_%$%e132107132161%_
                                                       (gx#syntax-e
                                                        _%$%tl132106132158%_)))
                                                  (let ((_%$%hd132108132165%_
                                                         (##car _%$%e132107132161%_))
                                                        (_%$%tl132109132168%_
                                                         (##cdr _%$%e132107132161%_)))
                                                    (if (gx#stx-pair/null?
                                                         _%$%hd132108132165%_)
                                                        (let ((_g160115_
                                                               (gx#syntax-split-splice
                                                                _%$%hd132108132165%_
                                                                '0)))
                                                          (begin
                                                            (let ((_g160116_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (if (##values? _g160115_)
                               (##values-length _g160115_)
                               1)))
                      (if (not (##fx= _g160116_ 2))
                          (error "Context expects 2 values" _g160116_)))
                    (let ((_%$%target132110132171%_ (##values-ref _g160115_ 0))
                          (_%$%tl132112132174%_ (##values-ref _g160115_ 1)))
                      (if (gx#stx-null? _%$%tl132112132174%_)
                          (letrec ((_%$%loop132113132177%_
                                    (lambda (_%$%hd132111132181%_
                                             _%$%slot132117132184%_)
                                      (if (gx#stx-pair? _%$%hd132111132181%_)
                                          (let ((_%$%e132114132186%_
                                                 (gx#syntax-e
                                                  _%$%hd132111132181%_)))
                                            (let ((_%$%lp-hd132115132190%_
                                                   (##car _%$%e132114132186%_))
                                                  (_%$%lp-tl132116132193%_
                                                   (##cdr _%$%e132114132186%_)))
                                              (let ((__tmp160117
                                                     (cons _%$%lp-hd132115132190%_
                                                           _%$%slot132117132184%_)))
                                                (declare (not safe))
                                                (_%$%loop132113132177%_
                                                 _%$%lp-tl132116132193%_
                                                 __tmp160117))))
                                          (let* ((_%$%slot132118132196%_
                                                  (reverse _%$%slot132117132184%_))
                                                 (__tmp160118
                                                  (foldr (lambda (_%$%g132227132230%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g132228132233%_)
                   (cons _%$%g132227132230%_ _%$%g132228132233%_))
                 '()
                 _%$%slot132118132196%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%generate132074%_
                                             _%$%hd132105132155%_
                                             __tmp160118
                                             _%$%tl132109132168%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%loop132113132177%_
                               _%$%target132110132171%_
                               '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g132092132124%_ _%$%g132093132128%_))))))
                (let ()
                  (declare (not safe))
                  (_%$%g132092132124%_ _%$%g132093132128%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g132092132124%_
                                                   _%$%g132093132128%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g132092132124%_
                                           _%$%g132093132128%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g132092132124%_ _%$%g132093132128%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g132092132124%_ _%$%g132093132128%_))))))
            (declare (not safe))
            (_%$%g132091132236%_ _%stx132069%_)))))
    (define |gerbil/core/contract~TypedDefinitions~TypedMOP[:0:]#defclass/c|
      (lambda (_%$stx138652%_)
        (let* ((_%$%g138656138675%_
                (lambda (_%$%g138657138671%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g138657138671%_)))
               (_%$%g138655138732%_
                (lambda (_%$%g138657138679%_)
                  (if (gx#stx-pair? _%$%g138657138679%_)
                      (let ((_%$%e138661138682%_
                             (gx#syntax-e _%$%g138657138679%_)))
                        (let ((_%$%hd138662138686%_
                               (##car _%$%e138661138682%_))
                              (_%$%tl138663138689%_
                               (##cdr _%$%e138661138682%_)))
                          (if (gx#stx-pair? _%$%tl138663138689%_)
                              (let ((_%$%e138664138692%_
                                     (gx#syntax-e _%$%tl138663138689%_)))
                                (let ((_%$%hd138665138696%_
                                       (##car _%$%e138664138692%_))
                                      (_%$%tl138666138699%_
                                       (##cdr _%$%e138664138692%_)))
                                  (if (gx#stx-pair? _%$%tl138666138699%_)
                                      (let ((_%$%e138667138702%_
                                             (gx#syntax-e
                                              _%$%tl138666138699%_)))
                                        (let ((_%$%hd138668138706%_
                                               (##car _%$%e138667138702%_))
                                              (_%$%tl138669138709%_
                                               (##cdr _%$%e138667138702%_)))
                                          (cons (gx#datum->syntax
                                                 '#f
                                                 'declare-class/c)
                                                (cons '#f
                                                      (cons _%$%hd138665138696%_
                                                            (cons _%$%hd138668138706%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%tl138669138709%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g138656138675%_
                                         _%$%g138657138679%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g138656138675%_ _%$%g138657138679%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g138656138675%_ _%$%g138657138679%_))))))
          (declare (not safe))
          (_%$%g138655138732%_ _%$stx138652%_))))
    (define |gerbil/core/contract~TypedDefinitions~TypedMOP[:0:]#defstruct/c|
      (lambda (_%$stx138736%_)
        (let* ((_%$%g138740138759%_
                (lambda (_%$%g138741138755%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g138741138755%_)))
               (_%$%g138739138816%_
                (lambda (_%$%g138741138763%_)
                  (if (gx#stx-pair? _%$%g138741138763%_)
                      (let ((_%$%e138745138766%_
                             (gx#syntax-e _%$%g138741138763%_)))
                        (let ((_%$%hd138746138770%_
                               (##car _%$%e138745138766%_))
                              (_%$%tl138747138773%_
                               (##cdr _%$%e138745138766%_)))
                          (if (gx#stx-pair? _%$%tl138747138773%_)
                              (let ((_%$%e138748138776%_
                                     (gx#syntax-e _%$%tl138747138773%_)))
                                (let ((_%$%hd138749138780%_
                                       (##car _%$%e138748138776%_))
                                      (_%$%tl138750138783%_
                                       (##cdr _%$%e138748138776%_)))
                                  (if (gx#stx-pair? _%$%tl138750138783%_)
                                      (let ((_%$%e138751138786%_
                                             (gx#syntax-e
                                              _%$%tl138750138783%_)))
                                        (let ((_%$%hd138752138790%_
                                               (##car _%$%e138751138786%_))
                                              (_%$%tl138753138793%_
                                               (##cdr _%$%e138751138786%_)))
                                          (cons (gx#datum->syntax
                                                 '#f
                                                 'defclass/c)
                                                (cons _%$%hd138749138780%_
                                                      (cons _%$%hd138752138790%_
                                                            (cons 'struct:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons '#t _%$%tl138753138793%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g138740138759%_
                                         _%$%g138741138763%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g138740138759%_ _%$%g138741138763%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g138740138759%_ _%$%g138741138763%_))))))
          (declare (not safe))
          (_%$%g138739138816%_ _%$stx138736%_))))))
